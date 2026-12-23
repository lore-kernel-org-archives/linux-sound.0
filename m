Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031673;
	b=INDAE/PG0hidNfJ+N038Dk+phSuy1rBt5kBOIafbc9Y+J56QFVxmt6L1olANkDEJjq8h
	 VydVFwXADV9f3JPB5jRhgoW97gJKr10LSOfP7mQZ9UqI66Siin1g9Hx2eLKD6bsz16+w8
	 m8yaHDaVJAAEIsF9NaJ8567d0FQiGSY8e5zy5V9nVR9kOpQf7Z865zPW3qIDeSja5fQ3z
	 pB3FFPp0eOfceQLIm+r74DlXnr00d+p0YApZgx5wOWv5ePld5LJOMiHa8cwPbLlPznniO
	 leGBrGjBgMjaCgB66fXa2Kn9YAsyMHcL4zrncc0ckHyIDWbeYt9CEatR2oehc4ROfsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iq+mJSvNGLIDFVFpojdxUALCAs67nA3qM2JiC+NUep8=;
	b=RjYfd8W92UJGVP90u7AyU+X6qdaI2AhB8QS866i56uII7M3HfqA7z2DqW/UUb0xA4fdH
	 7FHtNJx8E2Vr2Vdtriu3bqI37e5z8NjBY/oD6KJmVSC/ZQ+ybwt3dbnIxqV4g0rsFuPN4
	 NMcXP2iM8MOCPByNVOZxDo+9lZR8lqCNei/0n04+TJOFKHRSq2DNPFI9AYx47ROVMf6Ak
	 hWQ2Tb7yS3wu/wRN0ZY5YRxhtyyjyyDXK8XXzUBw8mOSm0IE8r8Hw3/tNNgkplyLvsu77
	 NkyuLpjVdqjzhVkUaPpb1wFLxdPHbrDTfQBUiNFh82VRad279UgehiCwXD2VV1EMrVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsUE6W3A;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FC5606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 13:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2FC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsUE6W3A
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso15262595e9.1
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 05:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031671; x=1798636471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iq+mJSvNGLIDFVFpojdxUALCAs67nA3qM2JiC+NUep8=;
        b=BsUE6W3AGhs1lUV/hgAP16isPPfEuB5NPj3Ms4TZ/ol/ASCqkE8ZiNeIjbCwrCdoqR
         peZ+w/n+xHK/l7PyRghYu7T2HY9H1ISGSIIA2jxrryoNvwl5UpI+8wlD8GPuRw9n1krL
         GaBkTRAoAX4GbZQqv3KtznL7rZbWRzyBmJazjrNFC3N1CjBU7iJ3+dPvyCkEfPTjwMq9
         weDdoK8HiQMWI3H99C+8SdrvH6W/IOUevIZ3sw7cD8JlG2Zal0sNUiNdX+h8+9I+6mFV
         wdcSsQl7iYnar66fivqQfwAseWFx3H9nL3E7PHLFfruyuGi2TGYX15zh1dglLPQX9C3W
         Op8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031671; x=1798636471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iq+mJSvNGLIDFVFpojdxUALCAs67nA3qM2JiC+NUep8=;
        b=DW/YCrGYoxZmu8TC3gN/AiSTTNr/Hns2MzciPFxaZYp536C1ktE3q+y84P6syycEpp
         cwFX4Evl85TF1u9wE63eNguyKkl08zAEegcMLCT4uXvk/oBzDRbbDR959oAp9HXuJWFj
         NxCLAolT3yZGqyOuQp0WorYmhjR8157zOJPhLykEqzbCpZK713/Sc+ywZnKof2UDsNl5
         4kG3cqaM649ej0Cv1/PEdlzGaHYU28oQwRL8ZO5KEV7wCImLt8s1jk9eXSpyfQIghx9G
         OLi7ws7qH12JvBKk95WJk0ueUp/I8KUykzHozrR856ofXw2vaWFXYimzftqnXWtuy9OJ
         A4QQ==
X-Forwarded-Encrypted: i=1; AL+hErEjYKv+Hu1TsTC5LhXU2iiPHCH5suRnc5bei0kN7Z7nhGpR9Q1jgt/I++CYO9+YCOCeY4Aytu4umsBrJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEe9anYVKkIHFzvDvBig/o7pXvNUmKlzYjef9RwqIwGGA78mg5r
	zMJpmz1oeqelzFtIGy8hjKpBW2SCNj6uqLz57yu0H4EzqlIejK9aBFym
X-Gm-Gg: AZFdTZewaU7deSWyCuq1MkaUhNDBfjPocahzEgYiDf9GICf4o0lrI2LS8Ot1DLHBQwu
	8mBTJesmz7yDx25jpHrz6Bqqq3iaVp7ccOu69L+ToWavUtZHxJ8xty9jWOZIsU+heMWGwNpnp9b
	OChllqhBaGDZDvQ3oBvGwMTUkq8p2qw+gwkL4UnQhgJ8dVvBcAOGxphaac/C+qRnOt1im/qvRt5
	PT4ZAh+KFhPW3vQraEEN0J9OJtdF9yz1azy9fZcEWvFdFLisWSUbB2N0H2AESH1ceRs0xUKkqUf
	rOrtpV0pSXMEZ9M90/Bwzr6XyySlUKL6JmycaLCtCHW7iaoIgBVBGxiVOr5T0B+pUPDzRFmFMKy
	/866KhwALKk5a59JpYYIVrlWx3M8c3CHUJn+awXhOAmYUiL+A2mKekafZCuShLTEpZhMzljbxmv
	KRZMANYDPdNsz36vghcy+lJ7j6ZSYAzB/2Wo7/TrY51lKZqaIbYCD0ryU6+6M8CksM+VEMuylnW
	0NWb30mhEf29040YZ34nXwahPZ+QO5pLG5WZpYj/bM6VEdfYIfZ5J8RMeVzYw4tjaZqyAgqWtJv
	1/cnkjr32CgkiCSQIqqWKvpAnUK1AhVpBVEqlS6MDQRXu2S0l8WHUxH2D+qmfyen4TxdoIh6w3K
	/JHzVUuutGBkMXO74Y9e+lj6ZuomrJ915tbw=
X-Received: by 2002:a05:600c:c4a7:b0:4bd:b54d:318e with SMTP id 5b1f17b1804b1-4bdcf8d71c0mr102799985e9.21.1798031670725;
        Wed, 23 Dec 2026 05:14:30 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be98:7419:996e:39c0:c980])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm342495005e9.14.2026.12.23.05.14.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:14:30 -0800 (PST)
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
	oder_chiou@realtek.com,
	jekhor@gmail.com
Subject: [PATCH v2 3/5] ASoC: ts3a227e: Defer key detection for jack-powered bias
Date: Wed, 23 Dec 2026 14:14:11 +0100
Message-ID: <20261223131413.3654591-4-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223131413.3654591-1-mauriziocasciano7@gmail.com>
References: <20261223131413.3654591-1-mauriziocasciano7@gmail.com>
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

Some boards supply the button ladder from a codec controlled by
jack pins. Report microphone presence first and allow the board
to specify a settling interval. Wait in delayed work outside the
jack and DAPM locks. Recheck pending accessory changes before
arming keys and drain key events from the unpowered interval.

The final DAPM endpoint sync runs after resume_post(). If a jack
report precedes card instantiation or completion of resume, recheck
the accessory once the card is ready and start a fresh settling
interval. Allow one extra tick for the partial first jiffy.

Wait for the card to select its bias policy before enabling keys.
Keep synchronous enablement at jack registration for existing
callers. Serialize attachment and detachment against the threaded
IRQ and cancel work before dropping the jack. Release held keys
on disconnect so a cancelled suspend cannot leave a key down.

Sashiko raised ordering and lifetime issues with the previous
design. OpenAI Codex assisted with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 158 +++++++++++++++++++++++++++++++++---
 sound/soc/codecs/ts3a227e.h |   3 +
 2 files changed, 150 insertions(+), 11 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index 108cf95c6..f235e94ba 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -11,6 +11,7 @@
 #include <linux/module.h>
 #include <linux/regmap.h>
 #include <linux/acpi.h>
+#include <linux/workqueue.h>
 
 #include <sound/core.h>
 #include <sound/jack.h>
@@ -25,6 +26,8 @@ struct ts3a227e {
 	bool plugged;
 	bool mic_present;
 	bool recheck;
+	unsigned int settle_ms;
+	struct delayed_work key_work;
 	unsigned int buttons_held;
 	int irq;
 };
@@ -210,7 +213,7 @@ static int ts3a227e_new_jack_state(struct ts3a227e *ts, unsigned int acc)
 
 	ts->mic_present = mic;
 	ts->buttons_held = 0;
-	if (mic) {
+	if (mic && ts->jack && !ts->settle_ms) {
 		ret = regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
 					 KP_ENABLE, KP_ENABLE);
 		if (ret)
@@ -220,9 +223,35 @@ static int ts3a227e_new_jack_state(struct ts3a227e *ts, unsigned int acc)
 	return 1;
 }
 
-static irqreturn_t ts3a227e_interrupt(int irq, void *data)
+static int ts3a227e_arm_keys(struct ts3a227e *ts)
+{
+	unsigned int acc;
+	int ret;
+
+	ret = ts3a227e_read_state(ts, TS3A227E_REG_ACCESSORY_STATUS, &acc);
+	if (ret)
+		return ret;
+	if (!(acc & JACK_INSERTED) || !(acc & EITHER_MIC_MASK))
+		return 0;
+
+	return regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
+				  KP_ENABLE, KP_ENABLE);
+}
+
+/*
+ * The card synchronizes endpoints after resume_post(). A jack report
+ * alone cannot start the settling interval while that sync is pending.
+ */
+static bool ts3a227e_card_ready(struct ts3a227e *ts)
+{
+	struct snd_soc_card *card = ts->jack->card;
+
+	return snd_soc_card_is_instantiated(card) &&
+	       snd_power_get_state(card->snd_card) == SNDRV_CTL_POWER_D0;
+}
+
+static irqreturn_t ts3a227e_process_events(struct ts3a227e *ts3a227e, bool arm)
 {
-	struct ts3a227e *ts3a227e = (struct ts3a227e *)data;
 	struct regmap *regmap = ts3a227e->regmap;
 	unsigned int int_reg, kp_int_reg, acc_reg, i;
 	bool discard = ts3a227e->recheck;
@@ -236,6 +265,19 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 		return IRQ_NONE;
 	}
 
+	if (arm && !(int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT)) &&
+	    !discard) {
+		/* Do not carry a latched key across an unpowered interval. */
+		ret = regmap_read(regmap, TS3A227E_REG_KP_INTERRUPT, &kp_int_reg);
+		if (!ret)
+			ret = ts3a227e_arm_keys(ts3a227e);
+		if (ret) {
+			dev_err(dev, "failed to arm keys: %d\n", ret);
+			ts3a227e->recheck = true;
+		}
+		return IRQ_HANDLED;
+	}
+
 	if (discard || (int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT))) {
 		ts3a227e->recheck = false;
 		ret = ts3a227e_read_state(ts3a227e, TS3A227E_REG_ACCESSORY_STATUS,
@@ -264,7 +306,8 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 	}
 
 	/* Drain old events before accepting keys on a recovered jack. */
-	if (discard || !ts3a227e->mic_present)
+	if (discard || !ts3a227e->mic_present || !ts3a227e->jack ||
+	    delayed_work_pending(&ts3a227e->key_work))
 		kp_int_reg = 0;
 
 	for (i = 0; i < TS3A227E_NUM_BUTTONS; i++) {
@@ -274,11 +317,94 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 			ts3a227e->buttons_held &= ~(1 << i);
 	}
 
+	if (!ts3a227e->jack)
+		return IRQ_HANDLED;
+
 	ts3a227e_jack_report(ts3a227e);
+	if (ts3a227e->settle_ms && ts3a227e->mic_present &&
+	    discard && !ts3a227e->recheck) {
+		if (!ts3a227e_card_ready(ts3a227e))
+			ts3a227e->recheck = true;
+		mod_delayed_work(system_wq, &ts3a227e->key_work,
+				 msecs_to_jiffies(ts3a227e->settle_ms) + 1);
+	}
 
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t ts3a227e_interrupt(int irq, void *data)
+{
+	return ts3a227e_process_events(data, false);
+}
+
+/* Never wait for the bias with the DAPM or jack mutex held. */
+static void ts3a227e_key_work(struct work_struct *work)
+{
+	struct ts3a227e *ts = container_of(work, struct ts3a227e, key_work.work);
+
+	/* The IRQ may have restarted the settling interval. */
+	disable_irq(ts->irq);
+	if (ts->jack && ts->mic_present && !delayed_work_pending(&ts->key_work)) {
+		if (!ts3a227e_card_ready(ts)) {
+			ts->recheck = true;
+			mod_delayed_work(system_wq, &ts->key_work,
+					 msecs_to_jiffies(ts->settle_ms) + 1);
+		} else {
+			ts3a227e_process_events(ts, true);
+		}
+	}
+	enable_irq(ts->irq);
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
+/**
+ * ts3a227e_set_bias_jack - attach a jack that powers its microphone via pins
+ * @component: headset switch
+ * @jack: jack, or NULL to disconnect before card suspend or link removal
+ * @settle_ms: settling interval after reporting the microphone
+ *
+ * Call from late probe and resume_post. Disconnect from suspend_pre and
+ * the DAI link exit callback, before the supplying codec goes away.
+ */
+int ts3a227e_set_bias_jack(struct snd_soc_component *component,
+			   struct snd_soc_jack *jack, unsigned int settle_ms)
+{
+	struct ts3a227e *ts = snd_soc_component_get_drvdata(component);
+	int ret;
+
+	if (jack && !settle_ms)
+		return -EINVAL;
+
+	disable_irq(ts->irq);
+	cancel_delayed_work_sync(&ts->key_work);
+	ret = regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2, KP_ENABLE, 0);
+	if (ts->buttons_held) {
+		ts->buttons_held = 0;
+		ts3a227e_jack_report(ts);
+	}
+	ts->jack = NULL;
+	ts->settle_ms = settle_ms;
+	if (jack) {
+		if (!snd_soc_card_is_instantiated(jack->card))
+			ts3a227e_map_keys(jack);
+		ts->jack = jack;
+		ts->recheck = true;
+		if (ts3a227e_process_events(ts, false) == IRQ_NONE && !ret)
+			ret = -EIO;
+	}
+	enable_irq(ts->irq);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(ts3a227e_set_bias_jack);
+
 /**
  * ts3a227e_enable_jack_detect - Specify a jack for event reporting
  *
@@ -293,16 +419,20 @@ int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack)
 {
 	struct ts3a227e *ts3a227e = snd_soc_component_get_drvdata(component);
+	int ret = 0;
 
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_0, KEY_PLAYPAUSE);
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_1, KEY_VOICECOMMAND);
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_2, KEY_VOLUMEUP);
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_3, KEY_VOLUMEDOWN);
-
-	ts3a227e->jack = jack;
+	disable_irq(ts3a227e->irq);
+	if (jack) {
+		ts3a227e_map_keys(jack);
+		if (ts3a227e->mic_present)
+			ret = regmap_update_bits(ts3a227e->regmap, TS3A227E_REG_SETTING_2,
+						 KP_ENABLE, KP_ENABLE);
+	}
+	ts3a227e->jack = ret ? NULL : jack;
 	ts3a227e_jack_report(ts3a227e);
+	enable_irq(ts3a227e->irq);
 
-	return 0;
+	return ret;
 }
 EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect);
 
@@ -411,6 +541,7 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 	i2c_set_clientdata(i2c, ts3a227e);
 	ts3a227e->dev = dev;
 	ts3a227e->irq = i2c->irq;
+	INIT_DELAYED_WORK(&ts3a227e->key_work, ts3a227e_key_work);
 
 	ts3a227e->regmap = devm_regmap_init_i2c(i2c, &ts3a227e_regmap_config);
 	if (IS_ERR(ts3a227e->regmap))
@@ -422,6 +553,11 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	/* Wait for the sound card to select its bias policy. */
+	ret = regmap_update_bits(ts3a227e->regmap, TS3A227E_REG_SETTING_2, KP_ENABLE, 0);
+	if (ret)
+		return ret;
+
 	/* Read jack status because chip might not trigger interrupt at boot. */
 	ret = regmap_read(ts3a227e->regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
 	if (ret)
diff --git a/sound/soc/codecs/ts3a227e.h b/sound/soc/codecs/ts3a227e.h
index 3565e5931..d2cf9a767 100644
--- a/sound/soc/codecs/ts3a227e.h
+++ b/sound/soc/codecs/ts3a227e.h
@@ -11,4 +11,7 @@
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack);
 
+int ts3a227e_set_bias_jack(struct snd_soc_component *component,
+			   struct snd_soc_jack *jack, unsigned int settle_ms);
+
 #endif
