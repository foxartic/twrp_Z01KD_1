#!/sbin/sh
# Create the "fscrypt" keyring inside init's session keyring.
#
# On a normal Android boot vold creates it from init's mount_all. Recovery
# init never runs mount_all, so vold's fscrypt code fails with
#   "Kernel doesn't support FS_IOC_ADD_ENCRYPTION_KEY. Falling back to session keyring"
#   "Unable to find device keyring: Required key not available"
# and the device-encrypted /data key is never installed: /data stays ciphertext
# and TWRP never prompts for the PIN. The session keyring is shared by init and
# every process it starts, so the keyring created here is visible to recovery.
#
# This runs very early (from the bcb_clear service): init's session keyring may
# not exist yet, so retry until it shows up in /proc/keys (up to ~20 s).
i=0
while [ $i -lt 200 ]; do
    SES=$(awk '$8=="keyring" && $9 ~ /^_ses:/ {print "0x"$1; exit}' /proc/keys)
    if [ -n "$SES" ]; then
        export LD_LIBRARY_PATH=/vendor/lib64${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
        /sbin/mini-keyctl add keyring fscrypt "" "$SES" && exit 0
    fi
    sleep 0.1
    i=$((i + 1))
done
exit 0
