Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590112;
	b=S1WKRxKp/EpUkCt7+Zu1OPypu45SKxjJ7oTK6AjNzLqDyOwu7ntdLPlBDf8JMQwq2IS8
	 KpSJ5cl5TCZzoCJAibCrptU6sxRBaWdX1rErd2MpSR+u/2F0Ky1zYu9x1v8elNReiAXfU
	 oJxekQULsaSfNtVCJv1qDuMun0nXLbfK0UhfgIPZDLIQJoeaP7liefyFNcAkfYXl6LgmG
	 hqxqWABYDIJ0VlYjYfXWZrwsIXZgHhDCUbbamcXKCWidZ0Ybd5Lo5rURQ8mMPbxzmdxsj
	 ZE/JQQP332tbycmyTfkuHrvqWaVucLmkGyjuyCR+HXYByo/xit4e/1bzCPHL0+E1YWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590112;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aK3RIw6pqzA3nSMjkykLYSod1Haf/4NboBGBw1f+Hww=;
	b=ExpFFFzHvMe/bxLgge4YUlSotDQ7ieCCe/BiOZDOI4UpJLY6HunzkCNfpu4zoZy1Z7Dx
	 6w1qyX2m13CLXiNFawvIluz5KpJCY9FO1WH0z/k2UaU1xrsNbYZvSgmSlmTVGegfuUePR
	 NkxT/+knoiCuW9dAB7Fw2uw1doZVUxVbqO1vRTVJTYe7/84GzHSe+d3KYTWSix7Xd8bHW
	 t0E0ByBgX1f2CvNHjuYGttiVtCTi39eMqjRoq9rWaY2shXNT7Lb4eYdq6pbVBeFmrNVlL
	 BVm57jIiPua/HofTuDMKRiOACYZ9c7/hsY9g1vPK9TG9ha0Ni6dF5UudNELPG734G7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v+vmAhpC;
	arc=none smtp.remote-ip=91.218.175.77
Received: from out-77.mta0.migadu.com (out-77.mta0.migadu.com [91.218.175.77])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB962606A687
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 00:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB962606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v+vmAhpC
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cxJ8/GC7uLqVeblsSUQv8JTM7VE6Ll3TfCnTgUlt5p0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798590108; v=1; x=1799194908;
 b=v+vmAhpCAlMNA59Sl7HMZiwJEtQqZhjRmSNUBER+4UP5MD4NebnPWWy5Zpet++mt7a9S3/rM
 E5R+Spb+eGtGoUs4a/ZlcKhD9SbgseFByK3FEHPbP1Mm/hmdABNE8Nu/yQDtfSwxj+sARlWzXQN
 Fe+mkO5FOeFFvI9qs8bOk6fE=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f2aa6056410efabb;
	Wed, 30 Dec 2026 00:21:48 +0000
X-Mizu-Trace-ID: f2aa6056410efabb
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
Subject: [PATCH 3/5] ASoC: codecs: extract common Awinic base library from aw88395
Date: Wed, 30 Dec 2026 01:21:31 +0100
Message-ID: <20261230002133.21595-4-marco.giunta@linux.dev>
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

Currently, almost all Awinic codecs depend on the aw88395 driver for just
a handful of functions and structs. However, this dependence is arbitrary
and not really necessary; as such, the codebase can be simplified by
introducing a common base library.

Extract it as follows:

* Move the aw_*() functions shared by aw88166, aw88395 and aw88399 and the
  structs used by all Awinic drivers to two new files, aw-amp-lib.{c,h},
  following the cs-amp-lib.c precedent (the aw88395_dev_cfg_load() and
  aw88395_dev_load_acf_check() functions, also shared across the Awinic
  codebase, are moved in the next patch in a separate firmware library).
* Rename the exported aw_dev_dsp_{read,write}() to
  aw_amp_dsp_{read,write}(), so that calls into the library stand out from
  the drivers' own aw_dev_*() functions, and the shared AW88395_*
  constants to AW_*, keeping the DSP register addresses private to
  aw-amp-lib.c.
* Include the new library's header in all Awinic drivers but aw8738 (the
  only Awinic driver that never depended on aw88395 in the first place).
* Introduce a new Kconfig symbol, SND_SOC_AW_AMP_LIB, and select it in
  the drivers' entries. Likewise, introduce a new SND_SOC_AW_AMP_LIB GPL
  namespace, import it in the Awinic drivers, and export to it the aw_*()
  functions now moved to the dedicated library.
* Update the driver header comment and MODULE_DESCRIPTION() metadata from
  their originals in aw88395_device.{c,h} and aw88395_data_type.h to match
  the new aw88395-agnostic file.
* Drop "v2" from the original MODULE_LICENSE("GPL v2") metadata and switch
  to C style for the header comment in aw-amp-lib.h to comply with
  scripts/checkpatch.pl.
* Finally, while we're at it, fix the inconsistent spacing and the sorting
  of the Awinic entries in the Makefile and the Kconfig.

Signed-off-by: Marco Giunta <marco.giunta@linux.dev>
---
 sound/soc/codecs/Kconfig                     |  14 +-
 sound/soc/codecs/Makefile                    |  16 +-
 sound/soc/codecs/aw-amp-lib.c                | 192 +++++++++++++++++
 sound/soc/codecs/aw-amp-lib.h                | 156 ++++++++++++++
 sound/soc/codecs/aw87390.c                   |   8 +-
 sound/soc/codecs/aw88081.c                   |   8 +-
 sound/soc/codecs/aw88166.c                   |  28 +--
 sound/soc/codecs/aw88261.c                   |   8 +-
 sound/soc/codecs/aw88395/aw88395.c           |   2 +
 sound/soc/codecs/aw88395/aw88395.h           |   2 -
 sound/soc/codecs/aw88395/aw88395_data_type.h |  36 +---
 sound/soc/codecs/aw88395/aw88395_device.c    | 214 +++----------------
 sound/soc/codecs/aw88395/aw88395_device.h    | 105 ---------
 sound/soc/codecs/aw88395/aw88395_lib.c       |  74 +++----
 sound/soc/codecs/aw88399-lib.c               |  28 +--
 sound/soc/codecs/aw88399.c                   |  26 +--
 sound/soc/codecs/aw88461.c                   |   6 +-
 17 files changed, 499 insertions(+), 424 deletions(-)
 create mode 100644 sound/soc/codecs/aw-amp-lib.c
 create mode 100644 sound/soc/codecs/aw-amp-lib.h

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index 9060f4a213af..76f23b025be3 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -55,10 +55,10 @@ config SND_SOC_ALL_CODECS
 	imply SND_SOC_AUDIO_IIO_AUX
 	imply SND_SOC_AW8738
 	imply SND_SOC_AW87390
-	imply SND_SOC_AW88395
 	imply SND_SOC_AW88081
 	imply SND_SOC_AW88166
 	imply SND_SOC_AW88261
+	imply SND_SOC_AW88395
 	imply SND_SOC_AW88399
 	imply SND_SOC_AW88461
 	imply SND_SOC_BT_SCO
@@ -665,6 +665,9 @@ config SND_SOC_AUDIO_IIO_AUX
 	  To compile this driver as a module, choose M here: the module
 	  will be called snd-soc-audio-iio-aux.
 
+config SND_SOC_AW_AMP_LIB
+	tristate
+
 config SND_SOC_AW8738
 	tristate "Awinic AW8738 Audio Amplifier"
 	select GPIOLIB
@@ -680,6 +683,7 @@ config SND_SOC_AW88461
 	select REGMAP_I2C
 	select GPIOLIB
 	select FW_LOADER
+	select SND_SOC_AW_AMP_LIB
 	select SND_SOC_AW88395_LIB
 	help
 	  Enable playback through the Awinic AW88461 amplifier, using the
@@ -689,6 +693,7 @@ config SND_SOC_AW88461
 
 config SND_SOC_AW88395_LIB
 	select CRC8
+	select SND_SOC_AW_AMP_LIB
 	tristate
 
 config SND_SOC_AW88395
@@ -697,6 +702,7 @@ config SND_SOC_AW88395
 	select CRC32
 	select REGMAP_I2C
 	select GPIOLIB
+	select SND_SOC_AW_AMP_LIB
 	select SND_SOC_AW88395_LIB
 	help
 	  this option enables support for aw88395 Smart PA.
@@ -709,6 +715,7 @@ config SND_SOC_AW88166
 	depends on I2C
 	select REGMAP_I2C
 	select GPIOLIB
+	select SND_SOC_AW_AMP_LIB
 	select SND_SOC_AW88395_LIB
 	help
 	  This option enables support for aw88166 Smart PA.
@@ -721,6 +728,7 @@ config SND_SOC_AW88261
 	depends on I2C
 	select REGMAP_I2C
 	select GPIOLIB
+	select SND_SOC_AW_AMP_LIB
 	select SND_SOC_AW88395_LIB
 	help
 	  This option enables support for aw88261 Smart PA.
@@ -733,6 +741,7 @@ config SND_SOC_AW88081
 	tristate "Soc Audio for awinic aw88081/aw88083"
 	depends on I2C
 	select REGMAP_I2C
+	select SND_SOC_AW_AMP_LIB
 	select SND_SOC_AW88395_LIB
 	help
 	  This option enables support for aw88081 Smart PA.
@@ -744,6 +753,7 @@ config SND_SOC_AW87390
 	tristate "Soc Audio for awinic aw87390"
 	depends on I2C
 	select REGMAP_I2C
+	select SND_SOC_AW_AMP_LIB
 	select SND_SOC_AW88395_LIB
 	help
 	  The awinic aw87390 is specifically designed to improve
@@ -753,6 +763,7 @@ config SND_SOC_AW87390
 
 config SND_SOC_AW88399_LIB
 	tristate
+	select SND_SOC_AW_AMP_LIB
 	select SND_SOC_AW88395_LIB
 
 config SND_SOC_AW88399
@@ -761,6 +772,7 @@ config SND_SOC_AW88399
 	select CRC8
 	select REGMAP_I2C
 	select GPIOLIB
+	select SND_SOC_AW_AMP_LIB
 	select SND_SOC_AW88395_LIB
 	select SND_SOC_AW88399_LIB
 	help
diff --git a/sound/soc/codecs/Makefile b/sound/soc/codecs/Makefile
index a8a7fd6598c6..41b96ae245d2 100644
--- a/sound/soc/codecs/Makefile
+++ b/sound/soc/codecs/Makefile
@@ -46,16 +46,17 @@ snd-soc-ak5386-y := ak5386.o
 snd-soc-ak5558-y := ak5558.o
 snd-soc-arizona-y := arizona.o arizona-jack.o
 snd-soc-audio-iio-aux-y := audio-iio-aux.o
+snd-soc-aw-amp-lib-y := aw-amp-lib.o
 snd-soc-aw8738-y := aw8738.o
 snd-soc-aw87390-y := aw87390.o
 snd-soc-aw88081-y := aw88081.o
+snd-soc-aw88166-y := aw88166.o
+snd-soc-aw88261-y := aw88261.o
 snd-soc-aw88395-lib-y := aw88395/aw88395_lib.o \
 			aw88395/aw88395_device.o
 snd-soc-aw88395-y := aw88395/aw88395.o
-snd-soc-aw88166-y := aw88166.o
-snd-soc-aw88261-y := aw88261.o
-snd-soc-aw88399-y := aw88399.o
 snd-soc-aw88399-lib-y := aw88399-lib.o
+snd-soc-aw88399-y := aw88399.o
 snd-soc-aw88461-y := aw88461.o
 snd-soc-bd28623-y := bd28623.o
 snd-soc-bt-sco-y := bt-sco.o
@@ -502,15 +503,16 @@ obj-$(CONFIG_SND_SOC_ALC5623)    += snd-soc-alc5623.o
 obj-$(CONFIG_SND_SOC_ALC5632)	+= snd-soc-alc5632.o
 obj-$(CONFIG_SND_SOC_ARIZONA)	+= snd-soc-arizona.o
 obj-$(CONFIG_SND_SOC_AUDIO_IIO_AUX)	+= snd-soc-audio-iio-aux.o
+obj-$(CONFIG_SND_SOC_AW_AMP_LIB)	+= snd-soc-aw-amp-lib.o
 obj-$(CONFIG_SND_SOC_AW8738)	+= snd-soc-aw8738.o
 obj-$(CONFIG_SND_SOC_AW87390)	+= snd-soc-aw87390.o
 obj-$(CONFIG_SND_SOC_AW88081)	+= snd-soc-aw88081.o
+obj-$(CONFIG_SND_SOC_AW88166)	+= snd-soc-aw88166.o
+obj-$(CONFIG_SND_SOC_AW88261)	+= snd-soc-aw88261.o
 obj-$(CONFIG_SND_SOC_AW88395_LIB) += snd-soc-aw88395-lib.o
-obj-$(CONFIG_SND_SOC_AW88395)	+=snd-soc-aw88395.o
-obj-$(CONFIG_SND_SOC_AW88166)	+=snd-soc-aw88166.o
-obj-$(CONFIG_SND_SOC_AW88261)	+=snd-soc-aw88261.o
-obj-$(CONFIG_SND_SOC_AW88399)	+= snd-soc-aw88399.o
+obj-$(CONFIG_SND_SOC_AW88395)	+= snd-soc-aw88395.o
 obj-$(CONFIG_SND_SOC_AW88399_LIB) += snd-soc-aw88399-lib.o
+obj-$(CONFIG_SND_SOC_AW88399)	+= snd-soc-aw88399.o
 obj-$(CONFIG_SND_SOC_AW88461)	+= snd-soc-aw88461.o
 obj-$(CONFIG_SND_SOC_BD28623)	+= snd-soc-bd28623.o
 obj-$(CONFIG_SND_SOC_BT_SCO)	+= snd-soc-bt-sco.o
diff --git a/sound/soc/codecs/aw-amp-lib.c b/sound/soc/codecs/aw-amp-lib.c
new file mode 100644
index 000000000000..f7628979412b
--- /dev/null
+++ b/sound/soc/codecs/aw-amp-lib.c
@@ -0,0 +1,192 @@
+// SPDX-License-Identifier: GPL-2.0-only
+//
+// aw-amp-lib.c -- Common functions for Awinic drivers
+//
+// Copyright (c) 2022-2023 AWINIC Technology CO., LTD
+//
+// Author: Bruce zhao <zhaolei@awinic.com>
+// Author: Ben Yi <yijiangtao@awinic.com>
+//
+
+#include <linux/cleanup.h>
+#include <linux/device.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/regmap.h>
+#include "aw-amp-lib.h"
+
+#define AW_ID_REG			(0x00)
+#define AW_DSPMADD_REG			(0x40)
+#define AW_DSPMDAT_REG			(0x41)
+#define AW_DSP_16_DATA_MASK		(0x0000ffff)
+
+static int aw_dev_dsp_write_16bit(struct aw_device *aw_dev,
+		unsigned short dsp_addr, unsigned int dsp_data)
+{
+	int ret;
+
+	ret = regmap_write(aw_dev->regmap, AW_DSPMADD_REG, dsp_addr);
+	if (ret) {
+		dev_err(aw_dev->dev, "%s write addr error, ret=%d", __func__, ret);
+		return ret;
+	}
+
+	ret = regmap_write(aw_dev->regmap, AW_DSPMDAT_REG, (u16)dsp_data);
+	if (ret) {
+		dev_err(aw_dev->dev, "%s write data error, ret=%d", __func__, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int aw_dev_dsp_write_32bit(struct aw_device *aw_dev,
+		unsigned short dsp_addr, unsigned int dsp_data)
+{
+	u16 temp_data;
+	int ret;
+
+	ret = regmap_write(aw_dev->regmap, AW_DSPMADD_REG, dsp_addr);
+	if (ret) {
+		dev_err(aw_dev->dev, "%s write addr error, ret=%d", __func__, ret);
+		return ret;
+	}
+
+	temp_data = dsp_data & AW_DSP_16_DATA_MASK;
+	ret = regmap_write(aw_dev->regmap, AW_DSPMDAT_REG, (u16)temp_data);
+	if (ret) {
+		dev_err(aw_dev->dev, "%s write datal error, ret=%d", __func__, ret);
+		return ret;
+	}
+
+	temp_data = dsp_data >> 16;
+	ret = regmap_write(aw_dev->regmap, AW_DSPMDAT_REG, (u16)temp_data);
+	if (ret) {
+		dev_err(aw_dev->dev, "%s write datah error, ret=%d", __func__, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+int aw_amp_dsp_write(struct aw_device *aw_dev,
+		unsigned short dsp_addr, unsigned int dsp_data, unsigned char data_type)
+{
+	u32 reg_value;
+	int ret;
+
+	guard(mutex)(&aw_dev->dsp_lock);
+	switch (data_type) {
+	case AW_DSP_16_DATA:
+		ret = aw_dev_dsp_write_16bit(aw_dev, dsp_addr, dsp_data);
+		if (ret)
+			dev_err(aw_dev->dev, "write dsp_addr[0x%x] 16-bit dsp_data[0x%x] failed",
+					(u32)dsp_addr, dsp_data);
+		break;
+	case AW_DSP_32_DATA:
+		ret = aw_dev_dsp_write_32bit(aw_dev, dsp_addr, dsp_data);
+		if (ret)
+			dev_err(aw_dev->dev, "write dsp_addr[0x%x] 32-bit dsp_data[0x%x] failed",
+					(u32)dsp_addr, dsp_data);
+		break;
+	default:
+		dev_err(aw_dev->dev, "data type[%d] unsupported", data_type);
+		ret = -EINVAL;
+		break;
+	}
+
+	/* clear dsp chip select state*/
+	if (regmap_read(aw_dev->regmap, AW_ID_REG, &reg_value))
+		dev_err(aw_dev->dev, "%s fail to clear chip state. Err=%d\n", __func__, ret);
+
+	return ret;
+}
+EXPORT_SYMBOL_NS_GPL(aw_amp_dsp_write, "SND_SOC_AW_AMP_LIB");
+
+static int aw_dev_dsp_read_16bit(struct aw_device *aw_dev,
+		unsigned short dsp_addr, unsigned int *dsp_data)
+{
+	unsigned int temp_data;
+	int ret;
+
+	ret = regmap_write(aw_dev->regmap, AW_DSPMADD_REG, dsp_addr);
+	if (ret) {
+		dev_err(aw_dev->dev, "%s write error, ret=%d", __func__, ret);
+		return ret;
+	}
+
+	ret = regmap_read(aw_dev->regmap, AW_DSPMDAT_REG, &temp_data);
+	if (ret) {
+		dev_err(aw_dev->dev, "%s read error, ret=%d", __func__, ret);
+		return ret;
+	}
+	*dsp_data = temp_data;
+
+	return 0;
+}
+
+static int aw_dev_dsp_read_32bit(struct aw_device *aw_dev,
+		unsigned short dsp_addr, unsigned int *dsp_data)
+{
+	unsigned int temp_data;
+	int ret;
+
+	ret = regmap_write(aw_dev->regmap, AW_DSPMADD_REG, dsp_addr);
+	if (ret) {
+		dev_err(aw_dev->dev, "%s write error, ret=%d", __func__, ret);
+		return ret;
+	}
+
+	ret = regmap_read(aw_dev->regmap, AW_DSPMDAT_REG, &temp_data);
+	if (ret) {
+		dev_err(aw_dev->dev, "%s read error, ret=%d", __func__, ret);
+		return ret;
+	}
+	*dsp_data = temp_data;
+
+	ret = regmap_read(aw_dev->regmap, AW_DSPMDAT_REG, &temp_data);
+	if (ret) {
+		dev_err(aw_dev->dev, "%s read error, ret=%d", __func__, ret);
+		return ret;
+	}
+	*dsp_data |= (temp_data << 16);
+
+	return 0;
+}
+
+int aw_amp_dsp_read(struct aw_device *aw_dev,
+		unsigned short dsp_addr, unsigned int *dsp_data, unsigned char data_type)
+{
+	u32 reg_value;
+	int ret;
+
+	guard(mutex)(&aw_dev->dsp_lock);
+	switch (data_type) {
+	case AW_DSP_16_DATA:
+		ret = aw_dev_dsp_read_16bit(aw_dev, dsp_addr, dsp_data);
+		if (ret)
+			dev_err(aw_dev->dev, "read dsp_addr[0x%x] 16-bit dsp_data[0x%x] failed",
+					(u32)dsp_addr, *dsp_data);
+		break;
+	case AW_DSP_32_DATA:
+		ret = aw_dev_dsp_read_32bit(aw_dev, dsp_addr, dsp_data);
+		if (ret)
+			dev_err(aw_dev->dev, "read dsp_addr[0x%x] 32r-bit dsp_data[0x%x] failed",
+					(u32)dsp_addr, *dsp_data);
+		break;
+	default:
+		dev_err(aw_dev->dev, "data type[%d] unsupported", data_type);
+		ret = -EINVAL;
+		break;
+	}
+
+	/* clear dsp chip select state*/
+	if (regmap_read(aw_dev->regmap, AW_ID_REG, &reg_value))
+		dev_err(aw_dev->dev, "%s fail to clear chip state. Err=%d\n", __func__, ret);
+
+	return ret;
+}
+EXPORT_SYMBOL_NS_GPL(aw_amp_dsp_read, "SND_SOC_AW_AMP_LIB");
+
+MODULE_DESCRIPTION("Awinic common amplifier library");
+MODULE_LICENSE("GPL");
diff --git a/sound/soc/codecs/aw-amp-lib.h b/sound/soc/codecs/aw-amp-lib.h
new file mode 100644
index 000000000000..31fe6dd4d928
--- /dev/null
+++ b/sound/soc/codecs/aw-amp-lib.h
@@ -0,0 +1,156 @@
+/* SPDX-License-Identifier: GPL-2.0-only
+ *
+ * aw-amp-lib.h -- Common functions for Awinic drivers
+ *
+ * Copyright (c) 2022-2023 AWINIC Technology CO., LTD
+ *
+ * Author: Bruce zhao <zhaolei@awinic.com>
+ */
+
+#ifndef __AW_AMP_LIB_H__
+#define __AW_AMP_LIB_H__
+
+#include <linux/mutex.h>
+
+#define AW_CALI_CFG_NUM			(4)
+
+enum aw_cfg_dde_type {
+	AW_DEV_NONE_TYPE_ID	= 0xFFFFFFFF,
+	AW_DEV_TYPE_ID		= 0x00000000,
+	AW_SKT_TYPE_ID		= 0x00000001,
+	AW_DEV_DEFAULT_TYPE_ID	= 0x00000002,
+};
+
+enum profile_data_type {
+	AW_DATA_TYPE_REG = 0,
+	AW_DATA_TYPE_DSP_CFG,
+	AW_DATA_TYPE_DSP_FW,
+	AW_DATA_TYPE_MAX,
+};
+
+enum {
+	AW_DSP_16_DATA = 0,
+	AW_DSP_32_DATA = 1,
+};
+
+struct aw_sec_data_desc {
+	u32 len;
+	u8 *data;
+};
+
+struct aw_prof_desc {
+	u32 id;
+	u32 prof_st;
+	char *prf_str;
+	u32 fw_ver;
+	struct aw_sec_data_desc sec_desc[AW_DATA_TYPE_MAX];
+};
+
+struct aw_prof_info {
+	int count;
+	int prof_type;
+	char **prof_name_list;
+	struct aw_prof_desc *prof_desc;
+};
+
+struct aw_profctrl_desc {
+	unsigned int cur_mode;
+};
+
+enum {
+	CALI_RESULT_NORMAL,
+	CALI_RESULT_ERROR,
+};
+
+struct aw_volume_desc {
+	unsigned int init_volume;
+	unsigned int mute_volume;
+	unsigned int ctl_volume;
+	unsigned int max_volume;
+};
+
+struct aw_dsp_mem_desc {
+	unsigned int dsp_madd_reg;
+	unsigned int dsp_mdat_reg;
+	unsigned int dsp_fw_base_addr;
+	unsigned int dsp_cfg_base_addr;
+};
+
+struct aw_vmax_desc {
+	unsigned int init_vmax;
+};
+
+struct aw_cali_delay_desc {
+	unsigned int delay;
+};
+
+struct cali_cfg {
+	uint32_t data[AW_CALI_CFG_NUM];
+};
+
+struct aw_cali_backup_desc {
+	unsigned int dsp_ng_cfg;
+	unsigned int dsp_lp_cfg;
+};
+
+struct aw_cali_desc {
+	u32 cali_re;
+	u32 ra;
+	bool cali_switch;
+	bool cali_running;
+	uint16_t cali_result;
+	uint16_t store_vol;
+	struct cali_cfg cali_cfg;
+	struct aw_cali_backup_desc backup_info;
+};
+
+struct aw_container {
+	int len;
+	u8 data[] __counted_by(len);
+};
+
+struct aw_device {
+	int status;
+	struct mutex dsp_lock;
+
+	unsigned char prof_cur;
+	unsigned char prof_index;
+	unsigned char dsp_crc_st;
+	unsigned char dsp_cfg;
+	u16 chip_id;
+
+	unsigned int channel;
+	unsigned int fade_step;
+	unsigned int prof_data_type;
+
+	struct i2c_client *i2c;
+	struct device *dev;
+	struct regmap *regmap;
+	char *acf;
+
+	u32 dsp_fw_len;
+	u32 dsp_cfg_len;
+	u8 platform;
+	u8 fw_status;
+
+	unsigned int fade_in_time;
+	unsigned int fade_out_time;
+
+	struct aw_prof_info prof_info;
+	struct aw_sec_data_desc crc_dsp_cfg;
+	struct aw_profctrl_desc profctrl_desc;
+	struct aw_volume_desc volume_desc;
+	struct aw_dsp_mem_desc dsp_mem_desc;
+	struct aw_vmax_desc vmax_desc;
+
+	struct aw_cali_delay_desc cali_delay_desc;
+	struct aw_cali_desc cali_desc;
+
+};
+
+int aw_amp_dsp_write(struct aw_device *aw_dev, unsigned short dsp_addr,
+		     unsigned int dsp_data, unsigned char data_type);
+int aw_amp_dsp_read(struct aw_device *aw_dev, unsigned short dsp_addr,
+		    unsigned int *dsp_data, unsigned char data_type);
+
+#endif /* __AW_AMP_LIB_H__ */
diff --git a/sound/soc/codecs/aw87390.c b/sound/soc/codecs/aw87390.c
index d7691b9514d5..ba31caaedeec 100644
--- a/sound/soc/codecs/aw87390.c
+++ b/sound/soc/codecs/aw87390.c
@@ -13,6 +13,7 @@
 #include <linux/regmap.h>
 #include <linux/slab.h>
 #include <sound/soc.h>
+#include "aw-amp-lib.h"
 #include "aw87390.h"
 #include "aw88395/aw88395_data_type.h"
 #include "aw88395/aw88395_device.h"
@@ -104,8 +105,8 @@ static int aw87390_dev_fw_update(struct aw_device *aw_dev)
 
 	/* update reg */
 	sec_desc = prof_index_desc->sec_desc;
-	ret = aw87390_dev_reg_update(aw_dev, sec_desc[AW88395_DATA_TYPE_REG].data,
-					sec_desc[AW88395_DATA_TYPE_REG].len);
+	ret = aw87390_dev_reg_update(aw_dev, sec_desc[AW_DATA_TYPE_REG].data,
+				     sec_desc[AW_DATA_TYPE_REG].len);
 	if (ret) {
 		dev_err(aw_dev->dev, "update reg failed\n");
 		return ret;
@@ -532,7 +533,7 @@ static int aw87390_init(struct aw87390 *aw87390, struct i2c_client *i2c, struct
 	aw_dev->acf = NULL;
 	aw_dev->prof_info.prof_desc = NULL;
 	aw_dev->prof_info.count = 0;
-	aw_dev->prof_info.prof_type = AW88395_DEV_NONE_TYPE_ID;
+	aw_dev->prof_info.prof_type = AW_DEV_NONE_TYPE_ID;
 	aw_dev->channel = AW87390_DEV_DEFAULT_CH;
 	aw_dev->fw_status = AW87390_DEV_FW_FAILED;
 	aw_dev->prof_index = AW87390_INIT_PROFILE;
@@ -621,4 +622,5 @@ static struct i2c_driver aw87390_i2c_driver = {
 module_i2c_driver(aw87390_i2c_driver);
 
 MODULE_DESCRIPTION("ASoC AW87390 PA Driver");
+MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
 MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88081.c b/sound/soc/codecs/aw88081.c
index 365c93ce3095..aefab765feb1 100644
--- a/sound/soc/codecs/aw88081.c
+++ b/sound/soc/codecs/aw88081.c
@@ -13,6 +13,7 @@
 #include <linux/regmap.h>
 #include <linux/slab.h>
 #include <sound/soc.h>
+#include "aw-amp-lib.h"
 #include "aw88081.h"
 #include "aw88395/aw88395_device.h"
 
@@ -512,8 +513,8 @@ static int aw88081_dev_fw_update(struct aw88081 *aw88081)
 
 	/* update reg */
 	sec_desc = prof_index_desc->sec_desc;
-	ret = aw88081_dev_reg_update(aw88081, sec_desc[AW88395_DATA_TYPE_REG].data,
-					sec_desc[AW88395_DATA_TYPE_REG].len);
+	ret = aw88081_dev_reg_update(aw88081, sec_desc[AW_DATA_TYPE_REG].data,
+				     sec_desc[AW_DATA_TYPE_REG].len);
 	if (ret) {
 		dev_err(aw_dev->dev, "update reg failed");
 		return ret;
@@ -1092,7 +1093,7 @@ static int aw88081_init(struct aw88081 *aw88081, struct i2c_client *i2c, struct
 	aw_dev->chip_id = chip_id;
 	aw_dev->acf = NULL;
 	aw_dev->prof_info.prof_desc = NULL;
-	aw_dev->prof_info.prof_type = AW88395_DEV_NONE_TYPE_ID;
+	aw_dev->prof_info.prof_type = AW_DEV_NONE_TYPE_ID;
 	aw_dev->fade_step = AW88081_VOLUME_STEP_DB;
 	aw_dev->volume_desc.mute_volume = AW88081_MUTE_VOL;
 	aw88081_parse_channel_dt(aw88081);
@@ -1314,4 +1315,5 @@ static struct i2c_driver aw88081_i2c_driver = {
 module_i2c_driver(aw88081_i2c_driver);
 
 MODULE_DESCRIPTION("ASoC AW88081 Smart PA Driver");
+MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
 MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
index 22c59553c97f..b37c1cded9b2 100644
--- a/sound/soc/codecs/aw88166.c
+++ b/sound/soc/codecs/aw88166.c
@@ -16,6 +16,7 @@
 #include <linux/regmap.h>
 #include <linux/slab.h>
 #include <sound/soc.h>
+#include "aw-amp-lib.h"
 #include "aw88166.h"
 #include "aw88395/aw88395_device.h"
 
@@ -827,7 +828,7 @@ static int aw_dev_get_ra(struct aw_cali_desc *cali_desc)
 	u32 dsp_ra;
 	int ret;
 
-	ret = aw_dev_dsp_read(aw_dev, AW88166_DSP_REG_CFG_ADPZ_RA,
+	ret = aw_amp_dsp_read(aw_dev, AW88166_DSP_REG_CFG_ADPZ_RA,
 				&dsp_ra, AW_DSP_32_DATA);
 	if (ret) {
 		dev_err(aw_dev->dev, "read ra error\n");
@@ -886,7 +887,7 @@ static int aw_dev_check_sram(struct aw_device *aw_dev)
 	unsigned int reg_val;
 
 	/* read dsp_rom_check_reg */
-	aw_dev_dsp_read(aw_dev, AW88166_DSP_ROM_CHECK_ADDR, &reg_val, AW_DSP_16_DATA);
+	aw_amp_dsp_read(aw_dev, AW88166_DSP_ROM_CHECK_ADDR, &reg_val, AW_DSP_16_DATA);
 	if (reg_val != AW88166_DSP_ROM_CHECK_DATA) {
 		dev_err(aw_dev->dev, "check dsp rom failed, read[0x%x] != check[0x%x]\n",
 						reg_val, AW88166_DSP_ROM_CHECK_DATA);
@@ -894,9 +895,9 @@ static int aw_dev_check_sram(struct aw_device *aw_dev)
 	}
 
 	/* check dsp_cfg_base_addr */
-	aw_dev_dsp_write(aw_dev, AW88166_DSP_CFG_ADDR,
+	aw_amp_dsp_write(aw_dev, AW88166_DSP_CFG_ADDR,
 				AW88166_DSP_ODD_NUM_BIT_TEST, AW_DSP_16_DATA);
-	aw_dev_dsp_read(aw_dev, AW88166_DSP_CFG_ADDR, &reg_val, AW_DSP_16_DATA);
+	aw_amp_dsp_read(aw_dev, AW88166_DSP_CFG_ADDR, &reg_val, AW_DSP_16_DATA);
 	if (reg_val != AW88166_DSP_ODD_NUM_BIT_TEST) {
 		dev_err(aw_dev->dev, "check dsp cfg failed, read[0x%x] != write[0x%x]\n",
 						reg_val, AW88166_DSP_ODD_NUM_BIT_TEST);
@@ -1101,8 +1102,8 @@ static int aw88166_dev_fw_update(struct aw88166 *aw88166, bool up_dsp_fw_en, boo
 
 	/* update reg */
 	sec_desc = prof_index_desc->sec_desc;
-	ret = aw_dev_reg_update(aw88166, sec_desc[AW88395_DATA_TYPE_REG].data,
-					sec_desc[AW88395_DATA_TYPE_REG].len);
+	ret = aw_dev_reg_update(aw88166, sec_desc[AW_DATA_TYPE_REG].data,
+				sec_desc[AW_DATA_TYPE_REG].len);
 	if (ret) {
 		dev_err(aw_dev->dev, "update reg failed\n");
 		return ret;
@@ -1125,8 +1126,8 @@ static int aw88166_dev_fw_update(struct aw88166 *aw88166, bool up_dsp_fw_en, boo
 
 	if (up_dsp_fw_en) {
 		dev_dbg(aw_dev->dev, "fw_ver: [%x]", prof_index_desc->fw_ver);
-		ret = aw_dev_dsp_update_fw(aw_dev, sec_desc[AW88395_DATA_TYPE_DSP_FW].data,
-					sec_desc[AW88395_DATA_TYPE_DSP_FW].len);
+		ret = aw_dev_dsp_update_fw(aw_dev, sec_desc[AW_DATA_TYPE_DSP_FW].data,
+					   sec_desc[AW_DATA_TYPE_DSP_FW].len);
 		if (ret) {
 			dev_err(aw_dev->dev, "update dsp fw failed\n");
 			goto error;
@@ -1134,8 +1135,8 @@ static int aw88166_dev_fw_update(struct aw88166 *aw88166, bool up_dsp_fw_en, boo
 	}
 
 	/* update dsp config */
-	ret = aw_dev_dsp_update_cfg(aw_dev, sec_desc[AW88395_DATA_TYPE_DSP_CFG].data,
-					sec_desc[AW88395_DATA_TYPE_DSP_CFG].len);
+	ret = aw_dev_dsp_update_cfg(aw_dev, sec_desc[AW_DATA_TYPE_DSP_CFG].data,
+				    sec_desc[AW_DATA_TYPE_DSP_CFG].len);
 	if (ret) {
 		dev_err(aw_dev->dev, "update dsp cfg failed\n");
 		goto error;
@@ -1223,9 +1224,9 @@ static int aw_dev_check_sysint(struct aw_device *aw_dev)
 static int aw88166_stop(struct aw_device *aw_dev)
 {
 	struct aw_sec_data_desc *dsp_cfg =
-		&aw_dev->prof_info.prof_desc[aw_dev->prof_cur].sec_desc[AW88395_DATA_TYPE_DSP_CFG];
+		&aw_dev->prof_info.prof_desc[aw_dev->prof_cur].sec_desc[AW_DATA_TYPE_DSP_CFG];
 	struct aw_sec_data_desc *dsp_fw =
-		&aw_dev->prof_info.prof_desc[aw_dev->prof_cur].sec_desc[AW88395_DATA_TYPE_DSP_FW];
+		&aw_dev->prof_info.prof_desc[aw_dev->prof_cur].sec_desc[AW_DATA_TYPE_DSP_FW];
 	int int_st;
 
 	if (aw_dev->status == AW88166_DEV_PW_OFF) {
@@ -1759,7 +1760,7 @@ static int aw88166_init(struct aw88166 *aw88166, struct i2c_client *i2c, struct
 	aw_dev->acf = NULL;
 	aw_dev->prof_info.prof_desc = NULL;
 	aw_dev->prof_info.count = 0;
-	aw_dev->prof_info.prof_type = AW88395_DEV_NONE_TYPE_ID;
+	aw_dev->prof_info.prof_type = AW_DEV_NONE_TYPE_ID;
 	aw_dev->channel = AW88166_DEV_DEFAULT_CH;
 	aw_dev->fw_status = AW88166_DEV_FW_FAILED;
 
@@ -1824,4 +1825,5 @@ static struct i2c_driver aw88166_i2c_driver = {
 module_i2c_driver(aw88166_i2c_driver);
 
 MODULE_DESCRIPTION("ASoC AW88166 Smart PA Driver");
+MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
 MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88261.c b/sound/soc/codecs/aw88261.c
index 425b8d103ec2..5397757d4ec9 100644
--- a/sound/soc/codecs/aw88261.c
+++ b/sound/soc/codecs/aw88261.c
@@ -18,6 +18,7 @@
 #include <sound/soc.h>
 #include <sound/pcm_params.h>
 #include <sound/tlv.h>
+#include "aw-amp-lib.h"
 #include "aw88261.h"
 #include "aw88395/aw88395_data_type.h"
 #include "aw88395/aw88395_device.h"
@@ -482,8 +483,8 @@ static int aw88261_dev_fw_update(struct aw88261 *aw88261)
 
 	/* update reg */
 	sec_desc = prof_index_desc->sec_desc;
-	ret = aw88261_dev_reg_update(aw88261, sec_desc[AW88395_DATA_TYPE_REG].data,
-					sec_desc[AW88395_DATA_TYPE_REG].len);
+	ret = aw88261_dev_reg_update(aw88261, sec_desc[AW_DATA_TYPE_REG].data,
+				     sec_desc[AW_DATA_TYPE_REG].len);
 	if (ret) {
 		dev_err(aw_dev->dev, "update reg failed");
 		return ret;
@@ -1405,7 +1406,7 @@ static int aw88261_init(struct aw88261 *aw88261, struct i2c_client *i2c, struct
 	aw_dev->acf = NULL;
 	aw_dev->prof_info.prof_desc = NULL;
 	aw_dev->prof_info.count = 0;
-	aw_dev->prof_info.prof_type = AW88395_DEV_NONE_TYPE_ID;
+	aw_dev->prof_info.prof_type = AW_DEV_NONE_TYPE_ID;
 	aw_dev->channel = 0;
 	aw_dev->fw_status = AW88261_DEV_FW_FAILED;
 	aw_dev->volume_desc.ctl_volume = AW88261_CTL_DEFAULT_VOL;
@@ -1485,4 +1486,5 @@ static struct i2c_driver aw88261_i2c_driver = {
 module_i2c_driver(aw88261_i2c_driver);
 
 MODULE_DESCRIPTION("ASoC AW88261 Smart PA Driver");
+MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
 MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88395/aw88395.c b/sound/soc/codecs/aw88395/aw88395.c
index 751908bf9291..5fc9e2683fa5 100644
--- a/sound/soc/codecs/aw88395/aw88395.c
+++ b/sound/soc/codecs/aw88395/aw88395.c
@@ -14,6 +14,7 @@
 #include <linux/firmware.h>
 #include <linux/regmap.h>
 #include <sound/soc.h>
+#include "../aw-amp-lib.h"
 #include "aw88395.h"
 #include "aw88395_device.h"
 #include "aw88395_lib.h"
@@ -569,4 +570,5 @@ static struct i2c_driver aw88395_i2c_driver = {
 module_i2c_driver(aw88395_i2c_driver);
 
 MODULE_DESCRIPTION("ASoC AW88395 Smart PA Driver");
+MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
 MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88395/aw88395.h b/sound/soc/codecs/aw88395/aw88395.h
index c2a4f0cb8cd5..c6df2d5a1e58 100644
--- a/sound/soc/codecs/aw88395/aw88395.h
+++ b/sound/soc/codecs/aw88395/aw88395.h
@@ -14,8 +14,6 @@
 #define AW88395_START_RETRIES			(5)
 #define AW88395_START_WORK_DELAY_MS		(0)
 
-#define AW88395_DSP_16_DATA_MASK		(0x0000ffff)
-
 #define AW88395_I2C_NAME			"aw88395"
 
 #define AW88395_RATES (SNDRV_PCM_RATE_8000_48000 | \
diff --git a/sound/soc/codecs/aw88395/aw88395_data_type.h b/sound/soc/codecs/aw88395/aw88395_data_type.h
index e7aa56178b36..2ae77a910dba 100644
--- a/sound/soc/codecs/aw88395/aw88395_data_type.h
+++ b/sound/soc/codecs/aw88395/aw88395_data_type.h
@@ -10,6 +10,8 @@
 #ifndef __AW88395_DATA_TYPE_H__
 #define __AW88395_DATA_TYPE_H__
 
+#include "../aw-amp-lib.h"
+
 #define PROJECT_NAME_MAX		(24)
 #define CUSTOMER_NAME_MAX		(16)
 #define CFG_VERSION_MAX		(4)
@@ -23,13 +25,6 @@ enum aw_cfg_hdr_version {
 	AW88395_CFG_HDR_VER_V1	= 0x01000000,
 };
 
-enum aw_cfg_dde_type {
-	AW88395_DEV_NONE_TYPE_ID	= 0xFFFFFFFF,
-	AW88395_DEV_TYPE_ID		= 0x00000000,
-	AW88395_SKT_TYPE_ID		= 0x00000001,
-	AW88395_DEV_DEFAULT_TYPE_ID	= 0x00000002,
-};
-
 enum aw_sec_type {
 	ACF_SEC_TYPE_REG = 0,
 	ACF_SEC_TYPE_DSP,
@@ -45,13 +40,6 @@ enum aw_sec_type {
 	ACF_SEC_TYPE_MAX,
 };
 
-enum profile_data_type {
-	AW88395_DATA_TYPE_REG = 0,
-	AW88395_DATA_TYPE_DSP_CFG,
-	AW88395_DATA_TYPE_DSP_FW,
-	AW88395_DATA_TYPE_MAX,
-};
-
 enum aw_prof_type {
 	AW88395_PROFILE_MUSIC = 0,
 	AW88395_PROFILE_VOICE,
@@ -115,28 +103,8 @@ struct aw_cfg_dde_v1 {
 	u32 reserved[4];
 };
 
-struct aw_sec_data_desc {
-	u32 len;
-	u8 *data;
-};
-
-struct aw_prof_desc {
-	u32 id;
-	u32 prof_st;
-	char *prf_str;
-	u32 fw_ver;
-	struct aw_sec_data_desc sec_desc[AW88395_DATA_TYPE_MAX];
-};
-
 struct aw_all_prof_info {
 	struct aw_prof_desc prof_desc[AW88395_PROFILE_MAX];
 };
 
-struct aw_prof_info {
-	int count;
-	int prof_type;
-	char **prof_name_list;
-	struct aw_prof_desc *prof_desc;
-};
-
 #endif
diff --git a/sound/soc/codecs/aw88395/aw88395_device.c b/sound/soc/codecs/aw88395/aw88395_device.c
index 782243f7c69f..55f82fe931b2 100644
--- a/sound/soc/codecs/aw88395/aw88395_device.c
+++ b/sound/soc/codecs/aw88395/aw88395_device.c
@@ -13,177 +13,10 @@
 #include <linux/i2c.h>
 #include <linux/minmax.h>
 #include <linux/regmap.h>
+#include "../aw-amp-lib.h"
 #include "aw88395_device.h"
 #include "aw88395_reg.h"
 
-static int aw_dev_dsp_write_16bit(struct aw_device *aw_dev,
-		unsigned short dsp_addr, unsigned int dsp_data)
-{
-	int ret;
-
-	ret = regmap_write(aw_dev->regmap, AW88395_DSPMADD_REG, dsp_addr);
-	if (ret) {
-		dev_err(aw_dev->dev, "%s write addr error, ret=%d", __func__, ret);
-		return ret;
-	}
-
-	ret = regmap_write(aw_dev->regmap, AW88395_DSPMDAT_REG, (u16)dsp_data);
-	if (ret) {
-		dev_err(aw_dev->dev, "%s write data error, ret=%d", __func__, ret);
-		return ret;
-	}
-
-	return 0;
-}
-
-static int aw_dev_dsp_write_32bit(struct aw_device *aw_dev,
-		unsigned short dsp_addr, unsigned int dsp_data)
-{
-	u16 temp_data;
-	int ret;
-
-	ret = regmap_write(aw_dev->regmap, AW88395_DSPMADD_REG, dsp_addr);
-	if (ret) {
-		dev_err(aw_dev->dev, "%s write addr error, ret=%d", __func__, ret);
-		return ret;
-	}
-
-	temp_data = dsp_data & AW88395_DSP_16_DATA_MASK;
-	ret = regmap_write(aw_dev->regmap, AW88395_DSPMDAT_REG, (u16)temp_data);
-	if (ret) {
-		dev_err(aw_dev->dev, "%s write datal error, ret=%d", __func__, ret);
-		return ret;
-	}
-
-	temp_data = dsp_data >> 16;
-	ret = regmap_write(aw_dev->regmap, AW88395_DSPMDAT_REG, (u16)temp_data);
-	if (ret) {
-		dev_err(aw_dev->dev, "%s write datah error, ret=%d", __func__, ret);
-		return ret;
-	}
-
-	return 0;
-}
-
-int aw_dev_dsp_write(struct aw_device *aw_dev,
-		unsigned short dsp_addr, unsigned int dsp_data, unsigned char data_type)
-{
-	u32 reg_value;
-	int ret;
-
-	guard(mutex)(&aw_dev->dsp_lock);
-	switch (data_type) {
-	case AW_DSP_16_DATA:
-		ret = aw_dev_dsp_write_16bit(aw_dev, dsp_addr, dsp_data);
-		if (ret)
-			dev_err(aw_dev->dev, "write dsp_addr[0x%x] 16-bit dsp_data[0x%x] failed",
-					(u32)dsp_addr, dsp_data);
-		break;
-	case AW_DSP_32_DATA:
-		ret = aw_dev_dsp_write_32bit(aw_dev, dsp_addr, dsp_data);
-		if (ret)
-			dev_err(aw_dev->dev, "write dsp_addr[0x%x] 32-bit dsp_data[0x%x] failed",
-					(u32)dsp_addr, dsp_data);
-		break;
-	default:
-		dev_err(aw_dev->dev, "data type[%d] unsupported", data_type);
-		ret = -EINVAL;
-		break;
-	}
-
-	/* clear dsp chip select state*/
-	if (regmap_read(aw_dev->regmap, AW88395_ID_REG, &reg_value))
-		dev_err(aw_dev->dev, "%s fail to clear chip state. Err=%d\n", __func__, ret);
-
-	return ret;
-}
-EXPORT_SYMBOL_GPL(aw_dev_dsp_write);
-
-static int aw_dev_dsp_read_16bit(struct aw_device *aw_dev,
-		unsigned short dsp_addr, unsigned int *dsp_data)
-{
-	unsigned int temp_data;
-	int ret;
-
-	ret = regmap_write(aw_dev->regmap, AW88395_DSPMADD_REG, dsp_addr);
-	if (ret) {
-		dev_err(aw_dev->dev, "%s write error, ret=%d", __func__, ret);
-		return ret;
-	}
-
-	ret = regmap_read(aw_dev->regmap, AW88395_DSPMDAT_REG, &temp_data);
-	if (ret) {
-		dev_err(aw_dev->dev, "%s read error, ret=%d", __func__, ret);
-		return ret;
-	}
-	*dsp_data = temp_data;
-
-	return 0;
-}
-
-static int aw_dev_dsp_read_32bit(struct aw_device *aw_dev,
-		unsigned short dsp_addr, unsigned int *dsp_data)
-{
-	unsigned int temp_data;
-	int ret;
-
-	ret = regmap_write(aw_dev->regmap, AW88395_DSPMADD_REG, dsp_addr);
-	if (ret) {
-		dev_err(aw_dev->dev, "%s write error, ret=%d", __func__, ret);
-		return ret;
-	}
-
-	ret = regmap_read(aw_dev->regmap, AW88395_DSPMDAT_REG, &temp_data);
-	if (ret) {
-		dev_err(aw_dev->dev, "%s read error, ret=%d", __func__, ret);
-		return ret;
-	}
-	*dsp_data = temp_data;
-
-	ret = regmap_read(aw_dev->regmap, AW88395_DSPMDAT_REG, &temp_data);
-	if (ret) {
-		dev_err(aw_dev->dev, "%s read error, ret=%d", __func__, ret);
-		return ret;
-	}
-	*dsp_data |= (temp_data << 16);
-
-	return 0;
-}
-
-int aw_dev_dsp_read(struct aw_device *aw_dev,
-		unsigned short dsp_addr, unsigned int *dsp_data, unsigned char data_type)
-{
-	u32 reg_value;
-	int ret;
-
-	guard(mutex)(&aw_dev->dsp_lock);
-	switch (data_type) {
-	case AW_DSP_16_DATA:
-		ret = aw_dev_dsp_read_16bit(aw_dev, dsp_addr, dsp_data);
-		if (ret)
-			dev_err(aw_dev->dev, "read dsp_addr[0x%x] 16-bit dsp_data[0x%x] failed",
-					(u32)dsp_addr, *dsp_data);
-		break;
-	case AW_DSP_32_DATA:
-		ret = aw_dev_dsp_read_32bit(aw_dev, dsp_addr, dsp_data);
-		if (ret)
-			dev_err(aw_dev->dev, "read dsp_addr[0x%x] 32r-bit dsp_data[0x%x] failed",
-					(u32)dsp_addr, *dsp_data);
-		break;
-	default:
-		dev_err(aw_dev->dev, "data type[%d] unsupported", data_type);
-		ret = -EINVAL;
-		break;
-	}
-
-	/* clear dsp chip select state*/
-	if (regmap_read(aw_dev->regmap, AW88395_ID_REG, &reg_value))
-		dev_err(aw_dev->dev, "%s fail to clear chip state. Err=%d\n", __func__, ret);
-
-	return ret;
-}
-EXPORT_SYMBOL_GPL(aw_dev_dsp_read);
-
 static int aw_dev_read_chipid(struct aw_device *aw_dev, u16 *chip_id)
 {
 	int reg_val;
@@ -228,10 +61,10 @@ static int aw_dev_dsp_fw_check(struct aw_device *aw_dev)
 		return ret;
 
 	/* update reg */
-	dsp_fw_desc = &set_prof_desc->sec_desc[AW88395_DATA_TYPE_DSP_FW];
+	dsp_fw_desc = &set_prof_desc->sec_desc[AW_DATA_TYPE_DSP_FW];
 
 	for (i = 0; i < AW88395_FW_CHECK_PART; i++) {
-		ret = aw_dev_dsp_read(aw_dev, addr, &dsp_val, AW_DSP_16_DATA);
+		ret = aw_amp_dsp_read(aw_dev, addr, &dsp_val, AW_DSP_16_DATA);
 		if (ret) {
 			dev_err(aw_dev->dev, "dsp read failed");
 			return ret;
@@ -376,7 +209,7 @@ static int aw_dev_dsp_set_cali_re(struct aw_device *aw_dev)
 		aw_dev->cali_desc.ra), AW88395_DSP_RE_SHIFT);
 
 	/* set cali re to device */
-	ret = aw_dev_dsp_write(aw_dev,
+	ret = aw_amp_dsp_write(aw_dev,
 			AW88395_DSP_REG_CFG_ADPZ_RE, cali_re, AW_DSP_32_DATA);
 	if (ret) {
 		dev_err(aw_dev->dev, "set cali re error");
@@ -427,7 +260,7 @@ static int aw_dev_dsp_set_crc32(struct aw_device *aw_dev)
 
 	crc_value = crc32c(0xFFFFFFFF, crc_dsp_cfg->data, crc_data_len) ^ 0xFFFFFFFF;
 
-	return aw_dev_dsp_write(aw_dev, AW88395_DSP_REG_CRC_ADDR, crc_value,
+	return aw_amp_dsp_write(aw_dev, AW88395_DSP_REG_CRC_ADDR, crc_value,
 						AW_DSP_32_DATA);
 }
 
@@ -663,7 +496,7 @@ static int aw_dev_set_vcalb(struct aw_device *aw_dev)
 	int vcalb, vcalk;
 	int ret;
 
-	ret = aw_dev_dsp_read(aw_dev, AW88395_DSP_REG_VCALB, &vcalb_adj, AW_DSP_16_DATA);
+	ret = aw_amp_dsp_read(aw_dev, AW88395_DSP_REG_VCALB, &vcalb_adj, AW_DSP_16_DATA);
 	if (ret) {
 		dev_err(aw_dev->dev, "read vcalb_adj failed");
 		return ret;
@@ -720,7 +553,7 @@ static int aw_dev_set_vcalb(struct aw_device *aw_dev)
 	dev_dbg(aw_dev->dev, "vcalb=%d, reg_val=0x%x, vcalb_adj =0x%x",
 				vcalb, reg_val, vcalb_adj);
 
-	ret = aw_dev_dsp_write(aw_dev, AW88395_DSP_REG_VCALB, reg_val, AW_DSP_16_DATA);
+	ret = aw_amp_dsp_write(aw_dev, AW88395_DSP_REG_VCALB, reg_val, AW_DSP_16_DATA);
 	if (ret) {
 		dev_err(aw_dev->dev, "write vcalb failed");
 		return ret;
@@ -740,7 +573,7 @@ static int aw_dev_get_cali_f0_delay(struct aw_device *aw_dev)
 	u32 cali_delay;
 	int ret;
 
-	ret = aw_dev_dsp_read(aw_dev,
+	ret = aw_amp_dsp_read(aw_dev,
 			AW88395_DSP_CALI_F0_DELAY, &cali_delay, AW_DSP_16_DATA);
 	if (ret)
 		dev_err(aw_dev->dev, "read cali delay failed, ret=%d", ret);
@@ -991,7 +824,7 @@ static int aw_dev_get_dsp_status(struct aw_device *aw_dev)
 
 static int aw_dev_get_vmax(struct aw_device *aw_dev, unsigned int *vmax)
 {
-	return aw_dev_dsp_read(aw_dev, AW88395_DSP_REG_VMAX, vmax, AW_DSP_16_DATA);
+	return aw_amp_dsp_read(aw_dev, AW88395_DSP_REG_VMAX, vmax, AW_DSP_16_DATA);
 }
 
 static int aw_dev_update_reg_container(struct aw_device *aw_dev,
@@ -1088,7 +921,7 @@ static int aw_dev_get_ra(struct aw_cali_desc *cali_desc)
 	u32 dsp_ra;
 	int ret;
 
-	ret = aw_dev_dsp_read(aw_dev, AW88395_DSP_REG_CFG_ADPZ_RA,
+	ret = aw_amp_dsp_read(aw_dev, AW88395_DSP_REG_CFG_ADPZ_RA,
 				&dsp_ra, AW_DSP_32_DATA);
 	if (ret) {
 		dev_err(aw_dev->dev, "read ra error");
@@ -1245,9 +1078,9 @@ static int aw_dev_check_sram(struct aw_device *aw_dev)
 	}
 
 	/* check dsp_fw_base_addr */
-	aw_dev_dsp_write(aw_dev, AW88395_DSP_FW_ADDR,
+	aw_amp_dsp_write(aw_dev, AW88395_DSP_FW_ADDR,
 			 AW88395_DSP_EVEN_NUM_BIT_TEST, AW_DSP_16_DATA);
-	aw_dev_dsp_read(aw_dev, AW88395_DSP_FW_ADDR, &reg_val, AW_DSP_16_DATA);
+	aw_amp_dsp_read(aw_dev, AW88395_DSP_FW_ADDR, &reg_val, AW_DSP_16_DATA);
 	if (reg_val != AW88395_DSP_EVEN_NUM_BIT_TEST) {
 		dev_err(aw_dev->dev, "check dsp fw addr failed, read[0x%x] != write[0x%x]\n",
 			reg_val, AW88395_DSP_EVEN_NUM_BIT_TEST);
@@ -1255,9 +1088,9 @@ static int aw_dev_check_sram(struct aw_device *aw_dev)
 	}
 
 	/* check dsp_cfg_base_addr */
-	aw_dev_dsp_write(aw_dev, AW88395_DSP_CFG_ADDR,
+	aw_amp_dsp_write(aw_dev, AW88395_DSP_CFG_ADDR,
 			 AW88395_DSP_ODD_NUM_BIT_TEST, AW_DSP_16_DATA);
-	aw_dev_dsp_read(aw_dev, AW88395_DSP_CFG_ADDR, &reg_val, AW_DSP_16_DATA);
+	aw_amp_dsp_read(aw_dev, AW88395_DSP_CFG_ADDR, &reg_val, AW_DSP_16_DATA);
 	if (reg_val != AW88395_DSP_ODD_NUM_BIT_TEST) {
 		dev_err(aw_dev->dev, "check dsp cfg failed, read[0x%x] != write[0x%x]\n",
 			reg_val, AW88395_DSP_ODD_NUM_BIT_TEST);
@@ -1297,8 +1130,8 @@ int aw88395_dev_fw_update(struct aw_device *aw_dev, bool up_dsp_fw_en, bool forc
 
 	/* update reg */
 	sec_desc = prof_index_desc->sec_desc;
-	ret = aw_dev_reg_update(aw_dev, sec_desc[AW88395_DATA_TYPE_REG].data,
-					sec_desc[AW88395_DATA_TYPE_REG].len);
+	ret = aw_dev_reg_update(aw_dev, sec_desc[AW_DATA_TYPE_REG].data,
+				sec_desc[AW_DATA_TYPE_REG].len);
 	if (ret) {
 		dev_err(aw_dev->dev, "update reg failed");
 		return ret;
@@ -1320,8 +1153,8 @@ int aw88395_dev_fw_update(struct aw_device *aw_dev, bool up_dsp_fw_en, bool forc
 
 		/* update dsp firmware */
 		dev_dbg(aw_dev->dev, "fw_ver: [%x]", prof_index_desc->fw_ver);
-		ret = aw_dev_dsp_update_fw(aw_dev, sec_desc[AW88395_DATA_TYPE_DSP_FW].data,
-					sec_desc[AW88395_DATA_TYPE_DSP_FW].len);
+		ret = aw_dev_dsp_update_fw(aw_dev, sec_desc[AW_DATA_TYPE_DSP_FW].data,
+					   sec_desc[AW_DATA_TYPE_DSP_FW].len);
 		if (ret) {
 			dev_err(aw_dev->dev, "update dsp fw failed");
 			goto error;
@@ -1329,8 +1162,8 @@ int aw88395_dev_fw_update(struct aw_device *aw_dev, bool up_dsp_fw_en, bool forc
 	}
 
 	/* update dsp config */
-	ret = aw_dev_dsp_update_cfg(aw_dev, sec_desc[AW88395_DATA_TYPE_DSP_CFG].data,
-					sec_desc[AW88395_DATA_TYPE_DSP_CFG].len);
+	ret = aw_dev_dsp_update_cfg(aw_dev, sec_desc[AW_DATA_TYPE_DSP_CFG].data,
+				    sec_desc[AW_DATA_TYPE_DSP_CFG].len);
 	if (ret) {
 		dev_err(aw_dev->dev, "update dsp cfg failed");
 		goto error;
@@ -1477,9 +1310,9 @@ EXPORT_SYMBOL_GPL(aw88395_dev_start);
 int aw88395_dev_stop(struct aw_device *aw_dev)
 {
 	struct aw_sec_data_desc *dsp_cfg =
-		&aw_dev->prof_info.prof_desc[aw_dev->prof_cur].sec_desc[AW88395_DATA_TYPE_DSP_CFG];
+		&aw_dev->prof_info.prof_desc[aw_dev->prof_cur].sec_desc[AW_DATA_TYPE_DSP_CFG];
 	struct aw_sec_data_desc *dsp_fw =
-		&aw_dev->prof_info.prof_desc[aw_dev->prof_cur].sec_desc[AW88395_DATA_TYPE_DSP_FW];
+		&aw_dev->prof_info.prof_desc[aw_dev->prof_cur].sec_desc[AW_DATA_TYPE_DSP_FW];
 	int int_st = 0;
 	int ret;
 
@@ -1595,7 +1428,7 @@ static int aw_dev_init(struct aw_device *aw_dev)
 	aw_dev->acf = NULL;
 	aw_dev->prof_info.prof_desc = NULL;
 	aw_dev->prof_info.count = 0;
-	aw_dev->prof_info.prof_type = AW88395_DEV_NONE_TYPE_ID;
+	aw_dev->prof_info.prof_type = AW_DEV_NONE_TYPE_ID;
 	aw_dev->channel = 0;
 	aw_dev->fw_status = AW88395_DEV_FW_FAILED;
 
@@ -1709,4 +1542,5 @@ int aw88395_init(struct aw_device **aw_dev, struct i2c_client *i2c, struct regma
 EXPORT_SYMBOL_GPL(aw88395_init);
 
 MODULE_DESCRIPTION("AW88395 device lib");
+MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
 MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88395/aw88395_device.h b/sound/soc/codecs/aw88395/aw88395_device.h
index 7b74eeb84c43..98ce75736971 100644
--- a/sound/soc/codecs/aw88395/aw88395_device.h
+++ b/sound/soc/codecs/aw88395/aw88395_device.h
@@ -88,112 +88,11 @@ enum AW88395_DEV_DSP_CFG {
 	AW88395_DEV_DSP_BYPASS = 1,
 };
 
-enum {
-	AW_DSP_16_DATA = 0,
-	AW_DSP_32_DATA = 1,
-};
-
 enum {
 	AW88395_NOT_RCV_MODE = 0,
 	AW88395_RCV_MODE = 1,
 };
 
-struct aw_profctrl_desc {
-	unsigned int cur_mode;
-};
-
-enum {
-	CALI_RESULT_NORMAL,
-	CALI_RESULT_ERROR,
-};
-
-struct aw_volume_desc {
-	unsigned int init_volume;
-	unsigned int mute_volume;
-	unsigned int ctl_volume;
-	unsigned int max_volume;
-};
-
-struct aw_dsp_mem_desc {
-	unsigned int dsp_madd_reg;
-	unsigned int dsp_mdat_reg;
-	unsigned int dsp_fw_base_addr;
-	unsigned int dsp_cfg_base_addr;
-};
-
-struct aw_vmax_desc {
-	unsigned int init_vmax;
-};
-
-struct aw_cali_delay_desc {
-	unsigned int delay;
-};
-
-#define AW_CALI_CFG_NUM (4)
-struct cali_cfg {
-	uint32_t data[AW_CALI_CFG_NUM];
-};
-
-struct aw_cali_backup_desc {
-	unsigned int dsp_ng_cfg;
-	unsigned int dsp_lp_cfg;
-};
-
-struct aw_cali_desc {
-	u32 cali_re;
-	u32 ra;
-	bool cali_switch;
-	bool cali_running;
-	uint16_t cali_result;
-	uint16_t store_vol;
-	struct cali_cfg cali_cfg;
-	struct aw_cali_backup_desc backup_info;
-};
-
-struct aw_container {
-	int len;
-	u8 data[] __counted_by(len);
-};
-
-struct aw_device {
-	int status;
-	struct mutex dsp_lock;
-
-	unsigned char prof_cur;
-	unsigned char prof_index;
-	unsigned char dsp_crc_st;
-	unsigned char dsp_cfg;
-	u16 chip_id;
-
-	unsigned int channel;
-	unsigned int fade_step;
-	unsigned int prof_data_type;
-
-	struct i2c_client *i2c;
-	struct device *dev;
-	struct regmap *regmap;
-	char *acf;
-
-	u32 dsp_fw_len;
-	u32 dsp_cfg_len;
-	u8 platform;
-	u8 fw_status;
-
-	unsigned int fade_in_time;
-	unsigned int fade_out_time;
-
-	struct aw_prof_info prof_info;
-	struct aw_sec_data_desc crc_dsp_cfg;
-	struct aw_profctrl_desc profctrl_desc;
-	struct aw_volume_desc volume_desc;
-	struct aw_dsp_mem_desc dsp_mem_desc;
-	struct aw_vmax_desc vmax_desc;
-
-	struct aw_cali_delay_desc cali_delay_desc;
-	struct aw_cali_desc cali_desc;
-
-};
-
 int aw88395_init(struct aw_device **aw_dev, struct i2c_client *i2c, struct regmap *regmap);
 int aw88395_dev_init(struct aw_device *aw_dev, struct aw_container *aw_cfg);
 int aw88395_dev_start(struct aw_device *aw_dev);
@@ -210,9 +109,5 @@ int aw88395_dev_get_profile_count(struct aw_device *aw_dev);
 int aw88395_dev_load_acf_check(struct aw_device *aw_dev, struct aw_container *aw_cfg);
 int aw88395_dev_cfg_load(struct aw_device *aw_dev, struct aw_container *aw_cfg);
 void aw88395_dev_mute(struct aw_device *aw_dev, bool is_mute);
-int aw_dev_dsp_write(struct aw_device *aw_dev,
-		unsigned short dsp_addr, unsigned int dsp_data, unsigned char data_type);
-int aw_dev_dsp_read(struct aw_device *aw_dev,
-		unsigned short dsp_addr, unsigned int *dsp_data, unsigned char data_type);
 
 #endif
diff --git a/sound/soc/codecs/aw88395/aw88395_lib.c b/sound/soc/codecs/aw88395/aw88395_lib.c
index d5e768acb01b..2f5aefd7a676 100644
--- a/sound/soc/codecs/aw88395/aw88395_lib.c
+++ b/sound/soc/codecs/aw88395/aw88395_lib.c
@@ -10,6 +10,7 @@
 #include <linux/cleanup.h>
 #include <linux/crc8.h>
 #include <linux/i2c.h>
+#include "../aw-amp-lib.h"
 #include "aw88395_lib.h"
 #include "aw88395_device.h"
 
@@ -329,8 +330,8 @@ static int aw_parsing_bin_file(struct aw_device *aw_dev, struct aw_bin *bin)
 static int aw_dev_parse_raw_reg(unsigned char *data, unsigned int data_len,
 		struct aw_prof_desc *prof_desc)
 {
-	prof_desc->sec_desc[AW88395_DATA_TYPE_REG].data = data;
-	prof_desc->sec_desc[AW88395_DATA_TYPE_REG].len = data_len;
+	prof_desc->sec_desc[AW_DATA_TYPE_REG].data = data;
+	prof_desc->sec_desc[AW_DATA_TYPE_REG].len = data_len;
 
 	prof_desc->prof_st = AW88395_PROFILE_OK;
 
@@ -345,8 +346,8 @@ static int aw_dev_parse_raw_dsp_cfg(unsigned char *data, unsigned int data_len,
 
 	swab16_array((u16 *)data, data_len >> 1);
 
-	prof_desc->sec_desc[AW88395_DATA_TYPE_DSP_CFG].data = data;
-	prof_desc->sec_desc[AW88395_DATA_TYPE_DSP_CFG].len = data_len;
+	prof_desc->sec_desc[AW_DATA_TYPE_DSP_CFG].data = data;
+	prof_desc->sec_desc[AW_DATA_TYPE_DSP_CFG].len = data_len;
 
 	prof_desc->prof_st = AW88395_PROFILE_OK;
 
@@ -361,8 +362,8 @@ static int aw_dev_parse_raw_dsp_fw(unsigned char *data,	unsigned int data_len,
 
 	swab16_array((u16 *)data, data_len >> 1);
 
-	prof_desc->sec_desc[AW88395_DATA_TYPE_DSP_FW].data = data;
-	prof_desc->sec_desc[AW88395_DATA_TYPE_DSP_FW].len = data_len;
+	prof_desc->sec_desc[AW_DATA_TYPE_DSP_FW].data = data;
+	prof_desc->sec_desc[AW_DATA_TYPE_DSP_FW].len = data_len;
 
 	prof_desc->prof_st = AW88395_PROFILE_OK;
 
@@ -392,9 +393,9 @@ static int aw_dev_prof_parse_multi_bin(struct aw_device *aw_dev, unsigned char *
 	for (i = 0; i < aw_bin->all_bin_parse_num; i++) {
 		switch (aw_bin->header_info[i].bin_data_type) {
 		case DATA_TYPE_REGISTER:
-			prof_desc->sec_desc[AW88395_DATA_TYPE_REG].len =
+			prof_desc->sec_desc[AW_DATA_TYPE_REG].len =
 					aw_bin->header_info[i].valid_data_len;
-			prof_desc->sec_desc[AW88395_DATA_TYPE_REG].data =
+			prof_desc->sec_desc[AW_DATA_TYPE_REG].data =
 					data + aw_bin->header_info[i].valid_data_addr;
 			break;
 		case DATA_TYPE_DSP_REG:
@@ -404,9 +405,9 @@ static int aw_dev_prof_parse_multi_bin(struct aw_device *aw_dev, unsigned char *
 			swab16_array((u16 *)(data + aw_bin->header_info[i].valid_data_addr),
 					aw_bin->header_info[i].valid_data_len >> 1);
 
-			prof_desc->sec_desc[AW88395_DATA_TYPE_DSP_CFG].len =
+			prof_desc->sec_desc[AW_DATA_TYPE_DSP_CFG].len =
 					aw_bin->header_info[i].valid_data_len;
-			prof_desc->sec_desc[AW88395_DATA_TYPE_DSP_CFG].data =
+			prof_desc->sec_desc[AW_DATA_TYPE_DSP_CFG].data =
 					data + aw_bin->header_info[i].valid_data_addr;
 			break;
 		case DATA_TYPE_DSP_FW:
@@ -418,9 +419,9 @@ static int aw_dev_prof_parse_multi_bin(struct aw_device *aw_dev, unsigned char *
 					aw_bin->header_info[i].valid_data_len >> 1);
 
 			prof_desc->fw_ver = aw_bin->header_info[i].app_version;
-			prof_desc->sec_desc[AW88395_DATA_TYPE_DSP_FW].len =
+			prof_desc->sec_desc[AW_DATA_TYPE_DSP_FW].len =
 					aw_bin->header_info[i].valid_data_len;
-			prof_desc->sec_desc[AW88395_DATA_TYPE_DSP_FW].data =
+			prof_desc->sec_desc[AW_DATA_TYPE_DSP_FW].data =
 					data + aw_bin->header_info[i].valid_data_addr;
 			break;
 		default:
@@ -458,9 +459,9 @@ static int aw_dev_parse_reg_bin_with_hdr(struct aw_device *aw_dev,
 		return -EINVAL;
 	}
 
-	prof_desc->sec_desc[AW88395_DATA_TYPE_REG].data =
+	prof_desc->sec_desc[AW_DATA_TYPE_REG].data =
 				data + aw_bin->header_info[0].valid_data_addr;
-	prof_desc->sec_desc[AW88395_DATA_TYPE_REG].len =
+	prof_desc->sec_desc[AW_DATA_TYPE_REG].len =
 				aw_bin->header_info[0].valid_data_len;
 	prof_desc->prof_st = AW88395_PROFILE_OK;
 
@@ -507,7 +508,7 @@ static int aw_dev_parse_dev_type(struct aw_device *aw_dev,
 	for (i = 0; i < prof_hdr->ddt_num; i++) {
 		if ((aw_dev->i2c->adapter->nr == cfg_dde[i].dev_bus) &&
 		    (aw_dev->i2c->addr == cfg_dde[i].dev_addr) &&
-		    (cfg_dde[i].type == AW88395_DEV_TYPE_ID) &&
+		    (cfg_dde[i].type == AW_DEV_TYPE_ID) &&
 		    (cfg_dde[i].data_type != ACF_SEC_TYPE_MONITOR)) {
 			if (cfg_dde[i].dev_profile >= AW88395_PROFILE_MAX) {
 				dev_err(aw_dev->dev, "dev_profile [%d] overflow",
@@ -543,7 +544,7 @@ static int aw_dev_parse_dev_default_type(struct aw_device *aw_dev,
 
 	for (i = 0; i < prof_hdr->ddt_num; i++) {
 		if ((aw_dev->channel == cfg_dde[i].dev_index) &&
-		    (cfg_dde[i].type == AW88395_DEV_DEFAULT_TYPE_ID) &&
+		    (cfg_dde[i].type == AW_DEV_DEFAULT_TYPE_ID) &&
 		    (cfg_dde[i].data_type != ACF_SEC_TYPE_MONITOR)) {
 			if (cfg_dde[i].dev_profile >= AW88395_PROFILE_MAX) {
 				dev_err(aw_dev->dev, "dev_profile [%d] overflow",
@@ -623,12 +624,12 @@ static int aw_dev_cfg_get_multiple_valid_prof(struct aw_device *aw_dev,
 	for (i = 0; i < AW88395_PROFILE_MAX; i++) {
 		if (prof_desc[i].prof_st == AW88395_PROFILE_OK) {
 			sec_desc = prof_desc[i].sec_desc;
-			if ((sec_desc[AW88395_DATA_TYPE_REG].data != NULL) &&
-			    (sec_desc[AW88395_DATA_TYPE_REG].len != 0) &&
-			    (sec_desc[AW88395_DATA_TYPE_DSP_CFG].data != NULL) &&
-			    (sec_desc[AW88395_DATA_TYPE_DSP_CFG].len != 0) &&
-			    (sec_desc[AW88395_DATA_TYPE_DSP_FW].data != NULL) &&
-			    (sec_desc[AW88395_DATA_TYPE_DSP_FW].len != 0))
+			if ((sec_desc[AW_DATA_TYPE_REG].data != NULL) &&
+			    (sec_desc[AW_DATA_TYPE_REG].len != 0) &&
+			    (sec_desc[AW_DATA_TYPE_DSP_CFG].data != NULL) &&
+			    (sec_desc[AW_DATA_TYPE_DSP_CFG].len != 0) &&
+			    (sec_desc[AW_DATA_TYPE_DSP_FW].data != NULL) &&
+			    (sec_desc[AW_DATA_TYPE_DSP_FW].len != 0))
 				prof_info->count++;
 		}
 	}
@@ -649,12 +650,12 @@ static int aw_dev_cfg_get_multiple_valid_prof(struct aw_device *aw_dev,
 	for (i = 0; i < AW88395_PROFILE_MAX; i++) {
 		if (prof_desc[i].prof_st == AW88395_PROFILE_OK) {
 			sec_desc = prof_desc[i].sec_desc;
-			if ((sec_desc[AW88395_DATA_TYPE_REG].data != NULL) &&
-			    (sec_desc[AW88395_DATA_TYPE_REG].len != 0) &&
-			    (sec_desc[AW88395_DATA_TYPE_DSP_CFG].data != NULL) &&
-			    (sec_desc[AW88395_DATA_TYPE_DSP_CFG].len != 0) &&
-			    (sec_desc[AW88395_DATA_TYPE_DSP_FW].data != NULL) &&
-			    (sec_desc[AW88395_DATA_TYPE_DSP_FW].len != 0)) {
+			if ((sec_desc[AW_DATA_TYPE_REG].data != NULL) &&
+			    (sec_desc[AW_DATA_TYPE_REG].len != 0) &&
+			    (sec_desc[AW_DATA_TYPE_DSP_CFG].data != NULL) &&
+			    (sec_desc[AW_DATA_TYPE_DSP_CFG].len != 0) &&
+			    (sec_desc[AW_DATA_TYPE_DSP_FW].data != NULL) &&
+			    (sec_desc[AW_DATA_TYPE_DSP_FW].len != 0)) {
 				if (num >= prof_info->count) {
 					dev_err(aw_dev->dev, "overflow count[%d]",
 							prof_info->count);
@@ -743,17 +744,17 @@ static int aw_get_dde_type_info(struct aw_device *aw_dev, struct aw_container *a
 	unsigned int i;
 
 	for (i = 0; i < cfg_hdr->ddt_num; i++) {
-		if (cfg_dde[i].type == AW88395_DEV_TYPE_ID)
+		if (cfg_dde[i].type == AW_DEV_TYPE_ID)
 			dev_num++;
 
-		if (cfg_dde[i].type == AW88395_DEV_DEFAULT_TYPE_ID)
+		if (cfg_dde[i].type == AW_DEV_DEFAULT_TYPE_ID)
 			default_num++;
 	}
 
 	if (dev_num != 0) {
-		aw_dev->prof_info.prof_type = AW88395_DEV_TYPE_ID;
+		aw_dev->prof_info.prof_type = AW_DEV_TYPE_ID;
 	} else if (default_num != 0) {
-		aw_dev->prof_info.prof_type = AW88395_DEV_DEFAULT_TYPE_ID;
+		aw_dev->prof_info.prof_type = AW_DEV_DEFAULT_TYPE_ID;
 	} else {
 		dev_err(aw_dev->dev, "can't find scene");
 		return -EINVAL;
@@ -826,10 +827,10 @@ static int aw_dev_parse_scene_count_v1(struct aw_device *aw_dev,
 		return ret;
 
 	switch (aw_dev->prof_info.prof_type) {
-	case AW88395_DEV_TYPE_ID:
+	case AW_DEV_TYPE_ID:
 		ret = aw_get_dev_scene_count_v1(aw_dev, aw_cfg, count);
 		break;
-	case AW88395_DEV_DEFAULT_TYPE_ID:
+	case AW_DEV_DEFAULT_TYPE_ID:
 		ret = aw_get_default_scene_count_v1(aw_dev, aw_cfg, count);
 		break;
 	default:
@@ -946,10 +947,10 @@ static int aw_dev_parse_by_hdr_v1(struct aw_device *aw_dev,
 	int ret;
 
 	switch (aw_dev->prof_info.prof_type) {
-	case AW88395_DEV_TYPE_ID:
+	case AW_DEV_TYPE_ID:
 		ret = aw_dev_parse_dev_type_v1(aw_dev, cfg_hdr);
 		break;
-	case AW88395_DEV_DEFAULT_TYPE_ID:
+	case AW_DEV_DEFAULT_TYPE_ID:
 		ret = aw_dev_parse_default_type_v1(aw_dev, cfg_hdr);
 		break;
 	default:
@@ -1189,4 +1190,5 @@ int aw88395_dev_load_acf_check(struct aw_device *aw_dev, struct aw_container *aw
 EXPORT_SYMBOL_GPL(aw88395_dev_load_acf_check);
 
 MODULE_DESCRIPTION("AW88395 ACF File Parsing Lib");
+MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
 MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88399-lib.c b/sound/soc/codecs/aw88399-lib.c
index c7e67ec03459..c56bec66ee1b 100644
--- a/sound/soc/codecs/aw88399-lib.c
+++ b/sound/soc/codecs/aw88399-lib.c
@@ -14,6 +14,7 @@
 #include <linux/regmap.h>
 #include <sound/soc.h>
 #include <sound/aw88399.h>
+#include "aw-amp-lib.h"
 #include "aw88395/aw88395_device.h"
 
 const struct regmap_config aw88399_remap_config = {
@@ -805,7 +806,7 @@ static int aw_dev_get_ra(struct aw_cali_desc *cali_desc)
 	u32 dsp_ra;
 	int ret;
 
-	ret = aw_dev_dsp_read(aw_dev, AW88399_DSP_REG_CFG_ADPZ_RA,
+	ret = aw_amp_dsp_read(aw_dev, AW88399_DSP_REG_CFG_ADPZ_RA,
 				&dsp_ra, AW_DSP_32_DATA);
 	if (ret) {
 		dev_err(aw_dev->dev, "read ra error");
@@ -864,7 +865,7 @@ static int aw_dev_check_sram(struct aw_device *aw_dev)
 	unsigned int reg_val;
 
 	/* read dsp_rom_check_reg */
-	aw_dev_dsp_read(aw_dev, AW88399_DSP_ROM_CHECK_ADDR, &reg_val, AW_DSP_16_DATA);
+	aw_amp_dsp_read(aw_dev, AW88399_DSP_ROM_CHECK_ADDR, &reg_val, AW_DSP_16_DATA);
 	if (reg_val != AW88399_DSP_ROM_CHECK_DATA) {
 		dev_err(aw_dev->dev, "check dsp rom failed, read[0x%x] != check[0x%x]",
 						reg_val, AW88399_DSP_ROM_CHECK_DATA);
@@ -872,9 +873,9 @@ static int aw_dev_check_sram(struct aw_device *aw_dev)
 	}
 
 	/* check dsp_cfg_base_addr */
-	aw_dev_dsp_write(aw_dev, AW88399_DSP_CFG_ADDR,
+	aw_amp_dsp_write(aw_dev, AW88399_DSP_CFG_ADDR,
 				AW88399_DSP_ODD_NUM_BIT_TEST, AW_DSP_16_DATA);
-	aw_dev_dsp_read(aw_dev, AW88399_DSP_CFG_ADDR, &reg_val, AW_DSP_16_DATA);
+	aw_amp_dsp_read(aw_dev, AW88399_DSP_CFG_ADDR, &reg_val, AW_DSP_16_DATA);
 	if (reg_val != AW88399_DSP_ODD_NUM_BIT_TEST) {
 		dev_err(aw_dev->dev, "check dsp cfg failed, read[0x%x] != write[0x%x]",
 						reg_val, AW88399_DSP_ODD_NUM_BIT_TEST);
@@ -1087,8 +1088,8 @@ static int aw88399_dev_fw_update(struct aw88399 *aw88399, bool up_dsp_fw_en, boo
 
 	/* update reg */
 	sec_desc = prof_index_desc->sec_desc;
-	ret = aw_dev_reg_update(aw88399, sec_desc[AW88395_DATA_TYPE_REG].data,
-					sec_desc[AW88395_DATA_TYPE_REG].len);
+	ret = aw_dev_reg_update(aw88399, sec_desc[AW_DATA_TYPE_REG].data,
+				sec_desc[AW_DATA_TYPE_REG].len);
 	if (ret) {
 		dev_err(aw_dev->dev, "update reg failed");
 		return ret;
@@ -1109,8 +1110,8 @@ static int aw88399_dev_fw_update(struct aw88399 *aw88399, bool up_dsp_fw_en, boo
 
 	if (up_dsp_fw_en) {
 		dev_dbg(aw_dev->dev, "fw_ver: [%x]", prof_index_desc->fw_ver);
-		ret = aw_dev_dsp_update_fw(aw_dev, sec_desc[AW88395_DATA_TYPE_DSP_FW].data,
-					sec_desc[AW88395_DATA_TYPE_DSP_FW].len);
+		ret = aw_dev_dsp_update_fw(aw_dev, sec_desc[AW_DATA_TYPE_DSP_FW].data,
+					   sec_desc[AW_DATA_TYPE_DSP_FW].len);
 		if (ret) {
 			dev_err(aw_dev->dev, "update dsp fw failed");
 			goto error;
@@ -1118,8 +1119,8 @@ static int aw88399_dev_fw_update(struct aw88399 *aw88399, bool up_dsp_fw_en, boo
 	}
 
 	/* update dsp config */
-	ret = aw_dev_dsp_update_cfg(aw_dev, sec_desc[AW88395_DATA_TYPE_DSP_CFG].data,
-					sec_desc[AW88395_DATA_TYPE_DSP_CFG].len);
+	ret = aw_dev_dsp_update_cfg(aw_dev, sec_desc[AW_DATA_TYPE_DSP_CFG].data,
+				    sec_desc[AW_DATA_TYPE_DSP_CFG].len);
 	if (ret) {
 		dev_err(aw_dev->dev, "update dsp cfg failed");
 		goto error;
@@ -1211,9 +1212,9 @@ static int aw_dev_check_sysint(struct aw_device *aw_dev)
 int aw88399_stop(struct aw_device *aw_dev)
 {
 	struct aw_sec_data_desc *dsp_cfg =
-		&aw_dev->prof_info.prof_desc[aw_dev->prof_cur].sec_desc[AW88395_DATA_TYPE_DSP_CFG];
+		&aw_dev->prof_info.prof_desc[aw_dev->prof_cur].sec_desc[AW_DATA_TYPE_DSP_CFG];
 	struct aw_sec_data_desc *dsp_fw =
-		&aw_dev->prof_info.prof_desc[aw_dev->prof_cur].sec_desc[AW88395_DATA_TYPE_DSP_FW];
+		&aw_dev->prof_info.prof_desc[aw_dev->prof_cur].sec_desc[AW_DATA_TYPE_DSP_FW];
 	int int_st;
 
 	if (aw_dev->status == AW88399_DEV_PW_OFF) {
@@ -1392,7 +1393,7 @@ int aw88399_init(struct aw88399 *aw88399, struct i2c_client *i2c, struct regmap
 	aw_dev->acf = NULL;
 	aw_dev->prof_info.prof_desc = NULL;
 	aw_dev->prof_info.count = 0;
-	aw_dev->prof_info.prof_type = AW88395_DEV_NONE_TYPE_ID;
+	aw_dev->prof_info.prof_type = AW_DEV_NONE_TYPE_ID;
 	aw_dev->channel = AW88399_DEV_DEFAULT_CH;
 	aw_dev->fw_status = AW88399_DEV_FW_FAILED;
 
@@ -1412,4 +1413,5 @@ void aw88399_dev_set_channel(struct aw88399 *aw88399, int channel)
 EXPORT_SYMBOL_NS_GPL(aw88399_dev_set_channel, "SND_SOC_AW88399_LIB");
 
 MODULE_DESCRIPTION("AW88399 common device library");
+MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
 MODULE_LICENSE("GPL");
diff --git a/sound/soc/codecs/aw88399.c b/sound/soc/codecs/aw88399.c
index 1050c56497d6..0a9cd9651425 100644
--- a/sound/soc/codecs/aw88399.c
+++ b/sound/soc/codecs/aw88399.c
@@ -14,6 +14,7 @@
 #include <linux/regmap.h>
 #include <linux/sort.h>
 #include <sound/soc.h>
+#include "aw-amp-lib.h"
 #include "aw88399.h"
 #include "aw88395/aw88395_device.h"
 
@@ -51,22 +52,22 @@ static int aw_cali_svc_get_cali_cfg(struct aw_device *aw_dev)
 	struct cali_cfg *cali_cfg = &aw_dev->cali_desc.cali_cfg;
 	int ret;
 
-	ret = aw_dev_dsp_read(aw_dev, AW88399_DSP_REG_CFG_MBMEC_ACTAMPTH,
+	ret = aw_amp_dsp_read(aw_dev, AW88399_DSP_REG_CFG_MBMEC_ACTAMPTH,
 					&cali_cfg->data[0], AW_DSP_32_DATA);
 	if (ret)
 		return ret;
 
-	ret = aw_dev_dsp_read(aw_dev, AW88399_DSP_REG_CFG_MBMEC_NOISEAMPTH,
+	ret = aw_amp_dsp_read(aw_dev, AW88399_DSP_REG_CFG_MBMEC_NOISEAMPTH,
 					&cali_cfg->data[1], AW_DSP_32_DATA);
 	if (ret)
 		return ret;
 
-	ret = aw_dev_dsp_read(aw_dev, AW88399_DSP_REG_CFG_ADPZ_USTEPN,
+	ret = aw_amp_dsp_read(aw_dev, AW88399_DSP_REG_CFG_ADPZ_USTEPN,
 					&cali_cfg->data[2], AW_DSP_16_DATA);
 	if (ret)
 		return ret;
 
-	ret = aw_dev_dsp_read(aw_dev, AW88399_DSP_REG_CFG_RE_ALPHA,
+	ret = aw_amp_dsp_read(aw_dev, AW88399_DSP_REG_CFG_RE_ALPHA,
 					&cali_cfg->data[3], AW_DSP_16_DATA);
 
 	return ret;
@@ -77,22 +78,22 @@ static int aw_cali_svc_set_cali_cfg(struct aw_device *aw_dev,
 {
 	int ret;
 
-	ret = aw_dev_dsp_write(aw_dev, AW88399_DSP_REG_CFG_MBMEC_ACTAMPTH,
+	ret = aw_amp_dsp_write(aw_dev, AW88399_DSP_REG_CFG_MBMEC_ACTAMPTH,
 					cali_cfg.data[0], AW_DSP_32_DATA);
 	if (ret)
 		return ret;
 
-	ret = aw_dev_dsp_write(aw_dev, AW88399_DSP_REG_CFG_MBMEC_NOISEAMPTH,
+	ret = aw_amp_dsp_write(aw_dev, AW88399_DSP_REG_CFG_MBMEC_NOISEAMPTH,
 					cali_cfg.data[1], AW_DSP_32_DATA);
 	if (ret)
 		return ret;
 
-	ret = aw_dev_dsp_write(aw_dev, AW88399_DSP_REG_CFG_ADPZ_USTEPN,
+	ret = aw_amp_dsp_write(aw_dev, AW88399_DSP_REG_CFG_ADPZ_USTEPN,
 					cali_cfg.data[2], AW_DSP_16_DATA);
 	if (ret)
 		return ret;
 
-	ret = aw_dev_dsp_write(aw_dev, AW88399_DSP_REG_CFG_RE_ALPHA,
+	ret = aw_amp_dsp_write(aw_dev, AW88399_DSP_REG_CFG_RE_ALPHA,
 					cali_cfg.data[3], AW_DSP_16_DATA);
 
 	return ret;
@@ -107,7 +108,7 @@ static int aw_cali_svc_cali_en(struct aw_device *aw_dev, bool cali_en)
 	if (cali_en) {
 		regmap_update_bits(aw_dev->regmap, AW88399_DBGCTRL_REG,
 				~AW88399_DSP_NG_EN_MASK, AW88399_DSP_NG_EN_DISABLE_VALUE);
-		aw_dev_dsp_write(aw_dev, AW88399_DSP_LOW_POWER_SWITCH_CFG_ADDR,
+		aw_amp_dsp_write(aw_dev, AW88399_DSP_LOW_POWER_SWITCH_CFG_ADDR,
 				AW88399_DSP_LOW_POWER_SWITCH_DISABLE, AW_DSP_16_DATA);
 
 		ret = aw_cali_svc_get_cali_cfg(aw_dev);
@@ -168,7 +169,7 @@ static void aw_cali_svc_backup_info(struct aw_device *aw_dev)
 	regmap_read(aw_dev->regmap, AW88399_DBGCTRL_REG, &reg_val);
 	backup_desc->dsp_ng_cfg = reg_val & (~AW88399_DSP_NG_EN_MASK);
 
-	aw_dev_dsp_read(aw_dev, AW88399_DSP_LOW_POWER_SWITCH_CFG_ADDR, &dsp_val, AW_DSP_16_DATA);
+	aw_amp_dsp_read(aw_dev, AW88399_DSP_LOW_POWER_SWITCH_CFG_ADDR, &dsp_val, AW_DSP_16_DATA);
 
 	backup_desc->dsp_lp_cfg = dsp_val;
 }
@@ -180,7 +181,7 @@ static void aw_cali_svc_recover_info(struct aw_device *aw_dev)
 	regmap_update_bits(aw_dev->regmap, AW88399_DBGCTRL_REG,
 			~AW88399_DSP_NG_EN_MASK, backup_desc->dsp_ng_cfg);
 
-	aw_dev_dsp_write(aw_dev, AW88399_DSP_LOW_POWER_SWITCH_CFG_ADDR,
+	aw_amp_dsp_write(aw_dev, AW88399_DSP_LOW_POWER_SWITCH_CFG_ADDR,
 			backup_desc->dsp_lp_cfg, AW_DSP_16_DATA);
 }
 
@@ -228,7 +229,7 @@ static int aw_cali_svc_get_dev_re(struct aw_device *aw_dev, uint32_t *re)
 	uint32_t dsp_re, show_re;
 	int ret;
 
-	ret = aw_dev_dsp_read(aw_dev, AW88399_DSP_REG_CALRE, &dsp_re, AW_DSP_16_DATA);
+	ret = aw_amp_dsp_read(aw_dev, AW88399_DSP_REG_CALRE, &dsp_re, AW_DSP_16_DATA);
 	if (ret)
 		return ret;
 
@@ -823,5 +824,6 @@ static struct i2c_driver aw88399_i2c_driver = {
 module_i2c_driver(aw88399_i2c_driver);
 
 MODULE_DESCRIPTION("ASoC AW88399 Smart PA Driver");
+MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
 MODULE_IMPORT_NS("SND_SOC_AW88399_LIB");
 MODULE_LICENSE("GPL v2");
diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 894e50a67f05..02596e2e0160 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -20,6 +20,7 @@
 #include <sound/tlv.h>
 #include <sound/soc.h>
 
+#include "aw-amp-lib.h"
 #include "aw88395/aw88395_device.h"
 
 #define AW88461_ID_REG		0x00
@@ -408,7 +409,7 @@ static int aw88461_load_profile(struct aw88461 *amp)
 	idx = aw88461_music_profile(aw_dev);
 	if (idx < 0)
 		return idx;
-	regs = &aw_dev->prof_info.prof_desc[idx].sec_desc[AW88395_DATA_TYPE_REG];
+	regs = &aw_dev->prof_info.prof_desc[idx].sec_desc[AW_DATA_TYPE_REG];
 	if (!regs->len || regs->len % 4)
 		return -EINVAL;
 	/* The section lives in the devres-managed copy of the image. */
@@ -616,7 +617,7 @@ static int aw88461_probe(struct i2c_client *client)
 	amp->aw_dev.dev = &client->dev;
 	amp->aw_dev.i2c = client;
 	amp->aw_dev.chip_id = AW88461_CHIP_ID;
-	amp->aw_dev.prof_info.prof_type = AW88395_DEV_NONE_TYPE_ID;
+	amp->aw_dev.prof_info.prof_type = AW_DEV_NONE_TYPE_ID;
 	/* The binding requires the property. */
 	ret = device_property_read_u32(&client->dev, "awinic,audio-channel", &amp->aw_dev.channel);
 	if (ret)
@@ -687,4 +688,5 @@ static struct i2c_driver aw88461_driver = {
 module_i2c_driver(aw88461_driver);
 
 MODULE_DESCRIPTION("Awinic AW88461 I2S amplifier driver");
+MODULE_IMPORT_NS("SND_SOC_AW_AMP_LIB");
 MODULE_LICENSE("GPL");
-- 
2.98.0

