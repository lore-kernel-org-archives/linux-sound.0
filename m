Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223870;
	b=srjc++PBrD7G6/F0PenE8iczf5/o6cXTWnCwHjbLgBGIl7fyKErP3IXkC79/7G6CKgdl
	 XPon1lHNdls2nNWmXrHcXg7MRINjWvEKdZhnZwPsV4MCE6XNe7J2PsEHpF0Zqr0X+cZvI
	 TwwRLqs5u93JdPT2EdbQC747FIi262k9OKKX9H/z3P7b106XLD4Kbgx9W8x7ILnuu238R
	 UxDfsc5aenh9ODKm+AdBjVRGflz2Ie4dldXQfyIcy8PJb/FURpvc7Pc++FakW/7PbZF3x
	 7OpDMvKSsFSz/7u5pdOHeGN4XM+FhL5W+rpy7McRvHS/dfQol8VG/6kThaSDO3+sHQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gsbh5a7Qox0Rm0J6gaO+N1+PTF4JEkiW9xeWvdRlTRQ=;
	b=gXrcBVCbaP0yKBLjFHxGE7fEphZxfbctEJESQu0OYRfs9NPbq9FNe/lx5WDL9IfDNr/x
	 dFZoTwG9y1BGuroDXwnQsmaRlwWDJtiHJGkEVHY19k0KAPN/lfqXJRCYyl+HLXeIy3rhD
	 9BBGYv1hANaMwSAJJnivY8CDSDuMN9FVt5ecw/f0y3fcLnbs9HYRkJ5SfV+xIirT1ZpS6
	 IdiS1lTUK8OlO8S5ahAEVUTSqVI+nspJFK/Ki3UXvx8yPDShjVnXi8Cu81FI9g7bAZ1sv
	 eiD+bmMGoMFIKZ2D+FMBLWsBp8LUU1vGwRxPBje9G1F0LRr1lhoFV4yx/AzvV6HXSOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+RhEAGh;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093B9606A323
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 18:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 093B9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+RhEAGh
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1379695f8f.3
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 10:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798223868; x=1798828668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gsbh5a7Qox0Rm0J6gaO+N1+PTF4JEkiW9xeWvdRlTRQ=;
        b=M+RhEAGhUCsqYZi4GYBbpzzVoySIsf7Qhg+ta2vElLFAJFwumC17rgTBzY/UxivFxU
         /ILPIHpYyBA78UbkdRA0mttB3gBeOlsBwhuOxYes7BtIy2uWZbjie/NB2dWtDfWeJkky
         JQqbg9oUeEUpM/6LzzSA+FzIFdIlN2338+KbFCXYXxAHWqYnSwGXLTQ/AROU7ZbJCiv6
         +B8YoXuRu2AHl0IYM0CdE7/4Rc44arwZYdC2DzoItjzJVtNMufySazwJ0Ii8d1F9B7Db
         YVQLWZOI8r7s0KSoIbl6czPD3BpdV2MTjgQBgTTx4wD4YVTcxd+uUbTO5RWmYQAmeJNu
         eqvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798223868; x=1798828668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gsbh5a7Qox0Rm0J6gaO+N1+PTF4JEkiW9xeWvdRlTRQ=;
        b=M3VsgdAvzRvBToM/3508e0810/pWbVpzf1nhygflT8cET+IiXdQxs6h+EQ7Aba7Mg3
         JU0d3i69GyS9nG//klb8dusL6hGm4W3J9scNCRr5di9HEpmxIjBTrUPaLX4CFMYcswYI
         jt5DieRvfFiVDx7soP7nlV8q5YyQRRPi3au4ia8yw6AY6QuHY4xJct7qXXQ8zPLVrSPk
         xnUEH0rokZr0UtBsmRX2C6v0OmuswREt58PR3J+n2o8PEojbrvTN/WneMDiEusumC09o
         LAlzy3RheIx/yaUGqCl6ksxb2qtWYQvWhLFiNntmfyLlLe2JV/rsYtn6MiDwtaLnrBBY
         njNg==
X-Forwarded-Encrypted: i=1; AL+hErFMyxLTdM+T7ze8YVhfzwMysPG8redc4pRnG96o0gpLx0r/T9DatxHBvXPVT46KGTWLT435LHG76FVTSQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQnKeix/I0sxMlwNQjNRo+sz/4X67F2YoK7cT1xxR8qmVveOjy
	pesEPRsy6ohyj5kh1cgi67bL31kaFrXv/tcR61fOIMrooqMK4ToolZHD
X-Gm-Gg: AZFdTZex/52L7AFJWj0rWnWCvP2gY3u9p4qLH89I+u20UeWZzZgWtX0lutynOF6xs9O
	Gf8aIRsHSCrIa7UEothuXBMM8GqKMO6wxpeqMgMpSk6LadtLpxscI9Jjg3+5dYCgGEe8IQ8VFG0
	pO+pFw6awGWDK0D9p+05CoVgHj6liSZAJB+rnffsdWHX4+xJuUW9nGYqOb0WEJHOWEuNa+K94D1
	gckv4h9T+dVbX3tNEmXBZgt8N792Rrb99cgLo9fhprkv3+4MohMLHeeUSp/U9bNFwM2+n5SVIAo
	yTMh7q10/4ZMCsA2kvS9Yn86KdGLRfsHDbcMHxqJUogjZ/x/XWhKiir5igV/Bgx5ZkOpaT09zaw
	lke3mhtb/bSi/28l0J3s1E7qh/CWAI964Q3a8VD41b3dLoXJK4Ykj0XyyV+3YIYGri1E0mm1PjN
	wQ1UcjeVIgjlt7NFREluT309l3N+YFgD7LCPPBEKL+6weBaf+VS8tC75y8oHEbNpl/EZWwjCnzr
	KeIhppgU6LtnklUDnJXoSGkgZHaYgRRGSWoprfW9+k6pZBb4SMoYb/Zi5OiY7cFNrZyNdbEloto
	kUT4d4R2m8bxWj/DP8SOX4rN/7GzhDayTv8Jk7LRPFR0naYlxEPws7MmI0GvVLUUQCMIMFXrqZG
	TSfmka2Yo18HR9QgWzqh4jmedQE6VYE3IJRI=
X-Received: by 2002:a05:6000:18a5:b0:4f1:5c65:3444 with SMTP id ffacd0b85a97d-4f15c653761mr3029358f8f.16.1798223868206;
        Fri, 25 Dec 2026 10:37:48 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:fc8e:8753:f467:f494:bc6d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm13119646f8f.2.2026.12.25.10.37.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:37:47 -0800 (PST)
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
Subject: [PATCH v10 05/10] ASoC: ts3a227e: Check microphone bias before arming headset keys
Date: Fri, 25 Dec 2026 19:37:23 +0100
Message-ID: <20261225183728.805928-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
References: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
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
 sound/soc/codecs/ts3a227e.c | 175 +++++++++++++++++++++++++++++++++---
 sound/soc/codecs/ts3a227e.h |  29 ++++++
 2 files changed, 190 insertions(+), 14 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index efd401a2107de..e6c086771d950 100644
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
 	bool pending_report;
 	bool resampled;
@@ -283,13 +290,14 @@ static void ts3a227e_done(struct ts3a227e *ts)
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
+	if (ts->phase == TS3A227E_SETTLING)
+		ts3a227e_reserve_retry(ts);
 	ts->phase = TS3A227E_RETRY;
 	if (!ts->retry_queued && ts->retries < 3)
 		ts3a227e_queue(ts, 20 << ts->retries);
@@ -301,6 +309,12 @@ static void ts3a227e_recover(struct ts3a227e *ts, int err)
 	}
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
@@ -346,8 +360,39 @@ static int ts3a227e_enable_keys(struct ts3a227e *ts)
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
+			ts3a227e_reset_retries(ts);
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
@@ -364,6 +409,8 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 	}
 
 	ret = ts3a227e_disable_keys(ts);
+	if (ret && settled)
+		ts3a227e_reserve_retry(ts);
 
 	/* Run bias notifiers even if the subsequent key enable fails. */
 	ts->plugged = plugged;
@@ -379,7 +426,7 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 		return 0;
 	}
 
-	return ts3a227e_enable_keys(ts);
+	return ts3a227e_arm(ts, settled);
 }
 
 static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled)
@@ -420,7 +467,7 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		return ret;
 
 	*handled = true;
-	if (!ts->online || !ts->jack)
+	if (!ts->online || !ts->jack || ts->paused)
 		return 0;
 
 	if (!ts3a227e_card_ready(ts)) {
@@ -436,7 +483,8 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		if (ret)
 			return ret;
 
-		ret = ts3a227e_update_state(ts, acc);
+		ret = ts3a227e_update_state(ts, acc, work && !changed &&
+					    ts->phase == TS3A227E_SETTLING);
 		if (ret <= 0)
 			return ret;
 	}
@@ -494,8 +542,9 @@ static void ts3a227e_key_work(struct work_struct *work)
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
@@ -520,7 +569,7 @@ static void ts3a227e_restart(struct ts3a227e *ts)
 	bool handled;
 	int ret;
 
-	if (!ts->online || !ts->jack || ts->suspended)
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended)
 		return;
 
 	ts->reported = -1;
@@ -582,6 +631,37 @@ static int ts3a227e_register(struct snd_device *dev)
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
@@ -590,6 +670,7 @@ static int ts3a227e_disconnect(struct snd_device *dev)
 	guard(mutex)(&ts->lock);
 	ts->online = false;
 	ts->jack = NULL;
+	ts3a227e_unsubscribe(ts);
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
@@ -603,6 +684,7 @@ static int ts3a227e_free(struct snd_device *dev)
 	ts->card = NULL;
 	ts->online = false;
 	ts->jack = NULL;
+	ts3a227e_unsubscribe(ts);
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
@@ -613,7 +695,8 @@ static const struct snd_device_ops ts3a227e_jack_ops = {
 	.dev_disconnect = ts3a227e_disconnect,
 };
 
-static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
+static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack,
+				const struct ts3a227e_bias *bias)
 {
 	int ret;
 
@@ -632,8 +715,20 @@ static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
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
 	ts->pending_report = false;
+	ts->paused = false;
 	ts->buttons_held = 0;
 	ts->reported = -1;
 	ts->wait_shift = 0;
@@ -651,12 +746,13 @@ static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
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
@@ -665,6 +761,53 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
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
@@ -678,7 +821,7 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack)
 {
-	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack);
+	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack, NULL);
 }
 EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect);
 
@@ -825,6 +968,10 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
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
