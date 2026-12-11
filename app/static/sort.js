document.addEventListener("DOMContentLoaded", () => {
  document.querySelectorAll("table.sortable").forEach(makeSortable);
});

function makeSortable(table) {
  const header = table.rows[0];
  [...header.cells].forEach((th, col) => {
    if (th.textContent.trim() === "") return;            // the Edit/Delete column has no title
    th.style.cursor = "pointer";
    th.style.userSelect = "none";
    th.title = "Click to sort";
    th.addEventListener("click", () => sortBy(table, th, col));
  });
}

// The value to sort on: data-sort="..." if the cell has it, otherwise its text.
function cellValue(row, col) {
  const cell = row.cells[col];
  return cell ? (cell.dataset.sort ?? cell.textContent).trim() : "";
}

// "$1,234.50" -> 1234.5, "#12" -> 12; anything else -> null
function asNumber(text) {
  const cleaned = text.replace(/[$#,\s]/g, "");
  return cleaned !== "" && !isNaN(cleaned) ? Number(cleaned) : null;
}

const isBlank = text => text === "" || text === "—";

function sortBy(table, th, col) {
  const header = table.rows[0];
  const body = table.tBodies[0];
  const rows = [...body.rows].filter(r => r !== header);
  // Rows with a merged cell (Total, "No reviews.") are not data: keep them at the bottom.
  const data = rows.filter(r => ![...r.cells].some(c => c.colSpan > 1));
  const fixed = rows.filter(r => !data.includes(r));

  // Toggle the direction and move the ▲/▼ marker to this header.
  const dir = th.dataset.dir === "asc" ? "desc" : "asc";
  [...header.cells].forEach(c => {
    delete c.dataset.dir;
    c.textContent = c.textContent.replace(/ [▲▼]$/, "");
  });
  th.dataset.dir = dir;
  th.textContent += dir === "asc" ? " ▲" : " ▼";

  // A column is numeric only if every non-blank value in it is a number.
  const numeric = data.every(r => {
    const v = cellValue(r, col);
    return isBlank(v) || asNumber(v) !== null;
  });
  const sign = dir === "asc" ? 1 : -1;

  data.sort((a, b) => {
    const x = cellValue(a, col), y = cellValue(b, col);
    if (isBlank(x) || isBlank(y)) return isBlank(x) - isBlank(y);   // blanks always last
    const diff = numeric ? asNumber(x) - asNumber(y)
                         : x.localeCompare(y, undefined, { numeric: true, sensitivity: "base" });
    return sign * diff;
  });
  [...data, ...fixed].forEach(r => body.appendChild(r));
}