Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983413;
	b=Vrqwui0545X2W9ZZaLg9+q7sx6ZMQZ7jwsW6d8RR5fVnkQKHyMBR/RKCCgN9ckDYoBqu
	 s5jjIy2xyMF942uXr3KMkOzujCmHY+ZA1AqycZR39oxv+6phwZjWRkm5PeaLBiwjcPAL+
	 iE/bE5H5I/7uz2+O9/X3AvPL46rsmFjPLZhQQDfafC0QmAyNCBdxnbSB8WSNE1d6Tr9xp
	 CtiMlkwApXaMXCPJTzPTlVcMnHhydq1CmqscznCDd7Lv+vRm7s7xSBKZ3EOLVJSGik1Af
	 Muh6CaMQDwR5sHewUI+DtLDmtUOCtisvjQg6cpAtp/Rh4AO4zcxdt1/F3xm6d8zDC0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983413;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=QxsZYiubEo/bxF8dgGFrDrN/dhYg5l7Zk2oAmMScnYs=;
	b=rt2BsqdVFhIH+D0mgmJLelU/XVCyvjDlya9a967hU0gRkWTL5AfyWLieypq+gxZapVVL
	 V6VJXbBq74T5O7TBhh/38t7i5n6+bfHeKbW1HtXv0+WzuoQvqdGQtyydvlQDjcka88xdB
	 mJc0W9uFcgovmMBQZQLVdGjkhLXuziatLBz1XzBnaE+hNwUf5gjvhgqgJi36EZyUNypB9
	 2muvBplUTgmL0+YCqfy0a/ESiAgPDjhZjf2zyHY7EfETr5CW0dlHvQ5/QA4dz/LLpDEL0
	 gqG0xC0wlxg08gdjV9z4K497ghafUQ0HjQLLVvDeIzdODJe+m/Lb6kWmZjufc1G04Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=S1yn2cbT;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E7D606A32E;
	Fri, 11 Dec 2026 10:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E7D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=S1yn2cbT
X-UUID: 1b4cfb28f54a11f1b9cf3d4034dccee2-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=QxsZYiubEo/bxF8dgGFrDrN/dhYg5l7Zk2oAmMScnYs=;
	b=S1yn2cbT9ZQaNZRiMmv4d0wEwlNnPKmvPDPYb1hLUoIL/Xn7yfS5eXBzl/EMN4P7Rm0D2wsaaljG7e/6lrTz6LTOsZ5wdUlJim1Kt0btp35D6h+ObncfYFjUGUbM5K+R3h3VNON+CkRqSOxgUhXhF/NfhlNxpcGQlWgFmXHfvqY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:9558fa05-d4b1-4c17-ac14-5a38f8f8e71f,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:b103f69b-d9d5-464e-824c-a4a932ae5fff,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1b4cfb28f54a11f1b9cf3d4034dccee2-20261211
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 68795912; Fri, 11 Dec 2026 18:03:25 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 18:03:25 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 18:03:25 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 15/15] ASoC: mediatek: mt8901: add Kconfig and Makefile
Date: Fri, 11 Dec 2026 18:03:20 +0800
Message-ID: <20261211100320.55882-16-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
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
Content-Type: text/plain
X-MTK: N

Add the Kconfig options and Makefile rules to build the MT8901 AFE
platform driver and the SoundWire legacy machine driver.

The machine driver builds on the MediaTek SoundWire manager driver,
which provides SOUNDWIRE_MTK.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/Kconfig         | 28 ++++++++++++++++++++++++++++
 sound/soc/mediatek/Makefile        |  1 +
 sound/soc/mediatek/mt8901/Makefile |  9 +++++++++
 3 files changed, 38 insertions(+)
 create mode 100644 sound/soc/mediatek/mt8901/Makefile

diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
index ff2869641a35..b294f8548737 100644
--- a/sound/soc/mediatek/Kconfig
+++ b/sound/soc/mediatek/Kconfig
@@ -418,4 +418,32 @@ config SND_SOC_MT8196_NAU8825
 	  Select Y if you have such device.
 	  If unsure select "N".
 
+config SND_SOC_MT8901
+	tristate "ASoC support for MediaTek MT8901 chip"
+	depends on (ARCH_MEDIATEK && ACPI) || COMPILE_TEST
+	select SND_SOC_MEDIATEK
+	help
+	  This adds ASoC platform driver support for MediaTek MT8901 chip
+	  that can be used with other codecs.
+	  Select Y if you have such device.
+	  If unsure select "N".
+
+config SND_SOC_MT8901_LEGACY_SDW_MACH
+	tristate "ASoC Audio driver for MT8901 SoundWire machine"
+	depends on SND_SOC_MT8901 && ACPI
+	depends on SOUNDWIRE_MTK
+	select SND_SOC_SDW_UTILS
+	select SND_SOC_RT712_SDCA_SDW
+	select SND_SOC_RT712_SDCA_DMIC_SDW
+	select SND_SOC_RT1320_SDW
+	select SND_SOC_CS35L56_SDW
+	select MFD_CS42L43_SDW
+	select SND_SOC_CS42L43
+	select SND_SOC_CS42L43_SDW
+	help
+	  This adds support for Legacy(No DSP) sound card for MediaTek
+	  MT8901 boards.
+	  Select Y if you have such device.
+	  If unsure select "N".
+
 endmenu
diff --git a/sound/soc/mediatek/Makefile b/sound/soc/mediatek/Makefile
index 54522e1fa016..2d6fbdde88a7 100644
--- a/sound/soc/mediatek/Makefile
+++ b/sound/soc/mediatek/Makefile
@@ -13,3 +13,4 @@ obj-$(CONFIG_SND_SOC_MT8195) += mt8195/
 obj-$(CONFIG_SND_SOC_MT8365) += mt8365/
 obj-$(CONFIG_SND_SOC_MT8189) += mt8189/
 obj-$(CONFIG_SND_SOC_MT8196) += mt8196/
+obj-$(CONFIG_SND_SOC_MT8901) += mt8901/
diff --git a/sound/soc/mediatek/mt8901/Makefile b/sound/soc/mediatek/mt8901/Makefile
new file mode 100644
index 000000000000..4f8b793b3df1
--- /dev/null
+++ b/sound/soc/mediatek/mt8901/Makefile
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: GPL-2.0
+
+snd-soc-mt8901-afe-y := \
+	mt8901-afe-clk.o \
+	mt8901-afe-pcm.o \
+	mt8901-dai-soundwire.o
+
+obj-$(CONFIG_SND_SOC_MT8901) += snd-soc-mt8901-afe.o
+obj-$(CONFIG_SND_SOC_MT8901_LEGACY_SDW_MACH) += mt8901-sdw-legacy-mach.o
-- 
2.45.2

