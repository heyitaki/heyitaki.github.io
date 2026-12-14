---
layout: default
title: Set up a Mac
permalink: /setup
sitemap: false
---

<style type="text/css" media="screen">
  /* Layout and type follow the Cataclysm page: grey back link, Inter title. The command sits in a mock
     Terminal window that stays dark in both themes, with its copy button in the window's empty corner. */
  .setup, .setup-back { --muted: rgb(116, 121, 126); --muted-hover: rgb(51, 56, 60); }
  .setup-back { font-family: Inter, -apple-system, sans-serif; font-size: 15px; margin-bottom: 18px; }
  /* :root ties the theme's dark-mode link color, and this later rule wins. */
  :root .setup-back a { color: var(--muted); }
  :root .setup-back a:hover { color: var(--muted-hover); }
  .setup h1 { font-size: 25.6px; line-height: 1; color: #000; margin-bottom: 22px; }
  .setup .window { position: relative; margin: 26px 0 22px; border-radius: 11px; overflow: hidden; background: #1c1d21; border: 1px solid #33363d; box-shadow: 0 18px 40px rgba(0, 0, 0, .28), 0 2px 6px rgba(0, 0, 0, .2); }
  .setup .titlebar { position: relative; height: 30px; display: flex; align-items: center; padding: 0 12px; background: #2a2b30; border-bottom: 1px solid #111; }
  .setup .dot { width: 12px; height: 12px; border-radius: 50%; margin-right: 8px; }
  .setup .titlebar .title { position: absolute; left: 0; right: 0; text-align: center; font: 500 12.5px Inter, -apple-system, sans-serif; color: #9aa0a6; pointer-events: none; }
  /* Break inside a word only when it cannot fit a line, and leave room below the command for the copy button. */
  .setup .screen { padding: 18px 18px 64px; font-family: Menlo, "SF Mono", monospace; font-size: 13.5px; line-height: 1.6; color: #e6e8eb; white-space: pre-wrap; overflow-wrap: anywhere; }
  /* Generated content, so a hand selection never copies the prompt. Safari ignores unprefixed user-select. */
  .setup .screen::before { content: "~ % "; color: #7fd17f; }
  .setup .caret { display: inline-block; width: 8px; height: 16px; margin-left: 2px; vertical-align: -3px; background: #e6e8eb; }
  .setup .copy { position: absolute; right: 12px; bottom: 12px; height: 28px; padding: 0 10px; display: inline-flex; align-items: center; cursor: pointer; font: 500 12.5px Inter, -apple-system, sans-serif; color: #c7cbd1; background: #25272c; border: 1px solid #3a3d44; border-radius: 6px; transition: color .15s, background .15s; }
  .setup .copy:hover { color: #fff; background: #2e3036; }
  .setup .copy span { display: inline-flex; align-items: center; gap: 6px; }
  .setup .copy .done, .setup .copy.copied .idle { display: none; }
  .setup .copy.copied .done { display: inline-flex; }
  .setup .copy.copied { color: #7fd17f; border-color: #2f5a35; }
  .setup .note { font-family: Inter, -apple-system, sans-serif; font-size: 13.5px; color: var(--muted); }
  @media (prefers-color-scheme: dark) {
    :root:not([data-theme="light"]) :is(.setup, .setup-back) { --muted: #9aa0a6; --muted-hover: #c7cbd1; }
    :root:not([data-theme="light"]) .setup h1 { color: inherit; }
  }
  :root[data-theme="dark"] :is(.setup, .setup-back) { --muted: #9aa0a6; --muted-hover: #c7cbd1; }
  :root[data-theme="dark"] .setup h1 { color: inherit; }
</style>

<script>
  function copySetup(button) {
    const command = document.getElementById('setup-command');
    navigator.clipboard.writeText(command.textContent).then(() => {
      button.classList.add('copied');
      clearTimeout(button.timer);
      button.timer = setTimeout(() => button.classList.remove('copied'), 2000);
    }, () => getSelection().selectAllChildren(command)); // Refused: select it for Cmd-C.
  }
</script>

<p class="setup-back"><a href="/">← Home</a></p>

<div class="home-content setup">

<h1>Set up a Mac</h1>

<p>My apps, tools and settings on a new Mac, from one command.</p>

<div class="window">
  <div class="titlebar"><i class="dot" style="background:#ff5f57"></i><i class="dot" style="background:#febc2e"></i><i class="dot" style="background:#28c840"></i><span class="title">Terminal</span></div>
  <div class="screen"><span id="setup-command">/bin/bash -c "$(curl -fsSL https://akshath.me/setup.sh)"</span><span class="caret"></span></div>
  <button class="copy" type="button" aria-live="polite" onclick="copySetup(this)"><span class="idle"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><rect x="5.5" y="5.5" width="8" height="8" rx="1.8" fill="none" stroke="currentColor" stroke-width="1.4"/><path d="M10.5 3.6V3.3A1.8 1.8 0 0 0 8.7 1.5H3.3A1.8 1.8 0 0 0 1.5 3.3v5.4a1.8 1.8 0 0 0 1.8 1.8h.3" fill="none" stroke="currentColor" stroke-width="1.4"/></svg>Copy</span><span class="done"><svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><path d="M3 8.5l3.2 3L13 4.5" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/></svg>Copied</span></button>
</div>

<p class="note">Paste it into Terminal. It asks for your password once, then for a few sign-ins. Re-run it any time to pick up changes.</p>

</div>
