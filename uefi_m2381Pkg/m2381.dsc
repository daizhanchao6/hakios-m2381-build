##
#  HakiOS UEFI platform descriptor for Meizu 20 (m2381 / SM8550 kalama).
#  Derived from Mu-Silicium Platforms/Xiaomi/nuwaPkg/nuwa.dsc (same SoC).
#  Every PCD below must be checked against the phone before it is trusted:
#  the panel size is from the live device tree, SMBIOS strings are guesses.
#
#  SPDX-License-Identifier: BSD-2-Clause-Patent
##

################################################################################
#
# Defines Section
#
################################################################################
[Defines]
  PLATFORM_NAME                  = m2381
  PLATFORM_GUID                  = 9B4F6A21-3C7D-4E58-9A02-6D1E8F5B47C3
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION              = 0x00010005
  OUTPUT_DIRECTORY               = Build/m2381Pkg
  SUPPORTED_ARCHITECTURES        = AARCH64
  BUILD_TARGETS                  = RELEASE|DEBUG
  SKUID_IDENTIFIER               = DEFAULT
  FLASH_DEFINITION               = m2381Pkg/m2381.fdf
  USE_CUSTOM_DISPLAY_DRIVER      = 1

  # Meizu 20 is SM8550-AB (kalama).  Keep 0 unless qfprom says otherwise.
  SOC_TYPE                       = 0

!include KailuaPkg/KailuaPkg.dsc.inc

[PcdsFixedAtBuild]
  # DDR base - from the live DT / nuwa's memory map.
  gArmTokenSpaceGuid.PcdSystemMemoryBase|0x80000000

  # UEFI stack - from nuwa's MemoryMapLib, must match m2381Pkg's copy.
  gArmPlatformTokenSpaceGuid.PcdCPUCoresStackBase|0xA760D000
  gArmPlatformTokenSpaceGuid.PcdCPUCorePrimaryStackSize|0x40000

  # SMBIOS - descriptive only; not used to bring up hardware.
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemManufacturer|"Meizu"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemModel|"20"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"m2381"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"Meizu_20_m2381"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"m2381"

  # Simple frame buffer - from the live DT panel: 1080 x 2400 @ 32bpp.
  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferWidth|1080
  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferHeight|2400
  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferColorDepth|32

  # Platform PEI boot type.
  gQcomPkgTokenSpaceGuid.PcdPlatformType|"LA"

[LibraryClasses]
  MemoryMapLib|m2381Pkg/Library/MemoryMapLib/MemoryMapLib.inf
  ConfigurationMapLib|m2381Pkg/Library/ConfigurationMapLib/ConfigurationMapLib.inf

[Components]
  # m2381Pkg/AcpiTables.inf
