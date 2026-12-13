//! The base kosmos: the official apps a kosmos chooses, wearing a look.

const std = @import("std");
const kosm_look = @import("kosm_look");

/// Every official app; a kosmos returns one, built with `from`.
pub const Base = @import("Base.zig");
/// System settings that are no look's (keyboard layouts, the editor), handed to every app
/// having them by `Base.setSettings`.
pub const Settings = @import("Settings.zig");
/// The look the base wears: a theme, fonts and design values (`kosm_look.Look`).
pub const Look = kosm_look.Look;
/// A look's fonts (`kosm_look.Fonts`).
pub const Fonts = kosm_look.Fonts;
/// A look's design values, set once for every app having them (`kosm_look.Values`).
pub const Values = kosm_look.Values;
/// How `Look.fromTraits` turns a source's traits into the look's values (`kosm_look.Mapping`).
pub const Mapping = kosm_look.Mapping;
/// The chosen apps wearing a look.
pub const from = Base.from;
/// The chosen apps wearing a look with another theme, which may be known only at run time.
pub const fromTheme = Base.fromTheme;
/// The base itself as a kosmos, `kosm apply kosm_base`: every app in the literal look
/// (`Look.default`). It fails where an app edits a file the machine lacks (a game not installed).
pub fn kosmos() Base {
    return from(.default, .all);
}

/// Which of the base's apps a kosmos turns on: `.all`, `.none`, `.{ .only = &.{ .kitty } }` or
/// `.{ .except = &.{ .zen } }`.
pub const Apps = Base.Apps;

test {
    std.testing.refAllDecls(@This());
    std.testing.refAllDecls(Base);
}
