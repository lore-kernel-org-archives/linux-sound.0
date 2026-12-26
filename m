Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322067;
	b=ST6Tsh2cAmgvAY+hqshOVn/xGoFdki2/OjwdKNZa89xCJbduiJxnRVW40LWs76rtiRa8
	 W5ieA3r9MheLWb22JVYGjl5XzWmUsgZMfUmz3lo/Gqb0Cc/sCMARY7p/T+nAO9xzE0+vM
	 WWXoG+hP1MFv7Byq4UFJqW71Vzi3TpQ7dwEay7dCOAqRIBHmAhb6W3YQ9b6Nly/GsxCBg
	 LZGuu7UybvNqQd0pe4wnO7xaJOJIiHD1vhtNrdRM5WvlVTmwrWGplqa0mdpvpW6AHaNnr
	 5UnDo6qWQ7yJW0IVd/sFKLzzF1B8yJ1A14AZaLxAw/fu7oaJ3LM71pN0HBaqrZ3EKjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ejjmMfUG78WcNToIhu9/PkhpXSLRmk1n4RzVvUwwecA=;
	b=aoPOjzJGLKz7sXgS0tMKDzNdp8bjnYlZTp7QvBFX65uSSr50R7n1TxPAk8idrahp3GzX
	 YKJ/ZIh8GbAfdiW8fxWwNAlJo92t40D9ZCC2J5ArzpuFbtRNBOpmwx4ay/kGon67OpK3k
	 6G1ZFvglHQxpPj6jeJ7lQ8JK7Xawsho0uoWbfeDKlkqD23kc244TJUwrRqmKqMq2q7OKt
	 r24nIRNNBq9y7ppvDXnSh30csXvVDrFJv6dRdUr7FrDNoMuTdpRSwVzMUtUwAdadzf7IP
	 23cJHnRR2b4tu/2JgJAR070VeJiB81vsLEPlb3t/sy9IV9PDkmuVsfi6u0E770agbTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFcH64FT;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C30D606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 21:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C30D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFcH64FT
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so35937735e9.2
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 13:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322065; x=1798926865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ejjmMfUG78WcNToIhu9/PkhpXSLRmk1n4RzVvUwwecA=;
        b=ZFcH64FTumAGQLPWrn+eJESDfpKEAYLt/gMMfMtOV/hPv2C20pi4H37s/ji1HITatF
         +HmoB0H8lEiqdAy9AAtScqg2yC4XYUgXtPe3qKJF0ErvPRANG7td94Z7vcywxX3meX9+
         Xfp5CiKdfQv4amEAwGkIA7y5VsIEWZZna2dz+KxOesobHX+ul8VssGOLMjgO95MR0tY4
         qJ9vs1Zim4PIuQuVTkHZgXv3l3TWkEUS17b6HPBEM8xLjGvSFhfG10uOv+GR3KVeBR2I
         LReDFJTi8bXvUxq/ZOO88IAHab6O4ziYYGIXlhGaslpHR0j8ZKq1aVRoeK40NzpDbmLR
         DaWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322065; x=1798926865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ejjmMfUG78WcNToIhu9/PkhpXSLRmk1n4RzVvUwwecA=;
        b=NDOs9Eas0S0FZENiyCoaN9tqhPIwOgjwrzBQIBsiM3NHbIpZ8t2P10lT7TASiVxWTS
         aExyTTF7MYCHNydEEAnpEBczrvwtDlNbEA/mQohYWzzts4AYWE1jRnXWGV1aZR091Ytf
         Dr45BwJnrNCpDuAsZr5nalS/3lr11fH8OIlDmBpmgTuw4MrtAACFP6POwzJ5AMGBI5nz
         fraSbpD6/rThsWZZ1KA4GkLHK2QOSacgtbNL/CSM5KwzrlO+ePULTiQd6dNomoeGYXdN
         48eAYkuJOYRqMQZHhKo1kRWN4HgOB8eWwHq/CyMKMVzez0+kNnX8m7rf4MduKF0fQfzC
         f0rg==
X-Forwarded-Encrypted: i=1; AL+hErHXguqZGlcM/HklC79bwDmsOe8/sKHu5PdciAnuSI2yaiLHs+4jZVrEnjHT4ap9PJrYsd9suJ4tjIDDWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2jEvBZgkAHs0mzEIu3upNVJ9i+76Pl8nqIhWVR2wuzA3TPtgB
	Bc4bgrVsuqD7xtKAmKIYdOiWpNXAojAPV6X4iUv8M7UnI5xbyphHHw2I
X-Gm-Gg: AZFdTZe6X19GInjKN1mfxsJ4QYjmHnAx25HPLNTeR/2uVWB0qJZ21iYzrJXvOVaV+f9
	fqVmo3oewn8J0hoSczNRoDVEePKiMLvtFVO6U9W9zpozTr4fHt25mkt5MGpT+xK3ISUhTKysZqx
	t8hpXD1NFZLPtZs6kOQgCGuu39mXOl/VTP/aIjIFk0nrMzmjmbc41VtX/v3yrG4wVlnLjJArov2
	UPwfKBpsYFzB8VZ/IIRlOJSZPzowBHrpnfv3MSGJxXzddF6/PEOd+r5jSg0pTvf2d56xTdBAKPN
	6foRPWO5vob1CRVrDu2+jkml7/6//11qE0tuSFTPfNUrpgUMW2wK9x9XOdTc4YPqRFYNiwTMEf7
	/TQaJxwXoG/+8IqWweDkKZq/jiFnFV64dXThCcuWomkJwEaKgI0lIhJK1aPaRUGOstCkR8Ndq0R
	/qIdVoIy7FF1IvoRdZXhiphB5AHKXsX8uiM64ePL5wx00aXUvhUupdAfuCneZM7CbTRXzJjZrD4
	9L3Gu0kr2Wo8XbpHh+KYn6QhovJX43W4IP3OEh82uvGyzEEurjGJtNudshyn+/b+vOt1YgpbzG1
	Oh4DyWfHEIe7quQyYkoqgJg/19usf349QRZea9jMgspnhIg7IO5gudD0lGA1/vWu4TbGlyQCSYj
	X6sR3+vQVcYmynSJt0lSoWSi29OYICpP+cXs=
X-Received: by 2002:a05:600c:4e4b:b0:4bd:bf11:c3cf with SMTP id 5b1f17b1804b1-4bdcf8a0e7dmr246883225e9.16.1798322064639;
        Sat, 26 Dec 2026 13:54:24 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm46787370f8f.21.2026.12.26.13.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:54:24 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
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
Subject: [PATCH v20 04/12] ASoC: ts3a227e: Recover jack state after failed register reads
Date: Sat, 26 Dec 2026 22:53:56 +0100
Message-ID: <20261226215405.1641970-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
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

Both interrupt latches are read-to-clear. If an I2C transaction fails
after acknowledging an event, another IRQ may never arrive. Sample
the accessory when the card is ready and retry failed transactions
with bounded backoff. On the final attempt, check live accessory
status even if the key latch failed after a successful interrupt
read. Discard uncertain keys and reconcile stale reports without
restarting the retry budget for an unchanged jack.

Keep the retry count saturated at the final backoff. Distinguish a
reserved sample from a queued timer so a new IRQ cannot postpone it.

Release held buttons on errors and suspend. Drain stale key events
before enabling detection. Report the microphone before arming keys
so the machine driver can supply bias. Preserve a pending report if
key disable fails, but discard it on a new event or PM restart.

Serialize IRQ, recovery and jack changes. Use detector callbacks to
wait for card bind and D0 instead of polling. Retry key disable
synchronously on suspend and resume recovery if suspend is aborted.

Sashiko identified the missed final key-latch error. OpenAI Codex
assisted with implementation, regression tests and this message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Fixes: 8e3e36e87c9e ("ASoC: ts3a227e: Check and report jack status at probe")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 640 +++++++++++++++++++++++++++++++-----
 1 file changed, 562 insertions(+), 78 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index dfd16ac19469fc1347ad82ab8495b5bd382672a0..943270ebb871c4375aac8c664a35089adb3ed3da 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -5,12 +5,16 @@
  * Copyright (C) 2014 Google, Inc.
  */
 
+#include <linux/devm-helpers.h>
+#include <linux/delay.h>
 #include <linux/i2c.h>
 #include <linux/init.h>
 #include <linux/input.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/regmap.h>
 #include <linux/acpi.h>
+#include <linux/workqueue.h>
 
 #include <sound/core.h>
 #include <sound/jack.h>
@@ -24,6 +28,28 @@ struct ts3a227e {
 	struct snd_soc_jack *jack;
 	bool plugged;
 	bool mic_present;
+	struct mutex lock; /* Serializes IRQ, work, PM and jack registration. */
+	enum {
+		TS3A227E_IDLE,
+		TS3A227E_WAIT_CARD,
+		TS3A227E_ARMED,
+		TS3A227E_RETRY,
+	} phase;
+	unsigned int retries;
+	bool suspended;
+	struct snd_soc_jack_detector detector;
+	/* A dequeued worker may still be waiting for the lock. */
+	enum {
+		TS3A227E_RETRY_NONE,
+		TS3A227E_RETRY_RESERVED,
+		TS3A227E_RETRY_QUEUED,
+	} retry;
+	/* plugged and mic_present hold the sample awaiting key disable. */
+	bool pending_report;
+	bool resampled;
+	int reported;
+	bool online;
+	struct delayed_work key_work;
 	unsigned int buttons_held;
 	int irq;
 };
@@ -36,13 +62,12 @@ static const int ts3a227e_buttons[] = {
 	SND_JACK_BTN_3,
 };
 
+#define TS3A227E_MAX_RETRIES 3
 #define TS3A227E_NUM_BUTTONS 4
-#define TS3A227E_JACK_MASK (SND_JACK_HEADPHONE | \
-			    SND_JACK_MICROPHONE | \
-			    SND_JACK_BTN_0 | \
-			    SND_JACK_BTN_1 | \
-			    SND_JACK_BTN_2 | \
-			    SND_JACK_BTN_3)
+#define TS3A227E_BUTTON_MASK (SND_JACK_BTN_0 | SND_JACK_BTN_1 | \
+			      SND_JACK_BTN_2 | SND_JACK_BTN_3)
+#define TS3A227E_JACK_MASK (SND_JACK_HEADPHONE | SND_JACK_MICROPHONE | \
+			    TS3A227E_BUTTON_MASK)
 
 /* TS3A227E registers */
 #define TS3A227E_REG_DEVICE_ID		0x00
@@ -150,14 +175,80 @@ static bool ts3a227e_volatile_reg(struct device *dev, unsigned int reg)
 	}
 }
 
-static void ts3a227e_jack_report(struct ts3a227e *ts3a227e)
+/* Only retry non-destructive reads after acknowledging a jack interrupt. */
+static int ts3a227e_read_state(struct ts3a227e *ts, unsigned int reg,
+			       unsigned int *val)
 {
-	unsigned int i;
-	int report = 0;
+	int ret;
+
+	ret = regmap_read(ts->regmap, reg, val);
+	if (ret)
+		ret = regmap_read(ts->regmap, reg, val);
+
+	return ret;
+}
+
+/* Serialize jack reports, PM and all switch transactions with ts->lock. */
+static void ts3a227e_queue(struct ts3a227e *ts, unsigned int delay_ms)
+{
+	if (ts->phase == TS3A227E_RETRY)
+		ts->retry = TS3A227E_RETRY_QUEUED;
+	else if (ts->retries == TS3A227E_MAX_RETRIES && ts->retry != TS3A227E_RETRY_NONE)
+		/* Settling can replace a timer without spending its last sample. */
+		ts->retry = TS3A227E_RETRY_RESERVED;
+	else
+		ts->retry = TS3A227E_RETRY_NONE;
+
+	mod_delayed_work(system_freezable_wq, &ts->key_work,
+			 msecs_to_jiffies(delay_ms) + 1);
+}
+
+static int ts3a227e_disable_keys(struct ts3a227e *ts)
+{
+	ts->phase = TS3A227E_IDLE;
+	return regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2, KP_ENABLE, 0);
+}
 
-	if (!ts3a227e->jack)
+static bool ts3a227e_card_ready(struct ts3a227e *ts)
+{
+	struct snd_soc_card *card = ts->jack->card;
+
+	return snd_soc_card_is_bound(card) &&
+	       snd_power_get_state(card->snd_card) == SNDRV_CTL_POWER_D0;
+}
+
+static void ts3a227e_release_buttons(struct ts3a227e *ts)
+{
+	/* A release sampled just as the card left D0 may not have reached ALSA. */
+	ts->buttons_held = 0;
+	if (ts->reported == -1 || !(ts->reported & TS3A227E_BUTTON_MASK))
 		return;
 
+	ts->reported &= ~TS3A227E_BUTTON_MASK;
+	snd_soc_jack_release_buttons(ts->jack, TS3A227E_BUTTON_MASK);
+}
+
+static void ts3a227e_wait_card(struct ts3a227e *ts)
+{
+	ts3a227e_release_buttons(ts);
+	ts->pending_report = false;
+	ts->phase = TS3A227E_WAIT_CARD;
+	/* Card bind and D0 completion schedule the next sample. */
+}
+
+static void ts3a227e_reset_retries(struct ts3a227e *ts)
+{
+	if (ts->retry == TS3A227E_RETRY_RESERVED)
+		ts->retry = TS3A227E_RETRY_NONE;
+	ts->retries = 0;
+	ts->resampled = false;
+}
+
+static bool ts3a227e_jack_report(struct ts3a227e *ts3a227e)
+{
+	unsigned int i;
+	int report = 0;
+
 	if (ts3a227e->plugged)
 		report = SND_JACK_HEADPHONE;
 	if (ts3a227e->mic_present)
@@ -166,67 +257,448 @@ static void ts3a227e_jack_report(struct ts3a227e *ts3a227e)
 		if (ts3a227e->buttons_held & (1 << i))
 			report |= ts3a227e_buttons[i];
 	}
-	snd_soc_jack_report(ts3a227e->jack, report, TS3A227E_JACK_MASK);
+	if (report == ts3a227e->reported)
+		return true;
+
+	if (!snd_soc_jack_report_if_active(ts3a227e->jack, report, TS3A227E_JACK_MASK)) {
+		/* The read succeeded but the card left D0 before the report. */
+		ts3a227e_reset_retries(ts3a227e);
+		ts3a227e_wait_card(ts3a227e);
+		return false;
+	}
+
+	ts3a227e->reported = report;
+	return true;
+}
+
+/*
+ * Allow one last sample after a destructive read or a settling failure.
+ * An IRQ is a new external event and can reserve its own sample. Neither
+ * path restarts the backoff or postpones an already queued retry.
+ */
+static void ts3a227e_reserve_retry(struct ts3a227e *ts, bool irq)
+{
+	if (ts->retries < TS3A227E_MAX_RETRIES || ts->retry != TS3A227E_RETRY_NONE)
+		return;
+	if (!irq && ts->resampled)
+		return;
+
+	ts->retry = TS3A227E_RETRY_RESERVED;
+	if (!irq)
+		ts->resampled = true;
+}
+
+static void ts3a227e_done(struct ts3a227e *ts)
+{
+	cancel_delayed_work(&ts->key_work);
+	ts->retry = TS3A227E_RETRY_NONE;
+	ts3a227e_reset_retries(ts);
+}
+
+/* No subsequent interrupt is guaranteed after a read-to-clear access. */
+static void ts3a227e_recover(struct ts3a227e *ts, int err)
+{
+	dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
+	if (!ts->jack || !ts->online || ts->suspended)
+		return;
+
+	ts3a227e_release_buttons(ts);
+	ts->phase = TS3A227E_RETRY;
+	if (ts->retry == TS3A227E_RETRY_QUEUED)
+		return;
+	if (ts->retries < TS3A227E_MAX_RETRIES) {
+		ts3a227e_queue(ts, 20 << ts->retries);
+		return;
+	}
+	if (ts->retry == TS3A227E_RETRY_RESERVED) {
+		ts3a227e_queue(ts, 20 << (TS3A227E_MAX_RETRIES - 1));
+		return;
+	}
+
+	/* Preserve bias while retrying, even on the first sample after wake. */
+	if (ts->pending_report) {
+		ts->pending_report = false;
+		ts3a227e_jack_report(ts);
+	}
 }
 
-static void ts3a227e_new_jack_state(struct ts3a227e *ts3a227e, unsigned acc_reg)
+static int ts3a227e_enable_keys(struct ts3a227e *ts)
 {
-	bool plugged, mic_present;
+	unsigned int events;
+	int ret;
+
+	/* Jack notification and bias checks may sleep across a swap. */
+	ret = regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
+	if (ret) {
+		ts3a227e_reserve_retry(ts, false);
+		return ret;
+	}
+	if (events & (INS_REM_EVENT | DETECTION_COMPLETE_EVENT))
+		goto resample;
+
+	/* Discard a press whose release could be lost while keys were off. */
+	ret = regmap_read(ts->regmap, TS3A227E_REG_KP_INTERRUPT, &events);
+	if (ret) {
+		ts3a227e_reserve_retry(ts, false);
+		return ret;
+	}
 
-	plugged = !!(acc_reg & JACK_INSERTED);
-	mic_present = plugged && !!(acc_reg & EITHER_MIC_MASK);
+	ret = regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
+				 KP_ENABLE, KP_ENABLE);
+	if (ret)
+		return ret;
 
-	ts3a227e->plugged = plugged;
+	/* A replacement may have arrived after we sampled the accessory. */
+	ret = regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
+	if (ret || (events & (INS_REM_EVENT | DETECTION_COMPLETE_EVENT))) {
+		int disable = ts3a227e_disable_keys(ts);
 
-	if (mic_present != ts3a227e->mic_present) {
-		ts3a227e->mic_present = mic_present;
-		ts3a227e->buttons_held = 0;
-		if (mic_present) {
-			/* Enable key press detection. */
-			regmap_update_bits(ts3a227e->regmap,
-					   TS3A227E_REG_SETTING_2,
-					   KP_ENABLE, KP_ENABLE);
+		if (ret) {
+			ts3a227e_reserve_retry(ts, false);
+			return ret;
 		}
+		ts3a227e_reset_retries(ts);
+		if (disable)
+			return disable;
+		goto resample;
+	}
+
+	ts->phase = TS3A227E_ARMED;
+	ts3a227e_done(ts);
+	return 0;
+
+resample:
+	ts3a227e_reset_retries(ts);
+	ts->phase = TS3A227E_WAIT_CARD;
+	ts3a227e_queue(ts, 0);
+	return 0;
+}
+
+/* A positive result means the latched keys belong to this accessory. */
+static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
+{
+	bool plugged = acc & JACK_INSERTED;
+	bool mic = plugged && (acc & EITHER_MIC_MASK);
+	int ret;
+
+	if (mic && ts->mic_present && ts->phase == TS3A227E_ARMED)
+		return 1;
+
+	ret = ts3a227e_disable_keys(ts);
+
+	/* Run bias notifiers even if the subsequent key enable fails. */
+	ts->plugged = plugged;
+	ts->mic_present = mic;
+	ts->buttons_held = 0;
+	ts->pending_report = !!ret;
+	if (ret)
+		return ret;
+	if (!ts3a227e_jack_report(ts))
+		return 0;
+	if (!mic) {
+		ts3a227e_done(ts);
+		return 0;
+	}
+
+	return ts3a227e_enable_keys(ts);
+}
+
+/* Both latches are read-to-clear. Never replay a partial key sample. */
+static int ts3a227e_read_latches(struct ts3a227e *ts, bool *changed, unsigned int *keys)
+{
+	unsigned int events;
+	int ret;
+
+	ret = regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
+	if (ret)
+		return ret;
+
+	*changed = events & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT);
+	if (*changed) {
+		ts->pending_report = false;
+		ts3a227e_reset_retries(ts);
 	}
+
+	return regmap_read(ts->regmap, TS3A227E_REG_KP_INTERRUPT, keys);
+}
+
+/* A same-type replacement clears key detection without changing the report. */
+static void ts3a227e_check_replacement(struct ts3a227e *ts)
+{
+	unsigned int setting;
+
+	if (ts->resampled || ts->phase != TS3A227E_RETRY)
+		return;
+
+	if (!ts3a227e_read_state(ts, TS3A227E_REG_SETTING_2, &setting) &&
+	    !(setting & KP_ENABLE))
+		ts3a227e_reserve_retry(ts, false);
+}
+
+/* Reconcile a final failed latch read with a non-destructive sample. */
+static bool ts3a227e_reconcile(struct ts3a227e *ts, unsigned int acc)
+{
+	bool plugged = acc & JACK_INSERTED;
+	bool mic = plugged && (acc & EITHER_MIC_MASK);
+	int report = plugged ? SND_JACK_HEADPHONE : 0;
+
+	if (plugged != ts->plugged || mic != ts->mic_present) {
+		ts3a227e_reset_retries(ts);
+		return true;
+	}
+
+	if (mic)
+		report |= SND_JACK_MICROPHONE;
+	if (ts->reported != report && !ts->pending_report) {
+		if (mic)
+			ts3a227e_reserve_retry(ts, false);
+		return true;
+	}
+
+	if (mic)
+		ts3a227e_check_replacement(ts);
+	return false;
+}
+
+static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled)
+{
+	unsigned int keys, acc, i;
+	bool changed = false;
+	int latch_err;
+	int ret;
+
+	/* Do not poll read-to-clear latches while waiting for the card. */
+	if (work && !ts3a227e_card_ready(ts))
+		goto wait_card;
+
+	/*
+	 * Leave the counter untouched in D3. The first D0 sample starts
+	 * a new recovery window even if suspend was aborted before PM
+	 * could restart this switch.
+	 */
+	if (work && ts->phase == TS3A227E_WAIT_CARD)
+		ts3a227e_reset_retries(ts);
+
+	if (work && ts->phase == TS3A227E_RETRY && ts->retries < TS3A227E_MAX_RETRIES)
+		ts->retries++;
+
+	latch_err = ts3a227e_read_latches(ts, &changed, &keys);
+	if (latch_err) {
+		*handled = changed;
+		if (!work || ts->retries != TS3A227E_MAX_RETRIES ||
+		    ts->retry == TS3A227E_RETRY_RESERVED)
+			return latch_err;
+
+		/* Either read may have failed after acknowledging an event. */
+		changed = true;
+		keys = 0;
+		goto sample;
+	}
+
+	*handled = true;
+	if (!ts->online || !ts->jack)
+		return 0;
+
+	if (!ts3a227e_card_ready(ts)) {
+		/* Both latches were read. Give the D0 resample a fresh budget. */
+		ts3a227e_reset_retries(ts);
+		goto wait_card;
+	}
+
+sample:
+	if (work || changed || ts->phase == TS3A227E_RETRY ||
+	    ts->phase == TS3A227E_WAIT_CARD) {
+		ret = ts3a227e_read_state(ts, TS3A227E_REG_ACCESSORY_STATUS, &acc);
+		if (!ret && latch_err && !ts3a227e_reconcile(ts, acc))
+			return latch_err;
+		if (ret)
+			return ret;
+
+		ret = ts3a227e_update_state(ts, acc);
+		if (ret <= 0)
+			return ret;
+	}
+
+	if (ts->phase != TS3A227E_ARMED || !keys)
+		return 0;
+
+	for (i = 0; i < TS3A227E_NUM_BUTTONS; i++) {
+		if (keys & PRESS_MASK(i))
+			ts->buttons_held |= BIT(i);
+		if (keys & RELEASE_MASK(i))
+			ts->buttons_held &= ~BIT(i);
+	}
+	ts3a227e_jack_report(ts);
+	return 0;
+
+wait_card:
+	ts3a227e_wait_card(ts);
+	return 0;
 }
 
 static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 {
-	struct ts3a227e *ts3a227e = (struct ts3a227e *)data;
-	struct regmap *regmap = ts3a227e->regmap;
-	unsigned int int_reg, kp_int_reg, acc_reg, i;
-	struct device *dev = ts3a227e->dev;
+	struct ts3a227e *ts = data;
+	bool handled = false;
 	int ret;
 
-	/* Check for plug/unplug. */
-	ret = regmap_read(regmap, TS3A227E_REG_INTERRUPT, &int_reg);
-	if (ret) {
-		dev_err(dev, "failed to clear interrupt ret=%d\n", ret);
+	guard(mutex)(&ts->lock);
+	if (ts->suspended)
 		return IRQ_NONE;
+
+	ret = ts3a227e_process_events(ts, false, &handled);
+	if (ret) {
+		/*
+		 * Either latch may have cleared before this IRQ failed.
+		 * After exhaustion allow one resample at maximum backoff.
+		 * Retriggers share the pending timer.
+		 */
+		ts3a227e_reserve_retry(ts, true);
+		ts3a227e_recover(ts, ret);
 	}
 
-	if (int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT)) {
-		regmap_read(regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
-		ts3a227e_new_jack_state(ts3a227e, acc_reg);
+	return handled ? IRQ_HANDLED : IRQ_NONE;
+}
+
+static void ts3a227e_key_work(struct work_struct *work)
+{
+	struct ts3a227e *ts = container_of(work, struct ts3a227e, key_work.work);
+	bool handled;
+	int ret;
+
+	guard(mutex)(&ts->lock);
+	/* A newer IRQ can replace a timer while this worker waits for the lock. */
+	if (delayed_work_pending(&ts->key_work))
+		return;
+	if (ts->retry == TS3A227E_RETRY_QUEUED)
+		ts->retry = TS3A227E_RETRY_NONE;
+	if (!ts->online || !ts->jack || ts->suspended ||
+	    ts->phase == TS3A227E_IDLE || ts->phase == TS3A227E_ARMED)
+		return;
+
+	ret = ts3a227e_process_events(ts, true, &handled);
+	if (ret)
+		ts3a227e_recover(ts, ret);
+}
+
+static void ts3a227e_restart(struct ts3a227e *ts)
+{
+	bool handled;
+	int ret;
+
+	if (!ts->online || !ts->jack || ts->suspended)
+		return;
+
+	ts->pending_report = false;
+	ts->reported = -1;
+	ts3a227e_reset_retries(ts);
+	ret = ts3a227e_process_events(ts, true, &handled);
+	if (ret)
+		ts3a227e_recover(ts, ret);
+}
+
+/* Suspend and disconnect cannot rely on another IRQ or on freezable work. */
+static int ts3a227e_stop(struct ts3a227e *ts)
+{
+	int i, ret;
+
+	ts->retry = TS3A227E_RETRY_NONE;
+	cancel_delayed_work(&ts->key_work);
+	if (ts->suspended)
+		return 0;
+
+	for (i = 0; i < 3; i++) {
+		ret = ts3a227e_disable_keys(ts);
+		if (!ret)
+			return 0;
+		usleep_range(1000, 2000);
 	}
 
-	/* Report any key events. */
-	ret = regmap_read(regmap, TS3A227E_REG_KP_INTERRUPT, &kp_int_reg);
+	dev_err_ratelimited(ts->dev, "cannot disable keys: %d\n", ret);
+	return ret;
+}
+
+static int ts3a227e_pause(struct ts3a227e *ts)
+{
+	int ret = ts3a227e_stop(ts);
+
+	if (ts->online && ts->jack)
+		ts3a227e_release_buttons(ts);
 	if (ret) {
-		dev_err(dev, "failed to clear key interrupt ret=%d\n", ret);
-		return IRQ_NONE;
+		/* No resume callback follows a failed suspend. */
+		ts3a227e_reset_retries(ts);
+		ts3a227e_recover(ts, ret);
 	}
 
-	for (i = 0; i < TS3A227E_NUM_BUTTONS; i++) {
-		if (kp_int_reg & PRESS_MASK(i))
-			ts3a227e->buttons_held |= (1 << i);
-		if (kp_int_reg & RELEASE_MASK(i))
-			ts3a227e->buttons_held &= ~(1 << i);
+	return ret;
+}
+
+static void ts3a227e_ready(struct snd_soc_jack_detector *detector)
+{
+	struct ts3a227e *ts = container_of(detector, struct ts3a227e, detector);
+
+	guard(mutex)(&ts->lock);
+	if (ts->online && ts->phase != TS3A227E_WAIT_CARD)
+		return;
+	ts->online = true;
+	if (ts->jack && !ts->suspended) {
+		ts->phase = TS3A227E_WAIT_CARD;
+		ts3a227e_queue(ts, 0);
+	}
+}
+
+/* ALSA disconnect precedes DAPM shutdown, link exit and widget removal. */
+static int ts3a227e_disconnect(struct snd_soc_jack_detector *detector)
+{
+	struct ts3a227e *ts = container_of(detector, struct ts3a227e, detector);
+
+	guard(mutex)(&ts->lock);
+	ts->online = false;
+	ts->jack = NULL;
+	ts->buttons_held = 0;
+	return ts3a227e_stop(ts);
+}
+
+static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
+{
+	int ret;
+
+	lockdep_assert_held(&ts->lock);
+
+	if (jack) {
+		static const unsigned int keys[] = {
+			KEY_PLAYPAUSE, KEY_VOICECOMMAND, KEY_VOLUMEUP, KEY_VOLUMEDOWN,
+		};
+
+		ret = snd_soc_jack_add_detector(jack, &ts->detector, keys, ARRAY_SIZE(keys));
+		if (ret)
+			return ret;
 	}
 
-	ts3a227e_jack_report(ts3a227e);
+	if (ts->online && ts->jack)
+		ts3a227e_release_buttons(ts);
 
-	return IRQ_HANDLED;
+	ts->jack = jack;
+	ts->pending_report = false;
+	ts->buttons_held = 0;
+	ts->reported = -1;
+	ts3a227e_reset_retries(ts);
+	ret = ts3a227e_stop(ts);
+	if (!jack)
+		return ret;
+
+	/* A transient transfer failure must not prevent card registration. */
+	if (ret)
+		ts3a227e_recover(ts, ret);
+	else
+		ts3a227e_restart(ts);
+	return 0;
+}
+
+static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
+{
+	guard(mutex)(&ts->lock);
+	return ts3a227e_bind_locked(ts, jack);
 }
 
 /**
@@ -242,26 +714,13 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack)
 {
-	struct ts3a227e *ts3a227e = snd_soc_component_get_drvdata(component);
-
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_0, KEY_PLAYPAUSE);
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_1, KEY_VOICECOMMAND);
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_2, KEY_VOLUMEUP);
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_3, KEY_VOLUMEDOWN);
-
-	ts3a227e->jack = jack;
-	ts3a227e_jack_report(ts3a227e);
-
-	return 0;
+	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack);
 }
 EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect);
 
 static int ts3a227e_set_jack(struct snd_soc_component *component,
 			     struct snd_soc_jack *jack, void *data)
 {
-	if (jack == NULL)
-		return -EINVAL;
-
 	return ts3a227e_enable_jack_detect(component, jack);
 }
 
@@ -270,7 +729,15 @@ static int ts3a227e_get_jack_type(struct snd_soc_component *component)
 	return SND_JACK_HEADSET;
 }
 
+static void ts3a227e_component_remove(struct snd_soc_component *component)
+{
+	struct ts3a227e *ts = snd_soc_component_get_drvdata(component);
+
+	snd_soc_jack_remove_detector(&ts->detector);
+}
+
 static const struct snd_soc_component_driver ts3a227e_soc_driver = {
+	.remove = ts3a227e_component_remove,
 	.name = "ti,ts3a227e",
 	.set_jack = ts3a227e_set_jack,
 	.get_jack_type = ts3a227e_get_jack_type,
@@ -352,7 +819,6 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 	struct ts3a227e *ts3a227e;
 	struct device *dev = &i2c->dev;
 	int ret;
-	unsigned int acc_reg;
 
 	ts3a227e = devm_kzalloc_obj(&i2c->dev, *ts3a227e);
 	if (ts3a227e == NULL)
@@ -361,6 +827,9 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 	i2c_set_clientdata(i2c, ts3a227e);
 	ts3a227e->dev = dev;
 	ts3a227e->irq = i2c->irq;
+	mutex_init(&ts3a227e->lock);
+	ts3a227e->detector.ready = ts3a227e_ready;
+	ts3a227e->detector.stop = ts3a227e_disconnect;
 
 	ts3a227e->regmap = devm_regmap_init_i2c(i2c, &ts3a227e_regmap_config);
 	if (IS_ERR(ts3a227e->regmap))
@@ -372,6 +841,16 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	/* Wait for the sound card to select its bias policy. */
+	ret = regmap_update_bits(ts3a227e->regmap, TS3A227E_REG_SETTING_2, KP_ENABLE, 0);
+	if (ret)
+		return ret;
+
+	/* The detector samples the accessory on bind even without an IRQ. */
+	ret = devm_delayed_work_autocancel(dev, &ts3a227e->key_work, ts3a227e_key_work);
+	if (ret)
+		return ret;
+
 	ret = devm_request_threaded_irq(dev, i2c->irq, NULL, ts3a227e_interrupt,
 					IRQF_TRIGGER_LOW | IRQF_ONESHOT,
 					"TS3A227E", ts3a227e);
@@ -386,35 +865,40 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 		return ret;
 
 	/* Enable interrupts except for ADC complete. */
-	regmap_update_bits(ts3a227e->regmap, TS3A227E_REG_INTERRUPT_DISABLE,
-			   INTB_DISABLE | ADC_COMPLETE_INT_DISABLE,
-			   ADC_COMPLETE_INT_DISABLE);
-
-	/* Read jack status because chip might not trigger interrupt at boot. */
-	regmap_read(ts3a227e->regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
-	ts3a227e_new_jack_state(ts3a227e, acc_reg);
-	ts3a227e_jack_report(ts3a227e);
-
-	return 0;
+	return regmap_update_bits(ts3a227e->regmap, TS3A227E_REG_INTERRUPT_DISABLE,
+				  INTB_DISABLE | ADC_COMPLETE_INT_DISABLE,
+				  ADC_COMPLETE_INT_DISABLE);
 }
 
 static int ts3a227e_suspend(struct device *dev)
 {
-	struct ts3a227e *ts3a227e = dev_get_drvdata(dev);
+	struct ts3a227e *ts = dev_get_drvdata(dev);
+	int ret;
 
-	dev_dbg(ts3a227e->dev, "suspend disable irq\n");
-	disable_irq(ts3a227e->irq);
+	disable_irq(ts->irq);
+	scoped_guard(mutex, &ts->lock) {
+		ret = ts3a227e_pause(ts);
+		if (!ret)
+			ts->suspended = true;
+	}
+	if (ret) {
+		enable_irq(ts->irq);
+		return ret;
+	}
 
+	cancel_delayed_work_sync(&ts->key_work);
 	return 0;
 }
 
 static int ts3a227e_resume(struct device *dev)
 {
-	struct ts3a227e *ts3a227e = dev_get_drvdata(dev);
-
-	dev_dbg(ts3a227e->dev, "resume enable irq\n");
-	enable_irq(ts3a227e->irq);
+	struct ts3a227e *ts = dev_get_drvdata(dev);
 
+	scoped_guard(mutex, &ts->lock) {
+		ts->suspended = false;
+		ts3a227e_restart(ts);
+	}
+	enable_irq(ts->irq);
 	return 0;
 }
 
