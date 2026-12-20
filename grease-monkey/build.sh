#!/usr/bin/env bash
# Génère set-twitter-logo.user.js : en-tête userscript + content.js de l'extension.
# Une seule source (content.js) : relancer ce script après chaque modification.
set -euo pipefail
cd "$(dirname "$0")"

{
cat <<'HEADER'
// ==UserScript==
// @name        Change Twitter Logo Back
// @namespace   Violentmonkey Scripts
// @match       *://twitter.com/*
// @match       *://x.com/*
// @run-at      document-start
// @grant       none
// @license     WTFPL
// @version     1.0.20
// @description Replaces the X logo and favicon with the blue bird
// @homepageURL https://github.com/TaYaKi71751/set-twitter-logo
// @supportURL  https://github.com/TaYaKi71751/set-twitter-logo/issues
// ==/UserScript==

// Generated from Shared (Extension)/Resources/content.js in the repository above.

HEADER
cat "../Shared (Extension)/Resources/content.js"
} > set-twitter-logo.user.js

node --check set-twitter-logo.user.js
echo "OK : set-twitter-logo.user.js"
