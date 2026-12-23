# Drop the org.gnome.Settings D-Bus activation file into the user's
# session service directory so that Nautilus's "Trash Settings",
# "File History Settings", "Search Settings" and "Sharing Settings"
# sidebar actions stop failing with ServiceUnknown on Omarchy. The
# /usr/bin/omarchy-gnome-settings-shim binary is the activator and
# shows a notification pointing at the relevant gsettings keys; if
# gnome-control-center is installed later it will own the name and
# our shim never fires.

service_dir="$HOME/.local/share/dbus-1/services"
service_file="$service_dir/org.gnome.Settings.service"

mkdir -p "$service_dir"

# Only write the file if it is missing or has been edited away from the
# shipped content. Re-runs must not silently clobber a user's deliberate
# override.
if [[ -e $service_file ]] && ! grep -q '^Exec=/usr/bin/omarchy-gnome-settings-shim$' "$service_file"; then
  exit 0
fi

cat > "$service_file" <<'EOF'
[D-BUS Service]
Name=org.gnome.Settings
Exec=/usr/bin/omarchy-gnome-settings-shim
EOF
