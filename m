Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.251.158.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093816;
	b=XA4gZL0HFXU8OYbB7GiSYgxvWIAUtGhRlkoqRvo/UwJNvI4YHBp3YQ7NaMFcsRQ14D+y
	 sFJY5pr/wYarq8K1x8HdsfulH1YshA7tpDXBnM5hLOOkAz8gzFVnpSDUpQJut5ElwyUpo
	 1j4Y8DPFbQVhaufWrqBRkbSWDISAOWYMJnqPfui1lT9XMn2tEpE4lV9a6ovnfLk31B45q
	 JTnYlnyLGi/R3VAV01zrBZYMS3tc0zbsRXOy6zJ0wJxfu5D4iQf9Z19lxHxXKvStZoFSv
	 Z3MX+6ApV1ujnshKPiDg3u27Oyb9+YUdXhoBpMflmPlRtrPYpOUHR6U6tIwZhW0v5jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093816;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=KokLmijr1fFU+DxSzdZCr4I9nEebdJ68OSJofoNRa1M=;
	b=xs5W/zb3FMKau2smTZ4nPVpXCmhHbHbXR8hOEeJsENoPe2E4yTMObxsih/PiD7lIbHg6
	 wikkXKoaCBciXZ/yrDkS+3/qUBTtMBKAVIg2qdc1pJaqUjmgZex7LFzWKDGJ9jEB5JpKP
	 4U511BeiFI6q+SNchKb/BzBNCCrcTdBNZrvWNHMCV2nzNnqjA1i5RVjylr6eYDln7goc4
	 /4Qjyd9PkN0h+KZ7GfBt9CtFEdfHVl7RU4eTmEvQ9/FgPVdXoAEr5tGoBtT5xTh0qVfcM
	 dlgLhmI1Ri3l5PzsvkIiIGzeI+Elu67A/cuPGcqJXIW/EnVTicAJDoeOIz8j2v1GZNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=senarytech.com;
	spf=pass smtp.mailfrom=senarytech.com;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=PLTWDf4M;
	arc=none smtp.remote-ip=47.251.158.234
Received: from mail-m158234.netease.com (mail-m158234.netease.com [47.251.158.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75829606A325
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75829606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=senarytech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=senarytech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=PLTWDf4M
Received: from Wangqianghua.localdomain (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 569a2f874;
	Tue, 1 Dec 2026 10:56:42 +0800 (GMT+08:00)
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
Subject: [PATCH v2 2/3] ASoC: sdw_utils: add SN622x codec_info and DAPM hooks
Date: Tue,  1 Dec 2026 10:56:35 +0800
Message-ID: <20261201025636.60506-3-qianghua.wang@senarytech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201025636.60506-1-qianghua.wang@senarytech.com>
References: <20261201025636.60506-1-qianghua.wang@senarytech.com>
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
X-HM-Tid: 0aa22f88796509d8kunmbf374670ce5378
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHkpCVkNMQkwdTR8aSU8eQ1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVKS0
	hKT0hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=PLTWDf4MAaIqg13Hk2ZqAF1KnlBxTXi5VHbHLB9RI79L3Rkye5VrcpKoi0wnLCq3QUiYLrdRR7/Qmv4DjqCTt8/fmZW8AWudd/E+jGJ7QdKWI5dy8Zq8JeR/tcTPOqco7iWDB4cGsYrcAOinw7FylvUCA2Bu8PtOjY5hVCk9fq8=; c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=KokLmijr1fFU+DxSzdZCr4I9nEebdJ68OSJofoNRa1M=;
	h=date:mime-version:subject:message-id:from;

Register SN6220/SN6224 part_id entries (0x184c/0x6220 and 0x1850/0x6224) in
codec_info_list, add sn622x speaker DAPM routes, and use dynamic name_prefix
for Senary DMIC card routing (senary_dmic widgets/controls shared with SN624x).

Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>
---
 sound/soc/sdw_utils/soc_sdw_senary_dmic.c |  19 +-
 sound/soc/sdw_utils/soc_sdw_senary_sdca.c |   9 +-
 sound/soc/sdw_utils/soc_sdw_utils.c       | 205 ++++++++++++++++++++--
 3 files changed, 203 insertions(+), 30 deletions(-)

diff --git a/sound/soc/sdw_utils/soc_sdw_senary_dmic.c b/sound/soc/sdw_utils/soc_sdw_senary_dmic.c
index 725f4658e..ab351a5c1 100644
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
@@ -24,17 +19,23 @@ int asoc_sdw_senary_dmic_rtd_init(struct snd_soc_pcm_runtime *rtd, struct snd_so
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
+		dev_warn(card->dev, "senary dmic: component %s has no name_prefix\n",
 			 component->name);
 		ret = snd_soc_dapm_add_routes(dapm, senary_dmic_map_bare,
 					      ARRAY_SIZE(senary_dmic_map_bare));
@@ -57,4 +58,4 @@ int asoc_sdw_senary_dmic_rtd_init(struct snd_soc_pcm_runtime *rtd, struct snd_so
 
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
index fefc4d7f5..f454fe4d9 100644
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
@@ -1690,16 +1690,183 @@ struct asoc_sdw_codec_info codec_info_list[] = {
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
+				.exit = asoc_sdw_senary_amp_exit,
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
+				.exit = asoc_sdw_senary_amp_exit,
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
+				.exit = asoc_sdw_senary_amp_exit,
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
+				.exit = asoc_sdw_senary_amp_exit,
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

