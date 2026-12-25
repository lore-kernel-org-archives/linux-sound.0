Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238258;
	b=UgSE6VmkALsjS+UG8CAPV31BLBulpyMAfyWIyLCkxNZvddN6AY1hv4j+EIwnZeid+kBi
	 cGrBC0XzS2lfiDrilRSBwwTz3YuXoWFBvN/wdyGfvCtehvyfNVRvPoJ22vJr6MwAHRovQ
	 HeGj0W92b6Jz5Ag7buaFGx5FrCHSj6kax3FP/EDtNopVHHmk/WQS8vXDmFMOaFlZlqZO6
	 PN7oLphsBM4UEM7NahAQMn4XCkEmp63Kr+3kZE8NhymXWYGGFxnBQmbWsl8dfPilsliIy
	 Cc9QhLItYmO8le3Va/bEQOdQaVV4NB362b5+LdLxcbKBHwdf8hY/oJBnya52u384SSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N561RW4pm+Jj+nOkOnr4WnPXvadhL0jw5mPafYm+tNE=;
	b=ko2NvIFZpTqvo5K84YTS8GyPcUMTGL98TWHJ5NExBEGtq9ALYsxskHS8VXxGqVetg8XH
	 /WLKfiobFmdv9P15goN9Kq4Dhk4VoGYVHgZG7rZfXtxGcmKSv6iuXEU8Qt2WCy2kdTaoX
	 WX+wbOj0Hb5EXHgeEymROX46jI47vq/izT9Kq3N4JCPuBaICm+6WSa1+TaJvMngsrxOXs
	 FaY1cWFo/3wqfxcYe9Hh2XNQh1Gqb6Erhf4LzAytQC0BDpsyLITBbrThod/YZr3DHXa1K
	 5kH0ii5U2IPSzC000nGPBXwcjSmnX10YOBxFne7a2sLmahaj9Ka5SM8ct77ZLvKcGnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RA/m8aMH";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55787606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 22:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55787606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RA/m8aMH
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso29673105e9.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 14:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238256; x=1798843056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N561RW4pm+Jj+nOkOnr4WnPXvadhL0jw5mPafYm+tNE=;
        b=RA/m8aMHt0OVNN8qMnkkO3oGjv7EFuNTz6QFoN3ILsEDCxwvw0ulLM+iOZpWLXJFnC
         fT9Yx01js4fvXBwbRqIwfj/r2BmW4sfEz87omnHWXRAsEtWokiHbfxYt17Y4ZPHofxqk
         vD9ZigmM2i/+K5bvSJbNEYJmRObnYvhAV4cBddMOfxBQz0xJwnFncyCsAmbB/b/fHviy
         npjq41mPthuPgzsPcy9KNhzIgFoHdnzk3/pYbNu4QU3er2n742hfAa0NE4frTVggZaNV
         i04nW94WfW/n+QBesUxLb49pkjflBaza8INli0XewpvAZ+jWMdE2J/AIrVJjlWMSqYBK
         KLpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238256; x=1798843056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N561RW4pm+Jj+nOkOnr4WnPXvadhL0jw5mPafYm+tNE=;
        b=qyVVMcumdDAqf6fe07IBKWH+buBfnOC51i6RmEcMxA31S+IPhdFoSFOauzO+TnYZ5p
         MaTBYIB/wXkgf3nQRz692uHl8nTlC7N5g6wyW38xWbsakzNQJr1KT6GHWoACAUtl78Pg
         BqW5hfwOAQ+zAq96K2WANH78NieP0Yvm7CaHvTK4nGxwY/xIJz3yDXZ9KryepZCAE5hS
         hklCmZezm5joc2LnqVgGXTD7RCczDC/3R6RS9tWmv61Evmh2mlKOlQ1xKWIfrDOOL7lj
         z30Ynw8+HxIjFuz4Kj8yYFmDimLGFhW/desmSwy4Oc2BTffMkb+KeWZAR6I92Ub2qn6r
         T/vw==
X-Forwarded-Encrypted: i=1; AL+hErGE7a9dcYVrQsltwAlhfRbYVJf1a1+9HpTTA8FfqCxhwS3CmJ/B85DqxE2ZljSTU6hXX/M76dkB0EwPKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFLMPpvWelOrHZnGLzzQqZHl3429A6y2s0H5c9bXkJzX5/p1oi
	acYQJBB7KMzH5vJyr0Oemd5KAW6BzQpDSJwJ/Ex3SkLPvT9KiOILNfoK
X-Gm-Gg: AZFdTZd0GgDBuigNJf8iykzP5K8z9iNpNTFWpe3VBjJaW0rllzCR/gw+wQ6gg0zlr+7
	KaxIRVei9akIWJUyc4cHzbDj8RJ5fvptFe5quOp4qEv/p9y2DGO94xxoNuGqJdFCsw/j7odAV/r
	kCeUJDcnBbJdHBbK8iO2PCYgHcRBbBu2IWNIh9Jqdbkqo+iWZGpDf53a6XNqhLNHg2AYsIvelo0
	chVsNTddIT8JSKjmo2NovNvpFcAApEWNTkWlyQjz2CtSL3nWd0PRLxk2esOIk7HM/Gazuw+0HOL
	+9rbYz7K51HN7pehqbJ7ne8C0+owZyESfigEkdzYSp1js3oL/okWlMnfCBDWXLww0xfT3H45mnF
	wam7FV3Ly0dvJ6/CN2hcYlhMBI6Vx7h3YldOYnFpMXEegsZH+Z0TdkUe+Vp8qBAht7iz8yt2n1+
	nCZTY91dQA1ZTKRexHvJSTGdjor/4iCoMyhX7V2R7LCVExTk0pkHO4mr1EMtppagJTPTG4ZonfV
	gxLx20guzMwWjuHZuhuG4U54W12zAq+R2drSqZIEHQMnGdCVAeCvQh1ALA0ZL42XPyb9bS36qY9
	ijps6JsD951iJt4U91LEjgtYZ7VuwDZHq0pR3tgEaWJL+IDRM1eIQ7Aoe13Qi5U5IRPO+neVpV/
	ErM+s+Ilk85Gn4WDsff52jDSLNLZyR3XenOg=
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id 5b1f17b1804b1-4bdcf8e3bddmr203367185e9.29.1798238255713;
        Fri, 25 Dec 2026 14:37:35 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm433222285e9.12.2026.12.25.14.37.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:37:35 -0800 (PST)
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
Subject: [PATCH v12 09/10] ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe
Date: Fri, 25 Dec 2026 23:37:06 +0100
Message-ID: <20261225223707.128843-10-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
References: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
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

The codec and machine driver replace each other's ACPI mappings.
Let the codec own one mapping table on the Yoga Book, including
the external amplifier. Keep other boards' mappings unchanged.

Request the external speaker enable at machine probe while the
codec's ACPI mapping is installed. If its controller has not
probed, let the driver core retry. Deferring in link init can
leave the card waiting for another ASoC component registration
when only an unrelated GPIO controller is missing.

Use a private software node referencing the codec firmware node
for the two remaining outputs. Get the descriptors from the bound
codec at link initialization and attach them to the PCM runtime
device. Card teardown unregisters the runtime before the codec
GPIO chip disappears. A later bind gets a fresh set even when
the machine platform device has stayed bound throughout.

Propagate GPIO registration failures on the Yoga Book. Keep the
provider powered across component rebind and shut down both
amplifier stages independently. Require DMI for the mapping and
retry a failed cache restore before acquiring the amplifier lines.

Serialize rebind recovery with PM, including IRQ disable.
Recheck both flags inside resume before touching hardware.

Sashiko identified lifetime and ordering hazards in the proposed
platform quirk. OpenAI Codex assisted with the code and tests.

Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.com/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c           |  94 ++++++++++++---
 sound/soc/codecs/rt5677.h           |   2 +
 sound/soc/intel/boards/Kconfig      |   2 +-
 sound/soc/intel/boards/cht_rt5677.c | 181 +++++++++++++---------------
 4 files changed, 165 insertions(+), 114 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 77af8f4870e8e..d48becb9112b3 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -9,6 +9,7 @@
 #include <linux/cleanup.h>
 #include <linux/bits.h>
 #include <linux/delay.h>
+#include <linux/dmi.h>
 #include <linux/firmware.h>
 #include <linux/fs.h>
 #include <linux/i2c.h>
@@ -5194,7 +5195,7 @@ static const struct gpio_chip rt5677_template_chip = {
 	.can_sleep		= 1,
 };
 
-static void rt5677_init_gpio(struct i2c_client *i2c)
+static int rt5677_init_gpio(struct i2c_client *i2c)
 {
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
@@ -5205,8 +5206,7 @@ static void rt5677_init_gpio(struct i2c_client *i2c)
 	rt5677->gpio_chip.base = -1;
 
 	ret = devm_gpiochip_add_data(&i2c->dev, &rt5677->gpio_chip, rt5677);
-	if (ret != 0)
-		dev_err(&i2c->dev, "Failed to add GPIOs: %d\n", ret);
+	return ret;
 }
 #else
 static void rt5677_gpio_config(struct rt5677_priv *rt5677, unsigned offset,
@@ -5214,11 +5214,16 @@ static void rt5677_gpio_config(struct rt5677_priv *rt5677, unsigned offset,
 {
 }
 
-static void rt5677_init_gpio(struct i2c_client *i2c)
+static int rt5677_init_gpio(struct i2c_client *i2c)
 {
+	return 0;
 }
 #endif
 
+#ifdef CONFIG_PM
+static int rt5677_resume(struct snd_soc_component *component);
+#endif
+
 static int rt5677_probe(struct snd_soc_component *component)
 {
 	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
@@ -5227,6 +5232,16 @@ static int rt5677_probe(struct snd_soc_component *component)
 
 	rt5677->component = component;
 
+#ifdef CONFIG_PM
+	/* A failed resume must not strand GPIO consumers on the next bind. */
+	if (rt5677->yoga_book) {
+		int ret = rt5677_resume(component);
+
+		if (ret)
+			return ret;
+	}
+#endif
+
 	if (rt5677->pdata.dmic2_clk_pin == RT5677_DMIC_CLK2) {
 		snd_soc_dapm_add_routes(dapm,
 			rt5677_dmic2_clk_2,
@@ -5253,6 +5268,21 @@ static int rt5677_probe(struct snd_soc_component *component)
 	return 0;
 }
 
+static void rt5677_power_off(void *data)
+{
+	struct rt5677_priv *rt5677 = data;
+	int ret;
+
+	ret = regmap_write(rt5677->regmap, RT5677_RESET, 0x10ec);
+	gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
+	gpiod_set_value_cansleep(rt5677->reset_pin, 1);
+	if ((!ret && !rt5677->cache_restore_pending) ||
+	    rt5677->pow_ldo2 || rt5677->reset_pin) {
+		rt5677->is_dsp_mode = false;
+		rt5677->dsp_state = RT5677_DSP_IDLE;
+	}
+}
+
 static void rt5677_remove(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
@@ -5270,14 +5300,9 @@ static void rt5677_remove(struct snd_soc_component *component)
 			dev_err(rt5677->dev, "DSP shutdown failed: %d\n", ret);
 	}
 
-	ret = regmap_write(rt5677->regmap, RT5677_RESET, 0x10ec);
-	gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
-	gpiod_set_value_cansleep(rt5677->reset_pin, 1);
-	if ((!ret && !rt5677->cache_restore_pending) ||
-	    rt5677->pow_ldo2 || rt5677->reset_pin) {
-		rt5677->is_dsp_mode = false;
-		rt5677->dsp_state = RT5677_DSP_IDLE;
-	}
+	/* The Yoga Book GPIO provider outlives a sound card rebind. */
+	if (!rt5677->yoga_book)
+		rt5677_power_off(rt5677);
 }
 
 #ifdef CONFIG_PM
@@ -5285,6 +5310,7 @@ static int rt5677_suspend(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
 
+	guard(mutex)(&rt5677->pm_lock);
 	if (rt5677->irq) {
 		cancel_delayed_work_sync(&rt5677->resume_irq_check);
 		if (!rt5677->suspend_irq_disabled) {
@@ -5326,8 +5352,13 @@ static int rt5677_resume(struct snd_soc_component *component)
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
 	int ret;
 
+	guard(mutex)(&rt5677->pm_lock);
 	guard(mutex)(&rt5677->dsp_mode_lock);
-	if (!rt5677->dsp_vad_en || rt5677->cache_restore_pending) {
+	/* A deferred resume may already have completed the recovery. */
+	if (!rt5677->cache_restore_pending && !rt5677->suspend_irq_disabled)
+		return 0;
+
+	if (rt5677->cache_restore_pending) {
 		rt5677->pll_src = 0;
 		rt5677->pll_in = 0;
 		rt5677->pll_out = 0;
@@ -5949,6 +5980,21 @@ static const struct acpi_gpio_mapping rt5677_acpi_gpios[] = {
 	{},
 };
 
+/* Only the Yoga Book describes an external amplifier in GPIO resource 2. */
+static const struct acpi_gpio_params yb1_speaker_enable = { 2, 0, false };
+
+static const struct acpi_gpio_mapping yb1_rt5677_gpios[] = {
+	{ "realtek,reset-gpios", &rt5677_acpi_reset_gpios, 1 },
+	{ "realtek,pow-ldo2-gpios", &rt5677_acpi_ldo2_gpios, 1 },
+	{ "speaker-enable-gpios", &yb1_speaker_enable, 1 },
+	{}
+};
+
+static const struct dmi_system_id rt5677_yoga_book[] = {
+	{ .matches = { DMI_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91") } },
+	{}
+};
+
 static int rt5677_i2c_probe(struct i2c_client *i2c)
 {
 	struct rt5677_priv *rt5677;
@@ -5962,6 +6008,7 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 	rt5677->dev = &i2c->dev;
 	rt5677->set_dsp_vad = rt5677_set_dsp_vad;
 	BLOCKING_INIT_NOTIFIER_HEAD(&rt5677->bias_ready);
+	mutex_init(&rt5677->pm_lock);
 	mutex_init(&rt5677->dsp_mode_lock);
 	mutex_init(&rt5677->irq_lock);
 	INIT_DELAYED_WORK(&rt5677->dsp_work, rt5677_dsp_work);
@@ -5971,8 +6018,14 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 	if (rt5677->type == 0)
 		return -EINVAL;
 
-	if (devm_acpi_dev_add_driver_gpios(rt5677->dev, rt5677_acpi_gpios))
+	rt5677->yoga_book = dmi_check_system(rt5677_yoga_book);
+	ret = devm_acpi_dev_add_driver_gpios(rt5677->dev, rt5677->yoga_book ?
+					     yb1_rt5677_gpios : rt5677_acpi_gpios);
+	if (ret) {
+		if (rt5677->yoga_book)
+			return dev_err_probe(&i2c->dev, ret, "Missing amplifier mapping\n");
 		dev_warn(rt5677->dev, "Unable to add GPIO mapping table\n");
+	}
 
 	rt5677_read_device_properties(rt5677, &i2c->dev);
 
@@ -6081,7 +6134,18 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 			RT5677_MICBIAS1_CTRL_VDD_MASK,
 			RT5677_MICBIAS1_CTRL_VDD_3_3V);
 
-	rt5677_init_gpio(i2c);
+	if (rt5677->yoga_book) {
+		ret = devm_add_action_or_reset(&i2c->dev, rt5677_power_off, rt5677);
+		if (ret)
+			return ret;
+	}
+
+	ret = rt5677_init_gpio(i2c);
+	if (ret) {
+		if (rt5677->yoga_book)
+			return dev_err_probe(&i2c->dev, ret, "Cannot register amplifier GPIOs\n");
+		dev_err(&i2c->dev, "Failed to add GPIOs: %d\n", ret);
+	}
 	ret = rt5677_init_irq(i2c);
 	if (ret)
 		dev_err(&i2c->dev, "Failed to initialize irq: %d\n", ret);
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index 607d1a4a7fbbe..d19d982f1f9c5 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -1796,6 +1796,7 @@ struct rt5677_priv {
 		RT5677_DSP_RUNNING,
 		RT5677_DSP_STOPPING,
 	} dsp_state;
+	bool yoga_book;
 	bool is_dsp_mode;
 	bool is_vref_slow;
 	struct delayed_work dsp_work;
@@ -1806,6 +1807,7 @@ struct rt5677_priv {
 	unsigned int irq_en;
 	struct delayed_work resume_irq_check;
 	int irq;
+	struct mutex pm_lock; /* Serialize component PM with probe recovery */
 	bool suspend_irq_disabled;
 
 	int (*set_dsp_vad)(struct snd_soc_component *component, bool on);
diff --git a/sound/soc/intel/boards/Kconfig b/sound/soc/intel/boards/Kconfig
index 553ad123d6e6a..8fe4e8d59534a 100644
--- a/sound/soc/intel/boards/Kconfig
+++ b/sound/soc/intel/boards/Kconfig
@@ -163,7 +163,7 @@ config SND_SOC_INTEL_CHT_BSW_RT5672_MACH
 
 config SND_SOC_INTEL_CHT_RT5677_MACH
 	tristate "Cherrytrail with RT5677 codec"
-	depends on I2C && ACPI
+	depends on I2C && ACPI && DMI
 	depends on X86_INTEL_LPSS || COMPILE_TEST
 	depends on GPIOLIB || COMPILE_TEST
 	select SND_SOC_ACPI
diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 9746dcb49e39a..4465ff9b50481 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -8,9 +8,12 @@
  *  cht_bl_dpcm_rt5677.c Android driver.
  */
 
+#include <linux/acpi.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/gpio/machine.h>
+#include <linux/gpio/property.h>
 #include <linux/i2c.h>
 #include <linux/input.h>
 #include <linux/module.h>
@@ -140,34 +143,30 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 	int ret;
 	int i;
 
+	/* Shut down both stages even if one GPIO write fails. */
+	if (!enable) {
+		ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1, 0);
+		rollback_ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 0);
+		return ret ?: rollback_ret;
+	}
+
 	/* Program the external boost amplifier for mode 3 before enabling it. */
-	if (enable) {
-		for (i = 0; i < 4; i++) {
-			ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1,
-						       !(i & 1));
-			if (ret)
-				goto disable_boost;
-
-			udelay(2);
-		}
+	for (i = 0; i < 4; i++) {
+		ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1, !(i & 1));
+		if (ret)
+			goto disable_boost;
+		udelay(2);
 	}
 
-	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1, enable);
+	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1, 1);
 	if (ret)
-		return ret;
+		goto disable_boost;
 
-	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, enable);
-	if (ret) {
-		rollback_ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1,
-							!enable);
-		if (rollback_ret)
-			dev_warn(card->dev, "rolling back speaker GPIO failed: %d\n",
-				 rollback_ret);
-		return ret;
-	}
+	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 1);
+	if (ret)
+		goto disable_boost;
 
-	if (enable)
-		msleep(50);
+	msleep(50);
 
 	return 0;
 
@@ -261,6 +260,60 @@ static int cht_rt5677_aif1_hw_params(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static int cht_rt5677_get_gpios(struct device *dev, struct device *codec_dev,
+				struct cht_rt5677_private *ctx)
+{
+	struct fwnode_handle *codec = dev_fwnode(codec_dev);
+	/* RT5677 GPIO3 and GPIO5 use zero-based offsets 2 and 4. */
+	const struct property_entry props[] = {
+		PROPERTY_ENTRY_GPIO("speaker-enable2-gpios", codec, 2, GPIO_ACTIVE_HIGH),
+		PROPERTY_ENTRY_GPIO("headphone-enable-gpios", codec, 4, GPIO_ACTIVE_HIGH),
+		{ }
+	};
+	struct fwnode_handle *node;
+
+	if (!codec)
+		return -ENODEV;
+
+	/*
+	 * Keep the consumer properties private. The codec's GPIO chip uses
+	 * its existing ACPI node, so there is no need to rebind the codec.
+	 */
+	node = fwnode_create_software_node(props, NULL);
+	if (IS_ERR(node))
+		return PTR_ERR(node);
+
+	ctx->gpio_spk_en2 = devm_fwnode_gpiod_get(dev, node, "speaker-enable2",
+						  GPIOD_OUT_LOW, "speaker-enable2");
+	if (!IS_ERR(ctx->gpio_spk_en2))
+		ctx->gpio_hp_en = devm_fwnode_gpiod_get(dev, node, "headphone-enable",
+							GPIOD_OUT_LOW, "headphone-enable");
+	fwnode_remove_software_node(node);
+	if (IS_ERR(ctx->gpio_spk_en2))
+		return PTR_ERR(ctx->gpio_spk_en2);
+	return PTR_ERR_OR_ZERO(ctx->gpio_hp_en);
+}
+
+/*
+ * The external speaker GPIO can defer independently of the codec.
+ * Request it before registering the card so the driver core retries
+ * probe when the GPIO controller becomes available.
+ */
+static int cht_rt5677_get_speaker_gpio(struct device *dev, struct device *codec_dev,
+				       struct cht_rt5677_private *ctx)
+{
+	/* Keep the codec's ACPI mappings installed during the lookup. */
+	guard(device)(codec_dev);
+	if (!device_is_bound(codec_dev))
+		return -EPROBE_DEFER;
+	if (!dev_fwnode(codec_dev))
+		return -ENODEV;
+
+	ctx->gpio_spk_en1 = devm_fwnode_gpiod_get(dev, dev_fwnode(codec_dev), "speaker-enable",
+						  GPIOD_OUT_LOW, "speaker-enable");
+	return PTR_ERR_OR_ZERO(ctx->gpio_spk_en1);
+}
+
 static int cht_rt5677_codec_init(struct snd_soc_pcm_runtime *runtime)
 {
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(runtime, 0);
@@ -302,7 +355,8 @@ static int cht_rt5677_codec_init(struct snd_soc_pcm_runtime *runtime)
 		return ret;
 	}
 
-	return 0;
+	/* The runtime and its GPIOs are recreated on every card bind. */
+	return cht_rt5677_get_gpios(runtime->dev, component->dev, ctx);
 }
 
 static int cht_rt5677_codec_fixup(struct snd_soc_pcm_runtime *rtd,
@@ -536,47 +590,12 @@ static const struct snd_soc_card cht_rt5677_card = {
 	.num_controls = ARRAY_SIZE(cht_rt5677_controls),
 };
 
-static const struct acpi_gpio_params speaker_enable_gpio = { 2, 0, false };
-static const struct acpi_gpio_mapping cht_rt5677_acpi_gpios[] = {
-	{ "speaker-enable-gpios", &speaker_enable_gpio, 1 },
-	{ }
-};
-
 #define SOF_CARD_NAME "cht rt5677"
 #define SOF_DRIVER_NAME "SOF"
 
 #define CARD_NAME "cht-rt5677"
 #define DRIVER_NAME NULL
 
-static void cht_rt5677_gpiod_put(void *data)
-{
-	gpiod_put(data);
-}
-
-static void cht_rt5677_remove_driver_gpios(void *data)
-{
-	acpi_dev_remove_driver_gpios(data);
-}
-
-static int cht_rt5677_get_gpio(struct device *dev, struct device *codec_dev,
-			       const char *con_id, struct gpio_desc **gpio)
-{
-	int ret;
-
-	*gpio = gpiod_get(codec_dev, con_id, GPIOD_OUT_LOW);
-	if (IS_ERR(*gpio)) {
-		ret = PTR_ERR(*gpio);
-		return dev_err_probe(dev, ret, "getting %s GPIO failed\n", con_id);
-	}
-
-	ret = devm_add_action_or_reset(dev, cht_rt5677_gpiod_put, *gpio);
-	if (ret)
-		return dev_err_probe(dev, ret, "registering %s GPIO cleanup failed\n",
-				     con_id);
-
-	return 0;
-}
-
 static int cht_rt5677_clone_dai_links(struct device *dev, struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link_component *components;
@@ -713,45 +732,15 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		}
 	}
 
-	codec_dev = bus_find_device_by_name(&i2c_bus_type, NULL,
-					    ctx->codec_name);
+	codec_dev = bus_find_device_by_name(&i2c_bus_type, NULL, ctx->codec_name);
 	if (!codec_dev)
-		return dev_err_probe(dev, -EPROBE_DEFER,
-				     "waiting for codec %s\n", ctx->codec_name);
-
-	adev = ACPI_COMPANION(codec_dev);
-	if (adev) {
-		/*
-		 * Firmware describes the external speaker enable in _CRS. The
-		 * x86-android-tablets quirk supplies software-node properties for
-		 * the RT5677 GPIO2 and GPIO4 speaker/headphone enables.
-		 */
-		ret = acpi_dev_add_driver_gpios(adev, cht_rt5677_acpi_gpios);
-		if (ret) {
-			dev_err_probe(dev, ret, "adding codec GPIO mappings failed\n");
-			goto out_put_codec;
-		}
-
-		ret = devm_add_action_or_reset(dev, cht_rt5677_remove_driver_gpios, adev);
-		if (ret) {
-			dev_err_probe(dev, ret, "registering GPIO mapping cleanup failed\n");
-			goto out_put_codec;
-		}
-	}
-
-	ret = cht_rt5677_get_gpio(dev, codec_dev, "speaker-enable", &ctx->gpio_spk_en1);
-	if (ret)
-		goto out_put_codec;
-
-	ret = cht_rt5677_get_gpio(dev, codec_dev, "speaker-enable2", &ctx->gpio_spk_en2);
-	if (ret)
-		goto out_put_codec;
-
-	ret = cht_rt5677_get_gpio(dev, codec_dev, "headphone-enable", &ctx->gpio_hp_en);
-	if (ret)
-		goto out_put_codec;
+		return dev_err_probe(dev, -EPROBE_DEFER, "waiting for codec %s\n",
+				     ctx->codec_name);
 
+	ret = cht_rt5677_get_speaker_gpio(dev, codec_dev, ctx);
 	put_device(codec_dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "getting speaker GPIO failed\n");
 
 	card->dev = dev;
 
@@ -783,10 +772,6 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "registering sound card failed\n");
 
 	return 0;
-
-out_put_codec:
-	put_device(codec_dev);
-	return ret;
 }
 
 /* snd_soc_suspend() does not propagate errors from suspend_pre(). */
