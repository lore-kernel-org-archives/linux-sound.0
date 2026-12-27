Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336893;
	b=YLrGzk7exVlRCw80SP8lFAYe3KgAhekIKp9kRrtbtFSCGzDD0MZaVF6vR0Rkhkog0F4M
	 C1NjYI7hQgAghs1O6kB+esDihryiemZAyD5f2TjeEHkF/5l0w6YgXuOva/0b1V10JJ6jB
	 29SqxRKovvl9T9kRcCH/qU2OD47ajfbobzezacynJVtAKZcbobPzyRMH2p73LaUrh06Yr
	 Qg8OXVPcAk2pafb/tFNS5P3xLDMFPTujDOHFlVeGimFKLMoA9fKOjR+kzgnZHkmX1adGl
	 qm3ijvWtCePIjSUEdR7z/Mo/EKEMAAkxd6WHKgEh122W/3rQQOiw25lQKSfkftJmYMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DR5XZZhMGvYvHSucifwK08337mYpMngxMc9qBrmVBY8=;
	b=fc9EThcFPd6YThov/PHj4TSLnAO56Epj3kdVe5LMlrrWxldqwBmwP58vmPC0LJxUA5jM
	 UulfZwdVuFpnn81/77WxOpJgFcXacDBqRpqpJj80h4Dez5LQASVAAqIxJYSPkUXm3xMsK
	 /EFO/A7UcZ6W9GVgTGRjjrD8flCD6+wcBb6Mzb1rkwfXWJRm0tX1OFhRZPxXvk8MkvS9a
	 poV+A7zUAxqwhZGWKtSx2lknyuCeM2H+rZPtRKW4GUJfjc4eV7cCGvi9gr/h26uog5r5Z
	 LibgI/zeSmwXbrYee6KgDQf5/pK7P1g06lO9ZF5+4k5ShRJFrdHNmIeQRLvbk0B4HVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmRsZqfC;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017A4606A31F
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 02:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmRsZqfC
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa699ce1cso7252499eec.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 18:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798336892; x=1798941692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DR5XZZhMGvYvHSucifwK08337mYpMngxMc9qBrmVBY8=;
        b=cmRsZqfCZCKH8qlGaxQvhwKloGIX0lA0siXafHLSO6h9Y12BKV3lP+hyqaBtghXXDq
         Wc7YZVSlyEL4ctxNlJWFLddyncd3ZgmYlAQesMlTppQ6Qu8iBIWurUyLFr1sraEgXGSb
         LNV5YBg6VbKVnC+VQ9VcPtrweIzbbxWkRDtsVT/6+mD06FcLKiun2E7hcrUtiegrgKzC
         JV7u6cNgi7jqDLx1mEPm+2joqwSA40B1LGJaXXMLngZWgZH5uYyotAkRmoC5bmR4uRGj
         wPKn6XMVpp7IKVGkFNHitLPNXjdwM0HY1aEjRYpvN9lwLLdNTENgPnfgQ0fYYC8vBclE
         6X/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336892; x=1798941692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DR5XZZhMGvYvHSucifwK08337mYpMngxMc9qBrmVBY8=;
        b=z7Fbrv1Q5s6Ynf5AMIgRRdLfyLLA1wE0yi7pEckEqOiTepLUTjzk9HabufeKoef+Rw
         NR/qH4HAou9igdcjLR93px9qkpHr1YPeM+weVB+FBKpVM9e+FiB7XUdlulgeKDhOc9lp
         QHMP5yd0mjdPhB4sQSS/9z28ohX+uLM5DkdBdgIKCKzmmkfsCDta7lI+SkL663GkP/cU
         Fwh7HTKJDjPML1tOBVbjHfoNuWrf7/QR40FpbweQkv5CHxZjsaE9aqRbSA9fR+/+XrfJ
         6jwHVTZxEiWDAWxSPVtQUKHHrLVVNW0xOi787v0cG5Ouwj7Qdy4TIcbUCz+ccZcJNjyV
         pQZg==
X-Forwarded-Encrypted: i=1; AL+hErGp3zizRwJ1Dh9AEDC0sDTuLpeTK5yFmyt4K4ufuca8rkzsWKrO4CUxG5gPGWd74Ps16rbNBCH56W8n/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEp28pwhOBJp0FsbynGkhJx6gTp5iInsUzMtl6+UomqAYL4gUF/
	CwNk/tTs1UCKSgANr5tSWzKQwFocX5FUQg1KJFd0Or2n8bghsnaIO3+L
X-Gm-Gg: AZFdTZeQTqdRE2H6vw8/BMcSjt5QKC8VBWldI+y/QeRi881qflzKfwXDJMFcSAY4cGd
	A+dhQp694wiLcDmORbkOrhoBOqM1rsE9EonqLRn4HYp9lKQRDp4htbMjn9OgY1QxKr9dgjinxWM
	hW0n5TLr/S/+BbR3lkKYx+P1yFgqibAdjduYgv5YOhZy8AaC/G0qr6zIuncRTx0cOUvgwfa0Kz8
	UBQV180rbnKU2A5G8yGyfh8/80cbrq20fEbhOQkXysFRIyY4CVCCglXeuEDRMKx4o5vWDbwMPTb
	MrbYUim0NlqUn3pcFaV0pqPRsPpUkVsVreLLfuFuSUC4PVzl2cp+FVpDr3RFUERACo8jcs4CJJu
	4d9KyPxHjlE+AABJa4KTiXbrKceiYAXQ4jz+CE8HU83wAgN7WyisleQaBCpkSCFNi4y+TdgIWTW
	dXYcLw4xlPW+M6fl/C5BaY011VwZ12ubYaxn3F3z62zkK38uR3DGyCDBn40MLpE7q/lrvPsYlFw
	K+BXXUno1tQGEhY8efqOFw+lrCl7IEcS1J5TUBxVHty2sbDNi92KmjJu4XSNoIUWKpOWONE9Sra
	2S/7BmCAUGHSGZqKqTNsNnSQHvD8a5LC/aqgND7EkMDfdtPKqDDPGNGfmNxW1xhsm943vxE2fKg
	18QgihuIvyZEtvRiN
X-Received: by 2002:a05:7300:818d:b0:387:51ce:d2df with SMTP id 5a478bee46e88-38b278fefc4mr26915959eec.26.1798336891856;
        Sat, 26 Dec 2026 18:01:31 -0800 (PST)
Received: from Gris-Laptop (gia.grisge.info. [67.230.185.89])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm90969340eec.24.2026.12.26.18.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:01:31 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/5] ASoC: rt712-sdca: clear jack on card teardown
Date: Sun, 27 Dec 2026 10:01:02 +0800
Message-ID: <20261227020107.258375-4-cnfourt@gmail.com>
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

Clear the jack, cancel both delayed jack work items, disable the
hardware jack and button interrupts, and release stale HIDTX ownership
from the rt712-sdca `set_jack(NULL)` path, which card teardown invokes
before disconnecting the card. Call that path from the component
`.remove` callback as a fallback, serialize the `hs_jack` update against
the interrupt callback, check card instantiation in the button polling
work, and do not re-arm jack work once the jack is gone. Release any
stale HIDTX ownership on rebind as well.

Use `devm_mutex_init()` for the codec mutexes so they remain valid
until after the component `.remove` callback runs; the SoundWire
driver's `.remove` callback executes before the devm component release.

Fixes: 6c39710da75c ("ASoC: rt712-sdca: Add RT712 SDCA driver for Jack and Amp topology")
Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/codecs/rt712-sdca-sdw.c |  15 ++--
 sound/soc/codecs/rt712-sdca.c     | 111 ++++++++++++++++++++++--------
 2 files changed, 90 insertions(+), 36 deletions(-)

diff --git a/sound/soc/codecs/rt712-sdca-sdw.c b/sound/soc/codecs/rt712-sdca-sdw.c
index c0385644cd22..ce087a6ecfa4 100644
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
@@ -345,10 +345,17 @@ static int rt712_sdca_interrupt_callback(struct sdw_slave *slave,
 			"%s scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 			rt712->scp_sdca_stat1, rt712->scp_sdca_stat2);
 
-	if (status->sdca_cascade && !rt712->disable_irq)
+	if (status->sdca_cascade && READ_ONCE(rt712->hs_jack) &&
+	    !rt712->disable_irq)
 		mod_delayed_work(system_power_efficient_wq,
 			&rt712->jack_detect_work, msecs_to_jiffies(30));
 
+	if (!READ_ONCE(rt712->hs_jack)) {
+		rt712->jack_type = 0;
+		rt712->scp_sdca_stat1 = 0;
+		rt712->scp_sdca_stat2 = 0;
+	}
+
 	mutex_unlock(&rt712->disable_irq_lock);
 
 	return 0;
@@ -390,10 +397,6 @@ static void rt712_sdca_sdw_remove(struct sdw_slave *slave)
 	cancel_delayed_work_sync(&rt712->jack_btn_check_work);
 
 	pm_runtime_disable(&slave->dev);
-
-	mutex_destroy(&rt712->calibrate_mutex);
-	mutex_destroy(&rt712->disable_irq_lock);
-	mutex_destroy(&rt712->gc_lock);
 }
 
 static const struct sdw_device_id rt712_sdca_id[] = {
diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index d2ca67390b04..8e7cfde79e47 100644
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
 
@@ -511,20 +511,22 @@ static void rt712_sdca_jack_detect_handler(struct work_struct *work)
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
-
-		mod_delayed_work(system_power_efficient_wq,
-			&rt712->jack_btn_check_work, msecs_to_jiffies(200));
+		snd_soc_jack_report(hs_jack, rt712->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
+
+		if (READ_ONCE(rt712->hs_jack) && rt712->component->card &&
+		    rt712->component->card->instantiated)
+			mod_delayed_work(system_power_efficient_wq,
+				&rt712->jack_btn_check_work, msecs_to_jiffies(200));
 	}
 }
 
@@ -532,10 +534,17 @@ static void rt712_sdca_btn_check_handler(struct work_struct *work)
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
+	if (!rt712->component->card || !rt712->component->card->instantiated)
+		return;
+
 	ret = regmap_read(rt712->regmap,
 		SDW_SDCA_CTL(FUNC_NUM_JACK_CODEC, RT712_SDCA_ENT_GE49, RT712_SDCA_CTL_DETECTED_MODE, 0),
 		&det_mode);
@@ -598,20 +607,22 @@ static void rt712_sdca_btn_check_handler(struct work_struct *work)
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
-
-		mod_delayed_work(system_power_efficient_wq,
-			&rt712->jack_btn_check_work, msecs_to_jiffies(200));
+		snd_soc_jack_report(hs_jack, rt712->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
+
+		if (READ_ONCE(rt712->hs_jack) && rt712->component->card &&
+		    rt712->component->card->instantiated)
+			mod_delayed_work(system_power_efficient_wq,
+				&rt712->jack_btn_check_work, msecs_to_jiffies(200));
 	}
 
 	return;
@@ -624,7 +635,10 @@ static void rt712_sdca_jack_init(struct rt712_sdca_priv *rt712)
 {
 	guard(mutex)(&rt712->calibrate_mutex);
 
-	if (rt712->hs_jack) {
+	if (READ_ONCE(rt712->hs_jack)) {
+		/* Return any stale HIDTX ownership left while no card was bound. */
+		rt712_sdca_button_detect(rt712);
+
 		/* Enable HID1 event & set button RTC mode */
 		rt712_sdca_index_write(rt712, RT712_VENDOR_HDA_CTL,
 			RT712_UMP_HID_CTL5, 0xfff0);
@@ -667,6 +681,19 @@ static void rt712_sdca_jack_init(struct rt712_sdca_priv *rt712)
 		rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 			RT712_GE_RELATED_CTL1, 0x0c00, 0x0000);
 
+		/* disable SDCA jack and button interrupts */
+		sdw_update_no_pm(rt712->slave, SDW_SCP_SDCA_INTMASK1,
+			SDW_SCP_SDCA_INTMASK_SDCA_0, 0);
+		sdw_update_no_pm(rt712->slave, SDW_SCP_SDCA_INTMASK2,
+			SDW_SCP_SDCA_INTMASK_SDCA_8, 0);
+
+		rt712->jack_type = 0;
+		rt712->scp_sdca_stat1 = 0;
+		rt712->scp_sdca_stat2 = 0;
+
+		/* Return any pending HIDTX ownership to the device. */
+		rt712_sdca_button_detect(rt712);
+
 		dev_dbg(&rt712->slave->dev, "in %s disable\n", __func__);
 	}
 }
@@ -677,7 +704,12 @@ static int rt712_sdca_set_jack_detect(struct snd_soc_component *component,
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
@@ -701,6 +733,17 @@ static int rt712_sdca_set_jack_detect(struct snd_soc_component *component,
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
+	rt712_sdca_set_jack_detect(component, NULL, NULL);
+}
+
 /* For SDCA control DAC/ADC Gain */
 static int rt712_sdca_set_gain_put(struct snd_kcontrol *kcontrol,
 		struct snd_ctl_elem_value *ucontrol)
@@ -1623,6 +1666,7 @@ static int rt712_sdca_dmic_probe(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt712 = {
 	.probe = rt712_sdca_probe,
+	.remove = rt712_sdca_component_remove,
 	.controls = rt712_sdca_controls,
 	.num_controls = ARRAY_SIZE(rt712_sdca_controls),
 	.dapm_widgets = rt712_sdca_dapm_widgets,
@@ -1865,8 +1909,15 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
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
@@ -2133,7 +2184,7 @@ int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	 * if set_jack callback occurred early than io_init,
 	 * we set up the jack detection function now
 	 */
-	if (rt712->hs_jack && (!rt712->first_hw_init))
+	if (READ_ONCE(rt712->hs_jack) && !rt712->first_hw_init)
 		rt712_sdca_jack_init(rt712);
 
 	rt712_sdca_index_write(rt712, RT712_VENDOR_REG, RT712_SW_CONFIG1, 0x0001);
-- 
2.98.0

