Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590113;
	b=uyoDo9qn7cvo0dCHT4NhuwxLpy/Na3uuKw4D7XMqXd/yXP3Jjg2OrV4bPSiPizhfGryt
	 j30oBRHpXq9InY9+gj7366b4byZIgmk+wEFseYl+0aN4ZrnkQ5tsdMsgzHEOkjUHS/i+b
	 JmuxYxlEKntyqqGWeCKUJBrkpmflQDwfBk+G2Vg+cQs1653IenmA56lMgklGCRY+UXyf7
	 dGABJTAw5rxzJpxpB4qKoh3aRCXnZOnkkTPVB/BwRibN3mGhUhV1nVpzlLmvCw2sLQ2h3
	 GdRKsgDnQATgtLDN62chs/llw7aEsD1pkixi5GFbhmSpZzSlfCmxjcpZu7sjrOs4a+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590113;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NJqgp6PdyPdG5YH/rt9fE9iqlK4r1OwTcUzPFXudfTQ=;
	b=hvCR4ptjALRWvZzLP5p6f4kRFqtZL/oa+Wq6rzXTYTgWhvddqhHka7jdyITrrezkp4t9
	 /Bss+ZzowX+EoqD6rDV6bT2qH7Y3lNUEB4hp9WBzq9pUBpvBDfs6ceRoy2eLgoXM9IOBk
	 AdUnaECYw8kdflYC326Rh27H2cyW24M22uUgLmSnPL8z9vdqMKnqISuAi99SkBT6v3QZg
	 vkzvFKIE1wINkt+kh4pA5bWBjXfI5GQecRyVxW23Z51u4D73p6WkyooiqWda6EadXGsPW
	 3G4E1bp2UisyfqAWI6X+cIXhMNSun5xlWoKbKB0fIWjY6nrKrwrO1aByprv473ELr2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F859wzuB;
	arc=none smtp.remote-ip=91.218.175.81
Received: from out-81.mta0.migadu.com (out-81.mta0.migadu.com [91.218.175.81])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7927606A682
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 00:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7927606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F859wzuB
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WjNyv/DX1e2W9dEeUDxMSesY7uUuwB5kevq+3sYqaI0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798590109; v=1; x=1799194909;
 b=F859wzuBd/N6mX74kK6m27dRc9/Hf5GPdPBEIcD1TV2cyPvdydYQzhEfD9JV+TBQbhSr3iT5
 K87PXrlirciVolylMHSiL4ZeMe4n2I/bSHPAUDKNjfdICJlO59BXUMqXokSibedCikAb51pwfui
 2hB2un/czNOBgjrnnRtXQ7Jc=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6357fc9444ff1403;
	Wed, 30 Dec 2026 00:21:49 +0000
X-Mizu-Trace-ID: 6357fc9444ff1403
X-Migadu-Flow: FLOW_OUT
From: Marco Giunta <marco.giunta@linux.dev>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Tao Xiao <guanlan@awinic.com>,
	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
	Marco Giunta <marco.giunta@linux.dev>,
	linux-sound@vger.kernel.org
Subject: [PATCH 4/5] ASoC: codecs: extract common Awinic firmware library from aw88395
Date: Wed, 30 Dec 2026 01:21:32 +0100
Message-ID: <20261230002133.21595-5-marco.giunta@linux.dev>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230002133.21595-1-marco.giunta@linux.dev>
References: <20261230002133.21595-1-marco.giunta@linux.dev>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

After introducing aw-amp-lib.{c,h}, the only remaining aw88395
dependencies shared by all Awinic drivers are the two exported firmware
validation/parsing functions: aw88395_dev_load_acf_check() and
aw88395_dev_cfg_load(). By moving them (and their dependencies) to
a second, common Awinic library, the special status reserved for aw88395
can finally be dropped.

Extract these functions and their dependencies as follows:

* Move aw88395/aw88395_lib.{c,h} to aw-fw-lib.{c,h}, following the
  tas2781-fmwlib.c precedent and preserving the original "separate
  firmware library" split.
* Move the remaining contents of aw88395/aw88395_data_type.h, as well as
  the AW_DEV_TYPE_* and AW_DEV_FW_* enums from aw88395/aw88395_device.h,
  into the new firmware library.
* Keep in aw-fw-lib.h only the firmware status enum (used by aw88395) and
  the two exported functions, and move everything else to aw-fw-lib.c, as
  all the other macros, enums and structs are now private to the firmware
  library.
* Rename the exported functions and all moved AW88395_* constants to
  aw88395-agnostic names (with the exception of AW88395_FW_CHECK_PART,
  which is only used by aw88395-private code, and is therefore moved to
  aw88395_device.h for now). In particular, rename
  aw88395_dev_load_acf_check() -> aw_fw_validate() and
  aw88395_dev_cfg_load() -> aw_fw_parse() to make their purpose clearer.
* Include the new library's header in all Awinic drivers, and remove the
  remaining aw88395*.h includes.
* Introduce a new SND_SOC_AW_FW_LIB Kconfig symbol to replace
  SND_SOC_AW88395_LIB, in order to remove the final common dependence on
  aw88395 (the old Kconfig symbol is left as an aw88395-only symbol and
  removed in the next patch); every driver selects both libraries' Kconfig
  symbols (with the exception of aw88399, where the firmware library is
  selected only via SND_SOC_AW88399_LIB). Also, while we're at it, remove
  the unused select CRC8 from SND_SOC_AW88399.
* Update the driver header comment and MODULE_DESCRIPTION() metadata from
  their originals in aw88395_lib.{c,h} and aw88395_data_type.h to match
  the new aw88395-agnostic file, and fix the inconsistent spacing in the
  moved definitions. Also, replace HDADER_LEN, a misspelled duplicate of
  HEADER_LEN, with the latter, and fix the REG_DATA_BYTP_LEN typo.
* Drop "v2" from the original MODULE_LICENSE("GPL v2") metadata and switch
  to C style for the header comment in aw-fw-lib.h to comply with
  scripts/checkpatch.pl.

Signed-off-by: Marco Giunta <marco.giunta@linux.dev>
---
 sound/soc/codecs/Kconfig                      |  22 +-
 sound/soc/codecs/Makefile                     |   5 +-
 .../{aw88395/aw88395_lib.c => aw-fw-lib.c}    | 252 +++++++++++++++---
 sound/soc/codecs/aw-fw-lib.h                  |  23 ++
 sound/soc/codecs/aw87390.c                    |   8 +-
 sound/soc/codecs/aw88081.c                    |   7 +-
 sound/soc/codecs/aw88166.c                    |   7 +-
 sound/soc/codecs/aw88261.c                    |   8 +-
 sound/soc/codecs/aw88395/aw88395.c            |   9 +-
 sound/soc/codecs/aw88395/aw88395_data_type.h  | 110 --------
 sound/soc/codecs/aw88395/aw88395_device.c     |   7 +-
 sound/soc/codecs/aw88395/aw88395_device.h     |  17 +-
 sound/soc/codecs/aw88395/aw88395_lib.h        |  92 -------
 sound/soc/codecs/aw88399-lib.c                |   7 +-
 sound/soc/codecs/aw88399.c                    |   1 -
 sound/soc/codecs/aw88461.c                    |   7 +-
 16 files changed, 288 insertions(+), 294 deletions(-)
 rename sound/soc/codecs/{aw88395/aw88395_lib.c => aw-fw-lib.c} (86%)
 create mode 100644 sound/soc/codecs/aw-fw-lib.h
 delete mode 100644 sound/soc/codecs/aw88395/aw88395_data_type.h
 delete mode 100644 sound/soc/codecs/aw88395/aw88395_lib.h

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index 76f23b025be3..9b108ce5fcb7 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -668,6 +668,11 @@ config SND_SOC_AUDIO_IIO_AUX
 config SND_SOC_AW_AMP_LIB
 	tristate
 
+config SND_SOC_AW_FW_LIB
+	tristate
+	select CRC8
+	select SND_SOC_AW_AMP_LIB
+
 config SND_SOC_AW8738
 	tristate "Awinic AW8738 Audio Amplifier"
 	select GPIOLIB
@@ -684,7 +689,7 @@ config SND_SOC_AW88461
 	select GPIOLIB
 	select FW_LOADER
 	select SND_SOC_AW_AMP_LIB
-	select SND_SOC_AW88395_LIB
+	select SND_SOC_AW_FW_LIB
 	help
 	  Enable playback through the Awinic AW88461 amplifier, using the
 	  speaker tuning image named in devicetree.
@@ -692,8 +697,8 @@ config SND_SOC_AW88461
 	  will be called snd-soc-aw88461.
 
 config SND_SOC_AW88395_LIB
-	select CRC8
 	select SND_SOC_AW_AMP_LIB
+	select SND_SOC_AW_FW_LIB
 	tristate
 
 config SND_SOC_AW88395
@@ -703,6 +708,7 @@ config SND_SOC_AW88395
 	select REGMAP_I2C
 	select GPIOLIB
 	select SND_SOC_AW_AMP_LIB
+	select SND_SOC_AW_FW_LIB
 	select SND_SOC_AW88395_LIB
 	help
 	  this option enables support for aw88395 Smart PA.
@@ -716,7 +722,7 @@ config SND_SOC_AW88166
 	select REGMAP_I2C
 	select GPIOLIB
 	select SND_SOC_AW_AMP_LIB
-	select SND_SOC_AW88395_LIB
+	select SND_SOC_AW_FW_LIB
 	help
 	  This option enables support for aw88166 Smart PA.
 	  The awinic AW88166 is an I2S/TDM input, high efficiency
@@ -729,7 +735,7 @@ config SND_SOC_AW88261
 	select REGMAP_I2C
 	select GPIOLIB
 	select SND_SOC_AW_AMP_LIB
-	select SND_SOC_AW88395_LIB
+	select SND_SOC_AW_FW_LIB
 	help
 	  This option enables support for aw88261 Smart PA.
 	  The awinic AW88261 is an I2S/TDM input, high efficiency
@@ -742,7 +748,7 @@ config SND_SOC_AW88081
 	depends on I2C
 	select REGMAP_I2C
 	select SND_SOC_AW_AMP_LIB
-	select SND_SOC_AW88395_LIB
+	select SND_SOC_AW_FW_LIB
 	help
 	  This option enables support for aw88081 Smart PA.
 	  The awinic AW88081 is an I2S/TDM input, high efficiency
@@ -754,7 +760,7 @@ config SND_SOC_AW87390
 	depends on I2C
 	select REGMAP_I2C
 	select SND_SOC_AW_AMP_LIB
-	select SND_SOC_AW88395_LIB
+	select SND_SOC_AW_FW_LIB
 	help
 	  The awinic aw87390 is specifically designed to improve
 	  the musical output dynamic range, enhance the overall
@@ -764,16 +770,14 @@ config SND_SOC_AW87390
 config SND_SOC_AW88399_LIB
 	tristate
 	select SND_SOC_AW_AMP_LIB
-	select SND_SOC_AW88395_LIB
+	select SND_SOC_AW_FW_LIB
 
 config SND_SOC_AW88399
 	tristate "Soc Audio for awinic aw88399"
 	depends on I2C
-	select CRC8
 	select REGMAP_I2C
 	select GPIOLIB
 	select SND_SOC_AW_AMP_LIB
-	select SND_SOC_AW88395_LIB
 	select SND_SOC_AW88399_LIB
 	help
 	  This option enables support for aw88399 Smart PA.
diff --git a/sound/soc/codecs/Makefile b/sound/soc/codecs/Makefile
index 41b96ae245d2..271bf39e93f6 100644
--- a/sound/soc/codecs/Makefile
+++ b/sound/soc/codecs/Makefile
@@ -47,13 +47,13 @@ snd-soc-ak5558-y := ak5558.o
 snd-soc-arizona-y := arizona.o arizona-jack.o
 snd-soc-audio-iio-aux-y := audio-iio-aux.o
 snd-soc-aw-amp-lib-y := aw-amp-lib.o
+snd-soc-aw-fw-lib-y := aw-fw-lib.o
 snd-soc-aw8738-y := aw8738.o
 snd-soc-aw87390-y := aw87390.o
 snd-soc-aw88081-y := aw88081.o
 snd-soc-aw88166-y := aw88166.o
 snd-soc-aw88261-y := aw88261.o
-snd-soc-aw88395-lib-y := aw88395/aw88395_lib.o \
-			aw88395/aw88395_device.o
+snd-soc-aw88395-lib-y := aw88395/aw88395_device.o
 snd-soc-aw88395-y := aw88395/aw88395.o
 snd-soc-aw88399-lib-y := aw88399-lib.o
 snd-soc-aw88399-y := aw88399.o
@@ -504,6 +504,7 @@ obj-$(CONFIG_SND_SOC_ALC5632)	+= snd-soc-alc5632.o
 obj-$(CONFIG_SND_SOC_ARIZONA)	+= snd-soc-arizona.o
 obj-$(CONFIG_SND_SOC_AUDIO_IIO_AUX)	+= snd-soc-audio-iio-aux.o
 obj-$(CONFIG_SND_SOC_AW_AMP_LIB)	+= snd-soc-aw-amp-lib.o
+obj-$(CONFIG_SND_SOC_AW_FW_LIB)	+= snd-soc-aw-fw-lib.o
 obj-$(CONFIG_SND_SOC_AW8738)	+= snd-soc-aw8738.o
 obj-$(CONFIG_SND_SOC_AW87390)	+= snd-soc-aw87390.o
 obj-$(CONFIG_SND_SOC_AW88081)	+= snd-soc-aw88081.o
diff --git a/sound/soc/codecs/aw88395/aw88395_lib.c b/sound/soc/codecs/aw-fw-lib.c
similarity index 86%
rename from sound/soc/codecs/aw88395/aw88395_lib.c
rename to sound/soc/codecs/aw-fw-lib.c
index 2f5aefd7a676..5297c339b0ae 100644
--- a/sound/soc/codecs/aw88395/aw88395_lib.c
+++ b/sound/soc/codecs/aw-fw-lib.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 //
-// aw88395_lib.c  -- ACF bin parsing and check library file for aw88395
+// aw-fw-lib.c -- Awinic ACF firmware validation and parsing library
 //
 // Copyright (c) 2022-2023 AWINIC Technology CO., LTD
 //
@@ -10,14 +10,190 @@
 #include <linux/cleanup.h>
 #include <linux/crc8.h>
 #include <linux/i2c.h>
-#include "../aw-amp-lib.h"
-#include "aw88395_lib.h"
-#include "aw88395_device.h"
+#include "aw-amp-lib.h"
+#include "aw-fw-lib.h"
+
+#define CHECK_REGISTER_NUM_OFFSET	(4)
+#define VALID_DATA_LEN			(4)
+#define VALID_DATA_ADDR			(4)
+#define PARSE_DSP_REG_NUM		(4)
+#define REG_DATA_BYTE_LEN		(8)
+#define CHECK_DSP_REG_NUM		(12)
+#define DSP_VALID_DATA_LEN		(12)
+#define DSP_VALID_DATA_ADDR		(12)
+#define PARSE_SOC_APP_NUM		(8)
+#define CHECK_SOC_APP_NUM		(12)
+#define APP_DOWNLOAD_ADDR		(4)
+#define APP_VALID_DATA_LEN		(12)
+#define APP_VALID_DATA_ADDR		(12)
+#define BIN_NUM_MAX			(100)
+#define HEADER_LEN			(60)
+#define BIN_DATA_TYPE_OFFSET		(8)
+#define DATA_LEN			(44)
+#define VALID_DATA_ADDR_OFFSET		(60)
+#define START_ADDR_OFFSET		(64)
+
+#define HEADER_VERSION_OFFSET		(4)
+
+#define PROJECT_NAME_MAX		(24)
+#define CUSTOMER_NAME_MAX		(16)
+#define CFG_VERSION_MAX			(4)
+#define DEV_NAME_MAX			(16)
+#define PROFILE_STR_MAX			(32)
+
+#define ACF_FILE_ID			(0xa15f908)
+
+#define AW_CRC8_POLYNOMIAL		(0x8C)
+
+enum bin_header_version_enum {
+	HEADER_VERSION_V1 = 0x01000000,
+};
+
+enum data_type_enum {
+	DATA_TYPE_REGISTER   = 0x00000000,
+	DATA_TYPE_DSP_REG    = 0x00000010,
+	DATA_TYPE_DSP_CFG    = 0x00000011,
+	DATA_TYPE_SOC_REG    = 0x00000020,
+	DATA_TYPE_SOC_APP    = 0x00000021,
+	DATA_TYPE_DSP_FW     = 0x00000022,
+	DATA_TYPE_MULTI_BINS = 0x00002000,
+};
+
+enum data_version_enum {
+	DATA_VERSION_V1 = 0x00000001,
+	DATA_VERSION_MAX,
+};
+
+enum aw_cfg_hdr_version {
+	AW_CFG_HDR_VER    = 0x00000001,
+	AW_CFG_HDR_VER_V1 = 0x01000000,
+};
+
+enum aw_sec_type {
+	ACF_SEC_TYPE_REG = 0,
+	ACF_SEC_TYPE_DSP,
+	ACF_SEC_TYPE_DSP_CFG,
+	ACF_SEC_TYPE_DSP_FW,
+	ACF_SEC_TYPE_HDR_REG,
+	ACF_SEC_TYPE_HDR_DSP_CFG,
+	ACF_SEC_TYPE_HDR_DSP_FW,
+	ACF_SEC_TYPE_MULTIPLE_BIN,
+	ACF_SEC_TYPE_SKT_PROJECT,
+	ACF_SEC_TYPE_DSP_PROJECT,
+	ACF_SEC_TYPE_MONITOR,
+	ACF_SEC_TYPE_MAX,
+};
+
+enum aw_prof_type {
+	AW_PROFILE_MUSIC = 0,
+	AW_PROFILE_VOICE,
+	AW_PROFILE_VOIP,
+	AW_PROFILE_RINGTONE,
+	AW_PROFILE_RINGTONE_HS,
+	AW_PROFILE_LOWPOWER,
+	AW_PROFILE_BYPASS,
+	AW_PROFILE_MMI,
+	AW_PROFILE_FM,
+	AW_PROFILE_NOTIFICATION,
+	AW_PROFILE_RECEIVER,
+	AW_PROFILE_MAX,
+};
+
+enum aw_profile_status {
+	AW_PROFILE_WAIT = 0,
+	AW_PROFILE_OK,
+};
+
+enum {
+	AW_DEV_TYPE_OK = 0,
+	AW_DEV_TYPE_NONE = 1,
+};
+
+struct bin_header_info {
+	unsigned int check_sum;
+	unsigned int header_ver;
+	unsigned int bin_data_type;
+	unsigned int bin_data_ver;
+	unsigned int bin_data_len;
+	unsigned int ui_ver;
+	unsigned char chip_type[8];
+	unsigned int reg_byte_len;
+	unsigned int data_byte_len;
+	unsigned int device_addr;
+	unsigned int valid_data_len;
+	unsigned int valid_data_addr;
+
+	unsigned int reg_num;
+	unsigned int reg_data_byte_len;
+	unsigned int download_addr;
+	unsigned int app_version;
+	unsigned int header_len;
+};
+
+struct bin_container {
+	unsigned int len;
+	unsigned char data[];
+};
+
+struct aw_bin {
+	unsigned char *p_addr;
+	unsigned int all_bin_parse_num;
+	unsigned int multi_bin_parse_num;
+	unsigned int single_bin_parse_num;
+	struct bin_header_info header_info[BIN_NUM_MAX];
+	struct bin_container info;
+};
+
+struct aw_cfg_hdr {
+	u32 id;
+	char project[PROJECT_NAME_MAX];
+	char custom[CUSTOMER_NAME_MAX];
+	char version[CFG_VERSION_MAX];
+	u32 author_id;
+	u32 ddt_size;
+	u32 ddt_num;
+	u32 hdr_offset;
+	u32 hdr_version;
+	u32 reserved[3];
+};
+
+struct aw_cfg_dde {
+	u32 type;
+	char dev_name[DEV_NAME_MAX];
+	u16 dev_index;
+	u16 dev_bus;
+	u16 dev_addr;
+	u16 dev_profile;
+	u32 data_type;
+	u32 data_size;
+	u32 data_offset;
+	u32 data_crc;
+	u32 reserved[5];
+};
+
+struct aw_cfg_dde_v1 {
+	u32 type;
+	char dev_name[DEV_NAME_MAX];
+	u16 dev_index;
+	u16 dev_bus;
+	u16 dev_addr;
+	u16 dev_profile;
+	u32 data_type;
+	u32 data_size;
+	u32 data_offset;
+	u32 data_crc;
+	char dev_profile_str[PROFILE_STR_MAX];
+	u32 chip_id;
+	u32 reserved[4];
+};
+
+struct aw_all_prof_info {
+	struct aw_prof_desc prof_desc[AW_PROFILE_MAX];
+};
 
-#define AW88395_CRC8_POLYNOMIAL 0x8C
 DECLARE_CRC8_TABLE(aw_crc8_table);
 
-static char *profile_name[AW88395_PROFILE_MAX] = {
+static char *profile_name[AW_PROFILE_MAX] = {
 	"Music", "Voice", "Voip", "Ringtone",
 	"Ringtone_hs", "Lowpower", "Bypass",
 	"Mmi", "Fm", "Notification", "Receiver"
@@ -99,7 +275,7 @@ static int aw_check_dsp_reg_num(struct aw_device *aw_dev, struct aw_bin *bin, in
 
 	parse_dsp_reg_num = le32_to_cpup((void *)(p_check_sum + PARSE_DSP_REG_NUM));
 	bin->header_info[bin_num].reg_data_byte_len =
-			le32_to_cpup((void *)(p_check_sum + REG_DATA_BYTP_LEN));
+			le32_to_cpup((void *)(p_check_sum + REG_DATA_BYTE_LEN));
 	check_dsp_reg_num = (bin->header_info[bin_num].bin_data_len - CHECK_DSP_REG_NUM) /
 				bin->header_info[bin_num].reg_data_byte_len;
 	dev_dbg(aw_dev->dev, "%s bin_num = %d, parse_dsp_reg_num = 0x%x, check_dsp_reg_num = 0x%x",
@@ -184,7 +360,7 @@ static int aw_parse_one_of_multi_bins(struct aw_device *aw_dev, unsigned int bin
 			VALID_DATA_ADDR_OFFSET;
 	} else {
 		valid_data_len = aw_bin_header_info.bin_data_len;
-		bin->p_addr += (HDADER_LEN + valid_data_len);
+		bin->p_addr += (HEADER_LEN + valid_data_len);
 		bin->header_info[bin->all_bin_parse_num].valid_data_addr =
 		    aw_bin_header_info.valid_data_addr + aw_bin_header_info.bin_data_len +
 		    VALID_DATA_ADDR_OFFSET;
@@ -333,7 +509,7 @@ static int aw_dev_parse_raw_reg(unsigned char *data, unsigned int data_len,
 	prof_desc->sec_desc[AW_DATA_TYPE_REG].data = data;
 	prof_desc->sec_desc[AW_DATA_TYPE_REG].len = data_len;
 
-	prof_desc->prof_st = AW88395_PROFILE_OK;
+	prof_desc->prof_st = AW_PROFILE_OK;
 
 	return 0;
 }
@@ -349,7 +525,7 @@ static int aw_dev_parse_raw_dsp_cfg(unsigned char *data, unsigned int data_len,
 	prof_desc->sec_desc[AW_DATA_TYPE_DSP_CFG].data = data;
 	prof_desc->sec_desc[AW_DATA_TYPE_DSP_CFG].len = data_len;
 
-	prof_desc->prof_st = AW88395_PROFILE_OK;
+	prof_desc->prof_st = AW_PROFILE_OK;
 
 	return 0;
 }
@@ -365,7 +541,7 @@ static int aw_dev_parse_raw_dsp_fw(unsigned char *data,	unsigned int data_len,
 	prof_desc->sec_desc[AW_DATA_TYPE_DSP_FW].data = data;
 	prof_desc->sec_desc[AW_DATA_TYPE_DSP_FW].len = data_len;
 
-	prof_desc->prof_st = AW88395_PROFILE_OK;
+	prof_desc->prof_st = AW_PROFILE_OK;
 
 	return 0;
 }
@@ -429,7 +605,7 @@ static int aw_dev_prof_parse_multi_bin(struct aw_device *aw_dev, unsigned char *
 			break;
 		}
 	}
-	prof_desc->prof_st = AW88395_PROFILE_OK;
+	prof_desc->prof_st = AW_PROFILE_OK;
 
 	return 0;
 }
@@ -463,7 +639,7 @@ static int aw_dev_parse_reg_bin_with_hdr(struct aw_device *aw_dev,
 				data + aw_bin->header_info[0].valid_data_addr;
 	prof_desc->sec_desc[AW_DATA_TYPE_REG].len =
 				aw_bin->header_info[0].valid_data_len;
-	prof_desc->prof_st = AW88395_PROFILE_OK;
+	prof_desc->prof_st = AW_PROFILE_OK;
 
 	return 0;
 }
@@ -510,7 +686,7 @@ static int aw_dev_parse_dev_type(struct aw_device *aw_dev,
 		    (aw_dev->i2c->addr == cfg_dde[i].dev_addr) &&
 		    (cfg_dde[i].type == AW_DEV_TYPE_ID) &&
 		    (cfg_dde[i].data_type != ACF_SEC_TYPE_MONITOR)) {
-			if (cfg_dde[i].dev_profile >= AW88395_PROFILE_MAX) {
+			if (cfg_dde[i].dev_profile >= AW_PROFILE_MAX) {
 				dev_err(aw_dev->dev, "dev_profile [%d] overflow",
 							cfg_dde[i].dev_profile);
 				return -EINVAL;
@@ -528,10 +704,10 @@ static int aw_dev_parse_dev_type(struct aw_device *aw_dev,
 
 	if (sec_num == 0) {
 		dev_dbg(aw_dev->dev, "get dev type num is %d, please use default", sec_num);
-		return AW88395_DEV_TYPE_NONE;
+		return AW_DEV_TYPE_NONE;
 	}
 
-	return AW88395_DEV_TYPE_OK;
+	return AW_DEV_TYPE_OK;
 }
 
 static int aw_dev_parse_dev_default_type(struct aw_device *aw_dev,
@@ -546,7 +722,7 @@ static int aw_dev_parse_dev_default_type(struct aw_device *aw_dev,
 		if ((aw_dev->channel == cfg_dde[i].dev_index) &&
 		    (cfg_dde[i].type == AW_DEV_DEFAULT_TYPE_ID) &&
 		    (cfg_dde[i].data_type != ACF_SEC_TYPE_MONITOR)) {
-			if (cfg_dde[i].dev_profile >= AW88395_PROFILE_MAX) {
+			if (cfg_dde[i].dev_profile >= AW_PROFILE_MAX) {
 				dev_err(aw_dev->dev, "dev_profile [%d] overflow",
 					cfg_dde[i].dev_profile);
 				return -EINVAL;
@@ -578,8 +754,8 @@ static int aw_dev_cfg_get_reg_valid_prof(struct aw_device *aw_dev,
 	int num = 0;
 	int i;
 
-	for (i = 0; i < AW88395_PROFILE_MAX; i++) {
-		if (prof_desc[i].prof_st == AW88395_PROFILE_OK)
+	for (i = 0; i < AW_PROFILE_MAX; i++) {
+		if (prof_desc[i].prof_st == AW_PROFILE_OK)
 			prof_info->count++;
 	}
 
@@ -596,8 +772,8 @@ static int aw_dev_cfg_get_reg_valid_prof(struct aw_device *aw_dev,
 	if (!prof_info->prof_desc)
 		return -ENOMEM;
 
-	for (i = 0; i < AW88395_PROFILE_MAX; i++) {
-		if (prof_desc[i].prof_st == AW88395_PROFILE_OK) {
+	for (i = 0; i < AW_PROFILE_MAX; i++) {
+		if (prof_desc[i].prof_st == AW_PROFILE_OK) {
 			if (num >= prof_info->count) {
 				dev_err(aw_dev->dev, "overflow count[%d]",
 						prof_info->count);
@@ -621,8 +797,8 @@ static int aw_dev_cfg_get_multiple_valid_prof(struct aw_device *aw_dev,
 	int num = 0;
 	int i;
 
-	for (i = 0; i < AW88395_PROFILE_MAX; i++) {
-		if (prof_desc[i].prof_st == AW88395_PROFILE_OK) {
+	for (i = 0; i < AW_PROFILE_MAX; i++) {
+		if (prof_desc[i].prof_st == AW_PROFILE_OK) {
 			sec_desc = prof_desc[i].sec_desc;
 			if ((sec_desc[AW_DATA_TYPE_REG].data != NULL) &&
 			    (sec_desc[AW_DATA_TYPE_REG].len != 0) &&
@@ -647,8 +823,8 @@ static int aw_dev_cfg_get_multiple_valid_prof(struct aw_device *aw_dev,
 	if (!prof_info->prof_desc)
 		return -ENOMEM;
 
-	for (i = 0; i < AW88395_PROFILE_MAX; i++) {
-		if (prof_desc[i].prof_st == AW88395_PROFILE_OK) {
+	for (i = 0; i < AW_PROFILE_MAX; i++) {
+		if (prof_desc[i].prof_st == AW_PROFILE_OK) {
 			sec_desc = prof_desc[i].sec_desc;
 			if ((sec_desc[AW_DATA_TYPE_REG].data != NULL) &&
 			    (sec_desc[AW_DATA_TYPE_REG].len != 0) &&
@@ -683,7 +859,7 @@ static int aw_dev_load_cfg_by_hdr(struct aw_device *aw_dev,
 	ret = aw_dev_parse_dev_type(aw_dev, prof_hdr, all_prof_info);
 	if (ret < 0) {
 		return ret;
-	} else if (ret == AW88395_DEV_TYPE_NONE) {
+	} else if (ret == AW_DEV_TYPE_NONE) {
 		dev_dbg(aw_dev->dev, "get dev type num is 0, parse default dev");
 		ret = aw_dev_parse_dev_default_type(aw_dev, prof_hdr, all_prof_info);
 		if (ret < 0)
@@ -997,7 +1173,7 @@ static int aw_dev_load_cfg_by_hdr_v1(struct aw_device *aw_dev,
 	return 0;
 }
 
-int aw88395_dev_cfg_load(struct aw_device *aw_dev, struct aw_container *aw_cfg)
+int aw_fw_parse(struct aw_device *aw_dev, struct aw_container *aw_cfg)
 {
 	struct aw_prof_info *prof_info = &aw_dev->prof_info;
 	struct aw_cfg_hdr *cfg_hdr;
@@ -1014,7 +1190,7 @@ int aw88395_dev_cfg_load(struct aw_device *aw_dev, struct aw_container *aw_cfg)
 	cfg_hdr = (struct aw_cfg_hdr *)aw_cfg->data;
 
 	switch (cfg_hdr->hdr_version) {
-	case AW88395_CFG_HDR_VER:
+	case AW_CFG_HDR_VER:
 		ret = aw_dev_load_cfg_by_hdr(aw_dev, cfg_hdr);
 		if (ret < 0) {
 			dev_err(aw_dev->dev, "hdr_version[0x%x] parse failed",
@@ -1022,7 +1198,7 @@ int aw88395_dev_cfg_load(struct aw_device *aw_dev, struct aw_container *aw_cfg)
 			return ret;
 		}
 		break;
-	case AW88395_CFG_HDR_VER_V1:
+	case AW_CFG_HDR_VER_V1:
 		ret = aw_dev_load_cfg_by_hdr_v1(aw_dev, aw_cfg);
 		if (ret < 0) {
 			dev_err(aw_dev->dev, "hdr_version[0x%x] parse failed",
@@ -1034,11 +1210,11 @@ int aw88395_dev_cfg_load(struct aw_device *aw_dev, struct aw_container *aw_cfg)
 		dev_err(aw_dev->dev, "unsupported hdr_version [0x%x]", cfg_hdr->hdr_version);
 		return -EINVAL;
 	}
-	aw_dev->fw_status = AW88395_DEV_FW_OK;
+	aw_dev->fw_status = AW_DEV_FW_OK;
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(aw88395_dev_cfg_load);
+EXPORT_SYMBOL_NS_GPL(aw_fw_parse, "SND_SOC_AW_FW_LIB");
 
 static int aw_dev_check_cfg_by_hdr(struct aw_device *aw_dev, struct aw_container *aw_cfg)
 {
@@ -1157,7 +1333,7 @@ static int aw_dev_check_acf_by_hdr_v1(struct aw_device *aw_dev, struct aw_contai
 	return 0;
 }
 
-int aw88395_dev_load_acf_check(struct aw_device *aw_dev, struct aw_container *aw_cfg)
+int aw_fw_validate(struct aw_device *aw_dev, struct aw_container *aw_cfg)
 {
 	struct aw_cfg_hdr *cfg_hdr;
 
@@ -1172,13 +1348,13 @@ int aw88395_dev_load_acf_check(struct aw_device *aw_dev, struct aw_container *aw
 		return -EINVAL;
 	}
 
-	crc8_populate_lsb(aw_crc8_table, AW88395_CRC8_POLYNOMIAL);
+	crc8_populate_lsb(aw_crc8_table, AW_CRC8_POLYNOMIAL);
 
 	cfg_hdr = (struct aw_cfg_hdr *)aw_cfg->data;
 	switch (cfg_hdr->hdr_version) {
-	case AW88395_CFG_HDR_VER:
+	case AW_CFG_HDR_VER:
 		return aw_dev_check_cfg_by_hdr(aw_dev, aw_cfg);
-	case AW88395_CFG_HDR_VER_V1:
+	case AW_CFG_HDR_VER_V1:
 		return aw_dev_check_acf_by_hdr_v1(aw_dev, aw_cfg);
 	default:
 		dev_err(aw_dev->dev, "unsupported hdr_version [0x%x]", cfg_hdr->hdr_version);
@@ -1187,8 +1363,8 @@ int aw88395_dev_load_acf_check(struct aw_device *aw_dev, struct aw_container *aw
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(aw88395_dev_load_acf_check);
+EXPORT_SYMBOL_NS_GPL(aw_fw_validate, "SND_SOC_AW_FW_LIB");
 
-MODULE_DESCRIPTION("AW88395 ACF File Parsing Lib");
+MODULE_DESCRIPTION("Awinic ACF firmware validation and parsing library");
 MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
-MODULE_LICENSE("GPL v2");
+MODULE_LICENSE("GPL");
diff --git a/sound/soc/codecs/aw-fw-lib.h b/sound/soc/codecs/aw-fw-lib.h
new file mode 100644
index 000000000000..295e9fae78b6
--- /dev/null
+++ b/sound/soc/codecs/aw-fw-lib.h
@@ -0,0 +1,23 @@
+/* SPDX-License-Identifier: GPL-2.0-only
+ *
+ * aw-fw-lib.h -- Awinic ACF firmware validation and parsing library
+ *
+ * Copyright (c) 2022-2023 AWINIC Technology CO., LTD
+ *
+ * Author: Bruce zhao <zhaolei@awinic.com>
+ */
+
+#ifndef __AW_FW_LIB_H__
+#define __AW_FW_LIB_H__
+
+#include "aw-amp-lib.h"
+
+enum AW_DEV_FW_STATUS {
+	AW_DEV_FW_FAILED = 0,
+	AW_DEV_FW_OK,
+};
+
+int aw_fw_parse(struct aw_device *aw_dev, struct aw_container *aw_cfg);
+int aw_fw_validate(struct aw_device *aw_dev, struct aw_container *aw_cfg);
+
+#endif /* __AW_FW_LIB_H__ */
diff --git a/sound/soc/codecs/aw87390.c b/sound/soc/codecs/aw87390.c
index ba31caaedeec..d84029750191 100644
--- a/sound/soc/codecs/aw87390.c
+++ b/sound/soc/codecs/aw87390.c
@@ -14,9 +14,8 @@
 #include <linux/slab.h>
 #include <sound/soc.h>
 #include "aw-amp-lib.h"
+#include "aw-fw-lib.h"
 #include "aw87390.h"
-#include "aw88395/aw88395_data_type.h"
-#include "aw88395/aw88395_device.h"
 
 static const struct regmap_config aw87390_remap_config = {
 	.val_bits = 8,
@@ -270,7 +269,7 @@ static int aw87390_request_firmware_file(struct aw87390 *aw87390)
 	aw87390->aw_cfg->len = cont->size;
 	memcpy(aw87390->aw_cfg->data, cont->data, cont->size);
 
-	ret = aw88395_dev_load_acf_check(aw87390->aw_pa, aw87390->aw_cfg);
+	ret = aw_fw_validate(aw87390->aw_pa, aw87390->aw_cfg);
 	if (ret) {
 		dev_err(aw87390->aw_pa->dev, "load [%s] failed!\n", AW87390_ACF_FILE);
 		return ret;
@@ -278,7 +277,7 @@ static int aw87390_request_firmware_file(struct aw87390 *aw87390)
 
 	guard(mutex)(&aw87390->lock);
 
-	ret = aw88395_dev_cfg_load(aw87390->aw_pa, aw87390->aw_cfg);
+	ret = aw_fw_parse(aw87390->aw_pa, aw87390->aw_cfg);
 	if (ret)
 		dev_err(aw87390->aw_pa->dev, "aw_dev acf parse failed\n");
 
@@ -623,4 +622,5 @@ module_i2c_driver(aw87390_i2c_driver);
 
 MODULE_DESCRIPTION("ASoC AW87390 PA Driver");
 MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
+MODULE_IMPORT_NS("SND_SOC_AW_FW_LIB");
 MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88081.c b/sound/soc/codecs/aw88081.c
index aefab765feb1..4045d856e935 100644
--- a/sound/soc/codecs/aw88081.c
+++ b/sound/soc/codecs/aw88081.c
@@ -14,8 +14,8 @@
 #include <linux/slab.h>
 #include <sound/soc.h>
 #include "aw-amp-lib.h"
+#include "aw-fw-lib.h"
 #include "aw88081.h"
-#include "aw88395/aw88395_device.h"
 
 enum aw8808x_type {
 	AW88081,
@@ -1106,7 +1106,7 @@ static int aw88081_dev_init(struct aw88081 *aw88081, struct aw_container *aw_cfg
 	struct aw_device *aw_dev = aw88081->aw_pa;
 	int ret;
 
-	ret = aw88395_dev_cfg_load(aw_dev, aw_cfg);
+	ret = aw_fw_parse(aw_dev, aw_cfg);
 	if (ret) {
 		dev_err(aw_dev->dev, "aw_dev acf parse failed");
 		return -EINVAL;
@@ -1157,7 +1157,7 @@ static int aw88081_request_firmware_file(struct aw88081 *aw88081)
 
 	aw88081->aw_cfg = aw_cfg;
 
-	ret = aw88395_dev_load_acf_check(aw88081->aw_pa, aw88081->aw_cfg);
+	ret = aw_fw_validate(aw88081->aw_pa, aw88081->aw_cfg);
 	if (ret)
 		return ret;
 
@@ -1316,4 +1316,5 @@ module_i2c_driver(aw88081_i2c_driver);
 
 MODULE_DESCRIPTION("ASoC AW88081 Smart PA Driver");
 MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
+MODULE_IMPORT_NS("SND_SOC_AW_FW_LIB");
 MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
index b37c1cded9b2..dcf221edda05 100644
--- a/sound/soc/codecs/aw88166.c
+++ b/sound/soc/codecs/aw88166.c
@@ -17,8 +17,8 @@
 #include <linux/slab.h>
 #include <sound/soc.h>
 #include "aw-amp-lib.h"
+#include "aw-fw-lib.h"
 #include "aw88166.h"
-#include "aw88395/aw88395_device.h"
 
 struct aw88166 {
 	struct aw_device *aw_pa;
@@ -1541,7 +1541,7 @@ static int aw88166_dev_init(struct aw88166 *aw88166, struct aw_container *aw_cfg
 	struct aw_device *aw_dev = aw88166->aw_pa;
 	int ret;
 
-	ret = aw88395_dev_cfg_load(aw_dev, aw_cfg);
+	ret = aw_fw_parse(aw_dev, aw_cfg);
 	if (ret) {
 		dev_err(aw_dev->dev, "aw_dev acf parse failed\n");
 		return -EINVAL;
@@ -1601,7 +1601,7 @@ static int aw88166_request_firmware_file(struct aw88166 *aw88166)
 	aw88166->aw_cfg->len = (int)cont->size;
 	memcpy(aw88166->aw_cfg->data, cont->data, cont->size);
 
-	ret = aw88395_dev_load_acf_check(aw88166->aw_pa, aw88166->aw_cfg);
+	ret = aw_fw_validate(aw88166->aw_pa, aw88166->aw_cfg);
 	if (ret) {
 		dev_err(aw88166->aw_pa->dev, "load [%s] failed!\n", fw_name);
 		return ret;
@@ -1826,4 +1826,5 @@ module_i2c_driver(aw88166_i2c_driver);
 
 MODULE_DESCRIPTION("ASoC AW88166 Smart PA Driver");
 MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
+MODULE_IMPORT_NS("SND_SOC_AW_FW_LIB");
 MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88261.c b/sound/soc/codecs/aw88261.c
index 5397757d4ec9..cdb9bdd1879f 100644
--- a/sound/soc/codecs/aw88261.c
+++ b/sound/soc/codecs/aw88261.c
@@ -19,9 +19,8 @@
 #include <sound/pcm_params.h>
 #include <sound/tlv.h>
 #include "aw-amp-lib.h"
+#include "aw-fw-lib.h"
 #include "aw88261.h"
-#include "aw88395/aw88395_data_type.h"
-#include "aw88395/aw88395_device.h"
 
 static const struct regmap_config aw88261_remap_config = {
 	.val_bits = 16,
@@ -1219,7 +1218,7 @@ static int aw88261_dev_init(struct aw88261 *aw88261, struct aw_container *aw_cfg
 	struct aw_device *aw_dev = aw88261->aw_pa;
 	int ret;
 
-	ret = aw88395_dev_cfg_load(aw_dev, aw_cfg);
+	ret = aw_fw_parse(aw_dev, aw_cfg);
 	if (ret) {
 		dev_err(aw_dev->dev, "aw_dev acf parse failed");
 		return -EINVAL;
@@ -1291,7 +1290,7 @@ static int aw88261_request_firmware_file(struct aw88261 *aw88261)
 
 	aw88261->aw_cfg = aw_cfg;
 
-	ret = aw88395_dev_load_acf_check(aw88261->aw_pa, aw88261->aw_cfg);
+	ret = aw_fw_validate(aw88261->aw_pa, aw88261->aw_cfg);
 	if (ret) {
 		dev_err(aw88261->aw_pa->dev, "load [%s] failed !", fw_name);
 		return ret;
@@ -1487,4 +1486,5 @@ module_i2c_driver(aw88261_i2c_driver);
 
 MODULE_DESCRIPTION("ASoC AW88261 Smart PA Driver");
 MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
+MODULE_IMPORT_NS("SND_SOC_AW_FW_LIB");
 MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88395/aw88395.c b/sound/soc/codecs/aw88395/aw88395.c
index 5fc9e2683fa5..b0a10ce0600e 100644
--- a/sound/soc/codecs/aw88395/aw88395.c
+++ b/sound/soc/codecs/aw88395/aw88395.c
@@ -15,9 +15,9 @@
 #include <linux/regmap.h>
 #include <sound/soc.h>
 #include "../aw-amp-lib.h"
+#include "../aw-fw-lib.h"
 #include "aw88395.h"
 #include "aw88395_device.h"
-#include "aw88395_lib.h"
 #include "aw88395_reg.h"
 
 static const struct regmap_config aw88395_remap_config = {
@@ -61,7 +61,7 @@ static void aw88395_start(struct aw88395 *aw88395, bool sync_start)
 {
 	int ret;
 
-	if (aw88395->aw_pa->fw_status != AW88395_DEV_FW_OK)
+	if (aw88395->aw_pa->fw_status != AW_DEV_FW_OK)
 		return;
 
 	if (aw88395->aw_pa->status == AW88395_DEV_PW_ON)
@@ -461,7 +461,7 @@ static int aw88395_request_firmware_file(struct aw88395 *aw88395)
 	struct aw_container *aw_cfg;
 	int ret;
 
-	aw88395->aw_pa->fw_status = AW88395_DEV_FW_FAILED;
+	aw88395->aw_pa->fw_status = AW_DEV_FW_FAILED;
 
 	ret = request_firmware(&cont, AW88395_ACF_FILE, aw88395->aw_pa->dev);
 	if ((ret < 0) || (!cont)) {
@@ -482,7 +482,7 @@ static int aw88395_request_firmware_file(struct aw88395 *aw88395)
 
 	aw88395->aw_cfg = aw_cfg;
 
-	ret = aw88395_dev_load_acf_check(aw88395->aw_pa, aw88395->aw_cfg);
+	ret = aw_fw_validate(aw88395->aw_pa, aw88395->aw_cfg);
 	if (ret < 0) {
 		dev_err(aw88395->aw_pa->dev, "Load [%s] failed ....!", AW88395_ACF_FILE);
 		return ret;
@@ -571,4 +571,5 @@ module_i2c_driver(aw88395_i2c_driver);
 
 MODULE_DESCRIPTION("ASoC AW88395 Smart PA Driver");
 MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
+MODULE_IMPORT_NS("SND_SOC_AW_FW_LIB");
 MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88395/aw88395_data_type.h b/sound/soc/codecs/aw88395/aw88395_data_type.h
deleted file mode 100644
index 2ae77a910dba..000000000000
--- a/sound/soc/codecs/aw88395/aw88395_data_type.h
+++ /dev/null
@@ -1,110 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-//
-// aw883_data_type.h --  The data type of the AW88395 chip
-//
-// Copyright (c) 2022-2023 AWINIC Technology CO., LTD
-//
-// Author: Bruce zhao <zhaolei@awinic.com>
-//
-
-#ifndef __AW88395_DATA_TYPE_H__
-#define __AW88395_DATA_TYPE_H__
-
-#include "../aw-amp-lib.h"
-
-#define PROJECT_NAME_MAX		(24)
-#define CUSTOMER_NAME_MAX		(16)
-#define CFG_VERSION_MAX		(4)
-#define DEV_NAME_MAX			(16)
-#define PROFILE_STR_MAX		(32)
-
-#define ACF_FILE_ID			(0xa15f908)
-
-enum aw_cfg_hdr_version {
-	AW88395_CFG_HDR_VER	= 0x00000001,
-	AW88395_CFG_HDR_VER_V1	= 0x01000000,
-};
-
-enum aw_sec_type {
-	ACF_SEC_TYPE_REG = 0,
-	ACF_SEC_TYPE_DSP,
-	ACF_SEC_TYPE_DSP_CFG,
-	ACF_SEC_TYPE_DSP_FW,
-	ACF_SEC_TYPE_HDR_REG,
-	ACF_SEC_TYPE_HDR_DSP_CFG,
-	ACF_SEC_TYPE_HDR_DSP_FW,
-	ACF_SEC_TYPE_MULTIPLE_BIN,
-	ACF_SEC_TYPE_SKT_PROJECT,
-	ACF_SEC_TYPE_DSP_PROJECT,
-	ACF_SEC_TYPE_MONITOR,
-	ACF_SEC_TYPE_MAX,
-};
-
-enum aw_prof_type {
-	AW88395_PROFILE_MUSIC = 0,
-	AW88395_PROFILE_VOICE,
-	AW88395_PROFILE_VOIP,
-	AW88395_PROFILE_RINGTONE,
-	AW88395_PROFILE_RINGTONE_HS,
-	AW88395_PROFILE_LOWPOWER,
-	AW88395_PROFILE_BYPASS,
-	AW88395_PROFILE_MMI,
-	AW88395_PROFILE_FM,
-	AW88395_PROFILE_NOTIFICATION,
-	AW88395_PROFILE_RECEIVER,
-	AW88395_PROFILE_MAX,
-};
-
-enum aw_profile_status {
-	AW88395_PROFILE_WAIT = 0,
-	AW88395_PROFILE_OK,
-};
-
-struct aw_cfg_hdr {
-	u32 id;
-	char project[PROJECT_NAME_MAX];
-	char custom[CUSTOMER_NAME_MAX];
-	char version[CFG_VERSION_MAX];
-	u32 author_id;
-	u32 ddt_size;
-	u32 ddt_num;
-	u32 hdr_offset;
-	u32 hdr_version;
-	u32 reserved[3];
-};
-
-struct aw_cfg_dde {
-	u32 type;
-	char dev_name[DEV_NAME_MAX];
-	u16 dev_index;
-	u16 dev_bus;
-	u16 dev_addr;
-	u16 dev_profile;
-	u32 data_type;
-	u32 data_size;
-	u32 data_offset;
-	u32 data_crc;
-	u32 reserved[5];
-};
-
-struct aw_cfg_dde_v1 {
-	u32 type;
-	char dev_name[DEV_NAME_MAX];
-	u16 dev_index;
-	u16 dev_bus;
-	u16 dev_addr;
-	u16 dev_profile;
-	u32 data_type;
-	u32 data_size;
-	u32 data_offset;
-	u32 data_crc;
-	char dev_profile_str[PROFILE_STR_MAX];
-	u32 chip_id;
-	u32 reserved[4];
-};
-
-struct aw_all_prof_info {
-	struct aw_prof_desc prof_desc[AW88395_PROFILE_MAX];
-};
-
-#endif
diff --git a/sound/soc/codecs/aw88395/aw88395_device.c b/sound/soc/codecs/aw88395/aw88395_device.c
index 55f82fe931b2..31397058ae1d 100644
--- a/sound/soc/codecs/aw88395/aw88395_device.c
+++ b/sound/soc/codecs/aw88395/aw88395_device.c
@@ -1113,7 +1113,7 @@ int aw88395_dev_fw_update(struct aw_device *aw_dev, bool up_dsp_fw_en, bool forc
 		return 0;
 	}
 
-	if (aw_dev->fw_status == AW88395_DEV_FW_FAILED) {
+	if (aw_dev->fw_status == AW_DEV_FW_FAILED) {
 		dev_err(aw_dev->dev, "fw status[%d] error", aw_dev->fw_status);
 		return -EPERM;
 	}
@@ -1367,7 +1367,7 @@ int aw88395_dev_init(struct aw_device *aw_dev, struct aw_container *aw_cfg)
 		pr_err("aw_dev is NULL or aw_cfg is NULL");
 		return -ENOMEM;
 	}
-	ret = aw88395_dev_cfg_load(aw_dev, aw_cfg);
+	ret = aw_fw_parse(aw_dev, aw_cfg);
 	if (ret) {
 		dev_err(aw_dev->dev, "aw_dev acf parse failed");
 		return -EINVAL;
@@ -1430,7 +1430,7 @@ static int aw_dev_init(struct aw_device *aw_dev)
 	aw_dev->prof_info.count = 0;
 	aw_dev->prof_info.prof_type = AW_DEV_NONE_TYPE_ID;
 	aw_dev->channel = 0;
-	aw_dev->fw_status = AW88395_DEV_FW_FAILED;
+	aw_dev->fw_status = AW_DEV_FW_FAILED;
 
 	aw_dev->fade_step = AW88395_VOLUME_STEP_DB;
 	aw_dev->volume_desc.ctl_volume = AW88395_VOL_DEFAULT_VALUE;
@@ -1543,4 +1543,5 @@ EXPORT_SYMBOL_GPL(aw88395_init);
 
 MODULE_DESCRIPTION("AW88395 device lib");
 MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
+MODULE_IMPORT_NS("SND_SOC_AW_FW_LIB");
 MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88395/aw88395_device.h b/sound/soc/codecs/aw88395/aw88395_device.h
index 98ce75736971..7a846df02c0b 100644
--- a/sound/soc/codecs/aw88395/aw88395_device.h
+++ b/sound/soc/codecs/aw88395/aw88395_device.h
@@ -11,8 +11,7 @@
 #define __AW88395_DEVICE_FILE_H__
 
 #include "aw88395.h"
-#include "aw88395_data_type.h"
-#include "aw88395_lib.h"
+#include "../aw-fw-lib.h"
 
 #define AW88395_DEV_DEFAULT_CH				(0)
 #define AW88395_DEV_DSP_CHECK_MAX			(5)
@@ -31,6 +30,7 @@
 
 #define AW88395_ACF_FILE				"aw88395_acf.bin"
 #define AW88395_DEV_SYSST_CHECK_MAX			(10)
+#define AW88395_FW_CHECK_PART		(10)
 
 enum {
 	AW88395_DEV_VDSEL_DAC = 0,
@@ -62,22 +62,11 @@ enum {
 	AW88395_100000_US = 100000,
 };
 
-enum {
-	AW88395_DEV_TYPE_OK = 0,
-	AW88395_DEV_TYPE_NONE = 1,
-};
-
-
 enum AW88395_DEV_STATUS {
 	AW88395_DEV_PW_OFF = 0,
 	AW88395_DEV_PW_ON,
 };
 
-enum AW88395_DEV_FW_STATUS {
-	AW88395_DEV_FW_FAILED = 0,
-	AW88395_DEV_FW_OK,
-};
-
 enum AW88395_DEV_MEMCLK {
 	AW88395_DEV_MEMCLK_OSC = 0,
 	AW88395_DEV_MEMCLK_PLL = 1,
@@ -106,8 +95,6 @@ int aw88395_dev_get_prof_name(struct aw_device *aw_dev, int index, char **prof_n
 int aw88395_dev_set_profile_index(struct aw_device *aw_dev, int index);
 int aw88395_dev_get_profile_index(struct aw_device *aw_dev);
 int aw88395_dev_get_profile_count(struct aw_device *aw_dev);
-int aw88395_dev_load_acf_check(struct aw_device *aw_dev, struct aw_container *aw_cfg);
-int aw88395_dev_cfg_load(struct aw_device *aw_dev, struct aw_container *aw_cfg);
 void aw88395_dev_mute(struct aw_device *aw_dev, bool is_mute);
 
 #endif
diff --git a/sound/soc/codecs/aw88395/aw88395_lib.h b/sound/soc/codecs/aw88395/aw88395_lib.h
deleted file mode 100644
index 8a620920d8bd..000000000000
--- a/sound/soc/codecs/aw88395/aw88395_lib.h
+++ /dev/null
@@ -1,92 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-//
-// aw88395_lib.h  -- ACF bin parsing and check library file for aw88395
-//
-// Copyright (c) 2022-2023 AWINIC Technology CO., LTD
-//
-// Author: Bruce zhao <zhaolei@awinic.com>
-//
-
-#ifndef __AW88395_LIB_H__
-#define __AW88395_LIB_H__
-
-#define CHECK_REGISTER_NUM_OFFSET	(4)
-#define VALID_DATA_LEN			(4)
-#define VALID_DATA_ADDR		(4)
-#define PARSE_DSP_REG_NUM		(4)
-#define REG_DATA_BYTP_LEN		(8)
-#define CHECK_DSP_REG_NUM		(12)
-#define DSP_VALID_DATA_LEN		(12)
-#define DSP_VALID_DATA_ADDR		(12)
-#define PARSE_SOC_APP_NUM		(8)
-#define CHECK_SOC_APP_NUM		(12)
-#define APP_DOWNLOAD_ADDR		(4)
-#define APP_VALID_DATA_LEN		(12)
-#define APP_VALID_DATA_ADDR		(12)
-#define BIN_NUM_MAX			(100)
-#define HEADER_LEN			(60)
-#define BIN_DATA_TYPE_OFFSET		(8)
-#define DATA_LEN			(44)
-#define VALID_DATA_ADDR_OFFSET		(60)
-#define START_ADDR_OFFSET		(64)
-
-#define AW88395_FW_CHECK_PART		(10)
-#define HDADER_LEN			(60)
-
-#define HEADER_VERSION_OFFSET		(4)
-
-enum bin_header_version_enum {
-	HEADER_VERSION_V1 = 0x01000000,
-};
-
-enum data_type_enum {
-	DATA_TYPE_REGISTER   = 0x00000000,
-	DATA_TYPE_DSP_REG    = 0x00000010,
-	DATA_TYPE_DSP_CFG    = 0x00000011,
-	DATA_TYPE_SOC_REG    = 0x00000020,
-	DATA_TYPE_SOC_APP    = 0x00000021,
-	DATA_TYPE_DSP_FW     = 0x00000022,
-	DATA_TYPE_MULTI_BINS = 0x00002000,
-};
-
-enum data_version_enum {
-	DATA_VERSION_V1 = 0x00000001,
-	DATA_VERSION_MAX,
-};
-
-struct bin_header_info {
-	unsigned int check_sum;
-	unsigned int header_ver;
-	unsigned int bin_data_type;
-	unsigned int bin_data_ver;
-	unsigned int bin_data_len;
-	unsigned int ui_ver;
-	unsigned char chip_type[8];
-	unsigned int reg_byte_len;
-	unsigned int data_byte_len;
-	unsigned int device_addr;
-	unsigned int valid_data_len;
-	unsigned int valid_data_addr;
-
-	unsigned int reg_num;
-	unsigned int reg_data_byte_len;
-	unsigned int download_addr;
-	unsigned int app_version;
-	unsigned int header_len;
-};
-
-struct bin_container {
-	unsigned int len;
-	unsigned char data[];
-};
-
-struct aw_bin {
-	unsigned char *p_addr;
-	unsigned int all_bin_parse_num;
-	unsigned int multi_bin_parse_num;
-	unsigned int single_bin_parse_num;
-	struct bin_header_info header_info[BIN_NUM_MAX];
-	struct bin_container info;
-};
-
-#endif
diff --git a/sound/soc/codecs/aw88399-lib.c b/sound/soc/codecs/aw88399-lib.c
index c56bec66ee1b..e01ceb99d6e0 100644
--- a/sound/soc/codecs/aw88399-lib.c
+++ b/sound/soc/codecs/aw88399-lib.c
@@ -15,7 +15,7 @@
 #include <sound/soc.h>
 #include <sound/aw88399.h>
 #include "aw-amp-lib.h"
-#include "aw88395/aw88395_device.h"
+#include "aw-fw-lib.h"
 
 const struct regmap_config aw88399_remap_config = {
 	.val_bits = 16,
@@ -1254,7 +1254,7 @@ static int aw88399_dev_init(struct aw88399 *aw88399, struct aw_container *aw_cfg
 	struct aw_device *aw_dev = aw88399->aw_pa;
 	int ret;
 
-	ret = aw88395_dev_cfg_load(aw_dev, aw_cfg);
+	ret = aw_fw_parse(aw_dev, aw_cfg);
 	if (ret) {
 		dev_err(aw_dev->dev, "aw_dev acf parse failed");
 		return -EINVAL;
@@ -1311,7 +1311,7 @@ int aw88399_request_firmware_file(struct aw88399 *aw88399, const char *fw_name)
 	aw88399->aw_cfg->len = (int)cont->size;
 	memcpy(aw88399->aw_cfg->data, cont->data, cont->size);
 
-	ret = aw88395_dev_load_acf_check(aw88399->aw_pa, aw88399->aw_cfg);
+	ret = aw_fw_validate(aw88399->aw_pa, aw88399->aw_cfg);
 	if (ret) {
 		dev_err(aw88399->aw_pa->dev, "load [%s] failed!\n", fw_name);
 		return ret;
@@ -1414,4 +1414,5 @@ EXPORT_SYMBOL_NS_GPL(aw88399_dev_set_channel, "SND_SOC_AW88399_LIB");
 
 MODULE_DESCRIPTION("AW88399 common device library");
 MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
+MODULE_IMPORT_NS("SND_SOC_AW_FW_LIB");
 MODULE_LICENSE("GPL");
diff --git a/sound/soc/codecs/aw88399.c b/sound/soc/codecs/aw88399.c
index 0a9cd9651425..fef6181c82e4 100644
--- a/sound/soc/codecs/aw88399.c
+++ b/sound/soc/codecs/aw88399.c
@@ -16,7 +16,6 @@
 #include <sound/soc.h>
 #include "aw-amp-lib.h"
 #include "aw88399.h"
-#include "aw88395/aw88395_device.h"
 
 static struct snd_soc_dai_driver aw88399_dai[] = {
 	{
diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 02596e2e0160..8bf0e14da945 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -21,7 +21,7 @@
 #include <sound/soc.h>
 
 #include "aw-amp-lib.h"
-#include "aw88395/aw88395_device.h"
+#include "aw-fw-lib.h"
 
 #define AW88461_ID_REG		0x00
 #define AW88461_SYSST_REG		0x01
@@ -400,10 +400,10 @@ static int aw88461_load_profile(struct aw88461 *amp)
 		return -ENOMEM;
 	cfg->len = fw->size;
 	memcpy(cfg->data, fw->data, fw->size);
-	ret = aw88395_dev_load_acf_check(aw_dev, cfg);
+	ret = aw_fw_validate(aw_dev, cfg);
 	if (ret)
 		return ret;
-	ret = aw88395_dev_cfg_load(aw_dev, cfg);
+	ret = aw_fw_parse(aw_dev, cfg);
 	if (ret)
 		return ret;
 	idx = aw88461_music_profile(aw_dev);
@@ -689,4 +689,5 @@ module_i2c_driver(aw88461_driver);
 
 MODULE_DESCRIPTION("Awinic AW88461 I2S amplifier driver");
 MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
+MODULE_IMPORT_NS("SND_SOC_AW_FW_LIB");
 MODULE_LICENSE("GPL");
-- 
2.98.0

