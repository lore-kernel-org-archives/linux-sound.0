Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558063;
	b=b5dIVzQPk40vj5jk1gvLYt+gfBTeI65+bninKo77Xw71GVXpx8AXEPsmvfZhYraslR/a
	 YKagVQUbvP/TQ9I+qOwhVHTLIgn+qiVsh2NW4ZMGS+Lzhju0iaP8xRK0s2MF6s3mScgF9
	 /Iofkv0dPrszlKCPpylK9KnN1RqOUkI3Il6hctqyJow4RQoHX5GbvNFac28ggQVSBihYm
	 LZ2PqHJ9Q3zDYIqX2Y4CCrKTJjBKTc/IePGASApL6uovzjD+uRBWIkm68xbPbMfzhVYyy
	 sCQO2Ki3CTcXUoKtx2Dhw36PIODegkv71dVCXqkzaaEGPDRt0RkgtMicwQtx/nIKP1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=yaeaYZDuw4odcJmuDtqyfbvOvn9ct/umHwFVtokskio=;
	b=U5X+iqnxePUn5/cEjV6Qej4FI4irBhYTMzfcIIXmYkYedYHBTo9SmtO+VSQM3BXgovCp
	 TiwL0LuVTEaPjELth1850Gsan+jCZJR6/ixAfEJu2kF4RTbU3+6eUSNXZwruf83ebaVhm
	 10IxpwSpa44CNyt8i9Sn/r7kI3473lr2DnF0j6tM1oqgmvdPprmTlzMfUdOaQAnrNzuYM
	 LJImhoQWwaQcsZe+/vFONJbxYfyMohEYR9fkA8VxEQ+38DC8KdfLPDu1jVhWe2YqbvLaz
	 P00AAMzZ6mO0hr6ueNtXoQJV5NxB7iOumXEEOV6Hf52LIY3bWp99YKFUOHFfo9vcKXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbSSw4Br;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41EF606A69D
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 15:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D41EF606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbSSw4Br
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so4080785e9.1
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 07:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558061; x=1799162861; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yaeaYZDuw4odcJmuDtqyfbvOvn9ct/umHwFVtokskio=;
        b=KbSSw4BrAdtgmBC71b1nUE7nqYLbG5tPBglNXF8YvH9yQBaZtDS69O7y9zSU007cyL
         LL4FF1mDqx9uzmlD4ZDcprkrer/IaFf+9k5dV694vOyBuZBby/mnSQaYjZAlP3fITB7E
         8EAYw/up9yCJhmTDyDgH8HrnRLBG8tSQjXtvBokF4J0tqBBUldMYpA0pOtzdCbMyuKc1
         WbF8c8oX7x9DyjYT1u5QxHekfjHwYJjuZnUhfjXfeASSD8Zz8m6khZZbEO/UH5KqWBuk
         xVpMRpo0rVFzcI06PS2zywBRpNKUFsDvA9t35lC85WL1xL+29UqDZ1xcXsWkRyLBdOtY
         /MCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558061; x=1799162861;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yaeaYZDuw4odcJmuDtqyfbvOvn9ct/umHwFVtokskio=;
        b=dFgZ1FTd8V+UOiVZjjOlskilF/AzVjxgP0vpPYnHt6ZKhvRACuyTfIXmvJuBOuJXHx
         Cz8ZfI8IH3KC3YQpFH1FaqVDd4Neage1gs/OjRRZAs5XB6JeHUFV5l5dIZ3hqrQFl8o8
         7MgEkTmSnCg4IAGzd2mVlwEHe5/5EFzyfKlO1l3HnH/pFdMZFNigEFXsXlEBMm2wb/VW
         nrAhy0mLpPW17ealVXMmgl1WMJ/BpqlcgZm6CZy0C6ufst1Q6KUFBe0fUfaWWJpKcgOt
         3UKUQd52At9Wh51h6K8Gdmeq87w1Yp2ylgA2JlurMrC43AsiZFXZXYhle8dCM0X1Av49
         JqxQ==
X-Gm-Message-State: AB4q+uFW0tyrI39DriCcNdirmKEEJ9tcMiCN9ZnvNbPMaKGrdSkDgv0O
	X59zkNKfcmY/wC2aZSilnkhfdPA5tj1/sRgLFFpzvOR1lzuB3tOxX1BT
X-Gm-Gg: AZFdTZecVSXweKz58lL571bre4qRd7RVNmufD2y1QSJWL6aQWejFQk3pLO4b3roCAP9
	bmoxNJJCAon1S+7mCcYYVzLoexnpWMojFt/zFj2wvKtlgDohDaWHqjp9rTBti1BBrydw51M/Oia
	n2qZoRXYTPOx5Pm+1/VkvVuEHLfQKQMia8D2oOPWfPhUFol7Y/RUZDmFHcBlJ26d0ACnYGl5Kyv
	v1Ac11MwlZ2VV2AQbVFXRLcoeAi7Sfk7igTDDXztbCqJqc/jfxTmmBR00Le7Z8RccVVnJqkMief
	N3BV3x6fsQz1ZVFWkPKJDgPMYSDvLmPmAG0k4UuJb8jfio7QOnKCgg87CBrlgLgYL9+e5kMVhvm
	rKViQZByf0PC+fzrcPl8jTvXtbng4xpGgZWbbMd/xMdyr5Iy9sfu1cNgen4CFBC0+6uVOjC7OHq
	NNeB5pdxlDgCk91mYS2cfzZ5c+rIiyh0AiM4Mmp5aVzYGhQZhDcFiNBUSCrUiShKkbsSuSWiPgx
	Gcos9jbPUFgmbbD30Cd4ZXYsENSKdqfE4yxdIjfAahQCHV7vpRPPxhc6xd7p+uB7i4+scE2KBAz
	Q9eCENgjuvcUoOXkbPxE3jg3TuSC0/ZVTb5c4rt7HGDJ57P0cSRPaJw=
X-Received: by 2002:a05:600c:4e90:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdcf8b5cbemr383258025e9.16.1798558060925;
        Tue, 29 Dec 2026 07:27:40 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:40 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:23 +0100
Subject: [PATCH 3/4] ASoC: mediatek: mt8188-mt6359: add WM8962 support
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
Message-Id: <20261229-mtkaudio-v1-3-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
In-Reply-To: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=7489;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=PPXzacEvOnXqnUAbqV609qteipcRtnu/FnHx+pHWBZU=;
 b=fmBbfZV7fKqs20xlmjZYeSFznS+EsclzfcWyhmPIHDKNXpkEqNV9U/3CSR4Qn70T+M0Sm9bEu
 uxQemeqZEd2AurOWbIFqJeT428LqESEQx5eB4cfSp/8NeZFkJ8d89pR
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

Add a "mediatek,mt8188-wm8962" card for boards with a WM8962 codec on
the ETDM interfaces. The codec is clocked from the SoC with MCLK set to
256 * fs, for both the CPU and codec DAIs.

The WM8962 has its own "Headphone Switch" control which conflicts with the
"Headphone" pin switch of the existing card and makes its registration
fail. Use a card without it, and expose "Headphone Jack" and "Ext Spk"
widgets for the codec outputs instead.

The WM8962 driver depends on INPUT, so the machine driver which selects
it now has to depend on it too.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 sound/soc/mediatek/Kconfig                |  3 +-
 sound/soc/mediatek/mt8188/mt8188-mt6359.c | 97 +++++++++++++++++++++++++++++++
 2 files changed, 99 insertions(+), 1 deletion(-)

diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
index ff2869641a35..8f48dc2d65bc 100644
--- a/sound/soc/mediatek/Kconfig
+++ b/sound/soc/mediatek/Kconfig
@@ -266,7 +266,7 @@ config SND_SOC_MT8188_MT6359
 	tristate "ASoC Audio driver for MT8188 with MT6359 and I2S codecs"
 	depends on SND_SOC_MT8188 && MTK_PMIC_WRAP
 	depends on SND_SOC_MT6359_ACCDET || !SND_SOC_MT6359_ACCDET
-	depends on I2C
+	depends on I2C && INPUT
 	select SND_SOC_MT6359
 	select SND_SOC_HDMI_CODEC
 	select SND_SOC_DMIC
@@ -275,6 +275,7 @@ config SND_SOC_MT8188_MT6359
 	select SND_SOC_NAU8825
 	select SND_SOC_RT5682S
 	select SND_SOC_ES8326
+	select SND_SOC_WM8962
 	help
 	  This adds support for ASoC machine driver for MediaTek MT8188
 	  boards with the MT6359 and other I2S audio codecs.
diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
index 0406e3bcaa40..f719309c07a1 100644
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
@@ -973,6 +984,60 @@ static const struct snd_soc_ops mt8188_es8326_ops = {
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
@@ -1320,6 +1385,18 @@ static struct snd_soc_card mt8188_mt6359_soc_card = {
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
+};
+
 static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data, bool legacy)
 {
 	struct mtk_platform_card_data *card_data = soc_card_data->card_data;
@@ -1330,6 +1407,7 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 	bool init_nau8825 = false;
 	bool init_rt5682s = false;
 	bool init_max98390 = false;
+	bool init_wm8962 = false;
 	bool init_dumb = false;
 	int i;
 
@@ -1395,6 +1473,13 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 					dai_link->exit = mt8188_headset_codec_exit;
 					init_es8326 = true;
 				}
+			} else if (card_data->flags & WM8962_PRESENT &&
+				   !strcmp(dai_link->codecs->dai_name, WM8962_CODEC_DAI)) {
+				dai_link->ops = &mt8188_wm8962_ops;
+				if (!init_wm8962) {
+					dai_link->init = mt8188_wm8962_codec_init;
+					init_wm8962 = true;
+				}
 			} else {
 				if (!snd_soc_dlc_is_dummy(dai_link->codecs)) {
 					if (!init_dumb) {
@@ -1457,11 +1542,23 @@ static const struct mtk_soundcard_pdata mt8188_es8326_card = {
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

