Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196554;
	b=cO+Jf+z8CqkLMtKsbnF5O3Ecw2+Ih5euDEKifv/tgNlqKLv9VtNg8MWtMVFx+yaWtAog
	 2HBBQ2U6KhUxcL5msGGIG5gtn2SDMx7Qe0zfp2R2BdAJU7jIe5mQp0jCmrtQqocoWMpoN
	 v6jmazIvaSPPTeOgk1nts3Jy9MhT3+Sv415Y2PuUmSzJutbywd8HxX+ZjMbipWvmXUOMB
	 P7x6i2DlmKYClEEgvMx0QFZKYvQMJyCC36OwY5sYddLUPEMeeb4IGgsr5HozPwb9iE8Az
	 PAweTjC3comhTNSe9kLh/8zNm+Xje9xa8zJNJ1i6IEsyiE0vUlpRV2UaCdZ5c/BQIgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HtSpYkXtb33f55/ulORQTgyA8nkXshPLzFxOtESu/Wc=;
	b=cCyY6dmFlfHRrkvzWALHuYOosJUV17VjoclyZ/WhbZj6O5r5QaY8olvo7rGTDPFxnYUW
	 2c827JsNFc6Ljnub4VxyfFgW8kaeXCaLhhV8waNExYrmwSwQkojLpqdDGWAMoDqsHf8BQ
	 k/qgVV7lNvp+tEAdZs67eiTllHvx8Lpe1uo3jWsdP2l3vG8BKXQxjp/e9Pe7RSkb3igG/
	 l71+REM4sbRhaB+exwl2jda+VGPwB8Q9RCzMHm+QByH4ZfnUaktfntw8LXvf2q7VNLm8o
	 KolNMq16cWOaXhdxH1iVI8//BIRs6bc+x4ShissHaKrSSgh4vn/JVos0sVhNcWnGblA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlcOBs22;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D68606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 11:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlcOBs22
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so4495183eec.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 03:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798196553; x=1798801353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HtSpYkXtb33f55/ulORQTgyA8nkXshPLzFxOtESu/Wc=;
        b=dlcOBs22xbtzB5LcGR/44OiUsp9+/k2U1IXYJx4tR9wHYWJmD1IMuFH07zVqOMhM7a
         gX2uwzFY1RIdmDF213Dl9CinErZ5JUIHTTN0bUBkApCfv+FSKvTgRDvWeBp2LlluFoPN
         V4zCr4tU91H780+SI8hyY83SozflCi8JdzLe/ESn7DOcvEqkFom+hFjhHen1jPSUB1xO
         N8HcpEtRXo7/D5XMd8ejHRnWCAsRdhimGU+hYDLWnIryM0kfRZ0s7qLUGMXUYaEDL/7R
         s8wgqxKmRlvFWoIuDUltVvLUXmQRzM9yPF5tluYLiESD2JjvMt0Xty0CZ2pR70qxmln4
         tHIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196553; x=1798801353;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HtSpYkXtb33f55/ulORQTgyA8nkXshPLzFxOtESu/Wc=;
        b=QoliRhXmh1gHhR2/Oeyc8WIemKD6bvT/NLHAaAtAWMuOknjjaCdVNrIRqhm+bO+UKF
         Vnps526K3plWIKEuKaFiU2YklQe7vsNfJzImIszvpJbq2F5FeE3SXPj1RTn8Emrc4sLK
         ZHDScjbr6uP0Wr7He6s3rUS8dvECj5wgd9u579WispnkN2Z+VugMxhKRQ2Rz7NCsKFgQ
         gMdcrDMDGbcyu9eOsP2nZguD2YgTiLMpkbUihRrpSTKYjnyJtxRsacN//QnZLu7C4iUr
         eRz973WgzviA24RofnE7hr1QhtTKM9Za6KT0+OSx+GDM/ld3VCG8ROt3W3j4G8TIhVfh
         kvFA==
X-Forwarded-Encrypted: i=1; AL+hErHM9bBs6F1g+U6XCFHWb8zsdZX6cuznuuk9qqJS4Y9Ummx4Wy/M6I0+z3myJI58oqKKvRPTEGR/Lj1yeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEsBmQypPAVWfnUIClQrM0uI9A3fV53waWXZGUZ0opQQl6imRjb
	r9BGKgXCtpWHG255CPSaTrFlwEjpB7BFMaQXk7WyK9LhvNt8l43GoZuG
X-Gm-Gg: AZFdTZfr+Te3VbMtlgd7cZyJIoA105dsiHw52TDcvJGu3SvipLo+bAV/qDL2DzPkrto
	kT11IamdfMm8uLio86GAotdT80/KNMIY2ha7NBfGDb8JIoDh0sC8gIpJ6XjXWc81NNC2WjJHWno
	sybILHO2yQr7V769yLdTuZ3YIS4utnb1Y/L9S8SMJp0LIyi+L1g5Oi+31PrXr1W3Flca0BzTCcC
	kvJhGSFnRU3iXTJtxeN/A3zYyYJKtpsvrAsVbkWb/wI99jMeX8ZHi3xpKf6wCxJnR6AfCvvXbhI
	pOHHAVkkKvFOqYz4FS4ZDLyUX11qpzIA9J74km2sqi5wyL5ZBNWkNNIWyqJ/sKKjSxYGe4B4IuN
	vKn4fqAKW6X5qND7o525bE5PcjM+G2xFQ2kVOmpHyhKESm5Qd2uJ7myWRraLZcxElEEgBnCKCzG
	7EndKyR2NLe+0yitjEKLZHF1RkEQm7mMSJuBIntShoBZ4Gio0akfFP3+1ai7mbuJkDX/Le2G8vF
	m0FveCI4J9UtIw8Wdl7PCSAArHGKBzyN4LjY+7h+YgDqm+Gr9smK5Q8rOcXzzXY0KjYsNASiM8I
	kpPDQsi6tv91LX5PQ0cMZU5eFaXOAKcon6Cc1Dy6q2mj2FLnn53i/MHHHQLbnYvZ6wgz5whKzwo
	J5sKktgjTM2YGZpbjOmgvctqn8vdKBgWPoF9acFZvQuAriPrp7JRjGFln8Z/kTg==
X-Received: by 2002:a05:7300:6145:b0:38a:cb7a:8a88 with SMTP id 5a478bee46e88-38b27897f0emr16821282eec.18.1798196552903;
        Fri, 25 Dec 2026 03:02:32 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm21346262eec.8.2026.12.25.03.02.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 03:02:32 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: broonie@kernel.org
Cc: oder_chiou@realtek.com,
	shumingf@realtek.com,
	jack.yu@realtek.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH v2] ASoC: rt715-sdca: Fix event generation in gain and switch put
Date: Fri, 25 Dec 2026 20:02:26 +0900
Message-ID: <20261225110226.862898-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The volume, boost and switch put callbacks detect a change by comparing
the new values with arrays in the private data. There is one array per
callback, not per control, so FU02 and FU06 Capture Volume share one,
for example. After a write to one control, a write to the other can
report a change when there is none, or miss a real one.

Use regmap_update_bits_check() for the gains and the return value of
snd_soc_component_update_bits() for the switches instead. This fixes
three event_spurious failures in mixer-test.

Fixes: 20d17057f0a8 ("ASoC: rt715-sdca: Add RT715 sdca vendor-specific driver")
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
v2:
- Use regmap_update_bits_check() instead of a new helper (Sashiko).
  An unchanged gain is no longer written to the codec.
v1: https://lore.kernel.org/all/20261225062710.716222-1-sammiee5311@gmail.com/

Tested on a Dell Latitude 9420 (rt714) with this change on 7.4-rc1.
Writing the same new value to FU02 and then FU06 Capture Volume gave no
event for FU06 before this patch, and gives one now. The FU02 and FU06
switch failures and the FU06 volume failure in mixer-test are gone. The
gain still takes effect after a runtime suspend and resume.

On for-7.5 the patch is only build tested.

I prepared this with Claude Code.

 sound/soc/codecs/rt715-sdca.c | 53 +++++++++--------------------------
 sound/soc/codecs/rt715-sdca.h |  4 ---
 2 files changed, 14 insertions(+), 43 deletions(-)

diff --git a/sound/soc/codecs/rt715-sdca.c b/sound/soc/codecs/rt715-sdca.c
index 503c7715843ea..8b16954fc63d8 100644
--- a/sound/soc/codecs/rt715-sdca.c
+++ b/sound/soc/codecs/rt715-sdca.c
@@ -136,26 +136,21 @@ static int rt715_sdca_set_amp_gain_put(struct snd_kcontrol *kcontrol,
 		(struct soc_mixer_control *)kcontrol->private_value;
 	struct rt715_sdca_priv *rt715 = snd_soc_component_get_drvdata(component);
 	unsigned int gain_val, i, k_changed = 0;
+	bool changed;
 	int ret;
 
 	for (i = 0; i < 2; i++) {
-		if (ucontrol->value.integer.value[i] != rt715->kctl_2ch_orig[i]) {
-			k_changed = 1;
-			break;
-		}
-	}
-
-	for (i = 0; i < 2; i++) {
-		rt715->kctl_2ch_orig[i] = ucontrol->value.integer.value[i];
 		gain_val =
 			rt715_sdca_vol_gain(ucontrol->value.integer.value[i], mc->max,
 				mc->shift);
-		ret = regmap_write(rt715->mbq_regmap, mc->reg + i, gain_val);
+		ret = regmap_update_bits_check(rt715->mbq_regmap, mc->reg + i,
+					       0xffff, gain_val, &changed);
 		if (ret != 0) {
 			dev_err(component->dev, "%s: Failed to write 0x%x=0x%x\n",
 				__func__, mc->reg + i, gain_val);
 			return ret;
 		}
+		k_changed |= changed;
 	}
 
 	return k_changed;
@@ -171,27 +166,21 @@ static int rt715_sdca_set_amp_gain_4ch_put(struct snd_kcontrol *kcontrol,
 	unsigned int reg_base = p->reg_base, k_changed = 0;
 	const unsigned int gain_sft = 0x2f;
 	unsigned int gain_val, i;
+	bool changed;
 	int ret;
 
 	for (i = 0; i < 4; i++) {
-		if (ucontrol->value.integer.value[i] != rt715->kctl_4ch_orig[i]) {
-			k_changed = 1;
-			break;
-		}
-	}
-
-	for (i = 0; i < 4; i++) {
-		rt715->kctl_4ch_orig[i] = ucontrol->value.integer.value[i];
 		gain_val =
 			rt715_sdca_vol_gain(ucontrol->value.integer.value[i], p->max,
 				gain_sft);
-		ret = regmap_write(rt715->mbq_regmap, reg_base + i,
-				gain_val);
+		ret = regmap_update_bits_check(rt715->mbq_regmap, reg_base + i,
+					       0xffff, gain_val, &changed);
 		if (ret != 0) {
 			dev_err(component->dev, "%s: Failed to write 0x%x=0x%x\n",
 				__func__, reg_base + i, gain_val);
 			return ret;
 		}
+		k_changed |= changed;
 	}
 
 	return k_changed;
@@ -207,27 +196,22 @@ static int rt715_sdca_set_amp_gain_8ch_put(struct snd_kcontrol *kcontrol,
 	unsigned int reg_base = p->reg_base, i, k_changed = 0;
 	const unsigned int gain_sft = 8;
 	unsigned int gain_val, reg;
+	bool changed;
 	int ret;
 
 	for (i = 0; i < 8; i++) {
-		if (ucontrol->value.integer.value[i] != rt715->kctl_8ch_orig[i]) {
-			k_changed = 1;
-			break;
-		}
-	}
-
-	for (i = 0; i < 8; i++) {
-		rt715->kctl_8ch_orig[i] = ucontrol->value.integer.value[i];
 		gain_val =
 			rt715_sdca_boost_gain(ucontrol->value.integer.value[i], p->max,
 				gain_sft);
 		reg = i < 7 ? reg_base + i : (reg_base - 1) | BIT(15);
-		ret = regmap_write(rt715->mbq_regmap, reg, gain_val);
+		ret = regmap_update_bits_check(rt715->mbq_regmap, reg,
+					       0xffff, gain_val, &changed);
 		if (ret != 0) {
 			dev_err(component->dev, "%s: Failed to write 0x%x=0x%x\n",
 				__func__, reg, gain_val);
 			return ret;
 		}
+		k_changed |= changed;
 	}
 
 	return k_changed;
@@ -349,7 +333,6 @@ static int rt715_sdca_put_volsw(struct snd_kcontrol *kcontrol,
 	struct snd_ctl_elem_value *ucontrol)
 {
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
-	struct rt715_sdca_priv *rt715 = snd_soc_component_get_drvdata(component);
 	struct rt715_sdca_kcontrol_private *p =
 		(struct rt715_sdca_kcontrol_private *)kcontrol->private_value;
 	unsigned int val[4] = {0}, val_mask, i, k_changed = 0;
@@ -360,23 +343,13 @@ static int rt715_sdca_put_volsw(struct snd_kcontrol *kcontrol,
 	unsigned int invert = p->invert;
 	int err;
 
-	for (i = 0; i < 4; i++) {
-		if (ucontrol->value.integer.value[i] != rt715->kctl_switch_orig[i]) {
-			k_changed = 1;
-			break;
-		}
-	}
-
 	for (i = 0; i < 2; i++) {
-		rt715->kctl_switch_orig[i * 2] = ucontrol->value.integer.value[i * 2];
 		val[i * 2] = ucontrol->value.integer.value[i * 2] & mask;
 		if (invert)
 			val[i * 2] = max - val[i * 2];
 		val_mask = mask << shift;
 		val[i * 2] <<= shift;
 
-		rt715->kctl_switch_orig[i * 2 + 1] =
-			ucontrol->value.integer.value[i * 2 + 1];
 		val[i * 2 + 1] =
 			ucontrol->value.integer.value[i * 2 + 1] & mask;
 		if (invert)
@@ -388,11 +361,13 @@ static int rt715_sdca_put_volsw(struct snd_kcontrol *kcontrol,
 				val[i * 2]);
 		if (err < 0)
 			return err;
+		k_changed |= err;
 
 		err = snd_soc_component_update_bits(component, reg + 1 + i * 2,
 			val_mask, val[i * 2 + 1]);
 		if (err < 0)
 			return err;
+		k_changed |= err;
 	}
 
 	return k_changed;
diff --git a/sound/soc/codecs/rt715-sdca.h b/sound/soc/codecs/rt715-sdca.h
index e5d6928ecaba3..66e268157d04e 100644
--- a/sound/soc/codecs/rt715-sdca.h
+++ b/sound/soc/codecs/rt715-sdca.h
@@ -30,10 +30,6 @@ struct rt715_sdca_priv {
 	int l_is_unmute;
 	int r_is_unmute;
 	int hw_sdw_ver;
-	int kctl_switch_orig[4];
-	int kctl_2ch_orig[2];
-	int kctl_4ch_orig[4];
-	int kctl_8ch_orig[8];
 };
 
 struct rt715_sdca_kcontrol_private {

base-commit: f0c110f765ceafb3e899298d80b6db61e607f8da
-- 
2.43.0

