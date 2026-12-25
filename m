Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166827;
	b=EvoeHvfkrldhn1Ye3fr55Bba8Vm2bdDfGztEXZihMTf4wbZq3bpA1KOnHK/7x/BolCVu
	 1RWryyeL1fFDr/GTV1F0Zz5EZIeMsQE9NK3qt8nwmA2mgAvjc3ywZiaDMv3ges84LScnw
	 +Q1Q8swh8ISknoLQUL6PbQ2l3qOhOAY+AW1CIRxk4sej6MdQi41EOyig84Rg/YX97s93c
	 ZcOqvkqavhWBF4pE4k2vWLo4np/U1BHzJ/GXUA2ZN0B0+1JYEIfzsvOH/p2cCqk7wdat2
	 qc/yanY2yJLxcHppC1Yh+DaZTp1DJX6boY4kgt9V4y7TzcpfLznoyq9xruNVSbliEVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zoBsFlxmwCt3M5a3gUnTugfBhZV3t95T2xwMc4VWKHw=;
	b=Xd/UF/W2S7PqukpEL/BG57rgKdRaMBaY6LWTIOta44azIycp1h8YKtsgg77kvJPwa76M
	 FKoZpX/V5ClCMqJBZh0SqoW9BI0UVHCHP9ZFlliln7S368MrwhF4b24oPim8MyywGxpUk
	 XztETdzPlDkDV8anvai47wbkKUD1L4Cj9hf11Wi0c8HVl6HrMkJMQlbBn22uwWsiUqui5
	 /jdTXotdGu2s5AXgBN4ReFpUFrNm6KMZrfuxeXUhqwqGk5QhYNPoG1Ha/YQmeW72WOWye
	 UHJK3cQHMP6nvr5nRdjHLcFV7vgdJCf5cCqe6FlWh/7lfjv+ItiWB1aUeA/3WYKMoOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p39b4+xx;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E1C606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 02:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E1C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p39b4+xx
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso2122918f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 18:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166825; x=1798771625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zoBsFlxmwCt3M5a3gUnTugfBhZV3t95T2xwMc4VWKHw=;
        b=p39b4+xxi+8Lg3xFDrEnllUjI6E/elnbxdjEHc39+28y+UTh3B+mWpAM4btUuy+GRz
         PtOlCxRUqHqyIXWhmcERd2CURhUVk8hBChCiduib3CDxIKKMnqIaTdLzMtxJX7AKY0ls
         kGtgoxFCyWX2oHbSIwE0mREAAtm/ff2sgqxPhm67v7yzp3f2h/rjK2aPfa8fFxXk2HlE
         ObuHDNlotogk91xYm7Fv2ufyGdD3hTW7jEBf49QhZN1mwTvVdD0nWH5mvL+VD221x7Nl
         lCASKyZBi+0ywgfyXRV2h3lCZW6/d2ryia9la8MNYDN7Xcmu0DBYhpN6BsVxWwJzfHPQ
         tKDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166825; x=1798771625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zoBsFlxmwCt3M5a3gUnTugfBhZV3t95T2xwMc4VWKHw=;
        b=fvgQRjRqKEI4Xb6v4Bx/vQeb+S3LO6ni+fKTskt0vYGzK9JxB7fMA+WNiZ/2xOqO8C
         Th/td3eEfgdFEGSllvxBUJJqHgaPKzHWZ18pRmI5IUmkEIDZbdV8WwLo+vYpbXj/+MDG
         8XVM8m0xTL6EP8GCRbAwsFe/GU9IVHw/S93KLYZhUn6e2VxeZCn4LDQsHeAv4LiVcWYA
         /8A6OSa6+ox+TR+a0zlNYVJccQrJobxlZ6X9g5IprfRFTRexgfO1FbJ5+kww2U1TuFRP
         D/SgW6m23DEzdixR2A2TyHo9JLl7xCEdNXfRlKfpeMCIBMPTzJ2t0onDmKl7dDy8flIU
         7GMQ==
X-Forwarded-Encrypted: i=1; AL+hErHxQNE6tZo4ff9JToCs7c5lU5JnlTnjoV5BS5nCx6KFZCAlG+F/UQYFkEHFLfnH/ajpYYWgfkQmuOM7uQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHWqrdl65AiyWA4qUgGhbzRwtvsI180/Oe7woQOnoQgMB4X6fnF
	qv/5RcDHzDhS8ge1kVD9LJrCNrDjcdBBRvO3AR09STlNKmFNOLvulPjs
X-Gm-Gg: AZFdTZeAhvVW1d7R0SXYtaKoUr8/3kahLBVQM5TJaWq2z1VJ+rSjfa+ZLhqZxfF8Ur8
	+xmGKSw5MYU4Bm3gf0Jz+XyheApURzjdUqwggkwyIx79sMuglgBoO/rGFk9tF6xTznQ6Msyjl+8
	Kvpz4eh9AyO1oG9H8mjRkr1t9nzxMJABPaDWDNGjwX5R8k57ncKVesBxMhL5JmFAKzzQ/18Fzy9
	+WFl+s6YwzQ7tbn4HNhTKX4QLFApwzIZ7+y5ysrY1i802iTBwT2OHFYBEulP1pXyqQrD0kfIVpa
	Sb7Yy+gbk1wiHg+hDo7mNY/hdP2EomyNZyDnV7IDwnfH0+1KdPbKIQX4nUSfS7LcckujOrawH2f
	Ib9c1IbA2zT4pa4qvJX/QxhdP3wlXG6GWSXS5VtW6JcNPyRArMmyQ+WF2fhuFvYHbkYKaUImWau
	62yIN9cH25NMi/FzNlBFs36sBSGvESVbqE7lSyI5kZnYwL7E+Ua3VJOLF8B7C07Rnc94902J4tS
	g96nqHNRPDzW0t8o98ag9AQSY9IAY5Gtij2o1CGVHtsDavCVd8Qp2sK46N7dPNPUmHTY9Z9N0Mv
	6kftkI/0SNoUp1+/uctXYUyKVoPDyLMFZU7P9iaNqBJkorYUZuSoKUw5rF+J6RYJ4k6jQyIV8hW
	0RCDwi34CSRo3K2ot1m6fyy9xq3onM0ZN/Nkj
X-Received: by 2002:a05:6000:2613:b0:4f1:4fa2:a7e5 with SMTP id ffacd0b85a97d-4f14fa2a8a8mr5954741f8f.19.1798166824825;
        Thu, 24 Dec 2026 18:47:04 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm41488697f8f.56.2026.12.24.18.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:47:03 -0800 (PST)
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
Subject: [PATCH v8 05/10] ASoC: ts3a227e: Check microphone bias before arming headset keys
Date: Fri, 25 Dec 2026 03:46:36 +0100
Message-ID: <20261225024641.786815-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
References: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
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
 sound/soc/codecs/ts3a227e.c | 171 +++++++++++++++++++++++++++++++++---
 sound/soc/codecs/ts3a227e.h |  29 ++++++
 2 files changed, 186 insertions(+), 14 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index a9b37c59d58d8..b9cb0c08bbf25 100644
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
 	bool retry_queued;
 	bool bound;
 	int reported;
@@ -259,10 +266,9 @@ static bool ts3a227e_jack_report(struct ts3a227e *ts3a227e)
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
@@ -271,6 +277,12 @@ static void ts3a227e_recover(struct ts3a227e *ts, int err)
 		ts3a227e_queue(ts, 20 << ts->retries);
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
@@ -312,8 +324,39 @@ static int ts3a227e_enable_keys(struct ts3a227e *ts)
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
@@ -344,7 +387,7 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 		return 0;
 	}
 
-	return ts3a227e_enable_keys(ts);
+	return ts3a227e_arm(ts, settled);
 }
 
 static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled)
@@ -378,7 +421,7 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		return ret;
 
 	*handled = true;
-	if (!ts->online || !ts->jack)
+	if (!ts->online || !ts->jack || ts->paused)
 		return 0;
 
 	if (!ts3a227e_card_ready(ts))
@@ -391,7 +434,8 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		if (ret)
 			return ret;
 
-		ret = ts3a227e_update_state(ts, acc);
+		ret = ts3a227e_update_state(ts, acc, work && !changed &&
+					    ts->phase == TS3A227E_SETTLING);
 		if (ret <= 0)
 			return ret;
 	}
@@ -449,8 +493,9 @@ static void ts3a227e_key_work(struct work_struct *work)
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
@@ -475,7 +520,7 @@ static void ts3a227e_restart(struct ts3a227e *ts)
 	bool handled;
 	int ret;
 
-	if (!ts->online || !ts->jack || ts->suspended)
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended)
 		return;
 
 	ts->reported = -1;
@@ -534,6 +579,37 @@ static int ts3a227e_register(struct snd_device *dev)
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
@@ -542,6 +618,7 @@ static int ts3a227e_disconnect(struct snd_device *dev)
 	guard(mutex)(&ts->lock);
 	ts->online = false;
 	ts->jack = NULL;
+	ts3a227e_unsubscribe(ts);
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
@@ -555,6 +632,7 @@ static int ts3a227e_free(struct snd_device *dev)
 	ts->card = NULL;
 	ts->online = false;
 	ts->jack = NULL;
+	ts3a227e_unsubscribe(ts);
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
@@ -565,7 +643,8 @@ static const struct snd_device_ops ts3a227e_jack_ops = {
 	.dev_disconnect = ts3a227e_disconnect,
 };
 
-static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
+static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack,
+				const struct ts3a227e_bias *bias)
 {
 	int ret;
 
@@ -584,7 +663,19 @@ static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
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
@@ -602,12 +693,13 @@ static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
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
@@ -616,6 +708,53 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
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
@@ -629,7 +768,7 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack)
 {
-	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack);
+	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack, NULL);
 }
 EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect);
 
@@ -776,6 +915,10 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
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
