Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590115;
	b=UGSDmYpw0L1A4ud1MOYJlNggjyF+N/07GnVTGOgV9A8htb2lpfBuoz+I5L4oYFVFugxk
	 xTJAhNzedB/Li6R/gx1G9FTQX1RF9xkjvfMunn2v2rh2AXDQKbWjLNR9hSwPMMl8iu0Ae
	 csls2ahZlPotd/BoTfC8jSyUVjaONNw7ppbMWcr+s+q3xMcJGSRkzyCLvCdQX68kLgBIN
	 vNnylZYwt6IFNe//gP1rPsFm/x1RgzM6KSQxIf493x0hAA39BIzqxG526SvOSFsi2NpCD
	 DaUwXvi9XakSm9bHyVPB2yacsN+pAQKjilnaLaK1B/rn/hoL1qImkJliDUwXYdtDmLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590115;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TUppLKMpbu8vinsju4fWQM1fbJMKWqn8beWoyOMc/l4=;
	b=T7e+c2nHwh+KbDSy9g2M+B8GCk3DChNGTrCtLk7T08YtuBblu7s3GXw6SLvh8stEWlUP
	 LcUIPfoEylFcmyXpjee2fLSF3NFtSVUHCM9wYRjA7Zk8BQj7ZTIhSHGZ0Ie1sEOiOY0L1
	 9/a2Ja3lIHPqNZwGdb3pHOYgEr0c6maVN9ZHiMWhHDYtnrsV/mHcs+MPa7azl3FXz2cpv
	 1whI1c7QDfybl8axgKMRi1jrAZUtp6hkURYwLq+RY4Ha4xLwftMqfS6TbgaqJine3O+wn
	 5ZzzYKscUz1lANyWLaeUnnlEzJDddTax0R9+M86+Al8junHeKBZ8VecooclQINEOF/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gMgXyZ77;
	arc=none smtp.remote-ip=95.215.58.140
Received: from out-140.mta1.migadu.com (out-140.mta1.migadu.com [95.215.58.140])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBF8606A335
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 00:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EBF8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gMgXyZ77
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=y09wrIyIZ+JM05nMkwOcwQ0FiIOYDBGM2jmzcBtD5GI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798590111; v=1; x=1799194911;
 b=gMgXyZ77ERUmbcex3sNtcjv895ErYNzg2ny2ZCxrKL4hdhcRCUKL/2/TF14+YED8n4PnGoFy
 bBizXrMorfkU3KGEySh3JXr30mN9/8Q1OrWOi8YniVRlLGBmRbTeoWiDUAKdhrt9V8JayANoYMY
 zaiTbAK/wEiqlh7gXi9biq8A=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 865245508f9ff7ef;
	Wed, 30 Dec 2026 00:21:51 +0000
X-Mizu-Trace-ID: 865245508f9ff7ef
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
Subject: [PATCH 5/5] ASoC: codecs: flatten aw88395/ directory into unified aw88395 driver
Date: Wed, 30 Dec 2026 01:21:33 +0100
Message-ID: <20261230002133.21595-6-marco.giunta@linux.dev>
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

Now that all common Awinic definitions and declarations have been moved to
the common libraries, it no longer makes sense to let aw88395 keep its
special status among Awinic codecs (and ASoC drivers in general).

Bring the aw88395 driver in line with the others as follows:

* Merge and move the remaining aw88395/aw88395*.{c,h} files into
  aw88395.{c,h}: concatenate aw88395/aw88395_device.c and
  aw88395/aw88395.c into a single aw88395.c file, and
  aw88395/aw88395_reg.h, aw88395/aw88395.h and aw88395/aw88395_device.h
  into aw88395.h.
* Remove the old aw88395_lib entries from Kconfig and Makefile.
* Clean up the new unified aw88395 driver by updating the header comment,
  the MODULE_LICENSE() ("GPL v2" -> "GPL"), and fixing the inconsistent
  tab spacing in the header. Also, to comply with scripts/checkpatch.pl,
  add the missing blank line after the declaration in
  aw88395_malloc_init(), switch the header comment in aw88395.h to C
  style, and break down some long lines. Finally, move the definition of
  the aw88395_remap_config struct to the top of aw88395.c for readability
  and symmetry with the other Awinic drivers.

Non-mechanical changes:
* Turn the functions that used to be exported from aw88395_device.c for
  consumption in aw88395.c, which are now all in the same place, into
  static functions, and remove their EXPORT_SYMBOL_GPL() and forward
  declarations in the header.
* Add forward declarations for aw88395_dev_get_prof_data() and
  aw88395_dev_get_prof_name() at the top of aw88395.c (defined below in
  the same file) to avoid having to move around their definitions.

Signed-off-by: Marco Giunta <marco.giunta@linux.dev>
---
 sound/soc/codecs/Kconfig                      |   6 -
 sound/soc/codecs/Makefile                     |   4 +-
 .../{aw88395/aw88395_device.c => aw88395.c}   | 628 ++++++++++++++++--
 .../{aw88395/aw88395_reg.h => aw88395.h}      | 158 ++++-
 sound/soc/codecs/aw88395/aw88395.c            | 575 ----------------
 sound/soc/codecs/aw88395/aw88395.h            |  56 --
 sound/soc/codecs/aw88395/aw88395_device.h     | 100 ---
 7 files changed, 727 insertions(+), 800 deletions(-)
 rename sound/soc/codecs/{aw88395/aw88395_device.c => aw88395.c} (68%)
 rename sound/soc/codecs/{aw88395/aw88395_reg.h => aw88395.h} (79%)
 delete mode 100644 sound/soc/codecs/aw88395/aw88395.c
 delete mode 100644 sound/soc/codecs/aw88395/aw88395.h
 delete mode 100644 sound/soc/codecs/aw88395/aw88395_device.h

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index 9b108ce5fcb7..d48892e878b7 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -696,11 +696,6 @@ config SND_SOC_AW88461
 	  To compile this driver as a module, choose M here: the module
 	  will be called snd-soc-aw88461.
 
-config SND_SOC_AW88395_LIB
-	select SND_SOC_AW_AMP_LIB
-	select SND_SOC_AW_FW_LIB
-	tristate
-
 config SND_SOC_AW88395
 	tristate "Soc Audio for awinic aw88395"
 	depends on I2C
@@ -709,7 +704,6 @@ config SND_SOC_AW88395
 	select GPIOLIB
 	select SND_SOC_AW_AMP_LIB
 	select SND_SOC_AW_FW_LIB
-	select SND_SOC_AW88395_LIB
 	help
 	  this option enables support for aw88395 Smart PA.
 	  The Awinic AW88395 is an I2S/TDM input, high efficiency
diff --git a/sound/soc/codecs/Makefile b/sound/soc/codecs/Makefile
index 271bf39e93f6..7a60412ac3e1 100644
--- a/sound/soc/codecs/Makefile
+++ b/sound/soc/codecs/Makefile
@@ -53,8 +53,7 @@ snd-soc-aw87390-y := aw87390.o
 snd-soc-aw88081-y := aw88081.o
 snd-soc-aw88166-y := aw88166.o
 snd-soc-aw88261-y := aw88261.o
-snd-soc-aw88395-lib-y := aw88395/aw88395_device.o
-snd-soc-aw88395-y := aw88395/aw88395.o
+snd-soc-aw88395-y := aw88395.o
 snd-soc-aw88399-lib-y := aw88399-lib.o
 snd-soc-aw88399-y := aw88399.o
 snd-soc-aw88461-y := aw88461.o
@@ -510,7 +509,6 @@ obj-$(CONFIG_SND_SOC_AW87390)	+= snd-soc-aw87390.o
 obj-$(CONFIG_SND_SOC_AW88081)	+= snd-soc-aw88081.o
 obj-$(CONFIG_SND_SOC_AW88166)	+= snd-soc-aw88166.o
 obj-$(CONFIG_SND_SOC_AW88261)	+= snd-soc-aw88261.o
-obj-$(CONFIG_SND_SOC_AW88395_LIB) += snd-soc-aw88395-lib.o
 obj-$(CONFIG_SND_SOC_AW88395)	+= snd-soc-aw88395.o
 obj-$(CONFIG_SND_SOC_AW88399_LIB) += snd-soc-aw88399-lib.o
 obj-$(CONFIG_SND_SOC_AW88399)	+= snd-soc-aw88399.o
diff --git a/sound/soc/codecs/aw88395/aw88395_device.c b/sound/soc/codecs/aw88395.c
similarity index 68%
rename from sound/soc/codecs/aw88395/aw88395_device.c
rename to sound/soc/codecs/aw88395.c
index 31397058ae1d..58010eb9af9e 100644
--- a/sound/soc/codecs/aw88395/aw88395_device.c
+++ b/sound/soc/codecs/aw88395.c
@@ -1,21 +1,37 @@
 // SPDX-License-Identifier: GPL-2.0-only
 //
-// aw88395_device.c --  AW88395 function for ALSA Audio Driver
+// aw88395.c -- ALSA SoC AW88395 codec support
 //
 // Copyright (c) 2022-2023 AWINIC Technology CO., LTD
 //
 // Author: Bruce zhao <zhaolei@awinic.com>
 // Author: Ben Yi <yijiangtao@awinic.com>
+// Author: Weidong Wang <wangweidong.a@awinic.com>
 //
 
 #include <linux/cleanup.h>
 #include <linux/crc32.h>
+#include <linux/firmware.h>
+#include <linux/gpio/consumer.h>
 #include <linux/i2c.h>
 #include <linux/minmax.h>
 #include <linux/regmap.h>
-#include "../aw-amp-lib.h"
-#include "aw88395_device.h"
-#include "aw88395_reg.h"
+#include <sound/soc.h>
+#include "aw-amp-lib.h"
+#include "aw-fw-lib.h"
+#include "aw88395.h"
+
+static int aw88395_dev_get_prof_data(struct aw_device *aw_dev, int index,
+				     struct aw_prof_desc **prof_desc);
+static int aw88395_dev_get_prof_name(struct aw_device *aw_dev, int index, char **prof_name);
+
+static const struct regmap_config aw88395_remap_config = {
+	.val_bits = 16,
+	.reg_bits = 8,
+	.max_register = AW88395_REG_MAX - 1,
+	.reg_format_endian = REGMAP_ENDIAN_LITTLE,
+	.val_format_endian = REGMAP_ENDIAN_BIG,
+};
 
 static int aw_dev_read_chipid(struct aw_device *aw_dev, u16 *chip_id)
 {
@@ -73,8 +89,9 @@ static int aw_dev_dsp_fw_check(struct aw_device *aw_dev)
 		bin_val = be16_to_cpup((void *)&dsp_fw_desc->data[2 * (addr - base_addr)]);
 
 		if (dsp_val != bin_val) {
-			dev_err(aw_dev->dev, "fw check failed, addr[0x%x], read[0x%x] != bindata[0x%x]",
-					addr, dsp_val, bin_val);
+			dev_err(aw_dev->dev,
+				"fw check failed, addr[0x%x], read[0x%x] != bindata[0x%x]",
+				addr, dsp_val, bin_val);
 			return -EINVAL;
 		}
 
@@ -114,7 +131,7 @@ static int aw_dev_set_volume(struct aw_device *aw_dev, unsigned int value)
 	return ret;
 }
 
-void aw88395_dev_set_volume(struct aw_device *aw_dev, unsigned short set_vol)
+static void aw88395_dev_set_volume(struct aw_device *aw_dev, unsigned short set_vol)
 {
 	int ret;
 
@@ -122,7 +139,6 @@ void aw88395_dev_set_volume(struct aw_device *aw_dev, unsigned short set_vol)
 	if (ret)
 		dev_dbg(aw_dev->dev, "set volume failed");
 }
-EXPORT_SYMBOL_GPL(aw88395_dev_set_volume);
 
 static void aw_dev_fade_in(struct aw_device *aw_dev)
 {
@@ -384,7 +400,7 @@ static void aw_dev_amppd(struct aw_device *aw_dev, bool amppd)
 		dev_dbg(aw_dev->dev, "%s failed", __func__);
 }
 
-void aw88395_dev_mute(struct aw_device *aw_dev, bool is_mute)
+static void aw88395_dev_mute(struct aw_device *aw_dev, bool is_mute)
 {
 	int ret;
 
@@ -401,7 +417,6 @@ void aw88395_dev_mute(struct aw_device *aw_dev, bool is_mute)
 	if (ret)
 		dev_dbg(aw_dev->dev, "%s failed", __func__);
 }
-EXPORT_SYMBOL_GPL(aw88395_dev_mute);
 
 static int aw_dev_get_icalk(struct aw_device *aw_dev, int16_t *icalk)
 {
@@ -532,9 +547,10 @@ static int aw_dev_set_vcalb(struct aw_device *aw_dev)
 		vcalb = AW88395_VCAL_FACTOR * AW88395_VSCAL_FACTOR_DAC /
 			AW88395_ISCAL_FACTOR * icalk / vcalk * vcalb_adj;
 
-		dev_dbg(aw_dev->dev, "vcalk_dac_factor=%d, vscal_dac_factor=%d, icalk=%d, vcalk=%d",
-				AW88395_VCABLK_FACTOR_DAC,
-				AW88395_VSCAL_FACTOR_DAC, icalk, vcalk);
+		dev_dbg(aw_dev->dev,
+			"vcalk_dac_factor=%d, vscal_dac_factor=%d, icalk=%d, vcalk=%d",
+			AW88395_VCABLK_FACTOR_DAC,
+			AW88395_VSCAL_FACTOR_DAC, icalk, vcalk);
 		break;
 	default:
 		dev_err(aw_dev->dev, "unsupported vsense status");
@@ -683,7 +699,8 @@ static int aw_dev_check_mode2_pll(struct aw_device *aw_dev)
 		for (i = 0; i < AW88395_DEV_SYSST_CHECK_MAX; i++) {
 			ret = aw_dev_check_mode1_pll(aw_dev);
 			if (ret < 0) {
-				dev_err(aw_dev->dev, "mode2 switch to mode1, iis signal check error");
+				dev_err(aw_dev->dev,
+					"mode2 switch to mode1, iis signal check error");
 				usleep_range(AW88395_2000_US, AW88395_2000_US + 10);
 			} else {
 				break;
@@ -725,7 +742,8 @@ static int aw_dev_check_sysst(struct aw_device *aw_dev)
 		check_val = reg_val & (~AW88395_BIT_SYSST_CHECK_MASK)
 							& AW88395_BIT_SYSST_CHECK;
 		if (check_val != AW88395_BIT_SYSST_CHECK) {
-			dev_err(aw_dev->dev, "check sysst fail, cnt=%d, reg_val=0x%04x, check:0x%x",
+			dev_err(aw_dev->dev,
+				"check sysst fail, cnt=%d, reg_val=0x%04x, check:0x%x",
 				i, reg_val, AW88395_BIT_SYSST_CHECK);
 			usleep_range(AW88395_2000_US, AW88395_2000_US + 10);
 		} else {
@@ -1100,7 +1118,7 @@ static int aw_dev_check_sram(struct aw_device *aw_dev)
 	return 0;
 }
 
-int aw88395_dev_fw_update(struct aw_device *aw_dev, bool up_dsp_fw_en, bool force_up_en)
+static int aw88395_dev_fw_update(struct aw_device *aw_dev, bool up_dsp_fw_en, bool force_up_en)
 {
 	struct aw_prof_desc *prof_index_desc;
 	struct aw_sec_data_desc *sec_desc;
@@ -1179,7 +1197,6 @@ int aw88395_dev_fw_update(struct aw_device *aw_dev, bool up_dsp_fw_en, bool forc
 	aw_dev_select_memclk(aw_dev, AW88395_DEV_MEMCLK_PLL);
 	return ret;
 }
-EXPORT_SYMBOL_GPL(aw88395_dev_fw_update);
 
 static int aw_dev_dsp_check(struct aw_device *aw_dev)
 {
@@ -1226,7 +1243,7 @@ static void aw_dev_update_cali_re(struct aw_cali_desc *cali_desc)
 	}
 }
 
-int aw88395_dev_start(struct aw_device *aw_dev)
+static int aw88395_dev_start(struct aw_device *aw_dev)
 {
 	int ret;
 
@@ -1305,9 +1322,8 @@ int aw88395_dev_start(struct aw_device *aw_dev)
 
 	return ret;
 }
-EXPORT_SYMBOL_GPL(aw88395_dev_start);
 
-int aw88395_dev_stop(struct aw_device *aw_dev)
+static int aw88395_dev_stop(struct aw_device *aw_dev)
 {
 	struct aw_sec_data_desc *dsp_cfg =
 		&aw_dev->prof_info.prof_desc[aw_dev->prof_cur].sec_desc[AW_DATA_TYPE_DSP_CFG];
@@ -1357,9 +1373,8 @@ int aw88395_dev_stop(struct aw_device *aw_dev)
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(aw88395_dev_stop);
 
-int aw88395_dev_init(struct aw_device *aw_dev, struct aw_container *aw_cfg)
+static int aw88395_dev_init(struct aw_device *aw_dev, struct aw_container *aw_cfg)
 {
 	int ret;
 
@@ -1377,7 +1392,7 @@ int aw88395_dev_init(struct aw_device *aw_dev, struct aw_container *aw_cfg)
 	aw_dev->prof_cur = aw_dev->prof_info.prof_desc[0].id;
 	aw_dev->prof_index = aw_dev->prof_info.prof_desc[0].id;
 
-	ret = aw88395_dev_fw_update(aw_dev, AW88395_FORCE_UPDATE_ON,	AW88395_DSP_FW_UPDATE_ON);
+	ret = aw88395_dev_fw_update(aw_dev, AW88395_FORCE_UPDATE_ON, AW88395_DSP_FW_UPDATE_ON);
 	if (ret) {
 		dev_err(aw_dev->dev, "fw update failed ret = %d\n", ret);
 		return ret;
@@ -1400,7 +1415,6 @@ int aw88395_dev_init(struct aw_device *aw_dev, struct aw_container *aw_cfg)
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(aw88395_dev_init);
 
 static void aw88395_parse_channel_dt(struct aw_device *aw_dev)
 {
@@ -1439,19 +1453,17 @@ static int aw_dev_init(struct aw_device *aw_dev)
 	return 0;
 }
 
-int aw88395_dev_get_profile_count(struct aw_device *aw_dev)
+static int aw88395_dev_get_profile_count(struct aw_device *aw_dev)
 {
 	return aw_dev->prof_info.count;
 }
-EXPORT_SYMBOL_GPL(aw88395_dev_get_profile_count);
 
-int aw88395_dev_get_profile_index(struct aw_device *aw_dev)
+static int aw88395_dev_get_profile_index(struct aw_device *aw_dev)
 {
 	return aw_dev->prof_index;
 }
-EXPORT_SYMBOL_GPL(aw88395_dev_get_profile_index);
 
-int aw88395_dev_set_profile_index(struct aw_device *aw_dev, int index)
+static int aw88395_dev_set_profile_index(struct aw_device *aw_dev, int index)
 {
 	/* check the index whether is valid */
 	if ((index >= aw_dev->prof_info.count) || (index < 0))
@@ -1466,9 +1478,8 @@ int aw88395_dev_set_profile_index(struct aw_device *aw_dev, int index)
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(aw88395_dev_set_profile_index);
 
-int aw88395_dev_get_prof_name(struct aw_device *aw_dev, int index, char **prof_name)
+static int aw88395_dev_get_prof_name(struct aw_device *aw_dev, int index, char **prof_name)
 {
 	struct aw_prof_info *prof_info = &aw_dev->prof_info;
 	struct aw_prof_desc *prof_desc;
@@ -1485,9 +1496,8 @@ int aw88395_dev_get_prof_name(struct aw_device *aw_dev, int index, char **prof_n
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(aw88395_dev_get_prof_name);
 
-int aw88395_dev_get_prof_data(struct aw_device *aw_dev, int index,
+static int aw88395_dev_get_prof_data(struct aw_device *aw_dev, int index,
 			struct aw_prof_desc **prof_desc)
 {
 	if ((index >= aw_dev->prof_info.count) || (index < 0)) {
@@ -1500,9 +1510,8 @@ int aw88395_dev_get_prof_data(struct aw_device *aw_dev, int index,
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(aw88395_dev_get_prof_data);
 
-int aw88395_init(struct aw_device **aw_dev, struct i2c_client *i2c, struct regmap *regmap)
+static int aw88395_init(struct aw_device **aw_dev, struct i2c_client *i2c, struct regmap *regmap)
 {
 	u16 chip_id;
 	int ret;
@@ -1539,9 +1548,552 @@ int aw88395_init(struct aw_device **aw_dev, struct i2c_client *i2c, struct regma
 
 	return ret;
 }
-EXPORT_SYMBOL_GPL(aw88395_init);
 
-MODULE_DESCRIPTION("AW88395 device lib");
+static void aw88395_start_pa(struct aw88395 *aw88395)
+{
+	int ret, i;
+
+	for (i = 0; i < AW88395_START_RETRIES; i++) {
+		ret = aw88395_dev_start(aw88395->aw_pa);
+		if (ret) {
+			dev_err(aw88395->aw_pa->dev,
+				"aw88395 device start failed. retry = %d", i);
+			ret = aw88395_dev_fw_update(aw88395->aw_pa,
+						    AW88395_DSP_FW_UPDATE_ON, true);
+			if (ret < 0) {
+				dev_err(aw88395->aw_pa->dev, "fw update failed");
+				continue;
+			}
+		} else {
+			dev_info(aw88395->aw_pa->dev, "start success\n");
+			break;
+		}
+	}
+}
+
+static void aw88395_startup_work(struct work_struct *work)
+{
+	struct aw88395 *aw88395 =
+		container_of(work, struct aw88395, start_work.work);
+
+	guard(mutex)(&aw88395->lock);
+	aw88395_start_pa(aw88395);
+}
+
+static void aw88395_start(struct aw88395 *aw88395, bool sync_start)
+{
+	int ret;
+
+	if (aw88395->aw_pa->fw_status != AW_DEV_FW_OK)
+		return;
+
+	if (aw88395->aw_pa->status == AW88395_DEV_PW_ON)
+		return;
+
+	ret = aw88395_dev_fw_update(aw88395->aw_pa, AW88395_DSP_FW_UPDATE_OFF, true);
+	if (ret < 0) {
+		dev_err(aw88395->aw_pa->dev, "fw update failed.");
+		return;
+	}
+
+	if (sync_start == AW88395_SYNC_START)
+		aw88395_start_pa(aw88395);
+	else
+		queue_delayed_work(system_dfl_wq,
+			&aw88395->start_work,
+			AW88395_START_WORK_DELAY_MS);
+}
+
+static struct snd_soc_dai_driver aw88395_dai[] = {
+	{
+		.name = "aw88395-aif",
+		.id = 1,
+		.playback = {
+			.stream_name = "Speaker_Playback",
+			.channels_min = 1,
+			.channels_max = 2,
+			.rates = AW88395_RATES,
+			.formats = AW88395_FORMATS,
+		},
+		.capture = {
+			.stream_name = "Speaker_Capture",
+			.channels_min = 1,
+			.channels_max = 2,
+			.rates = AW88395_RATES,
+			.formats = AW88395_FORMATS,
+		},
+	},
+};
+
+static int aw88395_get_fade_in_time(struct snd_kcontrol *kcontrol,
+	struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(component);
+	struct aw_device *aw_dev = aw88395->aw_pa;
+
+	ucontrol->value.integer.value[0] = aw_dev->fade_in_time;
+
+	return 0;
+}
+
+static int aw88395_set_fade_in_time(struct snd_kcontrol *kcontrol,
+	struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(component);
+	struct soc_mixer_control *mc =
+		(struct soc_mixer_control *)kcontrol->private_value;
+	struct aw_device *aw_dev = aw88395->aw_pa;
+	int time;
+
+	time = ucontrol->value.integer.value[0];
+
+	if (time < mc->min || time > mc->max)
+		return -EINVAL;
+
+	if (time != aw_dev->fade_in_time) {
+		aw_dev->fade_in_time = time;
+		return 1;
+	}
+
+	return 0;
+}
+
+static int aw88395_get_fade_out_time(struct snd_kcontrol *kcontrol,
+	struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(component);
+	struct aw_device *aw_dev = aw88395->aw_pa;
+
+	ucontrol->value.integer.value[0] = aw_dev->fade_out_time;
+
+	return 0;
+}
+
+static int aw88395_set_fade_out_time(struct snd_kcontrol *kcontrol,
+	struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(component);
+	struct soc_mixer_control *mc =
+		(struct soc_mixer_control *)kcontrol->private_value;
+	struct aw_device *aw_dev = aw88395->aw_pa;
+	int time;
+
+	time = ucontrol->value.integer.value[0];
+	if (time < mc->min || time > mc->max)
+		return -EINVAL;
+
+	if (time != aw_dev->fade_out_time) {
+		aw_dev->fade_out_time = time;
+		return 1;
+	}
+
+	return 0;
+}
+
+static int aw88395_profile_info(struct snd_kcontrol *kcontrol,
+			 struct snd_ctl_elem_info *uinfo)
+{
+	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
+	char *prof_name;
+	int count, ret;
+
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_ENUMERATED;
+	uinfo->count = 1;
+
+	count = aw88395_dev_get_profile_count(aw88395->aw_pa);
+	if (count <= 0) {
+		uinfo->value.enumerated.items = 0;
+		return 0;
+	}
+
+	uinfo->value.enumerated.items = count;
+
+	if (uinfo->value.enumerated.item >= count)
+		uinfo->value.enumerated.item = count - 1;
+
+	count = uinfo->value.enumerated.item;
+
+	ret = aw88395_dev_get_prof_name(aw88395->aw_pa, count, &prof_name);
+	if (ret) {
+		strscpy(uinfo->value.enumerated.name, "null");
+		return 0;
+	}
+
+	strscpy(uinfo->value.enumerated.name, prof_name);
+
+	return 0;
+}
+
+static int aw88395_profile_get(struct snd_kcontrol *kcontrol,
+			struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
+
+	ucontrol->value.integer.value[0] = aw88395_dev_get_profile_index(aw88395->aw_pa);
+
+	return 0;
+}
+
+static int aw88395_profile_set(struct snd_kcontrol *kcontrol,
+		struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
+	int ret;
+
+	/* pa stop or stopping just set profile */
+	guard(mutex)(&aw88395->lock);
+	ret = aw88395_dev_set_profile_index(aw88395->aw_pa, ucontrol->value.integer.value[0]);
+	if (ret < 0) {
+		dev_dbg(codec->dev, "profile index does not change");
+		return 0;
+	}
+
+	if (aw88395->aw_pa->status) {
+		aw88395_dev_stop(aw88395->aw_pa);
+		aw88395_start(aw88395, AW88395_SYNC_START);
+	}
+
+	return 1;
+}
+
+static int aw88395_volume_get(struct snd_kcontrol *kcontrol,
+				struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
+	struct aw_volume_desc *vol_desc = &aw88395->aw_pa->volume_desc;
+
+	ucontrol->value.integer.value[0] = vol_desc->ctl_volume;
+
+	return 0;
+}
+
+static int aw88395_volume_set(struct snd_kcontrol *kcontrol,
+				struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
+	struct aw_volume_desc *vol_desc = &aw88395->aw_pa->volume_desc;
+	struct soc_mixer_control *mc =
+		(struct soc_mixer_control *)kcontrol->private_value;
+	int value;
+
+	value = ucontrol->value.integer.value[0];
+	if (value < mc->min || value > mc->max)
+		return -EINVAL;
+
+	if (vol_desc->ctl_volume != value) {
+		vol_desc->ctl_volume = value;
+		aw88395_dev_set_volume(aw88395->aw_pa, vol_desc->ctl_volume);
+
+		return 1;
+	}
+
+	return 0;
+}
+
+static int aw88395_get_fade_step(struct snd_kcontrol *kcontrol,
+				struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
+
+	ucontrol->value.integer.value[0] = aw88395->aw_pa->fade_step;
+
+	return 0;
+}
+
+static int aw88395_set_fade_step(struct snd_kcontrol *kcontrol,
+				struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
+	struct soc_mixer_control *mc =
+		(struct soc_mixer_control *)kcontrol->private_value;
+	int value;
+
+	value = ucontrol->value.integer.value[0];
+	if (value < mc->min || value > mc->max)
+		return -EINVAL;
+
+	if (aw88395->aw_pa->fade_step != value) {
+		aw88395->aw_pa->fade_step = value;
+		return 1;
+	}
+
+	return 0;
+}
+
+static int aw88395_re_get(struct snd_kcontrol *kcontrol,
+				struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
+	struct aw_device *aw_dev = aw88395->aw_pa;
+
+	ucontrol->value.integer.value[0] = aw_dev->cali_desc.cali_re;
+
+	return 0;
+}
+
+static int aw88395_re_set(struct snd_kcontrol *kcontrol,
+				struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
+	struct soc_mixer_control *mc =
+		(struct soc_mixer_control *)kcontrol->private_value;
+	struct aw_device *aw_dev = aw88395->aw_pa;
+	int value;
+
+	value = ucontrol->value.integer.value[0];
+	if (value < mc->min || value > mc->max)
+		return -EINVAL;
+
+	if (aw_dev->cali_desc.cali_re != value) {
+		aw_dev->cali_desc.cali_re = value;
+		return 1;
+	}
+
+	return 0;
+}
+
+static const struct snd_kcontrol_new aw88395_controls[] = {
+	SOC_SINGLE_EXT("PCM Playback Volume", AW88395_SYSCTRL2_REG,
+		6, AW88395_MUTE_VOL, 0, aw88395_volume_get,
+		aw88395_volume_set),
+	SOC_SINGLE_EXT("Fade Step", 0, 0, AW88395_MUTE_VOL, 0,
+		aw88395_get_fade_step, aw88395_set_fade_step),
+	SOC_SINGLE_EXT("Volume Ramp Up Step", 0, 0, FADE_TIME_MAX, FADE_TIME_MIN,
+		aw88395_get_fade_in_time, aw88395_set_fade_in_time),
+	SOC_SINGLE_EXT("Volume Ramp Down Step", 0, 0, FADE_TIME_MAX, FADE_TIME_MIN,
+		aw88395_get_fade_out_time, aw88395_set_fade_out_time),
+	SOC_SINGLE_EXT("Calib", 0, 0, AW88395_CALI_RE_MAX, 0,
+		aw88395_re_get, aw88395_re_set),
+	AW88395_PROFILE_EXT("Profile Set", aw88395_profile_info,
+		aw88395_profile_get, aw88395_profile_set),
+};
+
+static int aw88395_playback_event(struct snd_soc_dapm_widget *w,
+				struct snd_kcontrol *k, int event)
+{
+	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(component);
+
+	guard(mutex)(&aw88395->lock);
+	switch (event) {
+	case SND_SOC_DAPM_PRE_PMU:
+		aw88395_start(aw88395, AW88395_ASYNC_START);
+		break;
+	case SND_SOC_DAPM_POST_PMD:
+		aw88395_dev_stop(aw88395->aw_pa);
+		break;
+	default:
+		break;
+	}
+
+	return 0;
+}
+
+static const struct snd_soc_dapm_widget aw88395_dapm_widgets[] = {
+	 /* playback */
+	SND_SOC_DAPM_AIF_IN_E("AIF_RX", "Speaker_Playback", 0, 0, 0, 0,
+					aw88395_playback_event,
+					SND_SOC_DAPM_PRE_PMU | SND_SOC_DAPM_POST_PMD),
+	SND_SOC_DAPM_OUTPUT("DAC Output"),
+
+	/* capture */
+	SND_SOC_DAPM_AIF_OUT("AIF_TX", "Speaker_Capture", 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_INPUT("ADC Input"),
+};
+
+static const struct snd_soc_dapm_route aw88395_audio_map[] = {
+	{"DAC Output", NULL, "AIF_RX"},
+	{"AIF_TX", NULL, "ADC Input"},
+};
+
+static int aw88395_codec_probe(struct snd_soc_component *component)
+{
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(component);
+	int ret;
+
+	INIT_DELAYED_WORK(&aw88395->start_work, aw88395_startup_work);
+
+	/* add widgets */
+	ret = snd_soc_dapm_new_controls(dapm, aw88395_dapm_widgets,
+							ARRAY_SIZE(aw88395_dapm_widgets));
+	if (ret < 0)
+		return ret;
+
+	/* add route */
+	ret = snd_soc_dapm_add_routes(dapm, aw88395_audio_map,
+							ARRAY_SIZE(aw88395_audio_map));
+	if (ret < 0)
+		return ret;
+
+	ret = snd_soc_add_component_controls(component, aw88395_controls,
+							ARRAY_SIZE(aw88395_controls));
+
+	return ret;
+}
+
+static void aw88395_codec_remove(struct snd_soc_component *aw_codec)
+{
+	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(aw_codec);
+
+	cancel_delayed_work_sync(&aw88395->start_work);
+}
+
+static const struct snd_soc_component_driver soc_codec_dev_aw88395 = {
+	.probe = aw88395_codec_probe,
+	.remove = aw88395_codec_remove,
+};
+
+static struct aw88395 *aw88395_malloc_init(struct i2c_client *i2c)
+{
+	struct aw88395 *aw88395 = devm_kzalloc_obj(&i2c->dev, struct aw88395);
+
+	if (!aw88395)
+		return NULL;
+
+	mutex_init(&aw88395->lock);
+
+	return aw88395;
+}
+
+static void aw88395_hw_reset(struct aw88395 *aw88395)
+{
+	if (aw88395->reset_gpio) {
+		gpiod_set_value_cansleep(aw88395->reset_gpio, 0);
+		usleep_range(AW88395_1000_US, AW88395_1000_US + 10);
+		gpiod_set_value_cansleep(aw88395->reset_gpio, 1);
+		usleep_range(AW88395_1000_US, AW88395_1000_US + 10);
+	}
+}
+
+static int aw88395_request_firmware_file(struct aw88395 *aw88395)
+{
+	const struct firmware *cont __free(firmware) = NULL;
+	struct aw_container *aw_cfg;
+	int ret;
+
+	aw88395->aw_pa->fw_status = AW_DEV_FW_FAILED;
+
+	ret = request_firmware(&cont, AW88395_ACF_FILE, aw88395->aw_pa->dev);
+	if ((ret < 0) || (!cont)) {
+		dev_err(aw88395->aw_pa->dev, "load [%s] failed!", AW88395_ACF_FILE);
+		return ret;
+	}
+
+	dev_info(aw88395->aw_pa->dev, "loaded %s - size: %zu\n",
+			AW88395_ACF_FILE, cont ? cont->size : 0);
+
+	aw_cfg = devm_kzalloc_flex(aw88395->aw_pa->dev, *aw_cfg, data,
+				   cont->size);
+	if (!aw_cfg)
+		return -ENOMEM;
+
+	aw_cfg->len = (int)cont->size;
+	memcpy(aw_cfg->data, cont->data, cont->size);
+
+	aw88395->aw_cfg = aw_cfg;
+
+	ret = aw_fw_validate(aw88395->aw_pa, aw88395->aw_cfg);
+	if (ret < 0) {
+		dev_err(aw88395->aw_pa->dev, "Load [%s] failed ....!", AW88395_ACF_FILE);
+		return ret;
+	}
+
+	dev_dbg(aw88395->aw_pa->dev, "%s : bin load success\n", __func__);
+
+	scoped_guard(mutex, &aw88395->lock) {
+		/* aw device init */
+		ret = aw88395_dev_init(aw88395->aw_pa, aw88395->aw_cfg);
+		if (ret < 0)
+			dev_err(aw88395->aw_pa->dev, "dev init failed");
+	}
+
+	return ret;
+}
+
+static int aw88395_i2c_probe(struct i2c_client *i2c)
+{
+	struct aw88395 *aw88395;
+	int ret;
+
+	if (!i2c_check_functionality(i2c->adapter, I2C_FUNC_I2C)) {
+		dev_err(&i2c->dev, "check_functionality failed");
+		return -EIO;
+	}
+
+	aw88395 = aw88395_malloc_init(i2c);
+	if (!aw88395) {
+		dev_err(&i2c->dev, "malloc aw88395 failed");
+		return -ENOMEM;
+	}
+	i2c_set_clientdata(i2c, aw88395);
+
+	aw88395->reset_gpio = devm_gpiod_get_optional(&i2c->dev, "reset", GPIOD_OUT_LOW);
+	if (IS_ERR(aw88395->reset_gpio)) {
+		return dev_err_probe(&i2c->dev, PTR_ERR(aw88395->reset_gpio),
+				"failed to get reset gpio\n");
+	}
+	/* hardware reset */
+	aw88395_hw_reset(aw88395);
+
+	aw88395->regmap = devm_regmap_init_i2c(i2c, &aw88395_remap_config);
+	if (IS_ERR(aw88395->regmap)) {
+		ret = PTR_ERR(aw88395->regmap);
+		dev_err(&i2c->dev, "Failed to init regmap: %d\n", ret);
+		return ret;
+	}
+
+	/* aw pa init */
+	ret = aw88395_init(&aw88395->aw_pa, i2c, aw88395->regmap);
+	if (ret < 0)
+		return ret;
+
+	ret = aw88395_request_firmware_file(aw88395);
+	if (ret < 0) {
+		dev_err(&i2c->dev, "%s failed\n", __func__);
+		return ret;
+	}
+
+	ret = devm_snd_soc_register_component(&i2c->dev,
+			&soc_codec_dev_aw88395,
+			aw88395_dai, ARRAY_SIZE(aw88395_dai));
+	if (ret < 0) {
+		dev_err(&i2c->dev, "failed to register aw88395: %d", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static const struct i2c_device_id aw88395_i2c_id[] = {
+	{ .name = AW88395_I2C_NAME },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, aw88395_i2c_id);
+
+static struct i2c_driver aw88395_i2c_driver = {
+	.driver = {
+		.name = AW88395_I2C_NAME,
+	},
+	.probe = aw88395_i2c_probe,
+	.id_table = aw88395_i2c_id,
+};
+module_i2c_driver(aw88395_i2c_driver);
+
+MODULE_DESCRIPTION("ASoC AW88395 Smart PA Driver");
 MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
 MODULE_IMPORT_NS("SND_SOC_AW_FW_LIB");
-MODULE_LICENSE("GPL v2");
+MODULE_LICENSE("GPL");
diff --git a/sound/soc/codecs/aw88395/aw88395_reg.h b/sound/soc/codecs/aw88395.h
similarity index 79%
rename from sound/soc/codecs/aw88395/aw88395_reg.h
rename to sound/soc/codecs/aw88395.h
index e64f24e97150..4b9529b76815 100644
--- a/sound/soc/codecs/aw88395/aw88395_reg.h
+++ b/sound/soc/codecs/aw88395.h
@@ -1,14 +1,14 @@
-// SPDX-License-Identifier: GPL-2.0-only
-//
-// aw88395_reg.h --  AW88395 chip register file
-//
-// Copyright (c) 2022-2023 AWINIC Technology CO., LTD
-//
-// Author: Bruce zhao <zhaolei@awinic.com>
-//
-
-#ifndef __AW88395_REG_H__
-#define __AW88395_REG_H__
+/* SPDX-License-Identifier: GPL-2.0-only
+ *
+ * aw88395.h -- ALSA SoC AW88395 codec support
+ *
+ * Copyright (c) 2022-2023 AWINIC Technology CO., LTD
+ *
+ * Author: Bruce zhao <zhaolei@awinic.com>
+ */
+
+#ifndef __AW88395_H__
+#define __AW88395_H__
 
 #define AW88395_ID_REG			(0x00)
 #define AW88395_SYSST_REG		(0x01)
@@ -47,7 +47,7 @@
 #define AW88395_TESTOUT_REG		(0x39)
 #define AW88395_DSPMADD_REG		(0x40)
 #define AW88395_DSPMDAT_REG		(0x41)
-#define AW88395_WDT_REG		(0x42)
+#define AW88395_WDT_REG			(0x42)
 #define AW88395_ACR1_REG		(0x43)
 #define AW88395_ACR2_REG		(0x44)
 #define AW88395_ASR1_REG		(0x45)
@@ -98,7 +98,7 @@ enum aw88395_id {
 	AW88395_CHIP_ID = 0x2049,
 };
 
-#define AW88395_REG_MAX		(0x7D)
+#define AW88395_REG_MAX			(0x7D)
 
 #define AW88395_VOLUME_STEP_DB		(6 * 8)
 
@@ -203,7 +203,7 @@ enum aw88395_id {
 		AW88395_NOCLKI_INTERRUPT | \
 		AW88395_PLLI_INTERRUPT)
 
-#define AW88395_HMUTE_START_BIT	(8)
+#define AW88395_HMUTE_START_BIT		(8)
 #define AW88395_HMUTE_BITS_LEN		(1)
 #define AW88395_HMUTE_MASK		\
 	(~(((1<<AW88395_HMUTE_BITS_LEN)-1) << AW88395_HMUTE_START_BIT))
@@ -225,7 +225,7 @@ enum aw88395_id {
 #define AW88395_RCV_MODE_RECEIVER_VALUE	\
 	(AW88395_RCV_MODE_RECEIVER << AW88395_RCV_MODE_START_BIT)
 
-#define AW88395_DSPBY_START_BIT	(2)
+#define AW88395_DSPBY_START_BIT		(2)
 #define AW88395_DSPBY_BITS_LEN		(1)
 #define AW88395_DSPBY_MASK		\
 	(~(((1<<AW88395_DSPBY_BITS_LEN)-1) << AW88395_DSPBY_START_BIT))
@@ -238,7 +238,7 @@ enum aw88395_id {
 #define AW88395_DSPBY_BYPASS_VALUE	\
 	(AW88395_DSPBY_BYPASS << AW88395_DSPBY_START_BIT)
 
-#define AW88395_AMPPD_START_BIT	(1)
+#define AW88395_AMPPD_START_BIT		(1)
 #define AW88395_AMPPD_BITS_LEN		(1)
 #define AW88395_AMPPD_MASK		\
 	(~(((1<<AW88395_AMPPD_BITS_LEN)-1) << AW88395_AMPPD_START_BIT))
@@ -260,7 +260,7 @@ enum aw88395_id {
 #define AW88395_PWDN_WORKING_VALUE	\
 	(AW88395_PWDN_WORKING << AW88395_PWDN_START_BIT)
 
-#define AW88395_PWDN_POWER_DOWN	(1)
+#define AW88395_PWDN_POWER_DOWN		(1)
 #define AW88395_PWDN_POWER_DOWN_VALUE	\
 	(AW88395_PWDN_POWER_DOWN << AW88395_PWDN_START_BIT)
 
@@ -280,7 +280,7 @@ enum aw88395_id {
 #define AW88395_I2STXEN_MASK		\
 	(~(((1<<AW88395_I2STXEN_BITS_LEN)-1) << AW88395_I2STXEN_START_BIT))
 
-#define AW88395_I2STXEN_DISABLE	(0)
+#define AW88395_I2STXEN_DISABLE		(0)
 #define AW88395_I2STXEN_DISABLE_VALUE	\
 	(AW88395_I2STXEN_DISABLE << AW88395_I2STXEN_START_BIT)
 
@@ -301,7 +301,7 @@ enum aw88395_id {
 #define AW88395_AGC_DSP_CTL_ENABLE_VALUE	\
 	(AW88395_AGC_DSP_CTL_ENABLE << AW88395_AGC_DSP_CTL_START_BIT)
 
-#define AW88395_VDSEL_START_BIT	(0)
+#define AW88395_VDSEL_START_BIT		(0)
 #define AW88395_VDSEL_BITS_LEN		(1)
 #define AW88395_VDSEL_MASK		\
 	(~(((1<<AW88395_VDSEL_BITS_LEN)-1) << AW88395_VDSEL_START_BIT))
@@ -324,7 +324,7 @@ enum aw88395_id {
 #define AW88395_CCO_MUX_MASK		\
 	(~(((1<<AW88395_CCO_MUX_BITS_LEN)-1) << AW88395_CCO_MUX_START_BIT))
 
-#define AW88395_CCO_MUX_DIVIDED	(0)
+#define AW88395_CCO_MUX_DIVIDED		(0)
 #define AW88395_CCO_MUX_DIVIDED_VALUE	\
 	(AW88395_CCO_MUX_DIVIDED << AW88395_CCO_MUX_START_BIT)
 
@@ -348,7 +348,7 @@ enum aw88395_id {
 #define AW88395_EF_ISN_GESLP_SIGN_MASK	(~(1 << 9))
 #define AW88395_EF_ISN_GESLP_SIGN_NEG	(0xfe00)
 
-#define AW88395_CABL_BASE_VALUE	(1000)
+#define AW88395_CABL_BASE_VALUE		(1000)
 #define AW88395_ICABLK_FACTOR		(1)
 #define AW88395_VCABLK_FACTOR		(1)
 #define AW88395_VCAL_FACTOR		(1 << 12)
@@ -380,4 +380,118 @@ enum aw88395_id {
 #define AW88395_DSP_REG_CRC_ADDR	(0x9F42)
 #define AW88395_DSP_CALI_F0_DELAY	(0x9CFD)
 
-#endif
+#define AW88395_DEV_DEFAULT_CH		(0)
+#define AW88395_DEV_DSP_CHECK_MAX	(5)
+#define AW88395_DSP_I2C_WRITES
+#define AW88395_MAX_RAM_WRITE_BYTE_SIZE	(128)
+#define AW88395_DSP_ODD_NUM_BIT_TEST	(0x5555)
+#define AW88395_DSP_EVEN_NUM_BIT_TEST	(0xAAAA)
+#define AW88395_DSP_ST_CHECK_MAX	(2)
+#define AW88395_FADE_IN_OUT_DEFAULT	(0)
+#define AW88395_CALI_RE_MAX		(15000)
+#define AW88395_CALI_RE_MIN		(4000)
+#define AW88395_CALI_DELAY_CACL(value)	((value * 32) / 48)
+
+#define AW88395_DSP_RE_TO_SHOW_RE(re, shift)	(((re) * (1000)) >> (shift))
+#define AW88395_SHOW_RE_TO_DSP_RE(re, shift)	(((re) << shift) / (1000))
+
+#define AW88395_ACF_FILE		"aw88395_acf.bin"
+#define AW88395_DEV_SYSST_CHECK_MAX	(10)
+#define AW88395_FW_CHECK_PART		(10)
+
+#define AW88395_CHIP_ID_REG		(0x00)
+#define AW88395_START_RETRIES		(5)
+#define AW88395_START_WORK_DELAY_MS	(0)
+
+#define AW88395_I2C_NAME		"aw88395"
+
+#define AW88395_RATES			\
+		(SNDRV_PCM_RATE_8000_48000 | \
+		SNDRV_PCM_RATE_96000)
+#define AW88395_FORMATS			\
+		(SNDRV_PCM_FMTBIT_S16_LE | \
+		SNDRV_PCM_FMTBIT_S24_LE | \
+		SNDRV_PCM_FMTBIT_S32_LE)
+
+#define FADE_TIME_MAX			100000
+#define FADE_TIME_MIN			0
+
+#define AW88395_PROFILE_EXT(xname, profile_info, profile_get, profile_set) \
+{ \
+	.iface = SNDRV_CTL_ELEM_IFACE_MIXER, \
+	.name = xname, \
+	.info = profile_info, \
+	.get = profile_get, \
+	.put = profile_set, \
+}
+
+enum {
+	AW88395_DEV_VDSEL_DAC = 0,
+	AW88395_DEV_VDSEL_VSENSE = 1,
+};
+
+enum {
+	AW88395_DSP_CRC_NA = 0,
+	AW88395_DSP_CRC_OK = 1,
+};
+
+enum {
+	AW88395_DSP_FW_UPDATE_OFF = 0,
+	AW88395_DSP_FW_UPDATE_ON = 1,
+};
+
+enum {
+	AW88395_FORCE_UPDATE_OFF = 0,
+	AW88395_FORCE_UPDATE_ON = 1,
+};
+
+enum {
+	AW88395_1000_US = 1000,
+	AW88395_2000_US = 2000,
+	AW88395_3000_US = 3000,
+	AW88395_4000_US = 4000,
+	AW88395_5000_US = 5000,
+	AW88395_10000_US = 10000,
+	AW88395_100000_US = 100000,
+};
+
+enum AW88395_DEV_STATUS {
+	AW88395_DEV_PW_OFF = 0,
+	AW88395_DEV_PW_ON,
+};
+
+enum AW88395_DEV_MEMCLK {
+	AW88395_DEV_MEMCLK_OSC = 0,
+	AW88395_DEV_MEMCLK_PLL = 1,
+};
+
+enum AW88395_DEV_DSP_CFG {
+	AW88395_DEV_DSP_WORK = 0,
+	AW88395_DEV_DSP_BYPASS = 1,
+};
+
+enum {
+	AW88395_NOT_RCV_MODE = 0,
+	AW88395_RCV_MODE = 1,
+};
+
+enum {
+	AW88395_SYNC_START = 0,
+	AW88395_ASYNC_START,
+};
+
+enum {
+	AW88395_STREAM_CLOSE = 0,
+	AW88395_STREAM_OPEN,
+};
+
+struct aw88395 {
+	struct aw_device *aw_pa;
+	struct mutex lock;
+	struct gpio_desc *reset_gpio;
+	struct delayed_work start_work;
+	struct regmap *regmap;
+	struct aw_container *aw_cfg;
+};
+
+#endif /* __AW88395_H__ */
diff --git a/sound/soc/codecs/aw88395/aw88395.c b/sound/soc/codecs/aw88395/aw88395.c
deleted file mode 100644
index b0a10ce0600e..000000000000
--- a/sound/soc/codecs/aw88395/aw88395.c
+++ /dev/null
@@ -1,575 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-//
-// aw88395.c --  ALSA SoC AW88395 codec support
-//
-// Copyright (c) 2022-2023 AWINIC Technology CO., LTD
-//
-// Author: Bruce zhao <zhaolei@awinic.com>
-// Author: Weidong Wang <wangweidong.a@awinic.com>
-//
-
-#include <linux/cleanup.h>
-#include <linux/gpio/consumer.h>
-#include <linux/i2c.h>
-#include <linux/firmware.h>
-#include <linux/regmap.h>
-#include <sound/soc.h>
-#include "../aw-amp-lib.h"
-#include "../aw-fw-lib.h"
-#include "aw88395.h"
-#include "aw88395_device.h"
-#include "aw88395_reg.h"
-
-static const struct regmap_config aw88395_remap_config = {
-	.val_bits = 16,
-	.reg_bits = 8,
-	.max_register = AW88395_REG_MAX - 1,
-	.reg_format_endian = REGMAP_ENDIAN_LITTLE,
-	.val_format_endian = REGMAP_ENDIAN_BIG,
-};
-
-static void aw88395_start_pa(struct aw88395 *aw88395)
-{
-	int ret, i;
-
-	for (i = 0; i < AW88395_START_RETRIES; i++) {
-		ret = aw88395_dev_start(aw88395->aw_pa);
-		if (ret) {
-			dev_err(aw88395->aw_pa->dev, "aw88395 device start failed. retry = %d", i);
-			ret = aw88395_dev_fw_update(aw88395->aw_pa, AW88395_DSP_FW_UPDATE_ON, true);
-			if (ret < 0) {
-				dev_err(aw88395->aw_pa->dev, "fw update failed");
-				continue;
-			}
-		} else {
-			dev_info(aw88395->aw_pa->dev, "start success\n");
-			break;
-		}
-	}
-}
-
-static void aw88395_startup_work(struct work_struct *work)
-{
-	struct aw88395 *aw88395 =
-		container_of(work, struct aw88395, start_work.work);
-
-	guard(mutex)(&aw88395->lock);
-	aw88395_start_pa(aw88395);
-}
-
-static void aw88395_start(struct aw88395 *aw88395, bool sync_start)
-{
-	int ret;
-
-	if (aw88395->aw_pa->fw_status != AW_DEV_FW_OK)
-		return;
-
-	if (aw88395->aw_pa->status == AW88395_DEV_PW_ON)
-		return;
-
-	ret = aw88395_dev_fw_update(aw88395->aw_pa, AW88395_DSP_FW_UPDATE_OFF, true);
-	if (ret < 0) {
-		dev_err(aw88395->aw_pa->dev, "fw update failed.");
-		return;
-	}
-
-	if (sync_start == AW88395_SYNC_START)
-		aw88395_start_pa(aw88395);
-	else
-		queue_delayed_work(system_dfl_wq,
-			&aw88395->start_work,
-			AW88395_START_WORK_DELAY_MS);
-}
-
-static struct snd_soc_dai_driver aw88395_dai[] = {
-	{
-		.name = "aw88395-aif",
-		.id = 1,
-		.playback = {
-			.stream_name = "Speaker_Playback",
-			.channels_min = 1,
-			.channels_max = 2,
-			.rates = AW88395_RATES,
-			.formats = AW88395_FORMATS,
-		},
-		.capture = {
-			.stream_name = "Speaker_Capture",
-			.channels_min = 1,
-			.channels_max = 2,
-			.rates = AW88395_RATES,
-			.formats = AW88395_FORMATS,
-		},
-	},
-};
-
-static int aw88395_get_fade_in_time(struct snd_kcontrol *kcontrol,
-	struct snd_ctl_elem_value *ucontrol)
-{
-	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(component);
-	struct aw_device *aw_dev = aw88395->aw_pa;
-
-	ucontrol->value.integer.value[0] = aw_dev->fade_in_time;
-
-	return 0;
-}
-
-static int aw88395_set_fade_in_time(struct snd_kcontrol *kcontrol,
-	struct snd_ctl_elem_value *ucontrol)
-{
-	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(component);
-	struct soc_mixer_control *mc =
-		(struct soc_mixer_control *)kcontrol->private_value;
-	struct aw_device *aw_dev = aw88395->aw_pa;
-	int time;
-
-	time = ucontrol->value.integer.value[0];
-
-	if (time < mc->min || time > mc->max)
-		return -EINVAL;
-
-	if (time != aw_dev->fade_in_time) {
-		aw_dev->fade_in_time = time;
-		return 1;
-	}
-
-	return 0;
-}
-
-static int aw88395_get_fade_out_time(struct snd_kcontrol *kcontrol,
-	struct snd_ctl_elem_value *ucontrol)
-{
-	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(component);
-	struct aw_device *aw_dev = aw88395->aw_pa;
-
-	ucontrol->value.integer.value[0] = aw_dev->fade_out_time;
-
-	return 0;
-}
-
-static int aw88395_set_fade_out_time(struct snd_kcontrol *kcontrol,
-	struct snd_ctl_elem_value *ucontrol)
-{
-	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(component);
-	struct soc_mixer_control *mc =
-		(struct soc_mixer_control *)kcontrol->private_value;
-	struct aw_device *aw_dev = aw88395->aw_pa;
-	int time;
-
-	time = ucontrol->value.integer.value[0];
-	if (time < mc->min || time > mc->max)
-		return -EINVAL;
-
-	if (time != aw_dev->fade_out_time) {
-		aw_dev->fade_out_time = time;
-		return 1;
-	}
-
-	return 0;
-}
-
-static int aw88395_profile_info(struct snd_kcontrol *kcontrol,
-			 struct snd_ctl_elem_info *uinfo)
-{
-	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
-	char *prof_name;
-	int count, ret;
-
-	uinfo->type = SNDRV_CTL_ELEM_TYPE_ENUMERATED;
-	uinfo->count = 1;
-
-	count = aw88395_dev_get_profile_count(aw88395->aw_pa);
-	if (count <= 0) {
-		uinfo->value.enumerated.items = 0;
-		return 0;
-	}
-
-	uinfo->value.enumerated.items = count;
-
-	if (uinfo->value.enumerated.item >= count)
-		uinfo->value.enumerated.item = count - 1;
-
-	count = uinfo->value.enumerated.item;
-
-	ret = aw88395_dev_get_prof_name(aw88395->aw_pa, count, &prof_name);
-	if (ret) {
-		strscpy(uinfo->value.enumerated.name, "null");
-		return 0;
-	}
-
-	strscpy(uinfo->value.enumerated.name, prof_name);
-
-	return 0;
-}
-
-static int aw88395_profile_get(struct snd_kcontrol *kcontrol,
-			struct snd_ctl_elem_value *ucontrol)
-{
-	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
-
-	ucontrol->value.integer.value[0] = aw88395_dev_get_profile_index(aw88395->aw_pa);
-
-	return 0;
-}
-
-static int aw88395_profile_set(struct snd_kcontrol *kcontrol,
-		struct snd_ctl_elem_value *ucontrol)
-{
-	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
-	int ret;
-
-	/* pa stop or stopping just set profile */
-	guard(mutex)(&aw88395->lock);
-	ret = aw88395_dev_set_profile_index(aw88395->aw_pa, ucontrol->value.integer.value[0]);
-	if (ret < 0) {
-		dev_dbg(codec->dev, "profile index does not change");
-		return 0;
-	}
-
-	if (aw88395->aw_pa->status) {
-		aw88395_dev_stop(aw88395->aw_pa);
-		aw88395_start(aw88395, AW88395_SYNC_START);
-	}
-
-	return 1;
-}
-
-static int aw88395_volume_get(struct snd_kcontrol *kcontrol,
-				struct snd_ctl_elem_value *ucontrol)
-{
-	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
-	struct aw_volume_desc *vol_desc = &aw88395->aw_pa->volume_desc;
-
-	ucontrol->value.integer.value[0] = vol_desc->ctl_volume;
-
-	return 0;
-}
-
-static int aw88395_volume_set(struct snd_kcontrol *kcontrol,
-				struct snd_ctl_elem_value *ucontrol)
-{
-	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
-	struct aw_volume_desc *vol_desc = &aw88395->aw_pa->volume_desc;
-	struct soc_mixer_control *mc =
-		(struct soc_mixer_control *)kcontrol->private_value;
-	int value;
-
-	value = ucontrol->value.integer.value[0];
-	if (value < mc->min || value > mc->max)
-		return -EINVAL;
-
-	if (vol_desc->ctl_volume != value) {
-		vol_desc->ctl_volume = value;
-		aw88395_dev_set_volume(aw88395->aw_pa, vol_desc->ctl_volume);
-
-		return 1;
-	}
-
-	return 0;
-}
-
-static int aw88395_get_fade_step(struct snd_kcontrol *kcontrol,
-				struct snd_ctl_elem_value *ucontrol)
-{
-	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
-
-	ucontrol->value.integer.value[0] = aw88395->aw_pa->fade_step;
-
-	return 0;
-}
-
-static int aw88395_set_fade_step(struct snd_kcontrol *kcontrol,
-				struct snd_ctl_elem_value *ucontrol)
-{
-	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
-	struct soc_mixer_control *mc =
-		(struct soc_mixer_control *)kcontrol->private_value;
-	int value;
-
-	value = ucontrol->value.integer.value[0];
-	if (value < mc->min || value > mc->max)
-		return -EINVAL;
-
-	if (aw88395->aw_pa->fade_step != value) {
-		aw88395->aw_pa->fade_step = value;
-		return 1;
-	}
-
-	return 0;
-}
-
-static int aw88395_re_get(struct snd_kcontrol *kcontrol,
-				struct snd_ctl_elem_value *ucontrol)
-{
-	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
-	struct aw_device *aw_dev = aw88395->aw_pa;
-
-	ucontrol->value.integer.value[0] = aw_dev->cali_desc.cali_re;
-
-	return 0;
-}
-
-static int aw88395_re_set(struct snd_kcontrol *kcontrol,
-				struct snd_ctl_elem_value *ucontrol)
-{
-	struct snd_soc_component *codec = snd_kcontrol_chip(kcontrol);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(codec);
-	struct soc_mixer_control *mc =
-		(struct soc_mixer_control *)kcontrol->private_value;
-	struct aw_device *aw_dev = aw88395->aw_pa;
-	int value;
-
-	value = ucontrol->value.integer.value[0];
-	if (value < mc->min || value > mc->max)
-		return -EINVAL;
-
-	if (aw_dev->cali_desc.cali_re != value) {
-		aw_dev->cali_desc.cali_re = value;
-		return 1;
-	}
-
-	return 0;
-}
-
-static const struct snd_kcontrol_new aw88395_controls[] = {
-	SOC_SINGLE_EXT("PCM Playback Volume", AW88395_SYSCTRL2_REG,
-		6, AW88395_MUTE_VOL, 0, aw88395_volume_get,
-		aw88395_volume_set),
-	SOC_SINGLE_EXT("Fade Step", 0, 0, AW88395_MUTE_VOL, 0,
-		aw88395_get_fade_step, aw88395_set_fade_step),
-	SOC_SINGLE_EXT("Volume Ramp Up Step", 0, 0, FADE_TIME_MAX, FADE_TIME_MIN,
-		aw88395_get_fade_in_time, aw88395_set_fade_in_time),
-	SOC_SINGLE_EXT("Volume Ramp Down Step", 0, 0, FADE_TIME_MAX, FADE_TIME_MIN,
-		aw88395_get_fade_out_time, aw88395_set_fade_out_time),
-	SOC_SINGLE_EXT("Calib", 0, 0, AW88395_CALI_RE_MAX, 0,
-		aw88395_re_get, aw88395_re_set),
-	AW88395_PROFILE_EXT("Profile Set", aw88395_profile_info,
-		aw88395_profile_get, aw88395_profile_set),
-};
-
-static int aw88395_playback_event(struct snd_soc_dapm_widget *w,
-				struct snd_kcontrol *k, int event)
-{
-	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(component);
-
-	guard(mutex)(&aw88395->lock);
-	switch (event) {
-	case SND_SOC_DAPM_PRE_PMU:
-		aw88395_start(aw88395, AW88395_ASYNC_START);
-		break;
-	case SND_SOC_DAPM_POST_PMD:
-		aw88395_dev_stop(aw88395->aw_pa);
-		break;
-	default:
-		break;
-	}
-
-	return 0;
-}
-
-static const struct snd_soc_dapm_widget aw88395_dapm_widgets[] = {
-	 /* playback */
-	SND_SOC_DAPM_AIF_IN_E("AIF_RX", "Speaker_Playback", 0, 0, 0, 0,
-					aw88395_playback_event,
-					SND_SOC_DAPM_PRE_PMU | SND_SOC_DAPM_POST_PMD),
-	SND_SOC_DAPM_OUTPUT("DAC Output"),
-
-	/* capture */
-	SND_SOC_DAPM_AIF_OUT("AIF_TX", "Speaker_Capture", 0, SND_SOC_NOPM, 0, 0),
-	SND_SOC_DAPM_INPUT("ADC Input"),
-};
-
-static const struct snd_soc_dapm_route aw88395_audio_map[] = {
-	{"DAC Output", NULL, "AIF_RX"},
-	{"AIF_TX", NULL, "ADC Input"},
-};
-
-static int aw88395_codec_probe(struct snd_soc_component *component)
-{
-	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(component);
-	int ret;
-
-	INIT_DELAYED_WORK(&aw88395->start_work, aw88395_startup_work);
-
-	/* add widgets */
-	ret = snd_soc_dapm_new_controls(dapm, aw88395_dapm_widgets,
-							ARRAY_SIZE(aw88395_dapm_widgets));
-	if (ret < 0)
-		return ret;
-
-	/* add route */
-	ret = snd_soc_dapm_add_routes(dapm, aw88395_audio_map,
-							ARRAY_SIZE(aw88395_audio_map));
-	if (ret < 0)
-		return ret;
-
-	ret = snd_soc_add_component_controls(component, aw88395_controls,
-							ARRAY_SIZE(aw88395_controls));
-
-	return ret;
-}
-
-static void aw88395_codec_remove(struct snd_soc_component *aw_codec)
-{
-	struct aw88395 *aw88395 = snd_soc_component_get_drvdata(aw_codec);
-
-	cancel_delayed_work_sync(&aw88395->start_work);
-}
-
-static const struct snd_soc_component_driver soc_codec_dev_aw88395 = {
-	.probe = aw88395_codec_probe,
-	.remove = aw88395_codec_remove,
-};
-
-static struct aw88395 *aw88395_malloc_init(struct i2c_client *i2c)
-{
-	struct aw88395 *aw88395 = devm_kzalloc_obj(&i2c->dev, struct aw88395);
-	if (!aw88395)
-		return NULL;
-
-	mutex_init(&aw88395->lock);
-
-	return aw88395;
-}
-
-static void aw88395_hw_reset(struct aw88395 *aw88395)
-{
-	if (aw88395->reset_gpio) {
-		gpiod_set_value_cansleep(aw88395->reset_gpio, 0);
-		usleep_range(AW88395_1000_US, AW88395_1000_US + 10);
-		gpiod_set_value_cansleep(aw88395->reset_gpio, 1);
-		usleep_range(AW88395_1000_US, AW88395_1000_US + 10);
-	}
-}
-
-static int aw88395_request_firmware_file(struct aw88395 *aw88395)
-{
-	const struct firmware *cont __free(firmware) = NULL;
-	struct aw_container *aw_cfg;
-	int ret;
-
-	aw88395->aw_pa->fw_status = AW_DEV_FW_FAILED;
-
-	ret = request_firmware(&cont, AW88395_ACF_FILE, aw88395->aw_pa->dev);
-	if ((ret < 0) || (!cont)) {
-		dev_err(aw88395->aw_pa->dev, "load [%s] failed!", AW88395_ACF_FILE);
-		return ret;
-	}
-
-	dev_info(aw88395->aw_pa->dev, "loaded %s - size: %zu\n",
-			AW88395_ACF_FILE, cont ? cont->size : 0);
-
-	aw_cfg = devm_kzalloc_flex(aw88395->aw_pa->dev, *aw_cfg, data,
-				   cont->size);
-	if (!aw_cfg)
-		return -ENOMEM;
-
-	aw_cfg->len = (int)cont->size;
-	memcpy(aw_cfg->data, cont->data, cont->size);
-
-	aw88395->aw_cfg = aw_cfg;
-
-	ret = aw_fw_validate(aw88395->aw_pa, aw88395->aw_cfg);
-	if (ret < 0) {
-		dev_err(aw88395->aw_pa->dev, "Load [%s] failed ....!", AW88395_ACF_FILE);
-		return ret;
-	}
-
-	dev_dbg(aw88395->aw_pa->dev, "%s : bin load success\n", __func__);
-
-	scoped_guard(mutex, &aw88395->lock) {
-		/* aw device init */
-		ret = aw88395_dev_init(aw88395->aw_pa, aw88395->aw_cfg);
-		if (ret < 0)
-			dev_err(aw88395->aw_pa->dev, "dev init failed");
-	}
-
-	return ret;
-}
-
-static int aw88395_i2c_probe(struct i2c_client *i2c)
-{
-	struct aw88395 *aw88395;
-	int ret;
-
-	if (!i2c_check_functionality(i2c->adapter, I2C_FUNC_I2C)) {
-		dev_err(&i2c->dev, "check_functionality failed");
-		return -EIO;
-	}
-
-	aw88395 = aw88395_malloc_init(i2c);
-	if (!aw88395) {
-		dev_err(&i2c->dev, "malloc aw88395 failed");
-		return -ENOMEM;
-	}
-	i2c_set_clientdata(i2c, aw88395);
-
-	aw88395->reset_gpio = devm_gpiod_get_optional(&i2c->dev, "reset", GPIOD_OUT_LOW);
-	if (IS_ERR(aw88395->reset_gpio)) {
-		return dev_err_probe(&i2c->dev, PTR_ERR(aw88395->reset_gpio),
-				"failed to get reset gpio\n");
-	}
-	/* hardware reset */
-	aw88395_hw_reset(aw88395);
-
-	aw88395->regmap = devm_regmap_init_i2c(i2c, &aw88395_remap_config);
-	if (IS_ERR(aw88395->regmap)) {
-		ret = PTR_ERR(aw88395->regmap);
-		dev_err(&i2c->dev, "Failed to init regmap: %d\n", ret);
-		return ret;
-	}
-
-	/* aw pa init */
-	ret = aw88395_init(&aw88395->aw_pa, i2c, aw88395->regmap);
-	if (ret < 0)
-		return ret;
-
-	ret = aw88395_request_firmware_file(aw88395);
-	if (ret < 0) {
-		dev_err(&i2c->dev, "%s failed\n", __func__);
-		return ret;
-	}
-
-	ret = devm_snd_soc_register_component(&i2c->dev,
-			&soc_codec_dev_aw88395,
-			aw88395_dai, ARRAY_SIZE(aw88395_dai));
-	if (ret < 0) {
-		dev_err(&i2c->dev, "failed to register aw88395: %d", ret);
-		return ret;
-	}
-
-	return 0;
-}
-
-static const struct i2c_device_id aw88395_i2c_id[] = {
-	{ .name = AW88395_I2C_NAME },
-	{ }
-};
-MODULE_DEVICE_TABLE(i2c, aw88395_i2c_id);
-
-static struct i2c_driver aw88395_i2c_driver = {
-	.driver = {
-		.name = AW88395_I2C_NAME,
-	},
-	.probe = aw88395_i2c_probe,
-	.id_table = aw88395_i2c_id,
-};
-module_i2c_driver(aw88395_i2c_driver);
-
-MODULE_DESCRIPTION("ASoC AW88395 Smart PA Driver");
-MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
-MODULE_IMPORT_NS("SND_SOC_AW_FW_LIB");
-MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88395/aw88395.h b/sound/soc/codecs/aw88395/aw88395.h
deleted file mode 100644
index c6df2d5a1e58..000000000000
--- a/sound/soc/codecs/aw88395/aw88395.h
+++ /dev/null
@@ -1,56 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-//
-// aw88395.h --  ALSA SoC AW88395 codec support
-//
-// Copyright (c) 2022-2023 AWINIC Technology CO., LTD
-//
-// Author: Bruce zhao <zhaolei@awinic.com>
-//
-
-#ifndef __AW88395_H__
-#define __AW88395_H__
-
-#define AW88395_CHIP_ID_REG			(0x00)
-#define AW88395_START_RETRIES			(5)
-#define AW88395_START_WORK_DELAY_MS		(0)
-
-#define AW88395_I2C_NAME			"aw88395"
-
-#define AW88395_RATES (SNDRV_PCM_RATE_8000_48000 | \
-			SNDRV_PCM_RATE_96000)
-#define AW88395_FORMATS (SNDRV_PCM_FMTBIT_S16_LE | \
-			SNDRV_PCM_FMTBIT_S24_LE | \
-			SNDRV_PCM_FMTBIT_S32_LE)
-
-#define FADE_TIME_MAX			100000
-#define FADE_TIME_MIN			0
-
-#define AW88395_PROFILE_EXT(xname, profile_info, profile_get, profile_set) \
-{ \
-	.iface = SNDRV_CTL_ELEM_IFACE_MIXER, \
-	.name = xname, \
-	.info = profile_info, \
-	.get = profile_get, \
-	.put = profile_set, \
-}
-
-enum {
-	AW88395_SYNC_START = 0,
-	AW88395_ASYNC_START,
-};
-
-enum {
-	AW88395_STREAM_CLOSE = 0,
-	AW88395_STREAM_OPEN,
-};
-
-struct aw88395 {
-	struct aw_device *aw_pa;
-	struct mutex lock;
-	struct gpio_desc *reset_gpio;
-	struct delayed_work start_work;
-	struct regmap *regmap;
-	struct aw_container *aw_cfg;
-};
-
-#endif
diff --git a/sound/soc/codecs/aw88395/aw88395_device.h b/sound/soc/codecs/aw88395/aw88395_device.h
deleted file mode 100644
index 7a846df02c0b..000000000000
--- a/sound/soc/codecs/aw88395/aw88395_device.h
+++ /dev/null
@@ -1,100 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-//
-// aw88395_device.h --  AW88395 function for ALSA Audio Driver
-//
-// Copyright (c) 2022-2023 AWINIC Technology CO., LTD
-//
-// Author: Bruce zhao <zhaolei@awinic.com>
-//
-
-#ifndef __AW88395_DEVICE_FILE_H__
-#define __AW88395_DEVICE_FILE_H__
-
-#include "aw88395.h"
-#include "../aw-fw-lib.h"
-
-#define AW88395_DEV_DEFAULT_CH				(0)
-#define AW88395_DEV_DSP_CHECK_MAX			(5)
-#define AW88395_DSP_I2C_WRITES
-#define AW88395_MAX_RAM_WRITE_BYTE_SIZE		(128)
-#define AW88395_DSP_ODD_NUM_BIT_TEST			(0x5555)
-#define AW88395_DSP_EVEN_NUM_BIT_TEST			(0xAAAA)
-#define AW88395_DSP_ST_CHECK_MAX			(2)
-#define AW88395_FADE_IN_OUT_DEFAULT			(0)
-#define AW88395_CALI_RE_MAX				(15000)
-#define AW88395_CALI_RE_MIN				(4000)
-#define AW88395_CALI_DELAY_CACL(value)			((value * 32) / 48)
-
-#define AW88395_DSP_RE_TO_SHOW_RE(re, shift)		(((re) * (1000)) >> (shift))
-#define AW88395_SHOW_RE_TO_DSP_RE(re, shift)		(((re) << shift) / (1000))
-
-#define AW88395_ACF_FILE				"aw88395_acf.bin"
-#define AW88395_DEV_SYSST_CHECK_MAX			(10)
-#define AW88395_FW_CHECK_PART		(10)
-
-enum {
-	AW88395_DEV_VDSEL_DAC = 0,
-	AW88395_DEV_VDSEL_VSENSE = 1,
-};
-
-enum {
-	AW88395_DSP_CRC_NA = 0,
-	AW88395_DSP_CRC_OK = 1,
-};
-
-enum {
-	AW88395_DSP_FW_UPDATE_OFF = 0,
-	AW88395_DSP_FW_UPDATE_ON = 1,
-};
-
-enum {
-	AW88395_FORCE_UPDATE_OFF = 0,
-	AW88395_FORCE_UPDATE_ON = 1,
-};
-
-enum {
-	AW88395_1000_US = 1000,
-	AW88395_2000_US = 2000,
-	AW88395_3000_US = 3000,
-	AW88395_4000_US = 4000,
-	AW88395_5000_US = 5000,
-	AW88395_10000_US = 10000,
-	AW88395_100000_US = 100000,
-};
-
-enum AW88395_DEV_STATUS {
-	AW88395_DEV_PW_OFF = 0,
-	AW88395_DEV_PW_ON,
-};
-
-enum AW88395_DEV_MEMCLK {
-	AW88395_DEV_MEMCLK_OSC = 0,
-	AW88395_DEV_MEMCLK_PLL = 1,
-};
-
-enum AW88395_DEV_DSP_CFG {
-	AW88395_DEV_DSP_WORK = 0,
-	AW88395_DEV_DSP_BYPASS = 1,
-};
-
-enum {
-	AW88395_NOT_RCV_MODE = 0,
-	AW88395_RCV_MODE = 1,
-};
-
-int aw88395_init(struct aw_device **aw_dev, struct i2c_client *i2c, struct regmap *regmap);
-int aw88395_dev_init(struct aw_device *aw_dev, struct aw_container *aw_cfg);
-int aw88395_dev_start(struct aw_device *aw_dev);
-int aw88395_dev_stop(struct aw_device *aw_dev);
-int aw88395_dev_fw_update(struct aw_device *aw_dev, bool up_dsp_fw_en, bool force_up_en);
-
-void aw88395_dev_set_volume(struct aw_device *aw_dev, unsigned short set_vol);
-int aw88395_dev_get_prof_data(struct aw_device *aw_dev, int index,
-			struct aw_prof_desc **prof_desc);
-int aw88395_dev_get_prof_name(struct aw_device *aw_dev, int index, char **prof_name);
-int aw88395_dev_set_profile_index(struct aw_device *aw_dev, int index);
-int aw88395_dev_get_profile_index(struct aw_device *aw_dev);
-int aw88395_dev_get_profile_count(struct aw_device *aw_dev);
-void aw88395_dev_mute(struct aw_device *aw_dev, bool is_mute);
-
-#endif
-- 
2.98.0

