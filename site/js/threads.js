// Draws the strings between the houses on the landing page.
// Each string is [from, to, kind]; kinds are explained in the on-page key.
const STRINGS = [
  ["contribute", "catalog", "feeds"],
  ["contribute", "ecosystem", "feeds"],
  ["catalog", "hub", "uses"],
  ["catalog", "cli", "uses"],
  ["cli", "ecosystem", "feeds"],
  ["cli", "mcp", "uses"],
  ["mcp", "ecosystem", "feeds"],
  ["mcp", "auditing", "produces"],
];

const NS = "http://www.w3.org/2000/svg";
const map = document.querySelector(".map");
const svg = map.querySelector(".threads");
const wide = window.matchMedia("(min-width: 60rem)");
let drawnOnce = false;

function centre(id, origin) {
  const box = map.querySelector(`[data-house="${id}"] .house`).getBoundingClientRect();
  return { x: box.left + box.width / 2 - origin.left, y: box.top + box.height / 2 - origin.top };
}

function el(name, attrs) {
  const node = document.createElementNS(NS, name);
  for (const [k, v] of Object.entries(attrs)) node.setAttribute(k, v);
  return node;
}

function draw() {
  svg.replaceChildren();
  if (!wide.matches) return;
  const origin = map.getBoundingClientRect();
  svg.setAttribute("viewBox", `0 0 ${origin.width} ${origin.height}`);
  const defs = el("defs", {});
  svg.append(defs);

  STRINGS.forEach(([from, to, kind], i) => {
    const a = centre(from, origin);
    const b = centre(to, origin);
    const dx = b.x - a.x;
    const dy = b.y - a.y;
    const len = Math.hypot(dx, dy);
    // A string sags: push the control point sideways from the midpoint,
    // always towards the bottom of the page (or right, for vertical strings).
    let nx = -dy / len;
    let ny = dx / len;
    if (ny < 0 || (ny === 0 && nx < 0)) { nx = -nx; ny = -ny; }
    const sag = len * 0.07;
    const d = `M${a.x},${a.y} Q${(a.x + b.x) / 2 + nx * sag},${(a.y + b.y) / 2 + ny * sag} ${b.x},${b.y}`;

    // Dashed strings cannot animate their own dash offset, so a solid copy
    // inside a mask reveals each string from one end to the other.
    const mask = el("mask", { id: `reveal-${i}`, maskUnits: "userSpaceOnUse", x: 0, y: 0, width: origin.width, height: origin.height });
    const reveal = el("path", { d, pathLength: 1, class: "reveal", fill: "none" });
    reveal.style.animationDelay = `${0.15 + i * 0.09}s`;
    mask.append(reveal);
    defs.append(mask);

    const g = el("g", { mask: `url(#reveal-${i})`, "data-from": from, "data-to": to });
    g.append(el("path", { d, class: kind }));
    svg.append(g);
  });

  svg.classList.toggle("settled", drawnOnce);
  drawnOnce = true;
}

function light(id) {
  svg.classList.toggle("focus", Boolean(id));
  for (const g of svg.querySelectorAll("g")) {
    g.classList.toggle("lit", g.dataset.from === id || g.dataset.to === id);
  }
}

for (const item of map.querySelectorAll("[data-house]")) {
  const id = item.dataset.house;
  item.addEventListener("pointerenter", () => light(id));
  item.addEventListener("pointerleave", () => light(null));
  item.addEventListener("focusin", () => light(id));
  item.addEventListener("focusout", () => light(null));
}

new ResizeObserver(draw).observe(map);
document.fonts.ready.then(draw);
