Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161436;
	b=ASBF+i5QxM0eZAyc18E46He5g9KvqHK1/k/BR056crVFhyHhhj39NxQVXeV/BF2T7sCe
	 If9rYRC8f8AB2s6MxX6ZYpmV0ZzFIwuNwl5Otn3c2BpVtOdDENXF4sI/AEJO3in6Rr7FD
	 lSXOYmHcpAKdk+AzgsyERbHepphGrgZqF3VoOmhhl0HUC28eCqQQ+rj1cqDdlr2qWkec2
	 LRL0uKhsXUYVJskrzJ/MdKJdRhXrxf9xHOvhpS51oOh8M03UUC+xYKFxyHxlGBgwKf3kn
	 YjcD6TB87epZSgcIuzG1eKTrrAVBEK8B6BcGyF0zxrx+A8qQpduPH4OAQ9IeXKjwaxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6A7gDZNXlDEKruZ/TI+UFXOd2FKRIqNQcYuHC9pit5I=;
	b=g6iV8XhNnJWOkZza23mex7zTppvkSfxp7qmkb1+UJni27zGyoMKMGutLe8Rm/Ppx2E84
	 zEht05yc2ZqH5mL/W4vaIuAca+f98o4HbNLjnsm8eHaGayaUWIbMd0jJEzNDkdDVCppMp
	 Hemjvk6muOkMfk6JKSNEhZfOKuh6/nrdCJtfoeAr0AlGRPoDISiBg9keS2yML0IAEZaFb
	 Pq3f5hte2Wpe3K8doiTqmt6EAzTmGsJtQmjBZpJ2wMC9a0znGVM7fLvTUlUoHW0lt43hv
	 h4TPaPyODg54MpczgDUx7sZF4l+dYWfA8rnYYYaBq457B3MwfwYxopYazegHO9YVhkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B20Gpl5v;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB2B606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 01:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B20Gpl5v
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso2085872f8f.3
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 17:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161434; x=1798766234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6A7gDZNXlDEKruZ/TI+UFXOd2FKRIqNQcYuHC9pit5I=;
        b=B20Gpl5vimkhspAmnbWZ4YfP1oD9yIJCxcb0CbbBHXuc5m+ZABoDbURKDy1OPwrilN
         KkNJmiUhAkWVsiViP1gtXeokp00ceEkOuwG6XS3GBkcaAW49c6NR54P3w5xwN3ltBYo4
         pKSAXr6onjL7mwzWVUN+YRag3QAkEk5uwz51BDYolga4yQAZkqOneHfm95EiTlqG33b8
         S221UQEE70n2V1JQM1mZ5Gsn4Nm6mR4NpjBrjCQ0E3M9SVjBEB/TgAwU4mH/wX9P++4z
         eMt18iHd04gwyb0hQ0tg906F1Gpt3VetkFUFZjrXEb1YTu4oN/0tO7SmNO8nyB1Cp+yH
         pppw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161434; x=1798766234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6A7gDZNXlDEKruZ/TI+UFXOd2FKRIqNQcYuHC9pit5I=;
        b=yDeTn5/JstUyf5nf7g3CvNffbtY+yMhSHMlu8CCJc/CDdms4bnN3kJQAtrwBsHyF6P
         PplguP/BIql1Wk32RCzVLdAidY8YmAkxrCNw8u4I8FBNfcZ1RbikbdEMoKOMhOIFXIpS
         SrtGusHsj38vHpsgKSUWZT4ZuGLEqjbWPmG8LhiUQr3s0iL//rHwVKjOq2clSJhvoirZ
         bjtfGjScSVPoNWRy4RW4Wg8XvVGGZ/yNE7ypnWD0Wtl5USxXgGpO4PqhbOfU09mmyTya
         coPCkjEPMfIrwg7UZ7UgxHEXmGhqTZzAi/FkOWL9kDpjtAe/NqmiMWEnedETvr0BNWIw
         mVhQ==
X-Forwarded-Encrypted: i=1; AL+hErH8RPn1OGZRQc879ORiJXkFVEH95iK4+UePy4wH6Isml5h1O14V2Lub11SqNt0/dC845TilRgmKfEdxfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZOxn73T2dBhQT9au62UQbJKHU8SUbDmDJmH5sXxHCUT3Xpz8O
	yrNSD4SU0c0SNMQvZG2eUl1lQx4vEt9IRBT2r2U7sWSvVbTgO+ZQsn5/
X-Gm-Gg: AZFdTZfuVoKHZ4jl63H/zAJwP7kgNSZYVHDOBMjcjhht7R4+QQIjAHmSlkX+mq5yHn3
	xI7h5Kmvmxr7P0iWX4cz+eB1aWvSIr7Aa4CROnvzTLwhEzQT3ZsnR3IxbVuQi6+j4P/baLu+wdf
	JSKU2OxZYlvTN/ReUd7j+aU2ENyjt2F3KoqHRoniZdHosWSn+QPEJBXJXYUVHTB5WpqIsPwDqZw
	7ZL238/0KZW6l9kkHYpGzeU/1O+UYBZ+VILbk9mAoPpNYc9GPXd7/u0pobTa55tOZ6PTmkmUcLg
	PsZSb7tK3BED8SoHfBi5NDzZZ5CR2nOoIVoG7+U1rKAl+du0vkQjpW6Tfg4g8UEFXc3exl4EY63
	DsLYly3P1QBdygVYpziota1THmwHULWIGWLfjzfRuGmn4yARQb5D8w+NjkflleCjDHms9304s43
	nJp49cKkgzPzf0JefAM+6Shix27P9MltyJ4HIU1UeB4eQAYK7vNWA9yxXJ7M8LqmdkSKo2fYEzD
	OR6rnkGBfJbm4R/4hjBo57w4M6RWGxogFPXfySAiBT5mxfp2pEHsvXNybPD8TfH1NI8obUky4jA
	xS0fvYUpyIZD2ymZG/9eskZofoM43b5b8GpjDXOD91cnc96l8s64LdpQToakGnqof9cr8fTKVMN
	eyCTvo/D2GFHvT63RE0IuJD7OyMOW1LCrx/E=
X-Received: by 2002:a05:6000:2ac8:b0:48d:fdd0:6ce8 with SMTP id ffacd0b85a97d-4effb771545mr12953812f8f.3.1798161433770;
        Thu, 24 Dec 2026 17:17:13 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm9005009f8f.2.2026.12.24.17.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:17:12 -0800 (PST)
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
Subject: [PATCH v7 03/10] ASoC: ts3a227e: Recover jack state after failed register reads
Date: Fri, 25 Dec 2026 02:16:52 +0100
Message-ID: <20261225011659.702203-4-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
References: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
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

Check accessory status before publishing the component. An error
would otherwise pass an undefined value to the jack state handler.

Reading the interrupt registers acknowledges events. There may be
no further interrupt after an I/O failure. Retry non-destructive
reads once and schedule up to three delayed recovery attempts.
Return IRQ_NONE if the key latch read failed and no accessory
change was acknowledged.

Serialize recovery with the IRQ thread, jack registration and PM.
Release held buttons on errors and discard uncertain key events.
Keep the last reported microphone state if disabling keys fails.
Keep the jack registered on transient I/O errors. Report microphone
presence before enabling buttons so a failed enable cannot suppress
the insertion or prevent the machine notifier from supplying bias.

Start a new retry budget when acknowledging an accessory change.
Only charge a retry when the card is ready for register I/O. If a
new IRQ read fails after exhaustion, allow one resample at maximum
backoff. A failed transfer may already have cleared the latch.

Use ALSA registration and disconnect callbacks
to keep recovery within the lifetime of the card's DAPM widgets.
Retry key disable synchronously before suspend.

Clear the card pointer on ALSA free even if registration failed.
Use the core bind check once per registration. Cap the wait,
since the final D0 transition need not generate an interrupt.
Register a late jack explicitly. Release held buttons even when
the card enters D3hot before the switch suspends. Release through
the jack helper to avoid waking board notifiers during suspend.
Check the last reported button state because a sampled release may
have raced with suspend. Use the D0-only helper for full reports.

Sashiko reported lost events and error handling problems. OpenAI
Codex assisted with the code, regression tests and message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Fixes: 8e3e36e87c9e ("ASoC: ts3a227e: Check and report jack status at probe")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 544 ++++++++++++++++++++++++++++++------
 1 file changed, 465 insertions(+), 79 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index dfd16ac19469f..c8966b523c195 100644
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
@@ -24,6 +28,22 @@ struct ts3a227e {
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
+	struct snd_card *card;
+	unsigned int wait_shift;
+	bool retry_queued;
+	bool bound;
+	int reported;
+	bool online;
+	struct delayed_work key_work;
 	unsigned int buttons_held;
 	int irq;
 };
@@ -37,12 +57,10 @@ static const int ts3a227e_buttons[] = {
 };
 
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
@@ -150,14 +168,11 @@ static bool ts3a227e_volatile_reg(struct device *dev, unsigned int reg)
 	}
 }
 
-static void ts3a227e_jack_report(struct ts3a227e *ts3a227e)
+static int ts3a227e_jack_report(struct ts3a227e *ts3a227e)
 {
 	unsigned int i;
 	int report = 0;
 
-	if (!ts3a227e->jack)
-		return;
-
 	if (ts3a227e->plugged)
 		report = SND_JACK_HEADPHONE;
 	if (ts3a227e->mic_present)
@@ -166,67 +181,416 @@ static void ts3a227e_jack_report(struct ts3a227e *ts3a227e)
 		if (ts3a227e->buttons_held & (1 << i))
 			report |= ts3a227e_buttons[i];
 	}
-	snd_soc_jack_report(ts3a227e->jack, report, TS3A227E_JACK_MASK);
+	if (report == ts3a227e->reported)
+		return 0;
+
+	if (!snd_soc_jack_report_if_active(ts3a227e->jack, report, TS3A227E_JACK_MASK))
+		return -EAGAIN;
+
+	ts3a227e->reported = report;
+	return 0;
 }
 
-static void ts3a227e_new_jack_state(struct ts3a227e *ts3a227e, unsigned acc_reg)
+/* Only retry non-destructive reads after acknowledging a jack interrupt. */
+static int ts3a227e_read_state(struct ts3a227e *ts, unsigned int reg,
+			       unsigned int *val)
 {
-	bool plugged, mic_present;
+	int ret;
 
-	plugged = !!(acc_reg & JACK_INSERTED);
-	mic_present = plugged && !!(acc_reg & EITHER_MIC_MASK);
+	ret = regmap_read(ts->regmap, reg, val);
+	if (ret)
+		ret = regmap_read(ts->regmap, reg, val);
+
+	return ret;
+}
 
-	ts3a227e->plugged = plugged;
+/* Serialize jack reports, PM and all switch transactions with ts->lock. */
+static void ts3a227e_queue(struct ts3a227e *ts, unsigned int delay_ms)
+{
+	ts->retry_queued = ts->phase == TS3A227E_RETRY;
+	mod_delayed_work(system_freezable_wq, &ts->key_work,
+			 msecs_to_jiffies(delay_ms) + 1);
+}
 
-	if (mic_present != ts3a227e->mic_present) {
-		ts3a227e->mic_present = mic_present;
-		ts3a227e->buttons_held = 0;
-		if (mic_present) {
-			/* Enable key press detection. */
-			regmap_update_bits(ts3a227e->regmap,
-					   TS3A227E_REG_SETTING_2,
-					   KP_ENABLE, KP_ENABLE);
-		}
+static int ts3a227e_disable_keys(struct ts3a227e *ts)
+{
+	ts->phase = TS3A227E_IDLE;
+	return regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2, KP_ENABLE, 0);
+}
+
+static bool ts3a227e_card_ready(struct ts3a227e *ts)
+{
+	struct snd_soc_card *card = ts->jack->card;
+
+	if (!ts->bound) {
+		if (!snd_soc_card_is_bound(card))
+			return false;
+		ts->bound = true;
 	}
+
+	return snd_power_get_state(card->snd_card) == SNDRV_CTL_POWER_D0;
 }
 
-static irqreturn_t ts3a227e_interrupt(int irq, void *data)
+static void ts3a227e_release_buttons(struct ts3a227e *ts)
+{
+	/* A release sampled just as the card left D0 may not have reached ALSA. */
+	ts->buttons_held = 0;
+	if (ts->reported == -1 || !(ts->reported & TS3A227E_BUTTON_MASK))
+		return;
+
+	ts->reported &= ~TS3A227E_BUTTON_MASK;
+	snd_soc_jack_release_buttons(ts->jack, TS3A227E_BUTTON_MASK);
+}
+
+/* No subsequent interrupt is guaranteed after a read-to-clear access. */
+static void ts3a227e_recover(struct ts3a227e *ts, int err)
 {
-	struct ts3a227e *ts3a227e = (struct ts3a227e *)data;
-	struct regmap *regmap = ts3a227e->regmap;
-	unsigned int int_reg, kp_int_reg, acc_reg, i;
-	struct device *dev = ts3a227e->dev;
+	if (err != -EAGAIN)
+		dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
+	if (!ts->jack || !ts->online || ts->suspended)
+		return;
+
+	ts3a227e_release_buttons(ts);
+	ts->phase = TS3A227E_RETRY;
+	if (!ts->retry_queued && ts->retries < 3)
+		ts3a227e_queue(ts, 20 << ts->retries);
+}
+
+static int ts3a227e_enable_keys(struct ts3a227e *ts)
+{
+	unsigned int events;
 	int ret;
 
-	/* Check for plug/unplug. */
-	ret = regmap_read(regmap, TS3A227E_REG_INTERRUPT, &int_reg);
-	if (ret) {
-		dev_err(dev, "failed to clear interrupt ret=%d\n", ret);
-		return IRQ_NONE;
+	/* Jack notification and bias checks may sleep across a swap. */
+	ret = regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
+	if (ret)
+		return ret;
+	if (events & (INS_REM_EVENT | DETECTION_COMPLETE_EVENT))
+		goto resample;
+
+	ret = regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
+				 KP_ENABLE, KP_ENABLE);
+	if (ret)
+		return ret;
+
+	/* A replacement may have arrived after we sampled the accessory. */
+	ret = regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
+	if (ret || (events & (INS_REM_EVENT | DETECTION_COMPLETE_EVENT))) {
+		int disable = ts3a227e_disable_keys(ts);
+
+		if (ret)
+			return ret;
+		ts->retries = 0;
+		if (disable)
+			return disable;
+		goto resample;
 	}
 
-	if (int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT)) {
-		regmap_read(regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
-		ts3a227e_new_jack_state(ts3a227e, acc_reg);
+	ts->phase = TS3A227E_ARMED;
+	ts->retries = 0;
+	return 0;
+
+resample:
+	ts->retries = 0;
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
+	if (ret)
+		return ret;
+
+	/* Run bias notifiers even if the subsequent key enable fails. */
+	ts->plugged = plugged;
+	ts->mic_present = mic;
+	ts->buttons_held = 0;
+	ret = ts3a227e_jack_report(ts);
+	if (ret)
+		return ret;
+	if (!mic) {
+		ts->retries = 0;
+		return 0;
+	}
+
+	return ts3a227e_enable_keys(ts);
+}
+
+static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled)
+{
+	unsigned int events, keys, acc, i;
+	bool changed;
+	int ret;
+
+	/* Do not poll read-to-clear latches while waiting for the card. */
+	if (work && !ts3a227e_card_ready(ts))
+		goto wait_card;
+
+	/* Waiting for the card must not consume an I/O retry. */
+	if (work && ts->phase == TS3A227E_RETRY) {
+		if (ts->retries >= 3)
+			return 0;
+		ts->retries++;
 	}
 
-	/* Report any key events. */
-	ret = regmap_read(regmap, TS3A227E_REG_KP_INTERRUPT, &kp_int_reg);
+	ret = regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
 	if (ret) {
-		dev_err(dev, "failed to clear key interrupt ret=%d\n", ret);
-		return IRQ_NONE;
+		/*
+		 * A failed read can clear a new interrupt even after all
+		 * retries for the previous one failed. Allow one more
+		 * resample at maximum backoff. Repeated level interrupts
+		 * share that timer and cannot postpone it.
+		 */
+		if (!work && ts->retries == 3)
+			ts->retries = 2;
+		return ret;
+	}
+
+	changed = events & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT);
+	*handled = changed;
+	if (changed)
+		ts->retries = 0;
+
+	ret = regmap_read(ts->regmap, TS3A227E_REG_KP_INTERRUPT, &keys);
+	if (ret)
+		return ret;
+
+	*handled = true;
+	if (!ts->online || !ts->jack)
+		return 0;
+
+	if (!ts3a227e_card_ready(ts))
+		goto wait_card;
+
+	ts->wait_shift = 0;
+	if (work || changed || ts->phase == TS3A227E_RETRY ||
+	    ts->phase == TS3A227E_WAIT_CARD) {
+		ret = ts3a227e_read_state(ts, TS3A227E_REG_ACCESSORY_STATUS, &acc);
+		if (ret)
+			return ret;
+
+		ret = ts3a227e_update_state(ts, acc);
+		if (ret <= 0)
+			return ret;
 	}
 
+	if (ts->phase != TS3A227E_ARMED || !keys)
+		return 0;
+
 	for (i = 0; i < TS3A227E_NUM_BUTTONS; i++) {
-		if (kp_int_reg & PRESS_MASK(i))
-			ts3a227e->buttons_held |= (1 << i);
-		if (kp_int_reg & RELEASE_MASK(i))
-			ts3a227e->buttons_held &= ~(1 << i);
+		if (keys & PRESS_MASK(i))
+			ts->buttons_held |= BIT(i);
+		if (keys & RELEASE_MASK(i))
+			ts->buttons_held &= ~BIT(i);
+	}
+	return ts3a227e_jack_report(ts);
+
+wait_card:
+	ts->phase = TS3A227E_WAIT_CARD;
+	if (!work && delayed_work_pending(&ts->key_work))
+		return 0;
+	ts3a227e_queue(ts, 20 << ts->wait_shift);
+	if (ts->wait_shift < 6)
+		ts->wait_shift++;
+	return 0;
+}
+
+static irqreturn_t ts3a227e_interrupt(int irq, void *data)
+{
+	struct ts3a227e *ts = data;
+	bool handled = false;
+	int ret;
+
+	guard(mutex)(&ts->lock);
+	if (ts->suspended)
+		return IRQ_NONE;
+
+	ret = ts3a227e_process_events(ts, false, &handled);
+	if (ret)
+		ts3a227e_recover(ts, ret);
+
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
+	ts->retry_queued = false;
+	if (!ts->online || !ts->jack || ts->suspended ||
+	    ts->phase == TS3A227E_IDLE || ts->phase == TS3A227E_ARMED)
+		return;
+
+	ret = ts3a227e_process_events(ts, true, &handled);
+	if (ret)
+		ts3a227e_recover(ts, ret);
+}
+
+static void ts3a227e_map_keys(struct snd_soc_jack *jack)
+{
+	snd_jack_set_key(jack->jack, SND_JACK_BTN_0, KEY_PLAYPAUSE);
+	snd_jack_set_key(jack->jack, SND_JACK_BTN_1, KEY_VOICECOMMAND);
+	snd_jack_set_key(jack->jack, SND_JACK_BTN_2, KEY_VOLUMEUP);
+	snd_jack_set_key(jack->jack, SND_JACK_BTN_3, KEY_VOLUMEDOWN);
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
+	ts->reported = -1;
+	ts->wait_shift = 0;
+	ts->retries = 0;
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
+	ts->retry_queued = false;
+	cancel_delayed_work(&ts->key_work);
+	if (ts->suspended)
+		return 0;
+
+	for (i = 0; i < 3; i++) {
+		ret = ts3a227e_disable_keys(ts);
+		if (!ret)
+			return 0;
+		usleep_range(1000, 2000);
+	}
+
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
+	if (ret)
+		ts3a227e_recover(ts, ret);
+
+	return ret;
+}
+
+static int ts3a227e_register(struct snd_device *dev)
+{
+	struct ts3a227e *ts = dev->device_data;
+
+	guard(mutex)(&ts->lock);
+	ts->bound = false;
+	ts->online = true;
+	/* Run after the machine driver has installed its jack notifiers. */
+	if (ts->jack) {
+		ts->phase = TS3A227E_WAIT_CARD;
+		ts3a227e_queue(ts, 10);
 	}
+	return 0;
+}
+
+/* ALSA disconnect precedes DAPM shutdown, link exit and widget removal. */
+static int ts3a227e_disconnect(struct snd_device *dev)
+{
+	struct ts3a227e *ts = dev->device_data;
 
-	ts3a227e_jack_report(ts3a227e);
+	guard(mutex)(&ts->lock);
+	ts->online = false;
+	ts->jack = NULL;
+	ts->buttons_held = 0;
+	return ts3a227e_stop(ts);
+}
 
-	return IRQ_HANDLED;
+/* A failed bind may free a BUILD device without ever disconnecting it. */
+static int ts3a227e_free(struct snd_device *dev)
+{
+	struct ts3a227e *ts = dev->device_data;
+
+	guard(mutex)(&ts->lock);
+	ts->card = NULL;
+	ts->online = false;
+	ts->jack = NULL;
+	ts->buttons_held = 0;
+	return ts3a227e_stop(ts);
+}
+
+static const struct snd_device_ops ts3a227e_jack_ops = {
+	.dev_free = ts3a227e_free,
+	.dev_register = ts3a227e_register,
+	.dev_disconnect = ts3a227e_disconnect,
+};
+
+static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
+{
+	int ret;
+
+	lockdep_assert_held(&ts->lock);
+
+	if (jack && ts->card && ts->card != jack->card->snd_card)
+		return -EINVAL;
+	if (jack && !ts->card) {
+		ret = snd_device_new(jack->card->snd_card, SNDRV_DEV_JACK, ts,
+				     &ts3a227e_jack_ops);
+		if (ret)
+			return ret;
+		ts->card = jack->card->snd_card;
+	}
+
+	ts->jack = jack;
+	ts->buttons_held = 0;
+	ts->reported = -1;
+	ts->wait_shift = 0;
+	ts->retries = 0;
+	ret = ts3a227e_stop(ts);
+	if (!jack)
+		return ret;
+
+	ts3a227e_map_keys(jack);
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
+	int ret;
+
+	scoped_guard(mutex, &ts->lock) {
+		ret = ts3a227e_bind_locked(ts, jack);
+		if (ret || !jack || ts->online || !ts->card->registered)
+			return ret;
+	}
+
+	/* Late attachment. The registration callback takes ts->lock. */
+	return snd_device_register(jack->card->snd_card, ts);
 }
 
 /**
@@ -242,26 +606,13 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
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
 
@@ -270,7 +621,20 @@ static int ts3a227e_get_jack_type(struct snd_soc_component *component)
 	return SND_JACK_HEADSET;
 }
 
+static void ts3a227e_component_remove(struct snd_soc_component *component)
+{
+	struct ts3a227e *ts = snd_soc_component_get_drvdata(component);
+	struct snd_card *card;
+
+	/* ALSA invokes our callbacks synchronously, outside ts->lock. */
+	scoped_guard(mutex, &ts->lock)
+		card = ts->card;
+	if (card)
+		snd_device_free(card, ts);
+}
+
 static const struct snd_soc_component_driver ts3a227e_soc_driver = {
+	.remove = ts3a227e_component_remove,
 	.name = "ti,ts3a227e",
 	.set_jack = ts3a227e_set_jack,
 	.get_jack_type = ts3a227e_get_jack_type,
@@ -361,6 +725,7 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 	i2c_set_clientdata(i2c, ts3a227e);
 	ts3a227e->dev = dev;
 	ts3a227e->irq = i2c->irq;
+	mutex_init(&ts3a227e->lock);
 
 	ts3a227e->regmap = devm_regmap_init_i2c(i2c, &ts3a227e_regmap_config);
 	if (IS_ERR(ts3a227e->regmap))
@@ -372,6 +737,22 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	/* Wait for the sound card to select its bias policy. */
+	ret = regmap_update_bits(ts3a227e->regmap, TS3A227E_REG_SETTING_2, KP_ENABLE, 0);
+	if (ret)
+		return ret;
+
+	/* Read jack status because chip might not trigger interrupt at boot. */
+	ret = regmap_read(ts3a227e->regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
+	if (ret)
+		return ret;
+	ts3a227e->plugged = acc_reg & JACK_INSERTED;
+	ts3a227e->mic_present = ts3a227e->plugged && (acc_reg & EITHER_MIC_MASK);
+
+	ret = devm_delayed_work_autocancel(dev, &ts3a227e->key_work, ts3a227e_key_work);
+	if (ret)
+		return ret;
+
 	ret = devm_request_threaded_irq(dev, i2c->irq, NULL, ts3a227e_interrupt,
 					IRQF_TRIGGER_LOW | IRQF_ONESHOT,
 					"TS3A227E", ts3a227e);
@@ -386,35 +767,40 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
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
 
