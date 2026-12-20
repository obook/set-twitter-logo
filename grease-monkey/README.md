# Userscript for Violentmonkey

Replaces the X logo and favicon with the blue bird on x.com and
twitter.com. It runs the same code as the browser extension.

## Install

1. Install Violentmonkey in your browser.
2. Open the Violentmonkey dashboard and create a new script.
3. Replace its content with `set-twitter-logo.user.js` and save.
4. Reload x.com.

## For developers: do not edit the .user.js file

`set-twitter-logo.user.js` is generated. It is the userscript header
(the `// ==UserScript==` block) followed by a verbatim copy of
`../Shared (Extension)/Resources/content.js`. The extension and the
userscript therefore share one source, and a fix made once reaches both.

`build.sh` does the generation:

1. It writes the userscript header (name, `@match`, `@run-at`, `@grant`,
   `@version`...). The header lives inside `build.sh`.
2. It appends `content.js` after the header.
3. It runs `node --check` on the result, so a syntax error stops the
   build.

To change the logic, edit `content.js`, then run `./build.sh` and commit
both files. To change the metadata (for example `@version`), edit the
header in `build.sh`. Requirements: bash and node.

### Updating without build.sh

The result is plain text, so you can rebuild it by hand:

1. Keep the header of `set-twitter-logo.user.js`: every line from
   `// ==UserScript==` to `// ==/UserScript==`, plus the blank line after
   it. Edit `@version` there if needed.
2. Delete everything below that blank line.
3. Paste the full content of `../Shared (Extension)/Resources/content.js`
   in its place.
4. Check the syntax with `node --check set-twitter-logo.user.js`.

If you changed the header by hand, copy the same change into `build.sh`,
or the next build will overwrite it.
