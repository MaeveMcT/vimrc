import { VERSION, type ExtensionAPI } from "@earendil-works/pi-coding-agent";
import { truncateToWidth } from "@earendil-works/pi-tui";

const crab = [
  "   _       _",
  String.raw`  ( \ o o / )`,
  String.raw`   \ (._.) /`,
  "    /|___|\\",
];

const penguin = [
  "      _._",
  "     (o o)",
  "    /( v )\\",
  "     ^^ ^^",
];

export default function (pi: ExtensionAPI) {
  pi.on("session_start", (_event, ctx) => {
    if (ctx.mode !== "tui" || pi.getSettings().quietStartup === true) return;

    const guest = Math.random() < 0.05;
    const mascot = guest ? penguin : crab;
    ctx.ui.setHeader(() => ({
      render(width) {
        const theme = ctx.ui.theme;
        const title = `${theme.fg("accent", "  pi")} ${theme.fg("muted", `v${VERSION}`)}`;
        const hint = theme.fg("muted", "  /hotkeys for shortcuts");
        const art = width >= 14
          ? mascot.map((line) => theme.fg(guest ? "mdLink" : "error", line))
          : [];
        return [...art, title, hint].map((line) => truncateToWidth(line, width));
      },
      invalidate() {},
    }));
  });
}
