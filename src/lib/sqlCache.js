// Capa de caché para las consultas a Neon: con internet usa la base de datos
// y guarda la respuesta en el dispositivo; sin internet responde con lo guardado.
import { neon } from '@neondatabase/serverless'

const real = neon(import.meta.env.VITE_DATABASE_URL)
const DB = 'bibleapp-cache'
const STORE = 'consultas'
const ESPERA_MS = 8000

let dbPromesa
function abrir() {
  if (!dbPromesa) {
    dbPromesa = new Promise((ok, fallo) => {
      const r = indexedDB.open(DB, 1)
      r.onupgradeneeded = () => r.result.createObjectStore(STORE)
      r.onsuccess = () => ok(r.result)
      r.onerror = () => fallo(r.error)
    })
  }
  return dbPromesa
}
async function leer(clave) {
  const db = await abrir()
  return new Promise((ok, fallo) => {
    const r = db.transaction(STORE).objectStore(STORE).get(clave)
    r.onsuccess = () => ok(r.result)
    r.onerror = () => fallo(r.error)
  })
}
async function guardar(clave, valor) {
  const db = await abrir()
  return new Promise((ok, fallo) => {
    const t = db.transaction(STORE, 'readwrite')
    t.objectStore(STORE).put({ v: valor, t: Date.now() }, clave)
    t.oncomplete = () => ok()
    t.onerror = () => fallo(t.error)
  })
}

export async function contarConsultasGuardadas() {
  try {
    const db = await abrir()
    return await new Promise((ok) => {
      const r = db.transaction(STORE).objectStore(STORE).count()
      r.onsuccess = () => ok(r.result)
      r.onerror = () => ok(0)
    })
  } catch { return 0 }
}

const esLectura = (texto) => /^\s*(select|with)\b/i.test(texto)
const conLimite = (promesa, ms) =>
  Promise.race([promesa, new Promise((_, no) => setTimeout(() => no(new Error('Tiempo agotado')), ms))])

function consulta(strings, ...valores) {
  // Llamada que no es plantilla, o escritura (INSERT/UPDATE/DELETE): pasa directo
  if (!Array.isArray(strings) || !strings.raw) return real(strings, ...valores)
  const texto = strings.join('?')
  if (!esLectura(texto)) return real(strings, ...valores)

  const clave = `${texto}|${JSON.stringify(valores)}`
  return (async () => {
    if (typeof navigator !== 'undefined' && navigator.onLine === false) {
      const g = await leer(clave).catch(() => null)
      if (g) return g.v
      throw new Error('Sin conexión y este contenido aún no está guardado en el dispositivo')
    }
    try {
      const filas = await conLimite(real(strings, ...valores), ESPERA_MS)
      guardar(clave, filas).catch(() => {})
      return filas
    } catch (e) {
      const g = await leer(clave).catch(() => null)
      if (g) return g.v
      throw e
    }
  })()
}

export const sql = Object.assign(consulta, {
  query: real.query?.bind(real),
  transaction: real.transaction?.bind(real),
})
