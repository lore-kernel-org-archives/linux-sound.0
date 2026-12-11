Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983413;
	b=zHKcHGx3gLZ5Ixc4tVQ2UK5EhpH3dsVx0Lr2dltveJZu765uuIXefnVCjM1EwfPHpidX
	 zC0r2ZQVry6JrT/QqkWhNDyXk2FmuvINTABv8L5ipkWzcfWqzEQv12xr08A3pliSpXlYF
	 bZLI6ax942UvG1qStQHdvIMbqjMKj89aTh0M8CygytStMqago27ypA2GOIrIttBzbHoaj
	 sp0ROn3skjRnWwv0UiEJgeBxAzyYfbaKRBmVUILR7uHYfP1gPuQXb3lL6y7M1Mg84bkgW
	 BbNvVFc4GjzRkHNmfxrYD/YoOBp2l44n+vnTN4PdFh+A8THSeeI/+DB4v8pKtn98BYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983413;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=TVbJB7udG2MbuwyoCKo/W9/9UMPjTK/8MpIvMtilFEM=;
	b=TKSTFuaepbkXKkJmqTTZku44Es5FJA57SrkGT3xAfSS4oeqD1YIXz05eZE0AHHsH7qke
	 uzDIXhXehrZ8oU7h/Sp9n5JfgpFkV/UMaKJ2vScqlmCY/c1N793Wv7ptFUbFyzyCE5Tsj
	 k6f28tZLvCPKXQiEQK+5nP8clCCszTy6TLBVNRx+qUku/M7/T5f8nlUyPgNWFLcKHUlAm
	 O4wV8/gCoKszPUz0uh49cOHOE2qgRGsGVKb2ImEm1JvEYTsulTQXfAqMwoRpPbfqzYC4d
	 pNkGn0cXhXSCkfPUhzmpF9zWhmoOgQmUroaGKVQnWopmM4dfzxBjR1pOnuDZ2HTgo6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=OSVoPsfA;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38920606A689;
	Fri, 11 Dec 2026 10:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38920606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=OSVoPsfA
X-UUID: 1a5e3218f54a11f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=TVbJB7udG2MbuwyoCKo/W9/9UMPjTK/8MpIvMtilFEM=;
	b=OSVoPsfAC1COkBgNpERvzX91TK1Or81A9Mxn9fuftNYZ8/DNOjlHSfa0tV5d5mdTZoSxAXDLdcgM5dXTHCtQumv7ewHbRpVBCj3BBZUshkJCsvgUCQrWcjwt0kQwjWcQyVKqdMGG0U7XElnkd6aztS7zKvgmTutkB0BE4Zdrhzc=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:98421ecd-c3b3-42c2-a5fb-20b6e42d74c6,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:b903f69b-d9d5-464e-824c-a4a932ae5fff,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1a5e3218f54a11f1a7aecdb2598be72c-20261211
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 973080568; Fri, 11 Dec 2026 18:03:24 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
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
Subject: [PATCH 08/15] ASoC: mediatek: mt8901: add front-end DAIs
Date: Fri, 11 Dec 2026 18:03:13 +0800
Message-ID: <20261211100320.55882-9-trevor.wu@mediatek.com>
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

Add the front-end DAI operations (startup, hw_params and trigger),
the supported PCM rates and formats, and the DAI drivers of the
downlink, uplink and channel merge uplink memory interfaces.

Co-developed-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/mt8901/mt8901-afe-common.h |  33 ++
 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c    | 333 ++++++++++++++++++
 2 files changed, 366 insertions(+)

diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-common.h b/sound/soc/mediatek/mt8901/mt8901-afe-common.h
index 041dee44bda2..4b3c1ae743e3 100644
--- a/sound/soc/mediatek/mt8901/mt8901-afe-common.h
+++ b/sound/soc/mediatek/mt8901/mt8901-afe-common.h
@@ -40,10 +40,43 @@ enum {
 	MT8901_DAI_NUM = (MT8901_DAI_END - MT8901_DAI_START),
 };
 
+enum {
+	MT8901_AFE_IRQ_0 = 0,
+	MT8901_AFE_IRQ_1,
+	MT8901_AFE_IRQ_2,
+	MT8901_AFE_IRQ_3,
+	MT8901_AFE_IRQ_4,
+	MT8901_AFE_IRQ_5,
+	MT8901_AFE_IRQ_6,
+	MT8901_AFE_IRQ_7,
+	MT8901_AFE_IRQ_8,
+	MT8901_AFE_IRQ_9,
+	MT8901_AFE_IRQ_10,
+	MT8901_AFE_IRQ_11,
+	MT8901_AFE_IRQ_12,
+	MT8901_AFE_IRQ_13,
+	MT8901_AFE_IRQ_14,
+	MT8901_AFE_IRQ_15,
+	MT8901_AFE_IRQ_16,
+	MT8901_AFE_IRQ_17,
+	MT8901_AFE_IRQ_18,
+	MT8901_AFE_IRQ_19,
+	MT8901_AFE_IRQ_20,
+	MT8901_AFE_IRQ_21,
+	MT8901_AFE_IRQ_NUM,
+};
+
 struct mtk_dai_memif_irq_priv {
 	unsigned int asys_timing_sel;
 };
 
+struct mt8901_afe_private {
+	struct mtk_dai_memif_irq_priv irq_priv[MT8901_AFE_IRQ_NUM];
+
+	/* dai */
+	void *dai_priv[MT8901_DAI_NUM];
+};
+
 int mt8901_afe_fs_timing(struct device *dev, unsigned int rate);
 
 #endif
diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
index 3b20c02e58f3..854cf14abc4c 100644
--- a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
+++ b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
@@ -7,12 +7,19 @@
  *         Weiyi Hsieh <weiyi.hsieh@mediatek.com>
  */
 
+#include <linux/delay.h>
+#include <sound/pcm_params.h>
 #include "mt8901-afe-common.h"
 #include "mt8901-reg.h"
+#include "../common/mtk-afe-fe-dai.h"
 
 #define MICROSECONDS_PER_SECOND (1000000UL)
+#define STEREO_CH 2
 #define CLK_RATE_26M		26000000
 #define CM_UPDATE_CNT_OFFSET	10
+#define MT8901_CM0_MAX_CH 8
+#define MT8901_CM1_MAX_CH 16
+#define MT8901_CM2_MAX_CH 32
 
 /* experience values */
 #define IO_INTF_DELAY_IN_SAMPLES 3
@@ -20,6 +27,25 @@
 #define CHANNEL_MERGE_DELAY_IN_SAMPLES 1
 #define INTERCONN_DELAY_IN_SAMPLES 1
 
+#define MTK_PCM_RATES (SNDRV_PCM_RATE_8000_48000 |\
+		       SNDRV_PCM_RATE_88200 |\
+		       SNDRV_PCM_RATE_96000 |\
+		       SNDRV_PCM_RATE_176400 |\
+		       SNDRV_PCM_RATE_192000 |\
+		       SNDRV_PCM_RATE_352800 |\
+		       SNDRV_PCM_RATE_384000)
+
+#define MTK_PCM_FORMATS (SNDRV_PCM_FMTBIT_S16_LE |\
+			 SNDRV_PCM_FMTBIT_S24_LE |\
+			 SNDRV_PCM_FMTBIT_S32_LE)
+
+struct mtk_dai_memif_priv {
+	unsigned int fs_timing;
+	unsigned int domain;
+	unsigned int minlen;
+	unsigned int maxlen;
+};
+
 struct mt8901_afe_rate {
 	unsigned int rate;
 	unsigned int reg_value;
@@ -441,3 +467,310 @@ static unsigned long mt8901_get_prefetch_delay(struct mtk_base_afe *afe,
 
 	return delay_us;
 }
+
+static int mt8901_afe_fe_hw_params(struct snd_pcm_substream *substream,
+				   struct snd_pcm_hw_params *params,
+				   struct snd_soc_dai *dai)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct mtk_base_afe *afe = snd_soc_dai_get_drvdata(dai);
+	struct mt8901_afe_private *afe_priv = afe->platform_priv;
+	int id = snd_soc_rtd_to_cpu(rtd, 0)->id;
+	const struct mt8901_afe_channel_merge *cm = mt8901_afe_found_cm(dai);
+	struct mtk_dai_memif_priv *memif_priv = afe_priv->dai_priv[id];
+	unsigned int channels = params_channels(params);
+	unsigned int rate = params_rate(params);
+	unsigned int domain = memif_priv->domain;
+	int ret;
+
+	/* only the UL memifs behind a channel merge have a cm */
+	if (cm) {
+		ret = mt8901_afe_config_cm(afe, cm, channels, rate, domain);
+		if (ret)
+			return ret;
+	}
+
+	mt8901_memif_set_domain(afe, id, domain);
+
+	mt8901_memif_set_minlen(afe, id, memif_priv->minlen);
+
+	mt8901_memif_set_maxlen(afe, id, memif_priv->maxlen);
+
+	return mtk_afe_fe_hw_params(substream, params, dai);
+}
+
+static int mt8901_afe_fe_trigger(struct snd_pcm_substream *substream, int cmd,
+				 struct snd_soc_dai *dai)
+{
+	struct mtk_base_afe *afe = snd_soc_dai_get_drvdata(dai);
+	const struct mt8901_afe_channel_merge *cm = mt8901_afe_found_cm(dai);
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct snd_pcm_runtime * const runtime = substream->runtime;
+	int id = snd_soc_rtd_to_cpu(rtd, 0)->id;
+	struct mtk_base_afe_memif *memif = &afe->memif[id];
+	struct mtk_base_afe_irq *irqs = &afe->irqs[memif->irq_usage];
+	const struct mtk_base_irq_data *irq_data = irqs->irq_data;
+	unsigned int counter = runtime->period_size;
+	struct mt8901_afe_private *afe_priv = afe->platform_priv;
+	struct mtk_dai_memif_priv *memif_priv = afe_priv->dai_priv[id];
+	int fs;
+	int ret;
+
+	switch (cmd) {
+	case SNDRV_PCM_TRIGGER_START:
+	case SNDRV_PCM_TRIGGER_RESUME:
+		/* set irq fs */
+		fs = afe->irq_fs(substream, runtime->rate);
+		if (fs < 0)
+			return -EINVAL;
+
+		ret = mtk_memif_set_enable(afe, id);
+		if (ret) {
+			dev_err(afe->dev,
+				"%s(), error, id %d, memif enable, ret %d\n",
+				__func__, id, ret);
+			return ret;
+		}
+
+		mt8901_afe_enable_cm(afe, cm, true);
+
+		mt8901_afe_irq_configure(afe, id, fs, memif_priv->domain,
+					 counter);
+
+		/* delay for uplink */
+		if (substream->stream == SNDRV_PCM_STREAM_CAPTURE) {
+			unsigned long prefetch_delay =
+				mt8901_get_prefetch_delay(afe, id,
+							  memif_priv->minlen,
+							  runtime->rate,
+							  runtime->channels,
+							  runtime->sample_bits);
+
+			udelay(prefetch_delay);
+		}
+
+		/* enable interrupt */
+		mt8901_afe_irq_enable(afe, irq_data);
+		return 0;
+	case SNDRV_PCM_TRIGGER_STOP:
+	case SNDRV_PCM_TRIGGER_SUSPEND:
+		mt8901_afe_enable_cm(afe, cm, false);
+
+		ret = mtk_memif_set_disable(afe, id);
+		if (ret)
+			dev_err(afe->dev,
+				"%s(), error, id %d, memif enable, ret %d\n",
+				__func__, id, ret);
+
+		/* disable interrupt */
+		mt8901_afe_irq_disable(afe, irq_data);
+		return ret;
+	default:
+		return -EINVAL;
+	}
+}
+
+static const struct snd_soc_dai_ops mt8901_afe_fe_dai_ops = {
+	.startup	= mtk_afe_fe_startup,
+	.shutdown	= mtk_afe_fe_shutdown,
+	.hw_params	= mt8901_afe_fe_hw_params,
+	.hw_free	= mtk_afe_fe_hw_free,
+	.prepare	= mtk_afe_fe_prepare,
+	.trigger	= mt8901_afe_fe_trigger,
+};
+
+static struct snd_soc_dai_driver mt8901_memif_dai_driver[] = {
+	/* FE DAIs: memory interfaces to CPU */
+	{
+		.name = "DL0",
+		.id = MT8901_AFE_MEMIF_DL0,
+		.playback = {
+			.stream_name = "DL0",
+			.channels_min = 1,
+			.channels_max = STEREO_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "DL1",
+		.id = MT8901_AFE_MEMIF_DL1,
+		.playback = {
+			.stream_name = "DL1",
+			.channels_min = 1,
+			.channels_max = STEREO_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "DL2",
+		.id = MT8901_AFE_MEMIF_DL2,
+		.playback = {
+			.stream_name = "DL2",
+			.channels_min = 1,
+			.channels_max = STEREO_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "DL3",
+		.id = MT8901_AFE_MEMIF_DL3,
+		.playback = {
+			.stream_name = "DL3",
+			.channels_min = 1,
+			.channels_max = STEREO_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "DL4",
+		.id = MT8901_AFE_MEMIF_DL4,
+		.playback = {
+			.stream_name = "DL4",
+			.channels_min = 1,
+			.channels_max = STEREO_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "DL5",
+		.id = MT8901_AFE_MEMIF_DL5,
+		.playback = {
+			.stream_name = "DL5",
+			.channels_min = 1,
+			.channels_max = STEREO_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "DL_24CH",
+		.id = MT8901_AFE_MEMIF_DL_24CH_0,
+		.playback = {
+			.stream_name = "DL_24CH",
+			.channels_min = 1,
+			.channels_max = MT8901_CM0_MAX_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "UL0",
+		.id = MT8901_AFE_MEMIF_UL0,
+		.capture = {
+			.stream_name = "UL0",
+			.channels_min = 1,
+			.channels_max = STEREO_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "UL1",
+		.id = MT8901_AFE_MEMIF_UL1,
+		.capture = {
+			.stream_name = "UL1",
+			.channels_min = 1,
+			.channels_max = STEREO_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "UL2",
+		.id = MT8901_AFE_MEMIF_UL2,
+		.capture = {
+			.stream_name = "UL2",
+			.channels_min = 1,
+			.channels_max = STEREO_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "UL3",
+		.id = MT8901_AFE_MEMIF_UL3,
+		.capture = {
+			.stream_name = "UL3",
+			.channels_min = 1,
+			.channels_max = STEREO_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "UL4",
+		.id = MT8901_AFE_MEMIF_UL4,
+		.capture = {
+			.stream_name = "UL4",
+			.channels_min = 1,
+			.channels_max = STEREO_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "UL5",
+		.id = MT8901_AFE_MEMIF_UL5,
+		.capture = {
+			.stream_name = "UL5",
+			.channels_min = 1,
+			.channels_max = STEREO_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "VUL_CM0",
+		.id = MT8901_AFE_MEMIF_VUL_CM0,
+		.capture = {
+			.stream_name = "VUL_CM0",
+			.channels_min = 1,
+			.channels_max = MT8901_CM0_MAX_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "VUL_CM1",
+		.id = MT8901_AFE_MEMIF_VUL_CM1,
+		.capture = {
+			.stream_name = "VUL_CM1",
+			.channels_min = 1,
+			.channels_max = MT8901_CM1_MAX_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+	{
+		.name = "VUL_CM2",
+		.id = MT8901_AFE_MEMIF_VUL_CM2,
+		.capture = {
+			.stream_name = "VUL_CM2",
+			.channels_min = 1,
+			.channels_max = MT8901_CM2_MAX_CH,
+			.rates = MTK_PCM_RATES,
+			.formats = MTK_PCM_FORMATS,
+		},
+		.ops = &mt8901_afe_fe_dai_ops,
+	},
+};
-- 
2.45.2

