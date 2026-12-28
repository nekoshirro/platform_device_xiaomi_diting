/*
 * Copyright (C) 2021-2026 The LineageOS Project
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <libinit_dalvik_heap.h>
#include <libinit_variant.h>
#include <libinit_utils.h>

#include "vendor_init.h"

#define FINGERPRINT_CN "Xiaomi/diting/diting:15/AQ3A.250226.002/OS3.0.4.0.VLFCNXM:user/release-keys"
#define FINGERPRINT_GL "Xiaomi/diting/diting:15/AQ3A.250226.002/OS3.0.4.0.VLFCNXM:user/release-keys"
#define FINGERPRINT_JP "Xiaomi/diting/diting:15/AQ3A.250226.002/OS3.0.4.0.VLFCNXM:user/release-keys"

static const variant_info_t diting_cn_info = {
    .hwc_value = "CN",
    .sku_value = "",

    .brand = "Redmi",
    .device = "diting",
    .marketname = "Redmi K50 Ultra",
    .model = "22081212C",
    // Force diting_global for MiuiCamera compatibility
    .mod_device = "diting_global",
    .build_fingerprint = FINGERPRINT_CN,
};

static const variant_info_t diting_global_info = {
    .hwc_value = "GL",
    .sku_value = "",

    .brand = "Redmi",
    .device = "diting",
    .marketname = "Redmi K50 Ultra",
    .model = "22081212C",
    .mod_device = "diting_global",
    .build_fingerprint = FINGERPRINT_GL,
};

static const variant_info_t diting_jp_info = {
    .hwc_value = "JP",
    .sku_value = "",

    .brand = "Redmi",
    .device = "diting",
    .marketname = "Redmi K50 Ultra",
    .model = "22081212C",
    .mod_device = "diting_global",
    .build_fingerprint = FINGERPRINT_JP,
};

static const std::vector<variant_info_t> variants = {
    diting_cn_info,
    diting_global_info,
    diting_jp_info,
};

void vendor_load_properties() {
    set_dalvik_heap();
    search_variant(variants);

    // SafetyNet workaround
    property_override("ro.boot.verifiedbootstate", "green");
}
