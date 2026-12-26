Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298447;
	b=kiDLHglqV46o9FjCF/OVjLzouvGSoSeyGO14cC6Zv4MjPN6UFf/XmhHxnekC2YJYMh70
	 WgROwu/sj2H2HLPtEFllYLZeMRp+hZoryNVVAotQtNwMvifiKCPLcXeT1NNrqQP6d8LVF
	 ZYI/S3Yl+QOeTh0DEAeva9vmRGx3A5AGu8VZsEB4qUGV0Fszn1wZMMoLlTdckQZZK9EYO
	 12doW9Gk3MRMpLiV0s5G2t3MXixeF3seCeGJtslR6pni1voev0pvwmL5A0Y0MvjqcManq
	 s+TrKvdVeoMAi6ZzhKkoQot9vYDOvtHMVT9Plw5XHoG0fCWeZw5mv7IUw5sQ2Mc2qlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rfmC8Y+spfGjbbeNOEwcDJsSB5pBhBtveV4jvTwSyRI=;
	b=atTcdjgS4p0fKovQUxoKhwt0B73zk4eRFolLZuF7XTQJGwIqr/++ZQ5/8NYchlx+UMqr
	 UV0+5VdSi/n6sWRxsDYhHuKfvsRdrb75ZtLmGKxsJgYYPVsetzRYKVGY4xknKBUSeVoIb
	 CPhp+pXx7i4XKDjcEAgnfYSp47lm3CHTi4SmGvsIm7I4uAlTdDnRZNJ5O2VUD6aT7oKff
	 BVzOYeILk3eHdDimXg9lBJeM3mJ2izjjzXmySM1Z6rgaHvry+leOFwhLTc32jueMaYq8Q
	 B8CpwTxah0+ds127zZA0y8H1GP7IDagSWmk1Rq6pzQ29gY3Wx70sYFx+lYV6vDpkTxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XV6Qrfhs;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6828606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 15:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6828606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XV6Qrfhs
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so21518365e9.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 07:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298445; x=1798903245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rfmC8Y+spfGjbbeNOEwcDJsSB5pBhBtveV4jvTwSyRI=;
        b=XV6QrfhsbX1giENTlYaJZKdojerl6UEDY4E4LSAMvzT7qduOSod50JiMPVgDztTb56
         QH36PMYUbOfBffl8N5jQUVu2mM7pGnllrEHa5lI9KwGNRxKQEpp6vf2ExulqDSDcDu3U
         7ib551phsNErqyhi0e16OCSGSJEywJrR9rvXe3nPBZu9gq1e5LOe6ozTPzgmMRYef/fx
         k6QOhT6m/eOWLNuTYi6uzgP/xC24DhDZjZquA9x9rOwdfnQ2IhZsl+VqWthw9OUUeEBm
         MzK79WSvZCkgRdXl5RScWJGMDptHsD5WxfbJ7m7LdI5nMP+xOf8ZWJeEvlXCfrhGWwvp
         ePVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298445; x=1798903245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rfmC8Y+spfGjbbeNOEwcDJsSB5pBhBtveV4jvTwSyRI=;
        b=a4VgAeL9ATDTOZngY9X9xJmnhEnobV4d19TE7eF/MKtH51+v2aWlA3OO6pU7zEHyRS
         jJKsSRwQLDkUKKevEx/7SkqUHTqRTw2UKL81zEk7uX8ct0ffP2KufoaCujSvfGTQv35O
         nT54uRwNDidq3lJnuZe4PH7GNXS/WKnkI2Jqm/UthxFYVbG0I3tE36SLST4jn0ilgmgI
         xwOJ8ozzRLAEUk1iptyEeO3QJbI/zmf/zJBB5xgxReFG9Ixl33up28J4SzxmqgVKuS5P
         MbZSt7VSt2dSdv4ZRPJtZ0MyHQB3FwxmnTIlx86Qd6HiKR8R7i7wxfKcpaRmCuc4wz9N
         aabg==
X-Forwarded-Encrypted: i=1; AL+hErEfYXVVGepv0PLGbqJCL7J2JgGTkVXFD8sNOLG2SIZvtRw59da5LqhzOnrICzQ9aWbEeqGVJ4wGyjJpwg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7ENDXE//Tir9y0JUWPQmPW14Zh1MuMbfgSuiekwIszUaOYcop
	1icEEVqFLammLkWw1aiY/glBil6vwKGPCaYBihph59riapj7PNuj/eFM
X-Gm-Gg: AZFdTZc8nR8oNvOuwaYz8DaonXhJMMl0emmxAnabAB1qYS+lsHBvELDAaeOIR34Jr+S
	qOaUkPyvex2CDVjawgbcgfWVJz7gCDbfhAjmhuZRY+HjaP/TGl5ixV6oShCZCnlZTHAU4lwZhk6
	iSD7XI/LuznOyPennb6hYNfArQPKQY8OGUs28C34LySjQ0r5oLoMP3pI51PwMXkUkSJZQsv+FTb
	U4ww3cqegGqoHUsve/fZBD9snc2FS1nPTDLQpD+CcQKZauSvJCXKPxBYL4q+UzxHT5Gri9JoPnp
	h+OZ3VX/Px0blf/R2SlhrVsdfJhekRg9sMiv+ls0d4KdupvGmZAAtxfoXbqlYLkzzIQqNntFzsj
	s3BxXYrR71mjLDksOQp0Ev6/0wGeH+LrACpuhmTMaUZsALId7LrBaTd/qs0cuIMhGn6yHhEQfxD
	txI8Z1X7GQvxH0eIrGm+UbmOt0nkG+JjhpLhe4fPnjSx4jL0KGN1jb9orgMrGofULq0kTcdIvS7
	WaqoFpiQ1V9asBUL2hbqHJhsYFjKbtOWFIQeWSYqQOr4F92y/rbvNjiQcBJQj1NwVbeF23gttZl
	HxBynuLSAcTaEwTF6Wx3OY/bs9l+eVlnz4zQiHCdwBnq5kgV53QPjGywKGZsrMZmj94SntKk/sn
	/Lm37GJSp7phCMr0pUsKWFHY27h7cjouOZg==
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr246691965e9.34.1798298445124;
        Sat, 26 Dec 2026 07:20:45 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:44 -0800 (PST)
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
Subject: [PATCH v16 05/11] ASoC: ts3a227e: Check microphone bias before arming headset keys
Date: Sat, 26 Dec 2026 16:20:21 +0100
Message-ID: <20261226152027.1039334-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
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

Cover bias errors and failed key writes with the final settling
retry. Let IRQ recovery handle a supplier returning -EAGAIN.

Sashiko raised ordering and lifetime issues. OpenAI Codex assisted
with code, regression tests and descriptions.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 171 +++++++++++++++++++++++++++++++++---
 sound/soc/codecs/ts3a227e.h |  29 ++++++
 2 files changed, 186 insertions(+), 14 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index ec1ee8699723cce7666d8ab4e33bff049f8a7e49..46bedfce38e4819cd64e0a6749728001e96671fc 100644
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
@@ -32,12 +33,18 @@ struct ts3a227e {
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
 	struct snd_soc_jack_detector detector;
+	const struct ts3a227e_bias *bias;
+	struct notifier_block bias_nb;
+	struct work_struct bias_work;
 	bool retry_queued;
 	bool pending_report;
 	bool resampled;
@@ -272,13 +279,14 @@ static void ts3a227e_done(struct ts3a227e *ts)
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
@@ -290,6 +298,13 @@ static void ts3a227e_recover(struct ts3a227e *ts, int err)
 	}
 }
 
+static void ts3a227e_recover(struct ts3a227e *ts, int err)
+{
+	if (err != -EAGAIN)
+		dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
+	ts3a227e_retry(ts);
+}
+
 static int ts3a227e_enable_keys(struct ts3a227e *ts)
 {
 	unsigned int events;
@@ -342,8 +357,34 @@ resample:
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
@@ -359,6 +400,9 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 			return 1;
 	}
 
+	/* Cover every failure through the final bias and enable checks. */
+	if (settled)
+		ts3a227e_reserve_retry(ts);
 	ret = ts3a227e_disable_keys(ts);
 
 	/* Run bias notifiers even if the subsequent key enable fails. */
@@ -375,7 +419,7 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 		return 0;
 	}
 
-	return ts3a227e_enable_keys(ts);
+	return ts3a227e_arm(ts, settled);
 }
 
 static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled)
@@ -418,7 +462,7 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		return ret;
 
 	*handled = true;
-	if (!ts->online || !ts->jack)
+	if (!ts->online || !ts->jack || ts->paused)
 		return 0;
 
 	if (!ts3a227e_card_ready(ts)) {
@@ -433,7 +477,8 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		if (ret)
 			return ret;
 
-		ret = ts3a227e_update_state(ts, acc);
+		ret = ts3a227e_update_state(ts, acc, work && !changed &&
+					    ts->phase == TS3A227E_SETTLING);
 		if (ret <= 0)
 			return ret;
 	}
@@ -491,8 +536,9 @@ static void ts3a227e_key_work(struct work_struct *work)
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
@@ -505,7 +551,7 @@ static void ts3a227e_restart(struct ts3a227e *ts)
 	bool handled;
 	int ret;
 
-	if (!ts->online || !ts->jack || ts->suspended)
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended)
 		return;
 
 	ts->pending_report = false;
@@ -566,6 +612,37 @@ static void ts3a227e_ready(struct snd_soc_jack_detector *detector)
 	}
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
 static int ts3a227e_disconnect(struct snd_soc_jack_detector *detector)
 {
@@ -574,11 +651,13 @@ static int ts3a227e_disconnect(struct snd_soc_jack_detector *detector)
 	guard(mutex)(&ts->lock);
 	ts->online = false;
 	ts->jack = NULL;
+	ts3a227e_unsubscribe(ts);
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
 
-static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
+static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack,
+				const struct ts3a227e_bias *bias)
 {
 	int ret;
 
@@ -597,8 +676,20 @@ static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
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
 	ts3a227e_reset_retries(ts);
@@ -614,11 +705,59 @@ static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
 	return 0;
 }
 
-static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
+static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack,
+			 const struct ts3a227e_bias *bias)
+{
+	guard(mutex)(&ts->lock);
+	return ts3a227e_bind_locked(ts, jack, bias);
+}
+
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
 {
+	struct ts3a227e *ts = snd_soc_component_get_drvdata(component);
+	int ret = 0;
+
 	guard(mutex)(&ts->lock);
-	return ts3a227e_bind_locked(ts, jack);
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
 }
+EXPORT_SYMBOL_GPL(ts3a227e_pause_jack);
 
 /**
  * ts3a227e_enable_jack_detect - Specify a jack for event reporting
@@ -633,7 +772,7 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack)
 {
-	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack);
+	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack, NULL);
 }
 EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect);
 
@@ -777,6 +916,10 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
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
index 3565e5931ca633890177d7a858ffd7ac8199a2b5..16cd2dc4611737b0a2048b8e5a548c7bd58f7b43 100644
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
