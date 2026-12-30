THEOS ?= $(HOME)/theos
ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0
include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = SuboTap
SuboTap_FILES = main.m
SuboTap_FRAMEWORKS = UIKit AVFoundation
SuboTap_CFLAGS = -fobjc-arc
SuboTap_CODESIGN_FLAGS = -SSuboTap.entitlements

include $(THEOS_MAKE_PATH)/application.mk
