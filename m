Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207567;
	b=m7RzRyWU4P3MOySIoMK8ounpC9U3Z9IrVbDyDYWgyeH+mhNmt5HNdA0R4bVA7nCNkibJ
	 biCA/0afl3tk+Zra9wdXtXTX19PzVXrj0aUJDM+97k075oUelep3NNkHBeL7WoYuh5eU5
	 rbv1hPifJ3BwyqvmXfcDFe7xBjyBDQFSyWGo9inJk0hUqcaTsJ62q8XmY1igzsIl7GYqE
	 kDdXgxdC5+gfgih2Zohybf/Llg0oP+lGku0aDxI9mEA7TPLE+rBblXnsdcR1//MuM5/dC
	 M66yHs04qSTmM0g0ePSQEMjzRCRlZKo1uB8CT/41B35/fR5UQK1fP19sSrl/vuNYlzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A13BUBBWalKqVzH7V25KYMszOX5nDl7hLGZqmFgLADM=;
	b=0ZodyHwSN/w1ftFYIOjJsq0l+ehjMXNvxtEqeCt7+wjHI5G/HuAIVYGCmrMKaHUg2/+q
	 DIt0f8+DrbirDYzCEJsbNTIzIrySFPonhuFRxFKGD/MaUPs8NyDssZTNuR7iDWx55eWKS
	 CZLZML+NWvnKqEw/Phqj+Y8mPeab7uk7G1CH8agC1IUH2suVfGRBu/7HlEuKmcKT/GEhb
	 clljHxGqfpnJS7e4LLdRbIN8DT5CxuVxAcb4BDcz3hgmKuw3m5IZnWKUimHKTiwmgv7yl
	 3psTz5LLB/zh3F7ktlSLmcBI6pphz+MtyisF9FzRkJCYP0h5BppYvaYw2+nkTH0OtTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yTGIIbXx;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E09A606A321
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 14:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E09A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yTGIIbXx
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so22142755e9.2
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 06:06:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207565; x=1798812365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A13BUBBWalKqVzH7V25KYMszOX5nDl7hLGZqmFgLADM=;
        b=yTGIIbXxp6o+M5rE4rtUymk17/h8Jzf0FHMefnop7Z0TvHFU6SP3LJKqmunekuvQEm
         MbP/98ZMkQ1eYMCyjB46Ega8e/Q4ceIzGK/H1doVPMvk5f+7jTxYzpLH0KIuQ4oi8bQN
         gv2jBazOAkxGnkK4IX4sKj4YDOfiEBSFC2TQ/rKk4Kx7TC6U6S5uDCutwr2FnwDMVjAR
         6/4UkmIs1jn6Q24JqCEod5dfGSMsFgAW3MqG+SXgO398jUZCQOKXu+6NpWL32IIH6QTA
         /GD5WAtDzlpsxhFejQ7vcFDdeq+rUsodZzpz+oy80QiBRqFqr/IJxYjrutud3yoP3eh2
         NVVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207565; x=1798812365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A13BUBBWalKqVzH7V25KYMszOX5nDl7hLGZqmFgLADM=;
        b=oB52kPuzL5UFjcO7a2AEHseBh1rac55zZ849ujjZME5j+UBE6DUGnRCkTDq8CE+5O8
         I85Mkr4XKMFqgWk/K8S91qp2t6w+mqWXjzg7jVnj8/YHvXk8+sd0w7oGGaHBBJJQ2p9s
         Y0zeP3Tt0bbXJpZjzncxZB+DIv27LBxFIGknCforpM2S8qdor7gVKB0zp2CDH/MX6lLh
         g86t8zVFXezErzH8GIufjvqml4VyFQyaxHBoe+tYqxl2JHnzh+83i7xHk0gsm2Lu3IkP
         obwZ+gsPirvl+qUWJcCsrzoa0UelRJ8eSRxG9BI1y+W+6VlCEoYaoPadG7iu75aTGVhe
         Ksaw==
X-Forwarded-Encrypted: i=1; AL+hErEqrm30SLBWqfTNdHRX6eV3DsWrKztKz1UGA1mr/YRpipKzTlCNmDFWO5aFtleWyZWcb+z+0dBS0v5M/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uH83f71sQ9s2/9K9Mw9BNomz28zFXnwJCMF+uYWKE00AIq6i7A0
	tMXAFIovZyP961kN6AyKRwm+oj9LBnOyAB/5NtA7hjCJJeufZycJdwRpcT2Asg==
X-Gm-Gg: AZFdTZeVGvXHfVeDGSG7+5SbIMw8CQ5ynoRWLSt7VDvidpemhwgclRmFmfv9MYIpGKa
	zAKMJ6Sk65JJM76BKjqkdg/3Gecv2FnduJgzCvjtvK5spJ6LR4oM8l2ounpC/mKW3rIjx4Gbxlw
	UPhMP9CMzvKxBm9x78Y/fJo4DpEAtAenb1de+jyR0pNsXb5Z83tTv5wDNzIazC+8faU/8fxOMry
	tWfkK/NzgCT4L8zZu12u5csuit95G+6O/BEi+xFmJs8K4TnoCy6euZZK/qUFaF99zXTkOJK5Xiv
	jKaGtbdrEQosvmMMnECqKksiqPZ4DrJdZrunhLXvJMD2pWyNNfLO8tYbhYBJ1shztrStCXFxjGC
	d1l9rxYzDaGnexkIpUabL6zoKfUuvMN2hd+CGEK8+a27aDqO5SYt2QdLdW3MSX7jp4VqsrBnVBY
	m7ZNuwOxx3an9mKeuSJmgHbpt5B5OyQU9pvphvSz3/70JUXSW46O8Zi5QON7iAhXeIRxAOyPg4c
	RgQ1F7w5ErXaS4cZXnTX3OPp/uZc8W3Op7PzEXw5CgJl/Kdxgh5lLVSVoofeaV8y5iJBmNu14/m
	qnwU1ATeOb8EkLmkHvy3TpIQCq3eyP+cQry9i2AdEHd23D/o+q7uJUfXU0C7yEitnPeyLcXWnpN
	HE7ohxjPjJNyg6ShyTWEZffBYVSYyNLI=
X-Received: by 2002:a05:600c:e554:b0:4bd:c1eb:19a1 with SMTP id 5b1f17b1804b1-4bdcf8cd934mr150017705e9.22.1798207564630;
        Fri, 25 Dec 2026 06:06:04 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:06:04 -0800 (PST)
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
Subject: [PATCH v9 05/10] ASoC: ts3a227e: Check microphone bias before arming headset keys
Date: Fri, 25 Dec 2026 15:05:40 +0100
Message-ID: <20261225140546.445667-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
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

Some boards supply the button ladder from another codec. Allow
the machine driver to provide a readiness check and a settling
interval. Check the supply again after settling. An unavailable
supply leaves keys disabled without losing the jack report.

The switch and supplier can resume in either order. Pause reports
before poweroff and restart once both have resumed. Wait for D0
without polling the switch or consuming the I/O retry budget.
Avoid repeating an unchanged jack report when the timer expires.

Cancel stale timers and reset the retry budget on entry to the
bias wait. Ignore dispatched workers until notified.
Wait for the supplier to notify the switch on DSP release. Queue
work from the notifier so DAPM never waits for the switch lock.

Reserve one bounded resample for settling after the final retry.

Sashiko raised ordering and lifetime issues. OpenAI Codex assisted
with code, regression tests and descriptions.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 183 +++++++++++++++++++++++++++++++++---
 sound/soc/codecs/ts3a227e.h |  29 ++++++
 2 files changed, 197 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index a738e8c8f501f..a3857db6cbf72 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -12,6 +12,7 @@
 #include <linux/input.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/notifier.h>
 #include <linux/regmap.h>
 #include <linux/acpi.h>
 #include <linux/workqueue.h>
@@ -32,14 +33,21 @@ struct ts3a227e {
 	enum {
 		TS3A227E_IDLE,
 		TS3A227E_WAIT_CARD,
+		TS3A227E_WAIT_BIAS,
+		TS3A227E_SETTLING,
 		TS3A227E_ARMED,
 		TS3A227E_RETRY,
 	} phase;
 	unsigned int retries;
+	bool paused;
 	bool suspended;
 	struct snd_card *card;
+	const struct ts3a227e_bias *bias;
 	unsigned int wait_shift;
+	struct notifier_block bias_nb;
+	struct work_struct bias_work;
 	bool retry_queued;
+	bool settle_retry;
 	bool bound;
 	int reported;
 	bool online;
@@ -259,13 +267,17 @@ static bool ts3a227e_jack_report(struct ts3a227e *ts3a227e)
 }
 
 /* No subsequent interrupt is guaranteed after a read-to-clear access. */
-static void ts3a227e_recover(struct ts3a227e *ts, int err)
+static void ts3a227e_retry(struct ts3a227e *ts)
 {
-	dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
-	if (!ts->jack || !ts->online || ts->suspended)
+	if (!ts->jack || !ts->online || ts->paused || ts->suspended)
 		return;
 
 	ts3a227e_release_buttons(ts);
+	/* A failed latch read may have acknowledged the final removal. */
+	if (ts->phase == TS3A227E_SETTLING && ts->retries == 3 && !ts->settle_retry) {
+		ts->settle_retry = true;
+		ts->retries--;
+	}
 	ts->phase = TS3A227E_RETRY;
 	if (!ts->retry_queued && ts->retries < 3)
 		ts3a227e_queue(ts, 20 << ts->retries);
@@ -276,6 +288,12 @@ static void ts3a227e_recover(struct ts3a227e *ts, int err)
 		ts3a227e_jack_report(ts);
 }
 
+static void ts3a227e_recover(struct ts3a227e *ts, int err)
+{
+	dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
+	ts3a227e_retry(ts);
+}
+
 static int ts3a227e_enable_keys(struct ts3a227e *ts)
 {
 	unsigned int events;
@@ -307,6 +325,7 @@ static int ts3a227e_enable_keys(struct ts3a227e *ts)
 	}
 
 	ts->phase = TS3A227E_ARMED;
+	ts->settle_retry = false;
 	ts->retries = 0;
 	return 0;
 
@@ -317,8 +336,39 @@ static int ts3a227e_enable_keys(struct ts3a227e *ts)
 	return 0;
 }
 
+static int ts3a227e_arm(struct ts3a227e *ts, bool settled)
+{
+	int ret;
+
+	if (ts->bias) {
+		ret = ts->bias->check(ts->bias->component, !settled);
+		if (ret > 0) {
+			/* Only the supplier should restart a bias wait. */
+			cancel_delayed_work(&ts->key_work);
+			ts->retry_queued = false;
+			ts->retries = 0;
+			ts->phase = TS3A227E_WAIT_BIAS;
+			return 0;
+		}
+		if (ret == -EAGAIN) {
+			/* The supplier is still settling. */
+			ts3a227e_retry(ts);
+			return 0;
+		}
+		if (ret)
+			return ret;
+		if (!settled) {
+			ts->phase = TS3A227E_SETTLING;
+			ts3a227e_queue(ts, ts->bias->settle_ms);
+			return 0;
+		}
+	}
+
+	return ts3a227e_enable_keys(ts);
+}
+
 /* A positive result means the latched keys belong to this accessory. */
-static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
+static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc, bool settled)
 {
 	bool plugged = acc & JACK_INSERTED;
 	bool mic = plugged && (acc & EITHER_MIC_MASK);
@@ -351,7 +401,7 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 		return 0;
 	}
 
-	return ts3a227e_enable_keys(ts);
+	return ts3a227e_arm(ts, settled);
 }
 
 static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled)
@@ -377,15 +427,17 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 
 	changed = events & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT);
 	*handled = changed;
-	if (changed)
+	if (changed) {
+		ts->settle_retry = false;
 		ts->retries = 0;
+	}
 
 	ret = regmap_read(ts->regmap, TS3A227E_REG_KP_INTERRUPT, &keys);
 	if (ret)
 		return ret;
 
 	*handled = true;
-	if (!ts->online || !ts->jack)
+	if (!ts->online || !ts->jack || ts->paused)
 		return 0;
 
 	if (!ts3a227e_card_ready(ts)) {
@@ -401,7 +453,8 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		if (ret)
 			return ret;
 
-		ret = ts3a227e_update_state(ts, acc);
+		ret = ts3a227e_update_state(ts, acc, work && !changed &&
+					    ts->phase == TS3A227E_SETTLING);
 		if (ret <= 0)
 			return ret;
 	}
@@ -459,8 +512,9 @@ static void ts3a227e_key_work(struct work_struct *work)
 	if (delayed_work_pending(&ts->key_work))
 		return;
 	ts->retry_queued = false;
-	if (!ts->online || !ts->jack || ts->suspended ||
-	    ts->phase == TS3A227E_IDLE || ts->phase == TS3A227E_ARMED)
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended ||
+	    ts->phase == TS3A227E_IDLE || ts->phase == TS3A227E_ARMED ||
+	    ts->phase == TS3A227E_WAIT_BIAS)
 		return;
 
 	ret = ts3a227e_process_events(ts, true, &handled);
@@ -485,11 +539,12 @@ static void ts3a227e_restart(struct ts3a227e *ts)
 	bool handled;
 	int ret;
 
-	if (!ts->online || !ts->jack || ts->suspended)
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended)
 		return;
 
 	ts->reported = -1;
 	ts->wait_shift = 0;
+	ts->settle_retry = false;
 	ts->retries = 0;
 	ret = ts3a227e_process_events(ts, true, &handled);
 	if (ret)
@@ -547,6 +602,37 @@ static int ts3a227e_register(struct snd_device *dev)
 	return 0;
 }
 
+static void ts3a227e_bias_work(struct work_struct *work)
+{
+	struct ts3a227e *ts = container_of(work, struct ts3a227e, bias_work);
+
+	guard(mutex)(&ts->lock);
+	if (ts->phase == TS3A227E_WAIT_BIAS && ts->online && ts->jack &&
+	    !ts->paused && !ts->suspended) {
+		ts->phase = TS3A227E_WAIT_CARD;
+		ts3a227e_queue(ts, 0);
+	}
+}
+
+static int ts3a227e_bias_ready(struct notifier_block *nb,
+			       unsigned long event, void *data)
+{
+	struct ts3a227e *ts = container_of(nb, struct ts3a227e, bias_nb);
+
+	/* The supplier may be completing work awaited by DAPM. */
+	queue_work(system_freezable_wq, &ts->bias_work);
+	return NOTIFY_OK;
+}
+
+static void ts3a227e_unsubscribe(struct ts3a227e *ts)
+{
+	if (!ts->bias)
+		return;
+
+	blocking_notifier_chain_unregister(ts->bias->ready, &ts->bias_nb);
+	ts->bias = NULL;
+}
+
 /* ALSA disconnect precedes DAPM shutdown, link exit and widget removal. */
 static int ts3a227e_disconnect(struct snd_device *dev)
 {
@@ -555,6 +641,7 @@ static int ts3a227e_disconnect(struct snd_device *dev)
 	guard(mutex)(&ts->lock);
 	ts->online = false;
 	ts->jack = NULL;
+	ts3a227e_unsubscribe(ts);
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
@@ -568,6 +655,7 @@ static int ts3a227e_free(struct snd_device *dev)
 	ts->card = NULL;
 	ts->online = false;
 	ts->jack = NULL;
+	ts3a227e_unsubscribe(ts);
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
@@ -578,7 +666,8 @@ static const struct snd_device_ops ts3a227e_jack_ops = {
 	.dev_disconnect = ts3a227e_disconnect,
 };
 
-static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
+static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack,
+				const struct ts3a227e_bias *bias)
 {
 	int ret;
 
@@ -597,7 +686,19 @@ static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
 	if (ts->online && ts->jack)
 		ts3a227e_release_buttons(ts);
 
+	ts3a227e_unsubscribe(ts);
+	if (bias) {
+		ts->bias_nb.notifier_call = ts3a227e_bias_ready;
+		ret = blocking_notifier_chain_register(bias->ready, &ts->bias_nb);
+		if (ret) {
+			ts->jack = NULL;
+			ts3a227e_stop(ts);
+			return ret;
+		}
+		ts->bias = bias;
+	}
 	ts->jack = jack;
+	ts->paused = false;
 	ts->buttons_held = 0;
 	ts->reported = -1;
 	ts->wait_shift = 0;
@@ -615,12 +716,13 @@ static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
 	return 0;
 }
 
-static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
+static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack,
+			 const struct ts3a227e_bias *bias)
 {
 	int ret;
 
 	scoped_guard(mutex, &ts->lock) {
-		ret = ts3a227e_bind_locked(ts, jack);
+		ret = ts3a227e_bind_locked(ts, jack, bias);
 		if (ret || !jack || ts->online || !ts->card->registered)
 			return ret;
 	}
@@ -629,6 +731,53 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
 	return snd_device_register(jack->card->snd_card, ts);
 }
 
+/**
+ * ts3a227e_set_bias_jack - register a jack controlling its microphone bias
+ * @component: headset switch
+ * @jack: jack, or NULL to detach
+ * @bias: machine-owned configuration valid until detach
+ *
+ * Return: zero on success or a negative error code.
+ */
+int ts3a227e_set_bias_jack(struct snd_soc_component *component,
+			   struct snd_soc_jack *jack, const struct ts3a227e_bias *bias)
+{
+	if (jack && (!bias || !bias->check || !bias->component ||
+		     !bias->ready || !bias->settle_ms))
+		return -EINVAL;
+
+	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack, jack ? bias : NULL);
+}
+EXPORT_SYMBOL_GPL(ts3a227e_set_bias_jack);
+
+/**
+ * ts3a227e_pause_jack - stop jack reporting while the bias supplier sleeps
+ * @component: headset switch
+ * @pause: true before card suspend, false on card resume
+ *
+ * Return: zero on success or a negative error if the switch cannot stop.
+ */
+int ts3a227e_pause_jack(struct snd_soc_component *component, bool pause)
+{
+	struct ts3a227e *ts = snd_soc_component_get_drvdata(component);
+	int ret = 0;
+
+	guard(mutex)(&ts->lock);
+	if (!ts->jack || ts->paused == pause)
+		return 0;
+
+	if (pause) {
+		ret = ts3a227e_pause(ts);
+		if (!ret)
+			ts->paused = true;
+	} else {
+		ts->paused = false;
+		ts3a227e_restart(ts);
+	}
+	return ret;
+}
+EXPORT_SYMBOL_GPL(ts3a227e_pause_jack);
+
 /**
  * ts3a227e_enable_jack_detect - Specify a jack for event reporting
  *
@@ -642,7 +791,7 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack)
 {
-	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack);
+	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack, NULL);
 }
 EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect);
 
@@ -789,6 +938,10 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 	if (ret)
 		return ret;
 
+	ret = devm_work_autocancel(dev, &ts3a227e->bias_work, ts3a227e_bias_work);
+	if (ret)
+		return ret;
+
 	ret = devm_request_threaded_irq(dev, i2c->irq, NULL, ts3a227e_interrupt,
 					IRQF_TRIGGER_LOW | IRQF_ONESHOT,
 					"TS3A227E", ts3a227e);
diff --git a/sound/soc/codecs/ts3a227e.h b/sound/soc/codecs/ts3a227e.h
index 3565e5931ca63..16cd2dc461173 100644
--- a/sound/soc/codecs/ts3a227e.h
+++ b/sound/soc/codecs/ts3a227e.h
@@ -8,7 +8,36 @@
 #ifndef _TS3A227E_H
 #define _TS3A227E_H
 
+#include <linux/types.h>
+
+struct blocking_notifier_head;
+struct snd_soc_component;
+struct snd_soc_jack;
+
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack);
 
+/**
+ * struct ts3a227e_bias - machine-owned headset button supply
+ * @component: supplier valid until jack detach
+ * @check: sleepable readiness check under the switch mutex, before and
+ *     after settling. The second argument permits repairs only before
+ *     settling. Return zero when ready, a positive value to wait for the
+ *     supplier, or a negative error for bounded retry. Do not call back
+ *     into the switch.
+ * @ready: supplier notification after a positive check can be retried
+ * @settle_ms: minimum time between successful checks, in milliseconds
+ */
+struct ts3a227e_bias {
+	struct snd_soc_component *component;
+	int (*check)(struct snd_soc_component *component, bool repair);
+	struct blocking_notifier_head *ready;
+	unsigned int settle_ms;
+};
+
+int ts3a227e_set_bias_jack(struct snd_soc_component *component,
+			   struct snd_soc_jack *jack, const struct ts3a227e_bias *bias);
+
+int ts3a227e_pause_jack(struct snd_soc_component *component, bool pause);
+
 #endif
