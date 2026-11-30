Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001627;
	b=H34R6W9PAgayZyl4gjBp5uFotzTHzoCRIRQJGa+fi52LcaQN4RwMGbmtZJHd3KZW5QVt
	 rP2gSN4DUc+E2o0o8sfOQtZI6VdxkmSenm7N+evviI8RN9E9P5dCpqYx0Ef5zA654PGXN
	 45b6lExs3YqSmiH/ulFMYg/aFLnyYaRvGfb7zYI9KJRxE1EXUy1qBQICoLKjD8ROej7vZ
	 RrKUpPUCZ1SLRQBscpQjMN05wa5FCL9aiLDZseRlMN3h0yaA2a/PppMEID7PsI7XCCZLJ
	 e9Dp/UjULB6+qFd5zjm/I5QJulhjKR+BlUaQcvmknQc9PfD/fN9/ujfBsZF9rd3f8KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=goUvRNJwN30nMP9rQBb2RPXxzw2IrvAhhcwEe5PPn7s=;
	b=svOmsrbojopYfiwUAgGYIN+3zewnqUemm47rbK8y3cWkxKge/RNfaF/cRtUridb1Qpa6
	 +fLpGNojDnYJZh1/t+v3qIu71kiTZZ6JAXqcmZFG1fsgAOlto0XmkwOrubcHG2B/gFxHO
	 GfIm/S007tx6NNuy6v+Tr7L0xGcZPtgaadS1MztGAGwmF3nirxzjQaH052/nRLs/g/Zhh
	 MAAGE6YPoC4emDt4b60U0XP7htGp34gXnsWT+B9H7FgpGgnGtEyKSys4rkq9i+qllr5nG
	 z7IR4tO4w+DIxndWwBbUGHDbI7cw460pts4yr4hhDzEeNKqnNOWtLgwsAHGwrYbhwaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qpX8tgQg;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B64606A32E
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 01:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B64606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qpX8tgQg
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso93913865e9.0
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 17:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001625; x=1796606425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=goUvRNJwN30nMP9rQBb2RPXxzw2IrvAhhcwEe5PPn7s=;
        b=qpX8tgQg9KhieRN9LSzy8yZCWfa3pEN82B4HPftKVezeXKOWJo59zlhyj+owSVgG4t
         UVRlhqGOuW2wD12cUMdri2RCRkauIYOkKOdj0Jl8orPS9NEwxrFtfCLoFyRLM5omj+vn
         mylMUAd5/PnHg4shy6fBfPThPMexUlfgYnTXcz2t/O/cVb3rPx5uCwGZGhnSLcmNvaZG
         fJyxaQZUaph+8Mn37bNBoKKayNx4wsz5nojeYW3+dXMkbT3vL2+v7EWHlOSAbh6Lzraf
         pXFUghptluFC1dP5YSB2wUIMF1fJUqrl7TP5Dc7sz7omfniEKTDvQjNuvMVphWOq0C3R
         B9Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001625; x=1796606425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=goUvRNJwN30nMP9rQBb2RPXxzw2IrvAhhcwEe5PPn7s=;
        b=sXuUNT3wRY7xhZ4dH+uKTosBt6EQZrMUtjsBzi7/BrkLFXnMK3G69mYvuuLfKjXTAS
         +QidLqXgpNU8VtHfM1eVDrsN8jYscFKFYRUmyz2L5rIEWvuhTKzjwknWEXmiN1dLFe3x
         PEm3Iu5aRxfpCwYfXzDHySn2FNlPmgVpmUIk/OMWJxeX7vnf6C/lqxrxvAwdCoXvdeJh
         A1pv4eMMIRexiRjaux07dG8/t4UgV7f7ZJFp9mo1McfvXrdGLuh7/jEWpJEF9qeUP6CS
         IoPA4vFIBXpBK9J/GZHxmoDbDL5AXXZCPMXNx5/OazRGaZ06XRA+5n2OESC7WKrrAQ+g
         CA2A==
X-Forwarded-Encrypted: i=1; AL+hErHkNtA8XG2TUROhaOsXlZgvFfb0ak/Mzx36rpX8ZTwCuZi9pLYtpkynORCPXxFn3PmY6G7X8fJ0xC+s9A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+TAnBFrVgAlPTOIDiGEhqFkaVTWwi17QxVte/Hyu26FATm6wJC
	JGkix8Y5q9eeAWNb8sOtY9CCE4Ql5KxNebT6MYp/OKnR/fJ6xxhOmeLCA/xCcK0=
X-Gm-Gg: AZFdTZe0H1UWoX/rUacK2LJX7/y/o5dHMZX0VDa/SLCQkTtc1IVvETrHszAp2DUlfwX
	Sz2DekPtBXy3+VQTE0EziA47C9lJK8rFNK55HUTAzO40Gj0IVB52OvhaLERVFpFUA7H/x4Vq/dT
	qdfk7kumH5DXAPxtZu/27VHou7QWKGNzxIOGR0YvuDDubA1p2tP6JkqjErXqqf/THxC8Jk1kFh9
	nJIY0WdPF4BbuXzljFzDeAmVmsThaiTv64yyPvLMU29v74d2LU+eQYJ0riyK4egR2t+ReFwjn4F
	RRpjA2qowTxyDd/DdTFlXEMdr188QaTjzLrGPc1pVa+NfimFEG3TLZi3/3JxxKen5lfesQaeP24
	OsiZXHbP/9rfnrxEiqOMijpyWzs3j9nrDIpaHpA+8raWAOVhFkQePsqVekDvJczaQ2rIc/IaP3M
	jVOrFl6G6/AxUdcW8SM4alL858W7YtkuCLiqowzgzuPzYibroPOH1wlBtLywQJTczeTy+O5dwI/
	Id7JtP7Ne47asjn2IuE0towMJTmgwa9/GZxnOozeudJPwQgKfUKqJwdeIyRbgOwl3J1gPRgCY/q
	5KOQaMSXdG6gTQFipRFMiexcQS4BaG/dUkcJJ3QDN0RrYIwqswnMw6v5VPV0H6BlTnQAg08Tjqx
	H
X-Received: by 2002:a05:600c:828e:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bb88785898mr653993045e9.0.1796001625167;
        Sun, 29 Nov 2026 17:20:25 -0800 (PST)
Received: from h7015t.. ([193.207.232.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm860513975e9.1.2026.11.29.17.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:20:24 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 2/3] ASoC: qcom: sc8280xp: move Arduino Monza config out of qcs8275_priv_data
Date: Mon, 30 Nov 2026 02:20:13 +0100
Message-Id: <20261130012014.181326-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
References: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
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

Commit 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls
for qcs8275") attached Arduino VENTUNO Q (Monza) MAX98090 widgets, pin
switches, DAI format, and 256*fs codec sysclk setup directly to
qcs8275_priv_data, which backs the generic "qcom,qcs8275-sndcard"
compatible already used by Monaco EVK, Monaco AC EVK, and other QCS8275
carrier boards.

On non-Monza QCS8275 boards this causes multiple regressions:
- Replaces sc8280xp_dapm_widgets with max98090_dapm_widgets and adds
  max98090_controls, exposing six nonexistent MAX98090 pin switches on
  Monaco EVK / Monaco AC EVK, colliding with max98357a's "Speaker" DAPM
  widget, and dropping the "DP0 Jack".."DP7 Jack" widgets.
- Forces codec_sysclk_set (256 * rate on MI2S, bitclock rate on TDM) and
  codec_dai_fmt (I2S | NB_NF | BC_FC) onto every QCS8275 board's codecs,
  breaking codecs clocked from a different MCLK rate or DAI format.

Move the MAX98090 configuration to a dedicated monza_priv_data entry
bound to "arduino,monza-sndcard" and restore qcs8275_priv_data to the
generic QCS8275 defaults while keeping LPI_MI2S DAI ID handling in
sc8280xp_snd_hw_params(). Fall back to monza_priv_data when matching
"qcom,qcs8275-sndcard" on an "arduino,monza" machine so existing DTBs
continue to work.

Fixes: 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls for qcs8275")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 sound/soc/qcom/sc8280xp.c | 34 ++++++++++++++++++++++++++++------
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index e136407c56bf..874b4a19c78a 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -3,6 +3,7 @@
 
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
@@ -522,6 +523,9 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
 	}
 }
 
+static const struct qcom_snd_soc_common monza_priv_data;
+static const struct qcom_snd_soc_common qcs8275_priv_data;
+
 static int sc8280xp_platform_probe(struct platform_device *pdev)
 {
 	struct snd_soc_card *card;
@@ -542,6 +546,15 @@ static int sc8280xp_platform_probe(struct platform_device *pdev)
 	if (!data->priv)
 		return -ENODEV;
 
+	/*
+	 * Legacy monaco-arduino-monza DTBs used the generic
+	 * "qcom,qcs8275-sndcard" compatible before "arduino,monza-sndcard"
+	 * was introduced.
+	 */
+	if (data->priv == &qcs8275_priv_data &&
+	    of_machine_is_compatible("arduino,monza"))
+		data->priv = &monza_priv_data;
+
 	card->owner = THIS_MODULE;
 	card->dev = dev;
 	dev_set_drvdata(dev, card);
@@ -602,6 +615,18 @@ static const struct qcom_snd_soc_common maili_priv_data = {
 	.wcd_jack = true,
 };
 
+static const struct qcom_snd_soc_common monza_priv_data = {
+	.driver_name = "qcs8300",
+	.dapm_widgets = max98090_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(max98090_dapm_widgets),
+	.controls = max98090_controls,
+	.num_controls = ARRAY_SIZE(max98090_controls),
+	.codec_sysclk_set = true,
+	.codec_dai_fmt = SND_SOC_DAIFMT_NB_NF |
+			 SND_SOC_DAIFMT_I2S |
+			 SND_SOC_DAIFMT_BC_FC,
+};
+
 static const struct qcom_snd_soc_common nord_priv_data = {
 	.driver_name = "nord",
 	.mi2s_bclk_enable = true,
@@ -662,12 +687,8 @@ static const struct qcom_snd_soc_common rubikpi3_priv_data = {
 
 static const struct qcom_snd_soc_common qcs8275_priv_data = {
 	.driver_name = "qcs8300",
-	.dapm_widgets = max98090_dapm_widgets,
-	.num_dapm_widgets = ARRAY_SIZE(max98090_dapm_widgets),
-	.controls = max98090_controls,
-	.num_controls = ARRAY_SIZE(max98090_controls),
-	.codec_sysclk_set = true,
-	.codec_dai_fmt = SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S | SND_SOC_DAIFMT_BC_FC,
+	.dapm_widgets = sc8280xp_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(sc8280xp_dapm_widgets),
 };
 
 static const struct qcom_snd_soc_common sc8280xp_priv_data = {
@@ -731,6 +752,7 @@ static const struct qcom_snd_soc_common sm8750_priv_data = {
 };
 
 static const struct of_device_id snd_sc8280xp_dt_match[] = {
+	{ .compatible = "arduino,monza-sndcard", .data = &monza_priv_data },
 	{ .compatible = "ayaneo,pocket-s2-sndcard", .data = &ayaneo_ps2_priv_data },
 	{ .compatible = "qcom,eliza-sndcard", .data = &eliza_priv_data },
 	{ .compatible = "qcom,hawi-sndcard", .data = &hawi_priv_data },
-- 
2.34.1

