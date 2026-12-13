//! System settings several apps share that are no look's: the user's own, set by their kosmos
//! and handed to every app having them by `Base.setSettings`. Every value left null is not
//! written, so each program's own default applies.

const kosm = @import("kosm");

/// Keyboard layouts, variants and options: Hyprland's `input.kb_*`. null: not written.
keyboard: ?kosm.Keyboard = null,
/// The terminal editor programs open files in: kitty's `editor`. null: not written.
editor: ?[]const u8 = null,
