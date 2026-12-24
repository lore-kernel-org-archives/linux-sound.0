Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148083;
	b=jrbg0sL7UDgQBFoE01JhirmP3MZdmaA5xjhdPJfOx1HImhX27PwDnt9QDs4sSYCQE/z7
	 m0MRc8J1+x9wkh0bD6ANIhR0TOo3E/LHqSjGQe26RnVH+Nhg9suELx25xK1oBpNMSGE8k
	 VRqyvc3sxypnsRMGu34lyorm9Jrt8nmQP2Uh5V1oMpM0ehuskafbR691v1cQRxPR+oiLb
	 Pt2G1PvhnYH/N8nspmS0NDufcBehAIfj9idRe4x1ezqwv5X2kJOl6NCNgDcwG/9h70LUU
	 +hz3BOytqhT4ONIu9UX9BJUXtt+ypjmNQlYUVShodpHv2FH5WpQKoQ37Zy7sztuokdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OXS1beko7ta+cp6NCMZRdTlRykd9tMpaXRXmfFmWCBs=;
	b=AJml7JR89iGvWbeHApng/uPlIHTTZ2rzl/CAuuO7/EFI8gLD4HzRHXIPXOvZ1JJKLQpT
	 e8H42n9jRLldN2M61MDsWljCosw3nq26xiCcYUFnK47FtbWss8G4XgOvhbB77sJvMWEUs
	 7S17uxXVgGjDjPQZ11SXBzvrfsB0YDKRjjdCp/eax9X8w4z6F3NOzi5QvV/72A/2YMW1f
	 7UtTKJodUMknoHqi+uH9SBF7G0gQBBn1G2m9rNyQ8dIFl/oairVpMg1mG6xXZGCsQIZbw
	 Bt2idryqh2Oy2pVTCWFWON/I6tGGXPUJMMHJpxr/R0tf+daDXd0qSo5ZR6u2nCwqAHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJsqKi9+;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0A5606A33B
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 21:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C0A5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJsqKi9+
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso25385325e9.1
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 13:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148081; x=1798752881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXS1beko7ta+cp6NCMZRdTlRykd9tMpaXRXmfFmWCBs=;
        b=dJsqKi9+jwSAWAZumgjfLelJrpqzaHDeEa0E6qzYbB4GOgJzBZze/6w8uoGQmpeil6
         gPn9WXoancRSLfgI8OA9pEkMtsk74Sr+1OMk1V7m0DUjnsgj/jXtSMlkMxpMtUTTgPre
         gvit7l6KcYjHqkNbxSjdwryhZhPqjEYWw/GROZlqGtMPohMWgRe8PgpdFJjpKgp26kjj
         ISn25lzNs3wgGYeUXwr97pF0aqYOjigq6Hc7nWRVF+MvAFBknMbzbtaLr3qBGPs/igsW
         g1eQa9YH5ETfSpmqgCb6svAdy8t23YA8Rk9BppGHYPHxCquYpz/gQlDzTMEHRaa36ZRi
         ffeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148081; x=1798752881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXS1beko7ta+cp6NCMZRdTlRykd9tMpaXRXmfFmWCBs=;
        b=hdLx/n+ISEN3l4kRarmck1UbfRLZpVir2tTd0bdC4Th5fLHX2bs0d7j+7kqCOaYGWy
         YI4d2brzTzzkzYtppIbJOLzhFhaPCxqOd1SEZHxuBFJj5+q5zsetU/XYpyH+UMgZKm6c
         N+UaKoCZENn6olPwhQCn2+8j4Fo5tbwCMsmoOKxsxDeack/0+s/VSJyuAnXOp99GYjxf
         eSuxL7rMoYyGmznvBWV5kNv4ALA/TyQvDdCLNGdHrsf7cjCsYUE0LK8V21SuEOjYsk4S
         cj47pa2X/LicrNyb/EOgVdBKNeG9YzpzDP7DLTW6k7W+CKBEiddpxReoQBjWSaNluVIv
         4brw==
X-Forwarded-Encrypted: i=1; AL+hErFUglqz0IECaYKPesHGJjvGq2WTAagq+27+YB159yWYryM9yu9/hoZ98gB92NfaLplDlnW3Rf0xUfQ4tQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+TBwXM2vfzhNTZnIo/42UQT0xKQJa1uS+jskBk9F/2bFo+hdv
	TBlIosSiULjclOp3e9HKicZt1JLVbIX5hyyaTDW5r6HPTRJ4kXKpUrxy
X-Gm-Gg: AZFdTZebaUu6E5fpaGRs44WOWY7Dbjh1orV7jKHdSdvHjGqQsDngYv3pbYpvC5LhBLD
	ubQmMBe2/ftjhUnbPGq5g5GAjbvQD+DrzedH/iYJPU+ID7Bdav95Pq3wuNtHegr7aFWx0VQlza4
	85+LSs6P+P41KOcPxAB45F6LBIKV/1qg8hJ35XZN94BiZAxhbN8hgyCb3OWesIQciu63ScoKnNa
	Rfk1/L5MgWiWN5Sa8yCQlJjQRbeTLYR35PRKDfEFX88wLcVfbT/SuYO67ezzcDGmhFD6ft1+b38
	WRYLqkg5GnJqLPo7iVnTHXrXAjCpGjd0BjGUlwnKNvBAUTK2kvrQchWN3RMEymVLN6RvlAim6QT
	wMoOI1aC72zrkkgKQO/UcUO8Avz8FG2iuI4wQ0O7a6ugWOdJt8CqgRp8lA2G3oYVnJfyro8VsFd
	rYaa/4Xedt2+Agu10W04tAtD/jkx+ubESQ1KUdb9+bpsEQ+HnD3HaABm8vmaUhDkSsvOHJuADpY
	5tH1ytXyz50EcrWiQKoKt16hf1rLA11EBPyt7twyYt5yoGF055IcQiy0tonL0ndlAT0s4R4V5ob
	Btd/Oxjhp9eD3pviLchKmKCfrDJSJUPcJhkfdq5UQfYO+GTHdqnDwB58zc+Ng/+/i/FKY5erLo6
	SDFyOK0V6tO9qstp37cCcuso6EomRZt4eI34=
X-Received: by 2002:a05:600c:8692:b0:4bd:d4b4:caf with SMTP id 5b1f17b1804b1-4bdd522ffa5mr92337395e9.11.1798148080868;
        Thu, 24 Dec 2026 13:34:40 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm321447925e9.3.2026.12.24.13.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:39 -0800 (PST)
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
Subject: [PATCH v5 3/7] ASoC: ts3a227e: Check microphone bias before arming headset keys
Date: Thu, 24 Dec 2026 22:34:23 +0100
Message-ID: <20261224213427.405117-4-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
References: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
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

Sashiko raised ordering and lifetime issues. OpenAI Codex assisted
with code, regression tests and descriptions.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 157 +++++++++++++++++++++++++++++++++---
 sound/soc/codecs/ts3a227e.h |  29 +++++++
 2 files changed, 174 insertions(+), 12 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index f13eda7ac92..df38f309376 100644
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
@@ -32,13 +33,19 @@ struct ts3a227e {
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
 	bool latch_failed;
 	bool retry_queued;
 	bool bound;
@@ -244,7 +251,7 @@ static void ts3a227e_recover(struct ts3a227e *ts, int err)
 {
 	if (err != -EAGAIN)
 		dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
-	if (!ts->jack || !ts->online || ts->suspended)
+	if (!ts->jack || !ts->online || ts->paused || ts->suspended)
 		return;
 
 	if (ts->buttons_held && ts3a227e_card_ready(ts)) {
@@ -297,8 +304,34 @@ resample:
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
@@ -328,7 +361,7 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 		return 0;
 	}
 
-	return ts3a227e_enable_keys(ts);
+	return ts3a227e_arm(ts, settled);
 }
 
 static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled)
@@ -364,7 +397,7 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		return ret;
 
 	*handled = true;
-	if (!ts->online || !ts->jack)
+	if (!ts->online || !ts->jack || ts->paused)
 		return 0;
 
 	if (!ts3a227e_card_ready(ts))
@@ -377,7 +410,8 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		if (ret)
 			return ret;
 
-		ret = ts3a227e_update_state(ts, acc);
+		ret = ts3a227e_update_state(ts, acc, work && !changed &&
+					    ts->phase == TS3A227E_SETTLING);
 		if (ret <= 0)
 			return ret;
 	}
@@ -432,8 +466,9 @@ static void ts3a227e_key_work(struct work_struct *work)
 	if (delayed_work_pending(&ts->key_work))
 		return;
 	ts->retry_queued = false;
-	if (!ts->online || !ts->jack || ts->suspended ||
-	    ts->phase == TS3A227E_IDLE || ts->phase == TS3A227E_ARMED)
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended ||
+	    ts->phase == TS3A227E_IDLE || ts->phase == TS3A227E_ARMED ||
+	    ts->phase == TS3A227E_WAIT_BIAS)
 		return;
 
 	if (ts->phase == TS3A227E_RETRY) {
@@ -460,7 +495,7 @@ static void ts3a227e_restart(struct ts3a227e *ts)
 	bool handled;
 	int ret;
 
-	if (!ts->online || !ts->jack || ts->suspended)
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended)
 		return;
 
 	ts->reported = -1;
@@ -522,6 +557,37 @@ static int ts3a227e_register(struct snd_device *dev)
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
@@ -530,6 +596,7 @@ static int ts3a227e_disconnect(struct snd_device *dev)
 	guard(mutex)(&ts->lock);
 	ts->online = false;
 	ts->jack = NULL;
+	ts3a227e_unsubscribe(ts);
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
@@ -543,6 +610,7 @@ static int ts3a227e_free(struct snd_device *dev)
 	ts->card = NULL;
 	ts->online = false;
 	ts->jack = NULL;
+	ts3a227e_unsubscribe(ts);
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
@@ -553,7 +621,8 @@ static const struct snd_device_ops ts3a227e_jack_ops = {
 	.dev_disconnect = ts3a227e_disconnect,
 };
 
-static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
+static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack,
+				const struct ts3a227e_bias *bias)
 {
 	int ret;
 
@@ -569,7 +638,19 @@ static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
 		ts->card = jack->card->snd_card;
 	}
 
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
@@ -587,12 +668,13 @@ static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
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
@@ -601,6 +683,53 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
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
@@ -614,7 +743,7 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack)
 {
-	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack);
+	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack, NULL);
 }
 EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect);
 
@@ -761,6 +890,10 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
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
index 3565e5931ca..16cd2dc4611 100644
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
