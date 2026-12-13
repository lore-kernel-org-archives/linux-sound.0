Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182308;
	b=1yiyNTcqk9DLKRBSHhAU9gk8kuwVl1NlJhYtItGQ4cSGjjJV94zZ623wT/r33ZBoI87W
	 M20fskzXJ8fnd0D1UqrkWja2ddFmZULHH6Z/ilYD55vvQMxFfGojKnWxDAzIZ7ae3p0cC
	 Yj2vyL4YcxlvdR/KrjxRXvkSQPDrfJhXEZ8JAGzLXlEgX08QHTdISgbhq982JWCz3AkCl
	 bKtxpe1PgzM8P4QNS9lGXmwvOthBjAl91YUdiQkwCNN8rqYEQkjViY0WCpk8Siwt4tVXK
	 mvGLpa6P9aU3PbHg/2J+6LAP3sHGtP4in1FAboK7xQ5ljtGAkI4W4ej/GCdGAkp3Ucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182308;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=xWOB/LE6+VcNgycS40j3QcZnUH+q2AVkpLMnQ3qWr7c=;
	b=srdau/0czzd+KImsNu2Ntu3sZ1oe/6P5j1EYQNIzlrscwbhTXa0/nqo0+P7Rx7M64yxl
	 K+rByhhshO3WtxYwFL9S+UikVmMuco7fG1F7/GkmbMp31saPaJ9CKM/LKW2aTM7m/kVqK
	 R72aJLYfakEBce00MkQgRRSCT8/xd/VZ8s+Ti32VXj1RebmoSX2Ee44Tt32fVPgzlUAim
	 yipfNrAVtXjHTwbg3a6uTBp9dVkGzvbsXUh9BNNMSodojYv2K5qDyi/VNCPKTpJztQs1F
	 TWgZYTl5FryWRw6fMWLtd1Wg9eed5Qmo0YWziWB3QMsVnh7BVGMAw3JPmzQSO/q0JOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YKkNZo7q;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A69C606A338;
	Sun, 13 Dec 2026 17:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A69C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YKkNZo7q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=xW
	OB/LE6+VcNgycS40j3QcZnUH+q2AVkpLMnQ3qWr7c=; b=YKkNZo7qKsAlol+zyn
	DJ8gXBaUueVfRnZ4TVv3rcsutkPZQD/Lz7hiWwECJHMPh/wQMlRPr51QSkjJ5opd
	z8eBqscnKA6osI5wu7PKKrHhDJbb64o59zOKu9fJ0qAnB1PxM+J+Hnl9CsIV03Fk
	svOWhuENJEpdXx/OzPYN27fO4=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3H8RD0x5r19POOQ--.642S2;
	Mon, 14 Dec 2026 01:17:56 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: broonie@kernel.org,
	srini@kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v2] ASoC: codecs: wcd938x: handle impedance failures
Date: Mon, 14 Dec 2026 01:17:55 +0800
Message-ID: <20261213171755.27030-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:_____wD3H8RD0x5r19POOQ--.642S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Xry3uF4rur18AF47KF1ftFb_yoWxtryfpa
	90ka90kryjv3WY934Yy3ykZ347ur4xAF47CayxK3yUJws8Jr95Gr18K3409Fy5tFZ5JryD
	uFWqqw4kA3W8Ka7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRnL0nUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QRobWse00QQ5AAA3+

When the impedance ramp does not complete, c1 or x1 is zero and the
measurement helper leaves zdet at 0.  calc_impedance() then treats that
as a valid, very low impedance and can report a mono headphone even
though nothing is plugged.

Make the measurement helper report whether a valid impedance was
obtained and abort the classification on failure, leaving the plug type
unchanged.  Keep one warning for the failure instead of one error per
ramp.

Tested on the Xiaomi Pad 6S Pro (sm8550), which has no 3.5mm jack and
therefore hits this path on every boot: four errors become one warning
and the jack is no longer classified as mono.  Injected 32 ohm values
still classify as stereo, and injected floating values are reported as
an invalid or extension cable.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 sound/soc/codecs/wcd938x.c | 59 +++++++++++++++++++++++++++-----------
 1 file changed, 42 insertions(+), 17 deletions(-)

diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
index 1c4833584..6086caccf 100644
--- a/sound/soc/codecs/wcd938x.c
+++ b/sound/soc/codecs/wcd938x.c
@@ -2060,9 +2060,9 @@ static int wcd938x_mbhc_micb_ctrl_threshold_mic(struct snd_soc_component *compon
 	return wcd938x_mbhc_micb_adjust_voltage(component, micb_mv, MIC_BIAS_2);
 }
 
-static void wcd938x_mbhc_get_result_params(struct snd_soc_component *component,
-						s16 *d1_a, u16 noff,
-						int32_t *zdet)
+static bool wcd938x_mbhc_get_result_params(struct snd_soc_component *component,
+					   s16 *d1_a, u16 noff,
+					   int32_t *zdet)
 {
 	struct wcd938x_priv *wcd938x = snd_soc_component_get_drvdata(component);
 	int i;
@@ -2070,6 +2070,7 @@ static void wcd938x_mbhc_get_result_params(struct snd_soc_component *component,
 	s16 c1;
 	s32 x1, d1;
 	int32_t denom;
+	bool valid = false;
 	static const int minCode_param[] = {
 		3277, 1639, 820, 410, 205, 103, 52, 26
 	};
@@ -2091,16 +2092,19 @@ static void wcd938x_mbhc_get_result_params(struct snd_soc_component *component,
 		usleep_range(5000, 5050);
 
 	if (!c1 || !x1) {
-		dev_err(component->dev, "Impedance detect ramp error, c1=%d, x1=0x%x\n",
-			c1, x1);
+		dev_warn(component->dev, "Impedance ramp failed, c1=%d, x1=0x%x\n",
+			 c1, x1);
 		goto ramp_down;
 	}
 	d1 = d1_a[c1];
 	denom = (x1 * d1) - (1 << (14 - noff));
-	if (denom > 0)
+	if (denom > 0) {
 		*zdet = (WCD938X_MBHC_ZDET_CONST * 1000) / denom;
-	else if (x1 < minCode_param[noff])
+		valid = true;
+	} else if (x1 < minCode_param[noff]) {
 		*zdet = WCD938X_ZDET_FLOATING_IMPEDANCE;
+		valid = true;
+	}
 
 	dev_dbg(component->dev, "%s: d1=%d, c1=%d, x1=0x%x, z_val=%d (milliohm)\n",
 		__func__, d1, c1, x1, *zdet);
@@ -2118,14 +2122,17 @@ static void wcd938x_mbhc_get_result_params(struct snd_soc_component *component,
 		if (i == WCD938X_ZDET_NUM_MEASUREMENTS)
 			break;
 	}
+
+	return valid;
 }
 
-static void wcd938x_mbhc_zdet_ramp(struct snd_soc_component *component,
-				 struct wcd938x_mbhc_zdet_param *zdet_param,
-				 int32_t *zl, int32_t *zr, s16 *d1_a)
+static bool wcd938x_mbhc_zdet_ramp(struct snd_soc_component *component,
+				   struct wcd938x_mbhc_zdet_param *zdet_param,
+				   int32_t *zl, int32_t *zr, s16 *d1_a)
 {
 	struct wcd938x_priv *wcd938x = snd_soc_component_get_drvdata(component);
 	int32_t zdet = 0;
+	bool ok = true;
 
 	snd_soc_component_write_field(component, WCD938X_MBHC_NEW_ZDET_ANA_CTL,
 				WCD938X_ZDET_MAXV_CTL_MASK, zdet_param->ldo_ctl);
@@ -2147,7 +2154,8 @@ static void wcd938x_mbhc_zdet_ramp(struct snd_soc_component *component,
 			   WCD938X_ANA_MBHC_ZDET, 0x80, 0x80);
 	dev_dbg(component->dev, "%s: ramp for HPH_L, noff = %d\n",
 		__func__, zdet_param->noff);
-	wcd938x_mbhc_get_result_params(component, d1_a, zdet_param->noff, &zdet);
+	ok &= wcd938x_mbhc_get_result_params(component, d1_a, zdet_param->noff,
+					     &zdet);
 	regmap_update_bits(wcd938x->regmap,
 			   WCD938X_ANA_MBHC_ZDET, 0x80, 0x00);
 
@@ -2155,17 +2163,20 @@ static void wcd938x_mbhc_zdet_ramp(struct snd_soc_component *component,
 
 z_right:
 	if (!zr)
-		return;
+		return ok;
 	/* Start impedance measurement for HPH_R */
 	regmap_update_bits(wcd938x->regmap,
 			   WCD938X_ANA_MBHC_ZDET, 0x40, 0x40);
 	dev_dbg(component->dev, "%s: ramp for HPH_R, noff = %d\n",
 		__func__, zdet_param->noff);
-	wcd938x_mbhc_get_result_params(component, d1_a, zdet_param->noff, &zdet);
+	ok &= wcd938x_mbhc_get_result_params(component, d1_a, zdet_param->noff,
+					     &zdet);
 	regmap_update_bits(wcd938x->regmap,
 			   WCD938X_ANA_MBHC_ZDET, 0x40, 0x00);
 
 	*zr = zdet;
+
+	return ok;
 }
 
 static void wcd938x_wcd_mbhc_qfuse_cal(struct snd_soc_component *component,
@@ -2243,7 +2254,13 @@ static void wcd938x_wcd_mbhc_calc_impedance(struct snd_soc_component *component,
 	/* First get impedance on Left */
 	d1 = d1_a[1];
 	zdet_param_ptr = &zdet_param[1];
-	wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, &z1L, NULL, d1);
+	if (!wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, &z1L, NULL, d1)) {
+		dev_warn(component->dev,
+			 "impedance measurement failed, leaving plug type unchanged\n");
+		*zl = WCD938X_ZDET_FLOATING_IMPEDANCE;
+		*zr = WCD938X_ZDET_FLOATING_IMPEDANCE;
+		goto zdet_complete;
+	}
 
 	if (!WCD938X_MBHC_IS_SECOND_RAMP_REQUIRED(z1L))
 		goto left_ch_impedance;
@@ -2276,7 +2293,13 @@ static void wcd938x_wcd_mbhc_calc_impedance(struct snd_soc_component *component,
 		__func__, *zl);
 
 	/* Start of right impedance ramp and calculation */
-	wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, NULL, &z1R, d1);
+	if (!wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, NULL, &z1R, d1)) {
+		dev_warn(component->dev,
+			 "impedance measurement failed, leaving plug type unchanged\n");
+		*zl = WCD938X_ZDET_FLOATING_IMPEDANCE;
+		*zr = WCD938X_ZDET_FLOATING_IMPEDANCE;
+		goto zdet_complete;
+	}
 	if (WCD938X_MBHC_IS_SECOND_RAMP_REQUIRED(z1R)) {
 		if (((z1R > WCD938X_ZDET_VAL_1200) &&
 			(zdet_param_ptr->noff == 0x6)) ||
@@ -2330,9 +2353,11 @@ static void wcd938x_wcd_mbhc_calc_impedance(struct snd_soc_component *component,
 	snd_soc_component_write_field(component, WCD938X_HPH_PA_CTL2,
 				      WCD938X_HPHPA_GND_R_MASK, 1);
 	if (*zl < (WCD938X_ZDET_VAL_32/1000))
-		wcd938x_mbhc_zdet_ramp(component, &zdet_param[0], &z1Ls, NULL, d1);
+		(void)wcd938x_mbhc_zdet_ramp(component, &zdet_param[0], &z1Ls,
+					     NULL, d1);
 	else
-		wcd938x_mbhc_zdet_ramp(component, &zdet_param[1], &z1Ls, NULL, d1);
+		(void)wcd938x_mbhc_zdet_ramp(component, &zdet_param[1], &z1Ls,
+					     NULL, d1);
 	snd_soc_component_write_field(component, WCD938X_HPH_PA_CTL2,
 				      WCD938X_HPHPA_GND_R_MASK, 0);
 	snd_soc_component_write_field(component, WCD938X_HPH_R_ATEST,
-- 
2.56.1

