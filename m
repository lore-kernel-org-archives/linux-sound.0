Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068057;
	b=CClccYX/dRItGEpvyWi6SVPSryyK6nzWO+uEBaNQyBOvjUmh4iWhARbvhCxcNogJlGAS
	 fHKMDfxnNh5GLYM1IEhomGxEw4ggT+Sn2YoEa12iuJKjScsU9rcUPBZelA5EkH6r2XoTC
	 2OOxQKf07OcLTlLbRaMYK79rLiohEV0EavlSdUDONpIDN5Q2iNUEJQ26hTD4wYJ8UyCfp
	 zMR+kD/4Pjcmbwv0QoDEBMvlBseDkzVloGq02jD5w89js1Ts4JHq7S3AXXTPj2KWPauT3
	 2kcb2/2TECVeniOyTqiG0j61gwTe+hGVr66i2decPp/OaTQqmJQVZprwabynOffcidg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FxUqLSx5W4AIdUjkOJCAyUlpGhKdyp2bAuWnjFnecUM=;
	b=qmsff4NupGfBaAcIaPcXHtpGKRBEORK5zjlWHSk1FNAMDgkYJPbJWbCdgk+VRnhaL3OL
	 uJ4nUTVZVVnUri1ZuXOJI0MegQAdMEZUT4g0zZwJrO+xjN99wABtZ4J394ZKOPxmJywsK
	 CmM/eKw80uawYUZXowLXOJzDR9Bp1tNKXwd7rarI5yU1fB2MZDvoh3KVb6qc3cmJeuxeP
	 CpPydworgkeknCcVB9Od0yJfeQvR4ZNT+HyBcWrtEW6PWIwygyXk8mbtzegRa8dwf3f+M
	 ISdI+u987ZaylQJAx6ZH3MclFymYDWvZOXOxG/LuHHE4Z8Ht26LL2AOgsOAhZBlfLKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwSzTCPh;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF47E606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 23:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF47E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwSzTCPh
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so1527100f8f.1
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 15:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798068055; x=1798672855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxUqLSx5W4AIdUjkOJCAyUlpGhKdyp2bAuWnjFnecUM=;
        b=VwSzTCPhzmFkDRNYNx4dfYV05xEjjzkYP68pkGiSPtvBmOhteDkku1UDNDEswFPxMY
         b6wJFNe1GGQaRnL9iUgsz2qC0QmeUjMTQ3hgY+JcNuKFxdt0ch7467UFmjSAuzCDpDuI
         v2m/SVbS6FCDwD5jwHw+fmi6Ymizx7eOvJhJ9zGO+c27EGyYOKSr1H9h4FcFPYlYDWGq
         3DvAZd5pS/weriVW3XxznoH0Qr7lE20/JVm5w5o/4JFKs8J6WOXnZZVymloGXDC4LbMj
         aeuLzPytCf5+OLenAyu2NoKgF1KcXEqWRM4p/iXhU6FVxvrDR1oJXp/VyZeW+ATL9uNE
         waIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068055; x=1798672855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FxUqLSx5W4AIdUjkOJCAyUlpGhKdyp2bAuWnjFnecUM=;
        b=T604D69EwqrGQbbQWK7T6qdbo6z2J2ajRqn+vhBDTFLYLkYDLi6QqowKw3JydnMwrP
         MpVJywJisQzJENxjVTq0OSn9lz5UG3RwcPZwxCx2H6OkOJC8h+wwvbwtGn4j+yfAYFHS
         mHxF9zd/7Imql0fa3lfj5wDOWuHB0dR/J65p0P/czyN7/3whgERgSlvqX+6zVj53ThcW
         VSUYT7wed+QiNLTa3fidymfvUK3anI+Sx7XBlT8mM/CMNMcMsttwc2VQlltC/irpzWFf
         HuV97XAZeP8CsA6A6v6YhQpHb5sKdtu2lXCz7hBosCHZv4exND0N/FPMWp1M7JPnQhyf
         cJ0g==
X-Forwarded-Encrypted: i=1; AL+hErGMZLmy62U1GnwNC4jlNPXrPRmVsYDRiE1pK5ueyqY/wKqJaZwKI2K+ooVIvR/dRpXdVzmL5MIbphE3GQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0FDje3wByIkKhbrQdEpoQ1FKemKiZDUcS9qihPUXFYaqpJE1K
	Yiw3d7WTxNC7lH6RtEbYhQqZjxrDzaakbHgYFfSo9+LhI20kNGEidWBV
X-Gm-Gg: AZFdTZf5mRbrqOm1h3B45nhXQrxxP+ezgu9YMC5ZlA7jyf2d/DpuR2/gNRF2mrSe2hi
	fBkJcBsACrnMTjJX8n5grl6zzX7QovWnr+Ut1njnxlVEHDR1UhDufHT6g+zWjGIMu1kVVROvKmF
	m++Rot3kwxqq7QyrkEZJr2XAtQquGLgq+ggRYT5IOvvkv7VcgZBG6Z4FYg4sjcrtQ5sPaPi1Qwh
	bS+WlhJLyTYa//BW7ofVhLuE8NwVYdeAoWtnKnhmi3SFF8TuLgyEzshWUl5JQXWe7pwBzUf5N36
	HcIj2LA0SFs2KamsNtxICkcpDQjJbxGDi+mTXPQVlwidwi2lkcurormw6qGSix91ijSvFkZuB1t
	xQoJZuXRImU0Vyk7LloUhB/4KINJCqj5Db1yfYb2ZO45K6uyyURsBBRI/LtGHd/QqthohNRca5I
	IuZDlTW5RrLBFTWVLxQo0epv8C0JGkqBm9J+Rf+D645j3KMbfr/qFnr16+o2JiHTLSh4gx07vmG
	n6fl7s4CmsdQdTRxYHG0bsS3YSIXKdX/rFyKG79JPR1+WMnzfQilf8IPKOj8t/0TS5hhexTTCHA
	SPVxQpLeMCEcaCddEqkVS3aYw2RQGCeQmIqOARMeqt779YRRRwgtnJiUAx2c79b5CwLxq1oAST8
	DaVKP5QVPYJGK3/VZcvwpJOO4QJv6U7JyQp0=
X-Received: by 2002:a05:600d:18:b0:4bd:d53c:a399 with SMTP id 5b1f17b1804b1-4bdd53ca3b2mr79899675e9.27.1798068055147;
        Wed, 23 Dec 2026 15:20:55 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm13994703f8f.15.2026.12.23.15.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:20:54 -0800 (PST)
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
	oder_chiou@realtek.com
Subject: [PATCH v3 4/5] ASoC: rt5677: Provide a bias path for headset buttons
Date: Thu, 24 Dec 2026 00:20:36 +0100
Message-ID: <20261223232038.1335323-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223232038.1335323-1-mauriziocasciano7@gmail.com>
References: <20261223232038.1335323-1-mauriziocasciano7@gmail.com>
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

Sashiko pointed out the missing reference transition. OpenAI Codex
assisted with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 149 +++++++++++++++++++++++++++++++++++---
 sound/soc/codecs/rt5677.h |   5 ++
 2 files changed, 143 insertions(+), 11 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 847d2f4c2..e3785ce23 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -689,6 +689,8 @@ static int rt5677_dsp_mode_i2c_read(
 
 static void rt5677_set_dsp_mode(struct rt5677_priv *rt5677, bool on)
 {
+	guard(mutex)(&rt5677->dsp_mode_lock);
+
 	if (on) {
 		regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
 			RT5677_PWR_DSP, RT5677_PWR_DSP);
@@ -2659,23 +2661,19 @@ static int rt5677_set_micbias1_event(struct snd_soc_dapm_widget *w,
 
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
@@ -2730,15 +2728,18 @@ static int rt5677_vref_event(struct snd_soc_dapm_widget *w,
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
+			ret = regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG1,
+						 RT5677_PWR_FV1 | RT5677_PWR_FV2,
+						 RT5677_PWR_FV1 | RT5677_PWR_FV2);
+			if (ret)
+				return ret;
 			rt5677->is_vref_slow = true;
 		}
 		break;
@@ -2750,6 +2751,131 @@ static int rt5677_vref_event(struct snd_soc_dapm_widget *w,
 	return 0;
 }
 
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
@@ -4908,6 +5034,7 @@ static int rt5677_probe(struct snd_soc_component *component)
 		rt5677_gpio_config(rt5677, i, rt5677->pdata.gpio_config[i]);
 
 	mutex_init(&rt5677->dsp_cmd_lock);
+	mutex_init(&rt5677->dsp_mode_lock);
 	mutex_init(&rt5677->dsp_pri_lock);
 
 	return 0;
@@ -5014,7 +5141,7 @@ static int rt5677_read(void *context, unsigned int reg, unsigned int *val)
 			rt5677_dsp_mode_i2c_read(rt5677, reg, val);
 		}
 	} else {
-		regmap_read(rt5677->regmap_physical, reg, val);
+		return regmap_read(rt5677->regmap_physical, reg, val);
 	}
 
 	return 0;
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index e6e915453..86fd6088f 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -1802,8 +1802,13 @@ struct rt5677_priv {
 	bool suspend_irq_disabled;
 
 	int (*set_dsp_vad)(struct snd_soc_component *component, bool on);
+	struct mutex dsp_mode_lock; /* Serialize DSP transitions and bias checks */
 };
 
+#define RT5677_HEADSET_BUTTONS "Headset Buttons"
+
+int rt5677_check_headset_bias(struct snd_soc_component *component, bool repair);
+int rt5677_add_headset_bias(struct snd_soc_component *component);
 int rt5677_sel_asrc_clk_src(struct snd_soc_component *component,
 		unsigned int filter_mask, unsigned int clk_src);
 
