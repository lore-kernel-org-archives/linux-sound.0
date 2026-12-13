Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189332;
	b=Y1yoGNBvuGltMjGsylu7PrXXhN1JWrMEVe3sacZNx2ctQVXXBdqOIYJEs661Zz3V9i64
	 COwXijwfiqfuHPn/90V9bZlFavOPglied4QBTTWTY3MpTtMG1pmdo6ktMS5YZFIr9JdPd
	 /HcI31pbL3h2CAJq6MHqbfro9ipcNq3Y55pUXe+Y5ZDGSHW1+3pRFv74eQonZ3XHJvYh+
	 7JWEl9whq+E7wKUSCP3LxES9ZLAa9yRlLgHVJ5EhzgKb1hXqmUtgHYVbIM5lCCWTqWpWZ
	 nvVbocDs68R8o6XVUTJgU0fB8qTClIUWWi2pGqM84oTQA7JH/3cKTWeqmzNHcJSqXsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189332;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rIfsR46hwvs26XVGpKs8GOTveS/lbrBGNfIWy9O7Jjo=;
	b=Y39ED/q6pjv3ZC/kqM7nqCWWJXzh5ix2qb6xRpmw90r3HTjjhUJi7BtfE12fGvUDNFcx
	 eqSzadGRf/B9TxlJL2J6wtQ/+pjFQLCrmTajKAcj+wyVSB04nW+SRZVuKdfjUvv3PIt3d
	 4JJqQ2CTf4F3kfDbUzaEliZ8/SidEFv0YcAtCFwCvl91TPrqDQr7uy8Y1cU6TmA0ZfkK4
	 D2ccIUFZ413HLg+Sl+YgG1udCjimPk3gB1284VkXMAbsWANQGywSqIeyV0maWu2IG6F6q
	 3Y9JYWEmjQw6NuwQCiKT6vwWthWyFmfydgS4qRhGzVSskalgJeb+Q0VX/dvIL0lKwsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nLTftiTN;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A56606A32D;
	Sun, 13 Dec 2026 19:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A56606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nLTftiTN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=rI
	fsR46hwvs26XVGpKs8GOTveS/lbrBGNfIWy9O7Jjo=; b=nLTftiTNPzdxRbAnVi
	3zombyu/nMIOHc87iRpgCBNjyuvbSeJCPxiowHRSf2pDOlGf1fGWcfH/99mD828X
	xHY7q0BXcxLqrTexKHYlilI5nrE3Wf8eqAgu1pkvXZu8flsumfVOHJH7EtCR1Uvn
	08sRd1L2tCYpryK64dbNNJIso=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3X0m57h5rXxm2PQ--.27591S2;
	Mon, 14 Dec 2026 03:15:06 +0800 (CST)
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
Subject: [PATCH v3] ASoC: codecs: wcd938x: handle impedance measurement failures
Date: Mon, 14 Dec 2026 03:15:04 +0800
Message-ID: <20261213191504.29210-1-zy349931@163.com>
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
X-CM-TRANSID:_____wD3X0m57h5rXxm2PQ--.27591S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3XryDKw4xWF4fJw4fKF4Uurg_yoWfCFy5pa
	n8Aa98Kryjv3WY934Yy395Z347CrWIyFW7Ca47K3yUJwsxJF95Gry8K3409Fy5JFZ5JryD
	uFWqvw4kA3W8Ka7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUUGYLUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6hpMUWse7rr1+wAA3C

When the impedance ramp does not complete, c1 or x1 is zero and the
measurement helper leaves zdet at 0.  calc_impedance() then treats that
as a valid, very low impedance: it can report a mono headphone even
though nothing is plugged, and a half-measured stereo headset can be
reported as mono after the second ramp.

Make the measurement helper report whether a valid impedance was
obtained, check every ramp in the classification path, and abort it on
the first failure.  Report zero in that case, which the callers already
treat as "not measured": wcd_mbhc_get_impedance() returns -EINVAL and
wcd_mbhc_report_plug_insertion() does not turn a headphone into a
lineout.  The surge protection is re-enabled on every exit path.

Tested on the Xiaomi Pad 6S Pro (sm8550), which has no 3.5mm jack and
therefore hits this path on every boot: four errors become one warning
and the jack is no longer classified as mono.  Injected 32 ohm values
still classify as stereo, and injected floating values are reported as
an invalid or extension cable.

Fixes: bcee7ed09b8e ("ASoC: codecs: wcd938x: add Multi Button Headset Control support")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 sound/soc/codecs/wcd938x.c | 72 +++++++++++++++++++++++++++-----------
 1 file changed, 52 insertions(+), 20 deletions(-)

diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
index 1c4833584..6067b4dfe 100644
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
@@ -2196,6 +2207,7 @@ static void wcd938x_wcd_mbhc_calc_impedance(struct snd_soc_component *component,
 	int32_t z1L, z1R, z1Ls;
 	int zMono, z_diff1, z_diff2;
 	bool is_fsm_disable = false;
+	bool zdet_ok;
 	struct wcd938x_mbhc_zdet_param zdet_param[] = {
 		{4, 0, 4, 0x08, 0x14, 0x18}, /* < 32ohm */
 		{2, 0, 3, 0x18, 0x7C, 0x90}, /* 32ohm < Z < 400ohm */
@@ -2243,7 +2255,8 @@ static void wcd938x_wcd_mbhc_calc_impedance(struct snd_soc_component *component,
 	/* First get impedance on Left */
 	d1 = d1_a[1];
 	zdet_param_ptr = &zdet_param[1];
-	wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, &z1L, NULL, d1);
+	if (!wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, &z1L, NULL, d1))
+		goto zdet_failed;
 
 	if (!WCD938X_MBHC_IS_SECOND_RAMP_REQUIRED(z1L))
 		goto left_ch_impedance;
@@ -2260,7 +2273,8 @@ static void wcd938x_wcd_mbhc_calc_impedance(struct snd_soc_component *component,
 		zdet_param_ptr = &zdet_param[3];
 		d1 = d1_a[3];
 	}
-	wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, &z1L, NULL, d1);
+	if (!wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, &z1L, NULL, d1))
+		goto zdet_failed;
 
 left_ch_impedance:
 	if ((z1L == WCD938X_ZDET_FLOATING_IMPEDANCE) ||
@@ -2276,7 +2290,8 @@ static void wcd938x_wcd_mbhc_calc_impedance(struct snd_soc_component *component,
 		__func__, *zl);
 
 	/* Start of right impedance ramp and calculation */
-	wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, NULL, &z1R, d1);
+	if (!wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, NULL, &z1R, d1))
+		goto zdet_failed;
 	if (WCD938X_MBHC_IS_SECOND_RAMP_REQUIRED(z1R)) {
 		if (((z1R > WCD938X_ZDET_VAL_1200) &&
 			(zdet_param_ptr->noff == 0x6)) ||
@@ -2294,7 +2309,8 @@ static void wcd938x_wcd_mbhc_calc_impedance(struct snd_soc_component *component,
 			zdet_param_ptr = &zdet_param[3];
 			d1 = d1_a[3];
 		}
-		wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, NULL, &z1R, d1);
+		if (!wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, NULL, &z1R, d1))
+			goto zdet_failed;
 	}
 right_ch_impedance:
 	if ((z1R == WCD938X_ZDET_FLOATING_IMPEDANCE) ||
@@ -2330,13 +2346,17 @@ static void wcd938x_wcd_mbhc_calc_impedance(struct snd_soc_component *component,
 	snd_soc_component_write_field(component, WCD938X_HPH_PA_CTL2,
 				      WCD938X_HPHPA_GND_R_MASK, 1);
 	if (*zl < (WCD938X_ZDET_VAL_32/1000))
-		wcd938x_mbhc_zdet_ramp(component, &zdet_param[0], &z1Ls, NULL, d1);
+		zdet_ok = wcd938x_mbhc_zdet_ramp(component, &zdet_param[0],
+						 &z1Ls, NULL, d1);
 	else
-		wcd938x_mbhc_zdet_ramp(component, &zdet_param[1], &z1Ls, NULL, d1);
+		zdet_ok = wcd938x_mbhc_zdet_ramp(component, &zdet_param[1],
+						 &z1Ls, NULL, d1);
 	snd_soc_component_write_field(component, WCD938X_HPH_PA_CTL2,
 				      WCD938X_HPHPA_GND_R_MASK, 0);
 	snd_soc_component_write_field(component, WCD938X_HPH_R_ATEST,
 				      WCD938X_HPHPA_GND_OVR_MASK, 0);
+	if (!zdet_ok)
+		goto zdet_failed;
 	z1Ls /= 1000;
 	wcd938x_wcd_mbhc_qfuse_cal(component, &z1Ls, 0);
 	/* Parallel of left Z and 9 ohm pull down resistor */
@@ -2353,10 +2373,22 @@ static void wcd938x_wcd_mbhc_calc_impedance(struct snd_soc_component *component,
 		wcd_mbhc_set_hph_type(wcd938x->wcd_mbhc, WCD_MBHC_HPH_MONO);
 	}
 
+	goto zdet_complete;
+
+zdet_failed:
+	/*
+	 * The impedance could not be measured.  Report zero so that the
+	 * callers treat it as "not measured" instead of a valid, very low
+	 * impedance, and leave the plug type as it was.
+	 */
+	dev_dbg(component->dev, "impedance measurement failed, plug type unchanged\n");
+	*zl = 0;
+	*zr = 0;
+
+zdet_complete:
 	/* Enable surge protection again after impedance detection */
 	regmap_update_bits(wcd938x->regmap,
 			   WCD938X_HPH_SURGE_HPHLR_SURGE_EN, 0xC0, 0xC0);
-zdet_complete:
 	snd_soc_component_write(component, WCD938X_ANA_MBHC_BTN5, reg0);
 	snd_soc_component_write(component, WCD938X_ANA_MBHC_BTN6, reg1);
 	snd_soc_component_write(component, WCD938X_ANA_MBHC_BTN7, reg2);
-- 
2.56.1

