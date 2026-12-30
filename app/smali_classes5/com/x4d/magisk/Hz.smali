.class public final Lcom/x4d/magisk/Hz;
.super Ljava/lang/Object;
.source "Hz.java"


# static fields
.field private static final CORE:[[Ljava/lang/String;

.field private static final KEYS:[[Ljava/lang/String;

.field private static final PROPS:[[Ljava/lang/String;

.field private static final STOP:Ljava/lang/String; = "kill $(cat /data/local/tmp/x4dhz.pid 2>/dev/null) 2>/dev/null\n"


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 20
    const/16 v0, 0x54

    new-array v0, v0, [[Ljava/lang/String;

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "global"

    aput-object v2, v1, v4

    const-string v2, "low_power"

    aput-object v2, v1, v5

    const-string v2, "=0"

    aput-object v2, v1, v6

    aput-object v1, v0, v4

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "secure"

    aput-object v2, v1, v4

    const-string v2, "user_refresh_rate"

    aput-object v2, v1, v5

    const-string v2, "i"

    aput-object v2, v1, v6

    aput-object v1, v0, v5

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "secure"

    aput-object v2, v1, v4

    const-string v2, "miui_refresh_rate"

    aput-object v2, v1, v5

    const-string v2, "i"

    aput-object v2, v1, v6

    aput-object v1, v0, v6

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "system"

    aput-object v2, v1, v4

    const-string v2, "min_frame_rate"

    aput-object v2, v1, v5

    const-string v2, "i"

    aput-object v2, v1, v6

    aput-object v1, v0, v7

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "system"

    aput-object v2, v1, v4

    const-string v2, "max_frame_rate"

    aput-object v2, v1, v5

    const-string v2, "i"

    aput-object v2, v1, v6

    aput-object v1, v0, v8

    const/4 v1, 0x5

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "tran_refresh_mode"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "last_tran_refresh_mode_in_refresh_setting"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "min_fps"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x8

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "max_fps"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x9

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "tran_need_recovery_refresh_mode"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xa

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display_min_refresh_rate"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xb

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "min_refresh_rate"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xc

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "max_refresh_rate"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xd

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "peak_refresh_rate"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xe

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "secure"

    aput-object v3, v2, v4

    const-string v3, "refresh_rate_mode"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xf

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "user_refresh_rate"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x10

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "thermal_limit_refresh_rate"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x11

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "NV_FPSLIMIT"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x12

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "fps.limit.is.now"

    aput-object v3, v2, v5

    const-string v3, "=locked"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x13

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "power.dfps.level"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x14

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "disable_idle_fps"

    aput-object v3, v2, v5

    const-string v3, "=true"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x15

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "disable_idle_fps.threshold"

    aput-object v3, v2, v5

    const-string v3, "=1"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x16

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "fps.idle_control"

    aput-object v3, v2, v5

    const-string v3, "=false"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x17

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "metadata_dynfps.disabel"

    aput-object v3, v2, v5

    const-string v3, "=1"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x18

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "enable_dpps_dynamic_fps"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x19

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display.disable_dynamic_fps"

    aput-object v3, v2, v5

    const-string v3, "=1"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display.disable_metadata_dynamic_fps"

    aput-object v3, v2, v5

    const-string v3, "=1"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display.low_framerate_limit"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display.defer_fps_frame_count"

    aput-object v3, v2, v5

    const-string v3, "=2"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display.refresh_rate"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display.large_comp_hint_fps"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display.enable_pref_hint_for_low_fps"

    aput-object v3, v2, v5

    const-string v3, "=1"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x20

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display.enable_optimal_refresh_rate"

    aput-object v3, v2, v5

    const-string v3, "=1"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x21

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display.enable_idle_content_fps_hint"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x22

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display.refresh_rate_changeable"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x23

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display.disable_mitigated_fps"

    aput-object v3, v2, v5

    const-string v3, "=1"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x24

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display.idle_time"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x25

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display.idle_time_inactive"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x26

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "dfps.enable"

    aput-object v3, v2, v5

    const-string v3, "=false"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x27

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "smart_dfps.enable"

    aput-object v3, v2, v5

    const-string v3, "=false"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x28

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "fps.switch.thermal"

    aput-object v3, v2, v5

    const-string v3, "=false"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x29

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "fps.switch.default"

    aput-object v3, v2, v5

    const-string v3, "=false"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "smart_dfps.idle_fps"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "display.idle_default_fps"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "smart_dfps.app_switch_fps"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "display.fod_monitor_default_fps"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "tran_refresh_rate_video_detector.support"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "tran_default_auto_refresh.support"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x30

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "tran_default_refresh_mode"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x31

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "tran_low_battery_60hz_refresh_rate.support"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x32

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "tran_90hz_refresh_rate.not_support"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x33

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "surfaceflinger.idle_reduce_framerate_enable"

    aput-object v3, v2, v5

    const-string v3, "=false"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x34

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "tran_custom_refresh_rate_config.support"

    aput-object v3, v2, v5

    const-string v3, "=1"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x35

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "transsion.frame_override.support"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x36

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "transsion.tran_refresh_rate.support"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x37

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "refresh_rate_mode"

    aput-object v3, v2, v5

    const-string v3, "=1"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x38

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "refresh_rate_switching_type"

    aput-object v3, v2, v5

    const-string v3, "=1"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x39

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "refresh_rate_force_high"

    aput-object v3, v2, v5

    const-string v3, "=1"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "surface_flinger.use_content_detection_for_refresh_rate"

    aput-object v3, v2, v5

    const-string v3, "=false"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "media.recorder-max-base-layer-fps"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "vendor.fps.switch.default"

    aput-object v3, v2, v5

    const-string v3, "=true"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "vendor.disable_idle_fps"

    aput-object v3, v2, v5

    const-string v3, "=true"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "vendor.display.default_fps"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "vendor.display.idle_default_fps"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x40

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "vendor.display.enable_optimize_refresh"

    aput-object v3, v2, v5

    const-string v3, "=1"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x41

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "vendor.display.video_or_camera_fps.support"

    aput-object v3, v2, v5

    const-string v3, "=true"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x42

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "game_driver_min_frame_rate"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x43

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "game_driver_max_frame_rate"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x44

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "game_driver_power_saving_mode"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x45

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "game_driver_frame_skip_enable"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x46

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "game_driver_vsync_enable"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x47

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "game_driver_gpu_mode"

    aput-object v3, v2, v5

    const-string v3, "=1"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x48

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "game_driver_fps_limit"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x49

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "global"

    aput-object v3, v2, v4

    const-string v3, "refresh.active"

    aput-object v3, v2, v5

    const-string v3, "=1"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x4a

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "fps_limit"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x4b

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "max_refresh_rate_for_ui"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x4c

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "hwui_refresh_rate"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x4d

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "display_refresh_rate"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x4e

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "max_refresh_rate_for_gaming"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x4f

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "fstb_target_fps_margin_high_fps"

    aput-object v3, v2, v5

    const-string v3, "=20"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x50

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "fstb_target_fps_margin_low_fps"

    aput-object v3, v2, v5

    const-string v3, "=20"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x51

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "gcc_fps_margin"

    aput-object v3, v2, v5

    const-string v3, "=10"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x52

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "tran_low_battery_60hz_refresh_rate.support"

    aput-object v3, v2, v5

    const-string v3, "=0"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x53

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "vendor.display.refresh_rate"

    aput-object v3, v2, v5

    const-string v3, "i"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/Hz;->KEYS:[[Ljava/lang/String;

    .line 108
    const/16 v0, 0x3f

    new-array v0, v0, [[Ljava/lang/String;

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "debug.sf.frame_rate_multiple_threshold"

    aput-object v2, v1, v4

    const-string v2, "%N"

    aput-object v2, v1, v5

    aput-object v1, v0, v4

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "debug.sf.log_expensive_rendering"

    aput-object v2, v1, v4

    const-string v2, "true"

    aput-object v2, v1, v5

    aput-object v1, v0, v5

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "debug.sf.scroll_boost_refreshrate"

    aput-object v2, v1, v4

    const-string v2, "%N"

    aput-object v2, v1, v5

    aput-object v1, v0, v6

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "debug.sf.touch_boost_refreshrate"

    aput-object v2, v1, v4

    const-string v2, "%N"

    aput-object v2, v1, v5

    aput-object v1, v0, v7

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "debug.sf.high_speed_scroll_factor"

    aput-object v2, v1, v4

    const-string v2, "25"

    aput-object v2, v1, v5

    aput-object v1, v0, v8

    const/4 v1, 0x5

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sf.enable_refresh_rate_restriction_for_app_switch"

    aput-object v3, v2, v4

    const-string v3, "1"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.mediatek_high_frame_rate_multiple_display_mode"

    aput-object v3, v2, v4

    const-string v3, "0"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.mediatek_high_frame_rate_sf_set_big_core_fps_threshold"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x8

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.display.fps"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x9

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.display_refresh_rate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xa

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.display.refresh_rate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xb

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.game.minfps"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xc

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.game.maxfps"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xd

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.game.minframerate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xe

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.game.maxframerate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xf

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.min_refresh_rate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x10

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.max_refresh_rate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x11

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.peak_refresh_rate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x12

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.sf.fps"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x13

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.smartfps"

    aput-object v3, v2, v4

    const-string v3, "1"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x14

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.display.min_refresh_rate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x15

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.vsync_optimization_enable"

    aput-object v3, v2, v4

    const-string v3, "false"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x16

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.hwui.dyn_vsync"

    aput-object v3, v2, v4

    const-string v3, "0"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x17

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.vsync"

    aput-object v3, v2, v4

    const-string v3, "false"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x18

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.hwui.fps_mode"

    aput-object v3, v2, v4

    const-string v3, "1"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x19

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.first.frame.accelerates"

    aput-object v3, v2, v4

    const-string v3, "true"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.fps_unlock_allowed"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.display.max_fps"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.video.max.fps"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sys.surfaceflinger.idle_reduce_framerate_enable"

    aput-object v3, v2, v4

    const-string v3, "false"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.display.fps"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.display_refresh_rate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x20

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.display.refresh_rate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x21

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.game.minfps"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x22

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.game.maxfps"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x23

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.game.minframerate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x24

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.game.maxframerate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x25

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.min_refresh_rate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x26

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.max_refresh_rate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x27

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.peak_refresh_rate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x28

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.sf.fps"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x29

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.smartfps"

    aput-object v3, v2, v4

    const-string v3, "1"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.display.min_refresh_rate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.vsync_optimization_enable"

    aput-object v3, v2, v4

    const-string v3, "false"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.hwui.dyn_vsync"

    aput-object v3, v2, v4

    const-string v3, "0"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.vsync"

    aput-object v3, v2, v4

    const-string v3, "false"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.hwui.fps_mode"

    aput-object v3, v2, v4

    const-string v3, "1"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.first.frame.accelerates"

    aput-object v3, v2, v4

    const-string v3, "true"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x30

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.fps_unlock_allowed"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x31

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.display.max_fps"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x32

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.video.max.fps"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x33

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sys.surfaceflinger.idle_reduce_framerate_enable"

    aput-object v3, v2, v4

    const-string v3, "false"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x34

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.hwui.refresh_rate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x35

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sf.perf_mode"

    aput-object v3, v2, v4

    const-string v3, "1"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x36

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sf.set_idle_timer_ms"

    aput-object v3, v2, v4

    const-string v3, "500"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x37

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sf.latch_unsignaled"

    aput-object v3, v2, v4

    const-string v3, "1"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x38

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sf.high_fps_early_phase_offset_ns"

    aput-object v3, v2, v4

    const-string v3, "2000000"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x39

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.sf.high_fps_late_app_phase_offset_ns"

    aput-object v3, v2, v4

    const-string v3, "500000"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.graphics.game_default_frame_rate"

    aput-object v3, v2, v4

    const-string v3, "%N"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.graphics.game_default_frame_rate.disabled"

    aput-object v3, v2, v4

    const-string v3, "true"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "persist.sys.gpu_perf_mode"

    aput-object v3, v2, v4

    const-string v3, "1"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "debug.mtk.powerhal.hint.bypass"

    aput-object v3, v2, v4

    const-string v3, "1"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "persist.sys.surfaceflinger.idle_reduce_framerate_enable"

    aput-object v3, v2, v4

    const-string v3, "false"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/Hz;->PROPS:[[Ljava/lang/String;

    .line 174
    const/16 v0, 0x9

    new-array v0, v0, [[Ljava/lang/String;

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "system"

    aput-object v2, v1, v4

    const-string v2, "peak_refresh_rate"

    aput-object v2, v1, v5

    aput-object v1, v0, v4

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "system"

    aput-object v2, v1, v4

    const-string v2, "min_refresh_rate"

    aput-object v2, v1, v5

    aput-object v1, v0, v5

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "system"

    aput-object v2, v1, v4

    const-string v2, "max_refresh_rate"

    aput-object v2, v1, v5

    aput-object v1, v0, v6

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "system"

    aput-object v2, v1, v4

    const-string v2, "user_refresh_rate"

    aput-object v2, v1, v5

    aput-object v1, v0, v7

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "system"

    aput-object v2, v1, v4

    const-string v2, "thermal_limit_refresh_rate"

    aput-object v2, v1, v5

    aput-object v1, v0, v8

    const/4 v1, 0x5

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "secure"

    aput-object v3, v2, v4

    const-string v3, "user_refresh_rate"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "secure"

    aput-object v3, v2, v4

    const-string v3, "miui_refresh_rate"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "min_frame_rate"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x8

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "system"

    aput-object v3, v2, v4

    const-string v3, "max_frame_rate"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    sput-object v0, Lcom/x4d/magisk/Hz;->CORE:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static apply(Landroid/app/Activity;ILandroid/widget/TextView;)V
    .locals 1

    .prologue
    .line 305
    new-instance v0, Lcom/x4d/magisk/Hz$2;

    invoke-direct {v0, p1, p0, p2}, Lcom/x4d/magisk/Hz$2;-><init>(ILandroid/app/Activity;Landroid/widget/TextView;)V

    .line 334
    invoke-virtual {v0}, Lcom/x4d/magisk/Hz$2;->start()V

    .line 335
    return-void
.end method

.method static apps(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .prologue
    .line 260
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/x4d/magisk/Hz;->games(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 261
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.category.LAUNCHER"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 262
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 263
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 264
    const-string v3, "[A-Za-z0-9._]+"

    invoke-virtual {v0, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 265
    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 268
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static display(Landroid/content/Context;)Landroid/view/Display;
    .locals 2

    .prologue
    .line 195
    const-string v0, "display"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    return-object v0
.end method

.method static force(Landroid/content/Context;I)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/16 v13, 0x20

    const/4 v12, 0x1

    const/4 v1, 0x0

    .line 203
    invoke-static {p0}, Lcom/x4d/magisk/Boost;->maxHz(Landroid/content/Context;)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 205
    const-string v0, "kill $(cat /data/local/tmp/x4dhz.pid 2>/dev/null) 2>/dev/null\ncmd display clear-user-preferred-display-mode 2>/dev/null\nservice call SurfaceFlinger 1035 i32 -1 >/dev/null 2>&1\n"

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 206
    const-string v0, "hz"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 208
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move v0, v1

    .line 209
    :goto_0
    sget-object v5, Lcom/x4d/magisk/Hz;->KEYS:[[Ljava/lang/String;

    array-length v5, v5

    if-ge v0, v5, :cond_1

    .line 210
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "hz_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/x4d/magisk/Hz;->KEYS:[[Ljava/lang/String;

    aget-object v6, v6, v0

    aget-object v6, v6, v1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/x4d/magisk/Hz;->KEYS:[[Ljava/lang/String;

    aget-object v6, v6, v0

    aget-object v6, v6, v12

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 211
    const-string v5, "echo \""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "=$(settings get "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/x4d/magisk/Hz;->KEYS:[[Ljava/lang/String;

    aget-object v6, v6, v0

    aget-object v6, v6, v1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/x4d/magisk/Hz;->KEYS:[[Ljava/lang/String;

    aget-object v6, v6, v0

    aget-object v6, v6, v12

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")\"\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 214
    :cond_1
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_4

    .line 215
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 216
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 217
    const-string v4, "\n"

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v0, v1

    :goto_1
    if-ge v0, v5, :cond_3

    aget-object v6, v4, v0

    .line 218
    const/16 v7, 0x3d

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 219
    if-lez v7, :cond_2

    .line 221
    const/4 v8, 0x0

    :try_start_0
    invoke-virtual {v6, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 222
    if-ltz v8, :cond_2

    sget-object v9, Lcom/x4d/magisk/Hz;->KEYS:[[Ljava/lang/String;

    array-length v9, v9

    if-ge v8, v9, :cond_2

    .line 223
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "hz_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v10, Lcom/x4d/magisk/Hz;->KEYS:[[Ljava/lang/String;

    aget-object v10, v10, v8

    const/4 v11, 0x0

    aget-object v10, v10, v11

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v10, Lcom/x4d/magisk/Hz;->KEYS:[[Ljava/lang/String;

    aget-object v8, v10, v8

    const/4 v10, 0x1

    aget-object v8, v8, v10

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v8, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 217
    :cond_2
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 229
    :cond_3
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 231
    :cond_4
    const-string v0, "forceHz"

    invoke-static {p0, v0, v3}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 233
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 234
    const-string v0, "cmd power set-mode 0\n"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v0, v1

    .line 235
    :goto_3
    sget-object v2, Lcom/x4d/magisk/Hz;->PROPS:[[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_6

    .line 236
    const-string v2, "setprop "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v5, Lcom/x4d/magisk/Hz;->PROPS:[[Ljava/lang/String;

    aget-object v5, v5, v0

    aget-object v5, v5, v1

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v2, "%N"

    sget-object v6, Lcom/x4d/magisk/Hz;->PROPS:[[Ljava/lang/String;

    aget-object v6, v6, v0

    aget-object v6, v6, v12

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    :goto_4
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " 2>/dev/null\n"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 236
    :cond_5
    sget-object v2, Lcom/x4d/magisk/Hz;->PROPS:[[Ljava/lang/String;

    aget-object v2, v2, v0

    aget-object v2, v2, v12

    goto :goto_4

    .line 238
    :cond_6
    const-string v0, "cmd device_config put system display_refresh_rate "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " 2>/dev/null\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    const-string v0, "cmd display set-match-content-frame-rate-pref 1\n"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v0, v1

    .line 240
    :goto_5
    sget-object v2, Lcom/x4d/magisk/Hz;->KEYS:[[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_7

    .line 241
    const-string v2, "settings put "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v5, Lcom/x4d/magisk/Hz;->KEYS:[[Ljava/lang/String;

    aget-object v5, v5, v0

    aget-object v5, v5, v1

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v5, Lcom/x4d/magisk/Hz;->KEYS:[[Ljava/lang/String;

    aget-object v5, v5, v0

    aget-object v5, v5, v12

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0, v3}, Lcom/x4d/magisk/Hz;->value(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " 2>/dev/null\n"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 240
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 243
    :cond_7
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mode=2,skiagl=1,downscaleFactor=1.0,fps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":mode=3,skiagl=0,downscaleFactor=1.0,fps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 246
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "for g in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/x4d/magisk/Hz;->games(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "; do { device_config put game_overlay $g "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; cmd game mode performance $g; } >/dev/null 2>&1; done\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 247
    invoke-static {p0, p1}, Lcom/x4d/magisk/HzFix;->cmd(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/x4d/magisk/GameHold;->picked(Landroid/content/Context;I)V

    return-void

    .line 225
    :catch_0
    move-exception v6

    goto/16 :goto_2
.end method

.method static forced(Landroid/content/Context;)Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 199
    const-string v1, "forceHz"

    invoke-static {p0, v1, v0}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method static games(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    .prologue
    .line 250
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v0, "com.activision.callofduty.shooter com.garena.game.codm com.activision.callofduty.warzone"

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 251
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    .line 252
    iget v3, v0, Landroid/content/pm/ApplicationInfo;->category:I

    if-nez v3, :cond_0

    iget-object v3, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const-string v4, "[A-Za-z0-9._]+"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_0

    .line 253
    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 256
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static label(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 289
    const-string v0, "forceFps"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->num(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    .line 290
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/x4d/magisk/Hz;->forced(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    if-gtz v0, :cond_1

    :cond_0
    const-string v0, "OFF"

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 app frame rate and screen for every app. Uses more battery"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " FPS"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method static pick(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 5

    .prologue
    const/4 v3, 0x5

    .line 294
    new-array v0, v3, [I

    fill-array-data v0, :array_0

    .line 295
    new-instance v1, Landroid/app/AlertDialog$Builder;

    const v2, 0x10302d1

    invoke-direct {v1, p0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v2, "Lock frame rate"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "Off"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "60"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "90"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "120"

    aput-object v4, v2, v3

    const/4 v3, 0x4

    const-string v4, "144 (screen stays at its maximum)"

    aput-object v4, v2, v3

    new-instance v3, Lcom/x4d/magisk/Hz$1;

    invoke-direct {v3, p0, v0, p1}, Lcom/x4d/magisk/Hz$1;-><init>(Landroid/app/Activity;[ILandroid/widget/TextView;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 300
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 301
    return-void

    .line 294
    :array_0
    .array-data 4
        0x0
        0x3c
        0x5a
        0x78
        0x90
    .end array-data
.end method

.method static release(Landroid/content/Context;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v9, 0x1

    const/4 v1, 0x0

    .line 272
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v0, "cmd display clear-user-preferred-display-mode 2>/dev/null\nservice call SurfaceFlinger 1035 i32 -1 >/dev/null 2>&1\nsetprop debug.graphics.game_default_frame_rate.disabled false\n"

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 273
    const-string v0, "kill $(cat /data/local/tmp/x4dhz.pid 2>/dev/null) 2>/dev/null\n"

    invoke-virtual {v2, v1, v0}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    const-string v0, "cmd display set-match-content-frame-rate-pref 1; settings delete secure match_content_frame_rate\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "for g in "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/x4d/magisk/Hz;->apps(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "; do device_config delete game_overlay $g >/dev/null 2>&1; cmd game mode standard $g >/dev/null 2>&1; done\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 276
    sget-object v3, Lcom/x4d/magisk/Hz;->KEYS:[[Ljava/lang/String;

    array-length v4, v3

    move v0, v1

    :goto_0
    if-ge v0, v4, :cond_1

    aget-object v5, v3, v0

    .line 277
    const-string v6, "hz"

    invoke-virtual {p0, v6, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "hz_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v8, v5, v1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v8, v5, v9

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "null"

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 278
    const-string v7, "[A-Za-z0-9._-]+"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    const-string v7, "null"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 279
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "settings put "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v8, v5, v1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v5, v5, v9

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 276
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 281
    :cond_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "settings delete "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object v7, v5, v1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object v5, v5, v9

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 284
    :cond_1
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/x4d/magisk/ShizukuHelper;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 285
    const-string v0, "forceHz"

    invoke-static {p0, v0, v1}, Lcom/x4d/magisk/Prefs;->setNum(Landroid/content/Context;Ljava/lang/String;I)V

    .line 286
    return-void
.end method

.method public static session(Landroid/content/Context;I)V
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 188
    move v0, v1

    :goto_0
    sget-object v2, Lcom/x4d/magisk/Hz;->CORE:[[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    .line 189
    sget-object v2, Lcom/x4d/magisk/Hz;->CORE:[[Ljava/lang/String;

    aget-object v2, v2, v0

    aget-object v2, v2, v1

    sget-object v3, Lcom/x4d/magisk/Hz;->CORE:[[Ljava/lang/String;

    aget-object v3, v3, v0

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v2, v3, v4}, Lcom/x4d/magisk/Tweaks;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 188
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 191
    :cond_0
    return-void
.end method

.method static value(II)Ljava/lang/String;
    .locals 2

    .prologue
    .line 183
    sget-object v0, Lcom/x4d/magisk/Hz;->KEYS:[[Ljava/lang/String;

    aget-object v0, v0, p0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    .line 184
    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
