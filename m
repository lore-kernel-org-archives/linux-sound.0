Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163439;
	b=i/7o1BuJMm5XQohUAFFUkynCCMz1omKzWapIjc/Y3AshAVFPWnSG2/kIz8BjORFZerpn
	 ECzXTllFqZEplXPgKk+h/SRT5T7OrrI3LjiwBwjKZEv4rjGsA05YNHxnkKHdyXIXp/Ucx
	 slKUQJHR99rwVeL4RtWFYRUpK+t+z3SS8SulsXPNg0tw4TD/yaewswy8Fnplnf7IuY5Vq
	 UfGsH2JhMHzpcWIYXKmwNOGJnnb52jCZyK72W5UItbyJYVXFuqChes7oOrxhRtgCU9jOZ
	 G7UlwZ59ygeYOXI1tuuAoIkb4nN9OZ+kYr/MvdAMzrH1b3MUtG/g0LdbQ3ptOqjTQGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oQjcTvBeryrYTb0SZDSjrvriINXWDZqMUkiEbbAazA4=;
	b=UEvBBQXshr5L/cYn6LEWqc8OJr3EyXw9T+6nxUzuAU4Bn0hA5CEOyr8cDe8pU822Pvl0
	 V2R3yo9HZYcdxDxhk/dBwE+F8ZUOywc+SOZLnzpk62t9+S0x57xMvQ+jVf3FtbheEsREG
	 TEHJTwmI2VZfC/5XEDgUPyqDxkpIEwoykZafONPTbhrVX/dGbFmu9MY+h0t9fQwtdsW+m
	 vAMK4M9WzhOEEF4b7wwjCTlVBc1Otey1yXPkR+YeLDIBOT8LKm7y8lQR54pocjC6hLasC
	 eSrdnSiZOvrFQYeqo+wVLtycZMO9u2TgrWiM5DcvItr/ZBsKdXkmu14ry7qis6NRLmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s91IwurW;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450C9606A320
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 01:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450C9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s91IwurW
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38acbc73b74so3246324eec.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 17:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798163437; x=1798768237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oQjcTvBeryrYTb0SZDSjrvriINXWDZqMUkiEbbAazA4=;
        b=s91IwurWdGruAIZUyStsnJ13aOG3K8Obr79z/rC15L2hmkrKFf5MGETxcH/Ed4hD8o
         91Hh6gseJB4AEalXoKiUcY9ATwW0rzu4N0/G/uBBQ2feuWWFOS7l9glj3ClDxwaIketI
         w+Zq9jNfN5iyfCxfU+zOeQDIxNokZkCH/12zbFT0yH4F1n6t7NnUC4mqtl0Ru0Yh6sqz
         yC6rlEeHjcCc45gEmZiBcoCrIpnaKjc060pw8WgLLWvU9YY2KhljTLO9Pf8cL1YyTm4L
         eH2Krj59vlQKNggo/ItGxfexdjML46ylp8o125s1ncDEN4Jmp8aX0jQYHOZEOEX/ta80
         9GAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798163437; x=1798768237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oQjcTvBeryrYTb0SZDSjrvriINXWDZqMUkiEbbAazA4=;
        b=eKvvUKhgWwGgBVJSshS0ZQaJBQcuCh5ynAlsnlAVVeuamKN8+HwrTBism7/PlhlOrk
         3+BiRX73AWd17iXxboHOHSAUkMibqTblxEK77n4OyHQdjGH/vpektCHupVVjit/XzKeV
         irheW6D0xEpzxTW9t7z8Fb6HSd9FaR4sEpHleGvWAylpgRA23/U/oECP3Q1lgFidl4nU
         2NsY4smcOpHVORd+4QYfWxOTx54siWRisolyaK1grnLjvBVnQEAWYQdvjuK6+LYig5eE
         wnoaKSgquL8/jgUrApuCpR2gDBMBGkalKsE5IQBTzHhap96iq1GhcAF98EChM+JjqxXU
         SFlQ==
X-Forwarded-Encrypted: i=1; AL+hErHgc3/wUmGOektJTp/ZlFyfAoBZa9KalHj0FDRlJ+i5tpDT9sLJw7Cj76rd7U8wwmy59lzCGWYTEQMqkw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEw12Shfic/iKdYmvxUQSFDD7E68r2jsQTetq40GXiJH6hsToqY
	euvhyut3lH8uTaGXjoYh5AYfSGkS0DJXb7hqmHw8iCStTVTcNr3nh8/c
X-Gm-Gg: AZFdTZfSVzy5YHY7iK0hnoHuwFEs4JUGExBXMC8N1qMo1iFa39Kgx0KYl3q3o1YRi79
	Z5mbQwYpkCXW6lyJjhUmvf0ELYdp0/UVGdWQHWj5i2rQost1dpCtH+yP+ol7Cnzsrfvdb9bT0l4
	hkgNs38+CD1+srFAz89L3uH1mt+0uO6Kdws3QaNXJhPVxpFXieCN7XtSdzVyRime8V1+ed7s+0W
	StcRv/8eciIdjnJk+QdOr8SoxTmCvAXz30vmqifkULzYc9WDCTP2eZRPJCMU09t8cXbGGjXRkWc
	5A/ow4/I+4zsqx1tymY89mWLWRxkjqPiob+Mj0yHRPkT0q5jjplE682OizZdVHOKbmd566Ud8I+
	406Kc7QR38tWxBPVajtqGBchrt1PcZIyCcc97F0/1iOGMGl9sbyiUoWNmKWCgjT2zAjGABG3YOI
	8AYLG4Ngc9JrmaPTQnR+B5k7pZoGZhg87c9IdORTB6IQr+t1bNGE7SvZc2pNmd/sZcXX4b0mJWX
	ywS2MSJJesz/UAUIkcNWAkGeOK244KcHi7xPBcg/uwf/eCLmt+Arr6eTLAyCSBHC9/K6UBSYQDY
	8lCIW9MlIJYtBThyClkJFpKH2fjxSRhh6aHbLhbYJeTbNOCwiQnKMvFbAAE8G0e4VHl6kgsLdw/
	KErqD7QRm1u+QiHajnfruYNZSTgcZNOb50Ws=
X-Received: by 2002:a05:7301:22a8:b0:381:761b:f335 with SMTP id 5a478bee46e88-38b278dc188mr16021195eec.6.1798163437267;
        Thu, 24 Dec 2026 17:50:37 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm32100390eec.15.2026.12.24.17.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:50:36 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/4] ASoC: rt712-sdca: clear jack on card teardown
Date: Fri, 25 Dec 2026 09:49:18 +0800
Message-ID: <20261225014939.58599-3-cnfourt@gmail.com>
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

The machine card owns `ctx->sdw_headset`. rt712-sdca can stay bound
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
rt712-sdca component `.remove` callback, which runs for every card
teardown before the DAPM context and the `snd_card` are freed. Cancel
the work from `set_jack(NULL)` as well, serialize the `hs_jack` update
against the interrupt callback, and do not re-arm the jack work once the
jack is gone.

Use `devm_mutex_init()` for the codec mutexes so they remain valid
until after the component `.remove` callback runs; the SoundWire
driver's `.remove` callback executes before the devm component release.

Fixes: 6c39710da75c ("ASoC: rt712-sdca: Add RT712 SDCA driver for Jack and Amp topology")
Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/codecs/rt712-sdca-sdw.c |  8 +--
 sound/soc/codecs/rt712-sdca.c     | 81 ++++++++++++++++++++++---------
 2 files changed, 59 insertions(+), 30 deletions(-)

diff --git a/sound/soc/codecs/rt712-sdca-sdw.c b/sound/soc/codecs/rt712-sdca-sdw.c
index c0385644cd22..ef4408b2f7a1 100644
--- a/sound/soc/codecs/rt712-sdca-sdw.c
+++ b/sound/soc/codecs/rt712-sdca-sdw.c
@@ -170,7 +170,7 @@ static int rt712_sdca_update_status(struct sdw_slave *slave,
 		rt712->hw_init = false;
 
 	if (status == SDW_SLAVE_ATTACHED) {
-		if (rt712->hs_jack) {
+		if (READ_ONCE(rt712->hs_jack)) {
 			/*
 			 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
 			 * if the device attached again, we will need to set the setting back.
@@ -345,7 +345,7 @@ static int rt712_sdca_interrupt_callback(struct sdw_slave *slave,
 			"%s scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 			rt712->scp_sdca_stat1, rt712->scp_sdca_stat2);
 
-	if (status->sdca_cascade && !rt712->disable_irq)
+	if (status->sdca_cascade && rt712->hs_jack && !rt712->disable_irq)
 		mod_delayed_work(system_power_efficient_wq,
 			&rt712->jack_detect_work, msecs_to_jiffies(30));
 
@@ -390,10 +390,6 @@ static void rt712_sdca_sdw_remove(struct sdw_slave *slave)
 	cancel_delayed_work_sync(&rt712->jack_btn_check_work);
 
 	pm_runtime_disable(&slave->dev);
-
-	mutex_destroy(&rt712->calibrate_mutex);
-	mutex_destroy(&rt712->disable_irq_lock);
-	mutex_destroy(&rt712->gc_lock);
 }
 
 static const struct sdw_device_id rt712_sdca_id[] = {
diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index d2ca67390b04..6103e9911a62 100644
--- a/sound/soc/codecs/rt712-sdca.c
+++ b/sound/soc/codecs/rt712-sdca.c
@@ -236,7 +236,6 @@ static void rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
 {
 	int ret;
 
-	mutex_init(&rt712->gc_lock);
 	rt712->gpio_chip = rt712_sdca_template_chip;
 	rt712->gpio_chip.parent = &rt712->slave->dev;
 	rt712->gpio_chip.fwnode = dev_fwnode(&rt712->slave->dev);
@@ -470,9 +469,10 @@ static void rt712_sdca_jack_detect_handler(struct work_struct *work)
 {
 	struct rt712_sdca_priv *rt712 =
 		container_of(work, struct rt712_sdca_priv, jack_detect_work.work);
+	struct snd_soc_jack *hs_jack = READ_ONCE(rt712->hs_jack);
 	int btn_type = 0, ret;
 
-	if (!rt712->hs_jack)
+	if (!hs_jack)
 		return;
 
 	if (!rt712->component->card || !rt712->component->card->instantiated)
@@ -496,7 +496,7 @@ static void rt712_sdca_jack_detect_handler(struct work_struct *work)
 			mask |= SND_JACK_BTN_0 | SND_JACK_BTN_1 |
 				SND_JACK_BTN_2 | SND_JACK_BTN_3;
 
-		snd_soc_jack_report(rt712->hs_jack, rt712->jack_type, mask);
+		snd_soc_jack_report(hs_jack, rt712->jack_type, mask);
 		return;
 	}
 
@@ -511,17 +511,17 @@ static void rt712_sdca_jack_detect_handler(struct work_struct *work)
 		"in %s, scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 		rt712->scp_sdca_stat1, rt712->scp_sdca_stat2);
 
-	snd_soc_jack_report(rt712->hs_jack, rt712->jack_type | btn_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hs_jack, rt712->jack_type | btn_type,
+			    SND_JACK_HEADSET |
+			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 	if (btn_type) {
 		/* button released */
-		snd_soc_jack_report(rt712->hs_jack, rt712->jack_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+		snd_soc_jack_report(hs_jack, rt712->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 		mod_delayed_work(system_power_efficient_wq,
 			&rt712->jack_btn_check_work, msecs_to_jiffies(200));
@@ -532,10 +532,14 @@ static void rt712_sdca_btn_check_handler(struct work_struct *work)
 {
 	struct rt712_sdca_priv *rt712 =
 		container_of(work, struct rt712_sdca_priv, jack_btn_check_work.work);
+	struct snd_soc_jack *hs_jack = READ_ONCE(rt712->hs_jack);
 	int btn_type = 0, ret, idx;
 	unsigned int det_mode, offset, val;
 	unsigned char buf[3];
 
+	if (!hs_jack)
+		return;
+
 	ret = regmap_read(rt712->regmap,
 		SDW_SDCA_CTL(FUNC_NUM_JACK_CODEC, RT712_SDCA_ENT_GE49, RT712_SDCA_CTL_DETECTED_MODE, 0),
 		&det_mode);
@@ -598,17 +602,17 @@ static void rt712_sdca_btn_check_handler(struct work_struct *work)
 	}
 
 	dev_dbg(&rt712->slave->dev, "%s, btn_type=0x%x\n",	__func__, btn_type);
-	snd_soc_jack_report(rt712->hs_jack, rt712->jack_type | btn_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hs_jack, rt712->jack_type | btn_type,
+			    SND_JACK_HEADSET |
+			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 	if (btn_type) {
 		/* button released */
-		snd_soc_jack_report(rt712->hs_jack, rt712->jack_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+		snd_soc_jack_report(hs_jack, rt712->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 		mod_delayed_work(system_power_efficient_wq,
 			&rt712->jack_btn_check_work, msecs_to_jiffies(200));
@@ -624,7 +628,7 @@ static void rt712_sdca_jack_init(struct rt712_sdca_priv *rt712)
 {
 	guard(mutex)(&rt712->calibrate_mutex);
 
-	if (rt712->hs_jack) {
+	if (READ_ONCE(rt712->hs_jack)) {
 		/* Enable HID1 event & set button RTC mode */
 		rt712_sdca_index_write(rt712, RT712_VENDOR_HDA_CTL,
 			RT712_UMP_HID_CTL5, 0xfff0);
@@ -677,7 +681,12 @@ static int rt712_sdca_set_jack_detect(struct snd_soc_component *component,
 	struct rt712_sdca_priv *rt712 = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	rt712->hs_jack = hs_jack;
+	scoped_guard(mutex, &rt712->disable_irq_lock)
+		WRITE_ONCE(rt712->hs_jack, hs_jack);
+	if (!hs_jack) {
+		cancel_delayed_work_sync(&rt712->jack_detect_work);
+		cancel_delayed_work_sync(&rt712->jack_btn_check_work);
+	}
 
 	if (!rt712->first_hw_init)
 		return 0;
@@ -701,6 +710,22 @@ static int rt712_sdca_set_jack_detect(struct snd_soc_component *component,
 	return 0;
 }
 
+/*
+ * The jack belongs to the card but this component can outlive it: the card is
+ * torn down when any of its component drivers is unbound. Drop the card-owned
+ * jack pointer and drain the delayed jack work before the card, its DAPM
+ * context and the snd_jack it owns are freed.
+ */
+static void rt712_sdca_component_remove(struct snd_soc_component *component)
+{
+	struct rt712_sdca_priv *rt712 = snd_soc_component_get_drvdata(component);
+
+	scoped_guard(mutex, &rt712->disable_irq_lock)
+		WRITE_ONCE(rt712->hs_jack, NULL);
+	cancel_delayed_work_sync(&rt712->jack_detect_work);
+	cancel_delayed_work_sync(&rt712->jack_btn_check_work);
+}
+
 /* For SDCA control DAC/ADC Gain */
 static int rt712_sdca_set_gain_put(struct snd_kcontrol *kcontrol,
 		struct snd_ctl_elem_value *ucontrol)
@@ -1623,6 +1648,7 @@ static int rt712_sdca_dmic_probe(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt712 = {
 	.probe = rt712_sdca_probe,
+	.remove = rt712_sdca_component_remove,
 	.controls = rt712_sdca_controls,
 	.num_controls = ARRAY_SIZE(rt712_sdca_controls),
 	.dapm_widgets = rt712_sdca_dapm_widgets,
@@ -1865,8 +1891,15 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 	regcache_cache_only(rt712->regmap, true);
 	regcache_cache_only(rt712->mbq_regmap, true);
 
-	mutex_init(&rt712->calibrate_mutex);
-	mutex_init(&rt712->disable_irq_lock);
+	ret = devm_mutex_init(dev, &rt712->calibrate_mutex);
+	if (ret)
+		return ret;
+	ret = devm_mutex_init(dev, &rt712->disable_irq_lock);
+	if (ret)
+		return ret;
+	ret = devm_mutex_init(dev, &rt712->gc_lock);
+	if (ret)
+		return ret;
 
 	INIT_DELAYED_WORK(&rt712->jack_detect_work, rt712_sdca_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt712->jack_btn_check_work, rt712_sdca_btn_check_handler);
@@ -2133,7 +2166,7 @@ int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	 * if set_jack callback occurred early than io_init,
 	 * we set up the jack detection function now
 	 */
-	if (rt712->hs_jack && (!rt712->first_hw_init))
+	if (READ_ONCE(rt712->hs_jack) && !rt712->first_hw_init)
 		rt712_sdca_jack_init(rt712);
 
 	rt712_sdca_index_write(rt712, RT712_VENDOR_REG, RT712_SW_CONFIG1, 0x0001);
-- 
2.98.0

