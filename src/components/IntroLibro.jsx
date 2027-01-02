import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { getIntroduccion } from '../lib/db.js'

const SECCIONES = [
  ['ficha', '📋 Ficha del libro'],
  ['claves', '🔑 Versículos clave'],
  ['enfoque', '🎯 Enfoque y propósito'],
  ['estructura', '🧭 Cómo se divide'],
  ['personajes', '👥 Personajes principales'],
  ['historico', '🏛️ Contexto histórico y político'],
  ['cultural', '🌍 Contexto cultural y religioso'],
  ['sincretismo', '⚖️ ¿Hay sincretismo?'],
  ['dispensacion', '⏳ Dispensación'],
  ['mensaje', '💬 Mensaje principal'],
  ['cristo', '✝️ Cristo en este libro'],
  ['hoy', '📱 Qué nos dice hoy'],
  ['curiosidades', '✨ Curiosidades'],
  ['fuentes', '📚 Fuentes y lecturas'],
]

function Parrafos({ texto }) {
  return texto.split('\n\n').map((p, i) => <p key={i}>{p}</p>)
}

function Contenido({ clave, valor, libroId }) {
  if (typeof valor === 'string') return <Parrafos texto={valor} />
  if (clave === 'ficha') return valor.map((x, i) => (
    <div key={i} className="intro-fila"><strong>{x.k}</strong><span>{x.v}</span></div>
  ))
  if (clave === 'claves') return valor.map((x, i) => {
    const [cap, ver] = x.ref.split(':')
    return (
      <div key={i} className="intro-fila">
        <Link to={`/leer/${libroId}/${cap}?v=${parseInt(ver)}`} className="intro-ref">{x.ref} →</Link>
        <span>{x.nota}</span>
      </div>
    )
  })
  if (clave === 'estructura') return valor.map((x, i) => (
    <div key={i} className="intro-fila"><strong>{x.rango}</strong><span>{x.titulo}</span></div>
  ))
  if (clave === 'personajes') return valor.map((x, i) => (
    <div key={i} className="intro-fila"><strong>{x.n}</strong><span>{x.d}</span></div>
  ))
  return <ul>{valor.map((x, i) => <li key={i}>{x}</li>)}</ul>
}

export default function IntroLibro({ libroId }) {
  const [datos, setDatos] = useState(null)
  const [abierto, setAbierto] = useState(false)

  useEffect(() => {
    setDatos(null); setAbierto(false)
    getIntroduccion(libroId).then(setDatos).catch(() => {})
  }, [libroId])

  if (!datos) return null
  return (
    <div className="intro-libro">
      <button className="intro-toggle" onClick={() => setAbierto(!abierto)}>
        📖 Introducción completa {abierto ? '▴' : '▾'}
      </button>
      {abierto && (
        <div className="intro-cuerpo">
          {SECCIONES.filter(([k]) => datos[k]).map(([k, titulo]) => (
            <details key={k} className="intro-sec" open={k === 'ficha'}>
              <summary>{titulo}</summary>
              <div className="intro-sec-body"><Contenido clave={k} valor={datos[k]} libroId={libroId} /></div>
            </details>
          ))}
        </div>
      )}
    </div>
  )
}
