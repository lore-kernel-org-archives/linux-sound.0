Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610312;
	b=V8HbN5OWQw6+YLvdniiuWSqGgOU4rXhaZmbXfmBhBgbCwgCqUOvXrid4B7gB1kZCi2U7
	 gXWJ9vP5vVbxfqRM+hOq7fDrWtrmbJZb0FlQfqt1Md+aHm83u9+3rYjn0nAMOhax/vPpT
	 pbPB0WmW7IvcpzV+GXRydozWfJT/IJVIeFa8deUFKnWLlZ96OWjedUSnqwamrU2JnLH5h
	 sT8LhM7N0TDd5UedtCM8JCgXFvJ7DFTltl2tMSRI4JnfeYo6KW846Cxcp2CYCC1/DKlrS
	 roE/8MKp+WwxqcNnBCAKmBvQI0m+lHizMBuNm0/4pQ3R1INbqfRPhCy73QeyKdCrWpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gO3xEDPdzknsQBREWVKvfQaamwoLuPjqSmaqK989TS0=;
	b=ojl7HM/K0e5XyBfIo9KqqxPlU7fW+cpkNe0f1b68EEvdrKGVqmUTwaWh71wO4w1stEAq
	 DmyL+RN7raizAuiQiJ4MM8YzsitivL6p35by6RV3POZ1dl+AXgkoztdNkY3T/2z+3QN/v
	 V9nyNu6UKzonk738lC3LL8aEAtMM9njOmDjy0MDLLXv27q1WeTIOh9lKKPKNh7kr68EMX
	 0aGXofINQ0LAeVx3c2V1s2hTcfflCj/ZW1OX5Z2jgcuty2sD119rGktp0Gst2TLXRcZNC
	 7h4qBRLhL2/hQj/dHPW3Grkp5nJmtwI7Bk+92G2vvRl4dKGadf1dhHUo9Qcs4qER9LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvHGr7uz;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D790E606A335
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 05:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D790E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvHGr7uz
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38abd922fc3so10821808eec.0
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 21:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798610311; x=1799215111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gO3xEDPdzknsQBREWVKvfQaamwoLuPjqSmaqK989TS0=;
        b=CvHGr7uz12snXrL8xMY0kkMirnrizN2ibfIZYV2SnaWKVgHg1HU5ss6gdR1Vb04U1A
         13C84s0jLFFM+o3nCLKjYpzttafZ3U/JxLUCXVVyXGTpHME9XDZrlEslsNo093D0xw0K
         2p+qOsZhJwXd6NAzFrrJXk8A3y3E6cs6QdLJke+aSxqpEXFYgcnf5Xtc64//UPsZiTSu
         Tbm7+CHR4TMEXJ6BtWGn7cWyjub/xYzTh8xbGiBtcy4YcJY3+coKNphUDIWBuea+4LfH
         sgjnjXbMw56JaPpV2/OXJp8MbGwnfv4FY71ZEQ14rVNv9CSIrUl4Y6DQ0emQYBDcDOVX
         WBkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798610311; x=1799215111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gO3xEDPdzknsQBREWVKvfQaamwoLuPjqSmaqK989TS0=;
        b=FX1edEbLcg/vCOtMvB3E7z1si3R32KNaVLq3897gKdJqDvdF7JAOUW8uRJ4h4ZP1bf
         zdRc53HekwUu11O38Hk9MeD/lkArk6RGzjWqqPwWv/QdX8DjkSH/KgAVJM+Tocza4TBH
         D/InQH4RZG6OHQQqoxv9PPknuezJOhu430t9Rg3WwRJnyRQumwHMGn70jWlkneufoF89
         pAeGFWmskk238D5MD80zd3i/XDJHHiW4RJsK07TTq9P77tqjhuzKC5qEqbhsfqPG+YWM
         4vnqkWr6mXtGAjZwv6plH2rXi9+cqs6GB+0tl1GF3EBo3WRNx2fFh8kXRCoPc6Km2YS9
         LrvQ==
X-Forwarded-Encrypted: i=1; AL+hErHGEtdUarW/F0TF2FTw0FqDcVlAvsoRmLueRPFz4hbr/WT3NZB4dIGuSH6pfmY/3bYowh9gx+b2X37n2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uERLDZ24PhoVGODX1WiJts3q876N4UMvpL2hmLf8KOWX+FfyGxd
	eSxU8Enu/iFzYzg5qlsox8i+Php1fnZ8ZeYhUvBMy3iqedSqSH5wsxGZ
X-Gm-Gg: AZFdTZcULgOfo4ejc7/7GmpFSR0N3GMho2c5vQEqTqOPy7Kd/WOcQRVHxNOkTqORf7o
	i1cse9DSW0DCLhFPPmjk2VNGCAiEcUEGUag68CcO7ZuQ70ln+dmOYzvPFfhrVtb/R+b/U7BFcMA
	2/n+0DQNDdocjdMd5OtKyhiOC9kmSCguQOp2mp7cJFcnuYQ7uqVGtcgANa+Q4dYr9L4xnBG9mvw
	lZFLRmO9vDbXltwUYbQKmulgwLuoT78lf5MuiZkow/iBPhotBTfXJbFvaMzxGXs0jxSSBezTR+j
	FALTN2Si6nNDCwrBALiSPGvR/49vD8qx040LH+xVjjFGLpTtDR9FLs37J0hl7An5/7ownyjuAHw
	2lCChc4F6v/LiFnNLzrIUdr6YeKTFF5V5x9wQ/NAGiILlZgJKxdOLYSkBTsjuPOTBB2h4zcaFSg
	4JK/j/UvJ3zYPIW+zmSDODXuToxZ8YrpwIHK8q+ykXqSIQleSsXGTKHUe1taP62nnie7JBP4QMN
	3QNPu0sb8VygWzdmDiLqj4pNqLM7LdaO99DEXeziXJHP+qVfYNrg/TaO3GqYBEI8eD2DVoTz9bT
	qLLVdW7wfkND7FXvpHkUiAUfzCpM9Y+TAM1t0u6JU3kqjiqGUWQEqWx6MKWPUe2PXVuo6mkXaOL
	bp3vJBN4R4Fi1etXjHNFeeS8SacnnJ8Xq+LY=
X-Received: by 2002:a05:7300:6ca8:b0:386:a816:ca16 with SMTP id 5a478bee46e88-38b278840cemr34617702eec.15.1798610310753;
        Tue, 29 Dec 2026 21:58:30 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm106907158c88.8.2026.12.29.21.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:58:30 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 5/5] ASoC: rt722-sdca: clear jack on card teardown
Date: Wed, 30 Dec 2026 13:57:58 +0800
Message-ID: <20261230055803.9701-6-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230055803.9701-5-cnfourt@gmail.com>
References: <20261230055803.9701-1-cnfourt@gmail.com>
 <20261230055803.9701-2-cnfourt@gmail.com>
 <20261230055803.9701-3-cnfourt@gmail.com>
 <20261230055803.9701-4-cnfourt@gmail.com>
 <20261230055803.9701-5-cnfourt@gmail.com>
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

Clear the jack, cancel both delayed jack work items, disable the
hardware jack and button interrupts, clear the GE trigger bit, and
release stale HIDTX ownership from the rt722-sdca `set_jack(NULL)` path,
which card teardown invokes before disconnecting the card. Call that
path from the component `.remove` callback as a fallback, serialize the
`hs_jack` update against the interrupt callback, jack init and work
handlers with disable_irq_lock, clear software jack state even if
runtime PM resume fails or an interrupt I/O error occurs, check card
instantiation in the button polling work, and do not re-arm jack work
once the jack is gone. Release any stale HIDTX ownership on rebind as
well.

Keep runtime PM enabled until after the devm component release so the
component `.remove` path can disable the hardware interrupts even if the
device is runtime-suspended, and serialize the `first_hw_init`
transition with jack teardown.

Use `devm_mutex_init()` for the codec mutexes so they remain valid
until after the component `.remove` callback runs; the SoundWire
driver's `.remove` callback executes before the devm component release.

Fixes: 7f5d6036ca00 ("ASoC: rt722-sdca: Add RT722 SDCA driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/codecs/rt722-sdca-sdw.c |  49 ++++-----
 sound/soc/codecs/rt722-sdca.c     | 158 +++++++++++++++++++++++-------
 sound/soc/codecs/rt722-sdca.h     |   8 ++
 3 files changed, 159 insertions(+), 56 deletions(-)

diff --git a/sound/soc/codecs/rt722-sdca-sdw.c b/sound/soc/codecs/rt722-sdca-sdw.c
index 5218025fb6ea..52683896cafc 100644
--- a/sound/soc/codecs/rt722-sdca-sdw.c
+++ b/sound/soc/codecs/rt722-sdca-sdw.c
@@ -259,17 +259,20 @@ static int rt722_sdca_update_status(struct sdw_slave *slave,
 		rt722->hw_init = false;
 
 	if (status == SDW_SLAVE_ATTACHED) {
-		if (rt722->hs_jack) {
-		/*
-		 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
-		 * if the device attached again, we will need to set the setting back.
-		 * It could avoid losing the jack detection interrupt.
-		 * This also could sync with the cache value as the rt722_sdca_jack_init set.
-		 */
-			sdw_write_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK1,
-				SDW_SCP_SDCA_INTMASK_SDCA_0);
-			sdw_write_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK2,
-				SDW_SCP_SDCA_INTMASK_SDCA_8);
+		scoped_guard(mutex, &rt722->disable_irq_lock) {
+			if (READ_ONCE(rt722->hs_jack)) {
+				/*
+				 * Due to the SCP_SDCA_INTMASK will be cleared by any
+				 * reset, and then if the device attached again, we will
+				 * need to set the setting back. It could avoid losing the
+				 * jack detection interrupt. This also could sync with the
+				 * cache value as the rt722_sdca_jack_init set.
+				 */
+				sdw_write_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK1,
+					SDW_SCP_SDCA_INTMASK_SDCA_0);
+				sdw_write_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK2,
+					SDW_SCP_SDCA_INTMASK_SDCA_8);
+			}
 		}
 	}
 
@@ -438,15 +441,21 @@ static int rt722_sdca_interrupt_callback(struct sdw_slave *slave,
 			"%s scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 			rt722->scp_sdca_stat1, rt722->scp_sdca_stat2);
 
-	if (status->sdca_cascade && !rt722->disable_irq)
+	if (status->sdca_cascade && READ_ONCE(rt722->hs_jack) &&
+	    !rt722->disable_irq)
 		mod_delayed_work(system_power_efficient_wq,
 			&rt722->jack_detect_work, msecs_to_jiffies(280));
 
+	if (!READ_ONCE(rt722->hs_jack))
+		rt722_sdca_clear_jack_state(rt722);
+
 	mutex_unlock(&rt722->disable_irq_lock);
 
 	return 0;
 
 io_error:
+	if (!READ_ONCE(rt722->hs_jack))
+		rt722_sdca_clear_jack_state(rt722);
 	mutex_unlock(&rt722->disable_irq_lock);
 	pr_err_ratelimited("IO error in %s, ret %d\n", __func__, ret);
 	return ret;
@@ -479,12 +488,6 @@ static void rt722_sdca_sdw_remove(struct sdw_slave *slave)
 
 	cancel_delayed_work_sync(&rt722->jack_detect_work);
 	cancel_delayed_work_sync(&rt722->jack_btn_check_work);
-
-	if (rt722->first_hw_init)
-		pm_runtime_disable(&slave->dev);
-
-	mutex_destroy(&rt722->calibrate_mutex);
-	mutex_destroy(&rt722->disable_irq_lock);
 }
 
 static const struct sdw_device_id rt722_sdca_id[] = {
@@ -552,10 +555,12 @@ static int rt722_sdca_dev_resume(struct device *dev)
 	if (!slave->unattach_request) {
 		scoped_guard(mutex, &rt722->disable_irq_lock) {
 			if (rt722->disable_irq) {
-				sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK1,
-						SDW_SCP_SDCA_INTMASK_SDCA_0);
-				sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK2,
-						SDW_SCP_SDCA_INTMASK_SDCA_8);
+				if (READ_ONCE(rt722->hs_jack)) {
+					sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK1,
+							SDW_SCP_SDCA_INTMASK_SDCA_0);
+					sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK2,
+							SDW_SCP_SDCA_INTMASK_SDCA_8);
+				}
 				rt722->disable_irq = false;
 			}
 		}
diff --git a/sound/soc/codecs/rt722-sdca.c b/sound/soc/codecs/rt722-sdca.c
index 40942779aadc..81931e9781e2 100644
--- a/sound/soc/codecs/rt722-sdca.c
+++ b/sound/soc/codecs/rt722-sdca.c
@@ -9,6 +9,7 @@
 #include <linux/cleanup.h>
 #include <linux/bitops.h>
 #include <linux/delay.h>
+#include <linux/device.h>
 #include <linux/dmi.h>
 #include <linux/firmware.h>
 #include <linux/init.h>
@@ -255,9 +256,13 @@ static void rt722_sdca_jack_detect_handler(struct work_struct *work)
 {
 	struct rt722_sdca_priv *rt722 =
 		container_of(work, struct rt722_sdca_priv, jack_detect_work.work);
+	struct snd_soc_jack *hs_jack;
 	int btn_type = 0, ret;
 
-	if (!rt722->hs_jack)
+	guard(mutex)(&rt722->disable_irq_lock);
+
+	hs_jack = READ_ONCE(rt722->hs_jack);
+	if (!hs_jack)
 		return;
 
 	if (!rt722->component->card || !rt722->component->card->instantiated)
@@ -281,7 +286,7 @@ static void rt722_sdca_jack_detect_handler(struct work_struct *work)
 			mask |= SND_JACK_BTN_0 | SND_JACK_BTN_1 |
 				SND_JACK_BTN_2 | SND_JACK_BTN_3;
 
-		snd_soc_jack_report(rt722->hs_jack, rt722->jack_type, mask);
+		snd_soc_jack_report(hs_jack, rt722->jack_type, mask);
 		return;
 	}
 
@@ -296,20 +301,22 @@ static void rt722_sdca_jack_detect_handler(struct work_struct *work)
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
-
-		mod_delayed_work(system_power_efficient_wq,
-			&rt722->jack_btn_check_work, msecs_to_jiffies(200));
+		snd_soc_jack_report(hs_jack, rt722->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
+
+		if (READ_ONCE(rt722->hs_jack) && rt722->component->card &&
+		    rt722->component->card->instantiated)
+			mod_delayed_work(system_power_efficient_wq,
+				&rt722->jack_btn_check_work, msecs_to_jiffies(200));
 	}
 }
 
@@ -317,10 +324,20 @@ static void rt722_sdca_btn_check_handler(struct work_struct *work)
 {
 	struct rt722_sdca_priv *rt722 =
 		container_of(work, struct rt722_sdca_priv, jack_btn_check_work.work);
+	struct snd_soc_jack *hs_jack;
 	int btn_type = 0, ret, idx;
 	unsigned int det_mode, offset, val;
 	unsigned char buf[3];
 
+	guard(mutex)(&rt722->disable_irq_lock);
+
+	hs_jack = READ_ONCE(rt722->hs_jack);
+	if (!hs_jack)
+		return;
+
+	if (!rt722->component->card || !rt722->component->card->instantiated)
+		return;
+
 	ret = regmap_read(rt722->regmap,
 		SDW_SDCA_CTL(FUNC_NUM_JACK_CODEC, RT722_SDCA_ENT_GE49,
 			RT722_SDCA_CTL_DETECTED_MODE, 0), &det_mode);
@@ -350,20 +367,22 @@ static void rt722_sdca_btn_check_handler(struct work_struct *work)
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
-
-		mod_delayed_work(system_power_efficient_wq,
-			&rt722->jack_btn_check_work, msecs_to_jiffies(200));
+		snd_soc_jack_report(hs_jack, rt722->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
+
+		if (READ_ONCE(rt722->hs_jack) && rt722->component->card &&
+		    rt722->component->card->instantiated)
+			mod_delayed_work(system_power_efficient_wq,
+				&rt722->jack_btn_check_work, msecs_to_jiffies(200));
 	}
 
 	return;
@@ -375,7 +394,12 @@ static void rt722_sdca_btn_check_handler(struct work_struct *work)
 static void rt722_sdca_jack_init(struct rt722_sdca_priv *rt722)
 {
 	guard(mutex)(&rt722->calibrate_mutex);
-	if (rt722->hs_jack) {
+	guard(mutex)(&rt722->disable_irq_lock);
+
+	if (READ_ONCE(rt722->hs_jack)) {
+		/* Return any stale HIDTX ownership left while no card was bound. */
+		rt722_sdca_button_detect(rt722);
+
 		/* set SCP_SDCA_IntMask1[0]=1 */
 		sdw_write_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK1,
 			SDW_SCP_SDCA_INTMASK_SDCA_0);
@@ -396,6 +420,21 @@ static void rt722_sdca_jack_init(struct rt722_sdca_priv *rt722)
 		/* trigger GE interrupt */
 		rt722_sdca_index_update_bits(rt722, RT722_VENDOR_HDA_CTL,
 			RT722_GE_RELATED_CTL2, 0x4000, 0x4000);
+	} else {
+		/* disable SDCA jack and button interrupts */
+		sdw_update_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK1,
+			SDW_SCP_SDCA_INTMASK_SDCA_0, 0);
+		sdw_update_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK2,
+			SDW_SCP_SDCA_INTMASK_SDCA_8, 0);
+		rt722_sdca_index_update_bits(rt722, RT722_VENDOR_HDA_CTL,
+			RT722_GE_RELATED_CTL2, 0x4000, 0x0000);
+
+		rt722_sdca_clear_jack_state(rt722);
+
+		/* Return any pending HIDTX ownership to the device. */
+		rt722_sdca_button_detect(rt722);
+
+		dev_dbg(&rt722->slave->dev, "in %s disable\n", __func__);
 	}
 }
 
@@ -405,7 +444,21 @@ static int rt722_sdca_set_jack_detect(struct snd_soc_component *component,
 	struct rt722_sdca_priv *rt722 = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	rt722->hs_jack = hs_jack;
+	scoped_guard(mutex, &rt722->disable_irq_lock) {
+		WRITE_ONCE(rt722->hs_jack, hs_jack);
+		if (!hs_jack)
+			rt722_sdca_clear_jack_state(rt722);
+	}
+	if (!hs_jack) {
+		cancel_delayed_work_sync(&rt722->jack_detect_work);
+		cancel_delayed_work_sync(&rt722->jack_btn_check_work);
+		scoped_guard(mutex, &rt722->disable_irq_lock)
+			rt722_sdca_clear_jack_state(rt722);
+	}
+
+	scoped_guard(mutex, &rt722->disable_irq_lock)
+		if (!rt722->first_hw_init)
+			return 0;
 
 	ret = pm_runtime_resume_and_get(component->dev);
 	if (ret < 0) {
@@ -425,6 +478,17 @@ static int rt722_sdca_set_jack_detect(struct snd_soc_component *component,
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
+	rt722_sdca_set_jack_detect(component, NULL, NULL);
+}
+
 static int rt722_cae_load(struct rt722_sdca_priv *rt722)
 {
 	struct device *dev = &rt722->slave->dev;
@@ -1500,6 +1564,7 @@ static int rt722_sdca_probe(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt722 = {
 	.probe = rt722_sdca_probe,
+	.remove = rt722_sdca_component_remove,
 	.controls = rt722_sdca_controls,
 	.num_controls = ARRAY_SIZE(rt722_sdca_controls),
 	.dapm_widgets = rt722_sdca_dapm_widgets,
@@ -1508,6 +1573,7 @@ static const struct snd_soc_component_driver soc_sdca_dev_rt722 = {
 	.num_dapm_routes = ARRAY_SIZE(rt722_sdca_audio_map),
 	.set_jack = rt722_sdca_set_jack_detect,
 	.endianness = 1,
+	.jack_cleanup_on_unbind = 1,
 };
 
 static int rt722_sdca_set_sdw_stream(struct snd_soc_dai *dai, void *sdw_stream,
@@ -1700,10 +1766,19 @@ static struct snd_soc_dai_driver rt722_sdca_dai[] = {
 	}
 };
 
+static void rt722_sdca_disable_runtime_pm(void *data)
+{
+	struct rt722_sdca_priv *rt722 = data;
+
+	if (rt722->pm_runtime_enabled)
+		pm_runtime_disable(&rt722->slave->dev);
+}
+
 int rt722_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave *slave)
 {
 	const struct dmi_system_id *dmi_id;
 	struct rt722_sdca_priv *rt722;
+	int ret;
 
 	rt722 = devm_kzalloc_obj(dev, *rt722);
 	if (!rt722)
@@ -1715,8 +1790,12 @@ int rt722_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 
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
@@ -1748,6 +1827,10 @@ int rt722_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 	else
 		rt722->amp_pde = RT722_SDCA_ENT_PDE23;
 
+	ret = devm_add_action_or_reset(dev, rt722_sdca_disable_runtime_pm, rt722);
+	if (ret)
+		return ret;
+
 	return devm_snd_soc_register_component(dev,
 			&soc_sdca_dev_rt722, rt722_sdca_dai, ARRAY_SIZE(rt722_sdca_dai));
 }
@@ -1978,6 +2061,8 @@ static void rt722_sdca_reset(struct rt722_sdca_priv *rt722)
 int rt722_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 {
 	struct rt722_sdca_priv *rt722 = dev_get_drvdata(dev);
+	bool first_hw_init = rt722->first_hw_init;
+	bool init_jack;
 	unsigned int val;
 
 	rt722->disable_irq = false;
@@ -1986,7 +2071,7 @@ int rt722_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 		return 0;
 
 	regcache_cache_only(rt722->regmap, false);
-	if (rt722->first_hw_init) {
+	if (first_hw_init) {
 		regcache_cache_bypass(rt722->regmap, true);
 	} else {
 		/*
@@ -2004,6 +2089,7 @@ int rt722_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 		pm_runtime_mark_last_busy(&slave->dev);
 
 		pm_runtime_enable(&slave->dev);
+		rt722->pm_runtime_enabled = true;
 	}
 
 	pm_runtime_get_noresume(&slave->dev);
@@ -2012,21 +2098,25 @@ int rt722_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	rt722->hw_vid = (val & 0x0f00) >> 8;
 	dev_dbg(&slave->dev, "%s hw_vid=0x%x\n", __func__, rt722->hw_vid);
 
-	if (!rt722->first_hw_init)
+	if (!first_hw_init)
 		rt722_sdca_reset(rt722);
 
 	rt722_sdca_dmic_preset(rt722);
 	rt722_sdca_amp_preset(rt722);
 	rt722_sdca_jack_preset(rt722);
 
-	if (rt722->hs_jack && (!rt722->first_hw_init))
+	scoped_guard(mutex, &rt722->disable_irq_lock) {
+		rt722->first_hw_init = true;
+		init_jack = READ_ONCE(rt722->hs_jack);
+	}
+
+	if (init_jack)
 		rt722_sdca_jack_init(rt722);
 
-	if (rt722->first_hw_init) {
+	if (first_hw_init) {
 		regcache_cache_bypass(rt722->regmap, false);
 		regcache_mark_dirty(rt722->regmap);
-	} else
-		rt722->first_hw_init = true;
+	}
 
 	/* Mark Slave initialization complete */
 	rt722->hw_init = true;
diff --git a/sound/soc/codecs/rt722-sdca.h b/sound/soc/codecs/rt722-sdca.h
index d59bdb4e1a5e..c510e740416c 100644
--- a/sound/soc/codecs/rt722-sdca.h
+++ b/sound/soc/codecs/rt722-sdca.h
@@ -22,6 +22,7 @@ struct  rt722_sdca_priv {
 	struct sdw_bus_params params;
 	bool hw_init;
 	bool first_hw_init;
+	bool pm_runtime_enabled;
 	struct mutex calibrate_mutex;
 	struct mutex disable_irq_lock;
 	bool disable_irq;
@@ -56,6 +57,13 @@ struct rt722_sdca_dmic_kctrl_priv {
 	unsigned int invert;
 };
 
+static inline void rt722_sdca_clear_jack_state(struct rt722_sdca_priv *rt722)
+{
+	rt722->jack_type = 0;
+	rt722->scp_sdca_stat1 = 0;
+	rt722->scp_sdca_stat2 = 0;
+}
+
 /* NID */
 #define RT722_VENDOR_REG			0x20
 #define RT722_VENDOR_EQ_CAE			0x53
-- 
2.98.0

