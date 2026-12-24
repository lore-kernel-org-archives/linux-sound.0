Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078821;
	b=pAkaRiO3aQnL41EGPtXwrUdmUQ8Mc4r/mQj1JigdzcRTo18G0knixuldtuALhEwfBwbd
	 iko2+AlDBGjzBLke0CC/U+NlYEiIpynwXZNZ5JFu1pK0daCE5yGYhqEQOINzrSeNPFoFd
	 TZNx+cHJ3WXmGDS4SvgxsvSEgF69BTQprfMUqIZlPJ+A07gKw20JUbKj16ThVhCGw8Xg6
	 asjgRq2gAyV8UVo5ZjM1jnYiac8AkJVB28TEOrZB9uB5ndofYde5BiYEJxHvNPZcOCP1M
	 A0yF7H7SJWsyVIVqUe8ro4IPRG0xYxPh3Y2g1Pcah7LMqec+W0ub1OV8oH1BW79ADpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1CFvrPlhufTWxpH3QDjxGxilmhgGO1ViY0IUJchUUwA=;
	b=nlRY8PEVaLebqSKgfr/u6lPsU+OLO2m4euyDixlWB1C6zcHU2u7GQCiVTYUuwvsAZQN1
	 Dz/pDFwTdQV7RimaoxsdneHD/RK+3CyFkgD4CD6rA8fPsKmxwAR48MnREN8P4OXrG5b4B
	 sjALFjlRFtDTdT8V5cyfih4YWFN7FUDzRRP19lJHoJ4T6kfV5+cTO0xk/Ti6JZuzxaTFH
	 aBS+An5L1rNga45nms3Phbjp5IRnZb8lVSIMzQ/QKIqCW9epKs1DrS+bPU62RF/uDzcFq
	 FMafCKYZjn6m7idGyWYbhh32LcGJ7+lYGcDu0QcUvrX8lbh+kMY3XvJRcltnIhroJTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkcATBA3;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A46606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkcATBA3
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f14f9d6c29so130366f8f.2
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 18:20:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078819; x=1798683619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1CFvrPlhufTWxpH3QDjxGxilmhgGO1ViY0IUJchUUwA=;
        b=hkcATBA378ELJCQNO7PsF4+gC4Km3eUNu30frLQlIwWKaR0qc5jMJn8KopD5nQ6+Xs
         rHOTYgsxwKe55oZeLsWnDg8xEtNA1wi/ZI+SgAXyxBpQeHlx2S+kfWjeFHqZIFH0ahk2
         4yIX/YK5woZaMwrLAI/wByK2rdD0vUByYlUIFemdmzmx70VRoxgOkZJauAxTzubGEYuH
         29Lr0vXVYkj8MUyCu5ADa0KYYAdU6FVxF/81jeQvwcbfphyl0y08y3jgZFkYVx9RNQht
         4+oAASA4WIaa4Ll7y/KY35jY88b1IvJQEYSroGRtsEB8bh61VV0n+MjAtyQEzLBIdMxL
         5z5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078819; x=1798683619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1CFvrPlhufTWxpH3QDjxGxilmhgGO1ViY0IUJchUUwA=;
        b=2w+TdLHVqS062uKc4QgJxMWmZv6I4L7lOBhRrnt0Wg1+Ir/Hut6NXBjmfzQL9U5BX7
         X5m7YDDML+StEWAPXmxI7ni2hdI7FDOhgD/xnx/5J9bV4xX8FF573nzFVydvcbYuzZPx
         wFvLuSv1wZUFS3/WFAtq5IHrV5ld6dI+1xf8mR7fzO3757VdBXo40cz+PzfxnbrConHq
         AT6TT8dS9kA61uRc7o/w53qwkivXJe6mKxiW83dNIDtcc/glKGvKe3hVUSDdinTmkdvs
         VzPXzx3iy6JoeR1lcEgPu7gDA4sPKS2asbiaFm5QUoZlwjsOxbLr+Izr3aKMnrDbqkJF
         mESw==
X-Forwarded-Encrypted: i=1; AL+hErFy1teNA2N29/+mp+Bb6FYM9EkwJsPW0rpvfax28Y4ipMdtn/7LTxkERhaa2D45nebD1I9qrlch/UB3ag==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtn8yh3s9uawrUetJqrCVb05I1vICIb64voYPdlcxr0VUckzvv
	I0NxfJA/h9qAKKe/7F49+nyygRUf02DXDPbFV3Oz1UDJNysMkWwYlCJ6
X-Gm-Gg: AZFdTZc6EhTcDMSgrV3tcF/oGJ8TPfCifEGa+aea48r3bJa44gz8dsx34GnB1PIn7s6
	Dbodrz4rP5W2OWLlYr71DdlUPTk3nlxkFzsD3PvTNGdXn27RAYvE+gSiOVmgiShf3oBzVGvelIZ
	ixdVeLNcYIHtU1OHytWyjj1hw0RJIz2ynKPEj8EWQC0a58NTVx7nH+Y+fwlG2qjP3p4it0QyIHe
	jj11hxhBqsJCR+4vaS56/1blT+cM8WxGVIHEINX5wTEJ5bRUgCXkGG0xAnjPxbIfvicklqrGIXK
	M06QXrgbw5x7tQRnxLZpsAS6DCfRzN3miAwBLyrj+I4DuMtQAA86a02gWwKbCzxhZMRYpqrpdTG
	yy7Li/ormiU1PCq4Z6zN9jM2Dr3UNCTWHOJ8uGgXMWI+/xa1bdWzh/IAr/tkwUla2rfEeKGUk0X
	Opoa8QoKmRRYUim6b0eLB6NzbbBRabjj8slPLhjfT8KeuaLYRGTkdWiDjlf3KPYRsaKLU9oBhqp
	3/hG8Bnr9PRT0XVYCv64vAdXg7S9ByAD7cxiIbGuNXDfFzJEponTxKzNXSDJwAjaeqRixD0zxwL
	5EFe0mIZ4ZkOEPIlTdR0BxRJuvN5cx9gvwzogTZso2iLQX14J5ae5kZtO5fRh5X9BNJxvbEY946
	isAynJGwu/K3PZGcLA78UqyEBIuD/JfK3t10=
X-Received: by 2002:a05:6000:186d:b0:4f1:4b35:6d8f with SMTP id ffacd0b85a97d-4f14b356e86mr4122912f8f.5.1798078819540;
        Wed, 23 Dec 2026 18:20:19 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm7720544f8f.29.2026.12.23.18.20.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:20:18 -0800 (PST)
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
	dmitry.torokhov@gmail.com
Subject: [PATCH v4 3/6] ASoC: ts3a227e: Check microphone bias before arming headset keys
Date: Thu, 24 Dec 2026 03:20:01 +0100
Message-ID: <20261224022004.1746487-4-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
References: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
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

Wait for the supplier to notify the switch on DSP release. Queue
work from the notifier so DAPM never waits for the switch lock.

Sashiko raised ordering and lifetime issues. OpenAI Codex assisted
with code, regression tests and descriptions.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 143 +++++++++++++++++++++++++++++++++---
 sound/soc/codecs/ts3a227e.h |  23 ++++++
 2 files changed, 157 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index 26629f63e..c155c9764 100644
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
@@ -297,8 +304,30 @@ resample:
 	return 0;
 }
 
+static int ts3a227e_arm(struct ts3a227e *ts, bool settled)
+{
+	int ret;
+
+	if (ts->bias) {
+		ret = ts->bias->check(ts->bias->component, !settled);
+		if (ret > 0) {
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
@@ -328,7 +357,7 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 		return 0;
 	}
 
-	return ts3a227e_enable_keys(ts);
+	return ts3a227e_arm(ts, settled);
 }
 
 static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled)
@@ -364,7 +393,7 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		return ret;
 
 	*handled = true;
-	if (!ts->online || !ts->jack)
+	if (!ts->online || !ts->jack || ts->paused)
 		return 0;
 
 	if (!ts3a227e_card_ready(ts))
@@ -377,7 +406,8 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		if (ret)
 			return ret;
 
-		ret = ts3a227e_update_state(ts, acc);
+		ret = ts3a227e_update_state(ts, acc, work && !changed &&
+					    ts->phase == TS3A227E_SETTLING);
 		if (ret <= 0)
 			return ret;
 	}
@@ -432,7 +462,7 @@ static void ts3a227e_key_work(struct work_struct *work)
 	if (delayed_work_pending(&ts->key_work))
 		return;
 	ts->retry_queued = false;
-	if (!ts->online || !ts->jack || ts->suspended ||
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended ||
 	    ts->phase == TS3A227E_IDLE || ts->phase == TS3A227E_ARMED)
 		return;
 
@@ -460,7 +490,7 @@ static void ts3a227e_restart(struct ts3a227e *ts)
 	bool handled;
 	int ret;
 
-	if (!ts->online || !ts->jack || ts->suspended)
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended)
 		return;
 
 	ts->reported = -1;
@@ -521,6 +551,35 @@ static int ts3a227e_register(struct snd_device *dev)
 	return 0;
 }
 
+static void ts3a227e_bias_work(struct work_struct *work)
+{
+	struct ts3a227e *ts = container_of(work, struct ts3a227e, bias_work);
+
+	guard(mutex)(&ts->lock);
+	if (ts->phase == TS3A227E_WAIT_BIAS && ts->online && ts->jack &&
+	    !ts->paused && !ts->suspended)
+		ts3a227e_queue(ts, 0);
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
@@ -529,6 +588,7 @@ static int ts3a227e_disconnect(struct snd_device *dev)
 	guard(mutex)(&ts->lock);
 	ts->online = false;
 	ts->jack = NULL;
+	ts3a227e_unsubscribe(ts);
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
@@ -542,6 +602,7 @@ static int ts3a227e_free(struct snd_device *dev)
 	ts->card = NULL;
 	ts->online = false;
 	ts->jack = NULL;
+	ts3a227e_unsubscribe(ts);
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
@@ -552,7 +613,8 @@ static const struct snd_device_ops ts3a227e_jack_ops = {
 	.dev_disconnect = ts3a227e_disconnect,
 };
 
-static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
+static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack,
+			 const struct ts3a227e_bias *bias)
 {
 	int ret;
 
@@ -567,7 +629,19 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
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
@@ -585,6 +659,53 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
 	return 0;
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
@@ -598,7 +719,7 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack)
 {
-	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack);
+	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack, NULL);
 }
 EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect);
 
@@ -745,6 +866,10 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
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
index 3565e5931..3204577a0 100644
--- a/sound/soc/codecs/ts3a227e.h
+++ b/sound/soc/codecs/ts3a227e.h
@@ -11,4 +11,27 @@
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
