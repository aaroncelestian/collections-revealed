import { PresentationApp } from './app/PresentationApp'

const heroCanvas = document.getElementById('stage-canvas')
const globeCanvas = document.getElementById('globe-canvas')
if (!(heroCanvas instanceof HTMLCanvasElement)) {
  throw new Error('Missing #stage-canvas')
}
if (!(globeCanvas instanceof HTMLCanvasElement)) {
  throw new Error('Missing #globe-canvas')
}

const params = new URLSearchParams(window.location.search)

// Audience mode: append ?audience=1 to hide the presenter HUD on the house feed
if (params.has('audience')) {
  document.body.classList.add('is-audience')
}

// Deep-link an act: ?act=7 opens Act 7 (The Return). Same range as the 1–7 keys.
const actParam = Number(params.get('act'))
const startAct = Number.isInteger(actParam) && actParam >= 1 && actParam <= 7 ? actParam : undefined

const app = new PresentationApp(heroCanvas, globeCanvas, { startAct })

window.addEventListener('beforeunload', () => app.dispose())

// Helpful in rehearsal: confirm boot in the console without cluttering the stage
console.info(
  '%cCollections Revealed — Life in Salt%c\nSpace/→ next · ← back · 1–7 acts · T timer · R reset · H HUD · F force fallback',
  'font-weight:bold;font-size:14px',
  'color:#888',
)
