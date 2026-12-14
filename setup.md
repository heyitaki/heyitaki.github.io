---
layout: default
title: Setup
permalink: /setup
sitemap: false
---

<style type="text/css" media="screen">
  .setup pre { white-space: pre-wrap; word-break: break-all; }
  .setup button { font: inherit; padding: 6px 16px; border-radius: 6px; cursor: pointer; }
</style>

<div class="home-content setup">
  <p>Sets up a new Mac. Paste this into Terminal and stay nearby for the sign-ins.</p>
  <pre><code id="setup-command">/bin/bash -c "$(curl -fsSL https://akshath.me/setup.sh)"</code></pre>
  <button type="button" onclick="navigator.clipboard.writeText(document.getElementById('setup-command').textContent).then(() => { this.textContent = 'Copied' })">Copy</button>
</div>
