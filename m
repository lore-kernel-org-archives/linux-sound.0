Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078824;
	b=Syevo5nUjuscQnkac/S/5v047QMpzavywcK4N6Veii6/TOh7Da7GcCTtdMGBDbEw+94T
	 7t/LMRcCRUkNmex6bnv7/mh5mhsuXVe4XsLdjiIoa8q8jq88M0b96SbeZgWaZj6nzfVKa
	 pfFKajAR+BGaBcfzoA7tFCDM8fpT0/HcD7bRhFZw5V8ixoaBKcSOGs+6pcNO4gqk6hvOC
	 +WtSmwpRjnAemNTuAflFeRJv6i5SZnOtxFlhXkDpqkCh4ktWWwNz41eV6cHsjsc3+/vti
	 mLOZY4hQ+c8/Vy/33LMupLgJO1GDklNrhLUoXGgcZfqhDqhP82hTlTqNXYEebIpehfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E2nYgnzqqtRD1ztv+0QbsVMDk5rS5SgHeGh7t9BdTs0=;
	b=zM8J0+zO5ih+g+jIHnBGx2Z5tNXRT0VR11Q+OxvJYCfmivZ5dfdsCvhS5++r9SakeUYz
	 ++ih1mQL7yaJZovLA19zLysemhF9wdca+HqyP8BraDnMCR9weBiOkaVfiRnQjtVA1SN27
	 ado3I95YkOkcJbfoL31wHSytW+vsYBp5pfqQ2SRY5eRVgo0ybN94rSJTT8uVL71Bi3Un4
	 rXYvRwi3Kl+SiQV0z1um3520/g9/R/ESTA+vPl1b2e0EnfpyCePooLHCsdP7OjuDIDYQJ
	 8i7Y9UFyACAlVBNUrbtkpSZ9O+LJaKoond8lr5PdXO9Vu6nCdAtv3hp2ViAoXc4Gp7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYGiis44;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B10D606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B10D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYGiis44
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff4679153so1831571f8f.2
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 18:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078823; x=1798683623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E2nYgnzqqtRD1ztv+0QbsVMDk5rS5SgHeGh7t9BdTs0=;
        b=hYGiis44qkizZpXNnnN3JXee1/CTyDoeLkBAr/EdlEEz3HWywvpacoVJ8rsWsJYNXF
         gjNu8LwokAIEnj5k948kW7XlUgM7R5aR9PmYuAJKbhD1MHwp1OHB66mrISbk7ASnv4Je
         9bd0CqqFhtclpVPw2CgCeUyY8aPAMvJZ50ZgQMRqP1DKf3Jcx41Pe/JT5EYUM5iVuYMp
         DwPKGdkIy5Oo0t9lrCA3LiMOYSnS8DUZjdEl2lCAdeJHHfXbnKe7PeXDs3wMv0A/lVbv
         YLvGHmBEod/rtzyoHHJEfh4AU8vTmpKwnx42asUvb3zMFIa7yfNi1oyj2dHOA9yracG2
         J4Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078823; x=1798683623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E2nYgnzqqtRD1ztv+0QbsVMDk5rS5SgHeGh7t9BdTs0=;
        b=njZ8MTbVZ0RgLnOHkdeumPiumXt2gr51g3xfugA5D5Z1H+ZhMqVkquqIC5laQyzfYb
         Xo9RbBzVylbzM2DlBQxqAwyPsawjYi/qEPdqzdhuE+JDKq9wlfEKaQ0d8oh1sC9MG6c/
         +PLPB6V9RcYLlkgKcK8bJpQ17kD0f+0m5M5VvqtDgl7ImGrIhT7d99C/Gl3YCD21A0bt
         ufbPY+BZNI4jyRgNYeSu8T1MxvZeBly2RGfBzrWapui55T3uhu0vncveQPwHbGYn3zS5
         Z8WlujXoQ20JA+N+ZgpNHVmqu+fSvv9Z4BbNEqmqySAUHRNRvNkFZlrs0dDUSlOt24Wa
         E8Kw==
X-Forwarded-Encrypted: i=1; AL+hErFHLBo1ThXl/2hz+Jrhm0iTwGoZauXfWU5umQzMhJ6hk41UR8eYJiWYPWUI+3ZoS17/cmmBZxshIZZHJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIvhMqOKFnCmN0dckvFcWwEdSd3odVLCmeswO9GSfSfburyEEl
	RDGQS9HkVDkMs0v0jCcNMcW+LjFhQX6EyEYfLJ3dkmEYrYzzOG1/0yhF
X-Gm-Gg: AZFdTZfmyVtumrl5fOKsxlPc4l5n+Y3DFqPrn3QAx1IdCtSrE2xaaJB6cd6A5QGP/u6
	u1kWwFBcjnZws6uHLbH7/gvnJSvpylQwRrN65oW5zvxKkou0YM/BytozJIzzgZsjRjerzHuok44
	G3j/NB8IAH8+r8biWcN7U3tj/zR17nGDlU12dgwPzGxZit8RamB9yVSZJK6Rv6lkXhkbuiSkSug
	X8e6rBpJZkwotdCGtS9KJHn/dYFmP2PbUyZtAwsjO6erYClOrSxubWrJmXBrX/h2Ox4rj1hvsqD
	iCgzpcIFlJ0pkQ7IYMSM07GaEnEqdUMGPWdsAjQHuDlkYeNI4N0iBBjXdAjLd2CFSGR1STgq8KT
	xt0JFwlLq1uEvFNcSsotCb3mj9pLPpKMb3GVw7bn3iR+fWtBR4WlBBPHj3JlyOFKma5j4fEuh5D
	X56ojp/Y20iKELPIusRzyTVcuULobLKr4sv6ox+WejiRBopByTmvXMNzyDPCpIpfWPw1af3dmeV
	si4bm/ntSqOwGMLrArBEpHh+xvlIh1nCi0GUKhqW2eUewaJiPk/VAsRt1PeeHsR931OFG/wVL/N
	83Z9xbR6zMUALj8PFGerr7UuRjNoZlyiG9C6Tg4wZozh5Zbv/D3/8kJBcCGw/T8STd7oMnNeeF3
	4m9O92xfVvZydmEZUZP58+O6GJnxz/TtSNE0=
X-Received: by 2002:a05:6000:41d1:b0:4ef:df7b:223e with SMTP id ffacd0b85a97d-4f00e1d6275mr13474652f8f.48.1798078822643;
        Wed, 23 Dec 2026 18:20:22 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm7720544f8f.29.2026.12.23.18.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:20:21 -0800 (PST)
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
	dmitry.torokhov@gmail.com
Subject: [PATCH v4 4/6] ASoC: rt5677: Provide a bias path for headset buttons
Date: Thu, 24 Dec 2026 03:20:02 +0100
Message-ID: <20261224022004.1746487-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
References: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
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

Initialize the DSP lock once with the work item. Include VAD setup
in the locked transition and force VREF writes after bus errors.

Sashiko pointed out the missing reference transition. OpenAI Codex
assisted with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 170 +++++++++++++++++++++++++++++++++-----
 sound/soc/codecs/rt5677.h |   7 ++
 2 files changed, 158 insertions(+), 19 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 847d2f4c2..4f3af7565 100644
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
@@ -2750,6 +2755,131 @@ static int rt5677_vref_event(struct snd_soc_dapm_widget *w,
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
@@ -5014,7 +5144,7 @@ static int rt5677_read(void *context, unsigned int reg, unsigned int *val)
 			rt5677_dsp_mode_i2c_read(rt5677, reg, val);
 		}
 	} else {
-		regmap_read(rt5677->regmap_physical, reg, val);
+		return regmap_read(rt5677->regmap_physical, reg, val);
 	}
 
 	return 0;
@@ -5591,6 +5721,8 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 
 	rt5677->dev = &i2c->dev;
 	rt5677->set_dsp_vad = rt5677_set_dsp_vad;
+	BLOCKING_INIT_NOTIFIER_HEAD(&rt5677->bias_ready);
+	mutex_init(&rt5677->dsp_mode_lock);
 	INIT_DELAYED_WORK(&rt5677->dsp_work, rt5677_dsp_work);
 	i2c_set_clientdata(i2c, rt5677);
 
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index e6e915453..6ce236db9 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -11,6 +11,7 @@
 
 #include <linux/gpio/driver.h>
 #include <linux/gpio/consumer.h>
+#include <linux/notifier.h>
 
 /* Info */
 #define RT5677_RESET				0x00
@@ -1802,8 +1803,14 @@ struct rt5677_priv {
 	bool suspend_irq_disabled;
 
 	int (*set_dsp_vad)(struct snd_soc_component *component, bool on);
+	struct blocking_notifier_head bias_ready;
+	struct mutex dsp_mode_lock; /* Serialize DSP transitions and bias checks */
 };
 
+#define RT5677_HEADSET_BUTTONS "Headset Buttons"
+
+int rt5677_check_headset_bias(struct snd_soc_component *component, bool repair);
+int rt5677_add_headset_bias(struct snd_soc_component *component);
 int rt5677_sel_asrc_clk_src(struct snd_soc_component *component,
 		unsigned int filter_mask, unsigned int clk_src);
 
