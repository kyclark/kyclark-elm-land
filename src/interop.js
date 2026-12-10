// Elm moves between pages without a page load, which keeps the old scroll
// position; start each new page at the top (a #section link still jumps
// to its section)
export const flags = async () => ({})

export const onReady = () => {
  const push = history.pushState.bind(history)
  history.pushState = (...args) => {
    push(...args)
    if (!location.hash) window.scrollTo(0, 0)
  }
}
