#!/bin/bash
TARGET_CSS="/home/thaha/.cache/noctalia/zen-browser/zen-userChrome.css"

CSS_CONTENT='
/* === SIDEBAR FIXES === */

/* Fix for inactive sidebar tab text color */
.tab-label {
  color: var(--text) !important;
}

/* Secondary text in sidebar tabs */
.tab-secondary-label {
  color: var(--secondary) !important;
  opacity: 0.7;
}

/* Icons in sidebar tabs */
.tab-icon-image {
  fill: var(--text) !important;
}

/* Sidebar background - use base color */
#TabsToolbar,
#zen-sidebar-top-buttons,
#zen-sidebar-bottom-buttons,
#zen-sidebar-splitview-container {
  background-color: var(--base) !important;
}

/* Tab background colors */
.tabbrowser-tab {
  background-color: transparent !important;
}

/* Selected/active tab background */
.tab-background[selected=""],
.tab-background[visuallyselected=""] {
  background: var(--overlay) !important;
}

/* Hover state for tabs */
.tabbrowser-tab:hover .tab-background {
  background: var(--surface) !important;
}

/* Sidebar separator/indicator */
#zen-current-workspace-indicator {
  color: var(--text) !important;
}

/* === SIDEBAR MENUS & POPUPS === */

/* Sidebar context menus and popups */
menupopup,
.popup-internal-box,
panel {
  background-color: var(--overlay) !important;
  color: var(--text) !important;
  border: 1px solid var(--muted) !important;
}

/* Menu items */
menuitem,
menu {
  color: var(--text) !important;
  background-color: transparent !important;
}

/* Menu item hover */
menuitem:hover,
menu:hover {
  background-color: var(--surface) !important;
  color: var(--text) !important;
}

/* Disabled menu items */
menuitem[disabled="true"] {
  color: var(--secondary) !important;
  opacity: 0.5;
}

/* Zen workspace/space menu */
#zen-workspaces-button[open] {
  background-color: var(--overlay) !important;
}

#zen-workspaces-button .subviewbutton {
  color: var(--text) !important;
}

/* Workspace menu items - force light text on dark */
.subview-subheader,
.panel-subview-body > label,
.panel-subview-body > description {
  color: var(--text) !important;
}

/* Workspace menu entries */
.subviewbutton {
  color: var(--text) !important;
}

.subviewbutton:hover {
  background-color: var(--surface) !important;
}

/* Arrow panels and dropdowns */
.arrowbox {
  background-color: var(--overlay) !important;
  color: var(--text) !important;
}

/* === SEARCH/URL BAR FIXES - COMPREHENSIVE === */

/* URL bar and all children - force transparent */
#urlbar,
#urlbar * {
  background: transparent !important;
}

/* URL bar container wrapper */
#urlbar-container {
  background: transparent !important;
}

/* URL bar background - most aggressive targeting */
#urlbar-background,
.urlbar-background,
#urlbar-input-container,
.urlbar-input-container,
#urlbar > .urlbar-input-box,
#urlbar > box,
#urlbar > hbox {
  background: var(--base) !important;
  background-color: var(--base) !important;
  border: 1px solid var(--muted) !important;
  box-shadow: none !important;
}

/* URL bar text input - force dark */
.urlbar-input-box,
#urlbar-input,
.urlbar-input,
.urlbar-scheme,
.urlbar-scheme-text,
#urlbar-input::placeholder {
  color: var(--text) !important;
  background: transparent !important;
}

/* URL bar placeholder */
#urlbar-input::placeholder,
.urlbar-input::placeholder {
  color: var(--secondary) !important;
  opacity: 0.6;
}

/* URL bar focused state */
#urlbar[focused="true"] #urlbar-background,
#urlbar[focused="true"] .urlbar-background,
#urlbar[focused="true"] #urlbar-input-container {
  background: var(--surface) !important;
  background-color: var(--surface) !important;
  border: 1px solid var(--primary) !important;
}

/* URL bar hover state */
#urlbar:hover #urlbar-background,
#urlbar:hover #urlbar-input-container {
  background: var(--surface) !important;
}

/* URL bar results dropdown container */
.urlbarView,
#PopupAutoComplete,
#PopupAutoCompleteRichResult,
.autocomplete-richlistbox {
  background: var(--overlay) !important;
  background-color: var(--overlay) !important;
  border: 1px solid var(--muted) !important;
  color: var(--text) !important;
}

/* URL bar result rows */
.urlbarView-row,
.autocomplete-richlistitem {
  color: var(--text) !important;
  background: transparent !important;
  background-color: transparent !important;
}

/* URL bar result hover */
.urlbarView-row:hover,
.autocomplete-richlistitem:hover {
  background: var(--surface) !important;
  background-color: var(--surface) !important;
}

/* URL bar result selected */
.urlbarView-row[selected=""],
.autocomplete-richlistitem[selected="true"] {
  background: var(--muted) !important;
  background-color: var(--muted) !important;
}

/* URL text in results */
.urlbarView-url,
.ac-url {
  color: var(--primary) !important;
}

/* Title text in results */
.urlbarView-title,
.ac-title {
  color: var(--text) !important;
}

/* Action buttons in URL bar */
.urlbarView-action,
.ac-action {
  color: var(--secondary) !important;
}

/* Search mode indicator */
#urlbar-search-mode-indicator {
  background: var(--muted) !important;
  background-color: var(--muted) !important;
  color: var(--text) !important;
}

/* Search engine icon container */
#urlbar-search-engine-choices {
  background: transparent !important;
}

/* Identity icon box (secure site indicator) */
#identity-icon-box {
  background: transparent !important;
  color: var(--text) !important;
}

/* Identity box (whole left side) */
#identity-box {
  background: transparent !important;
  color: var(--text) !important;
}

/* Page action buttons (right side of URL bar) */
#page-action-buttons {
  background: transparent !important;
}

.urlbar-page-action {
  background: transparent !important;
  color: var(--secondary) !important;
}

.urlbar-page-action:hover {
  background: var(--surface) !important;
  color: var(--text) !important;
}

/* === NAVIGATION BAR FIXES === */

/* Navigation bar background */
#nav-bar,
#nav-bar * {
  background: var(--base) !important;
  background-color: var(--base) !important;
}

/* Toolbar buttons */
.toolbarbutton-1 {
  color: var(--text) !important;
  fill: var(--primary) !important;
  background: transparent !important;
}

/* Toolbar button hover */
.toolbarbutton-1:hover {
  background: var(--surface) !important;
  background-color: var(--surface) !important;
}

/* === WORKSPACE BUTTON FIXES === */

#zen-workspaces-button {
  background: var(--surface) !important;
  background-color: var(--surface) !important;
  color: var(--text) !important;
}

#zen-workspaces-button:hover {
  background: var(--overlay) !important;
  background-color: var(--overlay) !important;
}

/* === CONTEXT MENUS (right-click) === */

/* Context menu background */
#contentAreaContextMenu,
#tabContextMenu,
#toolbar-context-menu {
  background: var(--overlay) !important;
  background-color: var(--overlay) !important;
  color: var(--text) !important;
  border: 1px solid var(--muted) !important;
}

/* Context menu items */
#contentAreaContextMenu menuitem,
#tabContextMenu menuitem,
#toolbar-context-menu menuitem {
  color: var(--text) !important;
  background: transparent !important;
}

/* Context menu item hover */
#contentAreaContextMenu menuitem:hover,
#tabContextMenu menuitem:hover,
#toolbar-context-menu menuitem:hover {
  background: var(--surface) !important;
  background-color: var(--surface) !important;
}

/* Context menu separators */
menuseparator {
  border-color: var(--muted) !important;
}'

# Remove existing injected CSS (everything after line 48) and re-inject
head -n 48 "$TARGET_CSS" > "${TARGET_CSS}.tmp"
echo "$CSS_CONTENT" >> "${TARGET_CSS}.tmp"
mv "${TARGET_CSS}.tmp" "$TARGET_CSS"

echo "Zen Browser CSS updated with AMOLED search bar colors"
