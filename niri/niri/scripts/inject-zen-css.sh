#!/bin/bash
TARGET_CSS="/home/thaha/.cache/noctalia/zen-browser/zen-userChrome.css"
CSS_CONTENT='
/* Fix for inactive sidebar tab text color */
.tab-label {
  color: var(--text) !important;
}

/* Optional: Ensure secondary text (like container names or muted info) is visible */
.tab-secondary-label {
  color: var(--secondary) !important;
  opacity: 0.7;
}

/* Ensure icons in the sidebar also use the text color or primary color */
.tab-icon-image {
  fill: var(--text) !important;
}'

# Insert CSS after line 48 using the read (r) command and a here-string
sed -i '48r /dev/stdin' "$TARGET_CSS" <<< "$CSS_CONTENT"

