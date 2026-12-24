Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078830;
	b=1Uq22y2+CpX9F8gHDKBJLSU2QLgXoKzCWhcGybSpFptgB100lCFMzuLpWCD+vxxF3ng3
	 SN9BaMKfvUGnnfFScGbTPDvCsKQWHvx/wlCMg97xro7LyB4lbO5vXQFrLKnYNocs7QmVi
	 89MNnZfRmF6XekpQfxI973QKfYoZH+fQJILdQsCtKcLASz0E+BzISy+ZTc7vd81nKVcnO
	 aOlJ5gxtuJ3YiuowLIskmtNDOUyuzQQOwPg/0TzgLGJiLgMUBZw3AvwIx1B+CZtVGMxGv
	 qf1rb5g60kI/ubkIajEj4kT2jn2SzSk87zxZMuZIba58t8miXNBtZAvdMFXmwAbon1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xpvi1+fxbjJ7C641vqMPgrJ1exX5JKEajGuPnEbAJzk=;
	b=dG8cTJ0FIlYJLkRYINvywKH75sSkFJGjHVOvS4VzHpPSOlIeMRPgRFTG8zJeKmHsAzyM
	 xQVJlC6/iJMylSpvDdKGQEZlxaEmTn2ZNww8uTbIKD2uilOZkzlpearG79zL71L7YWMNK
	 T0cdKYB5wh6MKALAk+cGZnKnphBSXABySQY+ytqgkUscxsVUzHwf90VHqlvo68VmRZt5w
	 VJsOGlkRkcWEXNlKVT/LMsE0IatC6Mxem0fddws1bM0ZGX4YxGtJopywYiwh4zmSsol8P
	 MjPb/J1KD4L8WlMGMuXVDgU7fsb2KUIDqBQHucAKOhOcZ804/vHkNUREdP0TgUDpvaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Banr9uop;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CD3606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57CD3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Banr9uop
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff4679153so1831620f8f.2
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 18:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078829; x=1798683629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xpvi1+fxbjJ7C641vqMPgrJ1exX5JKEajGuPnEbAJzk=;
        b=Banr9uopbId2CHeOin+ucZ5w9512bOa86tOhFxfb2kv492uN32LIN1zibAThBDTeKQ
         +ZVdsbjcmhsmGBYm+aIGd/7bdT6jDLXB5J92rhmOayR9aDbKPf7LMKqJhU4EOxCUwKll
         MaFPQIK2HPcU6LY8nnXZmGp8jzhpPTxZZWYaZjST/UOVmZrxWBoNMmlNklluhGJa94fG
         +PUy1Byn4PCcaWHlDLeELbX8ZpIJNHdZGBUpdBNcbRCXglWHU09AhkfctT3pbI/gxAzQ
         BbZv1HqMDioBSc2ZtbP1csosFg2Mc7iEkoeZ6U736+fc+gF51QZoLom2NugmHMp8+2Ug
         2X0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078829; x=1798683629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xpvi1+fxbjJ7C641vqMPgrJ1exX5JKEajGuPnEbAJzk=;
        b=MHM2ifo801kQlBveCRTsntNCLEGeH+vDleIUG/aneMnCI74OH8HdHOvQ1PtV+uFlr5
         rQhmcFOu4bsao4fe0+Yeqs4EnkF+5nKX3qMd4e+pP/6VVSsK6Zty+rwqjjuyn2XT04iJ
         YKi/cps84GMedY0/9cvYyYPT/GSqtD9svqwQ7pVGocOxf0Kak5NUXG+PJJMZmH8OpjZW
         b6TWyu4eHTcp9i3adPKXpVEKt/jA/eO40B+3HEQC4ix+OEoWGZFdMqo5pOyigvA77PMg
         JesMB9gGGwz37HqCiHZzA0FNwttoy3pvgzziNAxPHBJMGQpDOa8V60tbN797EbcJeveK
         I0Fg==
X-Forwarded-Encrypted: i=1; AL+hErH+jPCqQyk+6MbfEBUfXyCgqcWow+m2/ezDu0fc4BsFLbbWjeU0A3Xb9nDDF8RunbcZN8jZUgBbDbyKqQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPn3Dhsjg5nd/zifEnQThLSfnzUrR5ZlbSytxMZEgVveFTBOM/
	tllsrp81OmHsU7DieYsNxORbfydBeAl22f6iDiNecGkDnV8EUR8gE+JH
X-Gm-Gg: AZFdTZcQdVGa9Rcw4vvpEXnOlKWKzCpj7cot/nc7TNMmbuNMueuwg29bIARD42i7I7/
	9rFMWDRY++LWAqrCaY5/zsdBcqXociZl+N+8hz99aBb+m6s8CdyZFSa+fOEsa5UCrMxQjViU3wt
	aPPqswZ8OOQO5Ct0xMO7jEK45o0vbisq1hgZuWHhgc3wa9N8lYLAcV57UrvEpKavxbUMje7+WOL
	KZob8yp+mRoWjKzIj8PUG1U/XL5l/5HCmaksldU69/lpyu0onW5HfkNatkRMzbtlzrzM314pF1G
	iefToutCMH/wGkxkmknq7gyvxmU4LvAz/OMnIhDb7iyhutXPxdusucDvXXwM039sEbkTTJ7p18E
	T8wfx1nSnX7HYxs17h9NAjG9nsFV6ZjrSNmFHpL03a3Lxm8b389ppFwEhP2vpBTMK/fQnf6KHfM
	LgN9a1ZRYrMmVx9NTnc/vPDggIYDJxnzbR6CdsB59xdKZyO1aDpQG0sTrw1TuDEUN28QMB0S0BB
	YGB265hK4v32y2DjZdsfBeA0eOV0LwqNknpX75iA9jKL1xCdFw8B4KYSLoH0CBeJD0uBOVSfM61
	fNdEgZiCnywqdJ62qiM1mzF3Qlm3UnoJ9G6LrwVccOywrxfU0qJVAaMiimolbbUOKABfrAH//y1
	XtVcHN8P52HB/PhXKvrsIrXs0hPFVJ18bP5w=
X-Received: by 2002:a05:6000:24c4:b0:4f1:4ee7:4309 with SMTP id ffacd0b85a97d-4f14ee74342mr1610358f8f.3.1798078828721;
        Wed, 23 Dec 2026 18:20:28 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm7720544f8f.29.2026.12.23.18.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:20:27 -0800 (PST)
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
	dmitry.torokhov@gmail.com
Subject: [PATCH v4 6/6] ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe
Date: Thu, 24 Dec 2026 03:20:04 +0100
Message-ID: <20261224022004.1746487-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
References: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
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

Use a private software node referencing the codec firmware node
for the two remaining outputs. Look up the provider first so
probe defers until its GPIO chip is available. Drop the temporary
properties after acquiring the descriptors. This avoids changing
a live secondary node or rebinding a GPIO provider in use.

Sashiko identified lifetime and ordering hazards in the proposed
platform quirk. OpenAI Codex assisted with the code and tests.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.com/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c           |  20 +++++-
 sound/soc/intel/boards/cht_rt5677.c | 108 +++++++++++-----------------
 2 files changed, 60 insertions(+), 68 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 4f3af7565..a8cc98e9f 100644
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
@@ -5709,6 +5710,21 @@ static const struct acpi_gpio_mapping rt5677_acpi_gpios[] = {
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
@@ -5730,7 +5746,9 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 	if (rt5677->type == 0)
 		return -EINVAL;
 
-	if (devm_acpi_dev_add_driver_gpios(rt5677->dev, rt5677_acpi_gpios))
+	if (devm_acpi_dev_add_driver_gpios(rt5677->dev,
+					   dmi_check_system(rt5677_yoga_book) ?
+					   yb1_rt5677_gpios : rt5677_acpi_gpios))
 		dev_warn(rt5677->dev, "Unable to add GPIO mapping table\n");
 
 	rt5677_read_device_properties(rt5677, &i2c->dev);
diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 46e124852..16f51eff9 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -11,6 +11,8 @@
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/gpio/machine.h>
+#include <linux/gpio/property.h>
 #include <linux/i2c.h>
 #include <linux/input.h>
 #include <linux/module.h>
@@ -530,45 +532,50 @@ static const struct snd_soc_card cht_rt5677_card = {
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
+static int cht_rt5677_get_gpios(struct device *dev, struct device *codec_dev,
+				struct cht_rt5677_private *ctx)
 {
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
 
-	return 0;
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
+	if (IS_ERR(ctx->gpio_hp_en))
+		return PTR_ERR(ctx->gpio_hp_en);
+
+	/* The codec installed its ACPI mappings before adding the chip. */
+	ctx->gpio_spk_en1 = devm_fwnode_gpiod_get(dev, codec, "speaker-enable",
+						  GPIOD_OUT_LOW, "speaker-enable");
+	return PTR_ERR_OR_ZERO(ctx->gpio_spk_en1);
 }
 
 static int cht_rt5677_clone_dai_links(struct device *dev, struct snd_soc_card *card)
@@ -673,39 +680,10 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, -EPROBE_DEFER,
 				     "waiting for codec %s\n", ctx->codec_name);
 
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
-
+	ret = cht_rt5677_get_gpios(dev, codec_dev, ctx);
 	put_device(codec_dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "getting audio GPIOs failed\n");
 
 	card->dev = dev;
 
@@ -730,10 +708,6 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "registering sound card failed\n");
 
 	return 0;
-
-out_put_codec:
-	put_device(codec_dev);
-	return ret;
 }
 
 /* snd_soc_suspend() does not propagate errors from suspend_pre(). */
