//! Every official app the kosmos chose, each from a look's theme with its fonts and shared
//! values. A kosmos returns this after overriding single values.

const Base = @This();

const std = @import("std");
const kosm = @import("kosm");
const kosm_adwsteamgtk = @import("kosm_adwsteamgtk");
const kosm_blender = @import("kosm_blender");
const kosm_commet = @import("kosm_commet");
const kosm_counter_strike = @import("kosm_counter_strike");
const kosm_counter_strike_2 = @import("kosm_counter_strike_2");
const kosm_cursor = @import("kosm_cursor");
const kosm_dunst = @import("kosm_dunst");
const kosm_equibop = @import("kosm_equibop");
const kosm_fastfetch = @import("kosm_fastfetch");
const kosm_firefox = @import("kosm_firefox");
const kosm_fontconfig = @import("kosm_fontconfig");
const kosm_foot = @import("kosm_foot");
const kosm_ghostty = @import("kosm_ghostty");
const kosm_gtk = @import("kosm_gtk");
const kosm_hyprland = @import("kosm_hyprland");
const kosm_hyprmouse = @import("kosm_hyprmouse");
const kosm_hyprpaper = @import("kosm_hyprpaper");
const kosm_hyprtoolkit = @import("kosm_hyprtoolkit");
const kosm_icons = @import("kosm_icons");
const kosm_kde = @import("kosm_kde");
const kosm_kitty = @import("kosm_kitty");
const kosm_nvim = @import("kosm_nvim");
const kosm_oh_my_posh = @import("kosm_oh_my_posh");
const kosm_qtct = @import("kosm_qtct");
const kosm_tuios = @import("kosm_tuios");
const kosm_vicinae = @import("kosm_vicinae");
const kosm_wlr_which_key = @import("kosm_wlr_which_key");
const kosm_zen = @import("kosm_zen");

const kosm_look = @import("kosm_look");
const Fonts = kosm_look.Fonts;
const Look = kosm_look.Look;
const Values = kosm_look.Values;
const Settings = @import("Settings.zig");

/// Steam's custom CSS for its Adwaita skin. null: not riced.
adwsteamgtk: ?kosm_adwsteamgtk.App,
/// Blender's interface theme preset. null: not riced.
blender: ?kosm_blender.App,
/// Commet's custom theme, selected in its preferences; needs its shared_preferences.json.
/// null: not riced.
commet: ?kosm_commet.App,
/// Counter-Strike 1.6's menu colors and font; needs the game's TrackerScheme.res. null: not riced.
counter_strike: ?kosm_counter_strike.App,
/// Counter-Strike 2's UI font. null: not riced.
counter_strike_2: ?kosm_counter_strike_2.App,
/// A cursor theme in the theme's colors (Bibata), which GTK and Hyprland pick. null: not riced.
cursor: ?kosm_cursor.App,
/// dunst's notifications. null: not riced.
dunst: ?kosm_dunst.App,
/// Equibop's theme over Material Discord: colors, font and rounding. null: not riced.
equibop: ?kosm_equibop.App,
/// fastfetch's whole config: its layout and colors. null: not riced.
fastfetch: ?kosm_fastfetch.App,
/// Pages in Firefox-based browsers, in the colors and font, through kosm's extension; Kosm Live
/// in every Zen profile, which also makes `zen`'s prefs live. null: not riced.
firefox: ?kosm_firefox.App,
/// fontconfig's default families. null: not riced.
fontconfig: ?kosm_fontconfig.App,
/// foot's colors and fonts. null: not riced.
foot: ?kosm_foot.App,
/// Ghostty's colors and fonts. null: not riced.
ghostty: ?kosm_ghostty.App,
/// GTK 4 (libadwaita) and GTK 3 (adw-gtk3) colors. null: not riced.
gtk: ?kosm_gtk.App,
/// Hyprland's colors and font. null: not riced.
hyprland: ?kosm_hyprland.App,
/// hyprmouse's overlay; needs its hyprmouse.conf. null: not riced.
hyprmouse: ?kosm_hyprmouse.App,
/// hyprpaper's wallpapers, which the kosmos sets; with none, nothing is written. null: not riced.
hyprpaper: ?kosm_hyprpaper.App,
/// hyprtoolkit apps' colors and fonts. null: not riced.
hyprtoolkit: ?kosm_hyprtoolkit.App,
/// An icon theme in the theme's colors (BeautyLine), which GTK, KDE, Qt and hyprtoolkit pick.
/// null: not riced.
icons: ?kosm_icons.App,
/// KDE's color scheme and kdeglobals. null: not riced.
kde: ?kosm_kde.App,
/// kitty's colors and font. null: not riced.
kitty: ?kosm_kitty.App,
/// Neovim's highlight groups and terminal colors. null: not riced.
nvim: ?kosm_nvim.App,
/// Oh My Posh's whole prompt config: its layout and palette. null: not riced.
oh_my_posh: ?kosm_oh_my_posh.App,
/// qt5ct's and qt6ct's color schemes; needs their configs. null: not riced.
qtct: ?kosm_qtct.App,
/// tuios' theme; needs its config.toml. null: not riced.
tuios: ?kosm_tuios.App,
/// Vicinae's theme and font; needs its settings.json. null: not riced.
vicinae: ?kosm_vicinae.App,
/// wlr-which-key's colors, font and frame; needs its config.yaml. null: not riced.
wlr_which_key: ?kosm_wlr_which_key.App,
/// Zen Browser's colors, logo and prefs. null: not riced.
zen: ?kosm_zen.App,
/// The theme every app was built from, as `kosm colors` shows it. Changing it changes no app:
/// to recolor them, build the base again from a changed theme.
theme: kosm.Theme,

/// One of the base's apps, named as its field.
pub const App = enum {
    adwsteamgtk,
    blender,
    commet,
    counter_strike,
    counter_strike_2,
    cursor,
    dunst,
    equibop,
    fastfetch,
    firefox,
    fontconfig,
    foot,
    ghostty,
    gtk,
    hyprland,
    hyprmouse,
    hyprpaper,
    hyprtoolkit,
    icons,
    kde,
    kitty,
    nvim,
    oh_my_posh,
    qtct,
    tuios,
    vicinae,
    wlr_which_key,
    zen,
};

/// Which of the base's apps a kosmos turns on; the others are null and never applied.
/// A list may name an app twice.
pub const Apps = union(enum) {
    /// Every app.
    all,
    /// No app; for a kosmos made only of apps of its own.
    none,
    /// Only the listed apps.
    only: []const App,
    /// Every app but the listed ones.
    except: []const App,

    /// Whether `app` is on.
    pub fn has(apps: Apps, app: App) bool {
        return switch (apps) {
            .all => true,
            .none => false,
            .only => |list| std.mem.findScalar(App, list, app) != null,
            .except => |list| std.mem.findScalar(App, list, app) == null,
        };
    }
};

comptime {
    const apps = @typeInfo(App).@"enum".field_names;
    const fields = @typeInfo(Base).@"struct".field_names;
    // Every field but the last, `theme`, is an app.
    if (apps.len != fields.len - 1) @compileError("Base.App must name every app field of Base, in order");
    for (apps, fields[0..apps.len]) |app, field| {
        if (!std.mem.eql(u8, app, field)) @compileError("Base.App must name every app field of Base, in order");
    }
}

/// The `apps` chosen, each from its `from(look.theme)`, with the look's fonts wherever an app
/// has fonts (every family for apps taking fallbacks, the first for apps taking one, and the
/// size for terminals, notifications, the launcher and GTK, moved by its deltas for menus,
/// headings and small text) and each of its values set in every app having that setting. A
/// look's changes to single apps beyond that are made afterwards, by its `_base` package.
pub fn from(look: Look, apps: Apps) Base {
    return fromTheme(look, look.theme, apps);
}

/// Like `from`, with `theme` in place of the look's own, so a theme known only at run time (one
/// taken from an image in the kosmos' `Params`) wears the look's fonts and values.
pub fn fromTheme(look: Look, theme: kosm.Theme, apps: Apps) Base {
    var base: Base = .{
        .adwsteamgtk = if (apps.has(.adwsteamgtk)) kosm_adwsteamgtk.from(theme) else null,
        .blender = if (apps.has(.blender)) kosm_blender.from(theme) else null,
        .commet = if (apps.has(.commet)) kosm_commet.from(theme) else null,
        .counter_strike = if (apps.has(.counter_strike)) kosm_counter_strike.from(theme) else null,
        .counter_strike_2 = if (apps.has(.counter_strike_2)) kosm_counter_strike_2.from(theme) else null,
        .cursor = if (apps.has(.cursor)) kosm_cursor.from(theme) else null,
        .dunst = if (apps.has(.dunst)) kosm_dunst.from(theme) else null,
        .equibop = if (apps.has(.equibop)) kosm_equibop.from(theme) else null,
        .fastfetch = if (apps.has(.fastfetch)) kosm_fastfetch.from(theme) else null,
        .firefox = if (apps.has(.firefox)) kosm_firefox.from(theme) else null,
        .fontconfig = if (apps.has(.fontconfig)) kosm_fontconfig.from(theme) else null,
        .foot = if (apps.has(.foot)) kosm_foot.from(theme) else null,
        .ghostty = if (apps.has(.ghostty)) kosm_ghostty.from(theme) else null,
        .gtk = if (apps.has(.gtk)) kosm_gtk.from(theme) else null,
        .hyprland = if (apps.has(.hyprland)) kosm_hyprland.from(theme) else null,
        .hyprmouse = if (apps.has(.hyprmouse)) kosm_hyprmouse.from(theme) else null,
        .hyprpaper = if (apps.has(.hyprpaper)) kosm_hyprpaper.from(theme) else null,
        .hyprtoolkit = if (apps.has(.hyprtoolkit)) kosm_hyprtoolkit.from(theme) else null,
        .icons = if (apps.has(.icons)) kosm_icons.from(theme) else null,
        .kde = if (apps.has(.kde)) kosm_kde.from(theme) else null,
        .kitty = if (apps.has(.kitty)) kosm_kitty.from(theme) else null,
        .nvim = if (apps.has(.nvim)) kosm_nvim.from(theme) else null,
        .oh_my_posh = if (apps.has(.oh_my_posh)) kosm_oh_my_posh.from(theme) else null,
        .qtct = if (apps.has(.qtct)) kosm_qtct.from(theme) else null,
        .tuios = if (apps.has(.tuios)) kosm_tuios.from(theme) else null,
        .vicinae = if (apps.has(.vicinae)) kosm_vicinae.from(theme) else null,
        .wlr_which_key = if (apps.has(.wlr_which_key)) kosm_wlr_which_key.from(theme) else null,
        .zen = if (apps.has(.zen)) kosm_zen.from(theme) else null,
        .theme = theme,
    };
    base.setFonts(look.fonts);
    // Kosm Live, which firefox installs into Zen's profiles, sets their prefs in a running Zen.
    if (base.zen) |*zen| if (zen.profile) |*profile| if (base.firefox != null) {
        profile.live = true;
    };
    base.setValues(look.values, theme);
    return base;
}

/// Hands each of `settings` that is not null to every app having that setting: the keyboard to
/// Hyprland, the editor to kitty. Call it after `from`; a kosmos' own later assignments win.
pub fn setSettings(base: *Base, settings: Settings) void {
    if (base.hyprland) |*hyprland| if (settings.keyboard) |keyboard| {
        hyprland.keyboard = keyboard;
    };
    if (base.kitty) |*kitty| if (settings.editor) |editor| {
        kitty.advanced.editor = editor;
    };
}

/// Hands the fonts to every app with fonts; with no family, only the sizes, so each program
/// keeps its own font.
fn setFonts(base: *Base, fonts: Fonts) void {
    if (base.ghostty) |*ghostty| ghostty.font_size = fonts.size;
    if (base.kitty) |*kitty| kitty.fonts.font_size = fonts.size;
    if (base.hyprtoolkit) |*hyprtoolkit| {
        hyprtoolkit.h1_size = fonts.wholePlus(fonts.deltas.heading);
        hyprtoolkit.h2_size = fonts.wholePlus(fonts.deltas.subheading);
        hyprtoolkit.h3_size = fonts.wholePlus(0);
        hyprtoolkit.font_size = fonts.wholePlus(0);
        hyprtoolkit.small_font_size = fonts.wholePlus(fonts.deltas.small);
    }
    if (fonts.families.len == 0) return;
    const main = fonts.families[0];
    if (base.counter_strike) |*counter_strike| counter_strike.font = main;
    if (base.counter_strike_2) |*counter_strike_2| counter_strike_2.font = main;
    if (base.dunst) |*dunst| dunst.global.font = .{ .families = fonts.families, .size = fonts.size };
    if (base.equibop) |*equibop| equibop.font = main;
    if (base.firefox) |*firefox| firefox.theme.font_family = fonts.families;
    if (base.fontconfig) |*fontconfig| {
        fontconfig.sans_serif = fonts.families;
        fontconfig.serif = fonts.families;
        fontconfig.monospace = fonts.families;
    }
    if (base.foot) |*foot| foot.main.font = footFonts(fonts);
    if (base.ghostty) |*ghostty| ghostty.font_family = fonts.families;
    if (base.gtk) |*gtk| {
        const font = kosm.keepPrint("{s} {d}", .{ main, fonts.size });
        gtk.settings.gtk_font_name = font;
        gtk.settings.monospace_font_name = font;
        gtk.settings.document_font_name = font;
    }
    if (base.hyprland) |*hyprland| {
        hyprland.misc.font_family = pangoFamilies(fonts.families);
        // Behind the wallpaper is the theme's background alone, so a wallpaper switch only
        // flashes that color, not Hyprland's logo and default wallpaper.
        hyprland.misc.disable_hyprland_logo = true;
        hyprland.misc.disable_splash_rendering = true;
    }
    if (base.hyprmouse) |*hyprmouse| hyprmouse.font = main;
    if (base.qtct) |*qtct| {
        qtct.fonts.general = .{ .family = main, .size = fonts.size };
        qtct.fonts.fixed = .{ .family = main, .size = fonts.size };
    }
    if (base.hyprtoolkit) |*hyprtoolkit| {
        hyprtoolkit.font_family = main;
        hyprtoolkit.font_family_monospace = main;
    }
    if (base.kitty) |*kitty| kitty.fonts.font_family = .{ .family = main };
    if (base.vicinae) |*vicinae| {
        vicinae.font.normal = .{ .family = main, .size = fonts.size };
    }
    if (base.wlr_which_key) |*wlr_which_key| wlr_which_key.font = kosm.keepPrint("{s} {d}", .{ pangoFamilies(fonts.families), fonts.plus(fonts.deltas.large) });
}

/// Sets each value that is not null in every app having that setting. With no `icon_theme`
/// or cursor name, the icons and cursor apps' themes are picked; an inactive border left null
/// follows the active one.
fn setValues(base: *Base, values: Values, theme: kosm.Theme) void {
    const icon_theme = values.icon_theme orelse if (base.icons) |icons| icons.themeName() else null;
    const cursor_theme = values.cursor.name orelse if (base.cursor) |cursor| cursor.themeName() else null;
    if (base.cursor) |*cursor| if (values.cursor.size) |size| {
        cursor.size = size;
    };
    const active_border = if (values.borders.active) |color| color.resolve(theme) else null;
    const set_inactive_border = if (values.borders.inactive) |color| color.resolve(theme) else null;
    const inactive_border = set_inactive_border orelse
        if (active_border) |active| theme.variations.state.inactive.apply(active) else null;
    if (base.dunst) |*dunst| {
        if (values.border_size) |size| dunst.global.frame_width = size;
        if (values.rounding) |rounding| dunst.global.corner_radius = rounding;
        if (active_border) |color| {
            dunst.urgency_low.frame_color = color;
            dunst.urgency_normal.frame_color = color;
        }
    }
    if (base.blender) |*blender| {
        blender.rounding = values.rounding;
        blender.shadow_range = shadowRange(values.shadow);
        blender.border_size = values.border_size;
    }
    if (base.equibop) |*equibop| if (values.rounding) |rounding| {
        equibop.rounding = rounding;
    };
    if (base.commet) |*commet| if (values.rounding) |rounding| {
        commet.settings.caulk_border_radius = @floatFromInt(rounding);
    };
    if (base.ghostty) |*ghostty| {
        if (values.padding) |padding| {
            ghostty.window_padding_x = .all(padding);
            ghostty.window_padding_y = .all(padding);
        }
        if (ghosttyBlur(values.blur)) |blur| ghostty.background_blur = blur;
    }
    if (base.foot) |*foot| {
        if (values.padding) |padding| foot.main.pad = .all(padding);
        if (values.blur.enabled) |enabled| {
            foot.colors_dark.blur = enabled;
            foot.colors_light.blur = enabled;
        }
    }
    if (base.kitty) |*kitty| {
        if (values.padding) |padding| kitty.window.window_padding_width = .all(@floatFromInt(padding));
        if (kittyBlur(values.blur)) |blur| kitty.colors.background_blur = blur;
        if (active_border) |color| kitty.window.active_border_color = .{ .color = color };
        if (inactive_border) |color| kitty.window.inactive_border_color = color;
    }
    if (base.gtk) |*gtk| {
        if (icon_theme) |name| gtk.settings.gtk_icon_theme_name = name;
        if (cursor_theme) |name| gtk.settings.gtk_cursor_theme_name = name;
        if (values.cursor.size) |size| gtk.settings.gtk_cursor_theme_size = size;
    }
    if (base.hyprtoolkit) |*hyprtoolkit| {
        if (icon_theme) |name| hyprtoolkit.icon_theme = name;
        if (values.rounding) |rounding| {
            hyprtoolkit.rounding_large = rounding;
            hyprtoolkit.rounding_small = rounding / 2;
        }
    }
    if (base.kde) |*kde| if (icon_theme) |name| {
        kde.icon_theme = name;
    };
    if (base.qtct) |*qtct| qtct.icon_theme = icon_theme;
    if (base.vicinae) |*vicinae| {
        if (icon_theme) |name| vicinae.icon_theme = name;
        if (values.rounding) |rounding| vicinae.launcher_window.rounding = rounding;
        if (values.border_size) |size| vicinae.launcher_window.client_side_decorations.border_width = size;
        if (shadowRange(values.shadow)) |range| vicinae.launcher_window.client_side_decorations.shadow_size = range;
        if (values.blur.enabled) |enabled| vicinae.launcher_window.material = if (enabled) .blur else .none;
        if (active_border) |color| vicinae.colors.core.border = color;
    }
    if (base.wlr_which_key) |*wlr_which_key| {
        if (values.border_size) |size| wlr_which_key.border_width = size;
        if (values.rounding) |rounding| wlr_which_key.corner_r = rounding;
        if (active_border) |color| wlr_which_key.border = color;
    }
    if (base.firefox) |*firefox| if (values.rounding) |rounding| {
        firefox.border_radius = .{ .pixels = rounding };
    };
    if (base.zen) |*zen| {
        if (active_border) |color| zen.border = color;
        if (zen.profile) |*profile| if (values.rounding) |rounding| {
            profile.prefs.zen.theme.border_radius = @intCast(rounding);
        };
    }
    const set_active_glow = if (values.glow.active) |color| color.resolve(theme) else null;
    const inactive_glow = if (values.glow.inactive) |color| color.resolve(theme) else if (set_active_glow) |active|
        theme.variations.state.inactive.apply(active)
    else
        inactive_border;
    const active_shadow = if (values.shadow.active) |color| color.resolve(theme) else null;
    const inactive_shadow = if (values.shadow.inactive) |color| color.resolve(theme) else if (active_shadow) |active|
        theme.variations.state.inactive.apply(active)
    else
        null;
    if (base.hyprland) |*hyprland| setHyprland(hyprland, values, .{
        .active_border = active_border,
        .inactive_border = set_inactive_border,
        .active_glow = set_active_glow orelse active_border,
        .inactive_glow = inactive_glow,
        .active_shadow = active_shadow,
        .inactive_shadow = inactive_shadow,
    }, cursor_theme);
}

/// Whether windows glow: as the look says, else on when the glow reaches into them at all.
fn glowEnabled(glow: Values.Glow) ?bool {
    if (glow.enabled) |enabled| return enabled;
    const range = glow.range orelse return null;
    return range > 0;
}

/// How far shadows reach for an app that has no switch for them: 0 when they are off.
fn shadowRange(shadow: Values.Shadow) ?u32 {
    if (shadow.enabled == false) return 0;
    return shadow.range;
}

/// Ghostty's `background-blur`: `false` when blur is off, else its size as the intensity, or
/// `true` when it is on with no size.
fn ghosttyBlur(blur: Values.Blur) ?kosm_ghostty.values.BackgroundBlur {
    if (blur.enabled == false) return .{ .boolean = false };
    if (blur.size) |size| return if (size == 0 and blur.enabled == true) .{ .boolean = true } else .{ .intensity = size };
    if (blur.enabled == true) return .{ .boolean = true };
    return null;
}

/// kitty's `background_blur`: any positive value turns its blur on, and only macOS reads it as a
/// radius, so 0 when blur is off and at least 1 while it is on.
fn kittyBlur(blur: Values.Blur) ?u32 {
    if (blur.enabled) |enabled| return if (enabled) @max(1, blur.size orelse 1) else 0;
    return blur.size;
}

/// The colors Hyprland gets from the shared values, each null when the look sets none.
const HyprlandColors = struct {
    active_border: ?kosm.Color,
    /// Only the one the look sets, as Hyprland derives its own.
    inactive_border: ?kosm.Color,
    active_glow: ?kosm.Color,
    inactive_glow: ?kosm.Color,
    active_shadow: ?kosm.Color,
    inactive_shadow: ?kosm.Color,
};

/// Hyprland's shared values.
fn setHyprland(hyprland: *kosm_hyprland.App, values: Values, colors: HyprlandColors, cursor_theme: ?[]const u8) void {
    if (values.border_size) |size| hyprland.general.border_size = size;
    if (colors.active_border) |color| hyprland.general.col.active_border = .solid(color);
    if (colors.inactive_border) |color| hyprland.general.col.inactive_border = .solid(color);
    if (values.glow.range) |range| hyprland.decoration.glow.range = range;
    if (glowEnabled(values.glow)) |enabled| hyprland.decoration.glow.enabled = enabled;
    if (values.glow.render_power) |power| hyprland.decoration.glow.render_power = power;
    if (colors.active_glow) |color| hyprland.decoration.glow.color = .solid(color);
    if (colors.inactive_glow) |color| hyprland.decoration.glow.color_inactive = .solid(color);
    if (values.blur.enabled) |enabled| hyprland.decoration.blur.enabled = enabled;
    if (values.blur.size) |size| hyprland.decoration.blur.size = size;
    if (values.blur.passes) |passes| hyprland.decoration.blur.passes = passes;
    if (values.gaps.inner) |inner| hyprland.general.gaps_in = .all(inner);
    if (values.gaps.outer) |outer| hyprland.general.gaps_out = .all(outer);
    if (values.rounding) |rounding| hyprland.decoration.rounding = rounding;
    if (values.rounding_power) |power| hyprland.decoration.rounding_power = power;
    if (values.shadow.enabled) |enabled| hyprland.decoration.shadow.enabled = enabled;
    if (values.shadow.range) |range| hyprland.decoration.shadow.range = range;
    if (values.shadow.render_power) |power| hyprland.decoration.shadow.render_power = power;
    if (colors.active_shadow) |color| hyprland.decoration.shadow.color = .solid(color);
    if (colors.inactive_shadow) |color| hyprland.decoration.shadow.color_inactive = .solid(color);
    if (cursor_theme) |name| hyprland.cursor_theme = name;
    if (values.cursor.size) |size| hyprland.cursor_size = size;
}

/// foot's fonts: every family at the size, in fallback order.
fn footFonts(fonts: Fonts) []const kosm_foot.App.values.Font {
    const list = kosm.keepList(kosm_foot.App.values.Font, fonts.families.len);
    for (fonts.families, list) |family, *font| font.* = .{ .family = family, .size = fonts.size };
    return list;
}

/// The families as one Pango list, `Main, Fallback`.
fn pangoFamilies(families: []const []const u8) []const u8 {
    var list: []const u8 = families[0];
    for (families[1..]) |family| list = kosm.keepPrint("{s}, {s}", .{ list, family });
    return list;
}

const testing = std.testing;
const adapters = blk: {
    var list: []const kosm.Adapter = &.{};
    for (.{ kosm_adwsteamgtk, kosm_blender, kosm_commet, kosm_counter_strike, kosm_counter_strike_2, kosm_cursor, kosm_dunst, kosm_equibop, kosm_fastfetch, kosm_firefox, kosm_fontconfig, kosm_foot, kosm_ghostty, kosm_gtk, kosm_hyprland, kosm_hyprmouse, kosm_hyprpaper, kosm_hyprtoolkit, kosm_icons, kosm_kde, kosm_kitty, kosm_nvim, kosm_oh_my_posh, kosm_qtct, kosm_tuios, kosm_vicinae, kosm_wlr_which_key, kosm_zen }) |package| {
        for (@typeInfo(package).@"struct".decl_names) |declaration| {
            if (@TypeOf(@field(package, declaration)) != kosm.Adapter) continue;
            const adapter = @field(package, declaration);
            for (list) |known| {
                if (std.mem.eql(u8, known.name, adapter.name)) break;
            } else list = list ++ .{adapter};
        }
    }
    break :blk list;
};

/// The files apps edit in place, which a real setup has and a temp home must be given.
const existing = [_]struct { []const u8, []const u8 }{
    .{ ".local/share/Steam/steamapps/common/Half-Life/valve/resource/TrackerScheme.res", "Scheme\n{\n\tColors\n\t{\n" ++ scheme_colors ++ "\t}\n\tFonts\n\t{\n\t\t\"Default\" { \"1\" { \"name\" \"Tahoma\" } }\n\t}\n}\n" },
    .{ ".config/hypr/hyprmouse.conf", "font = Sans\nfont_size = 25\nbackground_color = #000000\ngrid_color = #000000\ndot_color = #000000\ntext_color = #000000\ntext_outline_color = #000000\nbackground_opacity = 1\n" },
    .{ ".config/qt5ct/qt5ct.conf", "[Appearance]\ncolor_scheme_path=/usr/share/qt5ct/colors/airy.conf\ncustom_palette=false\nicon_theme=breeze\n\n[Fonts]\nfixed=\"Sans,10\"\ngeneral=\"Sans,10\"\n" },
    .{ ".config/qt6ct/qt6ct.conf", "[Appearance]\ncolor_scheme_path=/usr/share/qt6ct/colors/airy.conf\ncustom_palette=false\nicon_theme=breeze\n\n[Fonts]\nfixed=\"Sans,10\"\ngeneral=\"Sans,10\"\n" },
    .{ ".config/tuios/config.toml", "[appearance]\ntheme = \"default\"\n" },
    .{ ".zen/test.Default/prefs.js", "user_pref(\"browser.startup.page\", 3);\n" },
    .{ ".zen/test.Default/zen-themes.json", "{\"kosm\": {\"id\": \"kosm\", \"preferences\": \"preferences.json\", \"enabled\": true}}\n" },
    // Blender writes its theme into every version it has run, found by its config files.
    .{ ".config/blender/5.2/config/bookmarks.txt", "" },
    .{ ".var/app/chat.commet.commetapp/data/commet/shared_preferences.json", "{\"flutter.app_theme\":\"dark\"}" },
    .{ ".config/wlr-which-key/config.yaml", "font: Sans 12\nbackground: \"#000000\"\ncolor: \"#000000\"\nborder: \"#000000\"\nborder_width: 1\ncorner_r: 0\nmenu:\n  - key: \"a\"\n    desc: A\n    cmd: a\n" },
    .{ ".config/vicinae/settings.json", "{\"font\": {\"normal\": {\"family\": \"auto\", \"size\": 10.5}}, \"theme\": {\"dark\": {\"name\": \"vicinae-dark\"}}}\n" },
};

const scheme_colors = blk: {
    var lines: []const u8 = "";
    for (.{ "BaseText", "BrightBaseText", "SelectedText", "DimBaseText", "LabelDimText", "ControlText", "BrightControlText", "DisabledText1", "DimListText", "ControlBG", "ControlDarkBG", "WindowBG", "SelectionBG", "SelectionBG2", "ListBG", "TitleText", "TitleDimText", "SliderTickColor", "SliderTrackColor", "BorderBright", "BorderDark", "BorderSelection" }) |key| {
        lines = lines ++ "\t\t\"" ++ key ++ "\"\t\"0 0 0 255\"\n";
    }
    break :blk lines;
};

/// The files a kosmos built on the base plans, in a temp home holding the files apps edit.
const Planned = struct {
    tmp: testing.TmpDir,
    arena: std.heap.ArenaAllocator,
    plan: kosm.Plan,

    fn deinit(planned: *Planned) void {
        planned.plan.deinit();
        planned.arena.deinit();
        planned.tmp.cleanup();
    }

    fn has(planned: *const Planned, display_path: []const u8) bool {
        for (planned.plan.files.items) |file| {
            if (std.mem.eql(u8, file.display_path, display_path)) return true;
        }
        return false;
    }
};

fn planOf(kosmos: Base, planned: *Planned) !void {
    planned.* = .{ .tmp = testing.tmpDir(.{}), .arena = .init(testing.allocator), .plan = .init(testing.allocator, testing.io) };
    errdefer planned.deinit();
    for (existing) |file| {
        if (std.fs.path.dirname(file[0])) |directory| try planned.tmp.dir.createDirPath(testing.io, directory);
        try planned.tmp.dir.writeFile(testing.io, .{ .sub_path = file[0], .data = file[1] });
    }
    const home_buffer = try planned.arena.allocator().alloc(u8, std.Io.Dir.max_path_bytes);
    var diagnostics: kosm.Diagnostics = .{};
    var warnings: kosm.Warnings = .init(planned.arena.allocator());
    var output: kosm.Output = .{
        .allocator = planned.arena.allocator(),
        .home = home_buffer[0..try planned.tmp.dir.realPath(testing.io, home_buffer)],
        .adapters = adapters,
        .plan = &planned.plan,
        .diagnostics = &diagnostics,
        .warnings = &warnings,
        .app = "",
        .kosmos = "krystallos",
    };
    inline for (@typeInfo(App).@"enum".field_names) |name| {
        if (@field(kosmos, name)) |app| {
            output.app = name;
            app.apply(&output) catch |err| {
                std.debug.print("{s}: {s}: {s}\n", .{ name, diagnostics.file, diagnostics.message() });
                return err;
            };
        }
    }
}

const test_palette: kosm.Palette = .{ .black = kosm.hex("041c26"), .white = kosm.hex("a3c5cc"), .cyan = kosm.hex("2e9990") };
const test_fonts: Fonts = .{ .families = &.{ "Maple Mono", "Noto Sans" }, .size = 13 };
const test_look: Look = .{ .theme = .from(.{ .palette = test_palette, .mode = .dark }), .fonts = test_fonts };

test "a kosmos of a palette and two overrides rices every app through the base" {
    var kosmos = from(test_look, .{ .except = &.{.counter_strike_2} });
    kosmos.kitty.?.fonts.font_size = 14;
    var planned: Planned = undefined;
    try planOf(kosmos, &planned);
    defer planned.deinit();

    try testing.expect(planned.plan.files.items.len >= @typeInfo(App).@"enum".field_names.len - 1);
    for (planned.plan.files.items) |file| {
        if (std.mem.eql(u8, file.display_path, "~/.config/kitty/kosm.conf"))
            try testing.expect(std.mem.indexOf(u8, file.new, "font_size 14\n") != null);
        try testing.expect(std.mem.indexOf(u8, file.display_path, "42-repl-global") == null);
    }
}

test "the theme's name and file naming reach the apps whose programs pick files by name" {
    const named: Look = comptime blk: {
        var look = test_look;
        look.theme.name = "Krystallos";
        look.theme.files = .per_kosmos;
        break :blk look;
    };
    const kosmos = from(named, .{ .only = &.{ .kde, .blender } });
    var planned: Planned = undefined;
    try planOf(kosmos, &planned);
    defer planned.deinit();

    try testing.expect(planned.has("~/.local/share/color-schemes/krystallos.colors"));
    try testing.expect(planned.has("~/.config/blender/5.2/scripts/presets/interface_theme/krystallos.xml"));
    for (planned.plan.files.items) |file| {
        if (std.mem.endsWith(u8, file.display_path, ".colors"))
            try testing.expect(std.mem.indexOf(u8, file.new, "Name=Krystallos\n") != null);
    }
}

test "a kosmos enabling two apps plans only their files" {
    const kosmos = from(test_look, .{ .only = &.{ .kitty, .ghostty, .kitty } });
    var planned: Planned = undefined;
    try planOf(kosmos, &planned);
    defer planned.deinit();

    try testing.expectEqual(2, planned.plan.files.items.len);
    try testing.expect(planned.has("~/.config/kitty/kosm.conf"));
    try testing.expect(planned.has("~/.config/ghostty/kosm"));
}

test "the base keeps the theme it wears, not the look's" {
    var worn: kosm.Theme = .from(.{ .palette = .{ .black = kosm.hex("101010"), .white = kosm.hex("f0f0f0") }, .mode = .light });
    worn.name = "Worn";
    const base = fromTheme(test_look, worn, .none);
    try testing.expectEqualStrings("Worn", base.theme.name.?);
    try testing.expectEqual(.light, base.theme.mode);
    try testing.expectEqual(.dark, from(test_look, .none).theme.mode);
}

test "apps left out are null" {
    const all = from(test_look, .all);
    const none = from(test_look, .none);
    const except = from(test_look, .{ .except = &.{ .zen, .kitty } });
    inline for (@typeInfo(App).@"enum".field_names) |name| {
        try testing.expect(@field(all, name) != null);
        try testing.expect(@field(none, name) == null);
        const left_out = comptime std.mem.eql(u8, name, "zen") or std.mem.eql(u8, name, "kitty");
        try testing.expectEqual(left_out, @field(except, name) == null);
    }
}

test "fonts reach every app that has them" {
    const base = from(test_look, .all);
    try testing.expectEqualStrings("Maple Mono, Noto Sans", base.hyprland.?.misc.font_family.?);
    try testing.expect(base.hyprland.?.misc.disable_hyprland_logo.?);
    try testing.expectEqual(2, base.foot.?.main.font.?.len);
    try testing.expectEqualStrings("Noto Sans", base.foot.?.main.font.?[1].family);
    try testing.expectEqual(13, base.vicinae.?.font.normal.size.?);
    try testing.expectEqualStrings("Maple Mono, Noto Sans 16", base.wlr_which_key.?.font.?);
    try testing.expectEqual(25, base.hyprtoolkit.?.h1_size.?);
    try testing.expectEqual(9, base.hyprtoolkit.?.small_font_size.?);
    try testing.expectEqualStrings("Maple Mono", base.counter_strike.?.font.?);
    try testing.expectEqual(kosm_qtct.App.Font{ .family = "Maple Mono", .size = 13 }, base.qtct.?.fonts.fixed.?);
}

/// A base from a look built entirely at run time, as a script gives one.
fn runTimeBase(size: f64) Base {
    var families = [_][]const u8{ "Iosevka", "Noto Sans", "Symbols" };
    std.mem.doNotOptimizeAway(&families);
    const look: Look = .{
        .theme = .from(.{ .palette = test_palette, .mode = .dark }),
        .fonts = .{ .families = kosm.keep([]const u8, &families), .size = size },
    };
    return from(look, .all);
}

fn overwriteStack(seed: u8) u8 {
    var buffer: [4096]u8 = @splat(seed);
    std.mem.doNotOptimizeAway(&buffer);
    return buffer[0];
}

test "a look known only at run time hands out its fonts, which outlive the call" {
    var size: f64 = 12.5;
    std.mem.doNotOptimizeAway(&size);
    const base = runTimeBase(size);
    _ = overwriteStack(0xff);
    try testing.expectEqualStrings("Iosevka, Noto Sans, Symbols", base.hyprland.?.misc.font_family.?);
    try testing.expectEqualStrings("Iosevka, Noto Sans, Symbols 15.5", base.wlr_which_key.?.font.?);
    try testing.expectEqualStrings("Iosevka 12.5", base.gtk.?.settings.gtk_font_name.?);
    try testing.expectEqual(3, base.foot.?.main.font.?.len);
    try testing.expectEqualStrings("Symbols", base.foot.?.main.font.?[2].family);
    try testing.expectEqual(12.5, base.foot.?.main.font.?[2].size);
}

test "a look with no font family hands out only the sizes, so each program keeps its font" {
    var look = test_look;
    look.fonts.families = &.{};
    const base = from(look, .all);
    try testing.expectEqual(null, base.hyprland.?.misc.font_family);
    try testing.expectEqual(null, base.gtk.?.settings.gtk_font_name);
    try testing.expectEqual(null, base.foot.?.main.font);
    try testing.expectEqual(null, base.kitty.?.fonts.font_family);
    try testing.expectEqual(13, base.kitty.?.fonts.font_size.?);
    try testing.expectEqual(13, base.ghostty.?.font_size.?);
    var planned: Planned = undefined;
    try planOf(base, &planned);
    defer planned.deinit();
}

test "role sizes follow the size and the look's deltas, rounded for apps taking whole points" {
    const look: Look = comptime blk: {
        var changed = test_look;
        changed.fonts.size = 10.5;
        changed.fonts.deltas.large = 4;
        changed.fonts.deltas.subheading = 0;
        break :blk changed;
    };
    const base = from(look, .{ .only = &.{ .wlr_which_key, .hyprtoolkit } });
    try testing.expectEqualStrings("Maple Mono, Noto Sans 14.5", base.wlr_which_key.?.font.?);
    try testing.expectEqual(23, base.hyprtoolkit.?.h1_size.?);
    try testing.expectEqual(11, base.hyprtoolkit.?.h2_size.?);
    try testing.expectEqual(7, base.hyprtoolkit.?.small_font_size.?);
}

test "with firefox, pages get the look's fonts and Zen's prefs go live" {
    const base = from(test_look, .all);
    try testing.expectEqualStrings("Noto Sans", base.firefox.?.theme.font_family.?[1]);
    try testing.expect(base.zen.?.profile.?.live);
    try testing.expect(!from(test_look, .{ .except = &.{.firefox} }).zen.?.profile.?.live);
}

test "each shared value reaches every app having that setting" {
    const look: Look = comptime blk: {
        var look = test_look;
        look.values = .{
            .border_size = 2,
            .borders = .{ .active = .{ .color = kosm.hex("808080") } },
            .rounding = 12,
            .rounding_power = 3,
            .gaps = .{ .inner = 4, .outer = 8 },
            .padding = 10,
            .shadow = .{ .range = 15, .render_power = 3 },
            .cursor = .{ .name = "Bibata", .size = 24 },
            .icon_theme = "Papirus",
            .blur = .{ .enabled = false, .size = 0, .passes = 3 },
        };
        break :blk look;
    };
    const base = from(look, .all);
    const hyprland = base.hyprland.?;
    const gray = kosm.hex("808080");
    try testing.expectEqual(kosm_hyprland.values.Gradient.solid(gray), hyprland.general.col.active_border.?);
    try testing.expect(!hyprland.decoration.blur.enabled.?);
    try testing.expectEqual(0, hyprland.decoration.blur.size.?);
    try testing.expectEqual(3, hyprland.decoration.blur.passes.?);
    try testing.expectEqual(gray, base.kitty.?.window.active_border_color.?.color);
    try testing.expectEqual(look.theme.variations.state.inactive.apply(gray), base.kitty.?.window.inactive_border_color.?);
    try testing.expectEqual(gray, base.wlr_which_key.?.border.?);
    try testing.expectEqual(gray, base.zen.?.border.?);
    try testing.expectEqual(gray, base.dunst.?.urgency_normal.frame_color.?);
    try testing.expectEqual(look.theme.roles.@"error", base.dunst.?.urgency_critical.frame_color.?);
    try testing.expectEqual(2, base.dunst.?.global.frame_width.?);
    try testing.expectEqual(12, base.dunst.?.global.corner_radius.?);
    const vicinae = base.vicinae.?;
    try testing.expectEqual(gray, vicinae.colors.core.border.?);
    try testing.expectEqual(12, vicinae.launcher_window.rounding.?);
    try testing.expectEqual(2, vicinae.launcher_window.client_side_decorations.border_width.?);
    try testing.expectEqual(15, vicinae.launcher_window.client_side_decorations.shadow_size.?);
    try testing.expectEqual(.none, vicinae.launcher_window.material.?);
    try testing.expect(!base.ghostty.?.background_blur.?.boolean);
    try testing.expectEqual(0, base.kitty.?.colors.background_blur.?);
    try testing.expect(!base.foot.?.colors_dark.blur.?);
    try testing.expect(!base.foot.?.colors_light.blur.?);
    try testing.expectEqual(12, base.blender.?.rounding.?);
    try testing.expectEqual(15, base.blender.?.shadow_range.?);
    try testing.expectEqual(2, base.blender.?.border_size.?);
    try testing.expectEqual(12, base.commet.?.settings.caulk_border_radius.?);
    try testing.expectEqual(2, hyprland.general.border_size.?);
    try testing.expectEqual(kosm_hyprland.values.CssGap.all(4), hyprland.general.gaps_in.?);
    try testing.expectEqual(kosm_hyprland.values.CssGap.all(8), hyprland.general.gaps_out.?);
    try testing.expectEqual(12, hyprland.decoration.rounding.?);
    try testing.expectEqual(3, hyprland.decoration.rounding_power.?);
    try testing.expectEqual(15, hyprland.decoration.shadow.range.?);
    try testing.expectEqual(3, hyprland.decoration.shadow.render_power.?);
    try testing.expectEqualStrings("Bibata", hyprland.cursor_theme.?);
    try testing.expectEqual(24, hyprland.cursor_size.?);
    try testing.expectEqual(12, base.hyprtoolkit.?.rounding_large.?);
    try testing.expectEqual(6, base.hyprtoolkit.?.rounding_small.?);
    try testing.expectEqualStrings("Papirus", base.hyprtoolkit.?.icon_theme.?);
    try testing.expectEqual(12, base.zen.?.profile.?.prefs.zen.theme.border_radius.?);
    try testing.expectEqual(12, base.firefox.?.border_radius.?.pixels);
    try testing.expect(!base.firefox.?.enabled.corners);
    try testing.expectEqual(2, base.wlr_which_key.?.border_width.?);
    try testing.expectEqual(12, base.wlr_which_key.?.corner_r.?);
    try testing.expectEqual(kosm_ghostty.values.Padding.all(10), base.ghostty.?.window_padding_x.?);
    try testing.expectEqual(kosm_ghostty.values.Padding.all(10), base.ghostty.?.window_padding_y.?);
    try testing.expectEqual(kosm_foot.App.values.Pad.all(10), base.foot.?.main.pad.?);
    try testing.expectEqual(kosm_kitty.values.Edges.all(10), base.kitty.?.window.window_padding_width.?);
    try testing.expectEqualStrings("Papirus", base.gtk.?.settings.gtk_icon_theme_name.?);
    try testing.expectEqualStrings("Papirus", base.kde.?.icon_theme.?);
    try testing.expectEqualStrings("Papirus", base.vicinae.?.icon_theme.?);
    try testing.expectEqualStrings("Bibata", base.gtk.?.settings.gtk_cursor_theme_name.?);
    try testing.expectEqual(24, base.gtk.?.settings.gtk_cursor_theme_size.?);
}

test "an inactive border set goes to Hyprland and kitty, and blur on picks Vicinae's blur" {
    const look: Look = comptime blk: {
        var look = test_look;
        look.values.borders.inactive = .{ .color = kosm.hex("282e22") };
        look.values.blur = .{ .enabled = true, .size = 6 };
        break :blk look;
    };
    const base = from(look, .all);
    try testing.expectEqual(kosm_hyprland.values.Gradient.solid(kosm.hex("282e22")), base.hyprland.?.general.col.inactive_border.?);
    try testing.expectEqual(kosm.hex("282e22"), base.kitty.?.window.inactive_border_color.?);
    try testing.expectEqual(look.theme.roles.accent, base.kitty.?.window.active_border_color.?.color);
    try testing.expectEqual(.blur, base.vicinae.?.launcher_window.material.?);
    try testing.expectEqual(6, base.kitty.?.colors.background_blur.?);
    try testing.expectEqual(6, base.ghostty.?.background_blur.?.intensity);
    try testing.expect(base.hyprland.?.decoration.blur.enabled.?);
    try testing.expectEqual(6, base.hyprland.?.decoration.blur.size.?);
    try testing.expectEqual(null, base.hyprland.?.decoration.blur.passes);
    try testing.expect(base.foot.?.colors_dark.blur.?);
}

test "blur on at size 0 stays on, and a size alone turns nothing on or off" {
    const on: Look = comptime blk: {
        var look = test_look;
        look.values.blur = .{ .enabled = true, .size = 0 };
        break :blk look;
    };
    const base = from(on, .all);
    try testing.expect(base.hyprland.?.decoration.blur.enabled.?);
    try testing.expectEqual(0, base.hyprland.?.decoration.blur.size.?);
    try testing.expect(base.ghostty.?.background_blur.?.boolean);
    try testing.expectEqual(1, base.kitty.?.colors.background_blur.?);
    try testing.expect(base.foot.?.colors_dark.blur.?);
    try testing.expectEqual(.blur, base.vicinae.?.launcher_window.material.?);

    const sized: Look = comptime blk: {
        var look = test_look;
        look.values.blur = .{ .size = 0 };
        break :blk look;
    };
    const sized_base = from(sized, .all);
    try testing.expectEqual(null, sized_base.hyprland.?.decoration.blur.enabled);
    try testing.expectEqual(0, sized_base.hyprland.?.decoration.blur.size.?);
    try testing.expectEqual(null, sized_base.foot.?.colors_dark.blur);
    try testing.expectEqual(null, sized_base.vicinae.?.launcher_window.material);
}

test "a glow reaches Hyprland, on above range 0, in the borders' colors unless it has its own" {
    const Gradient = kosm_hyprland.values.Gradient;
    var look = test_look;
    look.values.borders = .{ .active = .{ .color = kosm.hex("808080") }, .inactive = .{ .color = kosm.hex("202020") } };
    look.values.glow = .{ .range = 8, .render_power = 2 };
    const glowing = from(look, .all).hyprland.?.decoration.glow;
    try testing.expect(glowing.enabled.?);
    try testing.expectEqual(8, glowing.range.?);
    try testing.expectEqual(2, glowing.render_power.?);
    try testing.expectEqual(Gradient.solid(kosm.hex("808080")), glowing.color.?);
    try testing.expectEqual(Gradient.solid(kosm.hex("202020")), glowing.color_inactive.?);

    look.values.glow = .{ .range = 0, .active = .{ .role = .warning } };
    const off = from(look, .all);
    const warning = off.theme.roles.warning;
    try testing.expect(!off.hyprland.?.decoration.glow.enabled.?);
    try testing.expectEqual(Gradient.solid(warning), off.hyprland.?.decoration.glow.color.?);
    try testing.expectEqual(Gradient.solid(off.theme.variations.state.inactive.apply(warning)), off.hyprland.?.decoration.glow.color_inactive.?);

    look.values.glow.inactive = .{ .role = .info };
    const own = from(look, .all);
    try testing.expectEqual(Gradient.solid(own.theme.roles.info), own.hyprland.?.decoration.glow.color_inactive.?);
}

test "a glow or shadow turned off stays off however far it reaches" {
    var look = test_look;
    look.values.glow = .{ .enabled = false, .range = 8 };
    look.values.shadow = .{ .enabled = false, .range = 15 };
    const base = from(look, .all);
    const decoration = base.hyprland.?.decoration;
    try testing.expect(!decoration.glow.enabled.?);
    try testing.expectEqual(8, decoration.glow.range.?);
    try testing.expect(!decoration.shadow.enabled.?);
    try testing.expectEqual(15, decoration.shadow.range.?);
    try testing.expectEqual(0, base.vicinae.?.launcher_window.client_side_decorations.shadow_size.?);
    try testing.expectEqual(0, base.blender.?.shadow_range.?);

    look.values.glow = .{ .enabled = true, .range = 0 };
    try testing.expect(from(look, .all).hyprland.?.decoration.glow.enabled.?);
}

test "values left null leave every app's setting unwritten" {
    const base = from(test_look, .all);
    try testing.expectEqual(null, base.hyprland.?.general.border_size);
    try testing.expectEqual(null, base.hyprland.?.cursor_size);
    try testing.expectEqual(null, base.cursor.?.size);
    try testing.expectEqual(null, base.kitty.?.window.window_padding_width);
    try testing.expectEqual(null, base.hyprland.?.general.col.inactive_border);
    try testing.expectEqual(null, base.hyprland.?.decoration.blur.enabled);
    try testing.expectEqual(null, base.hyprland.?.decoration.glow.enabled);
    try testing.expectEqual(null, base.hyprland.?.decoration.shadow.enabled);
    try testing.expectEqual(null, base.vicinae.?.launcher_window.rounding);
    try testing.expectEqual(null, base.vicinae.?.launcher_window.material);
    try testing.expectEqual(null, base.dunst.?.global.corner_radius);
    try testing.expectEqual(null, base.blender.?.rounding);
    try testing.expectEqual(null, base.kitty.?.colors.background_blur);
    try testing.expectEqualStrings("kosm", base.gtk.?.settings.gtk_icon_theme_name.?);
    const without_icons = from(test_look, .{ .except = &.{.icons} });
    try testing.expectEqual(null, without_icons.gtk.?.settings.gtk_icon_theme_name);
    try testing.expectEqual(null, without_icons.kde.?.icon_theme);
}

test "with no cursor name, GTK and Hyprland pick the cursor app's theme, and the size reaches it" {
    const base = from(test_look, .all);
    try testing.expectEqualStrings("kosm_cursor", base.gtk.?.settings.gtk_cursor_theme_name.?);
    try testing.expectEqualStrings("kosm_cursor", base.hyprland.?.cursor_theme.?);
    const sized: Look = comptime blk: {
        var look = test_look;
        look.values.cursor.size = 32;
        break :blk look;
    };
    try testing.expectEqual(32, from(sized, .all).cursor.?.size.?);
    const without_cursor = from(test_look, .{ .except = &.{.cursor} });
    try testing.expectEqual(null, without_cursor.hyprland.?.cursor_theme);
}

test "with no icon_theme, GTK, KDE, qt5ct, qt6ct, hyprtoolkit and Vicinae pick the icons app's theme" {
    const base = from(test_look, .all);
    try testing.expectEqualStrings("kosm", base.qtct.?.icon_theme.?);
    try testing.expectEqualStrings("kosm", base.gtk.?.settings.gtk_icon_theme_name.?);
    try testing.expectEqualStrings("kosm", base.kde.?.icon_theme.?);
    try testing.expectEqualStrings("kosm", base.hyprtoolkit.?.icon_theme.?);
    try testing.expectEqualStrings("kosm", base.vicinae.?.icon_theme.?);
}

test "settings reach the apps having them, and none set leaves them unwritten" {
    var base = from(test_look, .{ .only = &.{ .hyprland, .kitty } });
    base.setSettings(.{});
    try testing.expectEqual(null, base.hyprland.?.keyboard);
    try testing.expectEqual(null, base.kitty.?.advanced.editor);
    base.setSettings(.{ .keyboard = .{ .layouts = &.{.{ .layout = "us" }} }, .editor = "nvim" });
    try testing.expectEqualStrings("us", base.hyprland.?.keyboard.?.layouts[0].layout);
    try testing.expectEqualStrings("nvim", base.kitty.?.advanced.editor.?);
    var without = from(test_look, .{ .only = &.{.ghostty} });
    without.setSettings(.{ .editor = "nvim" });
    try testing.expectEqual(null, without.kitty);
}

test "a theme known only at run time wears the look's fonts and values" {
    var lightness: f64 = 0.3;
    std.mem.doNotOptimizeAway(&lightness);
    const theme: kosm.Theme = .from(.{ .palette = .{
        .black = .{ .lightness = lightness, .chroma = 0, .hue = 0 },
        .white = kosm.hex("ffffff"),
        .cyan = kosm.hex("00ffff"),
    }, .mode = .dark });
    const look: Look = comptime blk: {
        var look = test_look;
        look.values.padding = 10;
        break :blk look;
    };
    const base = fromTheme(look, theme, .{ .only = &.{.ghostty} });
    try testing.expectApproxEqAbs(0.3, base.ghostty.?.background.?.lightness, 1e-9);
    try testing.expectEqual(kosm_ghostty.values.Padding.all(10), base.ghostty.?.window_padding_x.?);
    try testing.expectEqual(test_fonts.size, base.ghostty.?.font_size.?);
}

test "borders set to roles follow the theme the look is worn with" {
    const look: Look = comptime blk: {
        var look = test_look;
        look.values.borders = .{ .active = .{ .role = .accent }, .inactive = .{ .role = .secondary } };
        break :blk look;
    };
    const worn: kosm.Theme = .from(.{ .palette = .{
        .black = kosm.hex("000000"),
        .white = kosm.hex("ffffff"),
        .red = kosm.hex("ff0000"),
        .yellow = kosm.hex("ffff00"),
    }, .mode = .dark, .roles = .{ .accent = kosm.hex("ff0000"), .secondary = kosm.hex("ffff00") } });
    const base = fromTheme(look, worn, .{ .only = &.{ .kitty, .hyprland } });
    try testing.expectEqual(kosm.hex("ff0000"), base.kitty.?.window.active_border_color.?.color);
    try testing.expectEqual(kosm.hex("ffff00"), base.kitty.?.window.inactive_border_color.?);
    try testing.expectEqual(kosm_hyprland.values.Gradient.solid(kosm.hex("ff0000")), base.hyprland.?.general.col.active_border.?);
    try testing.expectEqual(kosm_hyprland.values.Gradient.solid(kosm.hex("ffff00")), base.hyprland.?.general.col.inactive_border.?);
}

test "shadows take the look's colors, the inactive one dimmed from the active unless set" {
    const Gradient = kosm_hyprland.values.Gradient;
    var look = test_look;
    const own = from(look, .all).hyprland.?.decoration.shadow;
    look.values.shadow.active = .{ .role = .accent };
    const accented = from(look, .all);
    const shadow = accented.hyprland.?.decoration.shadow;
    try testing.expectEqual(Gradient.solid(accented.theme.roles.accent), shadow.color.?);
    try testing.expectEqual(Gradient.solid(accented.theme.variations.state.inactive.apply(accented.theme.roles.accent)), shadow.color_inactive.?);
    try testing.expect(!std.meta.eql(own.color, shadow.color));

    look.values.shadow.inactive = .{ .role = .info };
    const set = from(look, .all);
    try testing.expectEqual(Gradient.solid(set.theme.roles.info), set.hyprland.?.decoration.shadow.color_inactive.?);
}

test "an inactive role is the role dimmed, for the unfocused borders and glow alike" {
    var look = test_look;
    look.values.borders = .{ .active = .{ .role = .accent }, .inactive = .{ .inactive_role = .accent } };
    look.values.glow.range = 10;
    const base = from(look, .{ .only = &.{ .kitty, .hyprland } });
    const dimmed = base.theme.variations.state.inactive.apply(base.theme.roles.accent);
    try testing.expect(dimmed.lightness < base.theme.roles.accent.lightness);
    try testing.expectEqual(dimmed, base.kitty.?.window.inactive_border_color.?);
    try testing.expectEqual(kosm_hyprland.values.Gradient.solid(dimmed), base.hyprland.?.general.col.inactive_border.?);
    try testing.expectEqual(kosm_hyprland.values.Gradient.solid(dimmed), base.hyprland.?.decoration.glow.color_inactive.?);
    try testing.expectEqual(kosm_hyprland.values.Gradient.solid(base.theme.roles.accent), base.hyprland.?.decoration.glow.color.?);
}

/// An app of a user's own, outside the official base.
const TestApp = struct {
    accent: kosm.Color,
    fn from(theme: kosm.Theme) TestApp {
        return .{ .accent = theme.roles.accent };
    }
};

test "a user base holds the official one beside its own apps, which take the look's accent" {
    const accented: Look = comptime blk: {
        var look = test_look;
        look.theme = .from(.{ .palette = test_palette, .mode = .dark, .roles = .{ .accent = kosm.hex("ff8000") } });
        break :blk look;
    };
    const UserBase = struct { base: Base, mine: TestApp };
    const user: UserBase = .{ .base = from(accented, .{ .only = &.{.gtk} }), .mine = .from(accented.theme) };
    try testing.expectEqual(kosm.hex("ff8000"), user.mine.accent);
    try testing.expectEqual(user.mine.accent, user.base.gtk.?.colors.accent_bg.?);
}

test "the default look is literal: pure hues and square corners" {
    const base = from(Look.default, .{ .only = &.{.hyprland} });
    try testing.expectEqual(kosm.hex("00ffff"), Look.default.theme.roles.accent);
    try testing.expectEqual(kosm.hex("000000"), Look.default.theme.roles.background);
    try testing.expectEqual(0, base.hyprland.?.decoration.rounding.?);
}
