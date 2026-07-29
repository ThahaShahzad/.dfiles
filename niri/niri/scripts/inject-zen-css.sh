#!/bin/bash
TARGET_CSS="/home/thaha/.cache/noctalia/zen-browser/zen-userChrome.css"

sed -i '/^\/\* --- INJECTED ZEN THEME FIX --- \*\//,$d' "$TARGET_CSS"

CSS_CONTENT='
/* --- INJECTED ZEN THEME FIX --- */
:root {
  --zen-colors-primary-foreground: var(--text) !important;
  --zen-colors-secondary-foreground: var(--secondary) !important;
  --zen-colors-tertiary-foreground: var(--text) !important;
  --zen-secondary-btn-color: var(--text) !important;
  --newtab-text-primary-color: var(--text) !important;
  --button-text-color: var(--text) !important;
  --lwt-text-color: var(--text) !important;
  --toolbar-field-color: var(--text) !important;
  --toolbar-field-focus-color: var(--text) !important;
  --sidebar-text-color: var(--text) !important;
  --arrowpanel-color: var(--text) !important;
  --panel-color: var(--text) !important;
  --context-color: var(--text) !important;
  --menu-color: var(--text) !important;
  --lwt-panel-color: var(--text) !important;
  --arrowpanel-background: var(--overlay) !important;
  --panel-background: var(--overlay) !important;
  --lwt-panel-background: var(--overlay) !important;
  --zen-branding-bg-reverse: var(--text) !important;
  --zen-branding-bg: var(--base) !important;
  --toolbar-field-background-color: var(--surface) !important;
  --toolbar-field-focus-background-color: var(--surface) !important;
  --lwt-toolbar-field-background-color: var(--surface) !important;
  --lwt-toolbar-field-focus: var(--surface) !important;
  --zen-urlbar-background: var(--surface) !important;
  --zen-urlbar-background-base: var(--surface) !important;
  --zen-urlbar-background-transparent: transparent !important;
  --zen-navigator-toolbox-background: var(--base) !important;
  --zen-colors-border: var(--surface) !important;
  --zen-colors-border-contrast: var(--surface) !important;
  --zen-input-border-color: var(--surface) !important;
  --lwt-toolbar-field-border-color: var(--surface) !important;
  --zen-appcontent-border: 1px solid var(--surface) !important;
}

#zen-sidebar, .tab-label, .tab-text, .tab-title, .tabbrowser-tab { color: var(--text) !important; }

#zen-create-new-button, .sidebar-action-button {
  background-color: var(--overlay) !important;
  color: var(--primary) !important;
  border: 1px solid var(--subtle) !important;
}

#zen-create-new-button:hover, .sidebar-action-button:hover {
  background-color: var(--muted) !important;
  color: var(--text) !important;
}

#zen-workspaces-button { background-color: var(--surface) !important; }

#urlbar, #urlbar-background, #urlbar-input-container, .urlbar-input-box {
  background-color: var(--surface) !important;
  background: var(--surface) !important;
  color: var(--text) !important;
  border-color: var(--overlay) !important;
}

#urlbar[focused="true"] > #urlbar-background {
  background-color: var(--surface) !important;
  background: var(--surface) !important;
  box-shadow: none !important;
  border: 1px solid var(--overlay) !important;
}

#urlbar-input, .urlbar-input, .searchbar-textbox, .urlbarView-row {
  color: var(--text) !important;
}

.tab-secondary-label { color: var(--secondary) !important; opacity: 0.7; }
.tab-icon-image, .toolbarbutton-icon, #zen-sidebar .toolbarbutton-icon { fill: var(--text) !important; }

/* CONTRAST FIXES - High priority text colors */
#tabbrowser-tabs .tab-label, #tabbrowser-tabs .tab-text, #tabbrowser-tabs .tab-title { color: var(--text) !important; }
.tab-content { color: var(--text) !important; }
.tab-label-container { color: var(--text) !important; }
.titlebar-placeholder { color: var(--text) !important; }

/* All text in chrome UI should be readable */
* { text-shadow: none !important; }

/* Context menu and popups */
menupopup, menu, menuitem, popup, panel, tooltip { color: var(--text) !important; }
menubar, menubar > menu { color: var(--text) !important; }

/* Input fields */
input, textarea, search-input { color: var(--text) !important; background: var(--surface) !important; }

/* Bookmarks and history sidebar */
#bookmarks-view, #history-panel, #placeContent, tree { color: var(--text) !important; }

/* Dialogs and modals */
dialog, window[type="dialog"], .dialog { color: var(--text) !important; background: var(--base) !important; }

/* Tooltips */
tooltip, #tooltip { color: var(--text) !important; background: var(--overlay) !important; }

/* Force primary text color on all interactive elements */
button, .button, .btn, toolbarbutton { color: var(--text) !important; }

/* URL bar text - critical */
#urlbar-input, .urlbar-input, #urlbar .urlbar-input-box, .urlbar-input-box { 
  color: var(--text) !important; 
  caret-color: var(--primary) !important;
}

/* Sidebar text */
#sidebar, #sidebar-header, #sidebar-title { color: var(--text) !important; }

/* Zen-specific UI elements */
.zen-sidebar-tree-item, .zen-sidebar-item, .zen-sidebar-section-header { color: var(--text) !important; }

/* Tab strip */
#tabbrowser-tabs, .tab-stack, .tab-group, .tab-content { color: var(--text) !important; }
.tab-background:not([selected]) { color: var(--secondary) !important; }
'

echo "$CSS_CONTENT" >> "$TARGET_CSS"
