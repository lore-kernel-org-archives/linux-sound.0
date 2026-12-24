Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148094;
	b=QHd32l2DIWBSOYzLQfdyCLog/rDAloO2YZzweuJhJVUkU0VpwYJLNyXnsY3SWqyUxPJ8
	 GsXB+25zWEmlt4epSG2c3tFxQbRMcVLqSaV5hn5ILquXzaxnn1SyMgnTFBW/Vo9mj/c/i
	 unvbhYWkKHtFkj+BYgFTWIrG9d2bSYXe4MwqK6qr9+dIa3LjMxvy57Jd84CPnV3NUEyPR
	 oztl+u26gTMZMQnPL/vCN/mka1uzcGuV2Ftm5mjFpGVy6zqU+fwOsGtXZS8xw7B5vWaLD
	 C4JR9yfq6X5DlMS0kusr+FgyIT6yYjcYvo2mA4bRtnoK80h6hs+n8bD5jXCo8KqyLqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/yVczJJ/RAv4bzRP89Cb+lwO+rum5CndQGxXEEOminE=;
	b=Q3LGupY9K+12hYQBbCQ5/YBhbxB7X9g8/LQLxPQYItlNicM70Qd4qTFT33Vbf7adeNVL
	 3kDTApDN99ZCy2C2R9a06bwhsv7hvJcUXw1d5pl1YKMY36+5cG2IwpZFJNWDFuj7+pHhB
	 QL4jHwt27NreIXV9aI45Rnz4EL1nWr/h9T6gqOPISH9esYaAghDhxL2oIe/SDd8SJ3G6g
	 Y9EWHQA/CZICQv4LY2e5E/kIZERvHulmQ3qJX7nHI8Coj1vVOPGVF3DWySt3lLUMn1gmJ
	 bSzc+RiD8k8NMd5/Hkcs0ZPoikxGyfNff5Kc8oWNbfDLiS80dnOoLVcc2q2gx17kpzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOXoaIny;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C953F606A68E
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 21:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C953F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOXoaIny
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso27416965e9.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 13:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148090; x=1798752890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/yVczJJ/RAv4bzRP89Cb+lwO+rum5CndQGxXEEOminE=;
        b=GOXoaInyFWUOnq/aPE8r51VX0j+RJLLVdLHkw+n2rRioEmXZfg+6mFmRJwLWfmGi3Y
         DHRmGim6Sx/BNftPqJPcCDgcu+0G9stvHxsBO/FM1DlVndjfQ08e4m/j3GIYa/zeF8fR
         qZn3GYyqbMFo+bZXqelV7sdGARwlGpHMIhx/QcyZdUTnUdxz7nPxSrom15S/XH81/gKR
         FzC06tQiozCU2x7uPRvI2yIPMMj/f1I9j5o0ialJPpRriGzbnT9ZnqO+pel3RBI3K7NG
         t9cpJKgO29uFvspMiMxac9eRHRjpw5+UU6fssMt9BTvJpEMekRLdyC4cQMW/MvW6hXqh
         ur5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148090; x=1798752890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/yVczJJ/RAv4bzRP89Cb+lwO+rum5CndQGxXEEOminE=;
        b=CvxK0WfXHugvw/Y+hVM6e9HljL4aq6H+wFNixBAlMN5mD20UU76jTds6ZWV4Cpb1GD
         notRMGH0/JVTpXe2fT42elf+vV3PaSccvXziCHq+aIsZ4jNnmZxQQ5QGpKo0tRuGC7pu
         hBOxynqjl1o9L6AjdNDPL6vb9N+pk1XzrxtKL5YvQ2497AwpsDamCpAu/P1x/KvGN1zn
         PlYTJXmAoDGfs6S5fnCczWTrHkTBKL7OZejDR5OowIdQ/sInJcBwA+jX0ZlhysYGH8WX
         1pSyN+7XUIfF8vnVncij85eP7V01YVz5Rw9Z3D17PzCxAKh0BSdS2af3Dd1nGlUGA/nf
         LUbA==
X-Forwarded-Encrypted: i=1; AL+hErEsJ4bL0V7pX3Qh2gBfSgAnD5navk0wTx+RCaXEj7HnHEVNhynrsLXm+3F3v4R+2+ADlo/qgSOQg1XQkA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH70TIDvwt3G+U4htL0dJz7WUpZn9rkuNf3EizxL9oGkBNuT3Or
	Qvqu3msLczqWJbJa57wXO0QyibIreWA0zRTK0QBiwlBbeKfdq00NrjbU
X-Gm-Gg: AZFdTZd2pdPbrf1KQB68zry/kmOB1r7S36q092XrirAB1yav380qkMyDqV3PuQEcS58
	b2JRop55y2xTV7sNEdXIwBnGKl2o5GNNMturETSjvWuvgFQ9D0Va09Y53LF1F9jBBYNHpCiGFPe
	q0A02YtvVMxHhrhGeQBqeqI4ST8oJ8Lr191Q/rfGfT8xEQFA+hJUr4iVRYqtwN5EI7hsvRGUmuf
	+tL966qc6HzD9OgZnyL+Fw/dihofDjr6Kb6xzmmPLOSGSntP0qc5uzcb7Xao7xk2BKOj24dpLrX
	QK1UX+/Le/WnLqeN+BZs8FQQD1wSfonWN7YqmO5iW0LkmwBATpmGPxZeOnCrwiSZSAFZ+zebYXj
	djco2H/N5ySeNV3wX5xNkA43kXWFCX7UK6IHnfug3UGhKx6KtMjCZ0xSN3KctZmd38iRdwcLX3x
	Vf4eo5TY3j73TmHO9Mi/pgAiC1dA9yy3+k9tohwhEpLmt4VlPJkpKxu84DDHQoDwoY2acHNajKT
	IB8wHBHa1wA9eKDMqUu5ESrcCOl4JrgykL+mszVWMlOQUILE1PBHtAywnqsMXyn2zljG8OiUs3d
	jL6U+NXQiDiPo+UCwP+5VYo8vqv9OHW6XAPe9afVpLq/TTBx/Zq4etZrmWmUtzwjwsTuXIv0pEj
	LswjP7ve4qUvOnb5ShUOd8OLH41i9KybTLos=
X-Received: by 2002:a05:600c:3b01:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bdcf895cacmr170649435e9.9.1798148090075;
        Thu, 24 Dec 2026 13:34:50 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm321447925e9.3.2026.12.24.13.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:49 -0800 (PST)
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
Subject: [PATCH v5 7/7] ASoC: rt5677: Restore GPIO outputs on resume
Date: Thu, 24 Dec 2026 22:34:27 +0100
Message-ID: <20261224213427.405117-8-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
References: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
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

This relies on rt5677_read() propagating physical bus errors so
a failed read of GPIO_CTRL2 stops the read-modify-write sequence.

OpenAI Codex assisted with analysis, implementation and testing.

Fixes: 21c00e5df439 ("ASoC: rt5677: Enable jack detect while DSP is running")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
In QEMU, I injected read and write errors into the physical bus
behind the codec regmap. All 32 failed reads stopped before any
write to GPIO_CTRL2. The subsequent failed writes were reported
and a retry restored the requested outputs in each case. I did
not test hotword detection on hardware.

 sound/soc/codecs/rt5677.c | 68 +++++++++++++++++++++++++++++++++++++--
 sound/soc/codecs/rt5677.h |  2 ++
 2 files changed, 67 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 8370a355e62..96e3064f5be 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -4870,6 +4870,41 @@ static int rt5677_update_gpio_bits(struct rt5677_priv *rt5677, unsigned offset,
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
@@ -4877,7 +4912,7 @@ static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 	int level = value ? RT5677_GPIOx_OUT_HI : RT5677_GPIOx_OUT_LO;
 	int m = RT5677_GPIOx_OUT_MASK;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, level);
+	return rt5677_gpio_update(rt5677, offset, m, level);
 }
 
 static int rt5677_gpio_direction_out(struct gpio_chip *chip,
@@ -4888,7 +4923,7 @@ static int rt5677_gpio_direction_out(struct gpio_chip *chip,
 	int m = RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK;
 	int v = RT5677_GPIOx_DIR_OUT | level;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
@@ -4909,7 +4944,7 @@ static int rt5677_gpio_direction_in(struct gpio_chip *chip, unsigned offset)
 	int m = RT5677_GPIOx_DIR_MASK;
 	int v = RT5677_GPIOx_DIR_IN;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset)
@@ -4920,6 +4955,10 @@ static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset
 	unsigned int reg = bank ? RT5677_GPIO_CTRL3 : RT5677_GPIO_CTRL2;
 	int ret;
 
+	/* Do not report the reset direction while resume is in progress. */
+	if (!bank && READ_ONCE(rt5677->cache_restore_pending))
+		return -EBUSY;
+
 	ret = regmap_test_bits(rt5677->regmap, reg, BIT(shift));
 	if (ret < 0)
 		return ret;
@@ -4994,6 +5033,7 @@ static int rt5677_to_irq(struct gpio_chip *chip, unsigned offset)
 static const struct gpio_chip rt5677_template_chip = {
 	.label			= RT5677_DRV_NAME,
 	.owner			= THIS_MODULE,
+	.free			= rt5677_gpio_free,
 	.get_direction		= rt5677_gpio_get_direction,
 	.direction_output	= rt5677_gpio_direction_out,
 	.set			= rt5677_gpio_set,
@@ -5008,6 +5048,7 @@ static void rt5677_init_gpio(struct i2c_client *i2c)
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
 
+	mutex_init(&rt5677->gpio_lock);
 	rt5677->gpio_chip = rt5677_template_chip;
 	rt5677->gpio_chip.ngpio = RT5677_GPIO_NUM;
 	rt5677->gpio_chip.parent = &i2c->dev;
@@ -5074,6 +5115,25 @@ static void rt5677_remove(struct snd_soc_component *component)
 }
 
 #ifdef CONFIG_PM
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
@@ -5116,6 +5176,8 @@ static int rt5677_resume(struct snd_soc_component *component)
 
 		regcache_cache_only(rt5677->regmap, false);
 		ret = regcache_sync(rt5677->regmap);
+		if (!ret)
+			ret = rt5677_restore_gpio_outputs(rt5677);
 		if (ret) {
 			WRITE_ONCE(rt5677->cache_restore_pending, true);
 			regcache_cache_only(rt5677->regmap, true);
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index 6114fd2bd64..39210845499 100644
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
