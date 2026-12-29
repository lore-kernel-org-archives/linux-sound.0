Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544823;
	b=42QEWTTBtLeCkc6AMHSA7gZkqFzAl7c7kjyXmjrv3s8mZ9ANhmcnlNOdVT7NPSj8/HnD
	 ZEzNb96XGwVeHJchlzqxd4gMdTV0ww3Q7Cbon1bfuCVvE3b3LCM72WPeqMuOKFnLOqpm0
	 etoFoeW5qkz68TGnWcwE5pZoJfNhT7+mQi6Y52/RuvU2DDZ0674j0dYCZ/+Yw7I7pEaEz
	 FJv8wO6hMa/ytqodw6Ar7ENnLobYY8CeuU+4iBSYkkdW8/V7Nz3ipUOrewOIpX0sAD1Ww
	 s/uck7Jraiejzgp4EEdu1pj7yVwzpeikJoDO8zOjI/oyBao/AgG4h08uQvHofVQZYVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZbQn5LUzJLsc3x3q9ENhGHvfbLyK5NLoftTFPwrQrmE=;
	b=ADXCEF8OptR3l9GrpeZYfkNTgXjanAQgmnSwljcpjq2/JhIXwT+20RAEedpTQ7vEghub
	 i5eV5IZvh2GPpmCJu25D92v0l+pppN3rT5HSGD2fkuqYc912djfUc3eCkoIIlJ02YlBil
	 Uzyu98vzD1bAca3zZYCKAgFvqNDm9J+u2GzFykGYsWP0fUqdUeHdjj7Lko6VFXf/Z9Qx+
	 l/co4DivJrp40h2zvUKlwwN4621+3Ixdhgvvq+DaohtU8QcKW9moA/KRLd6jVF0JveIe4
	 +9rCuVcpuIeRgxY5LGyfcjdQ4g7w6Lw/8rD5FfYlPN7NmGNpMJytL9+APwv9dhJ8fAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f0AInO1z;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2809E606A68D
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 11:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2809E606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f0AInO1z
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso2086031f8f.3
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 03:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544821; x=1799149621; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbQn5LUzJLsc3x3q9ENhGHvfbLyK5NLoftTFPwrQrmE=;
        b=f0AInO1z7dQeHkD0FGSlyPgXjbIIxd8Y6bngIasUqAeeuP6OLJdIGiYA2x/HO83ZmZ
         0mN8oopQ4BHTpmWzs1JJMD3imc6bxdS2IDFMPbqBocGgzQZaJnraW/mwZcancDlrGcDm
         ksRgk77ILVQH01K98z+5TqHvNAY8RHVSFXEoP6vEdX8AmcBBIfXrjGDnK3aFrELeUEgH
         uw64vZNfATMGCBscHpyj2MXiSv627iGgr3qUhVuo9/vNv3G0kbt6pBAY4ONf62iNEm26
         9bsZVc72Lx3d1MqDe62+xrn+/ggD9QmYSO9qYlT3Ep79BU9FkPyyjrYzLVisBJJ3d7gP
         6oRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544821; x=1799149621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZbQn5LUzJLsc3x3q9ENhGHvfbLyK5NLoftTFPwrQrmE=;
        b=mk9QS7ItjL+eh0qaKia5u7l8BuO2IUJCAnUxDptoUfIw5zOatGtfKJ3+dKfCmV7/VO
         1FRZMKrgACrIl5RLufWsaN5qUbuYYk6IUgmLKnI60wKDP1HtbUKOdDPv/Q16oerVET+M
         iw/AwLK/sylV7shF8sAjegpBO6KoJksDCXmAEsacuxbt6fmuFn4jxEet16eFU/CjqH/5
         cWc8pQ1hQO4R4xSyF00mfm/mqrq4ImWj40g6RzGe4SiwcBPDuxdvcuVpwB6KMevmiv4g
         6DqgYwRq08Wu/jBJuhh5ytLZ/8Wq9u8QUmDFcmmhOgaphoLFatdKmlQVeHYt9Rn1dqr9
         mhBw==
X-Forwarded-Encrypted: i=1; AL+hErG0TxQ0YTYKLz1Ie9+nOub9LSxJEm6rUK919VzaVoM+8mUtRV1MufRUyZlaknvaVZCtQ63Di+fYWklB1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEun0jeAoOdmkY/bQVroZC53eeyYH3HT92njxEI+cSc6QJZp0nm
	50P4WKFB7fOcJC+7SxnE91G+jirgg1N1SVCjR6rzRpYYTRHWa8VBWJjyWBCjpoRl1lg=
X-Gm-Gg: AZFdTZeouFSIkx4spULlyxo/mNUiXPoXbAkhdzJwKont6m3hOzDsanZhzx/2m+7ChO1
	Ta3IiqpdpC3tYfjyMsz10ZfB35ugCMgxdsa+v+q3CblEWV7zCIP3D6HFNDqLaR9x8bqNycJf/LZ
	X4/rXbvzj6ERfCC2R1PYDQQTgLlM8IZQUNgBbNZsvNgxjx9chUFWkN+tvQOHmN14MPhe6UYuBzd
	/Gn6TbED1ZD9g5TUmKIvkbGpsoXXJH1IOZRyECYEr0aXV0smDE108m+LxUU1QOgIFial2dJVC+s
	UD5RZ+KEcgo6z2mB+TtVNxbVNGid7pQ+8svGcWutWIthRqUE0tYkobqlooG2CSmteKBTVaCAZfS
	6AmqHGXpkQLqJ6kbYKpP0JWHF7+MVbkCFhRBP4Bjeef0efkZYhoPi+iqsugK1S8YrMQ9sDhM4CT
	WCRcFdUwGz8ePsPisFeh1hkYXAwastDY4clnCuwTEaUqTiExk0lem4grXmyq7961pY3iis5+gQp
	0InV6qTqSpiJISB1vd+CHv2JMq9mVD4v2odPTxZ2+W0mukEqix2g27mF6NnhmN2n8O+8E7MpwHB
	3z72bDML6pyu6DAXUJOBRzRiDL1cfR8RaYZNhHpC3juFNld/hzBU0z1xZyDckmZVThV+AcGPh9/
	y2/3F4LDGRQyu8qOg0FMNjAfOqcKkxlhz9uVo2W7AaEhSjfDKfULNce/Sig==
X-Received: by 2002:a05:600c:3e85:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bdcf8d67e4mr359829765e9.21.1798544821636;
        Tue, 29 Dec 2026 03:47:01 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:47:01 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:46:50 +0100
Subject: [PATCH 2/4] ASoC: meson: axg-toddr: Add S7 support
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
Message-Id: <20261229-upstream-s7-audio-asoc-v1-2-b92dba53f52e@baylibre.com>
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

On S7, the capture FIFO (TODDR) selects its input with CTRL1[30:26],
not CTRL1[31:28] as on SM1. With the SM1 data, only input 0 (TDMIN A)
is selected correctly: SPDIF in, for instance, captures nothing.

Add S7 data with the input mux on the whole new field. The inputs above
15 are reserved, so the SM1 input list is kept; the rest of the FIFO
works as on SM1.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 sound/soc/meson/axg-toddr.c | 56 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/sound/soc/meson/axg-toddr.c b/sound/soc/meson/axg-toddr.c
index 03512da4092b..0093ab03c41e 100644
--- a/sound/soc/meson/axg-toddr.c
+++ b/sound/soc/meson/axg-toddr.c
@@ -25,6 +25,7 @@
 #define CTRL0_TODDR_LSB_POS		GENMASK(7, 3)
 #define CTRL1_TODDR_FORCE_FINISH	BIT(25)
 #define CTRL1_SEL_SHIFT			28
+#define CTRL1_S7_SEL_SHIFT		26
 
 #define TODDR_MSB_POS	31
 
@@ -325,6 +326,58 @@ static const struct axg_fifo_match_data sm1_toddr_match_data = {
 	.dai_drv		= &g12a_toddr_dai_drv
 };
 
+static const unsigned int s7_toddr_sel_values[] = {
+	0, 1, 2,  3,  4,  5,  6,  7,
+	8, 9, 10, 11, 12, 13, 14, 15
+};
+
+static SOC_VALUE_ENUM_SINGLE_DECL(s7_toddr_sel_enum, FIFO_CTRL1,
+				  CTRL1_S7_SEL_SHIFT, 0x1f,
+				  sm1_toddr_sel_texts, s7_toddr_sel_values);
+
+static const struct snd_kcontrol_new s7_toddr_in_mux =
+	SOC_DAPM_ENUM("Input Source", s7_toddr_sel_enum);
+
+static const struct snd_soc_dapm_widget s7_toddr_dapm_widgets[] = {
+	SND_SOC_DAPM_MUX("SRC SEL", SND_SOC_NOPM, 0, 0, &s7_toddr_in_mux),
+	SND_SOC_DAPM_AIF_IN("IN 0",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 1",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 2",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 3",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 4",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 5",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 6",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 7",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 8",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 9",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 10", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 11", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 12", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 13", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 14", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 15", NULL, 0, SND_SOC_NOPM, 0, 0),
+};
+
+static const struct snd_soc_component_driver s7_toddr_component_drv = {
+	.dapm_widgets		= s7_toddr_dapm_widgets,
+	.num_dapm_widgets	= ARRAY_SIZE(s7_toddr_dapm_widgets),
+	.dapm_routes		= sm1_toddr_dapm_routes,
+	.num_dapm_routes	= ARRAY_SIZE(sm1_toddr_dapm_routes),
+	.open			= axg_fifo_pcm_open,
+	.close			= axg_fifo_pcm_close,
+	.hw_params		= g12a_fifo_pcm_hw_params,
+	.hw_free		= axg_fifo_pcm_hw_free,
+	.pointer		= axg_fifo_pcm_pointer,
+	.trigger		= axg_fifo_pcm_trigger,
+	.legacy_dai_naming	= 1,
+};
+
+static const struct axg_fifo_match_data s7_toddr_match_data = {
+	.field_threshold	= REG_FIELD(FIFO_CTRL1, 12, 23),
+	.component_drv		= &s7_toddr_component_drv,
+	.dai_drv		= &g12a_toddr_dai_drv
+};
+
 static const struct of_device_id axg_toddr_of_match[] = {
 	{
 		.compatible = "amlogic,axg-toddr",
@@ -335,6 +388,9 @@ static const struct of_device_id axg_toddr_of_match[] = {
 	}, {
 		.compatible = "amlogic,sm1-toddr",
 		.data = &sm1_toddr_match_data,
+	}, {
+		.compatible = "amlogic,s7-toddr",
+		.data = &s7_toddr_match_data,
 	}, {}
 };
 MODULE_DEVICE_TABLE(of, axg_toddr_of_match);

-- 
2.56.1

