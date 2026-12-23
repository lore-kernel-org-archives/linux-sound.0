Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068049;
	b=3bj2002sJ3YAu6K9ch3FuiRRclzDOkOdvLhiVa+hYL1/vmwMI8OsATP6Uu5G/YT/N94l
	 AJy0H0tpiy1u3UKo4OuqSbIHV8pM5mxp/ldKP909C12xsn8klvIExZAxZIdlUk6XzqA9m
	 62grgpg2VM7tI4VEm4pkUm7iJezYu9nG++Aw7VHOOPLvqtpUUZQlvDmrGZE+UuJWnKRgb
	 RWW0zQ3Bc3XgbFuWDJKpH1UgsES6XFcaQbDaMVVAzfd9dartKlcdyYtBsvZdsI9sQJeP7
	 bZlO64TWHhYGvZ2Krfgqzolv6U5QqsnJk2mYr1UhonF08QmG2Dpryptv6Ag89ZmTROw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qdr9FKmocQD8sVgpVmKSKrb/EgTrGM/mrYWQYZiaNkY=;
	b=AQi/jl3ln5pt5hzIVpSmBxY44hA24zlZTfnDwyYteqksJkhtr/uGjBrn9Qf+388Efq7d
	 L9HLIhNjjxfcyBctY0MQoW8LdE4CZ6q8EmN/mAB+HuPVXDTqNcIrBs7dw4TTslJ1alKLp
	 N5xvMvK2hzxUnRO6cuFXwIaignaX6/5kAAJZLPC2Npav1x/Mb2zvV+bSzxiMjAzaIkBgw
	 eyVuj3Y903vRleDfrEq4+XF478Y8xEFUku7PI9NH2XRXFv8QF/mBpuK/3mo3spnVRWgs1
	 d91lkUtrYgcz2pfXO9dByEO8JxtL0c8dEf9KXfacfNFtDJcopByvcpQvdt9y3mkrO/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBm8sp+z;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCEB606A31F
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 23:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBm8sp+z
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso1592378f8f.0
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 15:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798068047; x=1798672847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qdr9FKmocQD8sVgpVmKSKrb/EgTrGM/mrYWQYZiaNkY=;
        b=CBm8sp+zeiXb8DzlaEkaE9inpk1vJWDOU8isdXrWwlXZ8+FNexBf9yNLGiAevdryd2
         Dd++mBjrnBm/RIGl6QR0hiVPaYvJqpyB8VvCfzvD0WaJxIPjGjZXO7zM9vO5ZSUvRQbx
         8YxfwsYtIFw4l6imKY2MxfFguuacdeY7QtVcthWjA7MRJY1TPd3J9qWrQiGhFmQwL/5H
         2Sf73mTCaff4up+YGlk/2tIRF8sMQMciZDUbLSB3V3a0n3efGBxMTOtyzch0Oqiv+Eu0
         cwvyz27LPTEAwB1v/V0dPYnjFmsEzu4D5UxEOp9ab+4iZ5P5KECFhqZncUp0P3n770Ly
         DPSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068047; x=1798672847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qdr9FKmocQD8sVgpVmKSKrb/EgTrGM/mrYWQYZiaNkY=;
        b=pnx8Xgax8gwl+E+sNkpc4W45AhUvEtatUrTJae7RcuUBgfIk858GzOSclRVhUKR+li
         XtFEjCxxs+fC4kZkN9mtTivvcd5EVXuy2GgJ+is8JHUa00EydxdPCh/YVQ/67uoCHWoF
         UkeMQmYHZh/q4tRUzQQxi0w09zQ34/c40boAb5b25AZIQD9LocOiqVqJgJSQTpLSmsSQ
         Z8XI1qkbT36sAgcZIETpef1bL+Ya3MOS+ZFs5INUZX2bEsS6GqkdRcBd6UUywHO/uSNo
         TlSrFzOrWF54jl0vwmqoOIXAAuCuajwbuILLKdWWagn3qSzK7415WHBYQYkf0DDIn9oa
         ePdg==
X-Forwarded-Encrypted: i=1; AL+hErEoiXFbmMfHzyM5+0gCeSopguIoK2QQr1Ighbj2phuN1ujEFyBdCMHsajuW+1KxhAVaBoY03N3PAsvDyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uETCRANtwV9ytWuVJApRWaOLrV2svxVs0vAqCZhluuPY3aaR1UH
	1JGh4wOiInxydi3sDwksFDaG6kwUn/+/uRh0FtOWtUXEJIyoWp4KQUhJ
X-Gm-Gg: AZFdTZcC6p4heMDNzIeFQkxsBy6bWzKUL9IklriL/zh6Qx9q4QDkCI+8uYUb9zq8L8f
	2Egu8ukf6F2umuYskGNxBIsCWpz1iB+EWVP4dK0JMUGQJgrZ9Bpw+Y8MHvdchghZHIubOtSDuq9
	R7c0YfJbe4/QApuFxYNimJlFe9oot4E6dd45oeY4qj12YQq0TgJoaWBqBUBlN46/lUq6IN/L+FJ
	UFkhBBtDMhjZa2ERzCsgzoYZa8cJj5lze9Y2aSq8l/T816vxomibyl4KcotQuwFL9slvadDGyuR
	r9iDvCDXyEy9fp8KCRRQtc10cAbcK4EKFJ6I5itFwyPTBdBZQoajlkhJgO97FcwEnb3DVlye6x7
	iqaEDMdZWsje5JFdSP6UKsRe1+TppDQs6dCP1Trd5gVx9MvryDTpk5lVc1bWnq3KweSTcuRlqpa
	MsPBcGLNuNulOfdv4rzh21QmZTT9hpTbi/FFafUmyUO4CezkTSJhkyeSei4nnvN32+e/BXVCXrt
	A80qx0xA+3ZM+Tm7YdAj/drsjoPVLo7LCrIryWaejreycKwKjoYMr0Ql07SUpXLXGBSeMVflvcd
	xcU6VaBh13DH+IoHpn9v6F3GtQo/fHh50yrp38BwP6k+z4BpIiLI/+rAXpPS68txKmfzMC1mAn1
	D+U+YN+rL0Im25kERkQ70jkm49nmN3XTJTI05
X-Received: by 2002:adf:d02a:0:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4f00deefd00mr10976590f8f.40.1798068047277;
        Wed, 23 Dec 2026 15:20:47 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm13994703f8f.15.2026.12.23.15.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:20:46 -0800 (PST)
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
Subject: [PATCH v3 1/5] ASoC: ts3a227e: Recover jack state after failed register reads
Date: Thu, 24 Dec 2026 00:20:33 +0100
Message-ID: <20261223232038.1335323-2-mauriziocasciano7@gmail.com>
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
Charge retries when work runs, since an interrupt can replace a
dispatched timer. Use ALSA registration and disconnect callbacks
to keep recovery within the lifetime of the card's DAPM widgets.
Retry key disable synchronously before suspend.

Sashiko reported lost events and error handling problems. OpenAI
Codex assisted with the code, regression tests and message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Fixes: 8e3e36e87c9e ("ASoC: ts3a227e: Check and report jack status at probe")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 499 +++++++++++++++++++++++++++++++-----
 1 file changed, 428 insertions(+), 71 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index dfd16ac19..052e96f40 100644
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
@@ -24,6 +28,23 @@ struct ts3a227e {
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
+	bool latch_failed;
+	bool retry_queued;
+	bool bound;
+	int reported;
+	bool online;
+	struct delayed_work key_work;
 	unsigned int buttons_held;
 	int irq;
 };
@@ -166,67 +187,382 @@ static void ts3a227e_jack_report(struct ts3a227e *ts3a227e)
 		if (ts3a227e->buttons_held & (1 << i))
 			report |= ts3a227e_buttons[i];
 	}
+	if (report == ts3a227e->reported)
+		return;
+
+	ts3a227e->reported = report;
 	snd_soc_jack_report(ts3a227e->jack, report, TS3A227E_JACK_MASK);
 }
 
-static void ts3a227e_new_jack_state(struct ts3a227e *ts3a227e, unsigned acc_reg)
+/* Only retry non-destructive reads after acknowledging a jack interrupt. */
+static int ts3a227e_read_state(struct ts3a227e *ts, unsigned int reg,
+			       unsigned int *val)
+{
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
+	ts->retry_queued = ts->phase == TS3A227E_RETRY;
+	mod_delayed_work(system_freezable_wq, &ts->key_work,
+			 msecs_to_jiffies(delay_ms) + 1);
+}
+
+static int ts3a227e_disable_keys(struct ts3a227e *ts)
+{
+	ts->phase = TS3A227E_IDLE;
+	return regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2, KP_ENABLE, 0);
+}
+
+static bool ts3a227e_card_ready(struct ts3a227e *ts)
 {
-	bool plugged, mic_present;
-
-	plugged = !!(acc_reg & JACK_INSERTED);
-	mic_present = plugged && !!(acc_reg & EITHER_MIC_MASK);
-
-	ts3a227e->plugged = plugged;
-
-	if (mic_present != ts3a227e->mic_present) {
-		ts3a227e->mic_present = mic_present;
-		ts3a227e->buttons_held = 0;
-		if (mic_present) {
-			/* Enable key press detection. */
-			regmap_update_bits(ts3a227e->regmap,
-					   TS3A227E_REG_SETTING_2,
-					   KP_ENABLE, KP_ENABLE);
-		}
+	struct snd_soc_card *card = ts->jack->card;
+
+	/*
+	 * Registration runs inside card bind. Wait for its final DAPM sync.
+	 * Disconnect can take our lock during teardown, so never block here.
+	 */
+	if (!ts->bound) {
+		if (!mutex_trylock(&card->mutex))
+			return false;
+		mutex_unlock(&card->mutex);
+		ts->bound = true;
 	}
+
+	return snd_power_get_state(card->snd_card) == SNDRV_CTL_POWER_D0;
 }
 
-static irqreturn_t ts3a227e_interrupt(int irq, void *data)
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
+	if (ts->buttons_held && ts3a227e_card_ready(ts)) {
+		ts->buttons_held = 0;
+		ts3a227e_jack_report(ts);
+	}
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
+	ts3a227e_jack_report(ts);
+	if (!mic) {
+		ts->retries = 0;
+		return 0;
 	}
 
-	/* Report any key events. */
-	ret = regmap_read(regmap, TS3A227E_REG_KP_INTERRUPT, &kp_int_reg);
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
+	ret = regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
 	if (ret) {
-		dev_err(dev, "failed to clear key interrupt ret=%d\n", ret);
-		return IRQ_NONE;
+		/*
+		 * A failed read can clear an event. Do not replenish retries
+		 * on each retrigger of the same asserted level interrupt.
+		 */
+		if (!work && !ts->latch_failed && ts->retries == 3)
+			ts->retries = 0;
+		ts->latch_failed = true;
+		return ret;
 	}
 
+	ts->latch_failed = false;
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
+	}
+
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
 	}
+	ts3a227e_jack_report(ts);
+	return 0;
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
 
-	ts3a227e_jack_report(ts3a227e);
+	guard(mutex)(&ts->lock);
+	if (ts->suspended)
+		return IRQ_NONE;
 
-	return IRQ_HANDLED;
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
+	if (ts->phase == TS3A227E_RETRY) {
+		if (ts->retries >= 3)
+			return;
+		ts->retries++;
+	}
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
+	ts->bound = false;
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
+	if (ts->buttons_held && ts->online && ts->jack && ts3a227e_card_ready(ts)) {
+		ts->buttons_held = 0;
+		ts3a227e_jack_report(ts);
+	}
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
+	ts->online = true;
+	/* Run after the machine driver has installed its jack notifiers. */
+	if (ts->jack) {
+		ts->phase = TS3A227E_WAIT_CARD;
+		ts3a227e_queue(ts, 10);
+	}
+	return 0;
+}
+
+/* ALSA disconnect precedes DAPM shutdown, link exit and widget removal. */
+static int ts3a227e_disconnect(struct snd_device *dev)
+{
+	struct ts3a227e *ts = dev->device_data;
+
+	guard(mutex)(&ts->lock);
+	ts->online = false;
+	ts->jack = NULL;
+	ts->buttons_held = 0;
+	return ts3a227e_stop(ts);
+}
+
+static const struct snd_device_ops ts3a227e_jack_ops = {
+	.dev_register = ts3a227e_register,
+	.dev_disconnect = ts3a227e_disconnect,
+};
+
+static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
+{
+	int ret;
+
+	guard(mutex)(&ts->lock);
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
+	ts->bound = false;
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
 }
 
 /**
@@ -242,26 +578,13 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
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
 
@@ -270,7 +593,19 @@ static int ts3a227e_get_jack_type(struct snd_soc_component *component)
 	return SND_JACK_HEADSET;
 }
 
+static void ts3a227e_component_remove(struct snd_soc_component *component)
+{
+	struct ts3a227e *ts = snd_soc_component_get_drvdata(component);
+
+	if (ts->card) {
+		snd_device_free(ts->card, ts);
+		ts->card = NULL;
+	}
+	ts3a227e_enable_jack_detect(component, NULL);
+}
+
 static const struct snd_soc_component_driver ts3a227e_soc_driver = {
+	.remove = ts3a227e_component_remove,
 	.name = "ti,ts3a227e",
 	.set_jack = ts3a227e_set_jack,
 	.get_jack_type = ts3a227e_get_jack_type,
@@ -361,6 +696,7 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 	i2c_set_clientdata(i2c, ts3a227e);
 	ts3a227e->dev = dev;
 	ts3a227e->irq = i2c->irq;
+	mutex_init(&ts3a227e->lock);
 
 	ts3a227e->regmap = devm_regmap_init_i2c(i2c, &ts3a227e_regmap_config);
 	if (IS_ERR(ts3a227e->regmap))
@@ -372,6 +708,22 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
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
@@ -386,35 +738,40 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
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
 
