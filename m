Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336891;
	b=qwK43KSvHjaqge4s8aFtjtt/Hcty3lCbxHKFQq+oVNdK8kys41rYRToxY3vIwW5qRWhl
	 qEJVHOi/4FYSVneBIJc6l+6XZeOoffzMbOXmBk5h+n3Fhz0xs9nQQyPOssc64udXj3qyr
	 LeO6IeX7VvOPW98s/C63/x6zk1WD5oJFkCfl9pUlNX+DpW6+HZ6lHeZ+ZSFhlO3oXuiHg
	 CyMBhnEM3IDWeEdNztywhvRJ3T75uw+hbbOQqIA0ZRdkT04gYuSwKnFFX3+pkfYhLvITR
	 gNEOjtuh/pHvmrzjbo/+o6xGuKyfJnb8sveLAx/xiRsa/Kr6zdOPqRuLfCJgE/kGsqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ISp05bwwZIoexThJMPx6Co/wdM+x6cusTLiGjMWGxyA=;
	b=BF3BOH5C0sQHxFgQ4VPC6Q3Uh97+URlDnnSHFsNvUAyirFQke9K+OboZvmytxyjZiKNQ
	 qJYoeO6wgS390A3KyymvfeaPL5hLkGZNjGsH/Y1LG2vMbeM8BmAmGpGl1+cpd9crkrvqP
	 9nzVJsWqoubb+czS0bAXy2MjrRQqaavZCbNehAFEbEMJXoIZe2or4XB/owVW4WOkEG1PI
	 a94gVoOMX1ftBhIQgWxMQi8lGE3wDodaasBai1hb2YAT3dr5MvT/jjyjNLZhNu8UFo4Dy
	 d4nj8Xj4ZvbTLfn6tvvuqEqUDVRLx9vYtKpbr1NBd5nQ91o/LlPmxvini4FXibqNjLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thYCxlFY;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2902C606A31F
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 02:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2902C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thYCxlFY
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38af265f23cso9370275eec.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 18:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798336889; x=1798941689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISp05bwwZIoexThJMPx6Co/wdM+x6cusTLiGjMWGxyA=;
        b=thYCxlFYEBZ78qTguMrkjUFe599dJCbV+5/CHEMAtjy1L2AVHRYItX/8aEnWbmCTII
         dGawtipR86doAej9XKSmHmZtGgwe6QHlALU+PeRTuX1fiZ2iF4Zvglti7IEMoo9MfbU2
         qI201X0EN86Ys3SEW1UZl05oqgUmcI7lKe3u1Lw4kUY7GuwWH10GDqjoJGItQ51zuQLJ
         ddi1TCxamHkeqzxKy5/qvcpmr0/ZqeUNCpzkGt9TKPQlL55q2WpnZds2zPTsdJxqnMrr
         CSuv16aEJW/0MzOJNiqQCqrwZfftyWIR3ZiP78AwzHwWm4gxSQ5dS6Y30aMEglQ1atf1
         onlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336889; x=1798941689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ISp05bwwZIoexThJMPx6Co/wdM+x6cusTLiGjMWGxyA=;
        b=nW+dmr+1b2zJhrMdjORPrZBSGCZ95xSTHyhRNDmyLGeujcvlvRHFBINdWN+GNWo3i4
         D+bOhyCIF3dqQ28nhgsm846ZRguH7ZYCHls6shgyJ0ohC7s2TLUQtPihnLg1za7eylI5
         i6U2OMryDlmi/FmHwSev9wl9cOP4uRV8Ey2S5/pJ3fTNKEsGBPNsDgJo6eu6N/ZaDQox
         K2mZZ3WMtIaHyC/ozSaQvyRLyzmFs0azSRqu3O/8VZcGCbdarUQhFEy4JvvKcCr4DIQT
         9zdjbgGZuiC8uMtri+cWRkmN5TJcBTjn70M22QZuPf15DcQEdO1TB1Z4B3buRhHIAJWe
         jNFw==
X-Forwarded-Encrypted: i=1; AL+hErHbhIJBPyK59Wg+hvgaHIGWKC60+gDfepKTE5D1ndtp0LspbMMqGMd0W89cKHW+jp+A/1V78aqxOHGaSg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVzPq3rLMBWD+0l3E1dFLIvEjnA7TzQ4p4oxfprkmQP6NyTquq
	zRVrQTZkBs3wJO2WXE0kINKJvg3ciM8fEchqsNH373+FW1ZaKkkBMpaS
X-Gm-Gg: AZFdTZcj7b0BofRQHcbd+Es9IrbyUIfFNMFMRdV76dEDNYPQSQQfhkCxw6YLsx8a+Cj
	3c0A7tKpCS8HFQQqcVbPTL01UTHOrM5CZpUfagU1p0sqyPYZx7SOmCXe1XlnkIFOwb/tFWSUBV2
	qpWOSN3C53sTsop9Xl5BqtyIp7OskjVeaQgRJwBSwoW4yzse3cPcXzPuYplttR5j80r+OUDf1GU
	cU/gxegxbiljCiXQ3Nah++evuIfrfMkJiKx9Jw0GAz6GxsNVY+x2ZuJl+cZVJE44hVNT23bh91v
	nOSTmqqS+3M2etlbiek1haWfK8wtDSMG2gxOWC7t69JMGE9KZuIb7ZrJUI9K22pfV5W6osaxrU2
	rDs21zxU/UTEgc5GVT1hrc4cqK88Izn/slJBZLeav5sLmodt9Uf+0zFp6T3AL8n500cHxwD+JRK
	8MQdW5KsZ1pyJpxAY8FlkcyK9Thz4ohD8U5s2lUYiiOjycJhNDyGp8GVBge0Ha8AIvhkWt4/AZZ
	mcq2QucaDG0eISdCbkF5jwk9Y/qMO16crnO7x8occUQFwlMeEMhrHvQZQGbVga73OOX5D4r/d0O
	S7AsUiFJ5WtuBXNlKS6Lf8rbGGt2EMV/+8Pk1If7FzpD8QDrNuantMggllRfwh9KqLraCX9mcmO
	TKTZrrX3aEwGss9qN
X-Received: by 2002:a05:7301:3e1b:b0:386:b429:fe0 with SMTP id 5a478bee46e88-38b18358707mr22857565eec.16.1798336889028;
        Sat, 26 Dec 2026 18:01:29 -0800 (PST)
Received: from Gris-Laptop (gia.grisge.info. [67.230.185.89])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm90969340eec.24.2026.12.26.18.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:01:28 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/5] ASoC: rt711-sdca: clear jack on card teardown
Date: Sun, 27 Dec 2026 10:01:01 +0800
Message-ID: <20261227020107.258375-3-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227020107.258375-1-cnfourt@gmail.com>
References: <20261227020107.258375-1-cnfourt@gmail.com>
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

Clear the jack, cancel both delayed jack work items, disable the
hardware jack and button interrupts, and release stale HIDTX ownership
from the rt711-sdca `set_jack(NULL)` path, which card teardown invokes
before disconnecting the card. Call that path from the component
`.remove` callback as a fallback, serialize the `hs_jack` update against
the interrupt callback, check card instantiation in the button polling
work, and do not re-arm jack work once the jack is gone. Release any
stale HIDTX ownership on rebind as well.

Use `devm_mutex_init()` for the codec mutexes so they remain valid
until after the component `.remove` callback runs; the SoundWire
driver's `.remove` callback executes before the devm component release.

Fixes: 7ad4d237e7c4 ("ASoC: rt711-sdca: Add RT711 SDCA vendor-specific driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/codecs/rt711-sdca-sdw.c |  14 ++--
 sound/soc/codecs/rt711-sdca.c     | 107 ++++++++++++++++++++++--------
 2 files changed, 87 insertions(+), 34 deletions(-)

diff --git a/sound/soc/codecs/rt711-sdca-sdw.c b/sound/soc/codecs/rt711-sdca-sdw.c
index bb8bd42d31c3..98ee54f9a928 100644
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
@@ -327,10 +327,17 @@ static int rt711_sdca_interrupt_callback(struct sdw_slave *slave,
 			"%s scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 			rt711->scp_sdca_stat1, rt711->scp_sdca_stat2);
 
-	if (status->sdca_cascade && !rt711->disable_irq)
+	if (status->sdca_cascade && READ_ONCE(rt711->hs_jack) &&
+	    !rt711->disable_irq)
 		mod_delayed_work(system_power_efficient_wq,
 			&rt711->jack_detect_work, msecs_to_jiffies(30));
 
+	if (!READ_ONCE(rt711->hs_jack)) {
+		rt711->jack_type = 0;
+		rt711->scp_sdca_stat1 = 0;
+		rt711->scp_sdca_stat2 = 0;
+	}
+
 	mutex_unlock(&rt711->disable_irq_lock);
 
 	return 0;
@@ -372,9 +379,6 @@ static void rt711_sdca_sdw_remove(struct sdw_slave *slave)
 	cancel_delayed_work_sync(&rt711->jack_btn_check_work);
 
 	pm_runtime_disable(&slave->dev);
-
-	mutex_destroy(&rt711->calibrate_mutex);
-	mutex_destroy(&rt711->disable_irq_lock);
 }
 
 static const struct sdw_device_id rt711_sdca_id[] = {
diff --git a/sound/soc/codecs/rt711-sdca.c b/sound/soc/codecs/rt711-sdca.c
index 54a3fd0a4e8d..99a33cc3a215 100644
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
 
@@ -355,20 +356,22 @@ static void rt711_sdca_jack_detect_handler(struct work_struct *work)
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
-
-		mod_delayed_work(system_power_efficient_wq,
-			&rt711->jack_btn_check_work, msecs_to_jiffies(200));
+		snd_soc_jack_report(hs_jack, rt711->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
+
+		if (READ_ONCE(rt711->hs_jack) &&
+		    snd_soc_card_is_instantiated(rt711->component->card))
+			mod_delayed_work(system_power_efficient_wq,
+				&rt711->jack_btn_check_work, msecs_to_jiffies(200));
 	}
 }
 
@@ -376,10 +379,17 @@ static void rt711_sdca_btn_check_handler(struct work_struct *work)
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
+	if (!snd_soc_card_is_instantiated(rt711->component->card))
+		return;
+
 	ret = regmap_read(rt711->regmap,
 		SDW_SDCA_CTL(FUNC_NUM_JACK_CODEC, RT711_SDCA_ENT_GE49, RT711_SDCA_CTL_DETECTED_MODE, 0),
 		&det_mode);
@@ -441,20 +451,22 @@ static void rt711_sdca_btn_check_handler(struct work_struct *work)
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
-
-		mod_delayed_work(system_power_efficient_wq,
-			&rt711->jack_btn_check_work, msecs_to_jiffies(200));
+		snd_soc_jack_report(hs_jack, rt711->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
+
+		if (READ_ONCE(rt711->hs_jack) &&
+		    snd_soc_card_is_instantiated(rt711->component->card))
+			mod_delayed_work(system_power_efficient_wq,
+				&rt711->jack_btn_check_work, msecs_to_jiffies(200));
 	}
 
 	return;
@@ -467,7 +479,10 @@ static void rt711_sdca_jack_init(struct rt711_sdca_priv *rt711)
 {
 	guard(mutex)(&rt711->calibrate_mutex);
 
-	if (rt711->hs_jack) {
+	if (READ_ONCE(rt711->hs_jack)) {
+		/* Return any stale HIDTX ownership left while no card was bound. */
+		rt711_sdca_button_detect(rt711);
+
 		/* Enable HID1 event & set button RTC mode */
 		rt711_sdca_index_update_bits(rt711, RT711_VENDOR_HDA_CTL,
 			RT711_PUSH_BTN_INT_CTL6, 0x80f0, 0x8000);
@@ -528,6 +543,19 @@ static void rt711_sdca_jack_init(struct rt711_sdca_priv *rt711)
 		rt711_sdca_index_update_bits(rt711, RT711_VENDOR_HDA_CTL,
 			RT711_GE_MODE_RELATED_CTL, 0x0c00, 0x0000);
 
+		/* disable SDCA jack and button interrupts */
+		sdw_update_no_pm(rt711->slave, SDW_SCP_SDCA_INTMASK1,
+			SDW_SCP_SDCA_INTMASK_SDCA_0, 0);
+		sdw_update_no_pm(rt711->slave, SDW_SCP_SDCA_INTMASK2,
+			SDW_SCP_SDCA_INTMASK_SDCA_8, 0);
+
+		rt711->jack_type = 0;
+		rt711->scp_sdca_stat1 = 0;
+		rt711->scp_sdca_stat2 = 0;
+
+		/* Return any pending HIDTX ownership to the device. */
+		rt711_sdca_button_detect(rt711);
+
 		dev_dbg(&rt711->slave->dev, "in %s disable\n", __func__);
 	}
 }
@@ -538,7 +566,12 @@ static int rt711_sdca_set_jack_detect(struct snd_soc_component *component,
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
@@ -563,6 +596,17 @@ static int rt711_sdca_set_jack_detect(struct snd_soc_component *component,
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
+	rt711_sdca_set_jack_detect(component, NULL, NULL);
+}
+
 /* For SDCA control DAC/ADC Gain */
 static int rt711_sdca_set_gain_put(struct snd_kcontrol *kcontrol,
 		struct snd_ctl_elem_value *ucontrol)
@@ -1312,6 +1356,7 @@ static int rt711_sdca_probe(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt711 = {
 	.probe = rt711_sdca_probe,
+	.remove = rt711_sdca_component_remove,
 	.controls = rt711_sdca_snd_controls,
 	.num_controls = ARRAY_SIZE(rt711_sdca_snd_controls),
 	.dapm_widgets = rt711_sdca_dapm_widgets,
@@ -1497,8 +1542,12 @@ int rt711_sdca_init(struct device *dev, struct regmap *regmap,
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
@@ -1657,7 +1706,7 @@ int rt711_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	 * if set_jack callback occurred early than io_init,
 	 * we set up the jack detection function now
 	 */
-	if (rt711->hs_jack)
+	if (READ_ONCE(rt711->hs_jack))
 		rt711_sdca_jack_init(rt711);
 
 	if (rt711->first_hw_init) {
-- 
2.98.0

