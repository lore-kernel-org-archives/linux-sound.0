Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148091;
	b=ePvoKJE9efZ8KyB/qjOc99CBoI2Q+pPQ8nKydW+uz9fM4H/GRHkw+9KLVPFavTZPqzCn
	 QzECaoOpl1u+fxvlkpPXqb3Z7EA5078vUK8l2HClbiAqkavccolJwwqCI80ENaV0BSwZS
	 VQEud+ehgh7ZVYxk0M+d40PFOrNoll6W/H7HzYiQxbwB8c6WbFUZDvPLCoE3mFPZw4ric
	 giqqFG5kxuflWlji9XI4OdfeVvhjtlyrgYTIW5hxPzUUfvw3ZaEjaSuMzidJKx7zH+3g+
	 pWo+jKYTT7K/aK2lMBFVPdAra2jlK7miplgJn5aPMQXUNRsLanTuA0wKgzm8kM0kpuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iYpEkr7GIXhPRs3a+utE8czVGDZFJaeRXyCZd9+mN9s=;
	b=Aa298Pfhke8MvLWksYbZhay/tNKDjoZ0HBohlsBddejRjzgVUHL6PeDtLZoyCFMvkQbV
	 2bKrYoDgTvUC29KiDuVpSYkWZ7q3ahnxrB2G3al1G/zjxECnPXwuM8dBM98LoldiziGed
	 eI6VdtglSNchVmLtMZ3W8xFIaPD118ykW8PItL5R1CSmAGkAK0Yq9YTbjRMewJWtqLHpG
	 PDIOXtRBzVTSPjXPBRFsuYwsMqsyarMca8p6JZH6Si770qiOuQRE5j7PiQFFFsF5+gaLw
	 5ZFOAjNNWTJKDWS1WWpmNDcZP4uim0PiwhLbzQfqi81z03AqaGlL7dLnuMy0sHb+x/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SI73ZA5T;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A14606A693
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 21:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A14606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SI73ZA5T
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so2606195f8f.2
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 13:34:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148087; x=1798752887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iYpEkr7GIXhPRs3a+utE8czVGDZFJaeRXyCZd9+mN9s=;
        b=SI73ZA5T7ZNm72MNZ9gkbDT4tYEHZKg1XIy9ZKs6EZP039eicHt5IaIw7IvFAistxr
         f8ZXsJJOmo8wz0vB3WGV9qlsEnva/+wJtLq9gZe/F2Mt7pnOk4k06bJ9FG6LL6732IWT
         JuSk9yWzZvl1noXCrYD/y0lITT61YjIcW4TlihIBWiJfUhT1+x62BB93+mwveVJY0C+C
         srbo5Y2ncouREvaKEhBxdjxPJS5eonBi98WMF7Jtljpq0NnzJUZ8rBNdHAKb1xtFk24H
         sW+gPkSNyPknmGS7Y7NyhwDHx0RbVPhIF1FJN58AVtqYX66868T1qyFwEgLqoygsT+8H
         ciUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148087; x=1798752887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iYpEkr7GIXhPRs3a+utE8czVGDZFJaeRXyCZd9+mN9s=;
        b=gH12wNdKD34fqHPs0iw61t0uf9HntL7x29qgGh8eywXvvx4Cei2NGV1oiNn4/pt7pn
         VYlAQcABtSJ7rPveAeJyMLpl60aBbOm2YpGmyhZ56xCRSmlSuh8zl7jvv9cG0RxAIbF1
         WXIFhmzMVVM5iq1OlVDPakI/Nv1lVNOBC5qhWZHO+ga3kT+VnyRq2DUFNL0VozIOrUrz
         UlygdNQcXC/6duCqDTYF9HNOuUMCsLP5khXRcHE1PsNeqC3sYnNGyVOZqI4cutMtqOih
         VqAOPyAQZbA1oKI488kzyATUaHUy4qaBQqzfEffTkRzkaWcfkKwvWVfV3BChS7gwnJ41
         ca8A==
X-Forwarded-Encrypted: i=1; AL+hErERXg2bpIPtUHHsPdZvXWqIbTzDoFSG+yMP7wVj75KDGQJWI/aom8Isvs8xv6bIFjlRVQod/JRx3TNYkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHu2I8hWil4N+R0HfmsjAlHipcYPTuJBSvruTbnjjOz0uFnylzR
	YqoUtQZUssVkwa+8s3uLcpImrEYG7yS95yZ0W9u92XyKlEMzd22lxQAk
X-Gm-Gg: AZFdTZd1gXdqjEBuAkS7rmujREodsn6tPe1pJErb4vATcY1hJZ6Ac+srUseMvA/PxDd
	VoAdSHgsc8Ll1ZvcxJknFfz0hCvcPdqMr2HD6nxDuDviCWI7USR0stTlTxp181mWDOf0WGUqJ5Z
	wcb2Sc2a+pCiyJyyk9IB3oHxA+XxiEypa+5cQfoOMCvmbe45/jizLHVafEsKvcTuqgTrXQH/fse
	5m6u2VBy5WDWzbW4xkU1LUXvpeilyojzNYtiaj1MXmXcL7iP4YR7/yjFOu/VlwYt1gy8++eKtO5
	XqWNfnaTpxnnlT2E9fNR3Y8pyTYjTtNdYNpxJakUpNdxqP9dfiDFSgtQg0C9Uq9AkEAL7vog5v2
	4dy4HSuEg405EbnS0nwJhbLynoFzPYzu+ppotmcVD/b6FJmY0BMyBF64JfIS4VWGCiG2NbHtXNr
	QjV3xaW2IcNXCY1/t21af+5AfrifEJ5CtlfDN/FVFr4lAw3uXfIIXzaIjc5pz8pGH1XrwlkCue2
	aiNEZVzzBmPZWmsZeaTIHQoRF3R2Ok2NCzJQoCp+u63zCO55VrnK45gCpmjsDkOMcHi1SZeeYCB
	Iezzv3w/BmmBG68RxRTT+fBHfxhLiazho46xM8ltP8GfjJz4j+OvBO3PVgQ3PL9HOBKVG3fHwoa
	wy4erdaCb+40ZAqRdPNZVO3b6DYP6GbDcmJ5E
X-Received: by 2002:a05:600c:4705:b0:4bd:b317:22e4 with SMTP id 5b1f17b1804b1-4bdcf85c81amr181780245e9.4.1798148086887;
        Thu, 24 Dec 2026 13:34:46 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm321447925e9.3.2026.12.24.13.34.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:46 -0800 (PST)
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
Subject: [PATCH v5 6/7] ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe
Date: Thu, 24 Dec 2026 22:34:26 +0100
Message-ID: <20261224213427.405117-7-mauriziocasciano7@gmail.com>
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

The codec and machine driver replace each other's ACPI mappings.
Let the codec own one mapping table on the Yoga Book, including
the external amplifier. Keep other boards' mappings unchanged.

Use a private software node referencing the codec firmware node
for the two remaining outputs. Look up the provider first so
probe defers until its GPIO chip is available. Drop the temporary
properties after acquiring the descriptors. This avoids changing
a live secondary node or rebinding a GPIO provider in use.
Serialize lookup with codec unbind so the ACPI mappings remain
valid until all three descriptors have been acquired.

Sashiko identified lifetime and ordering hazards in the proposed
platform quirk. OpenAI Codex assisted with the code and tests.

Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.com/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c           |  20 ++++-
 sound/soc/intel/boards/cht_rt5677.c | 112 ++++++++++++----------------
 2 files changed, 65 insertions(+), 67 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 275c996e816..8370a355e62 100644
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
@@ -5727,6 +5728,21 @@ static const struct acpi_gpio_mapping rt5677_acpi_gpios[] = {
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
@@ -5748,7 +5764,9 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 	if (rt5677->type == 0)
 		return -EINVAL;
 
-	if (devm_acpi_dev_add_driver_gpios(rt5677->dev, rt5677_acpi_gpios))
+	if (devm_acpi_dev_add_driver_gpios(rt5677->dev,
+					   dmi_check_system(rt5677_yoga_book) ?
+					   yb1_rt5677_gpios : rt5677_acpi_gpios))
 		dev_warn(rt5677->dev, "Unable to add GPIO mapping table\n");
 
 	rt5677_read_device_properties(rt5677, &i2c->dev);
diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 4dbde8d778b..7bd015d916e 100644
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
@@ -528,45 +530,50 @@ static const struct snd_soc_card cht_rt5677_card = {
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
+static int cht_rt5677_get_gpios(struct device *dev, struct device *codec_dev,
+				struct cht_rt5677_private *ctx)
 {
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
@@ -671,39 +678,16 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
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
+	/* Keep the codec's ACPI mappings installed throughout lookup. */
+	scoped_guard(device, codec_dev) {
+		if (!device_is_bound(codec_dev))
+			ret = -EPROBE_DEFER;
+		else
+			ret = cht_rt5677_get_gpios(dev, codec_dev, ctx);
 	}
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
 	put_device(codec_dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "getting audio GPIOs failed\n");
 
 	card->dev = dev;
 
@@ -728,10 +712,6 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "registering sound card failed\n");
 
 	return 0;
-
-out_put_codec:
-	put_device(codec_dev);
-	return ret;
 }
 
 /* snd_soc_suspend() does not propagate errors from suspend_pre(). */
