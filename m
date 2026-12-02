Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.251.158.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178146;
	b=O19Pkv6/JF2LuDMKDSiowXh7NFl+lP92P1yzTJ3BG6c7cGawWWv2L2CT/3c6zYsueAL4
	 f9cas8AVnKSumZvMSr3v9V3lcdeNQfrKIoHpA6oERziN3o3fod4F7DyFevIPSBQ5hL28F
	 B0uqlV1A7JwdeQM76qMsjA5rsbK2KoTcw0d5jIV60xep9rUngHniVNrqZo/LTcDz9PZz4
	 Z40yYu5s74I6aOBwVEevZx7OSiul/5TH5evKZvAd+FMyqMuBHxtQXlrJRfjbsenDFsaNu
	 JaGf9ULNpNOK2hz7RBFBo+GxOaU4p/mJykOWcu1LGZY7YgTHsp41Y3Y2XjVsa+ivcNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178146;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=q310IukHi1B4OCs3lS4zQQGmLjBVutqtI5EEDAq3lfM=;
	b=CKa+8O1igy2e4qWEgILED6sCfrcok1NggQP+VB+wN1EEF+s9cHGSKytP8WGopeDpwl3O
	 F28af/f4+a/U55Kw1TUdT/lOeIbaY26vrCQ2UZH748NZWkVws2rsJECBS926kh9g6ojqe
	 RpoXUsNplrRm2Bl5Sk6cUAwMmivazWR4hsjHX4zNsqlwk5tZ+83dyskKhRw3pXAveTuxy
	 sIb6xRCQWiCCxWQ5KF7dnIWm7Ni05d4un2MDB5ArcelRWQhIt8kHwayn5/vuDNTskApa3
	 /fEPjtRYl8eFsStclePTijVcoXjYSrB6KxkiTkSXGx+bNcNW3LPWlrF9klNKYmF8uaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=senarytech.com;
	spf=pass smtp.mailfrom=senarytech.com;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b="EGIY/rIo";
	arc=none smtp.remote-ip=47.251.158.237
Received: from mail-m158237.netease.com (mail-m158237.netease.com [47.251.158.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C38606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 02:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=senarytech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=senarytech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=EGIY/rIo
Received: from Wangqianghua.localdomain (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56c097dbb;
	Wed, 2 Dec 2026 10:22:13 +0800 (GMT+08:00)
From: Qianghua Wang <qianghua.wang@senarytech.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	bo liu <bo.liu@senarytech.com>,
	Qianghua Wang <qianghua.wang@senarytech.com>
Subject: [PATCH v3 2/3] ASoC: sdw_utils: add SN622x codec_info and DAPM hooks
Date: Wed,  2 Dec 2026 10:22:08 +0800
Message-ID: <20261202022209.77448-3-qianghua.wang@senarytech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202022209.77448-1-qianghua.wang@senarytech.com>
References: <20261202022209.77448-1-qianghua.wang@senarytech.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2348f430109d8kunmf567d604db0476
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHxlIVklMGUxCQhhOSktJH1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVKS0
	hKT0hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=EGIY/rIov55sTZ+4gVlz92XguOZUCDZEr1A3kkv83Z2teWQsCtYSQ9E3N6wyQbdrWH1iFZUtMrZhiGX+CIe0gdidivYGbQP29vXQvUNDcbXSgIoUYJzWuflEEf3XvFRDFm/Q1g2KhwJMKno2h/ssHnfJp/XEP1fSCXSYxhvhZNY=; c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=q310IukHi1B4OCs3lS4zQQGmLjBVutqtI5EEDAq3lfM=;
	h=date:mime-version:subject:message-id:from;

Register SN6220/SN6224 part_id entries (0x184c/0x6220 and 0x1850/0x6224) in
codec_info_list, add sn622x speaker DAPM routes, and use dynamic name_prefix
for Senary DMIC card routing (senary_dmic widgets/controls shared with SN624x).

Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>
---
 sound/soc/sdw_utils/soc_sdw_senary_amp.c  |   2 +
 sound/soc/sdw_utils/soc_sdw_senary_dmic.c |  28 +--
 sound/soc/sdw_utils/soc_sdw_senary_sdca.c |   9 +-
 sound/soc/sdw_utils/soc_sdw_utils.c       | 201 ++++++++++++++++++++--
 4 files changed, 209 insertions(+), 31 deletions(-)

diff --git a/sound/soc/sdw_utils/soc_sdw_senary_amp.c b/sound/soc/sdw_utils/soc_sdw_senary_amp.c
index 9370402ab..3cfc41b7a 100644
--- a/sound/soc/sdw_utils/soc_sdw_senary_amp.c
+++ b/sound/soc/sdw_utils/soc_sdw_senary_amp.c
@@ -25,11 +25,13 @@ int asoc_sdw_senary_amp_exit(struct snd_soc_card *card, struct snd_soc_dai_link
 	if (ctx->amp_dev1) {
 		device_remove_software_node(ctx->amp_dev1);
 		put_device(ctx->amp_dev1);
+		ctx->amp_dev1 = NULL;
 	}
 
 	if (ctx->amp_dev2) {
 		device_remove_software_node(ctx->amp_dev2);
 		put_device(ctx->amp_dev2);
+		ctx->amp_dev2 = NULL;
 	}
 
 	return 0;
diff --git a/sound/soc/sdw_utils/soc_sdw_senary_dmic.c b/sound/soc/sdw_utils/soc_sdw_senary_dmic.c
index 725f4658e..82e9a8b34 100644
--- a/sound/soc/sdw_utils/soc_sdw_senary_dmic.c
+++ b/sound/soc/sdw_utils/soc_sdw_senary_dmic.c
@@ -10,11 +10,6 @@
 #include <sound/soc-dapm.h>
 #include <sound/soc_sdw_utils.h>
 
-/* Card pin "Dmic" → codec input (name_prefix + " DMIC") */
-static const struct snd_soc_dapm_route senary_dmic_map[] = {
-	{ "sn624x DMIC", NULL, "Dmic" },
-};
-
 static const struct snd_soc_dapm_route senary_dmic_map_bare[] = {
 	{ "DMIC", NULL, "Dmic" },
 };
@@ -24,21 +19,34 @@ int asoc_sdw_senary_dmic_rtd_init(struct snd_soc_pcm_runtime *rtd, struct snd_so
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
 	struct snd_soc_component *component;
+	struct snd_soc_dapm_route route;
+	char *codec_dmic;
 	char *mic_name;
 	int ret;
 
 	component = dai->component;
 
 	if (component->name_prefix) {
-		ret = snd_soc_dapm_add_routes(dapm, senary_dmic_map,
-					      ARRAY_SIZE(senary_dmic_map));
+		codec_dmic = devm_kasprintf(card->dev, GFP_KERNEL, "%s DMIC",
+					    component->name_prefix);
+		if (!codec_dmic)
+			return -ENOMEM;
+		route = (struct snd_soc_dapm_route){ codec_dmic, NULL, "Dmic" };
+		ret = snd_soc_dapm_add_routes(dapm, &route, 1);
 		mic_name = devm_kstrdup(card->dev, component->name_prefix, GFP_KERNEL);
 	} else {
-		dev_warn(card->dev, "sn624x dmic: component %s has no name_prefix\n",
+		const char *name = component->name;
+
+		dev_warn(card->dev, "senary dmic: component %s has no name_prefix\n",
 			 component->name);
 		ret = snd_soc_dapm_add_routes(dapm, senary_dmic_map_bare,
 					      ARRAY_SIZE(senary_dmic_map_bare));
-		mic_name = devm_kstrdup(card->dev, "sn624x", GFP_KERNEL);
+		if (name && name[0])
+			mic_name = devm_kstrdup(card->dev, name, GFP_KERNEL);
+		else if (dai->name)
+			mic_name = devm_kstrdup(card->dev, dai->name, GFP_KERNEL);
+		else
+			mic_name = NULL;
 	}
 	if (ret) {
 		dev_err(card->dev, "senary dmic map addition failed: %d\n", ret);
@@ -57,4 +65,4 @@ int asoc_sdw_senary_dmic_rtd_init(struct snd_soc_pcm_runtime *rtd, struct snd_so
 
 	return 0;
 }
-EXPORT_SYMBOL_NS(asoc_sdw_senary_dmic_rtd_init, "SND_SOC_SDW_UTILS");
+EXPORT_SYMBOL_NS(asoc_sdw_senary_dmic_rtd_init, "SND_SOC_SDW_UTILS");
\ No newline at end of file
diff --git a/sound/soc/sdw_utils/soc_sdw_senary_sdca.c b/sound/soc/sdw_utils/soc_sdw_senary_sdca.c
index 0adde845a..9c51d8588 100644
--- a/sound/soc/sdw_utils/soc_sdw_senary_sdca.c
+++ b/sound/soc/sdw_utils/soc_sdw_senary_sdca.c
@@ -22,6 +22,10 @@ static const struct snd_soc_dapm_route sn624x_spk_map_bare[] = {
 	{ "Speaker", NULL, "SPK" },
 };
 
+static const struct snd_soc_dapm_route sn622x_spk_map[] = {
+	{ "Speaker", NULL, "sn622x SPK" },
+};
+
 /* Structure to map codec names to respective route arrays and sizes */
 struct codec_route_map {
 	const char *codec_name;
@@ -31,6 +35,7 @@ struct codec_route_map {
 
 /* Codec route maps array */
 static const struct codec_route_map codec_routes[] = {
+	{ "sn622x", sn622x_spk_map, ARRAY_SIZE(sn622x_spk_map) },
 	{ "sn624x", sn624x_spk_map, ARRAY_SIZE(sn624x_spk_map) },
 };
 
@@ -60,10 +65,10 @@ int asoc_sdw_senary_sdca_spk_rtd_init(struct snd_soc_pcm_runtime *rtd, struct sn
 
 	/*
 	 * No name_prefix means the codec widgets were created as "SPK",
-	 * not "sn624x SPK". DAI name is still sn624x-sdca-aif2.
+	 * not "<prefix> SPK" (e.g. sn624x SPK / sn622x SPK).
 	 */
 	if (!dai->component->name_prefix) {
-		dev_warn(rtd->dev, "sn624x spk: component %s has no name_prefix\n",
+		dev_warn(rtd->dev, "senary spk: component %s has no name_prefix\n",
 			 dai->component->name);
 		routes = sn624x_spk_map_bare;
 		nroutes = ARRAY_SIZE(sn624x_spk_map_bare);
diff --git a/sound/soc/sdw_utils/soc_sdw_utils.c b/sound/soc/sdw_utils/soc_sdw_utils.c
index fefc4d7f5..f7d801d5b 100644
--- a/sound/soc/sdw_utils/soc_sdw_utils.c
+++ b/sound/soc/sdw_utils/soc_sdw_utils.c
@@ -17,12 +17,12 @@ static const struct snd_soc_dapm_widget generic_dmic_widgets[] = {
 	SND_SOC_DAPM_MIC("DMIC", NULL),
 };
 
-/* Senary SN624x UCM uses CaptureMixerElem "Dmic"; keep separate from generic DMIC. */
-static const struct snd_soc_dapm_widget sn624x_dmic_widgets[] = {
+/* Senary SN622x/SN624x: UCM "Dmic" + Dmic Switch (not generic "DMIC"). */
+static const struct snd_soc_dapm_widget senary_dmic_widgets[] = {
 	SND_SOC_DAPM_MIC("Dmic", NULL),
 };
 
-static const struct snd_kcontrol_new sn624x_dmic_controls[] = {
+static const struct snd_kcontrol_new senary_dmic_controls[] = {
 	SOC_DAPM_PIN_SWITCH("Dmic"),
 };
 
@@ -1537,10 +1537,10 @@ struct asoc_sdw_codec_info codec_info_list[] = {
 				.dai_type = SOC_SDW_DAI_TYPE_MIC,
 				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
 				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
-				.widgets = sn624x_dmic_widgets,
-				.num_widgets = ARRAY_SIZE(sn624x_dmic_widgets),
-				.controls = sn624x_dmic_controls,
-				.num_controls = ARRAY_SIZE(sn624x_dmic_controls),
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
 				.quirk = SOC_SDW_CODEC_MIC,
 				.quirk_exclude = true,
 			},
@@ -1588,10 +1588,10 @@ struct asoc_sdw_codec_info codec_info_list[] = {
 				.dai_type = SOC_SDW_DAI_TYPE_MIC,
 				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
 				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
-				.widgets = sn624x_dmic_widgets,
-				.num_widgets = ARRAY_SIZE(sn624x_dmic_widgets),
-				.controls = sn624x_dmic_controls,
-				.num_controls = ARRAY_SIZE(sn624x_dmic_controls),
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
 				.quirk = SOC_SDW_CODEC_MIC,
 				.quirk_exclude = true,
 			},
@@ -1639,10 +1639,10 @@ struct asoc_sdw_codec_info codec_info_list[] = {
 				.dai_type = SOC_SDW_DAI_TYPE_MIC,
 				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
 				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
-				.widgets = sn624x_dmic_widgets,
-				.num_widgets = ARRAY_SIZE(sn624x_dmic_widgets),
-				.controls = sn624x_dmic_controls,
-				.num_controls = ARRAY_SIZE(sn624x_dmic_controls),
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
 				.quirk = SOC_SDW_CODEC_MIC,
 				.quirk_exclude = true,
 			},
@@ -1690,16 +1690,179 @@ struct asoc_sdw_codec_info codec_info_list[] = {
 				.dai_type = SOC_SDW_DAI_TYPE_MIC,
 				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
 				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
-				.widgets = sn624x_dmic_widgets,
-				.num_widgets = ARRAY_SIZE(sn624x_dmic_widgets),
-				.controls = sn624x_dmic_controls,
-				.num_controls = ARRAY_SIZE(sn624x_dmic_controls),
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
 				.quirk = SOC_SDW_CODEC_MIC,
 				.quirk_exclude = true,
 			},
 		},
 		.dai_num = 3,
 	},
+	/*
+	 * Senary SN622x: speaker amp + DMIC only (no UAJ jack).
+	 * SN6220 and SN6224 share topology; only SoundWire part_id differs.
+	 *
+	 * Silicone/ACPI may report either encoding (both observed in the field):
+	 *   SN624x-style part digits: SN6220 -> 0x6220, SN6224 -> 0x6224
+	 *     (same rule as SN6244 part_id 0x6244 in the table above).
+	 *   Decimal-as-value: SN6220 -> 0x184c (6220), SN6224 -> 0x1850 (6224).
+	 * One row per (vendor_id, part_id) pair — asoc_sdw_find_codec_info_part()
+	 * matches exactly. Do not use 0x1864 (6244 decimal, SN624x).
+	 */
+	/* SN6220, part_id 0x184c */
+	{
+		.vendor_id = 0x0496,
+		.part_id = 0x184c,
+		.name_prefix = "sn622x",
+		.ignore_internal_dmic = true,
+		.dais = {
+			{
+				.direction = {true, false},
+				.dai_name = "sn622x-sdca-aif",
+				.component_name = "sn622x",
+				.dai_type = SOC_SDW_DAI_TYPE_AMP,
+				.dailink = {SOC_SDW_AMP_OUT_DAI_ID, SOC_SDW_UNUSED_DAI_ID},
+				.init = asoc_sdw_senary_amp_init,
+				.rtd_init = asoc_sdw_senary_sdca_spk_rtd_init,
+				.controls = generic_spk_controls,
+				.num_controls = ARRAY_SIZE(generic_spk_controls),
+				.widgets = generic_spk_widgets,
+				.num_widgets = ARRAY_SIZE(generic_spk_widgets),
+				.quirk = SOC_SDW_CODEC_SPKR,
+				.quirk_exclude = true,
+			},
+			{
+				.direction = {false, true},
+				.dai_name = "sn622x-sdca-aif2",
+				.dai_type = SOC_SDW_DAI_TYPE_MIC,
+				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
+				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
+				.quirk = SOC_SDW_CODEC_MIC,
+				.quirk_exclude = true,
+			},
+		},
+		.dai_num = 2,
+	},
+	/* SN6220, part_id 0x6220 */
+	{
+		.vendor_id = 0x0496,
+		.part_id = 0x6220,
+		.name_prefix = "sn622x",
+		.ignore_internal_dmic = true,
+		.dais = {
+			{
+				.direction = {true, false},
+				.dai_name = "sn622x-sdca-aif",
+				.component_name = "sn622x",
+				.dai_type = SOC_SDW_DAI_TYPE_AMP,
+				.dailink = {SOC_SDW_AMP_OUT_DAI_ID, SOC_SDW_UNUSED_DAI_ID},
+				.init = asoc_sdw_senary_amp_init,
+				.rtd_init = asoc_sdw_senary_sdca_spk_rtd_init,
+				.controls = generic_spk_controls,
+				.num_controls = ARRAY_SIZE(generic_spk_controls),
+				.widgets = generic_spk_widgets,
+				.num_widgets = ARRAY_SIZE(generic_spk_widgets),
+				.quirk = SOC_SDW_CODEC_SPKR,
+				.quirk_exclude = true,
+			},
+			{
+				.direction = {false, true},
+				.dai_name = "sn622x-sdca-aif2",
+				.dai_type = SOC_SDW_DAI_TYPE_MIC,
+				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
+				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
+				.quirk = SOC_SDW_CODEC_MIC,
+				.quirk_exclude = true,
+			},
+		},
+		.dai_num = 2,
+	},
+	/* SN6224, part_id 0x1850 */
+	{
+		.vendor_id = 0x0496,
+		.part_id = 0x1850,
+		.name_prefix = "sn622x",
+		.ignore_internal_dmic = true,
+		.dais = {
+			{
+				.direction = {true, false},
+				.dai_name = "sn622x-sdca-aif",
+				.component_name = "sn622x",
+				.dai_type = SOC_SDW_DAI_TYPE_AMP,
+				.dailink = {SOC_SDW_AMP_OUT_DAI_ID, SOC_SDW_UNUSED_DAI_ID},
+				.init = asoc_sdw_senary_amp_init,
+				.rtd_init = asoc_sdw_senary_sdca_spk_rtd_init,
+				.controls = generic_spk_controls,
+				.num_controls = ARRAY_SIZE(generic_spk_controls),
+				.widgets = generic_spk_widgets,
+				.num_widgets = ARRAY_SIZE(generic_spk_widgets),
+				.quirk = SOC_SDW_CODEC_SPKR,
+				.quirk_exclude = true,
+			},
+			{
+				.direction = {false, true},
+				.dai_name = "sn622x-sdca-aif2",
+				.dai_type = SOC_SDW_DAI_TYPE_MIC,
+				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
+				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
+				.quirk = SOC_SDW_CODEC_MIC,
+				.quirk_exclude = true,
+			},
+		},
+		.dai_num = 2,
+	},
+	/* SN6224, part_id 0x6224 */
+	{
+		.vendor_id = 0x0496,
+		.part_id = 0x6224,
+		.name_prefix = "sn622x",
+		.ignore_internal_dmic = true,
+		.dais = {
+			{
+				.direction = {true, false},
+				.dai_name = "sn622x-sdca-aif",
+				.component_name = "sn622x",
+				.dai_type = SOC_SDW_DAI_TYPE_AMP,
+				.dailink = {SOC_SDW_AMP_OUT_DAI_ID, SOC_SDW_UNUSED_DAI_ID},
+				.init = asoc_sdw_senary_amp_init,
+				.rtd_init = asoc_sdw_senary_sdca_spk_rtd_init,
+				.controls = generic_spk_controls,
+				.num_controls = ARRAY_SIZE(generic_spk_controls),
+				.widgets = generic_spk_widgets,
+				.num_widgets = ARRAY_SIZE(generic_spk_widgets),
+				.quirk = SOC_SDW_CODEC_SPKR,
+				.quirk_exclude = true,
+			},
+			{
+				.direction = {false, true},
+				.dai_name = "sn622x-sdca-aif2",
+				.dai_type = SOC_SDW_DAI_TYPE_MIC,
+				.dailink = {SOC_SDW_UNUSED_DAI_ID, SOC_SDW_DMIC_DAI_ID},
+				.rtd_init = asoc_sdw_senary_dmic_rtd_init,
+				.widgets = senary_dmic_widgets,
+				.num_widgets = ARRAY_SIZE(senary_dmic_widgets),
+				.controls = senary_dmic_controls,
+				.num_controls = ARRAY_SIZE(senary_dmic_controls),
+				.quirk = SOC_SDW_CODEC_MIC,
+				.quirk_exclude = true,
+			},
+		},
+		.dai_num = 2,
+	},
 };
 EXPORT_SYMBOL_NS(codec_info_list, "SND_SOC_SDW_UTILS");
 
-- 
2.43.0

