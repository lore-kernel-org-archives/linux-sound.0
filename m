Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810873;
	b=uyoC25QcERPMm5Hx/ta0C1E81e4DcHx7xmJcBoltbBH3ZJ1WtDpY1ntv+R7zmKMyzR16
	 OGozE29hxAzHYOOhTGRu0MailMMXnusYec6BI9SdcA6cUbiwTaZaTycd4mI9CNoS1HaHp
	 sEB1hbIeiFDweQW3CkphkZPnEgCdk6f2agPxZhmDJ05OyfZfy7EKS4JNRCnWDtBQguk1N
	 lnfylvFkN9albapWggHpZEZLPujFp/T4JwB2ZZPMd//9/6QTB41+FzW9GQzKwFHURQh8p
	 d4hLPZi1TL/9+Ge5nCZShohlo7FV9l3YJz7e7U1tq7zlRT3wfsOXyVwvcmU+a7AxhrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ksVJAS5KBPgmW3MQTae+AWHioa+SruFqgxKIR0tRbD8=;
	b=DjRPvfo2KjkIu/2qIToMBNFnC+jyZlH1VzzbhTa8Mh3bLMfQI+LrSm6gZ9x6YrXzMKoD
	 IZGorqHuoPh02JI5KZKW1DlOhn7eRMXIxYIc92yTdDptnOaZoxlrTBtIBiil5hpV5P9rb
	 Ghr/p+ldkaod216a+LPUy9tI0tSKv4reIon3IFDSSRIjal7r3qq49Jm1tfCFIpb5yTDk3
	 ckH0tLms4G1GwwI6iGK0RJiHbBqPq2GdDVEvmdSgW/cUt0qJ3ahP9z9jxI2UPtfJF8SS8
	 zL1+t4JQCTKmC3xjIaBlGaxv6BwrRepKX/n5a1uJe8wfL56X2jh3srF9GcQ07s9zTdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gwAfdoI/";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B790606A683
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 13:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B790606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwAfdoI/
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1e1a25c75d3so2218820c88.1
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 05:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810872; x=1799415672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ksVJAS5KBPgmW3MQTae+AWHioa+SruFqgxKIR0tRbD8=;
        b=gwAfdoI/Tuk469Fh2L21nj+anfTimV4CF/lUs1twQnSqCd/oyX0vUw1HjHyGaxmXLE
         l8NJqAa2isDH21EE2K0Z8l+TtreP8Cbp101QMPFe/VfwrtRQHP28cPesjfilmh68jeTB
         AcbcWzJmHqXlO512i/wCkO/OCBmgVx9FhfFKi9C+oeY3XGGnS+uRcegO/14jI/rFDaHE
         oBrbtS0lzkjOAuwJ1EhyktVFDARCbNgHa/6XW0ClEzbBguV/+Iz1lgT2TGI+yDollDPg
         Uf0uvQTmoaL5I4Vf+thRrfUCYSQFCDUAojMIKTwxYgoJZAiDDdbFqwyYwUhvIfN6EvJJ
         4myw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810872; x=1799415672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ksVJAS5KBPgmW3MQTae+AWHioa+SruFqgxKIR0tRbD8=;
        b=wfEJmqBCny0+CMhsUBaXNAvhyJGaotftF8eoSE+kWRdBbvhoNfXtIKSGMtHQ7DnAyx
         Zg7QhIO3OA1tJkno++GPuAk+8/wHy/ZnwzbJReGhFH+ZRNbjzF0Wu4zLch7TB2xvCm4g
         cXcbH3Rt0zHD6QHqmTtgy9WPBubTIhbPB8lNCiYrGY3nGkvKdKZHUZOxXHeAE7TsLamK
         uSfcYnJfoIqs+aB/62GRW2cgB9ElI/uKC7ecTJ6ykBOx4GySnd6YGuKhW2hul1hOsgFA
         webdW3z321iwKtusBBoSn2kth4FEbV/36bc6oGOf1Yf0Y7cC/Jvj6/9cs2YMRiuikX/j
         9eFQ==
X-Forwarded-Encrypted: i=1; AL+hErFMhmbb82N7DnZASxPUOl+1h3/wxUichLxzkM7nWmzfP1jWNJ3EtwDzFuwhXBvOMFiJIzC8+MxSfpckaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbjmEBje3Cx5L5TktgvnKK56xl+4/IAOYSL99C53HxbYrwCEHp
	y7A38EEa5dtjgp+KCO2m5HN4Tk5dPPqpOWss8ffv6teBibcJuAniA5CB
X-Gm-Gg: AZFdTZeROV4iJqhxWSi2Acyjh3FYIKV/yvaWIgrzI7ju/iLrVWITTOYz771/k8s1SwU
	nvDRyI6UuEh+yTszbO0L+bvb3YQ8JnrauNrTT4xUnrz9dr2lVNNUO7zhQz4mk+B6/9JeYvJeNz0
	o6zH7LrRj2XY2fTAJsZFVzWF2KjywKQZKeEHX3/EESCk+DkqyryS7lKakKZkHmqHEZd/ZQMuCbw
	lJS3xkUdUlOn5zC47CEUb3V1OiGk9DVAMB2j6tBZXX64N2PjrI1lV4AUIJDcHlrH4GGXlLDEHzm
	MEpv7f5TTjv21V9YCeQn/GljHkgyjTQPc665BB55mDmBXbTmZsHEhL3Qco83x4p7xGXV20d5G4q
	xnchCEGApPvkSKrYJ1iEqiyQwAKxfVsDgV+KeQAT7SDhc6/X54j1YcuXloG5SJC3krYX+jnFWHb
	RHPTuMeBbX1H6o4UhZ7xjMQfcLS10OBLoIW4GQ7s4bz9kOvDbwSGO8c7W5qB8nQcpKj3wjyp3VQ
	gCfJIEL+PUETVzdae5ZHFbMlkJc8csbIYhw8GV7tJo6H+vpHYsqnXlZLCtZ0ZVamVH0pY/308JK
	WG7PQMGwiVJi5gEmRXYv11nrI4qb5MdGn7ItQinqbL48azTwe31c6nHrkp4GESIdoz+c3WXqnAN
	Jchj2U3Uv3N4KIzrH72nmhomW4dYc6aA6IzVzj8z9v97T26uY3EjEsldrUcFH/YXRkK/UmMprsD
	EllZnfHZV2
X-Received: by 2002:a05:7023:a5c:10b0:1b3:ac53:da84 with SMTP id a92af1059eb24-1c9b90fc70dmr31235290c88.32.1798810872480;
        Fri, 01 Jan 2027 05:41:12 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm121986684c88.0.2027.01.01.05.41.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 05:41:12 -0800 (PST)
From: Miguel Sobral Teixeira <mest2011mest@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Ryan Lee <ryans.lee@maximintegrated.com>,
	Franco Ortiz <franqitto@gmail.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	Miguel Sobral Teixeira <mest2011mest@gmail.com>
Subject: [PATCH 2/5] ASoC: max98927: add the chip type to the match data
Date: Fri,  1 Jan 2027 10:40:45 -0300
Message-ID: <20270101134048.59477-3-mest2011mest@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101134048.59477-1-mest2011mest@gmail.com>
References: <20270101134048.59477-1-mest2011mest@gmail.com>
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

Put a chip type in the OF, I2C and ACPI match tables and read it with
i2c_get_match_data(), so that the driver can tell variants apart. The
enum starts at 1, so a missing match is not mistaken for a valid type.

No functional change.

Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 sound/soc/codecs/max98927.c | 11 ++++++++---
 sound/soc/codecs/max98927.h |  5 +++++
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index 5a753500c..e3a841a43 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -825,6 +825,11 @@ static int max98927_i2c_probe(struct i2c_client *i2c)
 	}
 	i2c_set_clientdata(i2c, max98927);
 
+	max98927->type = (uintptr_t)i2c_get_match_data(i2c);
+	if (!max98927->type)
+		return dev_err_probe(&i2c->dev, -EINVAL,
+				     "Unknown device type\n");
+
 	/* update interleave mode info */
 	if (of_property_read_bool(i2c->dev.of_node, "maxim,interleave-mode")) {
 		max98927->interleave_mode = true;
@@ -889,7 +894,7 @@ static void max98927_i2c_remove(struct i2c_client *i2c)
 }
 
 static const struct i2c_device_id max98927_i2c_id[] = {
-	{ .name = "max98927" },
+	{ .name = "max98927", .driver_data = MAX98927 },
 	{ }
 };
 
@@ -897,7 +902,7 @@ MODULE_DEVICE_TABLE(i2c, max98927_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id max98927_of_match[] = {
-	{ .compatible = "maxim,max98927", },
+	{ .compatible = "maxim,max98927", .data = (void *)MAX98927 },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98927_of_match);
@@ -905,7 +910,7 @@ MODULE_DEVICE_TABLE(of, max98927_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id max98927_acpi_match[] = {
-	{ "MX98927", 0 },
+	{ "MX98927", MAX98927 },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, max98927_acpi_match);
diff --git a/sound/soc/codecs/max98927.h b/sound/soc/codecs/max98927.h
index 2353910f5..ca0f9d9f0 100644
--- a/sound/soc/codecs/max98927.h
+++ b/sound/soc/codecs/max98927.h
@@ -251,8 +251,13 @@
 /* MAX98927_R00FF_GLOBAL_SHDN */
 #define MAX98927_GLOBAL_EN_MASK (0x1 << 0)
 
+enum max98927_type {
+	MAX98927 = 1,
+};
+
 struct max98927_priv {
 	struct regmap *regmap;
+	enum max98927_type type;
 	struct snd_soc_component *component;
 	struct max98927_pdata *pdata;
 	struct gpio_desc *reset_gpio; 
-- 
2.43.0

