Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313607;
	b=SXAsIiNLiytyh8JW3V/4aGR/1al1EA93CJWqMY33QCftJj0aFWS+r3DMj1/IUP4vJkNw
	 nD+PZYzporkUiWV5eNynN9O+eFsJppiDXERV72uVxMzTNsfVAftbT9qsDhIYRJe9lyC2z
	 pYZrI1RuLWxV2ux5b3lveGp7cwF67nIT+N7uSk+l4+GqJzWGE8sHawVi8UU5II2vttfdf
	 KMonez4EPY2h2sBCD/SJ4DGldoC0qbBjsyCfmFzj4KzxBpieTOikoiOdobR8qNtsiOHJr
	 xgBtGDUgtsAJYkWzZkZufX3TmW9RwnWXhusapyqn4P5avOhUgl/pxUw9WQFTSM4OTbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PtLNWjqwKZZoYv/GraCil1ry7u22Pweb6k/V+11EzHY=;
	b=jVY4mYFqYnE2BaUdJQmCeWV9JMb6OZIva071d+jQdzaGgHRgE4Xzhk1MaqrMo4loBzWX
	 JJiQNMFnCDjvILpBZfOoVu+QvkvdTA2HVnfHaLOK4BqnzatjUUs++jDohGUCE+L0dMVa8
	 8l6930sz7zh82YQomFpXi/Qa0+unQqoBHCNVOdZ650SOJgVhJTnN+oU1/JirOPAaajg2n
	 WmBN4Z2dOqoWdK2fIEX2NyZ2GtWlBbxREyMILhdjv1cNPibnsezW4gIhVNJ9K7vOUyiPB
	 BDUngeoV067A+82eeMfAlRFYeiorDgphJHyCa1v1wK4QjCX1583Oj4UML81gDeVcUQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHyo+5oI;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABB9606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 19:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ABB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHyo+5oI
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so2582584f8f.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 11:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313605; x=1798918405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PtLNWjqwKZZoYv/GraCil1ry7u22Pweb6k/V+11EzHY=;
        b=RHyo+5oIFl7WzXwd2pP4UTMcVJ7uf7Q+lJ7wF+Jf9mPaebSTTlmmNEzqAv5bFVc1Fv
         /DprOb3OWqDmug53xLxtxBsvparxz7sMN3hbK5Mym2sNLWn+rY0qE5mC5opuDKW6fxqE
         fBVRO+qJbcXAs+aNHySvar+bhRwvyUlr+jBccOYWBqcyGkgaRiSyM+F85B9L43+SNrsb
         Qc35BUtq4a8h8mF06J33hGIUm0atDlqDz3VzbECyGMskfvrhcSFXJTZ4E++h1Ieympn7
         pDWHwrxZVuF5N/QddA1KVRlLFCNtii6I6kIRm2i1+RbqtgG342vnBS/jlPNyMuSamj7v
         p0eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313605; x=1798918405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PtLNWjqwKZZoYv/GraCil1ry7u22Pweb6k/V+11EzHY=;
        b=uFMYZ7qE3uaXF6f1MM6TH8c3QmuFWhFgWQyR8f9QFVNAlWQFa8R26XlxC0ka+dKBu+
         V8rNZ7mre7kjPWZbuwd5LboIDRQKsJMCbfKHXK2TtwS6evJiXiy9bM7YvE8hHs74NiJk
         WozAM7EUX5U5IoKwZQkvxqtEw810YIAkJi54TkD/LcwZJXQGOls9LMtlSYd7OxpwJKbN
         VBHP840l56abVCATS0iUttcSgNxHd+NbcJG75c3Kss17b/V3Ggsg6JlMJv3CbBiWBW9t
         WRL11gD44HLnxTviGOyu8FHLVsusoKZxEyCK3LWYEWd5UsAHlmUm/In3HEBjYSzRGs0k
         GVDw==
X-Forwarded-Encrypted: i=1; AL+hErFH5R5gpDKaMDEBoMsa8akskgVsoOqezeHz+s4NTOoaLsExofjbCc679hO/pCFI6IgKiKzVuP9sRgQZUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGE8ji5EHmUxGWbRKf1DBvxGuuLFEB7Jv6AqSGhikTSevyxFLX6
	nNOB6Hk4QIm58StTMweVGckdp1dE2VdJFS2C7TTT6qGLcibUqdDlSqNx
X-Gm-Gg: AZFdTZd5MwL7D0rttNGIQmo9jfUVmWYE4xuFdJdXq3kdlsspbpYk1+aAmGhKOA01rFZ
	+VuAJqmu7Qo6xijpc7fL8bRulsMt7lDjN1wmYgERZi627380hmVuVbMGC5GDMThEm0QyuejIxcp
	envQeFjdQX18u++peeQbHLluh6dn8pyOWhd+hmNv/9aaJNaX/Jzc7llsTaHneZDOugEziZfxPnA
	sQpuqTSK0RCdxV7x6LXjcBuj0TZnD84SLERNFKCPUOLzA+cOlOnpvoaUltgjg+YH3kOhzyyqulb
	9Nku0gaI3+Leb6sjtCXd3uzv8MvmQRSOnpQFTFqeYFGG3rDLcwJ7JEORZBoD+xNGgcehgh4jkfo
	TnNjHh4KIjNQ2y/++pOx9MyQzmGzUFXhiKkMB/Wd7l3Q97VvvWoUbaMutZvOKIhq6Kjf5iLg1dX
	4usLyuDHRmXztGW37d/9rFZMATRjqGqDQ8T4ulto1pVenmuMl+dA4eIKNvAZ4WbzGvTjnV6CTXH
	dQZkwiM891fexXMiL4XhHuGkX/zbPINLz9BLyJ7/O83ipzLJuYI1BshdMer2iqUTlTU3RdQFdXQ
	kuRitoMmZ2Fk1BEYQfd7vOi+tWDTtpAYYHhFy9xcgsYtqtA3Yt+cR4Y6pyL6VqCIbuHXocNMBK2
	Sh2+YME3MdudS1kC5W9/+mQtAOcF+bisEsWkUVxgH4ck9kb187RGJ6GyK
X-Received: by 2002:a5d:5f51:0:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4f00dbfd874mr24715367f8f.24.1798313604611;
        Sat, 26 Dec 2026 11:33:24 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm23235207f8f.29.2026.12.26.11.33.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:33:23 -0800 (PST)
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
Subject: [PATCH v18 10/11] ASoC: rt5677: Restore GPIO outputs on resume
Date: Sat, 26 Dec 2026 20:31:23 +0100
Message-ID: <20261226193124.1454905-11-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
References: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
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

Block GPIO access before component power-off. Preserve the request
sample across reset for gpiolib until the restore takes over.
Mark only successfully restored outputs valid again. A second
suspend can then use their saved directions even when there was
no intervening GPIO write.

Forget a previous output direction on an ambiguous input request
so a successful hardware read can report input. Keep the output
recovery rule for failed level writes. Value writes also program
direction, so the machine driver need not reconfigure the lines
on each DAPM transition.

Fixes: 21c00e5df439 ("ASoC: rt5677: Enable jack detect while DSP is running")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 178 ++++++++++++++++++++++++++++++++++++--
 sound/soc/codecs/rt5677.h |   4 +
 2 files changed, 176 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 10f21003f62015d10cf2a928716cf5dee5477c58..9ef6c21d2056c7ad070e730da0af1a2e1598e06a 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -5114,6 +5114,95 @@ static int rt5677_update_gpio_bits(struct rt5677_priv *rt5677, unsigned offset,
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
+		/* A failed input request may already have cleared the direction. */
+		if (mask == RT5677_GPIOx_DIR_MASK)
+			rt5677->gpio_ctrl2_val &= ~(RT5677_GPIOx_DIR_MASK << shift);
+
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
@@ -5121,7 +5210,7 @@ static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 	int level = value ? RT5677_GPIOx_OUT_HI : RT5677_GPIOx_OUT_LO;
 	int m = RT5677_GPIOx_OUT_MASK;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, level);
+	return rt5677_gpio_update(rt5677, offset, m, level);
 }
 
 static int rt5677_gpio_direction_out(struct gpio_chip *chip,
@@ -5132,7 +5221,7 @@ static int rt5677_gpio_direction_out(struct gpio_chip *chip,
 	int m = RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK;
 	int v = RT5677_GPIOx_DIR_OUT | level;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
@@ -5140,6 +5229,10 @@ static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
 	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
 	int value, ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EAGAIN;
+
 	ret = regmap_read(rt5677->regmap, RT5677_GPIO_ST, &value);
 	if (ret < 0)
 		return ret;
@@ -5153,7 +5246,7 @@ static int rt5677_gpio_direction_in(struct gpio_chip *chip, unsigned offset)
 	int m = RT5677_GPIOx_DIR_MASK;
 	int v = RT5677_GPIOx_DIR_IN;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset)
@@ -5162,12 +5255,30 @@ static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset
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
 
@@ -5238,6 +5349,8 @@ static int rt5677_to_irq(struct gpio_chip *chip, unsigned offset)
 static const struct gpio_chip rt5677_template_chip = {
 	.label			= RT5677_DRV_NAME,
 	.owner			= THIS_MODULE,
+	.request		= rt5677_gpio_request,
+	.free			= rt5677_gpio_free,
 	.get_direction		= rt5677_gpio_get_direction,
 	.direction_output	= rt5677_gpio_direction_out,
 	.set			= rt5677_gpio_set,
@@ -5252,6 +5365,7 @@ static int rt5677_init_gpio(struct i2c_client *i2c)
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
 
+	mutex_init(&rt5677->gpio_lock);
 	rt5677->gpio_chip = rt5677_template_chip;
 	rt5677->gpio_chip.ngpio = RT5677_GPIO_NUM;
 	rt5677->gpio_chip.parent = &i2c->dev;
@@ -5364,14 +5478,64 @@ static void rt5677_remove(struct snd_soc_component *component)
 
 	/* The Yoga Book GPIO provider outlives a sound card rebind. */
 	if (!rt5677->yoga_book) {
+#ifdef CONFIG_GPIOLIB
+		/* Drain both banks but keep the direction sampled at request time. */
+		guard(mutex)(&rt5677->gpio_lock);
+#endif
 		rt5677_power_off(rt5677);
-		/* The next bind reuses this I2C device and its register cache. */
 		WRITE_ONCE(rt5677->cache_restore_pending, true);
 		regcache_cache_only(rt5677->regmap, true);
 		regcache_mark_dirty(rt5677->regmap);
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
@@ -5395,7 +5559,7 @@ static int rt5677_suspend(struct snd_soc_component *component)
 				dev_err(rt5677->dev, "Retry DSP shutdown on resume: %d\n",
 					ret);
 		}
-		WRITE_ONCE(rt5677->cache_restore_pending, true);
+		rt5677_gpio_block(rt5677);
 		regcache_cache_only(rt5677->regmap, true);
 		regcache_mark_dirty(rt5677->regmap);
 
@@ -5459,6 +5623,7 @@ static int rt5677_resume(struct snd_soc_component *component)
 		return 0;
 
 	if (rt5677->cache_restore_pending) {
+		rt5677_gpio_block(rt5677);
 		rt5677->pll_src = 0;
 		rt5677->pll_in = 0;
 		rt5677->pll_out = 0;
@@ -5476,6 +5641,8 @@ static int rt5677_resume(struct snd_soc_component *component)
 			ret = regcache_sync(rt5677->regmap);
 		if (!ret)
 			rt5677_restore_pins(rt5677);
+		if (!ret && rt5677_restore_gpio_outputs(rt5677))
+			dev_err(rt5677->dev, "Failed to restore GPIO outputs\n");
 		if (ret) {
 			WRITE_ONCE(rt5677->cache_restore_pending, true);
 			regcache_cache_only(rt5677->regmap, true);
@@ -5484,7 +5651,6 @@ static int rt5677_resume(struct snd_soc_component *component)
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
