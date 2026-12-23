Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068054;
	b=QdNk7oyxurz234u3qCywXYkde2UAi8Z/pCTkKDFiry978G/ycSZ1rIdU7IsYwckM2am7
	 X3WOHzZe5G21eSc00f6biox+Hh5lD4fv06N2KR0CVNbNgjP79NfAQmZVD1MKslEcrzrbi
	 oJN71FREygp6v7h0WGfNDJDtenIfpVRhrQeZSIOAvE6uYPZCv4v8tCPcgmIBdUpWmTjBi
	 +hYYv62xwADbH2yirAkR5xu6EKsdA1/Skm//m6QVbwQ2rMzpiWfcBnqSIBLv+lzsSlstK
	 T2DU3DtqEye4Nv4IRiC3UW0oUTBbrAR5ewQdwpI93hMUXgSavY24uCrzCjyQR/F13/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uCALf3DXf59FeQFX7jCe1hSdJE5+H5AKhOJfAbbPUvg=;
	b=5qrD7yXSKkURc9kAvbdX+eZufnhYvnUEB8JiJGSbwK1YllhNEnmjvUnpYM2Rc6T2oyzp
	 YROZUQACFU828aC3Ki/nHTCJCXDPD5G39HHTOUkLyzhLnsS1ug7i70keIW85GgpMzTzgB
	 r36xaNkay99/kDXdWIDzmauQAqfoZncUbZ8eABW7k/dqR9NtIHgwSN6X+ZVE4SjjLOHJO
	 fhzTjkwbQLe/sQKynpsffdAu+JbZ9QIm+VrWewaSLouHNIGdaJODJkFONBrR3JC3t800+
	 BDmuUsUaO16L1IKswY26cAfeEar0PupoOvYcyTJEG33fXuwzF03G6wEvgtKJcz3d/iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zBa3sfN/";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67544606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 23:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67544606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zBa3sfN/
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so17158065e9.0
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 15:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798068053; x=1798672853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCALf3DXf59FeQFX7jCe1hSdJE5+H5AKhOJfAbbPUvg=;
        b=zBa3sfN/obHRSVgpw554URKOWcCR4O1MUX2rClBUz/WMJgNcgc9itNNsUJFyQkcDXF
         Rn/4UKwXGSaGZI/aLCeHuOB/tHLVrkrdVb5KLZr3aspz+yHbFUJTOdQ90cVYSKMYWDkC
         9ctflDJwdFlN2VT5c+rjShsTNbIHGKhz/kC491b/j3qU2+OprMirp1/xOSEzXAnLTH+8
         j3p7IoELVj1HBuMDYfGn6tifmUype6SdZD1I4Rqi6tONBluw8tZ12X4AbD4nnnw1elaZ
         4PUJnU5olT9czeUJUEndCOldfDOIMKdWcquqxg8FqZQCujKr5r2k64tk9Ij+r1I+NJ2D
         6VYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068053; x=1798672853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uCALf3DXf59FeQFX7jCe1hSdJE5+H5AKhOJfAbbPUvg=;
        b=qw7qVnH25wWA0CzVqHJN9SFVRQaSk/G3udmIBKNfETP9Sm2U2q8NCcbyUCcHJIbxdR
         oEzqir6sydZ78Oqo5wTEqxVcNq3YJO0CGIiRqorVCCIkz9yAnWlLx0U7uQ5nosNwucn3
         8tNT3kU/d18fXU15FAxCRQQw4BePcDcjKDREOdaYVv8UhHHsMTUj4OmWoxoFASApM2/e
         K0fM4RR7eVfMlRaF/OTAOh0Cw52EsUVjQa6d2ZfomRteyJYK2+n73zkSSqaE1A27oTAm
         DJKhZndalnnh2lhNZaymkJ/SdqWId9nh1Ni0FqGuzzJM4uR7GiWojujum55kJy7av6Od
         +OVg==
X-Forwarded-Encrypted: i=1; AL+hErH3z/f5iEZqlOkrVWK7lUj1ZZvfvwWMhaknv+ZeNs8gzebgarNftyDE1a1Xa2Ppgt82Ksrl5fWAsAe7aA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlg7Pf1NQ5+YqXUdB6De7I5fF1CuTrcZfudRagLXYQ+TSvhkLa
	AnRdoIRrG8q4nY9ubJk+dJkcyekdYdn5LDCxfD1QQJc/oyrh5agkfR8hcGbu3X/KjcM=
X-Gm-Gg: AZFdTZe/eqgGxXuj6acFKie6t0nmLGXk51zph78gifwmXY870kFnTbpeWVypD+kQBqz
	WKv90gqtArzhE9K7D9RrApTsXODxOPhuHQ14osz/dFEoAGWlVDQduuhZHv6N4Ujo0R2F4SV9LIR
	NH+2/Pg66iR5nwrZTBZiiErtC8koOBs5Lv4uiWE6vSe9kYxlWeGPRrWSMVUX2Sh9gi2z4spIAlp
	Hh04LTrD8FMIwpErj6DUVbfyBHzeaf+yZZf5XwQG3WLg2+fNthfgzP+6JuQFxU1xxl35shNqm46
	jcUXS+JzHM9pjNCpbAPYrhQtUfOHuBKPwezXQABUO04RJRRtoEBgH/vhMI3eOK1U278+J82cU9o
	mIcd6w4JhQGTF2c/MQPHNrBJa+dzvjcSAu0GTT7ujHTawAdbXf5aENA2sbXbir59eoFwGtQ3Lat
	mbsZtCsn6WwEjPh/Y6HXOM616nmzzc3dsrVfwl52QhVihnlcIIB1yqHHtxoAcih6veKIQraYgwd
	tn46Jtis1f10gMJrrBoaU2QltN9fXCZyjKDL4TDpOagjUMmNtQ0AwOG2iKIQgUAHO3fCzWYyhz9
	GrRbqp1oet8/KRy0sYthEUxkGm3CrangGaZenqi0moJKA9PDaKNV2sPVs0kJec/IxrK9H6ijhvv
	q54tb/0r9xWGwO8RW3TrJmkH/FW5BkW1XaMdx
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr129943185e9.20.1798068052831;
        Wed, 23 Dec 2026 15:20:52 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm13994703f8f.15.2026.12.23.15.20.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:20:51 -0800 (PST)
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
Subject: [PATCH v3 3/5] ASoC: ts3a227e: Check microphone bias before arming headset keys
Date: Thu, 24 Dec 2026 00:20:35 +0100
Message-ID: <20261223232038.1335323-4-mauriziocasciano7@gmail.com>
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

Some boards supply the button ladder from another codec. Allow
the machine driver to provide a readiness check and a settling
interval. Check the supply again after settling. An unavailable
supply leaves keys disabled without losing the jack report.

The switch and supplier can resume in either order. Pause reports
before poweroff and restart once both have resumed. Wait for D0
without polling the switch or consuming the I/O retry budget.
Avoid repeating an unchanged jack report when the timer expires.

Sashiko raised ordering and lifetime issues. OpenAI Codex assisted
with code, regression tests and descriptions.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 95 +++++++++++++++++++++++++++++++++----
 sound/soc/codecs/ts3a227e.h | 21 ++++++++
 2 files changed, 107 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index 97be86c0c..b58cee88c 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -32,12 +32,15 @@ struct ts3a227e {
 	enum {
 		TS3A227E_IDLE,
 		TS3A227E_WAIT_CARD,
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
 	bool latch_failed;
 	bool retry_queued;
@@ -244,7 +247,7 @@ static void ts3a227e_recover(struct ts3a227e *ts, int err)
 {
 	if (err != -EAGAIN)
 		dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
-	if (!ts->jack || !ts->online || ts->suspended)
+	if (!ts->jack || !ts->online || ts->paused || ts->suspended)
 		return;
 
 	if (ts->buttons_held && ts3a227e_card_ready(ts)) {
@@ -297,8 +300,31 @@ resample:
 	return 0;
 }
 
+static int ts3a227e_arm(struct ts3a227e *ts, bool settled)
+{
+	int ret;
+
+	if (ts->bias) {
+		ret = ts->bias->check(ts->bias->component, !settled);
+		if (ret > 0) {
+			ts->phase = TS3A227E_WAIT_CARD;
+			ts3a227e_queue(ts, 1000);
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
@@ -328,7 +354,7 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 		return 0;
 	}
 
-	return ts3a227e_enable_keys(ts);
+	return ts3a227e_arm(ts, settled);
 }
 
 static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled)
@@ -364,7 +390,7 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		return ret;
 
 	*handled = true;
-	if (!ts->online || !ts->jack)
+	if (!ts->online || !ts->jack || ts->paused)
 		return 0;
 
 	if (!ts3a227e_card_ready(ts))
@@ -377,7 +403,8 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		if (ret)
 			return ret;
 
-		ret = ts3a227e_update_state(ts, acc);
+		ret = ts3a227e_update_state(ts, acc, work && !changed &&
+					    ts->phase == TS3A227E_SETTLING);
 		if (ret <= 0)
 			return ret;
 	}
@@ -432,7 +459,7 @@ static void ts3a227e_key_work(struct work_struct *work)
 	if (delayed_work_pending(&ts->key_work))
 		return;
 	ts->retry_queued = false;
-	if (!ts->online || !ts->jack || ts->suspended ||
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended ||
 	    ts->phase == TS3A227E_IDLE || ts->phase == TS3A227E_ARMED)
 		return;
 
@@ -460,7 +487,7 @@ static void ts3a227e_restart(struct ts3a227e *ts)
 	bool handled;
 	int ret;
 
-	if (!ts->online || !ts->jack || ts->suspended)
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended)
 		return;
 
 	ts->reported = -1;
@@ -529,6 +556,7 @@ static int ts3a227e_disconnect(struct snd_device *dev)
 	guard(mutex)(&ts->lock);
 	ts->online = false;
 	ts->jack = NULL;
+	ts->bias = NULL;
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
@@ -538,7 +566,8 @@ static const struct snd_device_ops ts3a227e_jack_ops = {
 	.dev_disconnect = ts3a227e_disconnect,
 };
 
-static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
+static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack,
+			 const struct ts3a227e_bias *bias)
 {
 	int ret;
 
@@ -554,6 +583,8 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
 	}
 
 	ts->jack = jack;
+	ts->bias = bias;
+	ts->paused = false;
 	ts->buttons_held = 0;
 	ts->reported = -1;
 	ts->wait_shift = 0;
@@ -572,6 +603,52 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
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
+	if (jack && (!bias || !bias->check || !bias->component || !bias->settle_ms))
+		return -EINVAL;
+
+	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack, bias);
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
@@ -585,7 +662,7 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack)
 {
-	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack);
+	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack, NULL);
 }
 EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect);
 
diff --git a/sound/soc/codecs/ts3a227e.h b/sound/soc/codecs/ts3a227e.h
index 3565e5931..a55c25e38 100644
--- a/sound/soc/codecs/ts3a227e.h
+++ b/sound/soc/codecs/ts3a227e.h
@@ -11,4 +11,25 @@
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
+ * @settle_ms: minimum time between successful checks, in milliseconds
+ */
+struct ts3a227e_bias {
+	struct snd_soc_component *component;
+	int (*check)(struct snd_soc_component *component, bool repair);
+	unsigned int settle_ms;
+};
+
+int ts3a227e_set_bias_jack(struct snd_soc_component *component,
+			   struct snd_soc_jack *jack, const struct ts3a227e_bias *bias);
+
+int ts3a227e_pause_jack(struct snd_soc_component *component, bool pause);
+
 #endif
