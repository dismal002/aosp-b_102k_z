#
# Copyright (C) 2023 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# Product characteristics
PRODUCT_CHARACTERISTICS := tablet

# Ramdisk files. These are Android 6.0 fs_mgr style init scripts taken from the
# stock boot ramdisk; init.recovery.*.rc is additionally copied into the
# recovery ramdisk by the build system.
PRODUCT_PACKAGES += \
    drmboot.ko \
    fstab.rk30board \
    init.connectivity.rc \
    init.recovery.rk30board.rc \
    init.rk30board.bootmode.emmc.rc \
    init.rk30board.bootmode.unknown.rc \
    init.rk30board.environment.rc \
    init.rk30board.rc \
    init.rk30board.usb.rc \
    init.rockchip.rc \
    ueventd.rk30board.rc

# AOSP components the prebuilt Rockchip HALs and binaries link against.
# They are built from source, the stock copies are not shipped.
PRODUCT_PACKAGES += \
    Launcher3

# Built from hardware/rockchip-rk312x/hwcomposer.  The stock binary shipped
# with the vendor image crashes in hwc_vop_config() (NULL deref in the
# boot-finished composition) and leaks a sync_fence fd per frame while the
# boot animation runs; this tree's source does not.
PRODUCT_PACKAGES += \
    hwcomposer.rk30board

# Built from hardware/rockchip/libmemtrack, where find_dir() is patched to
# tolerate the driver not exposing /sys/kernel/debug/mali0/ctx (the stock
# module uses /sys/kernel/debug/mali, and readdir(NULL) killed system_server's
# android.bg thread every time ActivityManager sampled GL memory).  This
# standalone product does not inherit device/rockchip/rk312x/device.mk, so the
# module has to be listed here instead.
PRODUCT_PACKAGES += \
    memtrack.rk312x

PRODUCT_PACKAGES += \
    audio.r_submix.default \
    audio.usb.default \
    libaudioroute \
    libcrypto \
    libhardware_legacy \
    libion \
    libjpeg \
    libkeystore_binder \
    libkeystore-engine \
    libnl \
    libssl \
    libsync \
    libtinyalsa \
    rild

# Hardware feature declarations. Only features this board actually has are
# copied: the stock ROM's permission list was used as the reference (no
# camera, GPS, NFC or telephony features).
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.audio.low_latency.xml:system/etc/permissions/android.hardware.audio.low_latency.xml \
    frameworks/native/data/etc/android.hardware.bluetooth.xml:system/etc/permissions/android.hardware.bluetooth.xml \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:system/etc/permissions/android.hardware.bluetooth_le.xml \
    frameworks/native/data/etc/android.hardware.sensor.accelerometer.xml:system/etc/permissions/android.hardware.sensor.accelerometer.xml \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:system/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml \
    frameworks/native/data/etc/android.hardware.usb.accessory.xml:system/etc/permissions/android.hardware.usb.accessory.xml \
    frameworks/native/data/etc/android.hardware.usb.host.xml:system/etc/permissions/android.hardware.usb.host.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:system/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.hardware.wifi.direct.xml:system/etc/permissions/android.hardware.wifi.direct.xml \
    frameworks/native/data/etc/android.software.app_widgets.xml:system/etc/permissions/android.software.app_widgets.xml

# The standalone product does not inherit device/rockchip/common/device.mk,
# which is what normally copies TARGET_PREBUILT_KERNEL to $OUT/kernel for
# boot.img.  Use the literal path because the product is parsed before the
# board config, so $(TARGET_PREBUILT_KERNEL) is not set here yet.
PRODUCT_COPY_FILES += \
    device/rockchip/rk312x/rk3126_frame/prebuilts/kernel:kernel

# Proprietary files (see proprietary-files.txt). Paths are installed relative
# to /system; "vendor/" ends up in /system/vendor because this ROM has no
# separate vendor partition.
PRODUCT_COPY_FILES += \
    device/rockchip/rk312x/rk3126_frame/proprietary/bin/hostapd:system/bin/hostapd \
    device/rockchip/rk312x/rk3126_frame/proprietary/bin/wpa_supplicant:system/bin/wpa_supplicant \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/audio_policy.conf:system/etc/audio_policy.conf \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/bluetooth/rtkbt.conf:system/etc/bluetooth/rtkbt.conf \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/firmware/rtl8723b_config:system/etc/firmware/rtl8723b_config \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/firmware/rtl8723b_fw:system/etc/firmware/rtl8723b_fw \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/firmware/rtl8723cs_xx_config:system/etc/firmware/rtl8723cs_xx_config \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/firmware/rtl8723cs_xx_fw:system/etc/firmware/rtl8723cs_xx_fw \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/media_codecs.xml:system/etc/media_codecs.xml \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/media_codecs_google_audio.xml:system/etc/media_codecs_google_audio.xml \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/media_codecs_google_video.xml:system/etc/media_codecs_google_video.xml \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/media_codecs_performance.xml:system/etc/media_codecs_performance.xml \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/media_codecs_rk_vpu.xml:system/etc/media_codecs_rk_vpu.xml \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/media_profiles_default.xml:system/etc/media_profiles_default.xml \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/mixer_paths.xml:system/etc/mixer_paths.xml \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/wifi/p2p_supplicant_overlay.conf:system/etc/wifi/p2p_supplicant_overlay.conf \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/wifi/wifi_efuse_8723bs-vq0_r88.map:system/etc/wifi/wifi_efuse_8723bs-vq0_r88.map \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/wifi/wifi_efuse_8723cs_d102.map:system/etc/wifi/wifi_efuse_8723cs_d102.map \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/wifi/wifi_efuse_8723cs_d708.map:system/etc/wifi/wifi_efuse_8723cs_d708.map \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/wifi/wifi_efuse_8723cs_d86.map:system/etc/wifi/wifi_efuse_8723cs_d86.map \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/wifi/wifi_efuse_8723cs_m708.map:system/etc/wifi/wifi_efuse_8723cs_m708.map \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/wifi/wifi_efuse_8723cs_m96.map:system/etc/wifi/wifi_efuse_8723cs_m96.map \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/wifi/wpa_supplicant.conf:system/etc/wifi/wpa_supplicant.conf \
    device/rockchip/rk312x/rk3126_frame/proprietary/etc/wifi/wpa_supplicant_overlay.conf:system/etc/wifi/wpa_supplicant_overlay.conf \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/egl/egl.cfg:system/lib/egl/egl.cfg \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/egl/libGLES_mali.so:system/lib/egl/libGLES_mali.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/hw/audio.primary.rk30board.so:system/lib/hw/audio.primary.rk30board.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/hw/camera.rk30board.so:system/lib/hw/camera.rk30board.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/hw/gralloc.rk30board.so:system/lib/hw/gralloc.rk30board.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/hw/lights.rk312x.so:system/lib/hw/lights.rk312x.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/hw/power.rk312x.so:system/lib/hw/power.rk312x.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/hw/sensors.rk30board.so:system/lib/hw/sensors.rk30board.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libalsautils.so:system/lib/libalsautils.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libgralloc_priv_omx.so:system/lib/libgralloc_priv_omx.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libisp_silicomimageisp_api.so:system/lib/libisp_silicomimageisp_api.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libjpeghwdec.so:system/lib/libjpeghwdec.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libjpeghwenc.so:system/lib/libjpeghwenc.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libomxvpu_dec.so:system/lib/libomxvpu_dec.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libomxvpu_enc.so:system/lib/libomxvpu_enc.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libril-rk29-dataonly.so:system/lib/libril-rk29-dataonly.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/librk_vpuapi.so:system/lib/librk_vpuapi.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libRkOMX_Resourcemanager.so:system/lib/libRkOMX_Resourcemanager.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libstagefrighthw.so:system/lib/libstagefrighthw.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libstdc++.so:system/lib/libstdc++.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libvpu.so:system/lib/libvpu.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/modules/esp8089.ko:system/lib/modules/esp8089.ko \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/modules/esp_init_data.bin:system/lib/modules/esp_init_data.bin \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/modules/init_data.conf:system/lib/modules/init_data.conf \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/modules/mali.ko:system/lib/modules/mali.ko \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/modules/optee.ko:system/lib/modules/optee.ko \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/modules/optee_armtz.ko:system/lib/modules/optee_armtz.ko \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/modules/rk29-ipp.ko:system/lib/modules/rk29-ipp.ko \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/modules/rk29-ipp.ko.3.0.101+:system/lib/modules/rk29-ipp.ko.3.0.101+ \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/modules/rk29-ipp.ko.3.0.36+:system/lib/modules/rk29-ipp.ko.3.0.36+ \
    device/rockchip/rk312x/rk3126_frame/proprietary/usr/keylayout/ff680000_pwm.kl:system/usr/keylayout/ff680000_pwm.kl \
    device/rockchip/rk312x/rk3126_frame/proprietary/usr/keylayout/rk29-keypad.kl:system/usr/keylayout/rk29-keypad.kl \
    device/rockchip/rk312x/rk3126_frame/proprietary/usr/keylayout/rtkbt_virtual_hid.kl:system/usr/keylayout/rtkbt_virtual_hid.kl

# Rockchip media/graphics libraries shipped with the stock ROM.  The
# prebuilt HALs and mediaserver link against these (libffmpeg.so, libiep.so,
# libOMX_Core.so, librk_audio.so, ...); without them mediaserver cannot
# start and SystemServer blocks forever waiting for media.audio_policy.
PRODUCT_COPY_FILES += \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/hw/audio.a2dp.default.so:system/lib/hw/audio.a2dp.default.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/hw/audio.vr_bee_hidraw.default.so:system/lib/hw/audio.vr_bee_hidraw.default.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/hw/gpu.rk30board.so:system/lib/hw/gpu.rk30board.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libapedec.so:system/lib/libapedec.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libboot_optimization.so:system/lib/libboot_optimization.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libffmpeg.so:system/lib/libffmpeg.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libhevcdec.so:system/lib/libhevcdec.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libiep.so:system/lib/libiep.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libjesancache.so:system/lib/libjesancache.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libjhead_jni.so:system/lib/libjhead_jni.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libjhead.so:system/lib/libjhead.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libmultiwindow.so:system/lib/libmultiwindow.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libntfs-3g.so:system/lib/libntfs-3g.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libOMX_Core.so:system/lib/libOMX_Core.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libperformance_runtime.so:system/lib/libperformance_runtime.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libpppoe-jni.so:system/lib/libpppoe-jni.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/librk_audio.so:system/lib/librk_audio.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/librkbm.so:system/lib/librkbm.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/librk_demux.so:system/lib/librk_demux.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/librk_hevcdec.so:system/lib/librk_hevcdec.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/librkswscale.so:system/lib/librkswscale.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/librkwmapro.so:system/lib/librkwmapro.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/librockchip_update_jni.so:system/lib/librockchip_update_jni.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libstlport.so:system/lib/libstlport.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libsupol.so:system/lib/libsupol.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libwebrtc_audio_coding.so:system/lib/libwebrtc_audio_coding.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/libwmisc.so:system/lib/libwmisc.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/rtkbt/3dd_service.so:system/lib/rtkbt/3dd_service.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/rtkbt/autopair_huawei.so:system/lib/rtkbt/autopair_huawei.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/rtkbt/autopair.so:system/lib/rtkbt/autopair.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/rtkbt/autopair_stack.so:system/lib/rtkbt/autopair_stack.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/rtkbt/heartbeat.so:system/lib/rtkbt/heartbeat.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/rtkbt/vr_bee1_hidraw.so:system/lib/rtkbt/vr_bee1_hidraw.so \
    device/rockchip/rk312x/rk3126_frame/proprietary/lib/rtkbt/vr_bee2_hidraw.so:system/lib/rtkbt/vr_bee2_hidraw.so
