#!/system/bin/sh

while [ "$(getprop sys.boot_completed)" != "1" ]; do 
    sleep 2
done
sleep 2

# fix srmi
ln -s /dev/spipe_lte7 /dev/spipe_lte15
chmod 0660 /dev/spipe_lte15
chown radio:radio /dev/spipe_lte15

# fix brightness
# common unisoc brightness node
NODE_BRIGHTNESS="/sys/class/backlight/sprd_backlight/brightness"
NODE_MAX_BRIGHTNESS="/sys/class/backlight/sprd_backlight/max_brightness"

# set max brightness to 4095(stock)
echo 4095 > $NODE_MAX_BRIGHTNESS

while true; do
    VAL=$(cat $NODE_BRIGHTNESS)

    # Slider max value is 30-37
    if [ "$VAL" -gt 0 ] && [ "$VAL" -le 37 ]; then
        # Replace : (Slider value * 4095) / 37
        NEW_VAL=$(( (VAL * 4095) / 37 ))

        echo $NEW_VAL > $NODE_BRIGHTNESS
    fi

    usleep 100000
done
