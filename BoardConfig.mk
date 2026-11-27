#
# Denver B-102K-Z (RK3126 Frameo digital photo frame) board configuration.
#
# Hardware taken from the unit's rkdumper image:
#   - RK3126, quad Cortex-A7, Mali-400 MP2, 32-bit
#   - 8 GiB eMMC (rksdmmc@1021c000), ext4 /data
#   - 800x1280 native panel (1280x800 landscape, ro.sf.hwrotation=90), 160 dpi
#   - RTL8723CS: SDIO Wi-Fi, UART Bluetooth on ttyS0
#   - GSLX680 touch, PIR motion sensor, no camera/GPS/NFC/modem
#
# The stock Android 6.0 ROM runs a Rockchip 3.10.92 kernel; its zImage, DTB
# (resource.img) and the proprietary kernel modules are used verbatim so the
# modules' vermagic matches.  The BSP kernel-3.10/ source tree is kept for
# reference only.
#

DEVICE_PATH := device/rockchip/rk312x/rk3126_frame

# Architecture
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a7
TARGET_CPU_SMP := true

# Board
TARGET_BOARD_PLATFORM := rk312x
TARGET_BOARD_PLATFORM_GPU := mali400
# ro.hardware=rk30board is what the stock init scripts and Rockchip HALs use.
TARGET_BOARD_HARDWARE := rk30board
TARGET_BOOTLOADER_BOARD_NAME := rk30board
TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true

# Kernel (stock, see above)
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilts/kernel
TARGET_PREBUILT_RESOURCE := $(DEVICE_PATH)/prebuilts/resource.img
BOARD_KERNEL_BASE := 0x60400000
BOARD_KERNEL_PAGESIZE := 16384
# Stock boot image header: ramdisk at base+0x01c00000, ATAGs at base+0xffc88000
# (wraps to 0x60088000, matching the dump).  The command line is empty because
# the Rockchip U-Boot supplies androidboot.hardware=rk30board and the rest.
BOARD_KERNEL_CMDLINE :=
BOARD_MKBOOTIMG_ARGS := --ramdisk_offset 0x01c00000 --tags_offset 0xffc88000

# Partitions: exact layout from frame-dump/parameter (8 GiB eMMC).
#   boot    0x0000B000 sectors = 22 MiB
#   recovery 0x00010000 sectors = 32 MiB
#   cache   0x00040000 sectors = 128 MiB
#   system  0x00240000 sectors = 1.125 GiB
#   userdata starts at 0x002F9000 (~1.5 GiB offset), 2 GiB image
BOARD_BOOTIMAGE_PARTITION_SIZE := 23068672
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 33554432
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 1207959552
BOARD_CACHEIMAGE_PARTITION_SIZE := 134217728
BOARD_USERDATAIMAGE_PARTITION_SIZE := 2147483648
BOARD_FLASH_BLOCK_SIZE := 1048576

# Filesystems
TARGET_USERIMAGES_USE_EXT4 := true
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4

# Rockchip's common policy defines types used by the platform policy (for
# example nvm_block_device in toolbox.te).
BOARD_SEPOLICY_DIRS += device/rockchip/common/sepolicy

# Recovery: Android 6.0 uses the same five-column fs_mgr table for both the
# boot ramdisk (/fstab.rk30board) and /etc/recovery.fstab.
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/etc/fstab.rk30board

# Properties
TARGET_SYSTEM_PROP := $(DEVICE_PATH)/system.prop

# OTA
TARGET_OTA_ASSERT_DEVICE := B-102K-Z

# Jack runs a multi-GB build server and is fragile/OOM-prone in containers;
# use the javac + dx path instead.
ANDROID_COMPILE_WITH_JACK := false

# Graphics: stock ION-based gralloc/HWC are shipped as proprietary files.
GRAPHIC_MEMORY_PROVIDER := ion
BOARD_USE_LOW_MEM := false
ENABLE_CPUSETS := true

# Bluedroid build config: system/bt/hci/src/vendor.c includes
# bdroid_buildcfg.h whenever BLUETOOTH_RTK is defined (the Realtek stack).
BOARD_BLUETOOTH_BDROID_BUILDCFG_INCLUDE_DIR := $(DEVICE_PATH)/bluetooth

# No HDMI, no modem, no OPTEE userspace on this unit.
BOARD_SUPPORT_HDMI := false
BOARD_HAVE_FLASH := false
PRODUCT_HAVE_OPTEE := false

# Sensor HAL is the stock one (ST accelerometer, GSLX680 touch is input-only).
BOARD_SENSOR_ST := true
BOARD_GRAVITY_SENSOR_SUPPORT := true

DEVICE_PACKAGE_OVERLAYS += $(DEVICE_PATH)/overlay
PRODUCT_PACKAGE_OVERLAYS += $(DEVICE_PATH)/overlay
