import { useEffect, useRef, useState } from 'react'
import { getLibros, getLibro, getCapitulos, getVersiculos, getEspecialesPorCapitulo, getContadorEspeciales } from '../lib/db.js'
import { contarConsultasGuardadas } from '../lib/sqlCache'
import useOnline from '../lib/useOnline'

const CLAVE = 'biblia-offline-completa'

export default function DescargaOffline() {
  const online = useOnline()
  const [estado, setEstado] = useState(() => (localStorage.getItem(CLAVE) ? 'lista' : 'inicio'))
  const [hecho, setHecho] = useState(0)
  const [total, setTotal] = useState(0)
  const [error, setError] = useState('')
  const cancelar = useRef(false)

  useEffect(() => { contarConsultasGuardadas() }, [])

  const descargar = async () => {
    setEstado('bajando'); setError(''); setHecho(0); cancelar.current = false
    try {
      const libros = await getLibros()
      const caps = []
      for (const l of libros) {
        await getLibro(l.id)
        const cs = await getCapitulos(l.id)
        cs.forEach(c => caps.push(c.id))
      }
      setTotal(caps.length)
      let i = 0, ok = 0
      const trabajador = async () => {
        while (i < caps.length && !cancelar.current) {
          const id = caps[i++]
          await Promise.all([getVersiculos(id), getEspecialesPorCapitulo(id), getContadorEspeciales(id)])
          setHecho(++ok)
        }
      }
      await Promise.all([trabajador(), trabajador(), trabajador(), trabajador()])
      if (cancelar.current) { setEstado('inicio'); return }
      localStorage.setItem(CLAVE, String(Date.now()))
      setEstado('lista')
    } catch (e) {
      setError('Se cortó la descarga. Revisa tu conexión e inténtalo de nuevo.')
      setEstado('inicio')
    }
  }

  const pct = total ? Math.round((hecho / total) * 100) : 0
  const caja = { width: '100%', marginBottom: 32, padding: '16px 18px', borderRadius: 12, background: 'var(--surface)', border: '1px solid var(--border)', boxSizing: 'border-box' }

  return (
    <div style={caja}>
      <div style={{ fontFamily: 'var(--mono)', fontSize: 11, color: 'var(--gold)', marginBottom: 6, letterSpacing: '0.05em' }}>
        {estado === 'lista' ? '✓ BIBLIA DISPONIBLE SIN INTERNET' : '⬇ USAR SIN INTERNET'}
      </div>
      {estado === 'inicio' && (
        <>
          <p style={{ fontSize: 13, color: 'var(--text-dim, var(--text-muted))', lineHeight: 1.5, marginBottom: 12 }}>
            Descarga los 66 libros (1.189 capítulos) para leerlos sin conexión. Los módulos que abras (Reyes, Ángeles, etc.) también quedan guardados.
          </p>
          <button type="button" className="btn-primary" onClick={descargar} disabled={!online} style={{ width: '100%', opacity: online ? 1 : 0.5 }}>
            {online ? '⬇ Descargar la Biblia' : 'Conéctate para descargar'}
          </button>
          {error && <p style={{ color: '#F87171', fontSize: 12, marginTop: 8 }}>{error}</p>}
        </>
      )}
      {estado === 'bajando' && (
        <>
          <div style={{ height: 8, borderRadius: 4, background: 'rgba(255,255,255,0.08)', overflow: 'hidden', margin: '8px 0' }}>
            <div style={{ width: `${pct}%`, height: '100%', background: 'linear-gradient(to right, #C9A84C, #34D399)', transition: 'width .3s' }} />
          </div>
          <p style={{ fontFamily: 'var(--mono)', fontSize: 11, color: 'var(--text-muted)', marginBottom: 10 }}>
            {total ? `${hecho} de ${total} capítulos · ${pct}%` : 'Preparando…'}
          </p>
          <button type="button" className="btn-secondary" onClick={() => { cancelar.current = true }} style={{ width: '100%' }}>Cancelar</button>
        </>
      )}
      {estado === 'lista' && (
        <>
          <p style={{ fontSize: 13, color: 'var(--text-dim, var(--text-muted))', lineHeight: 1.5, marginBottom: 12 }}>
            Ya puedes leer todos los libros sin conexión.
          </p>
          <button type="button" className="btn-secondary" onClick={() => { localStorage.removeItem(CLAVE); setEstado('inicio') }} style={{ width: '100%' }}>Volver a descargar</button>
        </>
      )}
    </div>
  )
}
