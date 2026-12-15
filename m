Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332391;
	b=IhtSyvSLfuUnZ/C28tMPVEtJrXs+5RglyRaSyLnrKBT+ytFU0w2rrRpb6qSPwOEXEGKD
	 p+6bGj5xk2r1wDg4HztZCcI5JpO5WN7/M2sAMYHw/zMg9QAbRDoxX7TIAbGT2yspB9lZV
	 28TSoGHZk4kWgEHXheymBCAqNtOUef8pXQsab2GQZm7fI3KooISm4SMVbOVN43IMNxgdN
	 WuTzUhTOJ3LhO7c6dljRjL4sBx2kCOTPusFbEgzgVFrfCV8QlAIw5btP5M0BqZpKD7Kda
	 MeP1p4TvuULp+UvXFTGj7+eKldMBih7921+YJtFPJLyEBekQIeP+JLhTBngIOrG49Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=akHbtq8MpnW/BViCi03udCmapEbNddsvHWqbrak+ybE=;
	b=R6dc/NSm/CNzCTVBNb5wnHOKX6gSIzT7/Ks2WN2kE0FSNONe497CZ5MHi5q3Sw69T9wp
	 G0iPxdpP+MfbJJlJnzPOGXs0X3XsbXfH3ebz1KUMZ+d+E4z/nR+thTf2r6IMbpwA0ST6I
	 x5txfkHNlNQOybIa55/ZmAet8yzh8ay2OrXe0KVYdezy7BpVh0b9s5U8yllOmRChX5WzK
	 fLgS0fM31CxtDunfG0/0XRDUuSKcdMRS5qtq6+PkAhmpmaNtClFI49Zn11YJrwMf2yDah
	 ldtBEE1ASo/zagvbY634x2DSyoi8qXHE+yR9U9HzDTNb31ngeEubY+frYHj96sOEtGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFIGHxsB;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B80606A32E
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 10:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5B80606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFIGHxsB
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f1d18fbb98so4905705ad.3
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 02:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332390; x=1797937190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akHbtq8MpnW/BViCi03udCmapEbNddsvHWqbrak+ybE=;
        b=uFIGHxsBe0BTMv9WNxqCNT+NN7Ge8ImGEgjG/Nuaa/RR27QzlWRMmq05sRCuHcVZIN
         /EcoG9QbSMw+xXkYKy7RkJ5GQ9Ulo8Q8rs1/gU7ZOAynQkM8S+w2sH50SaKUnBv6n/90
         UjSl3LtBv9a44lyc+cZauTEf7KNkV2/hEEMnp+uQhTuC6kKNIuPORSXFj0Qu2WkhVnNb
         cHW4mSguwWu08MxtpdFHncqt2m3ECBoOuiHomxHckS+NNwN1GkYe5LtoYwIDusd8aS+k
         YL7V1wfmHNfsgNnLE5tSVZTxzCHOoMi8hw17WIncLKP20xfpKWtxXMqTPUJwRh4ab/8T
         ew6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332390; x=1797937190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=akHbtq8MpnW/BViCi03udCmapEbNddsvHWqbrak+ybE=;
        b=eaEC6wGnle5Fcb1z6JtFogZPFEzEEmR0vIx0CoGyMtC8dwq1i9+upsYRdzHi/AlEcc
         EoKW3mYwxDRQ+nGMp5zLTluWBYNPSIcNXyk+S/fg1+BYjQZNEp0260ChnTevDz/zI430
         V3TxC8SC8vEKnidUjJ5yUO3ldu2QlddLHVHL3g1cCGSzA8tg8bCFtE0hXpSVbhDoY4M+
         VGrt88lpnanOZ8Cgz+LK6eUQ8trr1y613nihLINrtJj2E5l6hEUubGYt2WBjHl2m1Sui
         tbPDCyAGVDKIFDcaS8dOG2SeHEexQ98HI7NXrwJYlMF3YyYj+xGpiMeUG/ddl/Ug+Chu
         fPvg==
X-Gm-Message-State: AB4q+uHeb/iLRkcGarrSrihYzPYkTCdu9EJprmE0cYnnmxdv3jg+1h73
	9yFm6gaGSK56XcrFlQjNGS00+brigYLCVK6BrJhABLGiq0xf/DfAwt5y
X-Gm-Gg: AZFdTZdT2cRxFINRWD94dEjuK/wZXbOSrQ1QW3B2baFpGeUkFUfCJm/b1C6z2+hYT3y
	bJpcmq7HK+yF4DPP9wx+5T/hRG+X0lB8i51YZ8PuNTPExhceGx5ruRDs+Gy82Dy0lC/22y6t7Zd
	qFXaS3FD9dLCLTT4m8HubfV8sNE7vErByZpl2QzfPqwrCdC7NmMYMvhiWO0UN/RHAR7qiBWRCs5
	JfxiMVCg6Z4Tr5XhFUbx10j3zSxTPOXzU0lCUoCZtKuzkyeOc7AL4iyLDBsw63a/5u0zMHn+/Q7
	uQtYyIB9sw/5JzdOGbO0OV2/GbvdSPAU+9RTRVyOuH0IW8BeetYmRzWko9byT7yaCLvVK30L1br
	eGdNCCdcwthq0wl4nVFDbLWEnSTeOjvQ2mt4l+X+lbgKsEAOtb0Vax5aLohbp8kXVMSYcHvJFMF
	hiqO8NOWTX+1NN7rYx5mbNYBmEB9plRA/aQzPoHiHBt2/NONSyGDC9PFJluXrO8/EQvgOO7Hkuk
	/g1jKP12YsgRGi4tDkJwLzFcYZEIvU1kneOHKDrI+0yXKs0UV7SnnWzls8ie/RtQgb+rP1YlkZw
	ogvUDiP/HJyp64j8/dWJYZwaxUsugXt4tLFyv7pwBiOsyPT633y50nMPKQ==
X-Received: by 2002:a17:903:1b0c:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f4a92d0b59mr76615785ad.40.1797332390292;
        Tue, 15 Dec 2026 02:59:50 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([165.85.218.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm15338875ad.54.2026.12.15.02.59.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:59:50 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>
Cc: linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 2/2] ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk
Date: Tue, 15 Dec 2026 12:58:11 +0200
Message-ID: <20261215105811.704-3-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

As opposed to other NXP WM8962-based boards, the WM8962 codec on the
MR-NAVQ95 board has an external XTAL tied to the XTI/MCLK pin. As such,
the PLL ID should be that of the XTAL and not the MCLK.

Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
---
 sound/soc/fsl/fsl-asoc-card.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/sound/soc/fsl/fsl-asoc-card.c b/sound/soc/fsl/fsl-asoc-card.c
index c21bd0da145a..e0153dbc0b17 100644
--- a/sound/soc/fsl/fsl-asoc-card.c
+++ b/sound/soc/fsl/fsl-asoc-card.c
@@ -744,6 +744,22 @@ static const struct fsl_asoc_card_pdata fsl_asoc_wm8962_pdata = {
 	.num_dapm_routes     = ARRAY_SIZE(audio_map),
 };
 
+/*
+ * MR-NAVQ95 quirk: codec uses external XTAL for clock generation.
+ * Otherwise, same configuration as the generic "fsl,imx-audio-wm8962".
+ */
+static const struct fsl_asoc_card_pdata fsl_asoc_navq95_wm8962_pdata = {
+	.codec_dai_name      = "wm8962",
+	.dai_fmt             = DAI_FMT_BASE | SND_SOC_DAIFMT_CBP_CFP,
+	.codec_mclk_id       = WM8962_SYSCLK_MCLK,
+	.has_pll             = true,
+	.codec_fll_id        = WM8962_SYSCLK_FLL,
+	.codec_pll_id        = WM8962_FLL_OSC,
+	.exclude_format      = SNDRV_PCM_FMTBIT_S20_3LE,
+	.dapm_routes         = audio_map,
+	.num_dapm_routes     = ARRAY_SIZE(audio_map),
+};
+
 static const struct fsl_asoc_card_pdata fsl_asoc_wm8960_pdata = {
 	.codec_dai_name      = "wm8960-hifi",
 	.dai_fmt             = DAI_FMT_BASE | SND_SOC_DAIFMT_CBP_CFP,
@@ -1405,6 +1421,7 @@ static const struct of_device_id fsl_asoc_card_dt_ids[] = {
 	{ .compatible = "fsl,imx-audio-nau8822",        .data = &fsl_asoc_nau8822_pdata },
 	{ .compatible = "fsl,imx-audio-wm8904",         .data = &fsl_asoc_wm8904_pdata },
 	{ .compatible = "fsl,imx-audio-spdif",          .data = &fsl_asoc_spdif_pdata },
+	{ .compatible = "fsl,imx95-navq-wm8962",        .data = &fsl_asoc_navq95_wm8962_pdata },
 	{}
 };
 MODULE_DEVICE_TABLE(of, fsl_asoc_card_dt_ids);
-- 
2.53.0

