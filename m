Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993554;
	b=cN5uHV+x4kiORkfydk/s8J0Rtuir5VIOPDRu1jXmnPxXEdSVg+JP9mVOs5iRpytJQ8ih
	 b6N6D6v/jd8i19Y8unlbSja1ElH2qx26xA2/bSkUJL+7/OyiUejU4ruHk92MQH7fz7Z4u
	 hyG/TBzQmi1uCqaTHTdBBy/2IHxs4ag/Y08nFiVA1HVbKVvvMkUDmAHzq8hAiNviqMOEi
	 W/eeMTVqyuelQtetkpoAtkflpbutk6wYdMHswLmr/ugrAyxy54tz8sYnxAd6WrQp2rsNU
	 MYEqfP9aIrWG5RqpcYH0imWGFfT7a2yLEVSi+oUQAYlOSLkEnilkakItqhSp/+lA8MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wgzr4i3eX/Ot/vlvKNI5jKilLPyE863zwIhuDEyK2Zg=;
	b=ijY/vYM2bYIBNceqghGtRgEOCRVpU9gZHarxNAeHHK64N7aW5P2OKrRwGNGM6EGFTWTF
	 K1DC1UNfekaAAVQuZegqsrqnMmC+2f9OS8El4fdnpsphvHOYTr5IoQGd9X76NfLNKKPXJ
	 ZpWm/TrlR/5Q2H9/OzEhlHfk4fgM6obykJQEgqrJiwnXyCOE62pOMHGv1TQ48gwf361qy
	 eYChOZrWqYQar9X/5AYKsT59JVVlmoWU8LfNig6n8b94FgR9I7OmdG0sg6Wrh37BXjuVT
	 gqLZVt6hqBdGSS3FwxRGnffcjujrfzfUnGZo/rffPO2nNrSxfRcfQpqnC50d8uJ9h9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Eu5T7/+j";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19511606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 02:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19511606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eu5T7/+j
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so10229285e9.2
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 18:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797993552; x=1798598352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wgzr4i3eX/Ot/vlvKNI5jKilLPyE863zwIhuDEyK2Zg=;
        b=Eu5T7/+jJhz4+fdwDqQAj7+4w49XVS/hKEFo0R+6T7qrDT7jnEfj+Fs7d5IJJ1Y/Je
         qMlrlZXhyPdJ61eM4mSsQCmye+1Z6VFYtqDGpa6wZwOQUQ4ixPVtTCRmljMuBwOtXBlj
         C8QQBvx4FG3nYyDk2J9K5oF4r9UdNdsT0UPHHycxUHBLEt+UGFgqX7DnL9xeYhkE8WiK
         Hxnsun9FfJzEkDSJmy1STJ0aqsUk8QAnqEvF3D72iRxrZUsC/+s3fJTzQQjmEGfcbg9I
         Na33pEpBPIonp2aaUjE73ODBqqfE0W2TDfs5CMLR7f2SLtpFDQ33h3cipN3f3LiQFdiI
         nG7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993552; x=1798598352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wgzr4i3eX/Ot/vlvKNI5jKilLPyE863zwIhuDEyK2Zg=;
        b=w1LB5nV7C82SNZvxM5shFLC7rsIQEbk/zbMwS1besOinhyNSlcg7zeI4045tkcT1h2
         fk6NQY217zu1IVgrDi1YbPnvM164UodbGFEctXeZKaKFs7Bu4+0WytXNx6qJTsaYlYNv
         SP0JDmXf0AzwmVJVNMxjvAaf7AgMgXtXFNAACuAkgdTJj16bd8lr4VN3cbkuIMT0+HK2
         Vb2Ov70pHW5fIvGiNxscnxnNCgDYnKOX9LkGvOMbXUGFB5+eIKwRjNEivbztPpjPy6Sv
         dGxGuY0qnEUI86x6lmfdgGAUiBVTJDVWd4dwtYVGvMr40ar5XmChlAskDO6/QSJnDk9d
         enxg==
X-Forwarded-Encrypted: i=1; AL+hErFMDgU3s6CWTxewyFke2Lci/Heg9XJbP5kDgkNy407mLacEuzubTCzz2CGcYYiCnklDDN3Y6l/bBvvBUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwwG1esTyUm4/mnS11WclQRhRaZUjpf+NiMPfKIyrAsbm2+H5Y
	KxGr8lwscMaTXqPKmbhil4KF3UMVNXb77JJhPOTHPUzwvlssoR9BwXDA
X-Gm-Gg: AZFdTZd82wOWAyqQHnrtOPUJDlz2943COqDw3ktYIOU5HzMvCR5ELp3h67SPPF85/3Q
	DGpGSybv/4Z8C8qnTJHKRmjtupKADKGQG5/es6hOyBw11+DIWYbt68ze4Ed94kQa2l66kjE7+B4
	LwvckFesLG6uxQS5yMwWq7KE4vgKUnJGDqhUi2Pph5UN+arnfxEd+nk8QfeEYIBxN+ep9DlB39w
	e1yCaIy82kf7Vt9fEuIPIWYGXWsfBuCzJ3esE37oDopLl4PqCY1y2LgfgubBpBnzAt6z1U6Nya0
	eSuH2heDW3/crxT6wQ78k1h63dgHF7DSDnlki06gEtwPDGr9BovrdqvoSQ5LZWXXBPmNYYALWxi
	15BlfxwCa+gje5XkHUIpaXGU/oim2nW8SJENjITN90KUnJ/Z1wjZsZT6kuruK54et2yyfaIbL6g
	nm8mq2wrdy3YEGa+LUwfQEdNWEhvvgxiA3fbdKVK/DNWe5VH95/Eb8/wjI4p11SbPuEO/ICGUOg
	CaavB1RBIky6FSDO4eCtQKWyQjRCwkvnjjusVxYsYFuhB4+VhwRVCygwL0el+tsZb91cgxTDgtU
	BxOJQzqmkNLMl5EiVbVWZpdO+Umq+thFOjQhZBiiW87BZ8QU2T3gYSHY1IBo1m45hS7yjz+YujC
	Rtr5pJNPW6V3nbSIeO0FX5GVBy2UgHcjpens=
X-Received: by 2002:a05:600c:a47:b0:4bd:b99b:cdc4 with SMTP id 5b1f17b1804b1-4bdcf85bd9cmr78130615e9.2.1797993552293;
        Tue, 22 Dec 2026 18:39:12 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:6d02:8ddc:e96a:9155:e51d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm107182315e9.0.2026.12.22.18.39.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:39:11 -0800 (PST)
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
	jekhor@gmail.com
Subject: [PATCH 3/4] ASoC: ts3a227e: Allow a codec to supply bias for headset buttons
Date: Wed, 23 Dec 2026 03:38:40 +0100
Message-ID: <20261223023842.1652671-4-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223023842.1652671-1-mauriziocasciano7@gmail.com>
References: <20261223023842.1652671-1-mauriziocasciano7@gmail.com>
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

The TS3A227E samples MICP to detect button presses. Section
10.2.2.4.4 of the data sheet requires a stable microphone bias
before key detection is enabled. If the supplying codec is idle,
enabling detection immediately can report a phantom button.

Model the headset resistor ladder as a DAPM path in the codec
that supplies microphone bias. This allows DAPM to power down
the path during system suspend even with a headset connected.
Disable key detection before bias is removed. Release any held
key at suspend since the switch may miss its release.

Wait for the board's settling interval and recheck the accessory
before enabling keys. Retry a failed accessory read once. Cycle
the path if a headset replacement cleared KP_ENABLE.

Defer enabling detection until jack registration and serialize
registration with the threaded IRQ. Callers without a bias path
enable key detection directly at registration.

OpenAI Codex helped analyze the traces, implement the change,
write the changelog and run the tests.

Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 191 +++++++++++++++++++++++++++++++-----
 sound/soc/codecs/ts3a227e.h |   4 +
 2 files changed, 170 insertions(+), 25 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index 3877650..18e7fdf 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -5,6 +5,7 @@
  * Copyright (C) 2014 Google, Inc.
  */
 
+#include <linux/delay.h>
 #include <linux/i2c.h>
 #include <linux/init.h>
 #include <linux/input.h>
@@ -22,6 +23,8 @@ struct ts3a227e {
 	struct device *dev;
 	struct regmap *regmap;
 	struct snd_soc_jack *jack;
+	struct snd_soc_dapm_context *bias_dapm;
+	unsigned int settle_ms;
 	bool plugged;
 	bool mic_present;
 	unsigned int buttons_held;
@@ -169,6 +172,36 @@ static void ts3a227e_jack_report(struct ts3a227e *ts3a227e)
 	snd_soc_jack_report(ts3a227e->jack, report, TS3A227E_JACK_MASK);
 }
 
+static int ts3a227e_set_keys(struct ts3a227e *ts, bool enable)
+{
+	return regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
+				  KP_ENABLE, enable ? KP_ENABLE : 0);
+}
+
+static void ts3a227e_update_keys(struct ts3a227e *ts)
+{
+	struct snd_soc_dapm_context *dapm = ts->bias_dapm;
+	int ret = 0;
+
+	if (!ts->jack)
+		return;
+
+	if (dapm) {
+		if (ts->mic_present)
+			ret = snd_soc_dapm_enable_pin(dapm, "Headset Buttons");
+		else
+			ret = snd_soc_dapm_disable_pin(dapm, "Headset Buttons");
+		/* The subsequent jack report syncs cards with jack pins. */
+		if (!ret && list_empty(&ts->jack->pins))
+			ret = snd_soc_dapm_sync(dapm);
+	} else if (ts->mic_present) {
+		/* Removal clears KP_ENABLE in hardware. */
+		ret = ts3a227e_set_keys(ts, true);
+	}
+	if (ret)
+		dev_err(ts->dev, "failed to update headset buttons: %d\n", ret);
+}
+
 /* Only retry non-destructive reads after acknowledging a jack interrupt. */
 static int ts3a227e_read_state(struct ts3a227e *ts, unsigned int reg,
 			       unsigned int *val)
@@ -184,6 +217,7 @@ static int ts3a227e_read_state(struct ts3a227e *ts, unsigned int reg,
 
 static int ts3a227e_new_jack_state(struct ts3a227e *ts, unsigned int acc)
 {
+	struct snd_soc_dapm_context *dapm = ts->bias_dapm;
 	unsigned int setting;
 	bool mic;
 	int ret;
@@ -191,7 +225,7 @@ static int ts3a227e_new_jack_state(struct ts3a227e *ts, unsigned int acc)
 	ts->plugged = acc & JACK_INSERTED;
 	mic = ts->plugged && (acc & EITHER_MIC_MASK);
 	if (mic == ts->mic_present) {
-		if (!mic)
+		if (!mic || !ts->jack)
 			return 0;
 
 		/*
@@ -204,16 +238,18 @@ static int ts3a227e_new_jack_state(struct ts3a227e *ts, unsigned int acc)
 			return ret;
 		if (setting & KP_ENABLE)
 			return 0;
+		if (dapm) {
+			ret = snd_soc_dapm_disable_pin(dapm, "Headset Buttons");
+			if (!ret)
+				ret = snd_soc_dapm_sync(dapm);
+			if (ret)
+				dev_err(ts->dev, "failed to reset buttons: %d\n", ret);
+		}
 	}
 
 	ts->mic_present = mic;
 	ts->buttons_held = 0;
-	if (mic) {
-		ret = regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
-					 KP_ENABLE, KP_ENABLE);
-		if (ret)
-			dev_err(ts->dev, "failed to enable keys: %d\n", ret);
-	}
+	ts3a227e_update_keys(ts);
 
 	return 0;
 }
@@ -257,6 +293,9 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 		kp_int_reg = 0;
 	}
 
+	if (!ts3a227e->jack)
+		return IRQ_HANDLED;
+
 	if (!status_valid || !ts3a227e->mic_present)
 		kp_int_reg = 0;
 
@@ -272,6 +311,47 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+static int ts3a227e_keys_event(struct snd_soc_dapm_widget *w,
+			       struct snd_kcontrol *kcontrol, int event)
+{
+	struct ts3a227e *ts = w->priv;
+	unsigned int acc;
+	int ret;
+
+	if (!SND_SOC_DAPM_EVENT_ON(event))
+		return ts3a227e_set_keys(ts, false);
+
+	/* Section 10.2.2.4.4: MICP must be stable before KP_ENABLE. */
+	msleep(ts->settle_ms);
+	ret = ts3a227e_read_state(ts, TS3A227E_REG_ACCESSORY_STATUS, &acc);
+	if (ret)
+		return ret;
+	if (!(acc & JACK_INSERTED) || !(acc & EITHER_MIC_MASK))
+		return 0;
+
+	return ts3a227e_set_keys(ts, true);
+}
+
+static int ts3a227e_register_jack(struct ts3a227e *ts,
+				  struct snd_soc_jack *jack,
+				  struct snd_soc_dapm_context *dapm)
+{
+	snd_jack_set_key(jack->jack, SND_JACK_BTN_0, KEY_PLAYPAUSE);
+	snd_jack_set_key(jack->jack, SND_JACK_BTN_1, KEY_VOICECOMMAND);
+	snd_jack_set_key(jack->jack, SND_JACK_BTN_2, KEY_VOLUMEUP);
+	snd_jack_set_key(jack->jack, SND_JACK_BTN_3, KEY_VOLUMEDOWN);
+
+	/* Serialize the initial report with the threaded interrupt. */
+	disable_irq(ts->irq);
+	ts->bias_dapm = dapm;
+	ts->jack = jack;
+	ts3a227e_update_keys(ts);
+	ts3a227e_jack_report(ts);
+	enable_irq(ts->irq);
+
+	return 0;
+}
+
 /**
  * ts3a227e_enable_jack_detect - Specify a jack for event reporting
  *
@@ -279,25 +359,75 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
  * @jack: jack to use to report headset and button events on
  *
  * After this function has been called the headset insert/remove and button
- * events 0-3 will be routed to the given jack.  Jack can be null to stop
- * reporting.
+ * events 0-3 will be routed to the given jack.  The card owns the jack.
  */
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack)
 {
-	struct ts3a227e *ts3a227e = snd_soc_component_get_drvdata(component);
+	return ts3a227e_register_jack(snd_soc_component_get_drvdata(component),
+				      jack, NULL);
+}
+EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect);
 
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_0, KEY_PLAYPAUSE);
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_1, KEY_VOICECOMMAND);
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_2, KEY_VOLUMEUP);
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_3, KEY_VOLUMEDOWN);
+/**
+ * ts3a227e_enable_jack_detect_with_bias - power the microphone for buttons
+ * @component: TS3A227E component
+ * @jack: headset jack
+ * @dapm: DAPM context of the codec supplying microphone bias
+ * @bias: name of the microphone bias supply
+ * @settle_ms: time for the board microphone bias to stabilize in ms
+ *
+ * Register during card initialization. Model the resistor ladder as
+ * a signal path so DAPM can power it down for system suspend.
+ */
+int ts3a227e_enable_jack_detect_with_bias(struct snd_soc_component *component,
+					  struct snd_soc_jack *jack,
+					  struct snd_soc_dapm_context *dapm,
+					  const char *bias, unsigned int settle_ms)
+{
+	struct ts3a227e *ts = snd_soc_component_get_drvdata(component);
+	const struct snd_soc_dapm_widget ladder =
+		SND_SOC_DAPM_SIGGEN("Headset Ladder");
+	const struct snd_soc_dapm_widget keys = {
+		.id = snd_soc_dapm_line,
+		.name = "Headset Buttons",
+		.reg = SND_SOC_NOPM,
+		.priv = ts,
+		.event = ts3a227e_keys_event,
+		.event_flags = SND_SOC_DAPM_POST_PMU | SND_SOC_DAPM_PRE_PMD,
+	};
+	const struct snd_soc_dapm_route routes[] = {
+		{ keys.name, NULL, ladder.name },
+		{ keys.name, NULL, bias },
+	};
+	int ret;
 
-	ts3a227e->jack = jack;
-	ts3a227e_jack_report(ts3a227e);
+	ret = snd_soc_dapm_new_controls(dapm, &ladder, 1);
+	if (ret)
+		return ret;
+	ret = snd_soc_dapm_new_controls(dapm, &keys, 1);
+	if (ret)
+		return ret;
+	ret = snd_soc_dapm_add_routes(dapm, routes, ARRAY_SIZE(routes));
+	if (ret)
+		return ret;
 
-	return 0;
+	ts->settle_ms = settle_ms;
+	return ts3a227e_register_jack(ts, jack, dapm);
+}
+EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect_with_bias);
+
+static void ts3a227e_remove(struct snd_soc_component *component)
+{
+	struct ts3a227e *ts = snd_soc_component_get_drvdata(component);
+
+	disable_irq(ts->irq);
+	ts->jack = NULL;
+	ts->bias_dapm = NULL;
+	ts->buttons_held = 0;
+	ts3a227e_set_keys(ts, false);
+	enable_irq(ts->irq);
 }
-EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect);
 
 static int ts3a227e_set_jack(struct snd_soc_component *component,
 			     struct snd_soc_jack *jack, void *data)
@@ -315,6 +445,7 @@ static int ts3a227e_get_jack_type(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver ts3a227e_soc_driver = {
 	.name = "ti,ts3a227e",
+	.remove = ts3a227e_remove,
 	.set_jack = ts3a227e_set_jack,
 	.get_jack_type = ts3a227e_get_jack_type,
 };
@@ -415,6 +546,17 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	/* Do not sample the microphone line before the card is bound. */
+	ret = ts3a227e_set_keys(ts3a227e, false);
+	if (ret)
+		return ret;
+
+	/* A headset may already be present before the card is bound. */
+	ret = regmap_read(ts3a227e->regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
+	if (ret)
+		return ret;
+	ts3a227e_new_jack_state(ts3a227e, acc_reg);
+
 	ret = devm_request_threaded_irq(dev, i2c->irq, NULL, ts3a227e_interrupt,
 					IRQF_TRIGGER_LOW | IRQF_ONESHOT,
 					"TS3A227E", ts3a227e);
@@ -433,13 +575,6 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 			   INTB_DISABLE | ADC_COMPLETE_INT_DISABLE,
 			   ADC_COMPLETE_INT_DISABLE);
 
-	/* Read jack status because chip might not trigger interrupt at boot. */
-	ret = regmap_read(ts3a227e->regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
-	if (ret)
-		return ret;
-	ts3a227e_new_jack_state(ts3a227e, acc_reg);
-	ts3a227e_jack_report(ts3a227e);
-
 	return 0;
 }
 
@@ -450,6 +585,12 @@ static int ts3a227e_suspend(struct device *dev)
 	dev_dbg(ts3a227e->dev, "suspend disable irq\n");
 	disable_irq(ts3a227e->irq);
 
+	/* Key detection stops when DAPM removes the microphone bias. */
+	if (ts3a227e->bias_dapm && ts3a227e->buttons_held) {
+		ts3a227e->buttons_held = 0;
+		ts3a227e_jack_report(ts3a227e);
+	}
+
 	return 0;
 }
 
diff --git a/sound/soc/codecs/ts3a227e.h b/sound/soc/codecs/ts3a227e.h
index 3565e59..3f02d78 100644
--- a/sound/soc/codecs/ts3a227e.h
+++ b/sound/soc/codecs/ts3a227e.h
@@ -10,5 +10,9 @@
 
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack);
+int ts3a227e_enable_jack_detect_with_bias(struct snd_soc_component *component,
+					  struct snd_soc_jack *jack,
+					  struct snd_soc_dapm_context *dapm,
+					  const char *bias, unsigned int settle_ms);
 
 #endif
