Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163435;
	b=GUC6FDgr8h9hogM1XCxcz/vSABbPnQACJyHy2p2aYVeegTNWzrjXTrP80P5rF8HRiLro
	 blM8vzHbAeivpr6r0qym6E0Fp+dWsUh/mq34FgIymWavyrtDyKzHE7Tpf85oeb5nO5d1z
	 gWHdFPhWP6iYreClGPkNl5VSh7bvNA/ZXlGvVdRel5NIIY4yVeM283S4s4n9WES09FVCK
	 2yG1zKOR3Lw4p2dnGqfP6MlhFJGmf+coK8Ar6QM//o9mQs6e45aFgQPNKaTvBYWeLUURo
	 E4rRtE+5Zllak9/MB5PzBBaxwi3dnuBj8u6PmRjSPv0IvPRakx0J3o1QseJH+Ih8gyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NaXx6kiGAojsRhFsWGc3575weWMYxK3NkPX7yTzurUQ=;
	b=41y3BlHks37MEFrFVkW77tMlgVflffS5U4iZYTZf3gZJaUvKiptyQbyl4kPrvtdhVglz
	 4mQN4RkaDnXe9xWwtSAl5S2i8heuvw0wBuqJYD/jAhCqdHn95R6J5Dj5pz2uCm3hFYkAm
	 X5gPYMhbtWkIXAEizGlVwi4Xx7xDRo2fso45IVHwsOqgT2mGA6I2CDuYKoxRgXeHu6lWh
	 fVT9uVSivKZ76BVW583J8ALHzAplFsfbwtgbsE9uXYcsJPpKbXrd3YwVLDS36czWFfB7t
	 upN4Xz/KqwmTyLgRuEnH/eRVf6swumQkCcnGp8Uzmew08/Dg+VPXHSmpOW/gjKJqe+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIQDWqOD;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB34C606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 01:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB34C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIQDWqOD
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38adbe81e8dso4106955eec.1
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 17:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798163434; x=1798768234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NaXx6kiGAojsRhFsWGc3575weWMYxK3NkPX7yTzurUQ=;
        b=EIQDWqODU6xTbqL3vFw2SG7lajp1/14RYdp3PxM9BEQ456gldLJDxFgbrQWGhTQ0F3
         WsDjNHDKpnK7CjLPCftr7cPruttcmer+5HFINhl3AiHwgqVYxtftdUt/Nm9JCRyes8Ho
         cA4kYu25rQHklaHXO15RlCnE5MVD+MMbTMFLBlmG13C/OYUX5x75xYmYh5Yue6dFQLyr
         +0C1fXFxxVv0aRGZMZWuYDHgEwW2mEASuAyZKPJ672wjSciD8hQFLmvNa+ZnE1K0OFcw
         95LE42ALTzqfF2zS+72oBDi9biZ2HM2IaeYqZEFs3cO5gj2l/NyUlLTLe1q8VSEanJbl
         AXFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798163434; x=1798768234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NaXx6kiGAojsRhFsWGc3575weWMYxK3NkPX7yTzurUQ=;
        b=vZyCYjVC4M4NrMlJSD+Bbc5Y6xnVBpYUXp/CX75uarZ6ghT32SgWkR/D0mmTU0tN7D
         pgyFUOE3TmWBTpiaiv8vdXjDIay9Vj+1jpP55sPoQSATPhsDoHCm+f357e6jhP6Mzwsk
         Cap3aasSqPiVqBhgXuwn2Gj1Y8dS49DUuoOTWT/aFm5sh9z80XhWMoH7AyOsbcp0HkiT
         BNRaeGapGEb8LPU/eW/n+vkXXJu7kHnpPwwJtYKLmwlLzsvkwQg3u5VIf/hHs9KXuAkN
         CmyEXmbUyh76p88dqf7NSbuhQ6hFRU9jHcOt7bZHPdiW79HV3oQuFy0qQpK9UCgEiSrW
         hmtQ==
X-Forwarded-Encrypted: i=1; AL+hErFgASChkQQqQMCEOGtbFbyiiYjJr88qFOwF0IHPCq8xiMmI0gCgpquCaz6Jef/ryACtW6M4nA5Z76exZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFaVxoLhyJueh6AshMfOvz9uOtiu7qwUnFqYQVFO7EU6DevVcXq
	BMUsjRPzZUweVNLRCUlCVIKS7U3bZD2KsD0IRZz6exKHFJBpC6eioSef
X-Gm-Gg: AZFdTZcAI+4z41FLdHkry3IymiHcRwLz18UrWcvECDpTuaM3WqYHd7yrsqybDRQbY6q
	ZOi4ETLFdLPWGVXzIzew3y0a8puAK9tSzlZ2wKpij4eq8KnIqHKOU/MSSR6vgSwK60Bkhpj4/D4
	X3wgjlUIz0CN7FeyGpqwmfXN3rrPnNsHn3QqvjrXSN8nowas8hvSiQ47o+OQGidHGOqwsafn8qd
	G2RphHJpuKTKQAku5O9DMXaCDJQt0G+RUOOY0UdAIH6PbkasD8b+t1clK5tk+JoAe365KIca2PW
	Dk9jejv6PqsslZI0aBW9LyYjq+bLdw0fu2W6MrYihbimd3B19G37LixmwoDiEn2vKLSiLefVVxg
	RKmPoobo8qn11OB38kdVSX5zBupPZ2mFhSbUE5h2k4lyAEcNn9gnJxc7B4IdqNTsZE/UtSd3Ikd
	yJYAdrb0VhGQnXoS1ywVEjxFM2Qd8aejwGbxqIiwgHTFQE+FXAgfNWH2YtRAH0ckmWhJWc8rFdh
	3olr8fC6yRKZNXv599PmtLgB0MzUJHzR3b0vQzpzB6yiRlo44NXjLIbugxXCMsihRX1BIF0Yfv7
	OJI86lPkrs/0X5Os1u6xLktMlkheglSHlkys1dLKr7KmTDFqQF0sIecwrgdsOKQIQfI3SOgwEcm
	zY6C/KVWsV/dbzvl1T8GLzW3+PyTyJkkgbc4=
X-Received: by 2002:a05:7301:3e1b:b0:38a:c571:98d5 with SMTP id 5a478bee46e88-38b27837de4mr13603134eec.23.1798163433904;
        Thu, 24 Dec 2026 17:50:33 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm32100390eec.15.2026.12.24.17.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:50:33 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/4] ASoC: rt711-sdca: clear jack on card teardown
Date: Fri, 25 Dec 2026 09:49:17 +0800
Message-ID: <20261225014939.58599-2-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225014939.58599-1-cnfourt@gmail.com>
References: <20261225014939.58599-1-cnfourt@gmail.com>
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

The machine card owns `ctx->sdw_headset`. rt711-sdca can stay bound
after the card is removed, so a pending jack work item can report
through the freed jack and fault in `snd_jack_report()`.

A card is also torn down when any of its component drivers is unbound,
not just when the machine driver is removed. That path bypasses
`asoc_sdw_rt_sdca_jack_exit()`, so the codec keeps a pointer to the freed
jack. The SoundWire driver `.remove` callback already cancels the work
unconditionally, but it does not run on this path. The resulting oops
kills the worker while the work item is still marked running, and later
`cancel_delayed_work_sync()` calls from machine teardown and runtime
suspend wait forever in `__flush_work()`.

Clear the jack and cancel both delayed jack work items from the
rt711-sdca component `.remove` callback, which runs for every card
teardown before the DAPM context and the `snd_card` are freed. Cancel
the work from `set_jack(NULL)` as well, serialize the `hs_jack` update
against the interrupt callback, and do not re-arm the jack work once the
jack is gone.

Use `devm_mutex_init()` for the codec mutexes so they remain valid
until after the component `.remove` callback runs; the SoundWire
driver's `.remove` callback executes before the devm component release.

Fixes: 7ad4d237e7c4 ("ASoC: rt711-sdca: Add RT711 SDCA vendor-specific driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/codecs/rt711-sdca-sdw.c |  7 +--
 sound/soc/codecs/rt711-sdca.c     | 77 ++++++++++++++++++++++---------
 2 files changed, 56 insertions(+), 28 deletions(-)

diff --git a/sound/soc/codecs/rt711-sdca-sdw.c b/sound/soc/codecs/rt711-sdca-sdw.c
index bb8bd42d31c3..eb823e25638d 100644
--- a/sound/soc/codecs/rt711-sdca-sdw.c
+++ b/sound/soc/codecs/rt711-sdca-sdw.c
@@ -147,7 +147,7 @@ static int rt711_sdca_update_status(struct sdw_slave *slave,
 		rt711->hw_init = false;
 
 	if (status == SDW_SLAVE_ATTACHED) {
-		if (rt711->hs_jack) {
+		if (READ_ONCE(rt711->hs_jack)) {
 			/*
 			 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
 			 * if the device attached again, we will need to set the setting back.
@@ -327,7 +327,7 @@ static int rt711_sdca_interrupt_callback(struct sdw_slave *slave,
 			"%s scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 			rt711->scp_sdca_stat1, rt711->scp_sdca_stat2);
 
-	if (status->sdca_cascade && !rt711->disable_irq)
+	if (status->sdca_cascade && rt711->hs_jack && !rt711->disable_irq)
 		mod_delayed_work(system_power_efficient_wq,
 			&rt711->jack_detect_work, msecs_to_jiffies(30));
 
@@ -372,9 +372,6 @@ static void rt711_sdca_sdw_remove(struct sdw_slave *slave)
 	cancel_delayed_work_sync(&rt711->jack_btn_check_work);
 
 	pm_runtime_disable(&slave->dev);
-
-	mutex_destroy(&rt711->calibrate_mutex);
-	mutex_destroy(&rt711->disable_irq_lock);
 }
 
 static const struct sdw_device_id rt711_sdca_id[] = {
diff --git a/sound/soc/codecs/rt711-sdca.c b/sound/soc/codecs/rt711-sdca.c
index 54a3fd0a4e8d..2328437d16b9 100644
--- a/sound/soc/codecs/rt711-sdca.c
+++ b/sound/soc/codecs/rt711-sdca.c
@@ -314,9 +314,10 @@ static void rt711_sdca_jack_detect_handler(struct work_struct *work)
 {
 	struct rt711_sdca_priv *rt711 =
 		container_of(work, struct rt711_sdca_priv, jack_detect_work.work);
+	struct snd_soc_jack *hs_jack = READ_ONCE(rt711->hs_jack);
 	int btn_type = 0, ret;
 
-	if (!rt711->hs_jack)
+	if (!hs_jack)
 		return;
 
 	if (!snd_soc_card_is_instantiated(rt711->component->card))
@@ -340,7 +341,7 @@ static void rt711_sdca_jack_detect_handler(struct work_struct *work)
 			mask |= SND_JACK_BTN_0 | SND_JACK_BTN_1 |
 				SND_JACK_BTN_2 | SND_JACK_BTN_3;
 
-		snd_soc_jack_report(rt711->hs_jack, rt711->jack_type, mask);
+		snd_soc_jack_report(hs_jack, rt711->jack_type, mask);
 		return;
 	}
 
@@ -355,17 +356,17 @@ static void rt711_sdca_jack_detect_handler(struct work_struct *work)
 		"in %s, scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 		rt711->scp_sdca_stat1, rt711->scp_sdca_stat2);
 
-	snd_soc_jack_report(rt711->hs_jack, rt711->jack_type | btn_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hs_jack, rt711->jack_type | btn_type,
+			    SND_JACK_HEADSET |
+			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 	if (btn_type) {
 		/* button released */
-		snd_soc_jack_report(rt711->hs_jack, rt711->jack_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+		snd_soc_jack_report(hs_jack, rt711->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 		mod_delayed_work(system_power_efficient_wq,
 			&rt711->jack_btn_check_work, msecs_to_jiffies(200));
@@ -376,10 +377,14 @@ static void rt711_sdca_btn_check_handler(struct work_struct *work)
 {
 	struct rt711_sdca_priv *rt711 =
 		container_of(work, struct rt711_sdca_priv, jack_btn_check_work.work);
+	struct snd_soc_jack *hs_jack = READ_ONCE(rt711->hs_jack);
 	int btn_type = 0, ret, idx;
 	unsigned int det_mode, offset, val;
 	unsigned char buf[3];
 
+	if (!hs_jack)
+		return;
+
 	ret = regmap_read(rt711->regmap,
 		SDW_SDCA_CTL(FUNC_NUM_JACK_CODEC, RT711_SDCA_ENT_GE49, RT711_SDCA_CTL_DETECTED_MODE, 0),
 		&det_mode);
@@ -441,17 +446,17 @@ static void rt711_sdca_btn_check_handler(struct work_struct *work)
 		rt711->jack_type = 0;
 
 	dev_dbg(&rt711->slave->dev, "%s, btn_type=0x%x\n",	__func__, btn_type);
-	snd_soc_jack_report(rt711->hs_jack, rt711->jack_type | btn_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hs_jack, rt711->jack_type | btn_type,
+			    SND_JACK_HEADSET |
+			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 	if (btn_type) {
 		/* button released */
-		snd_soc_jack_report(rt711->hs_jack, rt711->jack_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+		snd_soc_jack_report(hs_jack, rt711->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 		mod_delayed_work(system_power_efficient_wq,
 			&rt711->jack_btn_check_work, msecs_to_jiffies(200));
@@ -467,7 +472,7 @@ static void rt711_sdca_jack_init(struct rt711_sdca_priv *rt711)
 {
 	guard(mutex)(&rt711->calibrate_mutex);
 
-	if (rt711->hs_jack) {
+	if (READ_ONCE(rt711->hs_jack)) {
 		/* Enable HID1 event & set button RTC mode */
 		rt711_sdca_index_update_bits(rt711, RT711_VENDOR_HDA_CTL,
 			RT711_PUSH_BTN_INT_CTL6, 0x80f0, 0x8000);
@@ -538,7 +543,12 @@ static int rt711_sdca_set_jack_detect(struct snd_soc_component *component,
 	struct rt711_sdca_priv *rt711 = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	rt711->hs_jack = hs_jack;
+	scoped_guard(mutex, &rt711->disable_irq_lock)
+		WRITE_ONCE(rt711->hs_jack, hs_jack);
+	if (!hs_jack) {
+		cancel_delayed_work_sync(&rt711->jack_detect_work);
+		cancel_delayed_work_sync(&rt711->jack_btn_check_work);
+	}
 
 	/* we can only resume if the device was initialized at least once */
 	if (!rt711->first_hw_init)
@@ -563,6 +573,22 @@ static int rt711_sdca_set_jack_detect(struct snd_soc_component *component,
 	return 0;
 }
 
+/*
+ * The jack belongs to the card but this component can outlive it: the card is
+ * torn down when any of its component drivers is unbound. Drop the card-owned
+ * jack pointer and drain the delayed jack work before the card, its DAPM
+ * context and the snd_jack it owns are freed.
+ */
+static void rt711_sdca_component_remove(struct snd_soc_component *component)
+{
+	struct rt711_sdca_priv *rt711 = snd_soc_component_get_drvdata(component);
+
+	scoped_guard(mutex, &rt711->disable_irq_lock)
+		WRITE_ONCE(rt711->hs_jack, NULL);
+	cancel_delayed_work_sync(&rt711->jack_detect_work);
+	cancel_delayed_work_sync(&rt711->jack_btn_check_work);
+}
+
 /* For SDCA control DAC/ADC Gain */
 static int rt711_sdca_set_gain_put(struct snd_kcontrol *kcontrol,
 		struct snd_ctl_elem_value *ucontrol)
@@ -1312,6 +1338,7 @@ static int rt711_sdca_probe(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt711 = {
 	.probe = rt711_sdca_probe,
+	.remove = rt711_sdca_component_remove,
 	.controls = rt711_sdca_snd_controls,
 	.num_controls = ARRAY_SIZE(rt711_sdca_snd_controls),
 	.dapm_widgets = rt711_sdca_dapm_widgets,
@@ -1497,8 +1524,12 @@ int rt711_sdca_init(struct device *dev, struct regmap *regmap,
 	regcache_cache_only(rt711->regmap, true);
 	regcache_cache_only(rt711->mbq_regmap, true);
 
-	mutex_init(&rt711->calibrate_mutex);
-	mutex_init(&rt711->disable_irq_lock);
+	ret = devm_mutex_init(dev, &rt711->calibrate_mutex);
+	if (ret)
+		return ret;
+	ret = devm_mutex_init(dev, &rt711->disable_irq_lock);
+	if (ret)
+		return ret;
 
 	INIT_DELAYED_WORK(&rt711->jack_detect_work, rt711_sdca_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt711->jack_btn_check_work, rt711_sdca_btn_check_handler);
@@ -1657,7 +1688,7 @@ int rt711_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	 * if set_jack callback occurred early than io_init,
 	 * we set up the jack detection function now
 	 */
-	if (rt711->hs_jack)
+	if (READ_ONCE(rt711->hs_jack))
 		rt711_sdca_jack_init(rt711);
 
 	if (rt711->first_hw_init) {
-- 
2.98.0

