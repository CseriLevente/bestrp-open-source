/* Changed by BestRP, last on 2026-12-25; MIT, like the original. Original: https://github.com/BaziForYou/MugShotBase64/tree/9fac1e8783f447666710a6518d4adef08f9cf300 - what was changed: README.md of this folder. */
// [bestrp:ms3] BestRP, v0.12.0 (docs/p1/v0120-leftovers.md): the head picture that the game has drawn, as text, for client.lua beside it.
const STAND_IN = './img/failSafe.png'

const asText = (address) => new Promise((done, failed) => {
  const picture = new Image()
  picture.crossOrigin = 'anonymous'
  picture.onerror = failed
  picture.onload = () => {
    const sheet = document.createElement('canvas')
    sheet.width = picture.naturalWidth
    sheet.height = picture.naturalHeight
    sheet.getContext('2d').drawImage(picture, 0, 0)
    done(sheet.toDataURL())
  }
  picture.src = address
})

window.addEventListener('message', async ({ data }) => {
  if (data.type !== 'convert') return
  const name = data.pMugShotTxd
  const drawn = name === 'none' ? asText(STAND_IN) : asText(`https://nui-img/${name}/${name}?t=${Date.now()}`)
  const text = await drawn.catch(() => asText(STAND_IN)).catch(() => '')   // no text = no picture: both scripts that ask know what to do
  fetch(`https://${GetParentResourceName()}/Answer`, { method: 'POST', body: JSON.stringify({ Answer: text, Id: data.id }) })
})
