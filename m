Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148086;
	b=cRp0tlS/kbINfgaAQZve+EF/sMTJR2rTHTNtRD3rF1weXkj9lFZjZZHpqNdlhFifxt4A
	 9AJ+5cgMV1hwuzqwaGpEdr9YhYaOGGpgfH+jeNN20X1TbScr/iGmiFwFv/x/ktQBlUG6T
	 6Q4r/oNoCsV12LjzAQ2uCoI7RMMwGNeoFeqPD2UVKRx+KcUNFGMbjjzeIFSZbscrp89zn
	 FPMLLptRHCoh12jDEvJFva5d1jPaeBbvfPwf+DM8eJKq9Ra/HJN/UCh6ZaH7fqqPUONzl
	 PgYVyEHbQ+E3zQr1BivDcVcXuB+NqzMQKfL8RMisdZQBO1pCYkD1a0EYmr5qrbCgJGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bim3VQRrGum+A57SBsUVaZhJuZPG2gKQIVi+HJ5ZPh0=;
	b=1USM+gynH5U/HCa1iKD5YG9Z1NramL8IR73bh3MToxH8sRDfvJxIdzMqXScVFdMNjhVC
	 76twD2kmi9ytCDipRW+7mKyC3Kqe5oMZ97k++iXgRqX+nfTd3F0heI7z2l/f9C45r0Qcw
	 s2W5MJYQchANDR3nMHuWYg5A2GjZJj2jpmxNBwSSc4IEsiGd7YVE5GbvRCKIV7GCSwW4X
	 kXVdNHDNkhwIyp4FsEWEsYowkH2KF8bqB0W3uik+PluKOVvXDOvv1e5EW2Qsq2LAOpihz
	 rCuWQcf4e1V83NXG7daKxNv8L/zdALSkc5b9PtAoQhd09fJoXQzACfUndJicBuuV79Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPIKe+AX;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F186606A687
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 21:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F186606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPIKe+AX
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so25107295e9.2
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 13:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148083; x=1798752883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bim3VQRrGum+A57SBsUVaZhJuZPG2gKQIVi+HJ5ZPh0=;
        b=vPIKe+AXykXUcQOa2Ihc3nGlYhrnouI5RHHCb5QCtc7Ro8NEieDfRGwMe7iNZbsLeb
         tlpqD+Yz/KePvc9sFtPafJn826mydAXVYKbbfSnjbXjOdIm/sGIrSeWOivgtL0Aqkt60
         b0VNH/jYiR67dSE7qjLC7ar9+KhqtaJd34do6BvhCKc558G2d8yhesLdOTT5kHgUpYjs
         huI1jgoe6CU6Y2E9pTMRHSBGn24UsPCYUalH70cuikx5O1JdX9UNElrop+nYfnyJV0wa
         aeWa4uSfFPnj3tnNQkyqpfCrtYhxltG3npCDy2H/e5LJgwD4KpKKjND6bloixkB4lxrs
         a2Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148083; x=1798752883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bim3VQRrGum+A57SBsUVaZhJuZPG2gKQIVi+HJ5ZPh0=;
        b=go9/7M4JBvswYKXUDqA1Al2dDiblg2yIVkJheoExSvjxcV/AebZ0bP2zNmd69Llbr+
         DdPWY+By2G4fpbeNgd0LNhB1lBZwfQbCo/PnJcppVd75cFzXufDzYlxp61c0kCb4xbMI
         3gcVdY9krCmYp8Xe8uQv+NEknSz6MRA5nxy8L3PTD38lntR0Xv/1jP9hnAGvmqkrRf5M
         bJ3c0RjJriftlanCRRY3wtBhX2YFh40Ky74ycxcl5Jtxp7xNfdKOh9biRdowy6IP2vNx
         XMPQqPQFxYQrnMY+Sy+oFXA+LWxXt0BLj8a1lI/SPQCKpHx1trbCCD2iNW9kK9LM1IfY
         uHtA==
X-Forwarded-Encrypted: i=1; AL+hErHxzhzrASPJjGlhFbdzysWM9/EXxinUaWANW0go6cc61BvgS2eXY8duRjc9XTT+GxrOcR+7mFoobH8g2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHN/FqkD21vRSuYSllTqGFAfoPrNUyt783ViNd6mRkyK6evKmNu
	A7/grX2C4uEsvVyuqcfoaKezb2nuM+/Xcj62XwI+Nhjc6QqppVS9l2GN
X-Gm-Gg: AZFdTZfd7vZJUruAEDb2v54h2I3wnwo9mGcU2mXV1GByaCzQiR22UO+LjVWfrgQf9mc
	5LKIkqbu0iOynLqxdMTDmlvqYOYwvQVQA5FEqkHv0ywtQeWFH3by4vmRGFyrjdc6WYQhP04oB3T
	SIwt8gQErP/dwemJy4Kge+UX1sAZt4Dkoi6uL8eTG390NV2O1XCdXKu8VsCx7l75nzEbwA/KXIV
	y7O3qOK33GAUW6AM0A1GvslmvhPneDrhFHMzFy5EHASmyEmqEj8PcF8BrCIS5wVhXlWBSXT0FbL
	7ZPwKlZ7a51iH+Zeotdi70z5F9yHOwfQKB5lPMPaRooEGT7GshuwTwc2NpkpEZIFS7NheU/Wr9C
	xPx14q2869OV1DPoHmcSVHBXoetr6D5Wi0FmBXYqDjvD8javuLFwXIby8OtcbHIe3OvuiUYH8zM
	7SOGSMb5Gdv3xJwlWEkG9gYSijC1+HZvTxzwWzXtk6dmKtbQkeFnBpKXTUdnWrIF07AxyEGtz4j
	75o9tfWAN5UteXa5HneNpGhVHTRjIHxDlyBfWqWUQaat3nHNaCoKxzPoDoRGMiOyRZMeTS37ofO
	5T2eFMCdZF2Y4jnHfoeLQ7T2Om9DjY1Bsz1r75e25LA8uPrYNMTn3hq29l60SJLhOS08aPCRynl
	8APSCeeHiiRsL5ekXNzkoRXjG93Cezd+DvUyQH1Y83G4BI/4vb4RNgntC
X-Received: by 2002:a05:600c:37c3:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bdcf8e856emr192377115e9.29.1798148083382;
        Thu, 24 Dec 2026 13:34:43 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm321447925e9.3.2026.12.24.13.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:43 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v5 4/7] ASoC: rt5677: Provide a bias path for headset buttons
Date: Thu, 24 Dec 2026 22:34:24 +0100
Message-ID: <20261224213427.405117-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
References: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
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

A headset button ladder needs MICBIAS1 even when capture is idle.
Provide an optional path that a machine driver can register and
control from its jack notifier.

A jack update can power the codec without a stream start. Run the
existing reference settling callback on the new endpoint as well
so this transition can leave fast charge mode. Sleep during the
20 ms reference delay and propagate errors from the mode change.
Check the uncached physical map and retry missing fast VREF and
MICBIAS1 settings before allowing the switch to use the ladder.
Serialize physical access with DSP mode transitions and defer
button detection while the DSP owns the register interface.

Provide a component accessor and document the callback lock
constraints. Initialize the DSP lock once with the work item.
Include VAD setup in the locked transition and force VREF writes
after bus errors. Propagate physical read errors from rt5677_read()
so a failed read cannot be treated as a valid register value during
a read-modify-write operation.

Sashiko pointed out the missing reference transition. OpenAI Codex
assisted with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 188 ++++++++++++++++++++++++++++++++++----
 sound/soc/codecs/rt5677.h |   8 ++
 2 files changed, 177 insertions(+), 19 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 847d2f4c23a..275c996e816 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -689,6 +689,8 @@ static int rt5677_dsp_mode_i2c_read(
 
 static void rt5677_set_dsp_mode(struct rt5677_priv *rt5677, bool on)
 {
+	lockdep_assert_held(&rt5677->dsp_mode_lock);
+
 	if (on) {
 		regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
 			RT5677_PWR_DSP, RT5677_PWR_DSP);
@@ -702,11 +704,7 @@ static void rt5677_set_dsp_mode(struct rt5677_priv *rt5677, bool on)
 
 static unsigned int rt5677_set_vad_source(struct rt5677_priv *rt5677)
 {
-	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(rt5677->component);
-	/* Force dapm to sync before we enable the
-	 * DSP to prevent write corruption
-	 */
-	snd_soc_dapm_sync(dapm);
+	lockdep_assert_held(&rt5677->dsp_mode_lock);
 
 	/* DMIC1 power = enabled
 	 * DMIC CLK = 256 * fs / 12
@@ -905,8 +903,14 @@ static void rt5677_dsp_work(struct work_struct *work)
 		 * output if a hotword is detected.
 		 */
 
-		rt5677_set_vad_source(rt5677);
-		rt5677_set_dsp_mode(rt5677, true);
+		/* Bias checks take the DAPM mutex before dsp_mode_lock. */
+		snd_soc_dapm_sync(snd_soc_component_to_dapm(rt5677->component));
+
+		/* VAD setup already powers the DSP before the mode flag changes. */
+		scoped_guard(mutex, &rt5677->dsp_mode_lock) {
+			rt5677_set_vad_source(rt5677);
+			rt5677_set_dsp_mode(rt5677, true);
+		}
 
 #define RT5677_BOOT_RETRY 20
 		for (i = 0; i < RT5677_BOOT_RETRY; i++) {
@@ -942,7 +946,8 @@ static void rt5677_dsp_work(struct work_struct *work)
 			regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
 					   RT5677_PWR_DSP_CPU, RT5677_PWR_DSP_CPU);
 
-			rt5677_set_dsp_mode(rt5677, false);
+			scoped_guard(mutex, &rt5677->dsp_mode_lock)
+				rt5677_set_dsp_mode(rt5677, false);
 
 			/* Disable and clear VAD interrupt */
 			regmap_write(rt5677->regmap, RT5677_VAD_CTRL1, 0x2184);
@@ -951,6 +956,7 @@ static void rt5677_dsp_work(struct work_struct *work)
 			regmap_update_bits(rt5677->regmap, RT5677_GPIO_CTRL1,
 					   RT5677_GPIO1_PIN_MASK, RT5677_GPIO1_PIN_IRQ);
 		}
+		blocking_notifier_call_chain(&rt5677->bias_ready, 0, NULL);
 	}
 }
 
@@ -2659,23 +2665,19 @@ static int rt5677_set_micbias1_event(struct snd_soc_dapm_widget *w,
 
 	switch (event) {
 	case SND_SOC_DAPM_POST_PMU:
-		regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
+		return regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
 			RT5677_PWR_CLK_MB1 | RT5677_PWR_PP_MB1 |
 			RT5677_PWR_CLK_MB, RT5677_PWR_CLK_MB1 |
 			RT5677_PWR_PP_MB1 | RT5677_PWR_CLK_MB);
-		break;
 
 	case SND_SOC_DAPM_PRE_PMD:
-		regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
+		return regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
 			RT5677_PWR_CLK_MB1 | RT5677_PWR_PP_MB1 |
 			RT5677_PWR_CLK_MB, 0);
-		break;
 
 	default:
 		return 0;
 	}
-
-	return 0;
 }
 
 static int rt5677_if1_adc_tdm_event(struct snd_soc_dapm_widget *w,
@@ -2730,15 +2732,18 @@ static int rt5677_vref_event(struct snd_soc_dapm_widget *w,
 	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
 	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
+	int ret;
 
 	switch (event) {
 	case SND_SOC_DAPM_POST_PMU:
 		if (snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_ON &&
 			!rt5677->is_vref_slow) {
-			mdelay(20);
-			regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG1,
-				RT5677_PWR_FV1 | RT5677_PWR_FV2,
-				RT5677_PWR_FV1 | RT5677_PWR_FV2);
+			usleep_range(20000, 21000);
+			ret = regmap_write_bits(rt5677->regmap, RT5677_PWR_ANLG1,
+						RT5677_PWR_FV1 | RT5677_PWR_FV2,
+						RT5677_PWR_FV1 | RT5677_PWR_FV2);
+			if (ret)
+				return ret;
 			rt5677->is_vref_slow = true;
 		}
 		break;
@@ -2750,6 +2755,149 @@ static int rt5677_vref_event(struct snd_soc_dapm_widget *w,
 	return 0;
 }
 
+/**
+ * rt5677_headset_bias_notifier - DSP release notifications for headset bias
+ * @component: RT5677 supplier
+ *
+ * Subscribers must queue work only. DAPM may flush the DSP worker while
+ * holding its mutex. Do not enter DAPM or check bias from the callback.
+ * Unregister before detaching the supplier.
+ *
+ * Return: the component-owned notifier chain.
+ */
+struct blocking_notifier_head *rt5677_headset_bias_notifier(struct snd_soc_component *component)
+{
+	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
+
+	return &rt5677->bias_ready;
+}
+EXPORT_SYMBOL_GPL(rt5677_headset_bias_notifier);
+
+/**
+ * rt5677_check_headset_bias - verify the button supply after DAPM sync
+ * @component: RT5677 supplying MICBIAS1
+ * @repair: allow restoring missing bits before the settling interval
+ *
+ * Return: zero if powered, one in DSP mode or a negative error code.
+ */
+int rt5677_check_headset_bias(struct snd_soc_component *component, bool repair)
+{
+	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
+	unsigned int ref = RT5677_PWR_VREF1 | RT5677_PWR_VREF2;
+	unsigned int fast = RT5677_PWR_FV1 | RT5677_PWR_FV2;
+	unsigned int supply = RT5677_PWR_MB1 | RT5677_PWR_CLK_MB1 |
+			      RT5677_PWR_PP_MB1 | RT5677_PWR_CLK_MB;
+	unsigned int val;
+	int ret;
+
+	snd_soc_dapm_mutex_lock(dapm);
+	mutex_lock(&rt5677->dsp_mode_lock);
+	if (rt5677->is_dsp_mode) {
+		ret = 1;
+		goto out;
+	}
+
+	ret = -EAGAIN;
+	if (READ_ONCE(rt5677->cache_restore_pending) ||
+	    !snd_soc_dapm_get_pin_status(dapm, RT5677_HEADSET_BUTTONS) ||
+	    snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_ON)
+		goto out;
+
+	/* Use the uncached physical map so transfer errors reach the caller. */
+	ret = regmap_read(rt5677->regmap_physical, RT5677_PWR_ANLG1, &val);
+	if (ret)
+		goto out;
+	if ((val & ref) != ref) {
+		ret = -EAGAIN;
+		goto out;
+	}
+
+	/* A failed write may already be cached. Force it and settle again. */
+	if ((val & fast) != fast) {
+		if (!repair) {
+			ret = -EAGAIN;
+			goto out;
+		}
+		usleep_range(20000, 21000);
+		ret = regmap_write_bits(rt5677->regmap, RT5677_PWR_ANLG1, fast, fast);
+		if (ret)
+			goto out;
+		ret = regmap_read(rt5677->regmap_physical, RT5677_PWR_ANLG1, &val);
+		if (ret)
+			goto out;
+		if ((val & (ref | fast)) != (ref | fast)) {
+			ret = -EAGAIN;
+			goto out;
+		}
+		rt5677->is_vref_slow = true;
+	}
+
+	ret = regmap_read(rt5677->regmap_physical, RT5677_PWR_ANLG2, &val);
+	if (ret)
+		goto out;
+	if (!(val & RT5677_PWR_CORE)) {
+		ret = -EAGAIN;
+		goto out;
+	}
+	if ((val & supply) != supply) {
+		if (!repair) {
+			ret = -EAGAIN;
+			goto out;
+		}
+		/* Serialize the volatile register update with VAD setup. */
+		ret = regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2, supply, supply);
+		if (ret)
+			goto out;
+		ret = regmap_read(rt5677->regmap_physical, RT5677_PWR_ANLG2, &val);
+		if (ret)
+			goto out;
+		supply |= RT5677_PWR_CORE;
+		if ((val & supply) != supply)
+			ret = -EAGAIN;
+	}
+out:
+	mutex_unlock(&rt5677->dsp_mode_lock);
+	snd_soc_dapm_mutex_unlock(dapm);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(rt5677_check_headset_bias);
+
+/**
+ * rt5677_add_headset_bias - add a jack-controlled button bias path
+ * @component: RT5677 supplying MICBIAS1
+ *
+ * Call during card setup before snd_soc_dapm_new_widgets(). Control
+ * RT5677_HEADSET_BUTTONS from a jack notifier before the jack DAPM sync.
+ * Jack-only power-up needs its own VREF event as it skips stream POST.
+ *
+ * Return: zero on success or a negative error code.
+ */
+int rt5677_add_headset_bias(struct snd_soc_component *component)
+{
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
+	static const struct snd_soc_dapm_widget widgets[] = {
+		SND_SOC_DAPM_SIGGEN("Headset Ladder"),
+		SND_SOC_DAPM_LINE(RT5677_HEADSET_BUTTONS, rt5677_vref_event),
+	};
+	static const struct snd_soc_dapm_route routes[] = {
+		{ RT5677_HEADSET_BUTTONS, NULL, "Headset Ladder" },
+		{ RT5677_HEADSET_BUTTONS, NULL, "MICBIAS1" },
+	};
+	int ret;
+
+	ret = snd_soc_dapm_new_controls(dapm, widgets, ARRAY_SIZE(widgets));
+	if (ret)
+		return ret;
+
+	ret = snd_soc_dapm_add_routes(dapm, routes, ARRAY_SIZE(routes));
+	if (ret)
+		return ret;
+
+	return snd_soc_dapm_disable_pin(dapm, RT5677_HEADSET_BUTTONS);
+}
+EXPORT_SYMBOL_GPL(rt5677_add_headset_bias);
+
 static int rt5677_filter_power_event(struct snd_soc_dapm_widget *w,
 	struct snd_kcontrol *kcontrol, int event)
 {
@@ -5014,7 +5162,7 @@ static int rt5677_read(void *context, unsigned int reg, unsigned int *val)
 			rt5677_dsp_mode_i2c_read(rt5677, reg, val);
 		}
 	} else {
-		regmap_read(rt5677->regmap_physical, reg, val);
+		return regmap_read(rt5677->regmap_physical, reg, val);
 	}
 
 	return 0;
@@ -5591,6 +5739,8 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 
 	rt5677->dev = &i2c->dev;
 	rt5677->set_dsp_vad = rt5677_set_dsp_vad;
+	BLOCKING_INIT_NOTIFIER_HEAD(&rt5677->bias_ready);
+	mutex_init(&rt5677->dsp_mode_lock);
 	INIT_DELAYED_WORK(&rt5677->dsp_work, rt5677_dsp_work);
 	i2c_set_clientdata(i2c, rt5677);
 
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index e6e915453f2..6114fd2bd64 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -11,6 +11,7 @@
 
 #include <linux/gpio/driver.h>
 #include <linux/gpio/consumer.h>
+#include <linux/notifier.h>
 
 /* Info */
 #define RT5677_RESET				0x00
@@ -1802,8 +1803,15 @@ struct rt5677_priv {
 	bool suspend_irq_disabled;
 
 	int (*set_dsp_vad)(struct snd_soc_component *component, bool on);
+	struct blocking_notifier_head bias_ready;
+	struct mutex dsp_mode_lock; /* Serialize DSP transitions and bias checks */
 };
 
+#define RT5677_HEADSET_BUTTONS "Headset Buttons"
+
+struct blocking_notifier_head *rt5677_headset_bias_notifier(struct snd_soc_component *component);
+int rt5677_check_headset_bias(struct snd_soc_component *component, bool repair);
+int rt5677_add_headset_bias(struct snd_soc_component *component);
 int rt5677_sel_asrc_clk_src(struct snd_soc_component *component,
 		unsigned int filter_mask, unsigned int clk_src);
 
