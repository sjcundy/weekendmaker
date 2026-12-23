// Two helpers. Without them, photos open as plain files and every page still works.
(() => {
  const viewer = document.getElementById("viewer");
  if (viewer && viewer.showModal) {
    const img = viewer.querySelector("img"), zoom = viewer.querySelector("[data-zoom]"), frame = viewer.querySelector(".frame");
    const actual = on => { viewer.classList.toggle("actual", on); zoom.setAttribute("aria-pressed", on); };
    document.addEventListener("click", e => {
      const link = e.target.closest("a.zoom");
      if (!link || e.ctrlKey || e.metaKey || e.shiftKey) return;
      e.preventDefault();
      actual(false);
      img.src = link.href;
      img.alt = link.querySelector("img").alt;
      viewer.showModal();
    });
    zoom.addEventListener("click", () => actual(!viewer.classList.contains("actual")));
    img.addEventListener("click", e => {
      const box = img.getBoundingClientRect(), x = (e.clientX - box.left) / box.width, y = (e.clientY - box.top) / box.height;
      actual(!viewer.classList.contains("actual"));
      frame.scrollTo(img.offsetWidth * x - frame.clientWidth / 2, img.offsetHeight * y - frame.clientHeight / 2);
    });
    viewer.querySelector("[data-close]").addEventListener("click", () => viewer.close());
    frame.addEventListener("click", e => { if (e.target === frame) viewer.close(); });
    viewer.addEventListener("close", () => img.removeAttribute("src"));
  }

  // Printing needs every photo, including those further down the page.
  window.addEventListener("beforeprint", () => document.querySelectorAll("img[loading=lazy]").forEach(i => i.loading = "eager"));

  const form = document.getElementById("search");
  if (!form) return;
  const box = form.elements.q, count = document.getElementById("count"), list = document.getElementById("results");
  let engine, tries = 0, turn = 0, wait;
  const load = () => engine ||= import(new URL(form.dataset.index + "pagefind.js" + (tries ? "?try=" + tries : ""), location.href).href)
    .then(async p => { await p.options({ baseUrl: form.dataset.base }); return p; });
  const make = (tag, props) => Object.assign(document.createElement(tag), props);
  async function run(again) {
    const words = box.value.trim(), mine = ++turn;
    history.replaceState(null, "", words ? "?q=" + encodeURIComponent(words) : location.pathname);
    if (!words) { list.replaceChildren(); count.textContent = ""; return; }
    try {
      const found = await (await load()).search(words);
      const pages = await Promise.all(found.results.slice(0, 30).map(r => r.data()));
      if (mine !== turn) return;
      const n = found.results.length;
      count.textContent = n ? `${n} page${n === 1 ? "" : "s"} found` + (n > 30 ? ". Showing the first 30." : "") : `Nothing found for “${words}”. Try one word, like a part or a tool.`;
      list.replaceChildren(...pages.map(p => {
        const li = make("li"), text = make("p");
        text.innerHTML = p.excerpt; // Pagefind escapes this and adds only <mark>
        li.append(make("a", { href: p.url, textContent: p.meta.title }));
        if (p.meta.type) li.append(make("span", { className: "group", textContent: p.meta.type }));
        li.append(text);
        return li;
      }));
    } catch {
      if (mine !== turn) return;
      engine = null; tries++; // start fresh: the site may have changed while its files were loading
      if (!again) { wait = setTimeout(run, 1000, true); return; }
      count.textContent = "Search didn't load. Reload the page to try again.";
    }
  }
  form.addEventListener("submit", e => { e.preventDefault(); clearTimeout(wait); run(); });
  box.addEventListener("input", () => { clearTimeout(wait); wait = setTimeout(run, 250); });
  box.value = new URLSearchParams(location.search).get("q") || "";
  if (box.value) run(); else box.focus();
})();
