#!/bin/bash

SRC_DIR="./src"
CURSOR_DIR="./cursors"

# ====================================
# 1. Generate Semua Cursor dari .cfg
# ====================================
echo "=== Menghasilkan cursor dari file .cfg ==="

if [ ! -d "$CURSOR_DIR" ]; then
    echo "Folder 'cursors/' tidak ditemukan!"
    exit 1
fi

if [ ! -d "$SRC_DIR" ]; then
    echo "Folder 'src/' tidak ditemukan!"
    exit 1
fi

for cfg in "$SRC_DIR"/*.cfg; do
    name=$(basename "$cfg" .cfg)
    echo "Memproses: $name"
    xcursorgen "$cfg" "$CURSOR_DIR/$name"
done

echo "=== Semua file cursor berhasil di-generate ==="


# ====================================
# 2. Alias Mapping (Symlink)
# ====================================
echo "=== Membuat alias symlink ==="

# Utility untuk membuat symlink aman (jika belum ada)
make_link() {
    target=$1
    link=$2

    if [ -e "$CURSOR_DIR/$link" ]; then
        echo "Alias '$link' sudah ada → lewati"
    else
        ln -s "$target" "$CURSOR_DIR/$link"
        echo "Membuat alias: $link → $target"
    fi
}

# ====================================
# Alias utama untuk compatibility
# ====================================

# Alias
make_link alias dnd-link

# Context Menu
make_link context-menu menu
make_link context-menu popup-menu

# Copy
make_link copy dnd-copy

# Crosshair
make_link crosshair cross
make_link crosshair tcross

# Grabbing
make_link grabbing closedhand

# Grab
make_link grab openhand
make_link grab hand1

# Arrow / Pointer
make_link left_ptr arrow
make_link left_ptr default
make_link left_ptr top_left_arrow
make_link left_ptr left_arrow
make_link left_ptr right_arrow
make_link left_ptr X_arrow

# Left Ptr Watch
make_link left_ptr_watch progress

# Text / I-beam
make_link text ibeam
make_link text xterm

# Hand / Link
make_link hand2 pointer
make_link hand2 link
make_link hand2 hand

# No Drop
make_link no-drop dnd-none
make_link no-drop dnd-no-drop

# Not Allowed
make_link not-allowed forbidden
make_link not-allowed circle

# Move
make_link fleur move
make_link fleur dnd-move
make_link fleur all-scroll

# Loading / Busy
make_link watch wait
make_link watch busy

# Resize Horizontal
make_link sb_h_double_arrow h_double_arrow
make_link sb_h_double_arrow sb_left_arrow
make_link sb_h_double_arrow sb_right_arrow
make_link sb_h_double_arrow left_side
make_link sb_h_double_arrow right_side
make_link sb_h_double_arrow e-resize
make_link sb_h_double_arrow w-resize
make_link sb_h_double_arrow size-hor
make_link sb_h_double_arrow col-resize

# Resize Horizontal
make_link sb_v_double_arrow v_double_arrow
make_link sb_v_double_arrow sb_up_arrow
make_link sb_v_double_arrow sb_down_arrow
make_link sb_v_double_arrow top_side
make_link sb_v_double_arrow bottom_side
make_link sb_v_double_arrow n-resize
make_link sb_v_double_arrow s-resize
make_link sb_v_double_arrow size-ver
make_link sb_v_double_arrow row-resize

# Resize corners
make_link top_left_corner nw-resize
make_link top_left_corner bottom_right_corner
make_link top_left_corner se-resize
make_link top_left_corner nwse-resize
make_link top_right_corner ne-resize
make_link top_right_corner bottom_left_corner
make_link top_right_corner sw-resize
make_link top_right_corner nesw-resize

# Question Arrow
make_link question_arrow help
make_link question_arrow whats_this
make_link question_arrow context-help
make_link question_arrow help-select

echo "=== Alias selesai dibuat ==="
echo "=== Build Selesai! ==="

