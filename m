Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983413;
	b=cipOQa7WZTvbkSJGltvcKrG4A5zK8pOBxTPtVNp75rgM3hK29QZO3r/riVTxcy7qifpm
	 +kVsol5PoIZB1kJh/gWKoHFIURl2f5lZUO0SYRcUK4vQo88T0DbZCSLMBzjKNJhRLFEST
	 LAZWmPVkinLreDd8fRqIQzruM7i8QzfvlshmPT6Yq4goM2MJKu80QDC54xJZ1UmbHQL4Q
	 QdtvHv1T5OjawrjOgp+oUZvwtEatPWISLAKaY+/sX3JdN1j8ZrMTA9VoLVMnAJe4ahr9T
	 qay0a6HFRzBon9/yqsf5Ogj0mDd6ig4o6HaIS5rf9UQF9bXHQptuqUliCxKydMtwF6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983413;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=660VkLocmKGgzgFfHrX3ZWgAezEpR64wIOb/tG5zC+M=;
	b=NHZSyrurMfW5pIAN45JaL+VNfvDuTZsy6C/KU5odsHuIrZCNhgksGFeiNpoU1jIMuroe
	 iQX2rK+Ay4OCGoW4hDV2y/LDLVO2xZfUl2dm3Act7vAjq163Fo+GsJmmhtjWxVRU1Sgi4
	 cs2lXzbpsy+fuqOfE1EtHLRezNdjwSIarHN1EwrLeFwU+mWh+zAIbz55x2XHK2PLnvyoG
	 kILSjwNeKsKijWtvhVy92QzVIqnv5FhDWwSN7XbCDKmybUgU0R0FsWlyHahZZ3iBBX8md
	 lzUXPMVAUkbuLWv6byDtmho0hPBv+dv8kU5Z4HFCLR4bHbSQlO5/5Trovx84wI2LtXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=h1LabZGy;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C63606A68A;
	Fri, 11 Dec 2026 10:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C63606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=h1LabZGy
X-UUID: 1ae4ea6af54a11f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=660VkLocmKGgzgFfHrX3ZWgAezEpR64wIOb/tG5zC+M=;
	b=h1LabZGyo1vL0VxmM2ge27Aqw3HWM1jgHI0p/m5atmD/VgA1bIfh61kqUbOfA/CDk9DD8acVBVCcnQ5tRF+Jipm05naFkEiA9TPkXhWHVoXwWpVBBLj+b7XYnCnz1V3QJVeueoM3df8vrqd4m9A8OxKPs/1SuuuWp9otSROoloI=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:5e0a2ea8-2a48-45c8-b8dc-bcedc7c64c8a,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:203e21c1-388d-4d42-8e10-c447c0712be5,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1ae4ea6af54a11f1a7aecdb2598be72c-20261211
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 329573370; Fri, 11 Dec 2026 18:03:25 +0800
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
Subject: [PATCH 13/15] ASoC: mediatek: mt8901: add SoundWire legacy machine driver
Date: Fri, 11 Dec 2026 18:03:18 +0800
Message-ID: <20261211100320.55882-14-trevor.wu@mediatek.com>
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

Add an ASoC machine driver for MT8901 boards whose codecs are
connected through SoundWire and that do not use a DSP. It builds the
DAI links from the SoundWire endpoints found through ACPI, using the
common SoundWire utilities.

The AFE platform component is named by the platform name that the
SoundWire manager passes in the machine description.

Co-developed-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 .../mediatek/mt8901/mt8901-sdw-legacy-mach.c  | 609 ++++++++++++++++++
 1 file changed, 609 insertions(+)
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c

diff --git a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
new file mode 100644
index 000000000000..8b27474e795d
--- /dev/null
+++ b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
@@ -0,0 +1,609 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * ALSA SoC machine driver for ACPI legacy path
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ *         Weiyi Hsieh <weiyi.hsieh@mediatek.com>
+ */
+
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/module.h>
+#include <sound/soc.h>
+#include <sound/soc-acpi.h>
+#include <sound/soc_sdw_utils.h>
+
+static int dmic_settle_ms = -1;
+module_param(dmic_settle_ms, int, 0644);
+MODULE_PARM_DESC(dmic_settle_ms,
+		 "ms to wait after SoundWire DMIC enable (-1 = per-codec default, 0 = disabled)");
+
+/* Per-codec SoundWire DMIC output settle time defaults */
+static const struct {
+	int part_id;
+	unsigned int settle_ms;
+} mt8901_sdw_dmic_settle[] = {
+	{ 0x712, 100 },		/* RT712VB (headset + DMIC) */
+};
+
+#define MT8901_SDW_MAX_LINKS 2
+#define PCM_STREAM_NUM (SNDRV_PCM_STREAM_LAST + 1)
+
+struct mtk_mc_ctx {
+	const char *afe_name;
+	unsigned int sdw_pin_index[MT8901_SDW_MAX_LINKS][PCM_STREAM_NUM];
+};
+
+static const struct snd_soc_dapm_route mt8901_card_routes[] = {
+	/* TX: AFE O-ports -> SDW PDIs (playback) */
+	{"PDI0",  NULL, "O148"}, {"PDI0",  NULL, "O149"},
+	{"PDI2",  NULL, "O150"}, {"PDI2",  NULL, "O151"},
+	{"PDI3",  NULL, "O152"}, {"PDI3",  NULL, "O153"},
+	{"PDI4",  NULL, "O154"}, {"PDI4",  NULL, "O155"},
+	{"PDI5",  NULL, "O156"}, {"PDI5",  NULL, "O157"},
+	{"PDI6",  NULL, "O158"}, {"PDI6",  NULL, "O159"},
+	{"PDI16", NULL, "O160"}, {"PDI16", NULL, "O161"},
+
+	/* RX: SDW PDIs -> AFE I-ports (capture) */
+	{"I166", NULL, "PDI1"},  {"I167", NULL, "PDI1"},
+	{"I168", NULL, "PDI7"},  {"I169", NULL, "PDI7"},
+	{"I170", NULL, "PDI8"},  {"I171", NULL, "PDI8"},
+	{"I172", NULL, "PDI9"},  {"I173", NULL, "PDI9"},
+	{"I174", NULL, "PDI10"}, {"I175", NULL, "PDI10"},
+	{"I176", NULL, "PDI11"}, {"I177", NULL, "PDI11"},
+	{"I178", NULL, "PDI12"}, {"I179", NULL, "PDI12"},
+	{"I180", NULL, "PDI13"}, {"I181", NULL, "PDI13"},
+	{"I182", NULL, "PDI14"}, {"I183", NULL, "PDI14"},
+	{"I184", NULL, "PDI15"}, {"I185", NULL, "PDI15"},
+	{"I186", NULL, "PDI17"}, {"I187", NULL, "PDI17"},
+};
+
+static unsigned int mt8901_sdw_dmic_settle_ms(struct snd_soc_pcm_runtime *rtd)
+{
+	struct snd_soc_dai_link *link = rtd->dai_link;
+	struct asoc_sdw_codec_info *info;
+	unsigned int settle = 0;
+	unsigned int ms;
+	int dai_index = 0;
+	int i, j;
+
+	for (i = 0; i < link->num_codecs; i++) {
+		info = asoc_sdw_find_codec_info_dai(link->codecs[i].dai_name,
+						    &dai_index);
+		if (!info ||
+		    info->dais[dai_index].dai_type != SOC_SDW_DAI_TYPE_MIC)
+			continue;
+		for (j = 0; j < ARRAY_SIZE(mt8901_sdw_dmic_settle); j++) {
+			if (info->part_id ==
+			    mt8901_sdw_dmic_settle[j].part_id) {
+				ms = mt8901_sdw_dmic_settle[j].settle_ms;
+				settle = max(settle, ms);
+				break;
+			}
+		}
+	}
+	return settle;
+}
+
+/*
+ * SoundWire DMIC output needs time to settle after channels are enabled.
+ * Apply the delay between DMIC enable and memif trigger.
+ */
+static int mt8901_sdw_trigger(struct snd_pcm_substream *substream, int cmd)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	unsigned int settle;
+	int ret;
+
+	ret = asoc_sdw_trigger(substream, cmd);
+	if (ret)
+		return ret;
+
+	if (cmd == SNDRV_PCM_TRIGGER_START &&
+	    substream->stream == SNDRV_PCM_STREAM_CAPTURE) {
+		settle = mt8901_sdw_dmic_settle_ms(rtd);
+
+		if (dmic_settle_ms >= 0)
+			settle = dmic_settle_ms;
+		if (settle)
+			msleep(settle);
+	}
+
+	return 0;
+}
+
+static const struct snd_soc_ops sdw_ops = {
+	.startup = asoc_sdw_startup,
+	.prepare = asoc_sdw_prepare,
+	.trigger = mt8901_sdw_trigger,
+	.hw_params = asoc_sdw_hw_params,
+	.hw_free = asoc_sdw_hw_free,
+	.shutdown = asoc_sdw_shutdown,
+};
+
+static const char * const type_strings[] = {
+	"SimpleJack", "SmartAmp", "SmartMic"};
+
+struct mtk_fe_dai {
+	/* AFE CPU DAI name, see mt8901-afe-pcm.c */
+	const char *dai_name;
+	/* 1 = playback FE, 0 = capture FE */
+	int playback;
+};
+
+static const struct mtk_fe_dai mt8901_fe_dais[] = {
+	{ "DL0",     1 },
+	{ "DL1",     1 },
+	{ "DL2",     1 },
+	{ "DL3",     1 },
+	{ "DL4",     1 },
+	{ "DL5",     1 },
+	{ "DL_24CH", 1 },
+	{ "UL0",     0 },
+	{ "UL1",     0 },
+	{ "UL2",     0 },
+	{ "UL3",     0 },
+	{ "UL4",     0 },
+	{ "UL5",     0 },
+	{ "VUL_CM0", 0 },
+	{ "VUL_CM1", 0 },
+	{ "VUL_CM2", 0 },
+};
+
+static int create_FE_dailinks(struct snd_soc_card *card,
+			      struct snd_soc_dai_link **dai_links)
+{
+	struct asoc_sdw_mc_private *ctx = snd_soc_card_get_drvdata(card);
+	struct mtk_mc_ctx *mtk_ctx = (struct mtk_mc_ctx *)ctx->private;
+	struct snd_soc_dai_link_component *platform;
+	struct device *dev = card->dev;
+	int i;
+
+	platform = devm_kzalloc(dev, sizeof(*platform), GFP_KERNEL);
+	if (!platform)
+		return -ENOMEM;
+	platform->name = mtk_ctx->afe_name;
+
+	for (i = 0; i < ARRAY_SIZE(mt8901_fe_dais); i++) {
+		const struct mtk_fe_dai *fe = &mt8901_fe_dais[i];
+		struct snd_soc_dai_link_component *cpus;
+		struct snd_soc_dai_link *link = *dai_links;
+
+		cpus = devm_kzalloc(dev, sizeof(*cpus), GFP_KERNEL);
+		if (!cpus)
+			return -ENOMEM;
+
+		/* CPU = AFE memif DAI; platform = AFE; codec = shared dummy. */
+		cpus->dai_name = fe->dai_name;
+
+		link->name = devm_kasprintf(dev, GFP_KERNEL, "%s_FE",
+					    fe->dai_name);
+		if (!link->name)
+			return -ENOMEM;
+		link->stream_name =
+			devm_kasprintf(dev, GFP_KERNEL, "%s %s",
+				       fe->dai_name,
+				       fe->playback ? "Playback" : "Capture");
+		if (!link->stream_name)
+			return -ENOMEM;
+
+		link->cpus          = cpus;
+		link->num_cpus      = 1;
+		link->codecs        = &snd_soc_dummy_dlc;
+		link->num_codecs    = 1;
+		link->platforms     = platform;
+		link->num_platforms = 1;
+
+		link->dynamic   = 1; /* DPCM front end */
+		link->nonatomic = 1; /* same as BE */
+		link->trigger[0] = SND_SOC_DPCM_TRIGGER_POST;
+		link->trigger[1] = SND_SOC_DPCM_TRIGGER_POST;
+		if (fe->playback)
+			link->playback_only = 1;
+		else
+			link->capture_only = 1;
+
+		(*dai_links)++;
+	}
+
+	return 0;
+}
+
+static int create_sdw_dailink(struct snd_soc_card *card,
+			      struct asoc_sdw_dailink *soc_dai,
+			      struct snd_soc_dai_link **dai_links,
+			      int *be_id,
+			      struct snd_soc_codec_conf **codec_conf)
+{
+	struct device *dev = card->dev;
+	struct asoc_sdw_mc_private *ctx = snd_soc_card_get_drvdata(card);
+	struct mtk_mc_ctx *mtk_ctx = (struct mtk_mc_ctx *)ctx->private;
+	struct asoc_sdw_endpoint *soc_end;
+	int stream;
+	int ret;
+
+	list_for_each_entry(soc_end, &soc_dai->endpoints, list) {
+		if (soc_end->name_prefix) {
+			(*codec_conf)->dlc.name = soc_end->codec_name;
+			(*codec_conf)->name_prefix = soc_end->name_prefix;
+			(*codec_conf)++;
+		}
+
+		if (soc_end->include_sidecar &&
+		    soc_end->codec_info &&
+		    soc_end->codec_info->add_sidecar) {
+			ret = soc_end->codec_info->add_sidecar(card, dai_links,
+							       codec_conf);
+			if (ret)
+				return ret;
+		}
+	}
+
+	for_each_pcm_streams(stream) {
+		static const char * const sdw_stream_name[] = {
+			"SDW%d-PLAYBACK",
+			"SDW%d-CAPTURE",
+			"SDW%d-PLAYBACK-%s",
+			"SDW%d-CAPTURE-%s",
+		};
+		struct snd_soc_dai_link_ch_map *codec_maps;
+		struct snd_soc_dai_link_component *codecs;
+		struct snd_soc_dai_link_component *cpus;
+		int num_cpus = hweight32(soc_dai->link_mask[stream]);
+		int num_codecs = soc_dai->num_devs[stream];
+		int playback, capture;
+		int cur_link = 0;
+		int i = 0, j = 0;
+		int dai_type;
+		char *name;
+		const int str_name_with_type_offset = 2;
+		int str_offset = stream;
+
+		if (!soc_dai->num_devs[stream])
+			continue;
+
+		soc_end = list_first_entry(&soc_dai->endpoints,
+					   struct asoc_sdw_endpoint, list);
+
+		*be_id = soc_end->dai_info->dailink[stream];
+		if (*be_id < 0) {
+			dev_err(dev, "Invalid dailink id %d\n", *be_id);
+			return -EINVAL;
+		}
+
+		/* create stream name according to first link id */
+		if (ctx->append_dai_type) {
+			str_offset += str_name_with_type_offset;
+			dai_type = soc_end->dai_info->dai_type;
+			if (dai_type >= ARRAY_SIZE(type_strings)) {
+				dev_err(dev, "Invalid dai_type %d\n", dai_type);
+				return -EINVAL;
+			}
+			name = devm_kasprintf(dev, GFP_KERNEL,
+					      sdw_stream_name[str_offset],
+					      ffs(soc_end->link_mask) - 1,
+					      type_strings[dai_type]);
+		} else {
+			name = devm_kasprintf(dev, GFP_KERNEL,
+					      sdw_stream_name[str_offset],
+					      ffs(soc_end->link_mask) - 1);
+		}
+		if (!name)
+			return -ENOMEM;
+
+		cpus = devm_kcalloc(dev, num_cpus, sizeof(*cpus), GFP_KERNEL);
+		if (!cpus)
+			return -ENOMEM;
+
+		codecs = devm_kcalloc(dev, num_codecs, sizeof(*codecs),
+				      GFP_KERNEL);
+		if (!codecs)
+			return -ENOMEM;
+
+		codec_maps = devm_kcalloc(dev, num_codecs, sizeof(*codec_maps),
+					  GFP_KERNEL);
+		if (!codec_maps)
+			return -ENOMEM;
+
+		list_for_each_entry(soc_end, &soc_dai->endpoints, list) {
+			if (!soc_end->dai_info->direction[stream])
+				continue;
+
+			if (cur_link != soc_end->link_mask) {
+				int link = ffs(soc_end->link_mask) - 1;
+				int pin;
+
+				if (link < 0 || link >= MT8901_SDW_MAX_LINKS) {
+					dev_err(dev, "Invalid link index %d",
+						link);
+					return -EINVAL;
+				}
+
+				pin = mtk_ctx->sdw_pin_index[link][stream]++;
+
+				cur_link = soc_end->link_mask;
+				if (stream == SNDRV_PCM_STREAM_PLAYBACK) {
+					cpus[i].dai_name =
+						devm_kasprintf(dev, GFP_KERNEL,
+							       "SDW%d_Playback%d",
+							       link, pin);
+				} else {
+					cpus[i].dai_name =
+						devm_kasprintf(dev, GFP_KERNEL,
+							       "SDW%d_Capture%d",
+							       link, pin);
+				}
+				if (!cpus[i].dai_name)
+					return -ENOMEM;
+				i++;
+			}
+
+			codec_maps[j].cpu = i - 1;
+			codec_maps[j].codec = j;
+
+			codecs[j].name = soc_end->codec_name;
+			codecs[j].dai_name = soc_end->dai_info->dai_name;
+			j++;
+		}
+
+		WARN_ON(i != num_cpus || j != num_codecs);
+
+		playback = (stream == SNDRV_PCM_STREAM_PLAYBACK);
+		capture = (stream == SNDRV_PCM_STREAM_CAPTURE);
+
+		asoc_sdw_init_dai_link(dev, *dai_links, be_id, name,
+				       playback, capture,
+				       cpus, num_cpus, &snd_soc_dummy_dlc,
+				       1, codecs, num_codecs,
+				       1, asoc_sdw_rtd_init, &sdw_ops);
+
+		(*dai_links)->nonatomic = true;
+		(*dai_links)->ch_maps = codec_maps;
+
+		list_for_each_entry(soc_end, &soc_dai->endpoints, list) {
+			if (soc_end->dai_info->init)
+				soc_end->dai_info->init(card, *dai_links,
+							soc_end->codec_info,
+							playback);
+		}
+
+		(*dai_links)++;
+	}
+
+	return 0;
+}
+
+static int create_sdw_dailinks(struct snd_soc_card *card,
+			       struct snd_soc_dai_link **dai_links, int *be_id,
+			       struct asoc_sdw_dailink *soc_dais,
+			       struct snd_soc_codec_conf **codec_conf)
+{
+	struct asoc_sdw_mc_private *ctx = snd_soc_card_get_drvdata(card);
+	struct mtk_mc_ctx *mtk_ctx = (struct mtk_mc_ctx *)ctx->private;
+	int ret, i, stream;
+
+	for (i = 0; i < MT8901_SDW_MAX_LINKS; i++)
+		for_each_pcm_streams(stream)
+			mtk_ctx->sdw_pin_index[i][stream] = 0;
+
+	/* generate DAI links by each sdw link */
+	while (soc_dais->initialised) {
+		int current_be_id = 0;
+
+		ret = create_sdw_dailink(card, soc_dais, dai_links,
+					 &current_be_id, codec_conf);
+		if (ret)
+			return ret;
+
+		/* Update the be_id to match the highest ID used for SDW link */
+		if (*be_id < current_be_id)
+			*be_id = current_be_id;
+
+		soc_dais++;
+	}
+
+	return 0;
+}
+
+static int soc_card_dai_links_create(struct snd_soc_card *card)
+{
+	struct device *dev = card->dev;
+	int sdw_be_num = 0;
+	struct asoc_sdw_mc_private *ctx = snd_soc_card_get_drvdata(card);
+	struct asoc_sdw_endpoint *soc_ends __free(kfree) = NULL;
+	struct asoc_sdw_dailink *soc_dais __free(kfree) = NULL;
+	struct snd_soc_aux_dev *soc_aux;
+	struct snd_soc_codec_conf *codec_conf;
+	struct snd_soc_dai_link *dai_links;
+	int num_devs = 0;
+	int num_ends = 0;
+	int num_confs;
+	int num_aux = 0;
+	int num_links;
+	int be_id = 0;
+	int ret;
+
+	ret = asoc_sdw_count_sdw_endpoints(card, &num_devs, &num_ends,
+					   &num_aux);
+	if (ret < 0) {
+		dev_err(dev, "failed to count sdw devices/endpoints: %d\n",
+			ret);
+		return ret;
+	}
+
+	/*
+	 * One codec_conf entry is consumed per surviving endpoint (each
+	 * endpoint of a multi-endpoint codec carries the name prefix), so the
+	 * budget must start from the endpoint count, not the device count.
+	 * asoc_sdw_parse_sdw_endpoints() decrements it for each endpoint it
+	 * skips. Same accounting as upstream sof_sdw.
+	 */
+	num_confs = num_ends;
+
+	/* One per DAI link, worst case is a DAI link for every endpoint */
+	soc_dais = kcalloc(num_ends, sizeof(*soc_dais), GFP_KERNEL);
+	if (!soc_dais)
+		return -ENOMEM;
+
+	/* One per endpoint, ie. each DAI on each codec/amp */
+	soc_ends = kcalloc(num_ends, sizeof(*soc_ends), GFP_KERNEL);
+	if (!soc_ends)
+		return -ENOMEM;
+
+	soc_aux = devm_kcalloc(dev, num_aux, sizeof(*soc_aux), GFP_KERNEL);
+	if (!soc_aux)
+		return -ENOMEM;
+
+	ret = asoc_sdw_parse_sdw_endpoints(dev, ctx, soc_aux, soc_dais,
+					   soc_ends, &num_confs);
+	if (ret < 0) {
+		dev_err(dev, "failed to parse sdw devices/endpoints: %d\n",
+			ret);
+		return ret;
+	}
+
+	sdw_be_num = ret;
+	dev_dbg(dev, "sdw be %d", sdw_be_num);
+
+	codec_conf = devm_kcalloc(dev, num_confs, sizeof(*codec_conf),
+				  GFP_KERNEL);
+	if (!codec_conf)
+		return -ENOMEM;
+
+	/* allocate FE + BE dailinks */
+	num_links = ARRAY_SIZE(mt8901_fe_dais) + sdw_be_num;
+	dai_links = devm_kcalloc(dev, num_links, sizeof(*dai_links),
+				 GFP_KERNEL);
+	if (!dai_links)
+		return -ENOMEM;
+
+	card->codec_conf = codec_conf;
+	card->num_configs = num_confs;
+	card->dai_link = dai_links;
+	card->num_links = num_links;
+
+	/* FE (AFE front ends) first, then BE (SoundWire). */
+	ret = create_FE_dailinks(card, &dai_links);
+	if (ret)
+		return ret;
+
+	/* SDW */
+	if (sdw_be_num) {
+		ret = create_sdw_dailinks(card, &dai_links, &be_id,
+					  soc_dais, &codec_conf);
+		if (ret)
+			return ret;
+	}
+
+	WARN_ON(codec_conf != card->codec_conf + card->num_configs);
+	WARN_ON(dai_links != card->dai_link + card->num_links);
+
+	return ret;
+}
+
+static int mt8901_card_probe(struct platform_device *pdev)
+{
+	struct snd_soc_acpi_mach *mach = dev_get_platdata(&pdev->dev);
+	struct snd_soc_card *card;
+	struct mtk_mc_ctx *mtk_ctx;
+	struct asoc_sdw_mc_private *ctx;
+	int amp_num = 0;
+	int i, ret;
+
+	mtk_ctx = devm_kzalloc(&pdev->dev, sizeof(*mtk_ctx), GFP_KERNEL);
+	if (!mtk_ctx)
+		return -ENOMEM;
+
+	ctx = devm_kzalloc(&pdev->dev, sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return -ENOMEM;
+	if (!mach || !mach->mach_params.platform)
+		return dev_err_probe(&pdev->dev, -EINVAL,
+				     "missing AFE platform name\n");
+	mtk_ctx->afe_name = mach->mach_params.platform;
+
+	ctx->codec_info_list_count = asoc_sdw_get_codec_info_list_count();
+	ctx->private = mtk_ctx;
+	card = &ctx->card;
+	card->dev = &pdev->dev;
+	card->name = "mt8901-sdw";
+	card->owner = THIS_MODULE;
+	card->late_probe = asoc_sdw_card_late_probe;
+	card->dapm_routes     = mt8901_card_routes;
+	card->num_dapm_routes = ARRAY_SIZE(mt8901_card_routes);
+
+	snd_soc_card_set_drvdata(card, ctx);
+
+	/* reset amp_num to ensure amp_num++ starts from 0 in each probe */
+	for (i = 0; i < ctx->codec_info_list_count; i++)
+		codec_info_list[i].amp_num = 0;
+
+	ret = soc_card_dai_links_create(card);
+	if (ret < 0) {
+		dev_err_probe(card->dev, ret,
+			      "soc_card_dai_links_create failed %d\n", ret);
+		goto err_ret;
+	}
+
+	/*
+	 * the default amp_num is zero for each codec and
+	 * amp_num will only be increased for active amp
+	 * codecs on used platform
+	 */
+	for (i = 0; i < ctx->codec_info_list_count; i++)
+		amp_num += codec_info_list[i].amp_num;
+
+	card->components = devm_kasprintf(card->dev, GFP_KERNEL,
+					  "cfg-amp:%d", amp_num);
+	if (!card->components) {
+		ret = -ENOMEM;
+		goto err_ret;
+	}
+
+	/* Register the card */
+	ret = devm_snd_soc_register_card(card->dev, card);
+	if (ret) {
+		dev_err_probe(card->dev, ret,
+			      "snd_soc_register_card failed %d\n", ret);
+		goto err_ret;
+	}
+
+	platform_set_drvdata(pdev, card);
+
+	return 0;
+
+err_ret:
+	asoc_sdw_mc_dailink_exit_loop(card);
+	return ret;
+}
+
+static void mt8901_card_remove(struct platform_device *pdev)
+{
+	struct snd_soc_card *card = platform_get_drvdata(pdev);
+
+	asoc_sdw_mc_dailink_exit_loop(card);
+}
+
+static const struct platform_device_id mc_id_table[] = {
+	{ "mtk_sdw_mc", },
+	{}
+};
+MODULE_DEVICE_TABLE(platform, mc_id_table);
+
+static struct platform_driver soc_sdw_driver = {
+	.driver = {
+		.name = "mtk_sdw_mc",
+		.pm = &snd_soc_pm_ops,
+	},
+	.probe = mt8901_card_probe,
+	.remove = mt8901_card_remove,
+	.id_table = mc_id_table,
+};
+
+module_platform_driver(soc_sdw_driver);
+
+MODULE_DESCRIPTION("MediaTek SoundWire legacy MT8901 machine driver");
+MODULE_AUTHOR("Trevor Wu <trevor.wu@mediatek.com>");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("SND_SOC_SDW_UTILS");
-- 
2.45.2

