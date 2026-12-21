Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877409;
	b=t6xe2oDxBdm8HN61vVFk07Hv8h5XyCu4CgIFk6QHxcP8ZPUaGvcvQnYopkF+ioK1vOyF
	 SXRAhT3xcYRBuT1WNOPHdnthqwvkQ+O/veZoxj23JKlCZ8fO48te1zmX8iVhIwYVGsve/
	 MJiBZfMii3u7heBQjXl1M3wTkZyqFVhALrSH9EWaBkB+0dq7Dg0iturvdicu0CwWRi8bg
	 QB5NN2nQZ82Um51m31jkQB2W0x8yW8wlQOPBTXfXYYmPhQm4w+CSx0D6YolecifrCio5Y
	 saeUeoseTypvga4SKFWloBnb1ltCfoixQQL4Vk2bQc4a0rJXcoWK4SCa1UC0dpkgrsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=twxOhZp16ksPEWv06c/nSfHr64+tOz74ejPyaobTbeM=;
	b=ihhXgrUjHfpGhXR8oxQ0/CESTRYCKXDdeOzG+LuEBmSvAeb5NIadpWOPZIB5HTt1aRd9
	 PFu+ssH0ZnsXRC1fuy8Aaf5afydpEsN1Lb5Ltv/aenwoAZc+MCFHyLiN/73c8G8FY9A2i
	 LFpN2M1NCxintQrWlNI+V+xJRR1cqDrdqU0JawFvmlFHz1X7QS2KxKEDhWPaKBGx4cx4s
	 /gQwioLj/L8sd99eAD4WKkaETCKM27TZg97DGjlgdfvOzCgUNHHkX4CQ4DtLbsetYQUdi
	 wNgTO0Vikyliq3le2O05PPDm6OCX2leW7JXy7RR+4KsSRl8t9wC3rdT/SIIKrJky+uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Wnd9HDeR;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2B3607B8F7
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 18:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C2B3607B8F7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Wnd9HDeR
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso410615e9.1
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 10:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797877407; x=1798482207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=twxOhZp16ksPEWv06c/nSfHr64+tOz74ejPyaobTbeM=;
        b=Wnd9HDeRiNjSbNJs2HO/cqfwbRQ0UmxcFpTA1KjIoYG8Vv4vYHul0DgUfc9mMXqOlP
         zm78qinhYw323FDWdAZmZohrLKO9fkz50awy1OXtd4+PM+AmXwXLeAPtWHZzeCh53MU5
         rV53wfRaiHvsuXKos7eVQtcxEDntzgnYAEUAJhbNGqUqQ778JY6DW2Z9REzTZHU2D3lA
         qDZimQovFXUL2b/20JGR7u+8RljLotFXPJwgV8YzRh9NDkbc1wz91LOpaneT4d7cZFEU
         txyWhVgOV4u15OH/D/neODmmVR+PyiV3+WOgeqqrtzAYUKgl0uSKPS3qrDLDvrwjMKZ4
         pCDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877407; x=1798482207;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=twxOhZp16ksPEWv06c/nSfHr64+tOz74ejPyaobTbeM=;
        b=tYquDooN/OQGTpOg3caeMJhpkxNRfWwQ7jsz2ZsY2PfvI57IXjZhYOByz6BpfuMn0A
         1uM0APF08GDjn04J/DXDa92BL3zETKL4f2ShTyg8X1YJGl9+V72X3bb6A/1i8A1TFmNt
         vne1hiTzeG1MGxbQQD+yu3APE2XyX7vPx/ugdUu9Ma54l35WMS0S0kWctMkV9/HZVqrD
         dFVcUeyiYsJWk1kHvEzq6cQA52zeaPJu0E8TJh0ejsztNrINJxLjwQfQLBrpfBOdBdXr
         CuCEwBwHnc54+ULZGWIdUHQneVd9pNGYjEge3FC7WPAhNINZzZQJdFw7kSQzjgSMomwG
         rmxg==
X-Forwarded-Encrypted: i=1; AL+hErEGKdgse62Y5DznLa6q1aZPofhlvd0guxNHeaarWwcT7gdsHnsa/YVGvX7/MajBF01LgzoEiKVAmMMZKg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEU+Hd9tz1QOY5gzMA+GShqBZPELL+8eXhVIjsqqdliyW4JsiK
	x+0Cc39S3XdS0fXUuRrYubZ/952xsdvfDUtLijLOs0D7kxFiPVL1ULSs3FDQsKhWFk8=
X-Gm-Gg: AZFdTZcI9wBnRJ7RcixDCFeqrDt4dUs8Unb80gz7sliHrdDjAiQ29AzXMCyNqyUAhFS
	z8h4F2XFuc2cCkCAzkm48ambOs+hzq/jMSF9FNaombImXM9Xbx2k8zxcPc/7pzlmFf/e3OYvFAb
	LfD93RdD7kVXJGj9hBeSKnwM5QjnwdELlb+E5Z3sxWu7peBrFIUK5J8yOfDc1Zmdng3vhBjfHwn
	YS2I1e5ps93GfEXYdbf/NczohHkgFXOCvDbV6+sl9HCQ0St9EjJxYeTY11TmZrbUyNpCCtOdziG
	kTZ5YtcVRCvyVWvDYraqaD2BwkWkGx3Yrmear+IH/nusIc/+GJoTwdmL4VjZAP4HbvBqcLmnud/
	ub5xeB2AT8R2VaxQyKz/MIwK3Dhb2V+dZCenDgMG5ka/dCOZ1G8781WsmuazbAdt7lsfBd3/2TS
	0/PMeZViHHG1lyOoB1pssImpBk3V1M4AAB61Hl548UOKAxdLrRR0j3TgB0wIHy/eoDJm5fXYY5W
	xS0cgCjtvWQYmheOflkpZamymO5P1/aLa08uewZ1vBuVfrQl8bGipJ0SGbnn4Ll+e+rHSGSpq35
	7iXUOQA4crXQLTdyOzfOMC5BZewWwedHsDlAOJUOPPIi7X/PRtr9CUfd4uheOsqGkikPehT+0rx
	7RRuCdUADJ/jzyi2d4iO3omw/ko+Aa45fLcyVOg==
X-Received: by 2002:a05:600c:c165:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bdb2568101mr124178255e9.20.1797877406715;
        Mon, 21 Dec 2026 10:23:26 -0800 (PST)
Received: from localhost (p200300f65f125a08a1e0613b61f67ce7.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:a1e0:613b:61f6:7ce7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm31411185e9.1.2026.12.21.10.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:23:26 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	David Rhodes <david.rhodes@cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Karl Asseily <karl@asseily.com>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Kevin Lu <kevin-lu@ti.com>,
	Baojun Xu <baojun.xu@ti.com>,
	Sen Wang <sen@ti.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	linux-sound@vger.kernel.org,
	patches@opensource.cirrus.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	sound-open-firmware@alsa-project.org
Subject: [PATCH 5/6] ASoC: Use designated initializers for *_device_id arrays
Date: Mon, 21 Dec 2026 19:22:58 +0100
Message-ID:  <dd260f50ee81f4cf1920a16a91b5e40198a6be1d.1797875522.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
References: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=35146; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=xibBqFAhbvLQf22C9B8yPjx1rAdJhUq8/355PrCpce0=; b=owGbwMvMwMXY3/A7olbonx/jabUkhmzNvK75Xyf4rNDT1+hKmHjr0KLeNwfmixR1+cilrDXNm 3J64zy3TkZjFgZGLgZZMUUW+8Y1mVZVcpGda/9dhhnEygQyhYGLUwAmoqnD/j/MUHDj/28qzH9d Xgk+s/5aab/oXsg0Wf+iGO8vDIInfnPbzqztfxex8p/PysfcntppAR56KX1hVwRP7l77Wuho6O0 9vpF8B/cWG02RveHB+vTmEzHfqPpXvj1P9/lLyj/smir6Qlmc40/W1fqNMo5JnH5Lznt66XczSn awFxyz3/3vx9HyDz9ENjbpMUe2yqRvfVhY+ELRPNaXpcsjfctHI9M2C/WUm8Hy/QlyCnfUdh/s+ Oh06EJ25o3TR1yWMkw2im1wZuDZY2DtVMD85qTa7ooT2wIWbkyMKTPrLEorbc9PCNwZUGYTU7eA 49FTubm1N1XT++1YK6s13pzmiDo21XST8sSgTU+9A98AAA==
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Named initializers are easier to read and more robust to changes of the
struct definition. This robustness is relevant for a planned change to
these *_device_id replacing .driver_data by an anonymous union.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 sound/soc/amd/acp-da7219-max98357a.c          |  4 +-
 sound/soc/amd/acp3x-rt5682-max9836.c          |  6 +--
 sound/soc/codecs/ad1836.c                     | 10 ++---
 sound/soc/codecs/ad193x-spi.c                 | 12 +++---
 sound/soc/codecs/adau1761-spi.c               |  8 ++--
 sound/soc/codecs/adau1781-spi.c               |  4 +-
 sound/soc/codecs/adau1977-spi.c               |  6 +--
 sound/soc/codecs/cs35l56-i2c.c                |  4 +-
 sound/soc/codecs/cs4341.c                     |  2 +-
 sound/soc/codecs/cs48l32.c                    |  2 +-
 sound/soc/codecs/cs530x-spi.c                 | 14 +++----
 sound/soc/codecs/da7213.c                     |  4 +-
 sound/soc/codecs/es7202.c                     |  2 +-
 sound/soc/codecs/es9039q2m.c                  |  2 +-
 sound/soc/codecs/max98090.c                   |  2 +-
 sound/soc/codecs/pcm179x-spi.c                |  8 ++--
 sound/soc/codecs/pcm186x-spi.c                |  8 ++--
 sound/soc/codecs/pcm3168a-i2c.c               |  4 +-
 sound/soc/codecs/pcm3168a-spi.c               |  2 +-
 sound/soc/codecs/pcm512x-spi.c                | 10 ++---
 sound/soc/codecs/rt1011.c                     |  2 +-
 sound/soc/codecs/rt1015.c                     |  2 +-
 sound/soc/codecs/rt1016.c                     |  2 +-
 sound/soc/codecs/rt1019.c                     |  2 +-
 sound/soc/codecs/rt1305.c                     |  4 +-
 sound/soc/codecs/rt1308.c                     |  2 +-
 sound/soc/codecs/rt1318.c                     |  2 +-
 sound/soc/codecs/rt274.c                      |  4 +-
 sound/soc/codecs/rt286.c                      |  4 +-
 sound/soc/codecs/rt298.c                      |  4 +-
 sound/soc/codecs/rt5514.c                     |  2 +-
 sound/soc/codecs/rt5640.c                     | 10 ++---
 sound/soc/codecs/rt5645.c                     | 10 ++---
 sound/soc/codecs/rt5651.c                     |  4 +-
 sound/soc/codecs/rt5659.c                     |  4 +-
 sound/soc/codecs/rt5660.c                     |  4 +-
 sound/soc/codecs/rt5663.c                     |  2 +-
 sound/soc/codecs/rt5665.c                     |  4 +-
 sound/soc/codecs/rt5668.c                     |  2 +-
 sound/soc/codecs/rt5670.c                     |  6 +--
 sound/soc/codecs/rt5677-spi.c                 |  4 +-
 sound/soc/codecs/rt5677.c                     |  4 +-
 sound/soc/codecs/rt5682-i2c.c                 |  2 +-
 sound/soc/codecs/tas2781-i2c.c                | 42 +++++++++----------
 sound/soc/codecs/tas675x.c                    |  2 +-
 sound/soc/codecs/tlv320aic32x4-spi.c          |  4 +-
 sound/soc/codecs/tlv320aic3x-spi.c            | 10 ++---
 sound/soc/intel/atom/sst/sst_acpi.c           |  6 +--
 sound/soc/intel/catpt/device.c                |  4 +-
 .../mediatek/mt8901/mt8901-sdw-legacy-mach.c  |  2 +-
 sound/soc/sof/intel/bdw.c                     |  2 +-
 sound/soc/sof/intel/byt.c                     |  4 +-
 52 files changed, 138 insertions(+), 138 deletions(-)

diff --git a/sound/soc/amd/acp-da7219-max98357a.c b/sound/soc/amd/acp-da7219-max98357a.c
index cf39f6151394..20dfde07cbf5 100644
--- a/sound/soc/amd/acp-da7219-max98357a.c
+++ b/sound/soc/amd/acp-da7219-max98357a.c
@@ -806,8 +806,8 @@ static int cz_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id cz_audio_acpi_match[] = {
-	{ "AMD7219", (unsigned long)&cz_card },
-	{ "AMDI5682", (unsigned long)&cz_rt5682_card},
+	{ .id = "AMD7219", .driver_data = (unsigned long)&cz_card },
+	{ .id = "AMDI5682", .driver_data = (unsigned long)&cz_rt5682_card },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, cz_audio_acpi_match);
diff --git a/sound/soc/amd/acp3x-rt5682-max9836.c b/sound/soc/amd/acp3x-rt5682-max9836.c
index 60e29a1cd7e0..89386747caa0 100644
--- a/sound/soc/amd/acp3x-rt5682-max9836.c
+++ b/sound/soc/amd/acp3x-rt5682-max9836.c
@@ -535,9 +535,9 @@ static int acp3x_probe(struct platform_device *pdev)
 }
 
 static const struct acpi_device_id acp3x_audio_acpi_match[] = {
-	{ "AMDI5682", (unsigned long)&acp3x_5682},
-	{ "AMDI1015", (unsigned long)&acp3x_1015},
-	{ "10021015", (unsigned long)&acp3x_1015p},
+	{ .id = "AMDI5682", .driver_data = (unsigned long)&acp3x_5682 },
+	{ .id = "AMDI1015", .driver_data = (unsigned long)&acp3x_1015 },
+	{ .id = "10021015", .driver_data = (unsigned long)&acp3x_1015p },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, acp3x_audio_acpi_match);
diff --git a/sound/soc/codecs/ad1836.c b/sound/soc/codecs/ad1836.c
index c524abb456ba..f2658cc2c56c 100644
--- a/sound/soc/codecs/ad1836.c
+++ b/sound/soc/codecs/ad1836.c
@@ -390,11 +390,11 @@ static int ad1836_spi_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id ad1836_ids[] = {
-	{ "ad1835", AD1835 },
-	{ "ad1836", AD1836 },
-	{ "ad1837", AD1835 },
-	{ "ad1838", AD1838 },
-	{ "ad1839", AD1838 },
+	{ .name = "ad1835", .driver_data = AD1835 },
+	{ .name = "ad1836", .driver_data = AD1836 },
+	{ .name = "ad1837", .driver_data = AD1835 },
+	{ .name = "ad1838", .driver_data = AD1838 },
+	{ .name = "ad1839", .driver_data = AD1838 },
 	{ },
 };
 MODULE_DEVICE_TABLE(spi, ad1836_ids);
diff --git a/sound/soc/codecs/ad193x-spi.c b/sound/soc/codecs/ad193x-spi.c
index bce96a3d81c9..6bdaed4a3cf6 100644
--- a/sound/soc/codecs/ad193x-spi.c
+++ b/sound/soc/codecs/ad193x-spi.c
@@ -29,12 +29,12 @@ static int ad193x_spi_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id ad193x_spi_id[] = {
-	{ "ad193x", AD193X },
-	{ "ad1933", AD1933 },
-	{ "ad1934", AD1934 },
-	{ "ad1938", AD193X },
-	{ "ad1939", AD193X },
-	{ "adau1328", AD193X },
+	{ .name = "ad193x", .driver_data = AD193X },
+	{ .name = "ad1933", .driver_data = AD1933 },
+	{ .name = "ad1934", .driver_data = AD1934 },
+	{ .name = "ad1938", .driver_data = AD193X },
+	{ .name = "ad1939", .driver_data = AD193X },
+	{ .name = "adau1328", .driver_data = AD193X },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ad193x_spi_id);
diff --git a/sound/soc/codecs/adau1761-spi.c b/sound/soc/codecs/adau1761-spi.c
index eb6f63d63783..41c26f6f6a76 100644
--- a/sound/soc/codecs/adau1761-spi.c
+++ b/sound/soc/codecs/adau1761-spi.c
@@ -50,10 +50,10 @@ static void adau1761_spi_remove(struct spi_device *spi)
 }
 
 static const struct spi_device_id adau1761_spi_id[] = {
-	{ "adau1361", ADAU1361 },
-	{ "adau1461", ADAU1761 },
-	{ "adau1761", ADAU1761 },
-	{ "adau1961", ADAU1361 },
+	{ .name = "adau1361", .driver_data = ADAU1361 },
+	{ .name = "adau1461", .driver_data = ADAU1761 },
+	{ .name = "adau1761", .driver_data = ADAU1761 },
+	{ .name = "adau1961", .driver_data = ADAU1361 },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, adau1761_spi_id);
diff --git a/sound/soc/codecs/adau1781-spi.c b/sound/soc/codecs/adau1781-spi.c
index 0e6d42b10077..eded6c985bac 100644
--- a/sound/soc/codecs/adau1781-spi.c
+++ b/sound/soc/codecs/adau1781-spi.c
@@ -50,8 +50,8 @@ static void adau1781_spi_remove(struct spi_device *spi)
 }
 
 static const struct spi_device_id adau1781_spi_id[] = {
-	{ "adau1381", ADAU1381 },
-	{ "adau1781", ADAU1781 },
+	{ .name = "adau1381", .driver_data = ADAU1381 },
+	{ .name = "adau1781", .driver_data = ADAU1781 },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, adau1781_spi_id);
diff --git a/sound/soc/codecs/adau1977-spi.c b/sound/soc/codecs/adau1977-spi.c
index c98da5ba9e9e..fb010462cdc0 100644
--- a/sound/soc/codecs/adau1977-spi.c
+++ b/sound/soc/codecs/adau1977-spi.c
@@ -46,9 +46,9 @@ static int adau1977_spi_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id adau1977_spi_ids[] = {
-	{ "adau1977", ADAU1977 },
-	{ "adau1978", ADAU1978 },
-	{ "adau1979", ADAU1978 },
+	{ .name = "adau1977", .driver_data = ADAU1977 },
+	{ .name = "adau1978", .driver_data = ADAU1978 },
+	{ .name = "adau1979", .driver_data = ADAU1978 },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, adau1977_spi_ids);
diff --git a/sound/soc/codecs/cs35l56-i2c.c b/sound/soc/codecs/cs35l56-i2c.c
index 0fcba61321ec..73e864a96a79 100644
--- a/sound/soc/codecs/cs35l56-i2c.c
+++ b/sound/soc/codecs/cs35l56-i2c.c
@@ -70,8 +70,8 @@ MODULE_DEVICE_TABLE(i2c, cs35l56_id_i2c);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id cs35l56_asoc_acpi_match[] = {
-	{ "CSC355C", 0x3556 },
-	{ "CSC356C", 0x3563 },
+	{ .id = "CSC355C", .driver_data = 0x3556 },
+	{ .id = "CSC356C", .driver_data = 0x3563 },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, cs35l56_asoc_acpi_match);
diff --git a/sound/soc/codecs/cs4341.c b/sound/soc/codecs/cs4341.c
index 84194fed1550..cc84176319c9 100644
--- a/sound/soc/codecs/cs4341.c
+++ b/sound/soc/codecs/cs4341.c
@@ -322,7 +322,7 @@ static int cs4341_spi_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id cs4341_spi_ids[] = {
-	{ "cs4341a" },
+	{ .name = "cs4341a" },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, cs4341_spi_ids);
diff --git a/sound/soc/codecs/cs48l32.c b/sound/soc/codecs/cs48l32.c
index b6974df7595d..01af13f74db8 100644
--- a/sound/soc/codecs/cs48l32.c
+++ b/sound/soc/codecs/cs48l32.c
@@ -4069,7 +4069,7 @@ static const struct of_device_id cs48l32_of_match[] = {
 };
 
 static const struct spi_device_id cs48l32_spi_ids[] = {
-	{ "cs48l32", },
+	{ .name = "cs48l32" },
 	{ },
 };
 MODULE_DEVICE_TABLE(spi, cs48l32_spi_ids);
diff --git a/sound/soc/codecs/cs530x-spi.c b/sound/soc/codecs/cs530x-spi.c
index 2f6784b60b24..6d30c0b735a9 100644
--- a/sound/soc/codecs/cs530x-spi.c
+++ b/sound/soc/codecs/cs530x-spi.c
@@ -39,13 +39,13 @@ static const struct of_device_id cs530x_of_match[] = {
 MODULE_DEVICE_TABLE(of, cs530x_of_match);
 
 static const struct spi_device_id cs530x_spi_id[] = {
-	{ "cs4282", CS4282 },
-	{ "cs4302", CS4302 },
-	{ "cs4304", CS4304 },
-	{ "cs4308", CS4308 },
-	{ "cs5302", CS5302 },
-	{ "cs5304", CS5304 },
-	{ "cs5308", CS5308 },
+	{ .name = "cs4282", .driver_data = CS4282 },
+	{ .name = "cs4302", .driver_data = CS4302 },
+	{ .name = "cs4304", .driver_data = CS4304 },
+	{ .name = "cs4308", .driver_data = CS4308 },
+	{ .name = "cs5302", .driver_data = CS5302 },
+	{ .name = "cs5304", .driver_data = CS5304 },
+	{ .name = "cs5308", .driver_data = CS5308 },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, cs530x_spi_id);
diff --git a/sound/soc/codecs/da7213.c b/sound/soc/codecs/da7213.c
index 33484fb21255..08cd53e14572 100644
--- a/sound/soc/codecs/da7213.c
+++ b/sound/soc/codecs/da7213.c
@@ -1857,8 +1857,8 @@ MODULE_DEVICE_TABLE(of, da7213_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id da7213_acpi_match[] = {
-	{ "DLGS7212", DA7212_FIN_MIN_RATE },
-	{ "DLGS7213", DA7213_FIN_MIN_RATE },
+	{ .id = "DLGS7212", .driver_data = DA7212_FIN_MIN_RATE },
+	{ .id = "DLGS7213", .driver_data = DA7213_FIN_MIN_RATE },
 	{ },
 };
 MODULE_DEVICE_TABLE(acpi, da7213_acpi_match);
diff --git a/sound/soc/codecs/es7202.c b/sound/soc/codecs/es7202.c
index b652916b4458..370efb5ab145 100644
--- a/sound/soc/codecs/es7202.c
+++ b/sound/soc/codecs/es7202.c
@@ -350,7 +350,7 @@ static const struct of_device_id es7202_of_match[] = {
 MODULE_DEVICE_TABLE(of, es7202_of_match);
 
 static const struct i2c_device_id es7202_i2c_id[] = {
-	{ "es7202" },
+	{ .name = "es7202" },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, es7202_i2c_id);
diff --git a/sound/soc/codecs/es9039q2m.c b/sound/soc/codecs/es9039q2m.c
index 2679d3c63cfc..fe9c9643c5ad 100644
--- a/sound/soc/codecs/es9039q2m.c
+++ b/sound/soc/codecs/es9039q2m.c
@@ -2014,7 +2014,7 @@ static const struct of_device_id es9039q2m_of_match[] = {
 MODULE_DEVICE_TABLE(of, es9039q2m_of_match);
 
 static const struct i2c_device_id es9039q2m_i2c_id[] = {
-	{ "es9039q2m" },
+	{ .name = "es9039q2m" },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, es9039q2m_i2c_id);
diff --git a/sound/soc/codecs/max98090.c b/sound/soc/codecs/max98090.c
index 3ed513f6d81c..bf2153cb2946 100644
--- a/sound/soc/codecs/max98090.c
+++ b/sound/soc/codecs/max98090.c
@@ -2731,7 +2731,7 @@ MODULE_DEVICE_TABLE(of, max98090_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id max98090_acpi_match[] = {
-	{ "193C9890", MAX98090 },
+	{ .id = "193C9890", .driver_data = MAX98090 },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, max98090_acpi_match);
diff --git a/sound/soc/codecs/pcm179x-spi.c b/sound/soc/codecs/pcm179x-spi.c
index 5a27fc8cc40f..709cbc1160ec 100644
--- a/sound/soc/codecs/pcm179x-spi.c
+++ b/sound/soc/codecs/pcm179x-spi.c
@@ -38,10 +38,10 @@ static const struct of_device_id pcm179x_of_match[] = {
 MODULE_DEVICE_TABLE(of, pcm179x_of_match);
 
 static const struct spi_device_id pcm179x_spi_ids[] = {
-	{ "pcm1792a", PCM1792A },
-	{ "pcm1795", PCM1795 },
-	{ "pcm1796", PCM1796 },
-	{ "pcm179x", PCM1792A },
+	{ .name = "pcm1792a", .driver_data = PCM1792A },
+	{ .name = "pcm1795", .driver_data = PCM1795 },
+	{ .name = "pcm1796", .driver_data = PCM1796 },
+	{ .name = "pcm179x", .driver_data = PCM1792A },
 	{ },
 };
 MODULE_DEVICE_TABLE(spi, pcm179x_spi_ids);
diff --git a/sound/soc/codecs/pcm186x-spi.c b/sound/soc/codecs/pcm186x-spi.c
index bc1b0f0698ed..71c129896785 100644
--- a/sound/soc/codecs/pcm186x-spi.c
+++ b/sound/soc/codecs/pcm186x-spi.c
@@ -37,10 +37,10 @@ static int pcm186x_spi_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id pcm186x_spi_id[] = {
-	{ "pcm1862", PCM1862 },
-	{ "pcm1863", PCM1863 },
-	{ "pcm1864", PCM1864 },
-	{ "pcm1865", PCM1865 },
+	{ .name = "pcm1862", .driver_data = PCM1862 },
+	{ .name = "pcm1863", .driver_data = PCM1863 },
+	{ .name = "pcm1864", .driver_data = PCM1864 },
+	{ .name = "pcm1865", .driver_data = PCM1865 },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, pcm186x_spi_id);
diff --git a/sound/soc/codecs/pcm3168a-i2c.c b/sound/soc/codecs/pcm3168a-i2c.c
index dd24027836b2..5095830cae66 100644
--- a/sound/soc/codecs/pcm3168a-i2c.c
+++ b/sound/soc/codecs/pcm3168a-i2c.c
@@ -38,8 +38,8 @@ static const struct i2c_device_id pcm3168a_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, pcm3168a_i2c_id);
 
 static const struct acpi_device_id pcm3168a_acpi_match[] = {
-	{ "PCM3168A" },
-	{ "104C3168" },
+	{ .id = "PCM3168A" },
+	{ .id = "104C3168" },
 	{}
 };
 MODULE_DEVICE_TABLE(acpi, pcm3168a_acpi_match);
diff --git a/sound/soc/codecs/pcm3168a-spi.c b/sound/soc/codecs/pcm3168a-spi.c
index 0871338eacba..94eb57ff5caa 100644
--- a/sound/soc/codecs/pcm3168a-spi.c
+++ b/sound/soc/codecs/pcm3168a-spi.c
@@ -32,7 +32,7 @@ static void pcm3168a_spi_remove(struct spi_device *spi)
 }
 
 static const struct spi_device_id pcm3168a_spi_id[] = {
-	{ "pcm3168a", },
+	{ .name = "pcm3168a" },
 	{ },
 };
 MODULE_DEVICE_TABLE(spi, pcm3168a_spi_id);
diff --git a/sound/soc/codecs/pcm512x-spi.c b/sound/soc/codecs/pcm512x-spi.c
index 92f7f78a4e20..41407067dc0e 100644
--- a/sound/soc/codecs/pcm512x-spi.c
+++ b/sound/soc/codecs/pcm512x-spi.c
@@ -32,11 +32,11 @@ static void pcm512x_spi_remove(struct spi_device *spi)
 }
 
 static const struct spi_device_id pcm512x_spi_id[] = {
-	{ "pcm5121", },
-	{ "pcm5122", },
-	{ "pcm5141", },
-	{ "pcm5142", },
-	{ "pcm5242", },
+	{ .name = "pcm5121" },
+	{ .name = "pcm5122" },
+	{ .name = "pcm5141" },
+	{ .name = "pcm5142" },
+	{ .name = "pcm5242" },
 	{ },
 };
 MODULE_DEVICE_TABLE(spi, pcm512x_spi_id);
diff --git a/sound/soc/codecs/rt1011.c b/sound/soc/codecs/rt1011.c
index a46c6bc3019b..752b3b908f9b 100644
--- a/sound/soc/codecs/rt1011.c
+++ b/sound/soc/codecs/rt1011.c
@@ -2216,7 +2216,7 @@ MODULE_DEVICE_TABLE(of, rt1011_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt1011_acpi_match[] = {
-	{ "10EC1011" },
+	{ .id = "10EC1011" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt1011_acpi_match);
diff --git a/sound/soc/codecs/rt1015.c b/sound/soc/codecs/rt1015.c
index 8de8c6eb8b0e..dbfbb9e0e84e 100644
--- a/sound/soc/codecs/rt1015.c
+++ b/sound/soc/codecs/rt1015.c
@@ -1168,7 +1168,7 @@ MODULE_DEVICE_TABLE(of, rt1015_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt1015_acpi_match[] = {
-	{ "10EC1015" },
+	{ .id = "10EC1015" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt1015_acpi_match);
diff --git a/sound/soc/codecs/rt1016.c b/sound/soc/codecs/rt1016.c
index fc92e6f29168..3d1420dba004 100644
--- a/sound/soc/codecs/rt1016.c
+++ b/sound/soc/codecs/rt1016.c
@@ -631,7 +631,7 @@ MODULE_DEVICE_TABLE(of, rt1016_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt1016_acpi_match[] = {
-	{ "10EC1016" },
+	{ .id = "10EC1016" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt1016_acpi_match);
diff --git a/sound/soc/codecs/rt1019.c b/sound/soc/codecs/rt1019.c
index 7dba62d084cd..2fd2149c6f5e 100644
--- a/sound/soc/codecs/rt1019.c
+++ b/sound/soc/codecs/rt1019.c
@@ -563,7 +563,7 @@ MODULE_DEVICE_TABLE(of, rt1019_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt1019_acpi_match[] = {
-	{ "10EC1019" },
+	{ .id = "10EC1019" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt1019_acpi_match);
diff --git a/sound/soc/codecs/rt1305.c b/sound/soc/codecs/rt1305.c
index d219e5442ab9..6e8918663888 100644
--- a/sound/soc/codecs/rt1305.c
+++ b/sound/soc/codecs/rt1305.c
@@ -981,8 +981,8 @@ MODULE_DEVICE_TABLE(of, rt1305_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt1305_acpi_match[] = {
-	{ "10EC1305" },
-	{ "10EC1306" },
+	{ .id = "10EC1305" },
+	{ .id = "10EC1306" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt1305_acpi_match);
diff --git a/sound/soc/codecs/rt1308.c b/sound/soc/codecs/rt1308.c
index dd6665d477d6..8cfb268236f4 100644
--- a/sound/soc/codecs/rt1308.c
+++ b/sound/soc/codecs/rt1308.c
@@ -796,7 +796,7 @@ MODULE_DEVICE_TABLE(of, rt1308_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt1308_acpi_match[] = {
-	{ "10EC1308" },
+	{ .id = "10EC1308" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt1308_acpi_match);
diff --git a/sound/soc/codecs/rt1318.c b/sound/soc/codecs/rt1318.c
index 4f90c5a0ebde..b8914134c657 100644
--- a/sound/soc/codecs/rt1318.c
+++ b/sound/soc/codecs/rt1318.c
@@ -1161,7 +1161,7 @@ MODULE_DEVICE_TABLE(of, rt1318_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt1318_acpi_match[] = {
-	{ "10EC1318" },
+	{ .id = "10EC1318" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt1318_acpi_match);
diff --git a/sound/soc/codecs/rt274.c b/sound/soc/codecs/rt274.c
index 202a3ee822d7..192248d241a4 100644
--- a/sound/soc/codecs/rt274.c
+++ b/sound/soc/codecs/rt274.c
@@ -1115,8 +1115,8 @@ MODULE_DEVICE_TABLE(i2c, rt274_i2c_id);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt274_acpi_match[] = {
-	{ "10EC0274" },
-	{ "INT34C2" },
+	{ .id = "10EC0274" },
+	{ .id = "INT34C2" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt274_acpi_match);
diff --git a/sound/soc/codecs/rt286.c b/sound/soc/codecs/rt286.c
index b6d409e79b10..737c5923ac31 100644
--- a/sound/soc/codecs/rt286.c
+++ b/sound/soc/codecs/rt286.c
@@ -1093,8 +1093,8 @@ MODULE_DEVICE_TABLE(i2c, rt286_i2c_id);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt286_acpi_match[] = {
-	{ "10EC0286" },
-	{ "INT343A" },
+	{ .id = "10EC0286" },
+	{ .id = "INT343A" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt286_acpi_match);
diff --git a/sound/soc/codecs/rt298.c b/sound/soc/codecs/rt298.c
index a879bb15c171..9dc90afc892c 100644
--- a/sound/soc/codecs/rt298.c
+++ b/sound/soc/codecs/rt298.c
@@ -1153,8 +1153,8 @@ MODULE_DEVICE_TABLE(i2c, rt298_i2c_id);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt298_acpi_match[] = {
-	{ "10EC0298" },
-	{ "INT343A" },
+	{ .id = "10EC0298" },
+	{ .id = "INT343A" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt298_acpi_match);
diff --git a/sound/soc/codecs/rt5514.c b/sound/soc/codecs/rt5514.c
index 90ac9a81ce03..cb2833c4e97d 100644
--- a/sound/soc/codecs/rt5514.c
+++ b/sound/soc/codecs/rt5514.c
@@ -1221,7 +1221,7 @@ MODULE_DEVICE_TABLE(of, rt5514_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt5514_acpi_match[] = {
-	{ "10EC5514" },
+	{ .id = "10EC5514" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5514_acpi_match);
diff --git a/sound/soc/codecs/rt5640.c b/sound/soc/codecs/rt5640.c
index 77d63bb18ae8..a95ba6471e96 100644
--- a/sound/soc/codecs/rt5640.c
+++ b/sound/soc/codecs/rt5640.c
@@ -3015,11 +3015,11 @@ MODULE_DEVICE_TABLE(of, rt5640_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt5640_acpi_match[] = {
-	{ "10EC3276" },
-	{ "10EC5640" },
-	{ "10EC5642" },
-	{ "INT33CA" },
-	{ "INTCCFFD" },
+	{ .id = "10EC3276" },
+	{ .id = "10EC5640" },
+	{ .id = "10EC5642" },
+	{ .id = "INT33CA" },
+	{ .id = "INTCCFFD" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5640_acpi_match);
diff --git a/sound/soc/codecs/rt5645.c b/sound/soc/codecs/rt5645.c
index 4d6b0bf7f875..bb27067f6015 100644
--- a/sound/soc/codecs/rt5645.c
+++ b/sound/soc/codecs/rt5645.c
@@ -3712,11 +3712,11 @@ MODULE_DEVICE_TABLE(of, rt5645_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt5645_acpi_match[] = {
-	{ "10EC3270" },
-	{ "10EC5640" },
-	{ "10EC5645" },
-	{ "10EC5648" },
-	{ "10EC5650" },
+	{ .id = "10EC3270" },
+	{ .id = "10EC5640" },
+	{ .id = "10EC5645" },
+	{ .id = "10EC5648" },
+	{ .id = "10EC5650" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5645_acpi_match);
diff --git a/sound/soc/codecs/rt5651.c b/sound/soc/codecs/rt5651.c
index 9983d81806cb..afa27f3df6ea 100644
--- a/sound/soc/codecs/rt5651.c
+++ b/sound/soc/codecs/rt5651.c
@@ -2207,8 +2207,8 @@ MODULE_DEVICE_TABLE(of, rt5651_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt5651_acpi_match[] = {
-	{ "10EC5640" },
-	{ "10EC5651" },
+	{ .id = "10EC5640" },
+	{ .id = "10EC5651" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5651_acpi_match);
diff --git a/sound/soc/codecs/rt5659.c b/sound/soc/codecs/rt5659.c
index a1da6d30ea11..222ae5ad4fd4 100644
--- a/sound/soc/codecs/rt5659.c
+++ b/sound/soc/codecs/rt5659.c
@@ -4386,8 +4386,8 @@ MODULE_DEVICE_TABLE(of, rt5659_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt5659_acpi_match[] = {
-	{ "10EC5658" },
-	{ "10EC5659" },
+	{ .id = "10EC5658" },
+	{ .id = "10EC5659" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5659_acpi_match);
diff --git a/sound/soc/codecs/rt5660.c b/sound/soc/codecs/rt5660.c
index bbc7a4580fc1..ab33087e3ab2 100644
--- a/sound/soc/codecs/rt5660.c
+++ b/sound/soc/codecs/rt5660.c
@@ -1248,8 +1248,8 @@ MODULE_DEVICE_TABLE(of, rt5660_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt5660_acpi_match[] = {
-	{ "10EC3277" },
-	{ "10EC5660" },
+	{ .id = "10EC3277" },
+	{ .id = "10EC5660" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5660_acpi_match);
diff --git a/sound/soc/codecs/rt5663.c b/sound/soc/codecs/rt5663.c
index 5e95ab266659..837d0e99e10a 100644
--- a/sound/soc/codecs/rt5663.c
+++ b/sound/soc/codecs/rt5663.c
@@ -3343,7 +3343,7 @@ MODULE_DEVICE_TABLE(of, rt5663_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt5663_acpi_match[] = {
-	{ "10EC5663" },
+	{ .id = "10EC5663" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5663_acpi_match);
diff --git a/sound/soc/codecs/rt5665.c b/sound/soc/codecs/rt5665.c
index 27744497033a..69703c49fb81 100644
--- a/sound/soc/codecs/rt5665.c
+++ b/sound/soc/codecs/rt5665.c
@@ -4858,8 +4858,8 @@ MODULE_DEVICE_TABLE(of, rt5665_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt5665_acpi_match[] = {
-	{ "10EC5665" },
-	{ "10EC5666" },
+	{ .id = "10EC5665" },
+	{ .id = "10EC5666" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5665_acpi_match);
diff --git a/sound/soc/codecs/rt5668.c b/sound/soc/codecs/rt5668.c
index ad6b1268e08d..95997dda0df6 100644
--- a/sound/soc/codecs/rt5668.c
+++ b/sound/soc/codecs/rt5668.c
@@ -2621,7 +2621,7 @@ MODULE_DEVICE_TABLE(of, rt5668_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt5668_acpi_match[] = {
-	{ "10EC5668" },
+	{ .id = "10EC5668" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5668_acpi_match);
diff --git a/sound/soc/codecs/rt5670.c b/sound/soc/codecs/rt5670.c
index 98fb43f04a3f..5b8805965b9d 100644
--- a/sound/soc/codecs/rt5670.c
+++ b/sound/soc/codecs/rt5670.c
@@ -2895,9 +2895,9 @@ MODULE_DEVICE_TABLE(i2c, rt5670_i2c_id);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt5670_acpi_match[] = {
-	{ "10EC5640" }, /* quirk */
-	{ "10EC5670" },
-	{ "10EC5672" },
+	{ .id = "10EC5640" }, /* quirk */
+	{ .id = "10EC5670" },
+	{ .id = "10EC5672" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5670_acpi_match);
diff --git a/sound/soc/codecs/rt5677-spi.c b/sound/soc/codecs/rt5677-spi.c
index c05a1977c400..4b7e159f0778 100644
--- a/sound/soc/codecs/rt5677-spi.c
+++ b/sound/soc/codecs/rt5677-spi.c
@@ -628,8 +628,8 @@ static int rt5677_spi_probe(struct spi_device *spi)
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt5677_spi_acpi_id[] = {
-	{ "10EC5677" },
-	{ "RT5677AA" },
+	{ .id = "10EC5677" },
+	{ .id = "RT5677AA" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5677_spi_acpi_id);
diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index ea653cbbb650..11a635854041 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -5237,8 +5237,8 @@ static const struct of_device_id rt5677_of_match[] = {
 MODULE_DEVICE_TABLE(of, rt5677_of_match);
 
 static const struct acpi_device_id rt5677_acpi_match[] = {
-	{ "10EC5677", RT5677 },
-	{ "RT5677CE", RT5677 },
+	{ .id = "10EC5677", .driver_data = RT5677 },
+	{ .id = "RT5677CE", .driver_data = RT5677 },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5677_acpi_match);
diff --git a/sound/soc/codecs/rt5682-i2c.c b/sound/soc/codecs/rt5682-i2c.c
index db820cd9acba..7a31b64a498c 100644
--- a/sound/soc/codecs/rt5682-i2c.c
+++ b/sound/soc/codecs/rt5682-i2c.c
@@ -317,7 +317,7 @@ static const struct of_device_id rt5682_of_match[] = {
 MODULE_DEVICE_TABLE(of, rt5682_of_match);
 
 static const struct acpi_device_id rt5682_acpi_match[] = {
-	{ "10EC5682" },
+	{ .id = "10EC5682" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5682_acpi_match);
diff --git a/sound/soc/codecs/tas2781-i2c.c b/sound/soc/codecs/tas2781-i2c.c
index 6b657815c5b1..89cb43b6dd3a 100644
--- a/sound/soc/codecs/tas2781-i2c.c
+++ b/sound/soc/codecs/tas2781-i2c.c
@@ -2500,27 +2500,27 @@ static void tasdevice_i2c_remove(struct i2c_client *client)
 }
 
 static const struct acpi_device_id tasdevice_acpi_match[] = {
-	{ "TXNW2020", (kernel_ulong_t)&tasdevice_id[TAS2020] },
-	{ "TXNW2118", (kernel_ulong_t)&tasdevice_id[TAS2118] },
-	{ "TXNW2120", (kernel_ulong_t)&tasdevice_id[TAS2120] },
-	{ "TXNW2320", (kernel_ulong_t)&tasdevice_id[TAS2320] },
-	{ "TXNW2563", (kernel_ulong_t)&tasdevice_id[TAS2563] },
-	{ "TXNW2568", (kernel_ulong_t)&tasdevice_id[TAS2568] },
-	{ "TXNW2570", (kernel_ulong_t)&tasdevice_id[TAS2570] },
-	{ "TXNW2572", (kernel_ulong_t)&tasdevice_id[TAS2572] },
-	{ "TXNW2573", (kernel_ulong_t)&tasdevice_id[TAS2573] },
-	{ "TXNW2574", (kernel_ulong_t)&tasdevice_id[TAS2574] },
-	{ "TXNW2781", (kernel_ulong_t)&tasdevice_id[TAS2781] },
-	{ "TXNW5802", (kernel_ulong_t)&tasdevice_id[TAS5802] },
-	{ "TXNW806M", (kernel_ulong_t)&tasdevice_id[TAS5806M] },
-	{ "TXNW806D", (kernel_ulong_t)&tasdevice_id[TAS5806MD] },
-	{ "TXNW5815", (kernel_ulong_t)&tasdevice_id[TAS5815] },
-	{ "TXNW5822", (kernel_ulong_t)&tasdevice_id[TAS5822] },
-	{ "TXNW5825", (kernel_ulong_t)&tasdevice_id[TAS5825] },
-	{ "TXNW5827", (kernel_ulong_t)&tasdevice_id[TAS5827] },
-	{ "TXNW5828", (kernel_ulong_t)&tasdevice_id[TAS5828] },
-	{ "TXNW5830", (kernel_ulong_t)&tasdevice_id[TAS5830] },
-	{ "TXNW5832", (kernel_ulong_t)&tasdevice_id[TAS5832] },
+	{ .id = "TXNW2020", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS2020] },
+	{ .id = "TXNW2118", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS2118] },
+	{ .id = "TXNW2120", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS2120] },
+	{ .id = "TXNW2320", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS2320] },
+	{ .id = "TXNW2563", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS2563] },
+	{ .id = "TXNW2568", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS2568] },
+	{ .id = "TXNW2570", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS2570] },
+	{ .id = "TXNW2572", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS2572] },
+	{ .id = "TXNW2573", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS2573] },
+	{ .id = "TXNW2574", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS2574] },
+	{ .id = "TXNW2781", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS2781] },
+	{ .id = "TXNW5802", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS5802] },
+	{ .id = "TXNW806M", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS5806M] },
+	{ .id = "TXNW806D", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS5806MD] },
+	{ .id = "TXNW5815", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS5815] },
+	{ .id = "TXNW5822", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS5822] },
+	{ .id = "TXNW5825", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS5825] },
+	{ .id = "TXNW5827", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS5827] },
+	{ .id = "TXNW5828", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS5828] },
+	{ .id = "TXNW5830", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS5830] },
+	{ .id = "TXNW5832", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS5832] },
 	{},
 };
 
diff --git a/sound/soc/codecs/tas675x.c b/sound/soc/codecs/tas675x.c
index e8bceecb0386..038ca3ddb24f 100644
--- a/sound/soc/codecs/tas675x.c
+++ b/sound/soc/codecs/tas675x.c
@@ -2165,7 +2165,7 @@ static const struct of_device_id tas675x_of_match[] = {
 MODULE_DEVICE_TABLE(of, tas675x_of_match);
 
 static const struct i2c_device_id tas675x_i2c_id[] = {
-	{ "tas67524",  TAS67524 },
+	{ .name = "tas67524", .driver_data = TAS67524 },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, tas675x_i2c_id);
diff --git a/sound/soc/codecs/tlv320aic32x4-spi.c b/sound/soc/codecs/tlv320aic32x4-spi.c
index cb615b2e4f02..c44bca03a12b 100644
--- a/sound/soc/codecs/tlv320aic32x4-spi.c
+++ b/sound/soc/codecs/tlv320aic32x4-spi.c
@@ -45,8 +45,8 @@ static void aic32x4_spi_remove(struct spi_device *spi)
 }
 
 static const struct spi_device_id aic32x4_spi_id[] = {
-	{ "tlv320aic32x4", (kernel_ulong_t)AIC32X4_TYPE_AIC32X4 },
-	{ "tlv320aic32x6", (kernel_ulong_t)AIC32X4_TYPE_AIC32X6 },
+	{ .name = "tlv320aic32x4", .driver_data = (kernel_ulong_t)AIC32X4_TYPE_AIC32X4 },
+	{ .name = "tlv320aic32x6", .driver_data = (kernel_ulong_t)AIC32X4_TYPE_AIC32X6 },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(spi, aic32x4_spi_id);
diff --git a/sound/soc/codecs/tlv320aic3x-spi.c b/sound/soc/codecs/tlv320aic3x-spi.c
index f8c1c16eaa0e..44c762d75a3a 100644
--- a/sound/soc/codecs/tlv320aic3x-spi.c
+++ b/sound/soc/codecs/tlv320aic3x-spi.c
@@ -41,11 +41,11 @@ static void aic3x_spi_remove(struct spi_device *spi)
 }
 
 static const struct spi_device_id aic3x_spi_id[] = {
-	{ "tlv320aic3x", AIC3X_MODEL_3X },
-	{ "tlv320aic33", AIC3X_MODEL_33 },
-	{ "tlv320aic3007", AIC3X_MODEL_3007 },
-	{ "tlv320aic3104", AIC3X_MODEL_3104 },
-	{ "tlv320aic3106", AIC3X_MODEL_3106 },
+	{ .name = "tlv320aic3x", .driver_data = AIC3X_MODEL_3X },
+	{ .name = "tlv320aic33", .driver_data = AIC3X_MODEL_33 },
+	{ .name = "tlv320aic3007", .driver_data = AIC3X_MODEL_3007 },
+	{ .name = "tlv320aic3104", .driver_data = AIC3X_MODEL_3104 },
+	{ .name = "tlv320aic3106", .driver_data = AIC3X_MODEL_3106 },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, aic3x_spi_id);
diff --git a/sound/soc/intel/atom/sst/sst_acpi.c b/sound/soc/intel/atom/sst/sst_acpi.c
index de1ad168008b..f683c08233e6 100644
--- a/sound/soc/intel/atom/sst/sst_acpi.c
+++ b/sound/soc/intel/atom/sst/sst_acpi.c
@@ -402,9 +402,9 @@ static void sst_acpi_remove(struct platform_device *pdev)
 }
 
 static const struct acpi_device_id sst_acpi_ids[] = {
-	{ "LPE0F28", (unsigned long)&snd_soc_acpi_intel_baytrail_machines},
-	{ "80860F28", (unsigned long)&snd_soc_acpi_intel_baytrail_machines},
-	{ "808622A8", (unsigned long)&snd_soc_acpi_intel_cherrytrail_machines},
+	{ .id = "LPE0F28", .driver_data = (unsigned long)&snd_soc_acpi_intel_baytrail_machines },
+	{ .id = "80860F28", .driver_data = (unsigned long)&snd_soc_acpi_intel_baytrail_machines },
+	{ .id = "808622A8", .driver_data = (unsigned long)&snd_soc_acpi_intel_cherrytrail_machines },
 	{ },
 };
 
diff --git a/sound/soc/intel/catpt/device.c b/sound/soc/intel/catpt/device.c
index a78ae2294052..61e7598f435e 100644
--- a/sound/soc/intel/catpt/device.c
+++ b/sound/soc/intel/catpt/device.c
@@ -353,8 +353,8 @@ static struct catpt_spec wpt_desc = {
 };
 
 static const struct acpi_device_id catpt_ids[] = {
-	{ "INT33C8", (unsigned long)&lpt_desc },
-	{ "INT3438", (unsigned long)&wpt_desc },
+	{ .id = "INT33C8", .driver_data = (unsigned long)&lpt_desc },
+	{ .id = "INT3438", .driver_data = (unsigned long)&wpt_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, catpt_ids);
diff --git a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
index 5b57c6bae878..fc85481b7721 100644
--- a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
+++ b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
@@ -591,7 +591,7 @@ static void mt8901_card_remove(struct platform_device *pdev)
 }
 
 static const struct platform_device_id mc_id_table[] = {
-	{ "mtk_sdw_mc", },
+	{ .name = "mtk_sdw_mc" },
 	{}
 };
 MODULE_DEVICE_TABLE(platform, mc_id_table);
diff --git a/sound/soc/sof/intel/bdw.c b/sound/soc/sof/intel/bdw.c
index 9534d18be97d..5f2748f6097f 100644
--- a/sound/soc/sof/intel/bdw.c
+++ b/sound/soc/sof/intel/bdw.c
@@ -649,7 +649,7 @@ static const struct sof_dev_desc sof_acpi_broadwell_desc = {
 };
 
 static const struct acpi_device_id sof_broadwell_match[] = {
-	{ "INT3438", (unsigned long)&sof_acpi_broadwell_desc },
+	{ .id = "INT3438", .driver_data = (unsigned long)&sof_acpi_broadwell_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, sof_broadwell_match);
diff --git a/sound/soc/sof/intel/byt.c b/sound/soc/sof/intel/byt.c
index 18208f77b84d..a8dc2683900f 100644
--- a/sound/soc/sof/intel/byt.c
+++ b/sound/soc/sof/intel/byt.c
@@ -431,8 +431,8 @@ static const struct sof_dev_desc sof_acpi_cherrytrail_desc = {
 };
 
 static const struct acpi_device_id sof_baytrail_match[] = {
-	{ "80860F28", (unsigned long)&sof_acpi_baytrail_desc },
-	{ "808622A8", (unsigned long)&sof_acpi_cherrytrail_desc },
+	{ .id = "80860F28", .driver_data = (unsigned long)&sof_acpi_baytrail_desc },
+	{ .id = "808622A8", .driver_data = (unsigned long)&sof_acpi_cherrytrail_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, sof_baytrail_match);
-- 
2.56.0.rc1

