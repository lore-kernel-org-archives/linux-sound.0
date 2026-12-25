Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161451;
	b=ISOkTvIg1bfL+NaqxiSaBBbHjidSdspiYm77pLlhj3Qdbd+DiLTEwpadZ40T/cFXN47J
	 XmH08/SFXjbI+iDBo14m2w5DFcGL0yxTanN+HSqErzWNqpRA5ZVXIcKxYSvZQT5M97G4n
	 +QFQ+nVpAzReyq0H/tlp24h7J1QI6xCKugWZh8wFgi4vPKcWEKsUOs1ZwIB7LYh2cXeRB
	 mIAuas6MOYoiaaPcKxHPy7folF9HGEPtWq6zJNU8Bws9ZDX3WPpp9LOJOq5FGa4AEIlcL
	 oliQJT3a4BGzu9xGIMyTH5P6srWHyfIKiclhmrqvorkJiW3ex5c250Zo7oLBhsHpEqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dvN6WSfEYAiIH6VC80G9ZZn2invdKaVNFBawh1ecfHQ=;
	b=a5buRCLhbutKMl9o7d7S/HV9mXtbHyHRsuRGvoS/TzoD60qJ4sYG+LmMs3opyBKgwkS/
	 hKQvGkEno6gAucQkCK3RUZyno4W4BqlWT0zJZYgw6AwI+np+vFWw77i1PWwf0kMCcHn41
	 KDB85suanDl5BaccrI2gqfxT/Qx8XG7R0TxlHyTpmH/TjhclqKO27zL5FekXFdKy2iYh8
	 2LoslqvuWbKu4sb3KenuBV+vlgUXyu8UxutzRJFQ3oK4ZjQ4IzGubgsHkVJ7jBNKAx54X
	 /mBFJiqnPZuuxJw0jLfFpsoekjgmvgny/zOWBbjo+FubZCpHEHpnvJTTGc3HUmmQItQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzvnZ5zY;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6969606A320
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 01:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6969606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzvnZ5zY
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so25439995e9.1
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 17:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161449; x=1798766249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dvN6WSfEYAiIH6VC80G9ZZn2invdKaVNFBawh1ecfHQ=;
        b=dzvnZ5zYNOJaaP+BA1rzCG09ewthoOghve/GJgVMFh8ANC6OMpzva+WjSCLNObxaiQ
         arIWPLMXxA5LwQjwVRyaoOJUjYOGA4dZWfV0sQKWw4zmPG7kGmjZbXemi42li2FkHe05
         A0q7o8AxzxpSrlMXi7sUxzrrwkxfTdviwuF4NR1kEdLhUdhp4NGdNvAhHRWTOvccbgfn
         T7Z6l/IWInoAqYY4csq7KF1vMoOMJ+eFA3IkStjXfJR6b/GwE1Kzh0/nEobmZprzVn3k
         67HSAeTPqdU6NrvBNRXhMtnrJE3LaHekvPvhdQc83hyZNvStvT5DNndrsM8JTIuNC9Xb
         SPag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161449; x=1798766249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dvN6WSfEYAiIH6VC80G9ZZn2invdKaVNFBawh1ecfHQ=;
        b=oa2QBUxgQiKZoqal1BNj0g+2QLqJvuyVKYsNc8aS3Kri/AqhV2H50+R8OOpk/NNudO
         qmQpBf2a3aNT9xCOt3ZLqaygHvJGyPX/wOfMDPGm5sOm5AoVB9WO9lXWhR6SYGjm7GJU
         EDg+LD+aYgKH8yWN/63WmWUIFNd4dV2saRGSachUYhYbYl52NL3U9i6Opg7iwoWQa/8h
         kdFdW+9PqEGjCW9iHhl43Pm9dyKY/AR77CEunA3QoWjETFlmvg1eF9PEQ+FGyp4jpTaK
         wFf0ELYFyHmjyKLXCRa7NGQYCH3yzuF1gEuhYGzprOVjSjM1T2RcxS7sTJy1x5ZE8Y5g
         Fhaw==
X-Forwarded-Encrypted: i=1; AL+hErHgmt0upoC+blwSxKHOt7ryowVFTi/Q3To+StVDRrjF/tdF+tjhsZfpYFMkH8dLT2W9H3ODz12q+/zv3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGIESxp2v1AJK9MYLbRDMLs3dgANyc6TxX3DDiMloIG09FhTueJ
	THn7w0NLQ6p8plhN0XUFXp2htHyS9PBN4Ho8PNkbrSjEuqAJjqY6JHo5
X-Gm-Gg: AZFdTZcaKzcpa/A3HPkgcQC1g7zucewHxwI63Q5OnBDUgnxM0yPZKRMP7r/mDy6qwvJ
	pSAGToHsXHs/DuPH8FZpppWwxsbHIr2UJvLW6TJ214SehoxExAfsv7l2/vW2v+q0wpddstaRcbi
	O16xezkaokCgCUYhujAOJrsY+el/bV7vz61ebtMeEZ27GdG8y4jOxb4t/0EszKxPw1P/RQYERMS
	iZUS+vd8TgWVm6fk5IxC2YJzBma9o1k0D0CORilgtIt8xMgCfVBLFVVfd8GlIs44aHpgpZLuHvP
	2kFIDeIpaecAY3On5+SwmhWYpx3lprEz2Ec3HfzHm+C3Gl8AivGyHxoarwtPo9EwedJpjY6/W0/
	orclV2niCYA439exG9QZVLgTE+aggGwRpbbp/t/p3jcoMBkuyMOx9snuqCytJ3ltRHXZieuCBBs
	sufsXrGy/+Zk6oLH5rGFR67+cO3Jukqxbs3vFZVgWhlwDRpfZnEcRpgFXj9UQkz2Nzc158od0vb
	u6IYU7XQDag+5ossXBa2Zgpez1V49/LdlCOHc5Hlj3Din5X1uLm+nj6Ua8uNGVr2zsERRKu/LZz
	mrHH30EY9+NIzbC9ONLTcP9m8yGT3/yDa1TftGKGtabGqMd50FugTy5pC3cYtFx0LO0r6izPI65
	p503vFmVJe/n9WxdDBmBqNQ/gZ6w3ZrDr5d0=
X-Received: by 2002:a05:600c:8594:b0:4bd:c2a8:797b with SMTP id 5b1f17b1804b1-4bdcf8d098cmr156491685e9.21.1798161449248;
        Thu, 24 Dec 2026 17:17:29 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm9005009f8f.2.2026.12.24.17.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:17:28 -0800 (PST)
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
Subject: [PATCH v7 09/10] ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe
Date: Fri, 25 Dec 2026 02:16:58 +0100
Message-ID: <20261225011659.702203-10-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
References: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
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
for the two remaining outputs. Get the descriptors from the bound
codec at link initialization and attach them to the PCM runtime
device. Card teardown unregisters the runtime before the codec
GPIO chip disappears. A later bind gets a fresh set even when
the machine platform device has stayed bound throughout.

Sashiko identified lifetime and ordering hazards in the proposed
platform quirk. OpenAI Codex assisted with the code and tests.

Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.com/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c           |  20 ++++-
 sound/soc/intel/boards/cht_rt5677.c | 127 ++++++++++------------------
 2 files changed, 64 insertions(+), 83 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 7c4fee07d59a6..4b5b7ce8ff394 100644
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
@@ -5779,6 +5780,21 @@ static const struct acpi_gpio_mapping rt5677_acpi_gpios[] = {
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
@@ -5800,7 +5816,9 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 	if (rt5677->type == 0)
 		return -EINVAL;
 
-	if (devm_acpi_dev_add_driver_gpios(rt5677->dev, rt5677_acpi_gpios))
+	if (devm_acpi_dev_add_driver_gpios(rt5677->dev,
+					   dmi_check_system(rt5677_yoga_book) ?
+					   yb1_rt5677_gpios : rt5677_acpi_gpios))
 		dev_warn(rt5677->dev, "Unable to add GPIO mapping table\n");
 
 	rt5677_read_device_properties(rt5677, &i2c->dev);
diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 4dbde8d778b0e..e8e577c5ac5f0 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -8,10 +8,12 @@
  *  cht_bl_dpcm_rt5677.c Android driver.
  */
 
+#include <linux/acpi.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
-#include <linux/i2c.h>
+#include <linux/gpio/machine.h>
+#include <linux/gpio/property.h>
 #include <linux/input.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -258,6 +260,46 @@ static int cht_rt5677_aif1_hw_params(struct snd_pcm_substream *substream,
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
+	if (IS_ERR(ctx->gpio_hp_en))
+		return PTR_ERR(ctx->gpio_hp_en);
+
+	/* The codec installed its ACPI mappings before adding the chip. */
+	ctx->gpio_spk_en1 = devm_fwnode_gpiod_get(dev, codec, "speaker-enable",
+						  GPIOD_OUT_LOW, "speaker-enable");
+	return PTR_ERR_OR_ZERO(ctx->gpio_spk_en1);
+}
+
 static int cht_rt5677_codec_init(struct snd_soc_pcm_runtime *runtime)
 {
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(runtime, 0);
@@ -299,7 +341,8 @@ static int cht_rt5677_codec_init(struct snd_soc_pcm_runtime *runtime)
 		return ret;
 	}
 
-	return 0;
+	/* The runtime and its GPIOs are recreated on every card bind. */
+	return cht_rt5677_get_gpios(runtime->dev, component->dev, ctx);
 }
 
 static int cht_rt5677_codec_fixup(struct snd_soc_pcm_runtime *rtd,
@@ -528,47 +571,12 @@ static const struct snd_soc_card cht_rt5677_card = {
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
@@ -620,7 +628,6 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 	struct snd_soc_dai_link *dai_links;
 	struct snd_soc_card *card;
 	struct acpi_device *adev;
-	struct device *codec_dev;
 	bool sof_parent;
 	int ret;
 	int i;
@@ -665,46 +672,6 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		}
 	}
 
-	codec_dev = bus_find_device_by_name(&i2c_bus_type, NULL,
-					    ctx->codec_name);
-	if (!codec_dev)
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
-
-	put_device(codec_dev);
-
 	card->dev = dev;
 
 	ctx->mclk = devm_clk_get(dev, "pmc_plt_clk_3");
@@ -728,10 +695,6 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "registering sound card failed\n");
 
 	return 0;
-
-out_put_codec:
-	put_device(codec_dev);
-	return ret;
 }
 
 /* snd_soc_suspend() does not propagate errors from suspend_pre(). */
