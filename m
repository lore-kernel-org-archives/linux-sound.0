Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207578;
	b=TD+EOX3xN9IRmlP/A6OKmc3hiKTfNNT7aG+psj1YBCj2V7K9vVe/ugBvyO4PVZpcKKkz
	 TtBOWX7bcEt07e7TQel1yiuula0zRgnz6p/MFGdMj8D9HeCSWX2eF2iupufxDtBvQT8Jz
	 FqPizHIVbDgV4xHtpg+lIVG8GZX7QZtNOSUfvhhsB8EbHtmqa8sWnHPBQvj4baVN4gxSK
	 eLzQL1jmJoYK3nOgSR240EN0FHj0/n5Y4lYcIa1DRAk0EHJIBe/QMZonpE7Q2a5aQ+hBM
	 zwKQI7MysqRTXA0KYQUnAhhM08s2bomrPrYQPhkjg62tHV5rZgcoxC4rRa7+7UK1bUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W5E2mhx4wmsd2Cst5IUylz4ihVgN8C0yU7m42qSg/NM=;
	b=aAaXBYYStOY9pHlWRqL3AnrT4eQgc8I+jIBygifu0fFTRq0FxsxFGxxz76UR3LHqJe4O
	 y9kfycpMV0b9Zg5WRr23qeuEtAFEXRyiXEU8B/hEhlPXQS4QreVMJD8eeGpPx4k8uTgip
	 nURNgqBTXZdIROWngHiiKnVJ/Or9F16XcrkUc8HhT5UZ0w2hCjGsbLf5liy5yuDtKQ+CD
	 2cIRgStK8F25DWB6/9jEHmKFSd/1tnJZtr0cZ1VrjyW/Tz4dfF66y8ElO6ttQAo+zd1WW
	 SAvuS+soF72lKMtxi3fJ028y5sUG9fPe3FplxQrTcvKMiN3QiIwnheh0ZLb6eiZ7DwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sBRE/N4k";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2EE606A320
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 14:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB2EE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBRE/N4k
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so2203738f8f.0
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 06:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207576; x=1798812376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W5E2mhx4wmsd2Cst5IUylz4ihVgN8C0yU7m42qSg/NM=;
        b=sBRE/N4kLFAyspYDw/EfB4gdIImsxVTyfYvdn6wYeDY7pqTOMdtsqMXtaIqKmp2f5D
         MySeJaYBCYuk5QilFM1mjez7lvnl1yZvZA8W4P1TsRO3TVH+BgFloJbmHZvRwuwLgWZj
         5UG5uj72z8t7UM4/IOw0QpXpHLLlT5nHp0FpfJy228xwV+gRiKo9o4z4xg4uhH5C90Np
         uN9zwrFh0xsNcR8VRtSF0FryUoqJmrl8e79u/pOwuwFHeTDeFyYeuWak9As5aIV/9tez
         nkgTz61iSwnvRbGLdSIEPsJGqKaORLsJbv70l0eaXM/dn8KXW99T7aFJNjpeGR4XcC3o
         8d+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207576; x=1798812376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W5E2mhx4wmsd2Cst5IUylz4ihVgN8C0yU7m42qSg/NM=;
        b=2hQnF5AzSOGjRgT9BvqaWGXECItUI2cFYgw8x6j2VRnSZGcoNgLr83JJOY+gWlOB95
         0ajouRiKDSBa0VfQkBQKmeLr2NIZH9siBzQU0r593kg0OmYUGEN2j8Rlpjuocs2ZtBy3
         6FQBRbxFYN5U1UYIWqK3Hu1yWE/WocyFAZejuT1fK3qho7OcBtirlkufglV7/qIsxvNy
         Aw1kxgH2C3LjfoP28KrgKyRRv1fi7EO1Abd4loTQK34rQSzNLp8HAXMQb1eE2Ly8Q0Gw
         GyO4bIni4R27U0u10gbViAbAFD6GT4mplnIUpruFNSbRo/r86K0h+qgSMUjgGRgKVRiI
         p6XA==
X-Forwarded-Encrypted: i=1; AL+hErFXB989cGgHPLMlC92TOEaCJUm7GmOUmXRkPAcN/6pXqadXJPs4r/dfiYsgHinBnbhP0xN2w0VdU52CFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG49RWuCjEh3cNDPLfimItSAQvVAHZl97wtbDi4msBeBo8Ap1kq
	SE4ydv/waCt6K5s8m2KX2JxBY4CkLtl/wwMOXxbcs96WeQOno7ISG6hP
X-Gm-Gg: AZFdTZdPLw8f72JDsE/LGHa4rpaQ2YqLptvpuSaUhaMujSoVTPkS2yVFPZGMa+tmFIi
	j7bmvGaeie/oNTbe8ApGfLrhR7WcGtOF8Btv2j8jiMsBIMXBOMYIiESLoCAeNgOGns8kI5GFnW4
	un2bv02Pp2tGKKIrIPEui70ZmwH+nvyTHJVXTU8eVMcf7Et+5muD5kpnQFiRxJGI+enZam1P8EL
	1ShP7NOMZstZlX0imlxY6Fh/UkiqM4sx8NX3Gp5sqsNbxvLu06dupXLMif9z5/peJD/BZfsmOMd
	6OhxQ8BOSney0rHrA+37P+Ezu9by+HbwUDZf5Kv7OAiDwpOVUKIxvclx8uOpkjA0aaerfB2XHQ0
	h7/RZkDPrJ5hZSBkf6MtjFeqIfh8d/TXc9p90ISttLtbSnPBJJTs8RKECkX+iM7v3PWQjng3aaW
	25qtYbDZn7q49A3QiO24m9r05Pa0I5XDVVliBr1SGt3rInZgqnuXZ0kCRs9nAfH+MA0rZ9Pb9sO
	5DxlclNJVXzcnEWSOsYxONr7WFfJScD7GGWotnKHOg3sh1RaZvrXIPrNo7J4FFrpbgfY3EkGNRe
	+Grm2NzVaW78/zHik+tTK4Tp+aKk/O7JCXplPPoncv2i5FTwnuLhZ4LwuUxF+iYVpjcBysDUAPY
	KIYHejVPHd5VySrrSksE64baNZ9TxXzrYW+umMQJImvw0VLah263B
X-Received: by 2002:a05:6000:1868:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4effe8ba48fmr21046532f8f.9.1798207575719;
        Fri, 25 Dec 2026 06:06:15 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.06.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:06:15 -0800 (PST)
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
Subject: [PATCH v9 10/10] ASoC: rt5677: Restore GPIO outputs on resume
Date: Fri, 25 Dec 2026 15:05:45 +0100
Message-ID: <20261225140546.445667-11-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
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

Retry transient restore errors and remember a requested low
level on Yoga Book amplifier outputs even if the transfer fails.

Sashiko reported the request and suspend races. OpenAI Codex
assisted with analysis, implementation and testing.

Fixes: 21c00e5df439 ("ASoC: rt5677: Enable jack detect while DSP is running")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 128 ++++++++++++++++++++++++++++++++++++--
 sound/soc/codecs/rt5677.h |   2 +
 2 files changed, 126 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index ea68ee9beedc3..6d5e15d0f903d 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -4960,6 +4960,74 @@ static int rt5677_update_gpio_bits(struct rt5677_priv *rt5677, unsigned offset,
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
+	/* Never replay a failed amplifier shutdown after codec reset. */
+	if (rt5677->yoga_book && (offset == RT5677_GPIO3 || offset == RT5677_GPIO5) &&
+	    (mask & RT5677_GPIOx_OUT_MASK) && !(val & RT5677_GPIOx_OUT_MASK))
+		rt5677->gpio_ctrl2_val &= ~(RT5677_GPIOx_OUT_MASK << shift);
+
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
@@ -4967,7 +5035,7 @@ static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 	int level = value ? RT5677_GPIOx_OUT_HI : RT5677_GPIOx_OUT_LO;
 	int m = RT5677_GPIOx_OUT_MASK;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, level);
+	return rt5677_gpio_update(rt5677, offset, m, level);
 }
 
 static int rt5677_gpio_direction_out(struct gpio_chip *chip,
@@ -4978,7 +5046,7 @@ static int rt5677_gpio_direction_out(struct gpio_chip *chip,
 	int m = RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK;
 	int v = RT5677_GPIOx_DIR_OUT | level;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
@@ -4986,6 +5054,10 @@ static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
 	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
 	int value, ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EAGAIN;
+
 	ret = regmap_read(rt5677->regmap, RT5677_GPIO_ST, &value);
 	if (ret < 0)
 		return ret;
@@ -4999,7 +5071,7 @@ static int rt5677_gpio_direction_in(struct gpio_chip *chip, unsigned offset)
 	int m = RT5677_GPIOx_DIR_MASK;
 	int v = RT5677_GPIOx_DIR_IN;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset)
@@ -5010,6 +5082,12 @@ static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset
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
@@ -5084,6 +5162,8 @@ static int rt5677_to_irq(struct gpio_chip *chip, unsigned offset)
 static const struct gpio_chip rt5677_template_chip = {
 	.label			= RT5677_DRV_NAME,
 	.owner			= THIS_MODULE,
+	.request		= rt5677_gpio_request,
+	.free			= rt5677_gpio_free,
 	.get_direction		= rt5677_gpio_get_direction,
 	.direction_output	= rt5677_gpio_direction_out,
 	.set			= rt5677_gpio_set,
@@ -5098,6 +5178,7 @@ static int rt5677_init_gpio(struct i2c_client *i2c)
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
 
+	mutex_init(&rt5677->gpio_lock);
 	rt5677->gpio_chip = rt5677_template_chip;
 	rt5677->gpio_chip.ngpio = RT5677_GPIO_NUM;
 	rt5677->gpio_chip.parent = &i2c->dev;
@@ -5185,6 +5266,43 @@ static void rt5677_remove(struct snd_soc_component *component)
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
@@ -5200,7 +5318,7 @@ static int rt5677_suspend(struct snd_soc_component *component)
 	/* Drain bias transactions after disabling the IRQ, before reset. */
 	guard(mutex)(&rt5677->dsp_mode_lock);
 	if (!rt5677->dsp_vad_en) {
-		WRITE_ONCE(rt5677->cache_restore_pending, true);
+		rt5677_gpio_block(rt5677);
 		regcache_cache_only(rt5677->regmap, true);
 		regcache_mark_dirty(rt5677->regmap);
 
@@ -5228,6 +5346,8 @@ static int rt5677_resume(struct snd_soc_component *component)
 
 		regcache_cache_only(rt5677->regmap, false);
 		ret = regcache_sync(rt5677->regmap);
+		if (!ret)
+			ret = rt5677_restore_gpio_outputs(rt5677);
 		if (ret) {
 			WRITE_ONCE(rt5677->cache_restore_pending, true);
 			regcache_cache_only(rt5677->regmap, true);
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index 69fb4ecc1a44c..a8396f2eb242d 100644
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
