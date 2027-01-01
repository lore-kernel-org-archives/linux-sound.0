Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810884;
	b=g9CibBeIhm1jBafdYmfm0i8G7R+B0fYK91b04EwgjBsd9koea3pUDZXLPJI0VcVzBTrr
	 6qD5H43KcU1yCY0p4aR17ChtgghqXGtLOdJjrwVCIwYexXetl7N5LG5U9DZ2q43trxMdg
	 VE502X8NLg2C5pwNKxZF98rDw9BIewlSJfBQs0bLOB24t9ey4kDqo01pIIYjd2qwr3tGl
	 KK5WdsYgGPNJKQDIMXgwTtbebhK5iepAOUwPdzFnIdv2YCWitP3AoiTJjD2Gn4lEzsrhz
	 uIssipIOmx9f5B0fR4vGNIUtWt314PjzFj/lbRFMfwUZleuu9mVh9Mhw/Kb9Q6hoMzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hpLVxRcq7Dcs4hxXdpKrsAQjjbOWwasAL8oszHsaWUI=;
	b=sUYwVG9s9++CyvAIoo8OsqawfBjUsqANQ4ZI3HQf3PIRf5W/2PuOPZxWSEGDp9aewqfI
	 ko5EqHvevjFeJt9DAT+4hjn7TgGaUpG9/od98MeQVQoL1/VfA1QwA2MQ7LqosADcfQcm2
	 fyVhJQeuvvMNrrflIoz5/sYVUduhFuF1rd388pcW39lD2YVL5C46OrR8eT/8dv1iYTp3E
	 quBsU9S4tRl6zPXjlAg26pzcQxfHgFDjLf0ZjIiJvEiOiEDTQ95/r/5rWp7YomI0SdczN
	 zBuBmF7I5Ap0BhBcvn/4UJx1kXB6P06uh2su6Yas8QO3Q3hJSnaPOzjUNjtvKXKjc0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jQGBU/yb";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9EC606A683
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 13:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC9EC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQGBU/yb
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so10519563c88.0
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 05:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810883; x=1799415683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hpLVxRcq7Dcs4hxXdpKrsAQjjbOWwasAL8oszHsaWUI=;
        b=jQGBU/yby0/9mETDZ5WT4K12aCdlonrtc+g+MjvbzEjjWZfIcXtbaCxEbXATJ34qHU
         6teHiNwYYIT2Mtp3vBMcFEZoF0Aes7Y7CvNsAyNjzjRrzoCS+0NIy7eE+N1zvx995rA5
         B+z+rLuSZxk1AV14K9gfTOEqXd2STs+9qYpJ6U8RUnpmvKjY5wMpPzTu7+FtMjdgwlSU
         egaWPwmLV1tlX7sWD7EqtE6s8X3y/USh+QHyfHgvxo/90kP3YCGl0GerWaanYXsndNcs
         8+Ibd8ih4B+jxWJ8rGCTiLR7ahaC6hz8ZD27l33yC7x5EW490sB/dslTUNsX19Wq9NfM
         Cr4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810883; x=1799415683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hpLVxRcq7Dcs4hxXdpKrsAQjjbOWwasAL8oszHsaWUI=;
        b=JozIFzYtiaGySYYZrggeWQOqpAJ8Hc2j7BOxW/tgUFUpy/HhwzQtSJMJIWSWEVj5VC
         hbT8JTp2S4ur7iUUAp/Ex4TQ3rDM9LlOLA73jvGhDWp9KTWL1R0HkmP3lXEs+gBS5cRw
         mUTxOW+oJtwCVxd/x+BUPyfOurR05SQT2QoQsCVNknxNJDGGzSjLK+MPFiaOXWw4cr+4
         pG9M1k0LnossVEg0UrcBbWf9EQzem/2WyVdIrQ0YFXur14/SvCT1BWp8B7ZqndOiLyxz
         ESozHaHMvFAN8O3YteYk+GUf7Icb56EF6fbtY81WKEIzC5txAecGMa/CpqdaJh5aXMrM
         eHzw==
X-Forwarded-Encrypted: i=1; AL+hErHVtIQohakt8Mu7YTQlD3/6OkFGzGmd65kZr+ZkwI2Lt3TyYVPx2T0Kn5Bk1bkrqHXxNZy8V8dByTZEVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHjdoEKZPsZIV8rvfNILqF8YJ0vlwoHO5E8nYmz0GuZ875Pwfpm
	8olAvC0q0KeSUS5FGnO3DnQP7/i/MWcYXYbUvY7cboB53kBl3QwPR6i2
X-Gm-Gg: AZFdTZdcL81F2XPjuBRagno5UkKVXh9adV5nbL76naXZkgqiaj5HFXBgG0X1ZueV1mU
	WgN6jF1soEoSxkHuwM+kg140n3j1QO3wja6mAf3zv3yZP7jRMyzM6XXMRF+8NZBF5qyMPNor4r0
	W/iE78e5or+ObHx50/g96LMk7yFddDNGDlyawlipOUkKjcAFIVU9vkJBAGgtctc26B1FDXjRS/c
	UvtjiOE6zYnjRulBEEC1k6rrBpR9U7h8D10k5/AcrCpme4atMK08q7Qth2G4Ko6MEPmPcxbBzFx
	plk5g0UtCsf5uLHVh1Gf3RAo1CThETrCxZWMstvDQp//Zy3Sb9NTp2sgVTN5L80WdF0xf4nzqEX
	Y3cMonN7M8Epey3udbUqQkC18fLB1se0Q8K2JfUEX1F0ThpYZXJAtJJhh31YrMyyd7ptxDtZOp1
	ZZduNrlZWKNFxZnWnMLV+nQozg9DqiovMeeiehyr0QCE1FIpgYwB9U578qsXlwZeb1F2/PZ076A
	ZXJu2BgncExkuynsvXu4esn0IxX4QlTj5SLWeRBEkJ/lA9eFwleYQZqjqP7a4aV/urcWJ+zSZPM
	riF9o/bYj0t7xamFwRKZpoSCFR588AgUEpmi+OhXGw5nO0budGRL64+33xuVOjnp8EvufW0EKyz
	3fsOVBN6Rq6DPizfDq/sOfoXX9p9Sp596R4zoI6I7cBe6NE4yOR4R1NJkhCrBcT+86l4OopZuib
	EimmE41sY0
X-Received: by 2002:a05:701a:cbd6:10b0:1b8:fd6c:9cf1 with SMTP id a92af1059eb24-1c9b5bfb285mr28277248c88.6.1798810882887;
        Fri, 01 Jan 2027 05:41:22 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm121986684c88.0.2027.01.01.05.41.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 05:41:22 -0800 (PST)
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
Subject: [PATCH 5/5] ASoC: max98927: hold the reset line for 1 ms
Date: Fri,  1 Jan 2027 10:40:48 -0300
Message-ID: <20270101134048.59477-6-mest2011mest@gmail.com>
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

The driver requests the reset GPIO asserted and releases it right
away, so the pulse only lasts as long as the two GPIO calls. Xiaomi's
GPL driver for the MAX98927 and MAX98937 keeps the line asserted for
1 ms before releasing it. Do the same.

Tested on a MAX98937: the amplifier probes and plays with and without
the delay.

Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 sound/soc/codecs/max98927.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index 71aeb1cd8..4e60d969a 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/acpi.h>
+#include <linux/delay.h>
 #include <linux/i2c.h>
 #include <linux/module.h>
 #include <linux/regmap.h>
@@ -967,6 +968,8 @@ static int max98927_i2c_probe(struct i2c_client *i2c)
 	}
 
 	if (max98927->reset_gpio) {
+		/* Hold the part in reset for 1 ms, as the vendor driver does */
+		usleep_range(1000, 2000);
 		gpiod_set_value_cansleep(max98927->reset_gpio, 0);
 		/* Wait for i2c port to be ready */
 		usleep_range(5000, 6000);
-- 
2.43.0

