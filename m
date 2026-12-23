Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031670;
	b=SHKyQTf9RuaBFd4vDniitgc2IfYRL3MuCZYPSOa3bqoahvHn52De9LCCT5GDAU7KARcZ
	 jZJ0KxQd7+Pn+SiXmTMqaaAqegUmu4RtY4hcNMW+Lxc2RNpYQ+kfrKrfSx+SvtdLWzH1+
	 +kHSGvCTArIirQqU4wzyrf5hoeRbnf1aoUQff20rO4QM8OVHSVQB+G3NOUBumK2VuYZrF
	 fcEWYDAb6y7zH1OsWOegNlMam1SdTvyNtTR5sbGJMjhrDYnGvZ91VRUoJoShNjWTeok/3
	 r4eGrDxYpE22M3MDAxZrwmGO4HRLLfzjZsnu4xDd2L1WQfHn0Xfwtovnercgbf6phPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e7JewgrV2tvDhxZXXBCkRjAvB0hF7FxOGzII7Kunn8U=;
	b=j94Z13quOmsDauCp5m/YQis3SUpykNLkZ0ykoxC5uNDr8gc6h1jHaVHewB1D50Mr1vtF
	 bckBjF/7/YnA8gFvo8ZLicPJfTdtqHdDG9EE/lAh3dawTVO8SMqYr3bb5A8I1eusoiM4o
	 9SZQ1ECtFcK6HkvyLbjhJKb3QuSxGaAF8Tkdy/Q7MO+wdMjxhkVDeKbCbi6YNYZZPoFi/
	 /EdR12abY4Ds8KnxaAQ8H2R3Gi+/m3CowPKJorzSZEVF+nPFEGf0ZLtXu/WrKngD9G7tL
	 58Ylj9ROjsH+HvPPW7H+Rn+FDvVGbBr88xsbtZbDtvVHLJ19saOsM+sJP7kEKZ3FTRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSF5qp0V;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924E9606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 13:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 924E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSF5qp0V
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so17165855e9.3
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 05:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031668; x=1798636468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e7JewgrV2tvDhxZXXBCkRjAvB0hF7FxOGzII7Kunn8U=;
        b=aSF5qp0VftqCPtpYjkv1ZJA64/hwOz5X0aQhmY5/Bt9oTGFQFmGsZsAMWnvkxaNP9Z
         w/ig3Kwok3fDXSGxmQGD9vwTBowSQHFPw9IJMAUSZkvHzXrqYrfB85U8v3qX4NJT0N+c
         e55lnKpQbw82r4w9xsjleQ7i39pw6ckX3mxsBkcD1SgemBG0aq7Sdb8UZi0NShUfEZOG
         43jum9dxiNUsKIEDoSoH4cDXrSjcSA+aD1DHXB/2Fs6Fk4wpJPPYn06VVBm5FYIEdaKV
         LQ3rK2K+ULxmwDA4X4LBU4Ynvdka6iN7XZYL06HXDuplPCD1vgsrtt6ytHjBXqJl5CQT
         WEvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031668; x=1798636468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e7JewgrV2tvDhxZXXBCkRjAvB0hF7FxOGzII7Kunn8U=;
        b=ydJh9tiB+h+Gee6NGHvNI0zevp+enx/Re0gTravVHwmwmdJUU41YgYgotXLlp9Hk+U
         nyaJYKqBQ4JPrTJ8M1m9F/740LtrqefNRflo++lPhiEs8vkOsHfULBSREcpG/DJpOt6q
         IF13cOL3m4qGBPIimu2ky4dDoJTQHmnTJ1dJdhml5BA7wDAlRenfZnTW2kZC2FS8LrwM
         zb1Lhp++ZBkXZABuKGXS5Wk276jLggD7wSs/TCjCHvltbL0NsmJW0NrUoSd+Xd4TI9mr
         1esoO7IYOMRvRK/evdaNHvLKrQjw+HfOnaexUKkg9asavFEfVa/73L0ITo3S3n7I4R1m
         Oi9Q==
X-Forwarded-Encrypted: i=1; AL+hErH+ikB4I5XNO5h4M69kKo5Rjen4U+BJqYOzc3IFMi4x7THHK/Im9aK5b21nGP9ypaoZZIX2Ibu6xu4Tdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7EJcR9LI4iuxFcAfoczFaozRqIqh5bO+suptCJ3qcS8EoP85Q
	Dw3cJp0agb+y0oH1evjADxnkNtuWgeM/NPx/E+iEbQ22vXIFmAcqStuI
X-Gm-Gg: AZFdTZfh0wCSZuG8cSlUSgBiKeczFxiKPhTFMO50d/dXC8oVMAghXiZ9yCy7XTDZssC
	gcjer+duXbwkX+4pEbNYMkFPTH0UOvU0IyjH1DHnEgjj/+VWwPUo4S7ho0XwesKzzaYy1AZpgZl
	d63FRjp8X8UR2DWNHFqOGngR7sUyJCU1MGiZxrsLiIkGKj59Td99kBXa8QIpWzDFV+eoHBZbCmP
	dsA0TOrkTqZi8ZFCwVy/5ctthDGQmey8TDvUlXg0HhICKJYDBVuADEfXUYdhGSxygkKAVr5EFt5
	xITCax7QdyKXxKtxuue32lDBHYFlpRwY/ALJ3Ef7Xdvt6Ck+n+cvc2fABtmW4QvWodAE74qVmsx
	y/fxguA6s3h7wpHmpKD4BCCH49I+Raa3aLUE11cBUDZl70LYEuwR7AG/tJOrjZ40f1nXAGWw9aQ
	BLdJ/OwNu+lOsuYHTabM3TULTNlfel9ZPSxk8/DJ7dL1nIs+Q054QAQJg8GeJWb8WJzwarRU8l0
	oADP1zmniz45dvPMij9Xvf+3HijZnS4uHd5ak7l7w6iVKOEhi+LRzKJfrClyvR5R4tzTEE3KPxM
	jwv7FA8pDIoEYFGYsDfZZl3ot/CuxZ7ZWt9G0m6CoH/lYegQLMHAg3e21D6r7RaUMW/gtZdwDgf
	nI9FXdeudFcSiwaQE5jBSeaHm+VT8spiH/O0=
X-Received: by 2002:a05:600d:2:b0:4bd:d38b:41f5 with SMTP id 5b1f17b1804b1-4bdd38b44c4mr68487115e9.35.1798031667394;
        Wed, 23 Dec 2026 05:14:27 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be98:7419:996e:39c0:c980])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm342495005e9.14.2026.12.23.05.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:14:26 -0800 (PST)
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
Subject: [PATCH v2 1/5] ASoC: ts3a227e: Check accessory reads before reporting jack state
Date: Wed, 23 Dec 2026 14:14:09 +0100
Message-ID: <20261223131413.3654591-2-mauriziocasciano7@gmail.com>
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

A failed accessory read leaves an undefined value for the jack
state handler. Read the initial state before requesting the IRQ,
registering the component or unmasking the interrupt so a failed
read can stop probe before publishing a jack.

The interrupt register acknowledges the accessory change on read.
Retry the non-destructive state read once. On failure release held
keys and remember to recheck the accessory on the next interrupt,
even if only the key latch is pending. Drain and discard uncertain
events on recovery. This can drop a real key during an I/O fault.

If the key latch read fails, still report any accessory change.
Avoid retrying read-to-clear registers in the same interrupt.

Sashiko flagged the probe ordering and lost state across interrupts.
OpenAI Codex assisted with the code, tests and commit message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Fixes: 8e3e36e87c9e ("ASoC: ts3a227e: Check and report jack status at probe")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 51 ++++++++++++++++++++++++++++++-------
 1 file changed, 42 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index dfd16ac19..c65b84f49 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -24,6 +24,7 @@ struct ts3a227e {
 	struct snd_soc_jack *jack;
 	bool plugged;
 	bool mic_present;
+	bool recheck;
 	unsigned int buttons_held;
 	int irq;
 };
@@ -169,6 +170,19 @@ static void ts3a227e_jack_report(struct ts3a227e *ts3a227e)
 	snd_soc_jack_report(ts3a227e->jack, report, TS3A227E_JACK_MASK);
 }
 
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
 static void ts3a227e_new_jack_state(struct ts3a227e *ts3a227e, unsigned acc_reg)
 {
 	bool plugged, mic_present;
@@ -195,6 +209,7 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 	struct ts3a227e *ts3a227e = (struct ts3a227e *)data;
 	struct regmap *regmap = ts3a227e->regmap;
 	unsigned int int_reg, kp_int_reg, acc_reg, i;
+	bool discard = ts3a227e->recheck;
 	struct device *dev = ts3a227e->dev;
 	int ret;
 
@@ -205,18 +220,35 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 		return IRQ_NONE;
 	}
 
-	if (int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT)) {
-		regmap_read(regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
-		ts3a227e_new_jack_state(ts3a227e, acc_reg);
+	if (discard || (int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT))) {
+		ts3a227e->recheck = false;
+		ret = ts3a227e_read_state(ts3a227e, TS3A227E_REG_ACCESSORY_STATUS,
+					  &acc_reg);
+		if (ret) {
+			dev_err(dev, "failed to read accessory status: %d\n", ret);
+			/* Release stale buttons without guessing the jack type. */
+			ts3a227e->buttons_held = 0;
+			ts3a227e->recheck = true;
+			discard = true;
+		} else {
+			ts3a227e_new_jack_state(ts3a227e, acc_reg);
+		}
 	}
 
 	/* Report any key events. */
 	ret = regmap_read(regmap, TS3A227E_REG_KP_INTERRUPT, &kp_int_reg);
 	if (ret) {
 		dev_err(dev, "failed to clear key interrupt ret=%d\n", ret);
-		return IRQ_NONE;
+		/* The latch may still contain events from this interrupt. */
+		ts3a227e->recheck = true;
+		ts3a227e->buttons_held = 0;
+		kp_int_reg = 0;
 	}
 
+	/* Drain old events before accepting keys on a recovered jack. */
+	if (discard || !ts3a227e->mic_present)
+		kp_int_reg = 0;
+
 	for (i = 0; i < TS3A227E_NUM_BUTTONS; i++) {
 		if (kp_int_reg & PRESS_MASK(i))
 			ts3a227e->buttons_held |= (1 << i);
@@ -372,6 +404,12 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	/* Read jack status because chip might not trigger interrupt at boot. */
+	ret = regmap_read(ts3a227e->regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
+	if (ret)
+		return ret;
+	ts3a227e_new_jack_state(ts3a227e, acc_reg);
+
 	ret = devm_request_threaded_irq(dev, i2c->irq, NULL, ts3a227e_interrupt,
 					IRQF_TRIGGER_LOW | IRQF_ONESHOT,
 					"TS3A227E", ts3a227e);
@@ -390,11 +428,6 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 			   INTB_DISABLE | ADC_COMPLETE_INT_DISABLE,
 			   ADC_COMPLETE_INT_DISABLE);
 
-	/* Read jack status because chip might not trigger interrupt at boot. */
-	regmap_read(ts3a227e->regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
-	ts3a227e_new_jack_state(ts3a227e, acc_reg);
-	ts3a227e_jack_report(ts3a227e);
-
 	return 0;
 }
 
