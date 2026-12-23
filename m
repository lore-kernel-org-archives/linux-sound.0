Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031671;
	b=sOCqSZq868K/Nhv0mrwOX0o5F6L6mcQlYptYBQa1CDPHpUm68HTCIhPo3LCBPNAQM0cz
	 Z6GZEdp0hrXN0IqAXaeT0pedTpv4qqVtMTv51KXIimjx+8Dkx47K1swKdIvWSzvmzKlRa
	 mZBTgo/korTVVjqljTfuqmSjV9BXR8VZ5nNa3RUK1um/gIlteW9aXsjhxNwDfwBoecWp+
	 xsVzrYVwG4zszXPAZlh+Skr0evKzS9+j64z36bHohypGpL/dp7VDaObZ2l+gFCKdi2MkK
	 CtnYsqPHF7LAYGlsQYY+xCyewUaK9OJDWZZ3JkB0GCjljxxiDX5gj3vGjWfvajb4O3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yPskleEvqoJDQy7BDzloEZpwgw3O/iMgwDaWKTZQdZ0=;
	b=z408eVdbi9qhKtjfCKWJSc61emKDG5b02yIRF1gQbs9Ho6nDMzvQsMFGTBJqhV//NTgW
	 89IIpp0UeYfLFGEkYuBFr+FsbLC+BSI84edCtiah5E6FlDJxNNcwR1yIu8u7iNNSJN6B/
	 T2vaYpEJorG8kIwSfkIzzXe20Yma2jI2wSSQDvgNEjhsBkUlQTQfr3LZISViYrEKmZLzI
	 xZUUtUOkU1jf4rmhYnPykvqua3+Z2ze+VFha5YtK0LnXTkWvlvlhO/3HyxVuaJRV0cJcb
	 GbZWZp6PQvlgT5qD0/3unrWYzTheczK3bKZ51D1jE+JZBW/tDmunIbyQgljVi6oK6YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SM0prIBL;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FB0606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 13:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SM0prIBL
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso13928125e9.1
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 05:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031669; x=1798636469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yPskleEvqoJDQy7BDzloEZpwgw3O/iMgwDaWKTZQdZ0=;
        b=SM0prIBLNjOQXrnF81CLrzQlAaY0f2VIy0akQTXMTf1rf6XscYD3g4YA89oMk59cJ2
         7Zjwz4mJVTUEanw3Sp8VJauMnNEV7/FpP7H8C1t6Cc9U2vS0IhyI97E10K1VBhOc8/Bm
         rShwZSwqUybNw5/OsimkiXR5hvzpOLGEssvcaP4S5xPWaO1G5lIBfOw3PJljCvG5rpR6
         /T1yi2XEZe6HbnaUcKKHGK+1+dWZYpS+ybbgKAxcC3bl62WT+/JC6X9CqNqiZzL6NfdE
         ZPRdP87UpnuISeWLNHYbMnSyBbWw+Wn1zPnlyYVZFXuLQ3cKj3OvbOz69FzupaNJCalw
         k2Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031669; x=1798636469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yPskleEvqoJDQy7BDzloEZpwgw3O/iMgwDaWKTZQdZ0=;
        b=JimOdGf8y0zvfpfbHmdY0bVbMWyThPGTNP8o+nUHseCUXTCqv55Oh9sttewVFjYl/o
         GB6kH+eA9kpMpDP60GxN9JfYIUPY3eKrMH+ZhxBovmmlpcR2fgnEN5k/8bx1ht8k3z7o
         MsMpWLrsHkw0KmdipPKEXcRgSP58wmfxykvyG2sZ1rnvqNDdvAA0ys9e5pwBblde3fVI
         UMZTxghZ1PJiNvNOAPWXZQCjjzF4PkwlEwIq37pzy/OYYw3w3xU4psdOu2zw6sh3XZKE
         9SH61PNW3JmskGUoVPGfB5ijufnewoaiiZMqisy4tKdQ9qmScNJ/ap/+27vbPYyUqVlQ
         q1HQ==
X-Forwarded-Encrypted: i=1; AL+hErFYywjDSrIURqC6t/rzUhYxSC/XdcigTOYVWoaQvDGT1BpTflPEoUNKjOfXS0SJK4obiewDSAqp02KKTw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE8F5mm2SuEDJa9pfNgDekQ8vBVeZVjmdZqK/+Qu+RGOwVp6gBO
	tcCHKgnyPTcuTxfvCbggJXPzg0cr5nAP80uumra1dbcOon75X5ReaIsF
X-Gm-Gg: AZFdTZdGTTeZd/81N+/aBdvgmOjws0F9l6tL38IVWo8BihH4OVs9hDZN6FlPbC4ZKYR
	/mksc7cmYxnJwGfPDUqftP85KbIpn0N1HlcCFH/EGEvf0VkPfRbgcBzyIt/F3KHBuVjlo9kgL04
	EMblXV3Xn8LQy6vpx+34vCTl8s2jXrlsYFOyZn4P/CGgBl812RkON6LdCWYhxB6PqIGSwxHSjwV
	/fjjwAuCimOnFFrBpA3Sat25doNK4a1oiSvOpZMdvZXOyHhM7ns9LgA/1HqXdp+zXFjwfg3X+5u
	3JR2plvPhZLEk6LhvWWcc9KvK2N3pEOyAHKBYH3yozI78NLSYlZqsDt0lX8eG9h0gEecF0ezZtm
	PnOJsa4QZ1d8EZnpLUL3NrXprcThKpEy0sTvG3i08vfd7mRYMIbVwUlPy3TrF2gLabuE69eAkxn
	DnCYnnakA8PSGWrxuZDGWbeBbxQdE7DdE+V+9weHxR/Q7dQQF1/nuGckVUnL4cs5U/A0m74qf3g
	wgIGqRrY42FufU5sgPHnBl37Gf+wxRG3RhVZAAtJ18Vew9QHLbVVWRRrhS5QVP3h96Fm8gAhw7K
	ydxpyZLhzbzTlVc0terXyruOh2HhiV71tIDnWqz6QdzFiXem7N8e14EPwJ9Nia2yWc09Wa9zxKm
	pCEz6bWQ/b4lxZ8j8mdVvP8MIJzwA5aRl+hw=
X-Received: by 2002:a05:600c:e41a:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bdcf85be78mr88676805e9.2.1798031669016;
        Wed, 23 Dec 2026 05:14:29 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be98:7419:996e:39c0:c980])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm342495005e9.14.2026.12.23.05.14.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:14:28 -0800 (PST)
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
Subject: [PATCH v2 2/5] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Wed, 23 Dec 2026 14:14:10 +0100
Message-ID: <20261223131413.3654591-3-mauriziocasciano7@gmail.com>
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

Removal clears KP_ENABLE. If a replacement is detected before
the interrupt is serviced, both accessories can have microphones.
Checking microphone presence alone then leaves detection disabled.

Check the volatile enable bit on repeated microphone detection.
Keep held buttons on an unchanged headset. When restoring detection,
clear the old button state and discard pending key bits that may
belong to the previous headset. Recheck on the next interrupt if
reading or updating the enable bit fails.

On a Yoga Book YB1-X91L with additional bias handling, a swap in
s2idle left accessory status at 0x0a and KP_ENABLE clear. The
stale key and I/O error cases were exercised in software.

Sashiko flagged the pending key latch after a swap. OpenAI Codex
assisted with the code, regression tests and commit message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 60 ++++++++++++++++++++++++-------------
 1 file changed, 40 insertions(+), 20 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index c65b84f49..108cf95c6 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -183,25 +183,41 @@ static int ts3a227e_read_state(struct ts3a227e *ts, unsigned int reg,
 	return ret;
 }
 
-static void ts3a227e_new_jack_state(struct ts3a227e *ts3a227e, unsigned acc_reg)
+/* A positive result invalidates any pending key events. */
+static int ts3a227e_new_jack_state(struct ts3a227e *ts, unsigned int acc)
 {
-	bool plugged, mic_present;
-
-	plugged = !!(acc_reg & JACK_INSERTED);
-	mic_present = plugged && !!(acc_reg & EITHER_MIC_MASK);
+	unsigned int setting;
+	bool mic;
+	int ret;
 
-	ts3a227e->plugged = plugged;
+	ts->plugged = acc & JACK_INSERTED;
+	mic = ts->plugged && (acc & EITHER_MIC_MASK);
+	if (mic == ts->mic_present) {
+		if (!mic)
+			return 0;
+
+		/*
+		 * Removal clears KP_ENABLE. If a replacement headset was
+		 * detected before the IRQ ran, both states have a mic but
+		 * the old button state is invalid.
+		 */
+		ret = ts3a227e_read_state(ts, TS3A227E_REG_SETTING_2, &setting);
+		if (ret)
+			return ret;
+		if (setting & KP_ENABLE)
+			return 0;
+	}
 
-	if (mic_present != ts3a227e->mic_present) {
-		ts3a227e->mic_present = mic_present;
-		ts3a227e->buttons_held = 0;
-		if (mic_present) {
-			/* Enable key press detection. */
-			regmap_update_bits(ts3a227e->regmap,
-					   TS3A227E_REG_SETTING_2,
-					   KP_ENABLE, KP_ENABLE);
-		}
+	ts->mic_present = mic;
+	ts->buttons_held = 0;
+	if (mic) {
+		ret = regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
+					 KP_ENABLE, KP_ENABLE);
+		if (ret)
+			return ret;
 	}
+
+	return 1;
 }
 
 static irqreturn_t ts3a227e_interrupt(int irq, void *data)
@@ -224,14 +240,16 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 		ts3a227e->recheck = false;
 		ret = ts3a227e_read_state(ts3a227e, TS3A227E_REG_ACCESSORY_STATUS,
 					  &acc_reg);
-		if (ret) {
-			dev_err(dev, "failed to read accessory status: %d\n", ret);
+		if (!ret)
+			ret = ts3a227e_new_jack_state(ts3a227e, acc_reg);
+		if (ret > 0)
+			discard = true;
+		if (ret < 0) {
+			dev_err(dev, "failed to update jack state: %d\n", ret);
 			/* Release stale buttons without guessing the jack type. */
 			ts3a227e->buttons_held = 0;
 			ts3a227e->recheck = true;
 			discard = true;
-		} else {
-			ts3a227e_new_jack_state(ts3a227e, acc_reg);
 		}
 	}
 
@@ -408,7 +426,9 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 	ret = regmap_read(ts3a227e->regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
 	if (ret)
 		return ret;
-	ts3a227e_new_jack_state(ts3a227e, acc_reg);
+	ret = ts3a227e_new_jack_state(ts3a227e, acc_reg);
+	if (ret < 0)
+		return ret;
 
 	ret = devm_request_threaded_irq(dev, i2c->irq, NULL, ts3a227e_interrupt,
 					IRQF_TRIGGER_LOW | IRQF_ONESHOT,
