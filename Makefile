# SPDX-License-Identifier: GPL-2.0
vendor := $(src)

ifeq ($(CONFIG_ARCH_CANOE),y)
DTC_INCLUDE += \
	$(srctree)/../vendor/qcom/sm8850-modules/qcom/opensource/audio-kernel/include \
	$(srctree)/../vendor/qcom/sm8850-modules/qcom/opensource/camera-kernel \
	$(srctree)/../vendor/qcom/sm8850-modules/qcom/opensource/synx-kernel
endif

ifneq "$(wildcard $(vendor)/qcom)" ""
	subdir-y += qcom
endif

# Techpack devicetrees built inline expect what their external build passes
ifeq ($(CONFIG_ARCH_CANOE),y)
export MSM_ARCH := canoe
endif
export CAMERA_DEVICETREE_ROOT := $(vendor)/qcom/camera
export SYNX_DEVICETREE_ROOT := $(vendor)/qcom/synx

# Silence all DTC warnings by default
DTC_FLAGS += -q
