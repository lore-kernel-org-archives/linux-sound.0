Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544825;
	b=nFjG0LL3hEANsUFdPMZ4pXNckjhWbbnk4JusomO46r2h7bt4hnJV/3OAGYEgQjqvFqg5
	 Rpm+rdhUYrzXcZCzN+1Nlm8SSJ32rfn5VrMmwdqBxmTqd5jzVZnMiNt2SX5OofhGuR66A
	 zymsxUrotVXrXpjsDzPTmTnkRGu65gN7j5ohr8sOYAVv5oiiXhFsh2jqK0nD57PU6OrJa
	 Iid3iiIbnTdG6eIV5s5l/7ayCOH1Q5iRhkfeVHpHZPbOvT8y2sMW3MXj/etoexsTUrrn2
	 +ABCC2BE4YExMitAMHw6hLUIf0DWyOn2pVjHfW39b+OBBSa8hk8q5ytvSB24buzjB9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rVIM7pNHC3Nw5aKbEFpsRxpI0CzVd9T+jngGho/NRak=;
	b=c5xIyyxvZds/1HB/2N2U1wjPkqGmadPO/i6sVJLM1DGac5ZxjhkfXxw4f2jNuSEDi/td
	 a/9ciH4z+Jfj9MJF+yqHrTfIvAyq3fvyQYsoJ9F6R0qB92VaweotKVMqzNbVrxzgeY24u
	 5wSnzkxCX8t7GHhEuQu5cyRgFuLHKwkocf4ZmrBXRtj8yfY0FKq9CrXUYhZ9gSlAHJkSv
	 SG9v99HUN7pF45vzMhUEp3ARX3QB/NqkVKq34R5ZUZgkaX/Bp3l4avahLi0weUpy85eZi
	 3nvkTCqJAqCWcMFJZB8+98MP7iSOqknjFj6IoEj3dsR7EcOui3SVdd0H0mVlqdMfI2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=W05hJ4Rg;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C065606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 11:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C065606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=W05hJ4Rg
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so44883735e9.2
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 03:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544824; x=1799149624; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rVIM7pNHC3Nw5aKbEFpsRxpI0CzVd9T+jngGho/NRak=;
        b=W05hJ4RgdNtBjibzfeGCD6MtuRTXzmQ0oaTpOyIuY6nEbkP1u2fgJVwcz8FVdG9+2y
         L+dgy1kR+8N4XTLNr8WlzcTQAIHHPpai+lE0p6DtS2AzdqTyrU8dL6KBcRWAO0DjspbM
         YVdJakFGB+3p5A5z+e8IVtIj1zjhSY43/BZSz5/t2CS/hiZ+yXJBzHcaeVWNLwwqAOOl
         m4WMw4m2YB7VHTHCxpAikqoUTtw4EcVdG96GVzKkLUKX1fbHh3T9zt83pfgDRW9XNWON
         x8QdnGmKk+OJSngWrJS2+6UncHJauHZVFdFr3TSBjlZZxSQKSUne+IZsJak25QYd4Nas
         dvfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544824; x=1799149624;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVIM7pNHC3Nw5aKbEFpsRxpI0CzVd9T+jngGho/NRak=;
        b=0mtpgoVC49mRJVK0kJWyRu73h8loDr5ou/gnSz02+VKFJR3JI81G8jzfphToCpOogW
         hjyY1BVfamXN39z8N/ka9klZbj0Qis2ONKEf6fOduaj6oV4FIG1pB3l1BAmAPTztowhW
         ZXukGeYUDFUGHKE/SA9Mus5DIjbB7TaRqqDN5ZPR6OQL7FDxHdc0cMRkpjeqP4o+Qztm
         OT0EEsE0NyquNgQaJorQAij0A1XF/9DlZBmmLgKPEVvYDQoN62uStFgzN0uUZnofbGan
         UQKWZ6ARWhd79w3cC0qqBCSStizzfg3QXNf2JhohvKuNbvdRc5gEa6T8weMycWISgyHu
         D3Iw==
X-Forwarded-Encrypted: i=1; AL+hErG8H3hyPeiTJqYodWI7F16LcKJ5ZsYPi7fP9qPMNHNML/Vfv9r9xESZ4Uixk9D+ps31qNVFyTkXzGMHsg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBIw7hRC++yM+ub5SPLFPsrWcDFwvkoCm91fe7DxViTIsBAQ4O
	uiyKIafNmG+yRbb2twhE0DUoj1PGiDWoPnUHgHIIlmo95ohf/KxNyz2lgR46NhWzwk4=
X-Gm-Gg: AZFdTZcZoBtUqSBj5laRYpt4npKj0HvG/OpJWt66NmYLkRE+iEjhFy933paxZ4leTko
	X9+iV9JKf4o6k4gZDttojan9sxXPRNOyrEyJmLS684Euq9VlxY+bv4Zr1pof97iIqhBMlLp0cAO
	mvLsPsOmi9D+SjdJzWpCm+tHg0SP1XO4nyIZI0e2t63ZGeuQWb2Pir1Wzgitv0zJ+wXd12Z4y9X
	oIZ1iLEOhpsiZvtG7RZ9u4fjHMMssHEUs2Fw4YoFV7eCxdNt+iNiVKpdajjd8pjic1hzgDZvzA0
	ELr63KCX8YcNAA7k7eYzdGmuuUJDxj/ofqOMVvtFX8s7k3sL27lL7lyZDnk5DUsmUki7IJMIh6a
	qiSa3mMZ5KIyG6S5MViSfTrFb4BFLLrXTASxyc/CsNxgGTfNrmhwDstbkKd3hZwRHYBbrYkVnez
	rH1bJOOOcgLEBFYIG0abHjPWi+l45oyF2GjTO0cCclVLmKRWeDFn82R+uPloOeqBQtDqV1etCqj
	tF8s1Wuj7/ZrQ9NP/lJoESygltcvEzOfTDgwzIvggHFWIi1y+qsVp240+hvXnKg5BaYKdudBRq6
	u1WLz2RwSQI2Qrbs2oFRedU+kNhUSxzOuLTuYwJl0m+JMI6kThWOzdeR23HVC3PqMl4SGUf/USV
	MVbQeBRreoZLo5Vjk+H3y6Ip5uDcpLzTBuzd643k7eqTE5A7qFOG+seyi6g==
X-Received: by 2002:a05:600c:8b74:b0:4bd:c09f:8d88 with SMTP id 5b1f17b1804b1-4bdcf891a5dmr334215885e9.7.1798544823645;
        Tue, 29 Dec 2026 03:47:03 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:47:03 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:46:52 +0100
Subject: [PATCH 4/4] ASoC: meson: axg-spdifout: Add S7 support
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
Message-Id: <20261229-upstream-s7-audio-asoc-v1-4-b92dba53f52e@baylibre.com>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Jiebing Chen <jiebing.chen@amlogic.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

On S7, the SPDIF output enables its channels with CTRL0[15:0], two bits
per lane, lane 0 at [1:0]. AXG uses CTRL0[11:4]: written there, the
stereo mask selects lane 2 instead of lane 0, and the output is silent.
The FRDDR select is also wider, CTRL1[26:24]: the AXG gain enable, bit
26, selects another FRDDR and stalls playback. The S7 gain enable is
outside the SPDIF output registers.

Move the channel mask field and the component to per-SoC data. Add S7
data with the new mask field, a source mux on the whole FRDDR select and
no gain controls.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 sound/soc/meson/axg-spdifout.c | 82 +++++++++++++++++++++++++++++++++++++-----
 1 file changed, 73 insertions(+), 9 deletions(-)

diff --git a/sound/soc/meson/axg-spdifout.c b/sound/soc/meson/axg-spdifout.c
index e2374ea16ffc..2860eae96cbd 100644
--- a/sound/soc/meson/axg-spdifout.c
+++ b/sound/soc/meson/axg-spdifout.c
@@ -33,8 +33,6 @@
 #define  SPDIFOUT_CTRL0_MSB_FIRST	BIT(19)
 #define  SPDIFOUT_CTRL0_VSEL		BIT(18)
 #define  SPDIFOUT_CTRL0_VSET		BIT(17)
-#define  SPDIFOUT_CTRL0_MASK_MASK	GENMASK(11, 4)
-#define  SPDIFOUT_CTRL0_MASK(x)		((x) << 4)
 #define SPDIFOUT_CTRL1			0x10
 #define  SPDIFOUT_CTRL1_MSB_POS_MASK	GENMASK(12, 8)
 #define  SPDIFOUT_CTRL1_MSB_POS(x)	((x) << 8)
@@ -56,8 +54,14 @@
 #define SPDIFOUT_CHSTSB			0x48
 #define SPDIFOUT_MUTE_VAL		0x4c
 
+struct axg_spdifout_match_data {
+	const struct snd_soc_component_driver *component_drv;
+	const struct reg_field field_mask;
+};
+
 struct axg_spdifout {
 	struct regmap *map;
+	struct regmap_field *field_mask;
 	struct clk *mclk;
 	struct clk *pclk;
 };
@@ -128,10 +132,10 @@ static int axg_spdifout_sample_fmt(struct snd_pcm_hw_params *params,
 	/* Set the samples spdifout will pull from the FIFO */
 	switch (params_channels(params)) {
 	case 1:
-		val = SPDIFOUT_CTRL0_MASK(0x1);
+		val = 0x1;
 		break;
 	case 2:
-		val = SPDIFOUT_CTRL0_MASK(0x3);
+		val = 0x3;
 		break;
 	default:
 		dev_err(dai->dev, "too many channels for spdif dai: %u\n",
@@ -139,8 +143,7 @@ static int axg_spdifout_sample_fmt(struct snd_pcm_hw_params *params,
 		return -EINVAL;
 	}
 
-	regmap_update_bits(priv->map, SPDIFOUT_CTRL0,
-			   SPDIFOUT_CTRL0_MASK_MASK, val);
+	regmap_field_write(priv->field_mask, val);
 
 	/* FIFO data are arranged in chunks of 64bits */
 	switch (params_physical_width(params)) {
@@ -348,6 +351,31 @@ static const struct snd_kcontrol_new axg_spdifout_controls[] = {
 		   SPDIFOUT_CTRL0, 23, 1, 0),
 };
 
+static const unsigned int s7_spdifout_sel_values[] = { 0, 1, 2 };
+
+static SOC_VALUE_ENUM_SINGLE_DECL(s7_spdifout_sel_enum, SPDIFOUT_CTRL1, 24, 0x7,
+				  spdifout_sel_texts, s7_spdifout_sel_values);
+
+static const struct snd_kcontrol_new s7_spdifout_in_mux =
+	SOC_DAPM_ENUM("Input Source", s7_spdifout_sel_enum);
+
+static const struct snd_soc_dapm_widget s7_spdifout_dapm_widgets[] = {
+	SND_SOC_DAPM_AIF_IN("IN 0", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 1", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 2", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_MUX("SRC SEL", SND_SOC_NOPM, 0, 0, &s7_spdifout_in_mux),
+};
+
+/*
+ * No gain controls on S7: CTRL1 bit 26 is part of the FRDDR select, and the
+ * gain enable register is outside the SPDIF output register range.
+ */
+static const struct snd_kcontrol_new s7_spdifout_controls[] = {
+	SOC_DOUBLE("Playback Switch", SPDIFOUT_CTRL0, 22, 21, 1, 1),
+	SOC_SINGLE("Playback Channels Mix Switch",
+		   SPDIFOUT_CTRL0, 23, 1, 0),
+};
+
 static int axg_spdifout_set_bias_level(struct snd_soc_component *component,
 				       enum snd_soc_bias_level level)
 {
@@ -386,6 +414,17 @@ static const struct snd_soc_component_driver axg_spdifout_component_drv = {
 	.legacy_dai_naming	= 1,
 };
 
+static const struct snd_soc_component_driver s7_spdifout_component_drv = {
+	.controls		= s7_spdifout_controls,
+	.num_controls		= ARRAY_SIZE(s7_spdifout_controls),
+	.dapm_widgets		= s7_spdifout_dapm_widgets,
+	.num_dapm_widgets	= ARRAY_SIZE(s7_spdifout_dapm_widgets),
+	.dapm_routes		= axg_spdifout_dapm_routes,
+	.num_dapm_routes	= ARRAY_SIZE(axg_spdifout_dapm_routes),
+	.set_bias_level		= axg_spdifout_set_bias_level,
+	.legacy_dai_naming	= 1,
+};
+
 static const struct regmap_config axg_spdifout_regmap_cfg = {
 	.reg_bits	= 32,
 	.val_bits	= 32,
@@ -393,18 +432,38 @@ static const struct regmap_config axg_spdifout_regmap_cfg = {
 	.max_register	= SPDIFOUT_MUTE_VAL,
 };
 
+static const struct axg_spdifout_match_data axg_spdifout_match_data = {
+	.component_drv	= &axg_spdifout_component_drv,
+	.field_mask	= REG_FIELD(SPDIFOUT_CTRL0, 4, 11),
+};
+
+static const struct axg_spdifout_match_data s7_spdifout_match_data = {
+	.component_drv	= &s7_spdifout_component_drv,
+	.field_mask	= REG_FIELD(SPDIFOUT_CTRL0, 0, 15),
+};
+
 static const struct of_device_id axg_spdifout_of_match[] = {
-	{ .compatible = "amlogic,axg-spdifout", },
-	{}
+	{
+		.compatible = "amlogic,axg-spdifout",
+		.data = &axg_spdifout_match_data,
+	}, {
+		.compatible = "amlogic,s7-spdifout",
+		.data = &s7_spdifout_match_data,
+	}, {}
 };
 MODULE_DEVICE_TABLE(of, axg_spdifout_of_match);
 
 static int axg_spdifout_probe(struct platform_device *pdev)
 {
+	const struct axg_spdifout_match_data *data;
 	struct device *dev = &pdev->dev;
 	struct axg_spdifout *priv;
 	void __iomem *regs;
 
+	data = of_device_get_match_data(dev);
+	if (!data)
+		return dev_err_probe(dev, -ENODEV, "failed to match device\n");
+
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
 		return -ENOMEM;
@@ -421,6 +480,11 @@ static int axg_spdifout_probe(struct platform_device *pdev)
 		return PTR_ERR(priv->map);
 	}
 
+	priv->field_mask = devm_regmap_field_alloc(dev, priv->map,
+						   data->field_mask);
+	if (IS_ERR(priv->field_mask))
+		return PTR_ERR(priv->field_mask);
+
 	priv->pclk = devm_clk_get(dev, "pclk");
 	if (IS_ERR(priv->pclk))
 		return dev_err_probe(dev, PTR_ERR(priv->pclk), "failed to get pclk\n");
@@ -429,7 +493,7 @@ static int axg_spdifout_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->mclk))
 		return dev_err_probe(dev, PTR_ERR(priv->mclk), "failed to get mclk\n");
 
-	return devm_snd_soc_register_component(dev, &axg_spdifout_component_drv,
+	return devm_snd_soc_register_component(dev, data->component_drv,
 			axg_spdifout_dai_drv, ARRAY_SIZE(axg_spdifout_dai_drv));
 }
 

-- 
2.56.1

