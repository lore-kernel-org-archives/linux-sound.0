Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163445;
	b=RcDpL24Z86te6kfs8OfXAts2oSV9Tx7/1BrhIrxB3Zkg8nJRqid5Znsci6ErEYeoejlB
	 8bOPs4qPu7Mdzu0Za/Cl6wVhNMIxkFWuBYrHaTW+ildYvL3YQrX5PyF4BWdvbhYqf3ZYg
	 GlIi1RlRqYsrXYcMniuFYA7QXX5IQUtM3Kf1UbJnGHtoJAPCvW0maHH3PkyWKWutCCrQB
	 tQLdOPDSqcmY6YqrTmgQIO0P2DMD8fYFRO/W8uerE8dFnZUAUkeQ9nWL87c0SPxUh1K9s
	 v3qKsydtnMHrJjMjzJJH89wJAp6CNAmqR8jk1DwrOT1pmHofc0/LMzxBVq4XVa5FKJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CyhY0vXdxMiPd+0FTd4m4U2o50Kk3ETFig7HHJVQ4Yg=;
	b=ePVsCccfrY6HjXuPw4bGdnfO4Qe5oBASfgiZvlwzJbG0qY+Ivm9lD83lh1B3OQeK/+bf
	 pQHzNhXfwfSAmjIBTU4tQOFf9/hBXoFHQHiIsM0xyj1rqrxUb3+PzGG22ndT9pRUigtz/
	 +4H7mE4I+g0248EW9/cKu1rPMZ6UuT4jhcUdvFiCyGB3+o3CA04HNaChYgC+WdMTwV52z
	 p0aoUJX268NCeCiesFP4J/ONcJoydCLSth/iFbq0Y7311/kppv5WF7wOQHrqssDft9IHc
	 tKC2g2nQYgOYA3HDSGjh+hE4VQuzlMv3905b5oNezsEeB+CXwsMTWIs9T0M81XimY/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P51qt45n;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B26A606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 01:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B26A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P51qt45n
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab8092b33so5176026eec.1
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 17:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798163444; x=1798768244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CyhY0vXdxMiPd+0FTd4m4U2o50Kk3ETFig7HHJVQ4Yg=;
        b=P51qt45nImBdM4m36ja2QkSk8H6L+m+PC+nH7M12FXEMOkAEOArWHyJtCJPiQSPbfp
         bH3ub299/TlsOW6G4NpJDxWLHCJxD+oiVHgOLWjXvUpAeGF+YNcps06snmmReD9FC7LJ
         g+1bNUfmWnz0ueF6KW6JiA8LFhk3zBdMr19raaqE9Sx6IS6cXtO/TCRLsPxIJppHUmZU
         UZ1GrkzqSP8bmgxHPN/tEVnCLdjfQ0dTkcWYZJthDHa+9go5C/h+adPfYH6Jql6KX1Zs
         93cs4gawMy0jH1N+yexf0BO6TbjTwECaqVIIQ7ju6PuZKNqg8NgxP/2TpI6cVKRT2KeD
         kFRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798163444; x=1798768244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CyhY0vXdxMiPd+0FTd4m4U2o50Kk3ETFig7HHJVQ4Yg=;
        b=F0UzwjOtzDiLyP8H1TD9CpjKLAFf+vVR/2At/MUXNU4IoTqqouG80Bsec7aALiCnjP
         s9SqfDoMUl7tCtCDgAJhpc3sZxEFxq1nUXmUj6ktFA+1Hb+xIOkvyjeIoFUYwbLVw0vU
         g8Zl5mCi2jOXMwolD3kjzzo5nIstOWJpCg3UguPDmf248RnYsbEsYLW2o6rTytZfNwHb
         RTwKTrC/2bibfXg/yn1HyYMKFIKGKQn2+n5ke0yvySAdMZ2NclcevcGUXXn6WQTiuy3q
         Y3SF8vQGecnRU8rZITjkVC5yYixkHhN2HymgA6VZB+5qjpHMrtmdZ9mYy9Qg/eYJ4Jp7
         bV9Q==
X-Forwarded-Encrypted: i=1; AL+hErEtjNT1cCyiMv+VebRrJI6DLY6p9ThcYc0P8f51QSb5jCPgDIJbbzNl8PcuiJKNbzAHARRH9mx8lTn6YQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFnIwxTHhsNXuuO8TolRQEOnD/mR9z57fsBFDm4WphDHi6va+f4
	Bj5+ef182ZchbyvDFM2mx0TUGqhtNP80Od02EG6Eyi82A84ri5VDI5lTweCNttiGMSc=
X-Gm-Gg: AZFdTZdAiuh02LKD/yt0fssxIl2IQFzRRNS2M/oOnKY/JvX5Z996jjGIzMsRmELwLpk
	UdnFOpWnP65iG28qwAgSUZjU2JazTmpgOp+ARzVTclN4IBdVq353oAZbA8sQsbPbgsW9KnVNDHC
	rcdCtyu3zAWeUY6xlpUvkIayfDRbo0OPFUmxI6M9aVYGLt1GCuu4VzcO4bloSNR4/Od+k8y0sOX
	tLsyNgtG42YiRp25d/3CyxR94vAOGUQwgLp6bxRaVA3cMnztP+le9tjvgniu70HQIMBLel9h32l
	wzANWW8xl+OEnhQMQqTadOCANXZuyWMGUj6Aol5K+l4z/RyZxpX/AFoacAjf9yIabMnti0upAYW
	TMviIsDbNUI+GXHM6pvHf+/kJ5uxkfYUA8f4vzLT7CZEM3UXfYdyBxtqldjoie3oO7bU6dFgxk8
	g3JHtnWNkgk02H/c5Z2SbS0OKBiLJZpghh2qMdeu5A1RLqZlOp8yv0LOHfCdnO5lWmrzENrKZcA
	9nT94cXoZL6A0Ev+6EWU/hJK2veiTpQCM3GjQldvWxsnhFsGmkkqkkzUUO8Y7Ff0dl0FwehNFRD
	DauPfhgSd2Rr/XoyPPJNK6lSKDNOtNUHyMQxYILTpSBXIDG8kWD+/FEv1zpOJIWFhd/+tBHGouZ
	M2AgtDjC8HDQV7rcOIKNveEX9ccv1qIRp7cU=
X-Received: by 2002:a05:7300:dc05:b0:38a:c38a:aa84 with SMTP id 5a478bee46e88-38b278e3df9mr12535238eec.24.1798163444296;
        Thu, 24 Dec 2026 17:50:44 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm32100390eec.15.2026.12.24.17.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:50:43 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/4] ASoC: rt722-sdca: clear jack on card teardown
Date: Fri, 25 Dec 2026 09:49:20 +0800
Message-ID: <20261225014939.58599-5-cnfourt@gmail.com>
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

The machine card owns `ctx->sdw_headset`. rt722-sdca can stay bound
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
rt722-sdca component `.remove` callback, which runs for every card
teardown before the DAPM context and the `snd_card` are freed. Cancel
the work from `set_jack(NULL)` as well, serialize the `hs_jack` update
against the interrupt callback, and do not re-arm the jack work once the
jack is gone.

Use `devm_mutex_init()` for the codec mutexes so they remain valid
until after the component `.remove` callback runs; the SoundWire
driver's `.remove` callback executes before the devm component release.

Fixes: 7f5d6036ca00 ("ASoC: rt722-sdca: Add RT722 SDCA driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/codecs/rt722-sdca-sdw.c |  7 +--
 sound/soc/codecs/rt722-sdca.c     | 78 ++++++++++++++++++++++---------
 2 files changed, 57 insertions(+), 28 deletions(-)

diff --git a/sound/soc/codecs/rt722-sdca-sdw.c b/sound/soc/codecs/rt722-sdca-sdw.c
index 5218025fb6ea..7e958a2f9c73 100644
--- a/sound/soc/codecs/rt722-sdca-sdw.c
+++ b/sound/soc/codecs/rt722-sdca-sdw.c
@@ -259,7 +259,7 @@ static int rt722_sdca_update_status(struct sdw_slave *slave,
 		rt722->hw_init = false;
 
 	if (status == SDW_SLAVE_ATTACHED) {
-		if (rt722->hs_jack) {
+		if (READ_ONCE(rt722->hs_jack)) {
 		/*
 		 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
 		 * if the device attached again, we will need to set the setting back.
@@ -438,7 +438,7 @@ static int rt722_sdca_interrupt_callback(struct sdw_slave *slave,
 			"%s scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 			rt722->scp_sdca_stat1, rt722->scp_sdca_stat2);
 
-	if (status->sdca_cascade && !rt722->disable_irq)
+	if (status->sdca_cascade && rt722->hs_jack && !rt722->disable_irq)
 		mod_delayed_work(system_power_efficient_wq,
 			&rt722->jack_detect_work, msecs_to_jiffies(280));
 
@@ -482,9 +482,6 @@ static void rt722_sdca_sdw_remove(struct sdw_slave *slave)
 
 	if (rt722->first_hw_init)
 		pm_runtime_disable(&slave->dev);
-
-	mutex_destroy(&rt722->calibrate_mutex);
-	mutex_destroy(&rt722->disable_irq_lock);
 }
 
 static const struct sdw_device_id rt722_sdca_id[] = {
diff --git a/sound/soc/codecs/rt722-sdca.c b/sound/soc/codecs/rt722-sdca.c
index 40942779aadc..8d9cff277575 100644
--- a/sound/soc/codecs/rt722-sdca.c
+++ b/sound/soc/codecs/rt722-sdca.c
@@ -255,9 +255,10 @@ static void rt722_sdca_jack_detect_handler(struct work_struct *work)
 {
 	struct rt722_sdca_priv *rt722 =
 		container_of(work, struct rt722_sdca_priv, jack_detect_work.work);
+	struct snd_soc_jack *hs_jack = READ_ONCE(rt722->hs_jack);
 	int btn_type = 0, ret;
 
-	if (!rt722->hs_jack)
+	if (!hs_jack)
 		return;
 
 	if (!rt722->component->card || !rt722->component->card->instantiated)
@@ -281,7 +282,7 @@ static void rt722_sdca_jack_detect_handler(struct work_struct *work)
 			mask |= SND_JACK_BTN_0 | SND_JACK_BTN_1 |
 				SND_JACK_BTN_2 | SND_JACK_BTN_3;
 
-		snd_soc_jack_report(rt722->hs_jack, rt722->jack_type, mask);
+		snd_soc_jack_report(hs_jack, rt722->jack_type, mask);
 		return;
 	}
 
@@ -296,17 +297,17 @@ static void rt722_sdca_jack_detect_handler(struct work_struct *work)
 		"in %s, scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 		rt722->scp_sdca_stat1, rt722->scp_sdca_stat2);
 
-	snd_soc_jack_report(rt722->hs_jack, rt722->jack_type | btn_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hs_jack, rt722->jack_type | btn_type,
+			    SND_JACK_HEADSET |
+			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 	if (btn_type) {
 		/* button released */
-		snd_soc_jack_report(rt722->hs_jack, rt722->jack_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+		snd_soc_jack_report(hs_jack, rt722->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 		mod_delayed_work(system_power_efficient_wq,
 			&rt722->jack_btn_check_work, msecs_to_jiffies(200));
@@ -317,10 +318,14 @@ static void rt722_sdca_btn_check_handler(struct work_struct *work)
 {
 	struct rt722_sdca_priv *rt722 =
 		container_of(work, struct rt722_sdca_priv, jack_btn_check_work.work);
+	struct snd_soc_jack *hs_jack = READ_ONCE(rt722->hs_jack);
 	int btn_type = 0, ret, idx;
 	unsigned int det_mode, offset, val;
 	unsigned char buf[3];
 
+	if (!hs_jack)
+		return;
+
 	ret = regmap_read(rt722->regmap,
 		SDW_SDCA_CTL(FUNC_NUM_JACK_CODEC, RT722_SDCA_ENT_GE49,
 			RT722_SDCA_CTL_DETECTED_MODE, 0), &det_mode);
@@ -350,17 +355,17 @@ static void rt722_sdca_btn_check_handler(struct work_struct *work)
 		rt722->jack_type = 0;
 
 	dev_dbg(&rt722->slave->dev, "%s, btn_type=0x%x\n",	__func__, btn_type);
-	snd_soc_jack_report(rt722->hs_jack, rt722->jack_type | btn_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hs_jack, rt722->jack_type | btn_type,
+			    SND_JACK_HEADSET |
+			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 	if (btn_type) {
 		/* button released */
-		snd_soc_jack_report(rt722->hs_jack, rt722->jack_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+		snd_soc_jack_report(hs_jack, rt722->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 		mod_delayed_work(system_power_efficient_wq,
 			&rt722->jack_btn_check_work, msecs_to_jiffies(200));
@@ -375,7 +380,7 @@ static void rt722_sdca_btn_check_handler(struct work_struct *work)
 static void rt722_sdca_jack_init(struct rt722_sdca_priv *rt722)
 {
 	guard(mutex)(&rt722->calibrate_mutex);
-	if (rt722->hs_jack) {
+	if (READ_ONCE(rt722->hs_jack)) {
 		/* set SCP_SDCA_IntMask1[0]=1 */
 		sdw_write_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK1,
 			SDW_SCP_SDCA_INTMASK_SDCA_0);
@@ -405,7 +410,12 @@ static int rt722_sdca_set_jack_detect(struct snd_soc_component *component,
 	struct rt722_sdca_priv *rt722 = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	rt722->hs_jack = hs_jack;
+	scoped_guard(mutex, &rt722->disable_irq_lock)
+		WRITE_ONCE(rt722->hs_jack, hs_jack);
+	if (!hs_jack) {
+		cancel_delayed_work_sync(&rt722->jack_detect_work);
+		cancel_delayed_work_sync(&rt722->jack_btn_check_work);
+	}
 
 	ret = pm_runtime_resume_and_get(component->dev);
 	if (ret < 0) {
@@ -425,6 +435,22 @@ static int rt722_sdca_set_jack_detect(struct snd_soc_component *component,
 	return 0;
 }
 
+/*
+ * The jack belongs to the card but this component can outlive it: the card is
+ * torn down when any of its component drivers is unbound. Drop the card-owned
+ * jack pointer and drain the delayed jack work before the card, its DAPM
+ * context and the snd_jack it owns are freed.
+ */
+static void rt722_sdca_component_remove(struct snd_soc_component *component)
+{
+	struct rt722_sdca_priv *rt722 = snd_soc_component_get_drvdata(component);
+
+	scoped_guard(mutex, &rt722->disable_irq_lock)
+		WRITE_ONCE(rt722->hs_jack, NULL);
+	cancel_delayed_work_sync(&rt722->jack_detect_work);
+	cancel_delayed_work_sync(&rt722->jack_btn_check_work);
+}
+
 static int rt722_cae_load(struct rt722_sdca_priv *rt722)
 {
 	struct device *dev = &rt722->slave->dev;
@@ -1500,6 +1526,7 @@ static int rt722_sdca_probe(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt722 = {
 	.probe = rt722_sdca_probe,
+	.remove = rt722_sdca_component_remove,
 	.controls = rt722_sdca_controls,
 	.num_controls = ARRAY_SIZE(rt722_sdca_controls),
 	.dapm_widgets = rt722_sdca_dapm_widgets,
@@ -1704,6 +1731,7 @@ int rt722_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 {
 	const struct dmi_system_id *dmi_id;
 	struct rt722_sdca_priv *rt722;
+	int ret;
 
 	rt722 = devm_kzalloc_obj(dev, *rt722);
 	if (!rt722)
@@ -1715,8 +1743,12 @@ int rt722_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 
 	regcache_cache_only(rt722->regmap, true);
 
-	mutex_init(&rt722->calibrate_mutex);
-	mutex_init(&rt722->disable_irq_lock);
+	ret = devm_mutex_init(dev, &rt722->calibrate_mutex);
+	if (ret)
+		return ret;
+	ret = devm_mutex_init(dev, &rt722->disable_irq_lock);
+	if (ret)
+		return ret;
 
 	INIT_DELAYED_WORK(&rt722->jack_detect_work, rt722_sdca_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt722->jack_btn_check_work, rt722_sdca_btn_check_handler);
@@ -2019,7 +2051,7 @@ int rt722_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	rt722_sdca_amp_preset(rt722);
 	rt722_sdca_jack_preset(rt722);
 
-	if (rt722->hs_jack && (!rt722->first_hw_init))
+	if (READ_ONCE(rt722->hs_jack) && !rt722->first_hw_init)
 		rt722_sdca_jack_init(rt722);
 
 	if (rt722->first_hw_init) {
-- 
2.98.0

