module.exports = {
  // Top-level area from path like "10 - Fun/..." -> "Fun"
  area(tp) {
    const folder = tp.file.folder(true) || "";
    const top = (folder.split("/")[0] || "").trim();
    return top.replace(/^\d+\s*-\s*/, "");
  },

  // Project name from the current folder (last segment of the path)
  project(tp) {
    const folder = tp.file.folder(true) || "";
    const last = (folder.split("/").pop() || "").trim();
    return last || "Project";
  },

  // Pull year/quarter/week from the file title when possible
  yearFromTitle(tp) {
    const m = (tp.file.title || "").match(/(19|20)\d{2}/);
    return m ? m[0] : tp.date.now("YYYY");
  },

  quarterFromTitle(tp) {
    const m = (tp.file.title || "").match(/\bQ([1-4])\b/i);
    return m ? `Q${m[1]}` : `Q${Math.floor((parseInt(tp.date.now("M")) - 1) / 3) + 1}`;
  },

  weekFromTitle(tp) {
    const m = (tp.file.title || "").match(/\bWeek\s+(\d{1,2})\b/i);
    if (m) return String(parseInt(m[1], 10)).padStart(2, "0");
    return tp.date.now("WW"); // ISO week
  },

  // Simple prompt helper
  async ask(tp, question, def = "") {
    return await tp.system.prompt(question, def);
  }
};
