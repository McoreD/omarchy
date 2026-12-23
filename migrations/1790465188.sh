echo "Drop the org.gnome.Settings D-Bus activation file so Nautilus sidebar settings actions stop erroring"

# Without this, every Omarchy user sees
#   GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable
# when right-clicking Trash or Recent in Files and clicking Settings. The
# shim is a no-op when gnome-control-center (or any other implementation of
# org.gnome.Settings) is installed, so shipping it does not hurt users who
# have already opted in to the full GNOME settings stack.

# install/user/gnome-settings-shim.sh is idempotent: it preserves a user's
# deliberate override of the activation file and only writes the shipped
# content when the file is missing or already points at the shim. The
# install/user leaf was added in the same change as this migration, so a
# user who has never run a finalize pass also needs it.
source "$OMARCHY_INSTALL/user/gnome-settings-shim.sh"
