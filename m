Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234057;
	b=bIrbwTMRxGsLhe3dBIF2zeXiACjvWNupZBp6QPBHZyqomU1yS50EL8pNue1Yu7oySOOc
	 8QNoDYVY4aJp46NwIQgQXzY8ddbGfLyMC8kZV44Nry/n29QbtIn4reP4NGDTstvSby6MR
	 XzXPO5NxBxAc1gMk2WcxkC3qJNpTuErP0tIIRWk8Om96WzE5SU34aWgzTub09znRvu9ai
	 61Jm7B14ZBwIugohmwmpCjKruPOc1j53tlOwGa1n/MgBlLvTSCg5CvCRp8+Y+cgkwn5JA
	 AdxvEieI5IDacUGGmxfdZCI4B5qupdGYVa3ay93uSoUs0bq5kUwtTkRsXRViJ4SxUWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fiVVXzsjFKuUIY7FjM6VYgwnjysOLuvn9xlRRxHs5lI=;
	b=326NBHeyf9ma/+JctTSUm7BxhuMbWr2Fs6TGjT0UXikmOppflIp7cq8jHa/wps+sShJX
	 RO5rjpgHpnrAd66tuu2NtBis/dfjWJd6aYNYfFvAkaUNChn9kkiHpiZ+OmDaj5iWksv6V
	 1CVmAeu16qZO2Linkqq3wEsAdi66BesDdymAkjc068Ge2UFay2P5ZhiEKf14j6VqnhKYi
	 rN7FmGEzK737cU51a0Q6s0at49RYYME99LQEj2+XhIw4DP9uF+c7unXBKJzJTaClFY1Ml
	 m5zvsY3/Rx5HyneCTN55oY19F6CJhwwRxiK7SKXiotIIIks2SxmtjJCA2rEMGXs1ILg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKh32K1c;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B26606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 21:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKh32K1c
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso23308665e9.3
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 13:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798234055; x=1798838855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fiVVXzsjFKuUIY7FjM6VYgwnjysOLuvn9xlRRxHs5lI=;
        b=tKh32K1c1vJouGmjptlAFsZrYjAaKRWS0atp4mqSRkt4T+EUEjMcNaL4dO44xF2w7b
         OuNvV0iAP43frc+fELKe58nk3+ojTC/db2x2xYCxwKZP9F3EGKMYI6DyHGNLQy8coFmP
         eiMBADS80k/eyCtmYKfENjBchkxJVfhNPryGLLT2oE+PBk7Pez/Hz7sVnuaHzeAiWrTb
         wDVFeliclJQKJq19fgORKhHHZTGmpxCvaYx+pRBOxKFZiXfxU0wtzTT+xdavfTA8f/wh
         3ODri84uRRQxtLO8u76BnDrTkH1ERtZ+y0JO1CEecFD0zTRcDyw4SQwe3CQCOuR81lhp
         gJeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234055; x=1798838855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fiVVXzsjFKuUIY7FjM6VYgwnjysOLuvn9xlRRxHs5lI=;
        b=2ZaA7osu1n5sI9Kbo6bxhbvIKqMZgW/iZPLyUR76PbDMNdPwNB3I7nENpSWmwDL2BP
         ZCWUegtKh3wBq00yn2RgLd6AOjg/LH2hIB8/9w5X5FbtpHA9ZlTZ3NAmQ5yJbBT1QDCt
         13vo5ZwAYgKN08I3idj9cfiSlK1xercosPkIc1uiDEkWF3h/MZNcMQIWHwZsLo/PU81V
         Zc+Fl9zQG3ZpILGopK4TYtSOSNNEAboIClw4F7D0v3rNovVEl0QOS7p+cebkDrIp2LHP
         SJ8ooLKmZuur2k5M6NWxhQOKlm9UEJP9vBXqmAghlibPl0rHeksw8yFTP+Io1DRl8FFB
         fISQ==
X-Forwarded-Encrypted: i=1; AL+hErHg1zM20BojnUtsN2/8kkB0EA8V9zf6SjPtterrDr5CYnZOtnBPoaO9c2D6xjqdFgft9M/PKFtc6bb74A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFrnLnWuaROI5tTULH6hVV5Ku/UTN8S8IA9mkI7YNpp8YSV89wA
	bss1lJNqljFKZtS4YADAJ0qq4c5yDTe1gJF5WCiI6XMIJ090LP/pCELL
X-Gm-Gg: AZFdTZcEUAJij48tbE0XQSA9xA4oK/Dgz2x6CK/QNJXdKdYD803MNMFIPUeWNARuMTm
	xTqbsGq0kvFrR8oJh7RYYjcOlYWNn0/bfFvTr9BjcAE9GVc7fDnFsZDNzpbty+fLxkjs3Bu1YU7
	VmB9Y4m7f6bDJZFnR3xG5LU14pzF1vjq3HcXoXOADuu/sDqZOQdJ9DpvmDqojLlsZQ+129spjQj
	wJse+fobHL0jEOQeW7vH483kiB6R0NjK247jr84x43OClHISTywEABLt/8AMsdF2MnJ6as+ZIOm
	Koa2E8YnXtd3mHjWIW8858BewMgmkjSWg3qUeLks7uoIHxCxFXr0a7hOvJBr0wJFkVJD+kmbeYV
	CDIwWOIFAJ5uW/TxZbfHLwcuryb2hBZPgk8PSPdC38esATFRmy/dFXaLMTdMIxfPkaCW7RFpBMq
	kt34g6SeTmMKCBVs7Yi5KLAcRTmcMK85wTV2vSoey5eYUVVbWzQVG1oMIK/k1JZukMyj6BEjKpP
	eSaZEVf0EG6v8QX2Jn6V0oGqqXOOYUCRhiBfu1PlPl5b0KekPUEsHP90pbsfjLrmxiMGu6lVXAh
	USspJH45ouxujd5utkz7xffiXHyw32yvr5R4wwT/0h5g9J7xi6TTne0L7cPYAw7ZE8ND3/eXKWL
	iOF8Pfmbl5Gtar9vFaHoGQTfQStWViJXcszfdaKe1/dj35s1d98cOoYhN
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr209657105e9.27.1798234055359;
        Fri, 25 Dec 2026 13:27:35 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm511895535e9.14.2026.12.25.13.27.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:27:34 -0800 (PST)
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
Subject: [PATCH v11 10/10] ASoC: rt5677: Restore GPIO outputs on resume
Date: Fri, 25 Dec 2026 22:27:05 +0100
Message-ID: <20261225212705.67862-11-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
References: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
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
Keep the codec available on restore failure and program the
output direction again at the next amplifier transition.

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

Retry transient restore errors. Keep the known safe low level
for Yoga Book amplifiers after a failed shutdown.

Skip uncertain outputs on other boards regardless of
polarity. Reapply the direction on subsequent value writes for
known outputs, including after a failed resume restore.

Sashiko reported the request and suspend races. OpenAI Codex
assisted with analysis, implementation and testing.

Fixes: 21c00e5df439 ("ASoC: rt5677: Enable jack detect while DSP is running")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c           | 145 +++++++++++++++++++++++++++-
 sound/soc/codecs/rt5677.h           |   3 +
 sound/soc/intel/boards/cht_rt5677.c |   6 +-
 3 files changed, 147 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index e8c399f9048bb..5e75bce460d13 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -5036,6 +5036,87 @@ static int rt5677_update_gpio_bits(struct rt5677_priv *rt5677, unsigned offset,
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
+	/* A value-only consumer must also recover a lost direction. */
+	if (mask == RT5677_GPIOx_OUT_MASK &&
+	    (rt5677->gpio_ctrl2_val & (RT5677_GPIOx_DIR_OUT << shift))) {
+		mask |= RT5677_GPIOx_DIR_MASK;
+		val |= RT5677_GPIOx_DIR_OUT;
+	}
+
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		ret = -EBUSY;
+	else
+		ret = rt5677_update_gpio_bits(rt5677, offset, mask, val);
+	if (ret) {
+		/* Do not replay either level after an ambiguous transfer. */
+		if (rt5677->yoga_book && (offset == RT5677_GPIO3 || offset == RT5677_GPIO5) &&
+		    (mask & RT5677_GPIOx_OUT_MASK) && !(val & RT5677_GPIOx_OUT_MASK)) {
+			rt5677->gpio_ctrl2_val &= ~(RT5677_GPIOx_OUT_MASK << shift);
+			rt5677->gpio_uncertain &= ~BIT(offset);
+		} else {
+			rt5677->gpio_uncertain |= BIT(offset);
+		}
+		return ret;
+	}
+
+	rt5677->gpio_uncertain &= ~BIT(offset);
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
+	rt5677->gpio_uncertain &= ~BIT(offset);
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
@@ -5043,7 +5124,7 @@ static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 	int level = value ? RT5677_GPIOx_OUT_HI : RT5677_GPIOx_OUT_LO;
 	int m = RT5677_GPIOx_OUT_MASK;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, level);
+	return rt5677_gpio_update(rt5677, offset, m, level);
 }
 
 static int rt5677_gpio_direction_out(struct gpio_chip *chip,
@@ -5054,7 +5135,7 @@ static int rt5677_gpio_direction_out(struct gpio_chip *chip,
 	int m = RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK;
 	int v = RT5677_GPIOx_DIR_OUT | level;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
@@ -5062,6 +5143,10 @@ static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
 	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
 	int value, ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EAGAIN;
+
 	ret = regmap_read(rt5677->regmap, RT5677_GPIO_ST, &value);
 	if (ret < 0)
 		return ret;
@@ -5075,7 +5160,7 @@ static int rt5677_gpio_direction_in(struct gpio_chip *chip, unsigned offset)
 	int m = RT5677_GPIOx_DIR_MASK;
 	int v = RT5677_GPIOx_DIR_IN;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset)
@@ -5086,6 +5171,13 @@ static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset
 	unsigned int reg = bank ? RT5677_GPIO_CTRL3 : RT5677_GPIO_CTRL2;
 	int ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	/* Suspend can intervene between request and gpiolib's direction query. */
+	if (!bank && (READ_ONCE(rt5677->cache_restore_pending) ||
+		      (rt5677->gpio_ctrl2_val & BIT(shift))))
+		return rt5677->gpio_ctrl2_val & BIT(shift) ?
+			GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
+
 	ret = regmap_test_bits(rt5677->regmap, reg, BIT(shift));
 	if (ret < 0)
 		return ret;
@@ -5160,6 +5252,8 @@ static int rt5677_to_irq(struct gpio_chip *chip, unsigned offset)
 static const struct gpio_chip rt5677_template_chip = {
 	.label			= RT5677_DRV_NAME,
 	.owner			= THIS_MODULE,
+	.request		= rt5677_gpio_request,
+	.free			= rt5677_gpio_free,
 	.get_direction		= rt5677_gpio_get_direction,
 	.direction_output	= rt5677_gpio_direction_out,
 	.set			= rt5677_gpio_set,
@@ -5174,6 +5268,7 @@ static int rt5677_init_gpio(struct i2c_client *i2c)
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
 
+	mutex_init(&rt5677->gpio_lock);
 	rt5677->gpio_chip = rt5677_template_chip;
 	rt5677->gpio_chip.ngpio = RT5677_GPIO_NUM;
 	rt5677->gpio_chip.parent = &i2c->dev;
@@ -5280,6 +5375,45 @@ static void rt5677_remove(struct snd_soc_component *component)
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
+		if (rt5677->gpio_uncertain & BIT(i))
+			continue;
+		if (rt5677->gpio_ctrl2_val & (RT5677_GPIOx_DIR_OUT << (3 * i)))
+			mask |= (RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK) << (3 * i);
+	}
+
+	if (mask) {
+		int ret, attempt;
+
+		for (attempt = 0; attempt < 3; attempt++) {
+			ret = regmap_update_bits(rt5677->regmap, RT5677_GPIO_CTRL2,
+						 mask, rt5677->gpio_ctrl2_val);
+			if (!ret)
+				return 0;
+			usleep_range(1000, 2000);
+		}
+		return ret;
+	}
+#endif
+	return 0;
+}
+
 static int rt5677_suspend(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
@@ -5307,7 +5441,7 @@ static int rt5677_suspend(struct snd_soc_component *component)
 			if (ret)
 				return ret;
 		}
-		WRITE_ONCE(rt5677->cache_restore_pending, true);
+		rt5677_gpio_block(rt5677);
 		regcache_cache_only(rt5677->regmap, true);
 		regcache_mark_dirty(rt5677->regmap);
 
@@ -5330,6 +5464,7 @@ static int rt5677_resume(struct snd_soc_component *component)
 		return 0;
 
 	if (rt5677->cache_restore_pending) {
+		rt5677_gpio_block(rt5677);
 		rt5677->pll_src = 0;
 		rt5677->pll_in = 0;
 		rt5677->pll_out = 0;
@@ -5340,6 +5475,8 @@ static int rt5677_resume(struct snd_soc_component *component)
 
 		regcache_cache_only(rt5677->regmap, false);
 		ret = regcache_sync(rt5677->regmap);
+		if (!ret && rt5677_restore_gpio_outputs(rt5677))
+			dev_err(rt5677->dev, "Failed to restore GPIO outputs\n");
 		if (ret) {
 			WRITE_ONCE(rt5677->cache_restore_pending, true);
 			regcache_cache_only(rt5677->regmap, true);
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index d19d982f1f9c5..9ad6b96f87105 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -1786,6 +1786,9 @@ struct rt5677_priv {
 	enum rt5677_type type;
 #ifdef CONFIG_GPIOLIB
 	struct gpio_chip gpio_chip;
+	struct mutex gpio_lock; /* Protect GPIO_CTRL2 output state */
+	u16 gpio_ctrl2_val;
+	u16 gpio_uncertain;
 #endif
 	bool dsp_vad_en_request; /* DSP VAD enable/disable request */
 	bool dsp_vad_en; /* dsp_work parameter */
diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 4465ff9b50481..1b1ba41e16edf 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -129,7 +129,7 @@ static int cht_rt5677_hp_event(struct snd_soc_dapm_widget *w,
 	struct snd_soc_card *card = snd_soc_dapm_to_card(w->dapm);
 	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
 
-	return gpiod_set_value_cansleep(ctx->gpio_hp_en,
+	return gpiod_direction_output(ctx->gpio_hp_en,
 					 SND_SOC_DAPM_EVENT_ON(event));
 }
 
@@ -146,7 +146,7 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 	/* Shut down both stages even if one GPIO write fails. */
 	if (!enable) {
 		ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1, 0);
-		rollback_ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 0);
+		rollback_ret = gpiod_direction_output(ctx->gpio_spk_en2, 0);
 		return ret ?: rollback_ret;
 	}
 
@@ -162,7 +162,7 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 	if (ret)
 		goto disable_boost;
 
-	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 1);
+	ret = gpiod_direction_output(ctx->gpio_spk_en2, 1);
 	if (ret)
 		goto disable_boost;
 
