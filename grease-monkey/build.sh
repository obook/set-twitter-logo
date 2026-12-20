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
// @version     1.0.22
// @description Brings back the Twitter blue bird logo and favicon on x.com (replaces the X logo)
// @name:fr     Retour du logo Twitter
// @description:fr Remplace le logo X et la favicon par l'oiseau bleu de Twitter sur x.com
// @homepageURL https://github.com/TaYaKi71751/set-twitter-logo
// @supportURL  https://github.com/TaYaKi71751/set-twitter-logo/issues
// ==/UserScript==

// Generated from Shared (Extension)/Resources/content.js in the repository above.

HEADER
cat "../Shared (Extension)/Resources/content.js"
} > set-twitter-logo.user.js

node --check set-twitter-logo.user.js
echo "OK : set-twitter-logo.user.js"
