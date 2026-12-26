Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298459;
	b=HMT7xax5cRpzsIfF4kICsRSOVtawWt44pypNgA4OXTjeSteaZAgCVDABst0P9u+CVolH
	 /areSz8mtpWMcJ6s0bqOj+kUhTA/seoTw2vTwuNvOL5pLOhdKM/2byj6Oh/ZJbdKDSbt1
	 3ntQNP2sjl5EYspWGxNKuugbweCRUqxXboRUzaz3Hz5mDL9c2v64hckNhCGfs/4+5Q1J/
	 eG3y+LBGWh++Pv9nSUZ0pcN9jPYygP5eZIgjppoj9YHBxkt+SNM8PyW36r1Z1QJcvltuI
	 67myPco1VRzMQ38v85664rFqzMNOSXaOYaNw+Hjod7AhfVysStPz6541/L/b8qRCNnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eslwyj0nxYWkSM3qBfhvDVLPInkqOPW4SbUIbOqzSwI=;
	b=tOnzXuDW63MmfJiAwl5y8PQBWHmTDbFUsABaB5Byj+xlMuAB/S92wzd07Z9/HG6Iu9aA
	 aEP4qBiKdJV1CX6yIx7pRYXHUH0BnO7VeThd8d7TxsVQvgbusZbNlyUijsHRME4dEcPU0
	 XBYKrnYXvDvP2CBjj5fhm0KGjYojUP9OtqXH/q7K+G+YzEpSpjR/bsHJsXs7eQG7Cn1Dr
	 48YZhMKzavDYKmGhaNHdiV1tf3D84TvG8AXJm2SU6X0fHqjS10xFV78ezSkhOsbrbN8BR
	 eeXh5tB/ZF4+oacafed/PSNyXHa3KN+rHlkcVRs65yO1tH61WnX5a2ek61Tu7UvIDHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=besX0Mjy;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A06606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 15:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=besX0Mjy
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso25835325e9.2
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 07:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298457; x=1798903257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eslwyj0nxYWkSM3qBfhvDVLPInkqOPW4SbUIbOqzSwI=;
        b=besX0MjyITHEKZcdpdTP9h5vVGAOMNZz9/q2Mvu1MbkH3nrsSxmWRX0YKkm+ocHm9H
         13Z0lVgjw9QMx+sgiE9AFIHQt8IpWbMDAxPezuPI0t3p5k1UryghBKU9i46cpGtGdNZD
         V3qJRoW7JjTBvy7QnWCkXurF6k3iYOOvzbwHWjhS6vYArb7S60FL4FhEQPRkI0qR4AeS
         H0L5EXqXQTYQvsROSQJQxhDcmdTbo4WKs3h7l0ccLqMr5yfixs/JvGCmVWZzWYtLi4Ju
         dfCLehT9MdbhH4/WjEtSI4IDz8xB2bp49sg6NGomRQ8Dy3koAKYgMK2cpuFLNhDg+QnX
         RKCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298457; x=1798903257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eslwyj0nxYWkSM3qBfhvDVLPInkqOPW4SbUIbOqzSwI=;
        b=Cl0aIowEfUw/g3Ey+djkN+p5GZgm1Hu3IjHMuXf5ep2XlapzrV+rgAnXM+QJ9IbM2K
         z4fy1I+rUYoeNWyVhtBxyxlAF9gnGXvHxZ7uyBwwzUmmKkOr41bZPtO+mSXdWUZSXARQ
         CwHsoayiw4q+JkfPZf+EDUjT9HW3efRBSgaiR3+u4aIwQxjWvrucTs0xraQ0/qWKL01Z
         zLI2S9M90NCUjP5ztJUfS+zC58zyZjzc2hRblZQQY7TzlYj4xIS3JL6v9HMxPLXvF9Vk
         CA4AmmAN08eZKHvBCahdyJ4C4WIsSQdzzvWSzhRerlgREna3RF7HEDIvuRne4mDtxQFC
         4jKA==
X-Forwarded-Encrypted: i=1; AL+hErEJRNvwSUkLzOhS2+umXl5InVa0JuUJajUI/HjS/odjTsRKhLoRMvTkp0BO3s3VrU/dK0pLy/jqwkBU2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEfnnUh7rj2NHeUP0gHd9IJ2teHwb0ZRP1wvOvpAPvoPGR1ycNo
	83xoJpR00DHXV8CYH3SLIEbv16GW2n0Oll2nei/RW1YhmHLVFn8E/FbK
X-Gm-Gg: AZFdTZe5sidvA6k2YDKzBpaMva9FcCoQwlbrda9DKapBmzUnFKu0OBTp2+gO/RsHFKp
	pIjmzIXWzxlG6uWgvc6KW3RdLHv5+Q3rvZEMnQqmU+nJZlRp8Qlih3Lrd+YW297/n/G0hZh8maU
	fIzRn26S9abn7YS3KNP2mY2ggXQiL6D+HxAGiNTPeNI5/91IF/JCybKe9KKtPjbKn9YZ0wio/Pa
	38m3J+IYZQDm2sd2tvVGqzS5S05iMeFXmM7SSlLpflZoiMbAsXiisLr2F822wA5mnz7ivTDUGMa
	EUseVwkDGtuPk0gcv/CZyH1eQVK8cjgfcpRockJAVDQhuJF2/lLliYAIIUgiCalnpKR+tZqDqG3
	cL2yYrNenZcJSXcfQJOJTfiipQ6aZVpDsFn29NkXK0cRsL8yip0Spzx8x/MmEFyKOkEL8zhc00P
	VTSSm60ockUhcKDrasQyz0bT6Kmn8jj/5Al2L9wawgz/WDTDMpbdjyWB0mqSZNszpvd4H0wRDWL
	21wGQ+OiNzV69DKVI/2+LzQZvF5pPd4YN3MXqqx9t4tJUD3+DhRW5TShpd3WxDNi6Pecb0fTras
	howaE72XaRnrgQ8B+Q1dEIntv4c+JDup0obgCamxOQWKyPB3pPXjfRT40zyFmHOshKHeFYe6lRk
	COHgxBDQeMzM/M6W00BYnkbSG5X0d8IVCIVaMmD3KCsOPuxSUpKMklXs=
X-Received: by 2002:a05:600c:4e53:b0:4bd:8449:790b with SMTP id 5b1f17b1804b1-4bdcf8be8c4mr235277235e9.5.1798298457015;
        Sat, 26 Dec 2026 07:20:57 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:56 -0800 (PST)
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
Subject: [PATCH v16 10/11] ASoC: rt5677: Restore GPIO outputs on resume
Date: Sat, 26 Dec 2026 16:20:26 +0100
Message-ID: <20261226152027.1039334-11-mauriziocasciano7@gmail.com>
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

Reject writes blocked by suspend before changing the shadow.
Publish completion under the same lock as GPIO restoration.

An output write can reach the chip despite a bus error. A later
direction read may then tell gpiolib the line is an output while
the shadow still says input. Include the direction in value
writes to GPIO1 through GPIO5 even in this case.

Sashiko reported the request and suspend races. OpenAI Codex
assisted with analysis, implementation and testing.

Use the direction sampled on request so a second transfer failure
cannot leave gpiolib with stale flags. Invalidate the sample after
an ambiguous write or reset. If a requested output still reads as
input after a skipped or failed restore, return an error to preserve
gpiolib's output flag for the next value write.

Drain GPIO access before component power-off and invalidate the
direction samples while preserving the requested output levels.
Mark only successfully restored outputs valid again. A second
suspend can then use their saved directions even when there was
no intervening GPIO write.

Fixes: 21c00e5df439 ("ASoC: rt5677: Enable jack detect while DSP is running")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c           | 174 +++++++++++++++++++++++++++-
 sound/soc/codecs/rt5677.h           |   4 +
 sound/soc/intel/boards/cht_rt5677.c |   6 +-
 3 files changed, 176 insertions(+), 8 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 6a835da702e5b3d32feb5aa04628461cf8659675..a0a2d030ab15dc342c7830af1728a48cbe2a2910 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -5094,6 +5094,91 @@ static int rt5677_update_gpio_bits(struct rt5677_priv *rt5677, unsigned offset,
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
+	guard(mutex)(&rt5677->gpio_lock);
+	if (offset >= RT5677_GPIO6)
+		return rt5677_update_gpio_bits(rt5677, offset, mask, val);
+
+	/* gpiolib may have learned the output direction from hardware. */
+	if (mask == RT5677_GPIOx_OUT_MASK) {
+		mask |= RT5677_GPIOx_DIR_MASK;
+		val |= RT5677_GPIOx_DIR_OUT;
+	}
+
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EBUSY;
+
+	/* A failed write can change the hardware despite the error. */
+	rt5677->gpio_dir_valid &= ~BIT(offset);
+	ret = rt5677_update_gpio_bits(rt5677, offset, mask, val);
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
+	rt5677->gpio_dir_valid |= BIT(offset);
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
+	rt5677->gpio_dir_valid |= BIT(offset);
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
+	rt5677->gpio_dir_valid &= ~BIT(offset);
+	rt5677->gpio_ctrl2_val &= ~(RT5677_GPIOx_DIR_MASK << (offset * 3));
+}
+
 static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 			   int value)
 {
@@ -5101,7 +5186,7 @@ static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 	int level = value ? RT5677_GPIOx_OUT_HI : RT5677_GPIOx_OUT_LO;
 	int m = RT5677_GPIOx_OUT_MASK;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, level);
+	return rt5677_gpio_update(rt5677, offset, m, level);
 }
 
 static int rt5677_gpio_direction_out(struct gpio_chip *chip,
@@ -5112,7 +5197,7 @@ static int rt5677_gpio_direction_out(struct gpio_chip *chip,
 	int m = RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK;
 	int v = RT5677_GPIOx_DIR_OUT | level;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
@@ -5120,6 +5205,10 @@ static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
 	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
 	int value, ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EAGAIN;
+
 	ret = regmap_read(rt5677->regmap, RT5677_GPIO_ST, &value);
 	if (ret < 0)
 		return ret;
@@ -5133,7 +5222,7 @@ static int rt5677_gpio_direction_in(struct gpio_chip *chip, unsigned offset)
 	int m = RT5677_GPIOx_DIR_MASK;
 	int v = RT5677_GPIOx_DIR_IN;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset)
@@ -5142,12 +5231,30 @@ static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset
 	unsigned int shift = RT5677_GPIOx_DIR_SFT + (offset % 5) * 3;
 	unsigned int bank = offset / 5;
 	unsigned int reg = bank ? RT5677_GPIO_CTRL3 : RT5677_GPIO_CTRL2;
+	bool output;
 	int ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	output = !bank && (rt5677->gpio_ctrl2_val & BIT(shift));
+
+	/* Use the request sample even if the next bus access would fail. */
+	if (!bank && (rt5677->gpio_dir_valid & BIT(offset)))
+		return output ? GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
+	if (!bank && READ_ONCE(rt5677->cache_restore_pending))
+		return -EIO;
+
 	ret = regmap_test_bits(rt5677->regmap, reg, BIT(shift));
 	if (ret < 0)
 		return ret;
 
+	/*
+	 * Reset can leave a requested output as an input if restoration
+	 * failed or was skipped. Reporting input would clear gpiolib's
+	 * output flag and prevent the next value write from repairing it.
+	 */
+	if (output && !ret)
+		return -EIO;
+
 	return ret ? GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
 }
 
@@ -5218,6 +5325,8 @@ static int rt5677_to_irq(struct gpio_chip *chip, unsigned offset)
 static const struct gpio_chip rt5677_template_chip = {
 	.label			= RT5677_DRV_NAME,
 	.owner			= THIS_MODULE,
+	.request		= rt5677_gpio_request,
+	.free			= rt5677_gpio_free,
 	.get_direction		= rt5677_gpio_get_direction,
 	.direction_output	= rt5677_gpio_direction_out,
 	.set			= rt5677_gpio_set,
@@ -5232,6 +5341,7 @@ static int rt5677_init_gpio(struct i2c_client *i2c)
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
 
+	mutex_init(&rt5677->gpio_lock);
 	rt5677->gpio_chip = rt5677_template_chip;
 	rt5677->gpio_chip.ngpio = RT5677_GPIO_NUM;
 	rt5677->gpio_chip.parent = &i2c->dev;
@@ -5331,6 +5441,11 @@ static void rt5677_remove(struct snd_soc_component *component)
 
 	/* The Yoga Book GPIO provider outlives a sound card rebind. */
 	if (!rt5677->yoga_book) {
+#ifdef CONFIG_GPIOLIB
+		/* Drain GPIO users before reset and invalidate the sampled directions. */
+		guard(mutex)(&rt5677->gpio_lock);
+		rt5677->gpio_dir_valid = 0;
+#endif
 		rt5677_power_off(rt5677);
 		/* The next bind reuses this I2C device and its register cache. */
 		WRITE_ONCE(rt5677->cache_restore_pending, true);
@@ -5339,6 +5454,53 @@ static void rt5677_remove(struct snd_soc_component *component)
 	}
 }
 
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
+	int ret = 0;
+
+#ifdef CONFIG_GPIOLIB
+	unsigned int mask = 0, outputs = 0;
+	unsigned int i;
+
+	guard(mutex)(&rt5677->gpio_lock);
+	/* Reset invalidates direction samples, including skipped outputs. */
+	rt5677->gpio_dir_valid = 0;
+	for (i = 0; i < RT5677_GPIO6; i++) {
+		if (rt5677->gpio_uncertain & BIT(i))
+			continue;
+		if (rt5677->gpio_ctrl2_val & (RT5677_GPIOx_DIR_OUT << (3 * i))) {
+			mask |= (RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK) << (3 * i);
+			outputs |= BIT(i);
+		}
+	}
+
+	if (mask) {
+		int attempt;
+
+		for (attempt = 0; attempt < 3; attempt++) {
+			ret = regmap_update_bits(rt5677->regmap, RT5677_GPIO_CTRL2,
+						 mask, rt5677->gpio_ctrl2_val);
+			if (!ret) {
+				rt5677->gpio_dir_valid = outputs;
+				break;
+			}
+			usleep_range(1000, 2000);
+		}
+	}
+#endif
+	WRITE_ONCE(rt5677->cache_restore_pending, false);
+	return ret;
+}
+
 #ifdef CONFIG_PM
 static int rt5677_suspend(struct snd_soc_component *component)
 {
@@ -5368,7 +5530,7 @@ static int rt5677_suspend(struct snd_soc_component *component)
 				dev_err(rt5677->dev, "Retry DSP shutdown on resume: %d\n",
 					ret);
 		}
-		WRITE_ONCE(rt5677->cache_restore_pending, true);
+		rt5677_gpio_block(rt5677);
 		regcache_cache_only(rt5677->regmap, true);
 		regcache_mark_dirty(rt5677->regmap);
 
@@ -5398,6 +5560,7 @@ static int rt5677_resume(struct snd_soc_component *component)
 		return 0;
 
 	if (rt5677->cache_restore_pending) {
+		rt5677_gpio_block(rt5677);
 		rt5677->pll_src = 0;
 		rt5677->pll_in = 0;
 		rt5677->pll_out = 0;
@@ -5413,6 +5576,8 @@ static int rt5677_resume(struct snd_soc_component *component)
 			ret = rt5677_release_dsp(rt5677);
 		if (!ret)
 			ret = regcache_sync(rt5677->regmap);
+		if (!ret && rt5677_restore_gpio_outputs(rt5677))
+			dev_err(rt5677->dev, "Failed to restore GPIO outputs\n");
 		if (ret) {
 			WRITE_ONCE(rt5677->cache_restore_pending, true);
 			regcache_cache_only(rt5677->regmap, true);
@@ -5421,7 +5586,6 @@ static int rt5677_resume(struct snd_soc_component *component)
 			gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
 			return ret;
 		}
-		WRITE_ONCE(rt5677->cache_restore_pending, false);
 		if (rt5677->dsp_vad_en) {
 			/* Allow MCLK to settle, as when leaving bias OFF. */
 			schedule_delayed_work(&rt5677->dsp_work,
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index af1f974bfb17acd4073d15c9b761d7c3484c35df..8d01a46fdafbe6baa0512ef52c72073b2203c98e 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -1786,6 +1786,10 @@ struct rt5677_priv {
 	enum rt5677_type type;
 #ifdef CONFIG_GPIOLIB
 	struct gpio_chip gpio_chip;
+	struct mutex gpio_lock; /* Protect GPIO_CTRL2 output state */
+	u16 gpio_ctrl2_val;
+	u16 gpio_uncertain;
+	u16 gpio_dir_valid;
 #endif
 	bool dsp_vad_en_request; /* DSP VAD enable/disable request */
 	bool dsp_vad_en; /* dsp_work parameter */
diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 1b173d36cd501a14e16704b30eb6f105d6f62fb4..824bbcb06a6d5c218d76284e0666f60793bf03e0 100644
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
 
