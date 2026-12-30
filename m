Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620253;
	b=Hcmtk1PoSLLCRCBodgOmoTtgCOWAoihrTNZXEmkyMyznklJLxX+LB7+ehmLqcm7q4eD9
	 PSMFOCxyN3D1biUOHUsBnWvicS9NVISmsq78FQSXmDu156Ys9o4izFej67SO63gO7YZXu
	 PlBXvsoik4o3JqcXpN/WM63PbqFJGLlyKR+Iq23lLl79V/2b0v7Zg0pmo3uOtIE8QRK/N
	 /Qr9RK6d55lzF179zMsyHmGJaCTAZom5OrQZoowsxoYSZyrWnJnRhHsEF2smbNr/4LIfS
	 +bBuGnXWYan+W9JZz5mzhNInmkzHBkRF29Ttnsgwhn8iBlNMYid2esVAzjakHpw8qCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=e4pUUVOtPQEa4odkADAmsxntDR4qpgN46/iWwXVWhl0=;
	b=IrbtqudCMoQX21/fYwq/jJYuU0o/tWlpLwNvZsX/Mv6+PzilB+jDczAdYeLSlZsrZg2e
	 nkWfkXPdzCpZoMQlXYp7VTaBGZ2wtiPgNvSesbnc6vogAiSyh0rO4a2lCi/S4IDRLWriF
	 Q7y0pb3CCl3QCSaUDAgZkVfUDrdSfpnyessCXFf9voEHBT5JTChDqnj+SK5+cPWxicpS2
	 gaTOiJSv08A22kYEnSqWHrLKAvMLM378exM4tazZ1RtE/Q4J0GEYFDrOrnaYuD3rG0Cwg
	 Kyu6HIXORjYvYMJ5BsTFL3CvBKqdHWU0EsI7JWR4EhddMi2NFbjl9yz/2yPwnDhlY2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwFNM+gM;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19979606A68E
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 08:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19979606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwFNM+gM
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so48221105e9.2
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 00:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620251; x=1799225051; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4pUUVOtPQEa4odkADAmsxntDR4qpgN46/iWwXVWhl0=;
        b=wwFNM+gMpVaawcXgFSb0bHbmHtquzgV4ekBYcykeDbpTFxkX5dVs9IkIxZhS3fGbjp
         6914x9vMWu4WyvbXnFPjpwxqxSuUtBmmnjXPUM+MA/r599itaYViBQPdos4r9R2C9KBf
         l/iGNqVnITAnAqr+f6KNTPDR1bB0GIHq/TzemZwXWLYnXPLHXyaQcH9tmW4JEF9Hx/oj
         IH3haycCXhCFI6P04/NH3xyh52U68L2HDkqV3C5xZBFEEREcDVrgG+wHRkYSMi+URPPB
         cbBHyBIvJifXl0zLKnfmAj4zgfg/QNLR9HBndVJ1OKeSSQJq9DgHVpkGGqTVtbR6JLHz
         r6xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620251; x=1799225051;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e4pUUVOtPQEa4odkADAmsxntDR4qpgN46/iWwXVWhl0=;
        b=LgJmdPKBeXNuyk7j2MRJB82N+Czc9amEJ517V7nz9yET3hDDykNAMAdU4dCSHkNoXk
         ELmvAC869X+bDsZtAvPpP/HSgW/TWG7oSdREneX87MEOJe8FyNFZOGDvzfjNVrQPYx8f
         cun/FbxT5dXp33IOHL+gY1xDqH9ycNGGKsA11QyXhWBccFk2k1InWkDswiw8D3vM9/hb
         Bf6PY1KmZWb1Uykl1io7PGMu8skPvLmqJomBEv1o5OluB77ZoPgFQloN0RavJFzaR8hT
         CRmpJryG+UMFXH3Kj/Oek272UaHy18c3XCMvLqGL08tJjqesjYXdJ9S3xLmtIo/DUnui
         OFJw==
X-Gm-Message-State: AB4q+uHdaMqU/rJ7mO0T6fUHZzINtDKEUhjQ/saX13/agTt4gXGApbFM
	LCk4xtbNviQhrW9hH/S/zn+3wIKgaIrGSc1g7SigTHw2v4BVgP5lRH5n
X-Gm-Gg: AZFdTZdZYGV3TS1aM63NrWLDwiZ3l/V9UiXXgTvDCDGpBxgvqjDshi0QSdS3M9RBH8f
	+6BtlNZ3lq2FRQ7z2K6iSqH1jurAKBfp1m8FE0L6PBvbkz72nT4CJWrig2o3DTcUOsjfEPP6ngR
	xQIx+IhFwBSJp+VtB6ujL8Ne2SoanTmWGEjhPHA/hT/Vu2Oo0NAb5fN9DvkqU+f/YD3HbB3bh5s
	VjB1ttuMREC/FY8EsNjNSflocEgNxJgaVw0vnMkA7og50XZ0ih8FL1XnBKjhOeI7h/JHFgu3Y8Q
	IWk1O+6hzFOR4y61vq6hxec8cCIcZJttJ6fuuYgK4SnM3eS/dq6eWT+f+iGxLMAZVGNYxmeNrmk
	fSfCRLox5F8s8930PH9JBdjR2uUJVCcZeRAXjPoNrxIcSD7QSSriIYGNh4kutYLSjvCufI7fhu4
	izfH8XojPl/ziN65fAJuG/tmJtCoPvgty81AZTO/0Fmbi/poRUGJCS5uQw18Sdq49Iy6rjYAhcU
	yI5IbhMWYZespMntjM7EseOKFy+tFKaaZGcJ8OS4citXnHjRcn059S7Vxp6QMJSSiOLR8Uikvb3
	TxrFlslnUrdDOQrMSvwNQPuCGaEgWkdiMCANcYgXEId2oyscBJmskg==
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr409317155e9.24.1798620251459;
        Wed, 30 Dec 2026 00:44:11 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:5f3f:9d9e:f00:5c36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm693728185e9.7.2026.12.30.00.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:44:11 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Wed, 30 Dec 2026 09:44:05 +0100
Subject: [PATCH v2 2/3] ASoC: mediatek: mt8188-mt6359: add WM8962 support
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mtkaudio-v2-2-ebe7539ac293@gmail.com>
References: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
In-Reply-To: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620249; l=8638;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=zVA64ooYhw+NV0pI9uAwH8nEnC0CYtQcOooghr4S5WQ=;
 b=2wsyXZ1lzG/bc7ZEULls1LFf2JfLJysLQPGC49t2hLgx14Kr11jUZ6DoUgSe8GhHGhkuENnPq
 /VEssk80vwvACl6So/QHFWJ3JrOcsYXbvoQFlz7HyV8J58T5Camc7pt
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

Add a "mediatek,mt8188-wm8962" card for boards with a WM8962 codec on
the ETDM interfaces. The codec is clocked from the SoC with MCLK set to
256 * fs, for both the CPU and codec DAIs.

The WM8962 has its own "Headphone Switch" control which conflicts with the
"Headphone" pin switch of the existing card and makes its registration
fail. Use a card without it, and expose "Headphone Jack" and "Ext Spk"
widgets for the codec outputs instead.

To avoid a dependency on INPUT, the SND_SOC_WM8962 is only implied.

Updated mt8188_dumb_amp_init to avoid double registration of the "Ext
Spk Switch" in case some devices want to use 2 different amps/output.

Setting ignore_pmdown_time by default to ensure the MCLK is always
updated to avoid conflicts when switching frequencies.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 sound/soc/mediatek/Kconfig                |   1 +
 sound/soc/mediatek/mt8188/mt8188-mt6359.c | 108 +++++++++++++++++++++++++++++-
 2 files changed, 108 insertions(+), 1 deletion(-)

diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
index ff2869641a35..48c50b9ee0db 100644
--- a/sound/soc/mediatek/Kconfig
+++ b/sound/soc/mediatek/Kconfig
@@ -275,6 +275,7 @@ config SND_SOC_MT8188_MT6359
 	select SND_SOC_NAU8825
 	select SND_SOC_RT5682S
 	select SND_SOC_ES8326
+	imply SND_SOC_WM8962
 	help
 	  This adds support for ASoC machine driver for MediaTek MT8188
 	  boards with the MT6359 and other I2S audio codecs.
diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
index f07aeb637108..18b58428e8cf 100644
--- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
+++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
@@ -19,6 +19,7 @@
 #include "../../codecs/mt6359.h"
 #include "../../codecs/mt6359-accdet.h"
 #include "../../codecs/rt5682.h"
+#include "../../codecs/wm8962.h"
 #include "../common/mtk-afe-platform-driver.h"
 #include "../common/mtk-soundcard-driver.h"
 #include "../common/mtk-dsp-sof-common.h"
@@ -37,6 +38,7 @@
 #define RT5682S_HS_PRESENT	BIT(1)
 #define ES8326_HS_PRESENT	BIT(2)
 #define MAX98390_TWO_AMP	BIT(3)
+#define WM8962_PRESENT		BIT(4)
 /*
  * Maxim MAX98390
  */
@@ -56,6 +58,11 @@
  */
 #define ES8326_CODEC_DAI  "ES8326 HiFi"
 
+/*
+ * WM8962
+ */
+#define WM8962_CODEC_DAI  "wm8962"
+
 #define SOF_DMA_DL2 "SOF_DMA_DL2"
 #define SOF_DMA_DL3 "SOF_DMA_DL3"
 #define SOF_DMA_UL4 "SOF_DMA_UL4"
@@ -333,6 +340,10 @@ static const struct snd_kcontrol_new mt8188_mt6359_controls[] = {
 	SOC_DAPM_PIN_SWITCH("Headset Mic"),
 };
 
+static const struct snd_kcontrol_new mt8188_wm8962_controls[] = {
+	SOC_DAPM_PIN_SWITCH("Headset Mic"),
+};
+
 static const struct snd_soc_dapm_widget mt8188_nau8825_widgets[] = {
 	SND_SOC_DAPM_HP("Headphone Jack", NULL),
 };
@@ -687,6 +698,9 @@ static int mt8188_dumb_amp_init(struct snd_soc_pcm_runtime *rtd)
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
 	int ret = 0;
 
+	if (snd_ctl_find_id_mixer(card->snd_card, "Ext Spk Switch"))
+		return 0;
+
 	ret = snd_soc_dapm_new_controls(dapm, mt8188_dumb_spk_widgets,
 					ARRAY_SIZE(mt8188_dumb_spk_widgets));
 	if (ret) {
@@ -973,6 +987,60 @@ static const struct snd_soc_ops mt8188_es8326_ops = {
 	.hw_params = mt8188_es8326_hw_params,
 };
 
+static int mt8188_wm8962_hw_params(struct snd_pcm_substream *substream,
+				   struct snd_pcm_hw_params *params)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
+	unsigned int mclk = params_rate(params) * 256;
+	int ret;
+
+	ret = snd_soc_dai_set_sysclk(cpu_dai, 0, mclk, SND_SOC_CLOCK_OUT);
+	if (ret) {
+		dev_err(rtd->dev, "failed to set cpu sysclk: %d\n", ret);
+		return ret;
+	}
+
+	ret = snd_soc_dai_set_sysclk(codec_dai, WM8962_SYSCLK_MCLK, mclk,
+				     SND_SOC_CLOCK_IN);
+	if (ret) {
+		dev_err(rtd->dev, "failed to set codec sysclk: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static const struct snd_soc_ops mt8188_wm8962_ops = {
+	.hw_params = mt8188_wm8962_hw_params,
+};
+
+static int mt8188_wm8962_codec_init(struct snd_soc_pcm_runtime *rtd)
+{
+	struct snd_soc_card *card = rtd->card;
+	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
+	int ret;
+
+	/* "Headphone Jack" widget and switch are shared with the headset codecs */
+	ret = snd_soc_dapm_new_controls(dapm, mt8188_nau8825_widgets,
+					ARRAY_SIZE(mt8188_nau8825_widgets));
+	if (ret) {
+		dev_err(rtd->dev, "unable to add Headphone Jack widget, ret %d\n", ret);
+		return ret;
+	}
+
+	ret = snd_soc_add_card_controls(card, mt8188_nau8825_controls,
+					ARRAY_SIZE(mt8188_nau8825_controls));
+	if (ret) {
+		dev_err(rtd->dev, "unable to add Headphone Jack controls, ret %d\n", ret);
+		return ret;
+	}
+
+	/* speaker outputs */
+	return mt8188_dumb_amp_init(rtd);
+}
+
 static struct snd_soc_dai_link mt8188_mt6359_dai_links[] = {
 	/* FE */
 	[DAI_LINK_DL2_FE] = {
@@ -1289,7 +1357,8 @@ static void mt8188_fixup_controls(struct snd_soc_card *card)
 	struct mtk_platform_card_data *card_data = soc_card_data->card_data;
 	struct snd_kcontrol *kctl;
 
-	if (card_data->flags & (NAU8825_HS_PRESENT | RT5682S_HS_PRESENT | ES8326_HS_PRESENT)) {
+	if (card_data->flags & (NAU8825_HS_PRESENT | RT5682S_HS_PRESENT |
+				ES8326_HS_PRESENT | WM8962_PRESENT)) {
 		struct snd_soc_dapm_widget *w, *next_w;
 
 		for_each_card_widgets_safe(card, w, next_w) {
@@ -1299,6 +1368,9 @@ static void mt8188_fixup_controls(struct snd_soc_card *card)
 			snd_soc_dapm_free_widget(w);
 		}
 
+		if (card_data->flags & WM8962_PRESENT)
+			return;
+
 		kctl = snd_ctl_find_id_mixer(card->snd_card, "Headphone Switch");
 		if (kctl)
 			snd_ctl_remove(card->snd_card, kctl);
@@ -1320,6 +1392,19 @@ static struct snd_soc_card mt8188_mt6359_soc_card = {
 	.fixup_controls = mt8188_fixup_controls,
 };
 
+static struct snd_soc_card mt8188_wm8962_soc_card = {
+	.owner = THIS_MODULE,
+	.dai_link = mt8188_mt6359_dai_links,
+	.num_links = ARRAY_SIZE(mt8188_mt6359_dai_links),
+	.dapm_widgets = mt8188_mt6359_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(mt8188_mt6359_widgets),
+	.dapm_routes = mt8188_mt6359_routes,
+	.num_dapm_routes = ARRAY_SIZE(mt8188_mt6359_routes),
+	.controls = mt8188_wm8962_controls,
+	.num_controls = ARRAY_SIZE(mt8188_wm8962_controls),
+	.fixup_controls = mt8188_fixup_controls,
+};
+
 static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data, bool legacy)
 {
 	struct mtk_platform_card_data *card_data = soc_card_data->card_data;
@@ -1330,6 +1415,7 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 	bool init_nau8825 = false;
 	bool init_rt5682s = false;
 	bool init_max98390 = false;
+	bool init_wm8962 = false;
 	bool init_dumb = false;
 	int i;
 
@@ -1392,6 +1478,14 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 					dai_link->exit = mt8188_headset_codec_exit;
 					init_es8326 = true;
 				}
+			} else if (card_data->flags & WM8962_PRESENT &&
+				   !strcmp(dai_link->codecs->dai_name, WM8962_CODEC_DAI)) {
+				dai_link->ops = &mt8188_wm8962_ops;
+				dai_link->ignore_pmdown_time = 1;
+				if (!init_wm8962) {
+					dai_link->init = mt8188_wm8962_codec_init;
+					init_wm8962 = true;
+				}
 			} else {
 				if (!snd_soc_dlc_is_dummy(dai_link->codecs)) {
 					if (!init_dumb) {
@@ -1454,11 +1548,23 @@ static const struct mtk_soundcard_pdata mt8188_es8326_card = {
 	.soc_probe = mt8188_mt6359_soc_card_probe,
 };
 
+static const struct mtk_soundcard_pdata mt8188_wm8962_card = {
+	.card_name = "mt8188_wm8962",
+	.card_data = &(struct mtk_platform_card_data) {
+		.card = &mt8188_wm8962_soc_card,
+		.num_jacks = MT8188_JACK_MAX,
+		.flags = WM8962_PRESENT
+	},
+	.sof_priv = &mt8188_sof_priv,
+	.soc_probe = mt8188_mt6359_soc_card_probe,
+};
+
 static const struct of_device_id mt8188_mt6359_dt_match[] = {
 	{ .compatible = "mediatek,mt8188-mt6359-evb", .data = &mt8188_evb_card, },
 	{ .compatible = "mediatek,mt8188-nau8825", .data = &mt8188_nau8825_card, },
 	{ .compatible = "mediatek,mt8188-rt5682s", .data = &mt8188_rt5682s_card, },
 	{ .compatible = "mediatek,mt8188-es8326", .data = &mt8188_es8326_card, },
+	{ .compatible = "mediatek,mt8188-wm8962", .data = &mt8188_wm8962_card, },
 	{ /* sentinel */ },
 };
 MODULE_DEVICE_TABLE(of, mt8188_mt6359_dt_match);

-- 
2.43.0

