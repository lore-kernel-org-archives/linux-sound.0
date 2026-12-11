Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983414;
	b=uWemhLGQE/beSqlN2PicCe/Kaju61wpmAUrScNlsEljqwQXmojpvkYsGZP7XXBtyhpYn
	 84J37tarlQYCKFpU4NhWEW60torn7GxSXh9v0rfJCxY3xy6WGqP/ZWfSABJ6yw2pZr9VG
	 hqQsVMs3FYDumptazAgjS07aqpFX3jS5I6HhSybH6e3IEOBJNOl9gkW7R7fe5h5CKdlOW
	 fLnhcBk7eUFDzENzBa5i7JaoGqOc6bDEIUGhDtP/8Yo58mEomOyo8OtXxhVemabZ1hhPx
	 HOEG0WVKBin+3UoxjJSRdHcXNIEEdrAwZn76gVKDGIvtLCAPcDr4t/LYZ9Xd3O1m0nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983414;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=FYkYH/lOhjAdvxTMrgPG/kC8HD3P4jF/Cfl4K7SUOpY=;
	b=w96FGeObsE6vmXKZbIkdX4+rWBHpgO5EbyzcWDFX4QfHlHypVybV6bnwNVVw8H0gB8lY
	 fcEGfKxZh8WtUskRDo2I3yZvOgLG273oLoJs1kKTShj3ruBKa01ctNPTNKehh6czC6JcN
	 651GEuGhtGlq2Zhgf219eIupHs4BkMKp30voz4ItGTusXfJ/j4bpsYPtSF/CxFAefJZgh
	 UAm+PsuoSiqP7DcLqCO6mpWIVQxStUFkfgwTlsYEBNmsiLaVAGppDPXqxeVOy7OZUQJqn
	 7ac8W7wj3w3ulysHI3qRMdP8QgC2tyMpi4CT5okUeaWRhobnODNH9nBz76JYUJpyhPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=nabYmktM;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57BB60A2608;
	Fri, 11 Dec 2026 10:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E57BB60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=nabYmktM
X-UUID: 1ae36e10f54a11f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=FYkYH/lOhjAdvxTMrgPG/kC8HD3P4jF/Cfl4K7SUOpY=;
	b=nabYmktM0TqRgB6xX8zRWby8pLdujdZYc8avLNMoe7uzjXUEopdbR7YDwf7aaGQSVbXv67NIs3tcZ9q5NFTamDjxDUlIgvKaGI74fJXWgxhbbPbkjU+uqE5G336v3MvoauaCBFgUECSKX/kq4LsnG8USGPjdjzSnDm4hiEM7MeM=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:dc9de476-6283-4bfc-a0b7-6437de913ee8,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:3bef33d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1ae36e10f54a11f1a7aecdb2598be72c-20261211
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 494162439; Fri, 11 Dec 2026 18:03:25 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 18:03:24 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 18:03:24 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 12/15] ASoC: mediatek: mt8901: add probe
Date: Fri, 11 Dec 2026 18:03:17 +0800
Message-ID: <20261211100320.55882-13-trevor.wu@mediatek.com>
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

Add the PCM hardware description, the sample rate settings of the
memifs and the IRQs, the enabling of the AFE main clock, the probing
of the device from its ACPI description, and the platform driver.

NVDA9022 is the ACPI HID that the platform firmware uses for the AFE.

Co-developed-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/mt8901/mt8901-afe-clk.c |  29 ++++
 sound/soc/mediatek/mt8901/mt8901-afe-clk.h |  17 ++
 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c | 184 +++++++++++++++++++++
 3 files changed, 230 insertions(+)
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-clk.c
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-clk.h

diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-clk.c b/sound/soc/mediatek/mt8901/mt8901-afe-clk.c
new file mode 100644
index 000000000000..3330b8658194
--- /dev/null
+++ b/sound/soc/mediatek/mt8901/mt8901-afe-clk.c
@@ -0,0 +1,29 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * mt8901-afe-clk.c  --  MediaTek 8901 afe clock ctrl
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ *         Weiyi Hsieh <weiyi.hsieh@mediatek.com>
+ */
+
+#include "mt8901-afe-common.h"
+#include "mt8901-afe-clk.h"
+#include "mt8901-reg.h"
+
+static int mt8901_afe_enable_afe_on(struct mtk_base_afe *afe)
+{
+	unsigned int mask;
+
+	mask = AUDIO_ENGEN_CON0_APLL2_MASK |
+	       AUDIO_ENGEN_CON0_APLL1_MASK |
+	       AUDIO_ENGEN_CON0_26M_MASK;
+	regmap_update_bits(afe->regmap, AUDIO_ENGEN_CON0, mask, mask);
+	return 0;
+}
+
+int mt8901_afe_enable_main_clock(struct mtk_base_afe *afe)
+{
+	mt8901_afe_enable_afe_on(afe);
+	return 0;
+}
diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-clk.h b/sound/soc/mediatek/mt8901/mt8901-afe-clk.h
new file mode 100644
index 000000000000..987d1a6572b3
--- /dev/null
+++ b/sound/soc/mediatek/mt8901/mt8901-afe-clk.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * mt8901-afe-clk.h  --  MediaTek 8901 afe clock ctrl definition
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ *         Weiyi Hsieh <weiyi.hsieh@mediatek.com>
+ */
+
+#ifndef _MT8901_AFE_CLK_H_
+#define _MT8901_AFE_CLK_H_
+
+struct mtk_base_afe;
+
+int mt8901_afe_enable_main_clock(struct mtk_base_afe *afe);
+
+#endif
diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
index a4691f5ddc5d..2f4f73c2c44c 100644
--- a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
+++ b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
@@ -8,15 +8,23 @@
  */
 
 #include <linux/delay.h>
+#include <linux/dma-mapping.h>
+#include <linux/module.h>
+#include <linux/acpi.h>
 #include <sound/pcm_params.h>
 #include "mt8901-afe-common.h"
+#include "mt8901-afe-clk.h"
 #include "mt8901-reg.h"
+#include "../common/mtk-afe-platform-driver.h"
 #include "../common/mtk-afe-fe-dai.h"
 
 #define MICROSECONDS_PER_SECOND (1000000UL)
 #define STEREO_CH 2
 #define CLK_RATE_26M		26000000
 #define CM_UPDATE_CNT_OFFSET	10
+
+/* hardware constants */
+#define MT8901_DMA_ADDR_BITS 33
 #define MT8901_MEMIF_MINLEN 64
 #define MT8901_MEMIF_MAXLEN 64
 #define MT8901_CM0_MAX_CH 8
@@ -48,6 +56,21 @@ struct mtk_dai_memif_priv {
 	unsigned int maxlen;
 };
 
+static const struct snd_pcm_hardware mt8901_afe_hardware = {
+	.info = SNDRV_PCM_INFO_MMAP |
+		SNDRV_PCM_INFO_INTERLEAVED |
+		SNDRV_PCM_INFO_MMAP_VALID |
+		SNDRV_PCM_INFO_NO_PERIOD_WAKEUP,
+	.formats = SNDRV_PCM_FMTBIT_S16_LE |
+		   SNDRV_PCM_FMTBIT_S24_LE |
+		   SNDRV_PCM_FMTBIT_S32_LE,
+	.period_bytes_min = 64,
+	.period_bytes_max = 256 * 1024,
+	.periods_min = 2,
+	.periods_max = 256,
+	.buffer_bytes_max = 256 * 2 * 1024,
+};
+
 struct mt8901_afe_rate {
 	unsigned int rate;
 	unsigned int reg_value;
@@ -84,6 +107,30 @@ int mt8901_afe_fs_timing(struct device *dev, unsigned int rate)
 	return -EINVAL;
 }
 
+static int mt8901_memif_fs(struct snd_pcm_substream *substream,
+			   unsigned int rate)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct snd_soc_component *component = NULL;
+	struct mtk_base_afe *afe = NULL;
+
+	component = snd_soc_rtdcom_lookup(rtd, AFE_PCM_NAME);
+	if (!component)
+		return -EINVAL;
+
+	afe = snd_soc_component_get_drvdata(component);
+	if (!afe)
+		return -EINVAL;
+
+	return mt8901_afe_fs_timing(afe->dev, rate);
+}
+
+static int mt8901_irq_fs(struct snd_pcm_substream *substream,
+			 unsigned int rate)
+{
+	return mt8901_memif_fs(substream, rate);
+}
+
 enum {
 	MT8901_AFE_CM0,
 	MT8901_AFE_CM1,
@@ -1736,3 +1783,140 @@ static int mt8901_afe_init_regs(struct mtk_base_afe *afe)
 	return regmap_multi_reg_write(afe->regmap,
 				      init_regs, ARRAY_SIZE(init_regs));
 }
+
+static int mt8901_afe_pcm_dev_probe(struct platform_device *pdev)
+{
+	struct mtk_base_afe *afe;
+	struct mt8901_afe_private *afe_priv;
+	struct device *dev = &pdev->dev;
+	int i, irq_id, ret;
+
+	ret = dma_set_mask_and_coherent(dev,
+					DMA_BIT_MASK(MT8901_DMA_ADDR_BITS));
+	if (ret)
+		return ret;
+
+	afe = devm_kzalloc(dev, sizeof(*afe), GFP_KERNEL);
+	if (!afe)
+		return -ENOMEM;
+
+	afe->platform_priv = devm_kzalloc(dev, sizeof(*afe_priv),
+					  GFP_KERNEL);
+	if (!afe->platform_priv)
+		return -ENOMEM;
+
+	afe_priv = afe->platform_priv;
+	afe->dev = &pdev->dev;
+
+	afe->base_addr = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(afe->base_addr))
+		return dev_err_probe(dev, PTR_ERR(afe->base_addr),
+				     "AFE base_addr not found\n");
+
+	mutex_init(&afe->irq_alloc_lock);
+
+	/* irq initialize */
+	afe->irqs_size = MT8901_AFE_IRQ_NUM;
+	afe->irqs = devm_kcalloc(dev, afe->irqs_size, sizeof(*afe->irqs),
+				 GFP_KERNEL);
+	if (!afe->irqs)
+		return -ENOMEM;
+
+	for (i = 0; i < afe->irqs_size; i++)
+		afe->irqs[i].irq_data = &irq_data[i];
+
+	/* init memif */
+	afe->memif_size = MT8901_AFE_MEMIF_NUM;
+	afe->memif = devm_kcalloc(dev, afe->memif_size, sizeof(*afe->memif),
+				  GFP_KERNEL);
+	if (!afe->memif)
+		return -ENOMEM;
+
+	for (i = 0; i < afe->memif_size; i++) {
+		afe->memif[i].data = &memif_data[i];
+		afe->memif[i].irq_usage = mt8901_afe_memif_const_irqs[i];
+		afe->memif[i].const_irq = 1;
+		afe->irqs[afe->memif[i].irq_usage].irq_occupyed = true;
+	}
+
+	irq_id = platform_get_irq(pdev, 0);
+	if (irq_id < 0)
+		return dev_err_probe(dev, irq_id, "no irq found");
+
+	/* init sub_dais */
+	INIT_LIST_HEAD(&afe->sub_dais);
+
+	for (i = 0; i < ARRAY_SIZE(dai_register_cbs); i++) {
+		ret = dai_register_cbs[i](afe);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "dai register i %d fail\n", i);
+	}
+
+	/* init dai_driver and component_driver */
+	ret = mtk_afe_combine_sub_dai(afe);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "mtk_afe_combine_sub_dai fail\n");
+
+	afe->mtk_afe_hardware = &mt8901_afe_hardware;
+	afe->memif_fs = mt8901_memif_fs;
+	afe->irq_fs = mt8901_irq_fs;
+	afe->memif_32bit_supported = 1;
+
+	platform_set_drvdata(pdev, afe);
+
+	afe->regmap = devm_regmap_init_mmio(&pdev->dev, afe->base_addr,
+					    &mt8901_afe_regmap_config);
+	if (IS_ERR(afe->regmap))
+		return PTR_ERR(afe->regmap);
+
+	/* always on clock */
+	ret = mt8901_afe_enable_main_clock(afe);
+	if (ret)
+		return ret;
+
+	ret = mt8901_afe_init_regs(afe);
+	if (ret) {
+		dev_err(dev, "afe init regs failed: %d\n", ret);
+		return ret;
+	}
+
+	ret = devm_request_threaded_irq(dev, irq_id, NULL,
+					mt8901_afe_irq_handler,
+					IRQF_ONESHOT,
+					"AFE_ISR_Handle", (void *)afe);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "could not request AFE IRQ\n");
+
+	ret = devm_snd_soc_register_component(dev, &mtk_afe_pcm_platform,
+					      afe->dai_drivers,
+					      afe->num_dai_drivers);
+	if (ret)
+		return dev_err_probe(dev, ret, "err_platform\n");
+
+	return 0;
+}
+
+/* ACPI HID of the MT8901 AFE */
+static const struct acpi_device_id mt8901_afe_acpi_match[] = {
+	{ "NVDA9022", 0 },
+	{ }
+};
+MODULE_DEVICE_TABLE(acpi, mt8901_afe_acpi_match);
+
+static struct platform_driver mt8901_afe_pcm_driver = {
+	.driver = {
+		   .name = "mt8901-audio",
+		   .acpi_match_table = ACPI_PTR(mt8901_afe_acpi_match),
+	},
+	.probe = mt8901_afe_pcm_dev_probe,
+};
+
+module_platform_driver(mt8901_afe_pcm_driver);
+
+MODULE_DESCRIPTION("MediaTek SoC AFE platform driver for ALSA 8901");
+MODULE_AUTHOR("Weiyi Hsieh <weiyi.hsieh@mediatek.com>");
+MODULE_AUTHOR("Trevor Wu <trevor.wu@mediatek.com>");
+MODULE_LICENSE("GPL");
-- 
2.45.2

