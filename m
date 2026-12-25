Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166843;
	b=b5+UmadZw0u5o9HND0vsUQOAvPEvvHch7FW5Wu0h2Q3YYk3RmOcxLlv4PtqGeUB8T0bB
	 T64TFhrJ8bo1ykLL7q0Ny3u8GD/XhEhB/F3btO508UILn4ZTNdp7jUavNwkeNJI3N9FAI
	 hFyvQs8gddfQ+9awjux84bgvH447jnYgSAJnWIm/4xCSycM9qJGBcazJgArDQ3AqwqhRW
	 T8do/4OyjqeoIIt2vJ+17UVsMACEc7MiyN3Qs9XFrC+JbsG/TaNodBDqXTwOVZ3/0Q+kh
	 58jPiL8/yERcALFN4Qjw4XbmT5uZLqyTaL3dtzAYbCbWRLnI2eb7YsAxTHv5lvd6mkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8ibma2/UnreJ5OzaXPfOLRa+sBQ+NmpoSthbyDve868=;
	b=LZnvIgHZ5aZQ8Xo6xR6WNHrnYuIOcdwCARxoBfilwu1rI5BEpA5ItSYNUWuLB2XFeNbC
	 ikvg5yYQm9KQIAmu0p7dJPqP2GzKrFwhsYB/sM0etsWcUmt6ItAt3m1AB5ybAzTxPrQyL
	 V0GfpxfHwVWFAPN6JNlrlMcvACy9jWg6QmQHb6sMzQhjqRK847NofrRlpq4UDglxWJStv
	 tdMjl62GXvFATi7Je5nPpkJX6+y5qnX+Xh3JcEfXHIt594Si6J88UL7kBMaqMeMagwrO4
	 9jWVcXFueeifMAbVY2yIpX3qHQ5LUsnbFzilbAJbwHuqgl2QBMURKcEb3n5uTdeQo8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdY5DxoY;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3CAE606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 02:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3CAE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdY5DxoY
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f1507310a7so571818f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 18:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166841; x=1798771641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ibma2/UnreJ5OzaXPfOLRa+sBQ+NmpoSthbyDve868=;
        b=XdY5DxoYD3ovUlYeT6mx1ZnUZpwz1e6YLqqfIrqRYM1YHlFtfG8EJumqd3dauajGvk
         r+rYhBnJY7aY2iGUVRtFA6Qh3hBz57z/YbGs/qep+ns1mAoobyOfPEx8GU4p+b1deBX3
         Kib8ZlbGgAyF9EaUkKnvZhqe9kIdIxCl3hGct9uW9CgsD4gh2CkTlrcllQJDtgzxBlpz
         /QSo8XZ7o6XDF9K2AI0nbS8QHzDLlrOG0N5ooqjhu3oOo5jDcKldmuN3PMc5069KX5Kh
         +NFn02SLlCqOWBvH8oeZGWMdB9xulExx5Tr2mAJiAFW30FZgqIqdY10wSsSfIlkOa0Nt
         c/TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166841; x=1798771641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8ibma2/UnreJ5OzaXPfOLRa+sBQ+NmpoSthbyDve868=;
        b=JzRYwy/4IaSxp7MqItmBYzJeQwX8JcS7D4QNQ0ZB9yNxKK3HN623lsSB8pRoQnjRjB
         A9ZFVwL3z6CnU99oh+vxKqVdKYZrBdb9a1ZahBMerIXF/PAiw3yAo+kq6YqvBN31SIwZ
         YgZV0KRnMy4QBAia+1mmOllF95UyLd2wi63pnJQ1sHVBNPiqJzShXN1LJZpndcncU+/K
         zogm5+HEGcyvLEq6zP3eZ3JVShTo/ipBqVy+jrznj9+x2hEWibCIYNbvL5hCCNHfgZ/l
         ALx6t9yy4rBHNxgWllW/8vjxVbuTihj+bTnDa7A+l8B0gsL6/Qn8ViYp8nzQAMH2EWsA
         onYg==
X-Forwarded-Encrypted: i=1; AL+hErFccteYxbIen68D2R+D6SAa6Tj8/kf9QAq8BgTJlwwPkfPvBPELAGBTUAW8daaDvrO0JRXt5l6qniM6IQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uECqQVQcq0O7iQQd/OKj8O2zRoz/eQRnZZn31s+vThpvCRz6wNL
	gBeqnILbrX2rQoIIWQMjsyIaEvDqSeH9iwkbIKo4ltlg3/H+358FqfPq
X-Gm-Gg: AZFdTZeGbUmUsULqeZcW2wIEPXl+2aYOBR4WzO5HH49ge0xU381XH4ECGvDEsbpFAgE
	neEVrNKWbEey06DqgNA+t+ehGjj9Oik1cmOs/Y7FLSUpDXjGFbO6G7S9Cow9TpcwplANM443vK2
	aqiumJT7DqahOfNpwBhC6GINq8PJPdzX9Cr+ByoZdHaicBEnD4qNYxnCg8vufEY9oL02UtBgUCR
	SdkBMOTJGDXTFSjxBOeLaQ/0x4UnPIKY+fB0DXabeLjH595rlDwnbJvuOwsMB4xyFyeSZEOJPX6
	0DAN0D9Q3n111MnnkImg0I+r29Kh0bhkMa/xAg79+HFnvO7jB8l7506LQHuPwww0YYBHn1RLwox
	vxK44QHw9qkZuZT2dtNHjABM7M8uiSFPQQJa2aiz5Hfb0F3wLCEQDwoMpYQgMG/NkYB7mPzkGXs
	Qz7PZ3srzC5zVGlUyDLpWOi18ZqmvmYW8iFy+dHhdCwzEIbNSlJVJIIHIxAL9kJt1Ka+e+Nn+ll
	tBv+dIPZl0V/KRF6dPLvfhF9JS7QAOMvtfusjJw9j1+57RV8WnuYUzCyEGn4a2Hn8Z1qlkBwVGA
	BqgidkradFDK0FhdEEY10UbZLPPVIeeX5jzEdIZuAMrLQ2P9UCQYncucAy4Jwow9AaDkCV/5qIa
	COHIznOjIX6CPrQx60/eEsX13KvFQXSru4Mg=
X-Received: by 2002:a05:6000:41da:b0:4f1:4982:ac9f with SMTP id ffacd0b85a97d-4f14982ad41mr9137775f8f.10.1798166841267;
        Thu, 24 Dec 2026 18:47:21 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm41488697f8f.56.2026.12.24.18.47.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:47:20 -0800 (PST)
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
Subject: [PATCH v8 10/10] ASoC: rt5677: Restore GPIO outputs on resume
Date: Fri, 25 Dec 2026 03:46:41 +0100
Message-ID: <20261225024641.786815-11-mauriziocasciano7@gmail.com>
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

GPIO_CTRL2 is volatile because the DSP changes it during hotword
detection. When suspend resets the codec, regcache_sync() therefore
leaves GPIO1 through GPIO5 configured as inputs.

On a Lenovo Yoga Book YB1-X91L, GPIO3 and GPIO5 enable the speaker
and headphone amplifiers. With both outputs low, GPIO_CTRL2 reads
0x4100 before s2idle and 0x0000 after resume, even before playback.
Setting a level alone does not turn an input back into an output.
Reading the direction can also clear gpiolib's output flag and
cause the next set operation to fail with -EPERM.

Track successful direction and level changes under a mutex. Restore
only the direction and level of outputs still owned by gpiolib,
after the register cache has been synchronized. Forget freed lines
and leave the DSP's other bits and the cached GPIO6 bank alone.
Avoid reporting transient reset directions during cache recovery.
Use the existing resume error path if restoring the outputs fails.

Sample the direction and level when a consumer requests a line.
GPIOD_ASIS can inherit an output without a direction callback.
Drain direction reads and updates before starting the reset and
reject new requests and writes until the restore has finished.
Use -EAGAIN on request because gpiolib interprets -EBUSY as
permission for a nonexclusive consumer to share a line.

Block volatile level reads during reset. For GPIO1 through GPIO5,
report the saved direction while restore is pending. This also
covers suspend between request and the direction query used to
initialize gpiolib's descriptor flags.

This relies on rt5677_read() propagating physical bus errors so
a failed read of GPIO_CTRL2 stops the read-modify-write sequence.

Sashiko reported the request and suspend races. OpenAI Codex
assisted with analysis, implementation and testing.

Fixes: 21c00e5df439 ("ASoC: rt5677: Enable jack detect while DSP is running")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 114 ++++++++++++++++++++++++++++++++++++--
 sound/soc/codecs/rt5677.h |   2 +
 2 files changed, 112 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 4b5b7ce8ff394..09b9bf6e47d7a 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -4926,6 +4926,69 @@ static int rt5677_update_gpio_bits(struct rt5677_priv *rt5677, unsigned offset,
 }
 
 #ifdef CONFIG_GPIOLIB
+/*
+ * GPIO_CTRL2 is volatile because the DSP also writes it. Remember only
+ * outputs configured through gpiolib, leaving all other pins alone.
+ */
+static int rt5677_gpio_update(struct rt5677_priv *rt5677, unsigned int offset,
+			      int mask, int val)
+{
+	unsigned int shift = offset * 3;
+	int ret;
+
+	if (offset >= RT5677_GPIO6)
+		return rt5677_update_gpio_bits(rt5677, offset, mask, val);
+
+	guard(mutex)(&rt5677->gpio_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EBUSY;
+
+	ret = rt5677_update_gpio_bits(rt5677, offset, mask, val);
+	if (ret)
+		return ret;
+
+	rt5677->gpio_ctrl2_val &= ~(mask << shift);
+	rt5677->gpio_ctrl2_val |= val << shift;
+
+	return 0;
+}
+
+static int rt5677_gpio_request(struct gpio_chip *chip, unsigned int offset)
+{
+	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
+	unsigned int mask, val;
+	int ret;
+
+	if (offset >= RT5677_GPIO6)
+		return 0;
+
+	guard(mutex)(&rt5677->gpio_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EAGAIN;
+
+	/* gpiolib reserves -EBUSY for an already requested shared line. */
+	ret = regmap_read(rt5677->regmap, RT5677_GPIO_CTRL2, &val);
+	if (ret)
+		return ret == -EBUSY ? -EAGAIN : ret;
+
+	mask = (RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK) << (offset * 3);
+	rt5677->gpio_ctrl2_val &= ~mask;
+	rt5677->gpio_ctrl2_val |= val & mask;
+
+	return 0;
+}
+
+static void rt5677_gpio_free(struct gpio_chip *chip, unsigned int offset)
+{
+	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
+
+	if (offset >= RT5677_GPIO6)
+		return;
+
+	guard(mutex)(&rt5677->gpio_lock);
+	rt5677->gpio_ctrl2_val &= ~(RT5677_GPIOx_DIR_MASK << (offset * 3));
+}
+
 static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 			   int value)
 {
@@ -4933,7 +4996,7 @@ static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 	int level = value ? RT5677_GPIOx_OUT_HI : RT5677_GPIOx_OUT_LO;
 	int m = RT5677_GPIOx_OUT_MASK;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, level);
+	return rt5677_gpio_update(rt5677, offset, m, level);
 }
 
 static int rt5677_gpio_direction_out(struct gpio_chip *chip,
@@ -4944,7 +5007,7 @@ static int rt5677_gpio_direction_out(struct gpio_chip *chip,
 	int m = RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK;
 	int v = RT5677_GPIOx_DIR_OUT | level;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
@@ -4952,6 +5015,10 @@ static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
 	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
 	int value, ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EAGAIN;
+
 	ret = regmap_read(rt5677->regmap, RT5677_GPIO_ST, &value);
 	if (ret < 0)
 		return ret;
@@ -4965,7 +5032,7 @@ static int rt5677_gpio_direction_in(struct gpio_chip *chip, unsigned offset)
 	int m = RT5677_GPIOx_DIR_MASK;
 	int v = RT5677_GPIOx_DIR_IN;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset)
@@ -4976,6 +5043,12 @@ static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset
 	unsigned int reg = bank ? RT5677_GPIO_CTRL3 : RT5677_GPIO_CTRL2;
 	int ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	/* Suspend can intervene between request and gpiolib's direction query. */
+	if (!bank && READ_ONCE(rt5677->cache_restore_pending))
+		return rt5677->gpio_ctrl2_val & BIT(shift) ?
+			GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
+
 	ret = regmap_test_bits(rt5677->regmap, reg, BIT(shift));
 	if (ret < 0)
 		return ret;
@@ -5050,6 +5123,8 @@ static int rt5677_to_irq(struct gpio_chip *chip, unsigned offset)
 static const struct gpio_chip rt5677_template_chip = {
 	.label			= RT5677_DRV_NAME,
 	.owner			= THIS_MODULE,
+	.request		= rt5677_gpio_request,
+	.free			= rt5677_gpio_free,
 	.get_direction		= rt5677_gpio_get_direction,
 	.direction_output	= rt5677_gpio_direction_out,
 	.set			= rt5677_gpio_set,
@@ -5064,6 +5139,7 @@ static void rt5677_init_gpio(struct i2c_client *i2c)
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
 
+	mutex_init(&rt5677->gpio_lock);
 	rt5677->gpio_chip = rt5677_template_chip;
 	rt5677->gpio_chip.ngpio = RT5677_GPIO_NUM;
 	rt5677->gpio_chip.parent = &i2c->dev;
@@ -5130,6 +5206,34 @@ static void rt5677_remove(struct snd_soc_component *component)
 }
 
 #ifdef CONFIG_PM
+static void rt5677_gpio_block(struct rt5677_priv *rt5677)
+{
+#ifdef CONFIG_GPIOLIB
+	/* Drain in-flight direction reads and updates before resetting the codec. */
+	guard(mutex)(&rt5677->gpio_lock);
+#endif
+	WRITE_ONCE(rt5677->cache_restore_pending, true);
+}
+
+static int rt5677_restore_gpio_outputs(struct rt5677_priv *rt5677)
+{
+#ifdef CONFIG_GPIOLIB
+	unsigned int mask = 0;
+	unsigned int i;
+
+	guard(mutex)(&rt5677->gpio_lock);
+	for (i = 0; i < RT5677_GPIO6; i++) {
+		if (rt5677->gpio_ctrl2_val & (RT5677_GPIOx_DIR_OUT << (3 * i)))
+			mask |= (RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK) << (3 * i);
+	}
+
+	if (mask)
+		return regmap_update_bits(rt5677->regmap, RT5677_GPIO_CTRL2,
+					  mask, rt5677->gpio_ctrl2_val);
+#endif
+	return 0;
+}
+
 static int rt5677_suspend(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
@@ -5145,7 +5249,7 @@ static int rt5677_suspend(struct snd_soc_component *component)
 	/* Drain bias transactions after disabling the IRQ, before reset. */
 	guard(mutex)(&rt5677->dsp_mode_lock);
 	if (!rt5677->dsp_vad_en) {
-		WRITE_ONCE(rt5677->cache_restore_pending, true);
+		rt5677_gpio_block(rt5677);
 		regcache_cache_only(rt5677->regmap, true);
 		regcache_mark_dirty(rt5677->regmap);
 
@@ -5173,6 +5277,8 @@ static int rt5677_resume(struct snd_soc_component *component)
 
 		regcache_cache_only(rt5677->regmap, false);
 		ret = regcache_sync(rt5677->regmap);
+		if (!ret)
+			ret = rt5677_restore_gpio_outputs(rt5677);
 		if (ret) {
 			WRITE_ONCE(rt5677->cache_restore_pending, true);
 			regcache_cache_only(rt5677->regmap, true);
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index 6114fd2bd64d2..3921084549934 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -1786,6 +1786,8 @@ struct rt5677_priv {
 	enum rt5677_type type;
 #ifdef CONFIG_GPIOLIB
 	struct gpio_chip gpio_chip;
+	struct mutex gpio_lock; /* Protect GPIO_CTRL2 output state */
+	u16 gpio_ctrl2_val;
 #endif
 	bool dsp_vad_en_request; /* DSP VAD enable/disable request */
 	bool dsp_vad_en; /* dsp_work parameter */
