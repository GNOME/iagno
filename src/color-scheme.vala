/* -*- Mode: vala; tab-width: 4; indent-tabs-mode: nil; c-basic-offset: 4 -*- */
/*
   This file is part of GNOME Reversi, also known as Iagno.

   Copyright 2026 Andrey Kutejko

   GNOME Reversi is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   GNOME Reversi is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with GNOME Reversi.  If not, see <https://www.gnu.org/licenses/>.
*/

public static bool get_color_scheme_mapping (
    GLib.Value value,
    GLib.Variant variant,
    void* user_data
) {
    switch (variant.get_string ()) {
    case "light":
        value.set_enum ((int) Adw.ColorScheme.FORCE_LIGHT);
        break;
    case "dark":
        value.set_enum ((int) Adw.ColorScheme.FORCE_DARK);
        break;
    default:
        value.set_enum ((int) Adw.ColorScheme.PREFER_LIGHT);
        break;
    }
    return true;
}

private static GLib.Variant set_color_scheme_mapping (
    GLib.Value value,
    GLib.VariantType expected_type,
    void* user_data
) {
    var mode = (Adw.ColorScheme) value.get_enum ();

    switch (mode) {
    case Adw.ColorScheme.FORCE_LIGHT:
        return new GLib.Variant.string ("light");
    case Adw.ColorScheme.FORCE_DARK:
        return new GLib.Variant.string ("dark");
    default:
        return new GLib.Variant.string ("system");
    }
}
