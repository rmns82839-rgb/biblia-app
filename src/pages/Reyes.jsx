import { useEffect, useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { neon } from '@neondatabase/serverless'

const sql = neon(import.meta.env.VITE_DATABASE_URL)

async function getReyes() {
  return await sql`
    SELECT r.*, v.texto AS texto_versiculo,
           l.id AS libro_id, c.numero AS cap_num
    FROM reyes r
    LEFT JOIN versiculos v ON r.versiculo_id = v.id
    LEFT JOIN capitulos  c ON v.capitulo_id  = c.id
    LEFT JOIN libros     l ON v.libro_id     = l.id
    ORDER BY r.inicio_ac DESC
  `
}

const C = { Unido: '#C9A84C', Juda: '#60A5FA', Israel: '#34D399' }
const CE = { bueno: '#34D399', malo: '#F87171', mixto: '#FBBF24' }
const IE = { bueno: '✅', malo: '❌', mixto: '⚠️' }

function TarjetaRey({ rey, color, etiqueta, abierto = false }) {
  const [open, setOpen] = useState(abierto)
  const navigate = useNavigate()
  const ec = CE[rey.evaluacion] || color
  const eventos = rey.eventos_clave ? rey.eventos_clave.split('|') : []

  return (
    <div style={{
      background: 'var(--surface)',
      border: `1px solid ${open ? color : color + '30'}`,
      borderLeft: `3px solid ${color}`,
      borderRadius: 6, marginBottom: 8, overflow: 'hidden',
      transition: 'border-color 0.2s',
    }}>
      {/* Header */}
      <div onClick={() => setOpen(!open)} style={{ padding: '12px 14px', cursor: 'pointer' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: 8, marginBottom: 5, flexWrap: 'wrap' }}>
          <span style={{ fontFamily: 'var(--crimson)', fontSize: 17, color: 'var(--text)', fontWeight: 500 }}>{rey.nombre}</span>
          <span style={{ fontSize: 13 }}>{IE[rey.evaluacion]}</span>
          {etiqueta && <span className="rey-reino-tag" style={{ color, borderColor: color + '50' }}>{etiqueta}</span>}
          <span style={{ fontFamily: 'var(--mono)', fontSize: 8, color, background: `${color}15`, border: `1px solid ${color}30`, borderRadius: 3, padding: '2px 6px', marginLeft: 'auto' }}>
            {rey.libro_referencia} {rey.cap_referencia}:{rey.vers_referencia}
          </span>
          <span style={{ color: 'var(--text-muted)', fontSize: 10, transition: 'transform 0.2s', transform: open ? 'rotate(90deg)' : 'none' }}>▶</span>
        </div>
        <div style={{ fontFamily: 'var(--mono)', fontSize: 9, color: 'var(--text-muted)', display: 'flex', gap: 10, flexWrap: 'wrap' }}>
          <span>📅 {rey.inicio_ac}–{rey.fin_ac} a.C.</span>
          <span>⏱ {rey.anos_reinado} {rey.anos_reinado === 1 ? 'año' : 'años'}</span>
          {rey.profeta_contemporaneo && <span style={{ color: '#A78BFA' }}>📢 {rey.profeta_contemporaneo}</span>}
        </div>
      </div>

      {/* Detalle */}
      {open && (
        <div style={{ padding: '0 14px 14px', borderTop: '1px solid var(--border)' }}>

          {/* Nota general */}
          <p style={{ fontSize: 13, color: 'var(--text-dim)', lineHeight: 1.75, margin: '12px 0' }}>
            {rey.nota}
          </p>

          {/* Logros */}
          {rey.logros && (
            <div style={{ background: 'rgba(52,211,153,0.06)', border: '1px solid rgba(52,211,153,0.2)', borderRadius: 5, padding: '10px 12px', marginBottom: 10 }}>
              <div style={{ fontFamily: 'var(--mono)', fontSize: 9, color: '#34D399', letterSpacing: '0.08em', marginBottom: 6 }}>✅ LOGROS</div>
              <p style={{ fontSize: 13, color: 'var(--text-dim)', lineHeight: 1.7, margin: 0 }}>{rey.logros}</p>
              {rey.cita_logro && (
                <div style={{ fontFamily: 'var(--mono)', fontSize: 9, color: '#34D399', marginTop: 6, opacity: 0.8 }}>
                  📖 {rey.cita_logro}
                </div>
              )}
            </div>
          )}

          {/* Fracasos */}
          {rey.fracasos && (
            <div style={{ background: 'rgba(248,113,113,0.06)', border: '1px solid rgba(248,113,113,0.2)', borderRadius: 5, padding: '10px 12px', marginBottom: 10 }}>
              <div style={{ fontFamily: 'var(--mono)', fontSize: 9, color: '#F87171', letterSpacing: '0.08em', marginBottom: 6 }}>❌ FRACASOS Y PECADOS</div>
              <p style={{ fontSize: 13, color: 'var(--text-dim)', lineHeight: 1.7, margin: 0 }}>{rey.fracasos}</p>
              {rey.cita_fracaso && (
                <div style={{ fontFamily: 'var(--mono)', fontSize: 9, color: '#F87171', marginTop: 6, opacity: 0.8 }}>
                  📖 {rey.cita_fracaso}
                </div>
              )}
            </div>
          )}

          {/* Eventos clave */}
          {eventos.length > 0 && (
            <div style={{ marginBottom: 10 }}>
              <div style={{ fontFamily: 'var(--mono)', fontSize: 9, color: color, letterSpacing: '0.08em', marginBottom: 6 }}>📌 EVENTOS CLAVE</div>
              <div style={{ display: 'flex', flexDirection: 'column', gap: 4 }}>
                {eventos.map((e, i) => (
                  <div key={i} style={{ display: 'flex', gap: 8, alignItems: 'flex-start' }}>
                    <span style={{ color: color, fontSize: 10, flexShrink: 0, marginTop: 1 }}>·</span>
                    <span style={{ fontFamily: 'var(--sans)', fontSize: 12, color: 'var(--text-muted)', lineHeight: 1.5 }}>{e.trim()}</span>
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* Versículo */}
          {rey.texto_versiculo && rey.libro_id && (
            <div
              onClick={() => navigate(`/leer/${rey.libro_id}/${rey.cap_num}`)}
              style={{ padding: '10px 12px', background: `${color}08`, border: `1px solid ${color}20`, borderRadius: 4, cursor: 'pointer', transition: 'border-color 0.15s' }}
              onMouseEnter={e => e.currentTarget.style.borderColor = color}
              onMouseLeave={e => e.currentTarget.style.borderColor = `${color}20`}
            >
              <div style={{ fontFamily: 'var(--mono)', fontSize: 9, color, marginBottom: 4 }}>
                {rey.libro_referencia} {rey.cap_referencia}:{rey.vers_referencia} — ir al texto →
              </div>
              <p style={{ fontFamily: 'var(--crimson)', fontSize: 14, color: 'var(--text)', lineHeight: 1.65, margin: 0, fontStyle: 'italic' }}>
                "{rey.texto_versiculo.substring(0, 200)}{rey.texto_versiculo.length > 200 ? '...' : ''}"
              </p>
            </div>
          )}
        </div>
      )}
    </div>
  )
}

// ─── PARALELO REAL ───────────────────────────────────────────────
// Judá (izquierda) e Israel (derecha) sobre el MISMO eje de tiempo:
// la altura de cada bloque es proporcional a los años de reinado.
const ESC = 9        // píxeles por año
const ANO_INI = 1050 // a.C. (arriba)
const ANO_FIN = 586  // a.C. (abajo)
const ALTO_MIN = 46  // para que quepa el nombre completo
const EJE = 44       // ancho de la columna central

function colocar(lista) {
  let limite = -Infinity
  return [...lista].sort((a, b) => b.inicio_ac - a.inicio_ac).map(r => {
    const ini = Number(r.inicio_ac); const fin = Number(r.fin_ac ?? ini)
    let top = (ANO_INI - ini) * ESC + 8
    if (top < limite) top = limite // un rey corto nunca tapa al siguiente
    const h = Math.max(ALTO_MIN, (ini - fin) * ESC - 2)
    limite = top + h + 3
    return { r, top, h }
  })
}

function Bloque({ r, top, h, color, sel, onSel, lleno }) {
  const ec = CE[r.evaluacion] || color
  const activo = sel?.id === r.id
  return (
    <div
      onClick={() => onSel(activo ? null : r)}
      style={{
        position: 'absolute', top, height: h, left: 0, right: 0,
        background: `${ec}${activo ? '38' : '1f'}`,
        border: `1px solid ${ec}${activo ? 'cc' : '55'}`, borderLeft: `4px solid ${ec}`,
        borderRadius: 6, padding: '4px 8px', cursor: 'pointer', overflow: 'hidden',
        display: 'flex', flexDirection: lleno ? 'row' : 'column', justifyContent: 'center',
        alignItems: lleno ? 'center' : 'flex-start', gap: lleno ? 12 : 1, boxSizing: 'border-box',
      }}
    >
      <span style={{ fontFamily: 'var(--mono)', fontSize: 11, fontWeight: 600, color: '#fff', lineHeight: 1.2, overflowWrap: 'anywhere' }}>
        {r.nombre} {IE[r.evaluacion]}
      </span>
      <span style={{ fontFamily: 'var(--mono)', fontSize: 9, color: 'rgba(255,255,255,0.6)', lineHeight: 1.2 }}>
        {r.inicio_ac}–{r.fin_ac}{h > 60 ? ` · ${r.anos_reinado} ${r.anos_reinado === 1 ? 'año' : 'años'}` : ''}
      </span>
    </div>
  )
}

function ParaleloReal({ unidos, juda, israel, sel, onSel }) {
  const colU = colocar(unidos), colJ = colocar(juda), colI = colocar(israel)
  const fondo = Math.max(0, ...[...colU, ...colJ, ...colI].map(x => x.top + x.h))
  const alto = Math.max((ANO_INI - ANO_FIN) * ESC + 40, fondo + 40)
  const marcas = []
  for (let a = ANO_INI; a >= ANO_FIN; a -= 25) marcas.push(a)
  const ancho = `calc((100% - ${EJE}px) / 2)`

  return (
    <div style={{ position: 'relative', height: alto, marginBottom: 120 }}>
      {/* Eje central de años */}
      <div style={{ position: 'absolute', top: 0, bottom: 0, left: `calc(50% - ${EJE / 2}px)`, width: EJE }}>
        <div style={{ position: 'absolute', top: 0, bottom: 0, left: '50%', width: 1, background: 'var(--border2)' }} />
        {marcas.map(a => {
          const grande = a % 50 === 0
          return (
            <div key={a} style={{ position: 'absolute', top: (ANO_INI - a) * ESC + 8, left: 0, right: 0, display: 'flex', justifyContent: 'center', transform: 'translateY(-50%)' }}>
              {grande
                ? <span style={{ fontFamily: 'var(--mono)', fontSize: 9, color: 'var(--gold)', background: 'var(--bg, #0d0b08)', padding: '1px 3px', zIndex: 1 }}>{a}</span>
                : <span style={{ width: 8, height: 1, background: 'var(--border2)' }} />}
            </div>
          )
        })}
      </div>

      {/* Reino unido (ancho completo) */}
      {colU.map(({ r, top, h }) => (
        <div key={r.id} style={{ position: 'absolute', top, height: h, left: 0, right: 0 }}>
          <Bloque r={r} top={0} h={h} color={C.Unido} sel={sel} onSel={onSel} lleno />
        </div>
      ))}

      {/* División del reino */}
      <div style={{ position: 'absolute', top: (ANO_INI - 930) * ESC + 8, left: 0, right: 0, borderTop: '1px dashed #F87171', zIndex: 2, pointerEvents: 'none' }}>
        <span style={{ position: 'absolute', right: 0, top: -9, fontFamily: 'var(--mono)', fontSize: 8, color: '#F87171', background: 'var(--bg, #0d0b08)', padding: '0 4px' }}>⚡ División 930</span>
      </div>
      {/* Caídas */}
      <div style={{ position: 'absolute', top: (ANO_INI - 722) * ESC + 8, right: 0, width: ancho, borderTop: '1px dashed #F87171', pointerEvents: 'none' }}>
        <span style={{ position: 'absolute', right: 0, top: 2, fontFamily: 'var(--mono)', fontSize: 8, color: '#F87171' }}>💔 Caída de Samaria 722</span>
      </div>
      <div style={{ position: 'absolute', top: (ANO_INI - 586) * ESC + 8, left: 0, width: ancho, borderTop: '1px dashed #F87171', pointerEvents: 'none' }}>
        <span style={{ position: 'absolute', left: 0, top: 2, fontFamily: 'var(--mono)', fontSize: 8, color: '#F87171' }}>💔 Caída de Jerusalén 586</span>
      </div>

      {/* Columna Judá */}
      <div style={{ position: 'absolute', top: 0, bottom: 0, left: 0, width: ancho }}>
        {colJ.map(x => <Bloque key={x.r.id} {...x} color={C.Juda} sel={sel} onSel={onSel} />)}
      </div>
      {/* Columna Israel */}
      <div style={{ position: 'absolute', top: 0, bottom: 0, right: 0, width: ancho }}>
        {colI.map(x => <Bloque key={x.r.id} {...x} color={C.Israel} sel={sel} onSel={onSel} />)}
      </div>
    </div>
  )
}

export default function Reyes() {
  const [reyes, setReyes]     = useState([])
  const [loading, setLoading] = useState(true)
  const [vista, setVista]     = useState('paralelo')
  const [filtroEval, setFiltroEval] = useState('todos')
  const [busqueda, setBusqueda]     = useState('')
  const navigate = useNavigate()
  const [scrolled, setScrolled] = useState(false)
  const [manual, setManual] = useState(false)
  const [sel, setSel] = useState(null)

  // Al bajar, los controles se contraen en una barra fija; al volver arriba se expanden
  useEffect(() => {
    const onScroll = () => {
      const bajo = window.scrollY > 90
      setScrolled(bajo)
      if (!bajo) setManual(false)
    }
    window.addEventListener('scroll', onScroll, { passive: true })
    return () => window.removeEventListener('scroll', onScroll)
  }, [])

  useEffect(() => {
    getReyes().then(d => { setReyes(d); setLoading(false) }).catch(() => setLoading(false))
  }, [])

  const unidos = reyes.filter(r => r.reino === 'Unido')
  const juda   = reyes.filter(r => r.reino === 'Judá')
    .filter(r => filtroEval === 'todos' || r.evaluacion === filtroEval)
    .filter(r => !busqueda || r.nombre.toLowerCase().includes(busqueda.toLowerCase()))
  const israel = reyes.filter(r => r.reino === 'Israel')
    .filter(r => filtroEval === 'todos' || r.evaluacion === filtroEval)
    .filter(r => !busqueda || r.nombre.toLowerCase().includes(busqueda.toLowerCase()))
  const filasPar = [...juda, ...israel].sort((a, b) => b.inicio_ac - a.inicio_ac)
  const todos  = reyes
    .filter(r => filtroEval === 'todos' || r.evaluacion === filtroEval)
    .filter(r => !busqueda || r.nombre.toLowerCase().includes(busqueda.toLowerCase()))
    .sort((a, b) => b.inicio_ac - a.inicio_ac)

  const compacto = scrolled && !manual

  // Timeline
  const MIN_ANO = 586; const MAX_ANO = 1050; const RANGO = MAX_ANO - MIN_ANO
  const pct = ano => ((MAX_ANO - ano) / RANGO) * 100

  return (
    <main className="reyes-main" style={{ flex: 1, padding: '24px 28px 100px', maxWidth: 1100, minWidth: 0 }}>

      {/* Header */}
      <div style={{ marginBottom: 20 }}>
        <h1 style={{ fontFamily: 'var(--crimson)', fontSize: 34, color: 'var(--gold)', fontWeight: 300, marginBottom: 4 }}>
          Reyes de Israel y Judá
        </h1>
        <p style={{ fontSize: 13, color: 'var(--text-muted)', lineHeight: 1.6 }}>
          Cronología de Edwin Thiele • Verificada con 1-2 Reyes y 1-2 Crónicas • Logros, fracasos y citas bíblicas por rey
        </p>
      </div>

      {/* ═══ BARRA FIJA: controles + leyenda (se contrae al hacer scroll) ═══ */}
      <div className="reyes-sticky">
        {scrolled && (
        <button type="button" className="reyes-sticky-bar" onClick={() => setManual(m => !m)} aria-expanded={!compacto}>
          <span className="reyes-sticky-resumen">
            {{ paralelo: '⚖️ Paralelo', lista: '☰ Lista', timeline: '📅 Timeline' }[vista]}
            {filtroEval !== 'todos' ? ` · ${filtroEval}` : ''}
            {busqueda ? ` · "${busqueda}"` : ''}
          </span>
          <span className="reyes-sticky-toggle">{compacto ? '☰ Filtros ▾' : '☰ Ocultar ▴'}</span>
        </button>
        )}
        <div className={`reyes-panel${compacto ? ' reyes-panel-cerrado' : ''}`}>
      {/* Controles */}
      <div className="reyes-controls" style={{ display: 'flex', gap: 8, flexWrap: 'wrap', marginBottom: 16, alignItems: 'center' }}>
        <input
          style={{ background: 'var(--surface2)', border: '1px solid var(--border2)', color: 'var(--text)', fontFamily: 'var(--sans)', fontSize: 13, padding: '8px 14px', borderRadius: 'var(--radius)', outline: 'none', minWidth: 160 }}
          placeholder="Buscar rey..."
          value={busqueda}
          onChange={e => setBusqueda(e.target.value)}
        />
        {['todos','bueno','malo','mixto'].map(e => (
          <button key={e} onClick={() => setFiltroEval(e)} style={{
            fontFamily: 'var(--mono)', fontSize: 10, padding: '6px 12px', borderRadius: 4,
            border: `1px solid ${filtroEval === e ? (CE[e] || 'var(--gold)') : 'var(--border2)'}`,
            background: filtroEval === e ? `${CE[e] || 'var(--gold)'}18` : 'none',
            color: filtroEval === e ? (CE[e] || 'var(--gold)') : 'var(--text-muted)', cursor: 'pointer',
          }}>{e === 'todos' ? 'Todos' : `${IE[e]} ${e}`}</button>
        ))}
        <div className="reyes-views" style={{ marginLeft: 'auto', display: 'flex', gap: 4 }}>
          {[{ k:'paralelo', l:'⚖️ Paralelo' }, { k:'lista', l:'☰ Lista' }, { k:'timeline', l:'📅 Timeline' }].map(v => (
            <button key={v.k} onClick={() => setVista(v.k)} style={{
              fontFamily: 'var(--mono)', fontSize: 10, padding: '6px 12px', borderRadius: 4,
              border: `1px solid ${vista === v.k ? 'var(--gold)' : 'var(--border2)'}`,
              background: vista === v.k ? 'var(--gold-glow)' : 'none',
              color: vista === v.k ? 'var(--gold)' : 'var(--text-muted)', cursor: 'pointer',
            }}>{v.l}</button>
          ))}
        </div>
      </div>

      {/* Leyenda */}
      <div style={{ display: 'flex', gap: 16, marginBottom: 20, flexWrap: 'wrap' }}>
        {[{ color: C.Unido, label: 'Reino Unido' }, { color: C.Juda, label: 'Judá (sur)' }, { color: C.Israel, label: 'Israel (norte)' }].map(l => (
          <div key={l.label} style={{ display: 'flex', alignItems: 'center', gap: 6 }}>
            <div style={{ width: 10, height: 10, borderRadius: 2, background: l.color }}/>
            <span style={{ fontFamily: 'var(--mono)', fontSize: 9, color: 'var(--text-muted)' }}>{l.label}</span>
          </div>
        ))}
      </div>
        </div>

        {/* Encabezado de columnas fijo (Paralelo real) */}
        {vista === 'paralelo' && (
          <div className="reyes-cols-head">
            <span style={{ color: C.Juda }}>◀ JUDÁ · SUR</span>
            <span style={{ color: 'var(--text-muted)', textAlign: 'center' }}>a.C.</span>
            <span style={{ color: C.Israel, textAlign: 'right' }}>ISRAEL · NORTE ▶</span>
          </div>
        )}

        {/* Regla de años fija (solo en Timeline) */}
        {vista === 'timeline' && (
          <div className="reyes-regla" style={{ display: 'flex', justifyContent: 'space-between', fontFamily: 'var(--mono)', fontSize: 9, color: 'var(--text-muted)' }}>
            <span>1050 a.C.</span><span>950</span><span>850</span><span>750</span><span>650 a.C.</span>
          </div>
        )}
      </div>

      {loading && <div className="loading"><div className="loading-dot"/><div className="loading-dot"/><div className="loading-dot"/></div>}

      {/* ═══════════ VISTA PARALELA REAL: dos columnas sobre un mismo eje de tiempo ═══════════ */}
      {!loading && vista === 'paralelo' && (
        <ParaleloReal unidos={unidos} juda={juda} israel={israel} sel={sel} onSel={setSel} />
      )}

      {/* ═══════════ VISTA LISTA ═══════════ */}
      {!loading && vista === 'lista' && (
        <div>
          <div style={{ fontFamily: 'var(--mono)', fontSize: 10, color: 'var(--text-muted)', marginBottom: 14 }}>
            {todos.length} reyes · orden cronológico
          </div>
          {todos.map(r => <TarjetaRey key={r.id} rey={r} color={C[r.reino === 'Judá' ? 'Juda' : r.reino] || 'var(--gold)'} etiqueta={r.reino} />)}
        </div>
      )}

      {/* ═══════════ VISTA TIMELINE ═══════════ */}
      {!loading && vista === 'timeline' && (
        <div>
          {/* Judá */}
          <div style={{ marginBottom: 4, fontFamily: 'var(--mono)', fontSize: 9, color: C.Juda, letterSpacing: '0.08em', marginTop: 16 }}>JUDÁ</div>
          {[...unidos, ...reyes.filter(r => r.reino === 'Judá')].map(r => {
            const ini = pct(r.inicio_ac); const fin = pct(r.fin_ac || r.inicio_ac - 1)
            const ancho = Math.max(fin - ini, 1.5)
            const color = r.reino === 'Unido' ? C.Unido : C.Juda
            const ec = CE[r.evaluacion] || color
            return (
              <div key={r.id} style={{ display: 'flex', alignItems: 'center', marginBottom: 3 }}>
                <div
                  title={`${r.nombre} — ${r.inicio_ac} al ${r.fin_ac} a.C. · ${r.anos_reinado} años · ${r.evaluacion}${r.profeta_contemporaneo ? ' · Profeta: ' + r.profeta_contemporaneo : ''}`}
                  className="rey-tl-bar" style={{ '--ml': `${ini}%`, width: `${ancho}%`, minWidth: 40, height: 28, background: `${ec}25`, border: `1px solid ${ec}50`, borderLeft: `3px solid ${ec}`, borderRadius: 3, display: 'flex', alignItems: 'center', padding: '0 6px', overflow: 'hidden', cursor: 'pointer' }}
                  onClick={() => navigate(`/leer/${r.libro_id}/${r.cap_num}`)}
                >
                  <span className="rey-tl-name" style={{ fontFamily: 'var(--mono)', fontSize: 9, color: ec, whiteSpace: 'nowrap', overflow: 'hidden', textOverflow: 'ellipsis' }}>{r.nombre}<small className="rey-tl-year">{r.inicio_ac}–{r.fin_ac}</small></span>
                </div>
                <span className="rey-tl-out" style={{ fontFamily: 'var(--mono)', fontSize: 8, color: 'var(--text-muted)', marginLeft: 6, whiteSpace: 'nowrap' }}>{r.inicio_ac}</span>
              </div>
            )
          })}

          {/* Divisor */}
          <div style={{ height: 1, background: 'rgba(248,113,113,0.4)', margin: '12px 0', position: 'relative' }}>
            <span style={{ position: 'absolute', left: `${pct(930)}%`, top: -10, fontFamily: 'var(--mono)', fontSize: 8, color: '#F87171', whiteSpace: 'nowrap' }}>División 930 a.C.</span>
          </div>

          {/* Israel */}
          <div style={{ marginBottom: 4, fontFamily: 'var(--mono)', fontSize: 9, color: C.Israel, letterSpacing: '0.08em' }}>ISRAEL</div>
          {reyes.filter(r => r.reino === 'Israel').map(r => {
            const ini = pct(r.inicio_ac); const fin = pct(r.fin_ac || r.inicio_ac - 1)
            const ancho = Math.max(fin - ini, 1.5)
            const ec = CE[r.evaluacion] || C.Israel
            return (
              <div key={r.id} style={{ display: 'flex', alignItems: 'center', marginBottom: 3 }}>
                <div
                  title={`${r.nombre} — ${r.inicio_ac} al ${r.fin_ac} a.C. · ${r.anos_reinado} años · ${r.evaluacion}${r.profeta_contemporaneo ? ' · Profeta: ' + r.profeta_contemporaneo : ''}`}
                  className="rey-tl-bar" style={{ '--ml': `${ini}%`, width: `${ancho}%`, minWidth: 40, height: 28, background: `${ec}25`, border: `1px solid ${ec}50`, borderLeft: `3px solid ${ec}`, borderRadius: 3, display: 'flex', alignItems: 'center', padding: '0 6px', overflow: 'hidden', cursor: 'pointer' }}
                  onClick={() => navigate(`/leer/${r.libro_id}/${r.cap_num}`)}
                >
                  <span className="rey-tl-name" style={{ fontFamily: 'var(--mono)', fontSize: 9, color: ec, whiteSpace: 'nowrap', overflow: 'hidden', textOverflow: 'ellipsis' }}>{r.nombre}<small className="rey-tl-year">{r.inicio_ac}–{r.fin_ac}</small></span>
                </div>
                <span className="rey-tl-out" style={{ fontFamily: 'var(--mono)', fontSize: 8, color: 'var(--text-muted)', marginLeft: 6, whiteSpace: 'nowrap' }}>{r.inicio_ac}</span>
              </div>
            )
          })}
          <div style={{ height: 1, background: 'rgba(248,113,113,0.4)', marginTop: 8, position: 'relative' }}>
            <span style={{ position: 'absolute', left: `${pct(722)}%`, top: -10, fontFamily: 'var(--mono)', fontSize: 8, color: '#F87171', whiteSpace: 'nowrap' }}>Caída 722 a.C.</span>
          </div>
        </div>
      )}

      {sel && vista === 'paralelo' && (
        <div className="reyes-sheet">
          <button type="button" className="reyes-sheet-close" onClick={() => setSel(null)} aria-label="Cerrar">✕</button>
          <TarjetaRey key={sel.id} rey={sel} abierto color={sel.reino === 'Judá' ? C.Juda : sel.reino === 'Israel' ? C.Israel : C.Unido} etiqueta={sel.reino} />
        </div>
      )}
    </main>
  )
}