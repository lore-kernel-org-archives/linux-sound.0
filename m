Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244050;
	b=nfz/iUtm0iGgl1XOdxSsE+EUx/r6tRENZjrB+prpN9fWg3xdw6CGtttbRcuB07cUTHb+
	 Cm8T4HI8hJeBgR9sqEymcPuz/DzobLXCuSLmUHeuwkV3t3b1RbSwekKgdGBhhrapUNDP4
	 t8/XyUbiqQtZ9IqfjzJSvxkR7SDJecgoKKjqzb/Y641i5Gch9GZb12t1s/8XLkEsPGptw
	 QQJ8/1ZOCMzCzKTE0rqXIBH/x3TD0MEtUJ8yzw0HqbSk+hj2p5iSnWwS4aRpDrz7+O4V8
	 tj3UmrXf66VWZMmwRzuYhoRwrsKFWh4uKSoW3QScXZs6Tq86gyLWNPChJYSmddvt3zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
	b=CO1k8L0F2VDYEGgzLAQBp0mGE8lEHjHEcYA/AP6Cdym4NIQN1hGaGSCC16URozRL3FGZ
	 yW4V+Eszz11cuTwbNZBx1Q9w1bSCMQcOv4XGI5p0kZP04HxKKbfJeUv7nagyyWDOGMZiG
	 ZYpTVpdRYvfdFmm2FzyFr5yJ+5maFHZ434EsyW5HXR+rpv4O0zsPFh+s6SuxEHO/eU/sQ
	 X5QoQLlGVdbvmaRBm1GLlSWiTxE9QMo/egaj5P4T5kF2+cYdOapIDZ0UNXxTes3uAdMUs
	 fwnevZJc5HE5vqOWgDEFel5U08GWVatJW5aNHXoYH7r7G6OlW9JZ6JZ+NxIL2VrnuZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mzrp/hvu";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB9A606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 00:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzrp/hvu
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3354304f8f.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 16:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244049; x=1798848849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=mzrp/hvukwG9XYvGFHXjMWdf7fRe+i8RakFzRHSiLGGyJvNNQK7lq3425S9TaHEJYW
         EEM50Q5O6kpB1u7FCiU3Whc1Ipf3FLojDdqAImrnHLmsfQxaBOxODBzm/6RjZFRJiFaN
         40ZNDYY+jwSxGsDVGVxUBt1WQr6JTY1wJxLUW/cvDE1CsZp9LOaF+5sBzoZMzSvl4TBz
         R4rcrjEnlThdQWzPLJAZ5gdubAuYXPA2FKP+EGX8MNUUSui8i3aT3HV5Vxvoq+E3DNsA
         3KbrNblfua2hO1gFvc1s/BeNd2UcBKjFDTy/cjKSFncmNaD3mtZQtQMPsN50Jy+GcLI1
         +DLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244049; x=1798848849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=HE0rUoQEo2vcejgV8ekpD7uCeybBgvrQ46i2LEUw3qb7yHQqHfvEr58LGd4cOgfNiM
         cLbPwv7NqF457aMS4O1SyPEakrTknB6jIpt3NmEPM2Gc4GeWMyCATp5zc0A2904z7oQ8
         d23bCbbFNlsCWFFYyp5vDzGczeNPoWgcy2TK+LO+KZkcUKNZe4UCYLWYZXk9OY6xP0C8
         rebBVfpzM41XRvqn30M9WxVcpQTdt8elawV+mvbAzjcGNrgvsAg46VAF4KL+eZJoDcqW
         6gLI/gEBac4kU6m3HBpFguWPcB+gM1mWVdOnOEq78vjm4G/X/1wdogpmLVo0B/Za2nqI
         c8lQ==
X-Forwarded-Encrypted: i=1; AL+hErHjsSZxqFgBrZofO7iTkl+CdX0rvtyMaZXFTKox7zbZkekjiksuiqKBn/93zDpNuZIJx2OZLgygAGaejw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQABbM3/LhWb0o7chNPnrzi6uUvfTqbqdGkCkc5yrkjOy/YyGf
	TMr4RqvRuBgo2YwJOLeACHqHZiOOkW9p/or0kCPhdiiiuGIe+VFx8ZDk
X-Gm-Gg: AZFdTZfe/0zBpLnX2AvyqbGuQGm4Njns/yf1sP6d3KDVqjpsTbG/MdsJZ+Xsfh8LmBM
	j3j0M6KD/Yv4cGbcozRS99MiFWG3FE4sClQgTtm56qDr9s69BZGFw3bVq2ZWIonQ4ETyXkJGyGS
	sfI/6KTiTs6xPhBq3Bwr7ODXtm8ZvzVLV28SweQa0/t0CgguaJ3ihxpaxzTRfkqWcTykAXPp5u8
	3kRqG1MnGdNV0LP/yPRomb+3O3VK0nH7BKEL+TDHunHmPcfzr9ilD40+nVUxE4+ZLFOrmAolzMc
	nc9Da2YZOAmiZ/4MvJ1mdlHpzUsspnHh7o2isopJ+1G2azrpVL78mO5sHyhlCaeErFnz8EMB0m/
	D8C2KXDNF5CBIhueQ+5Dmt+phnmDn4VTU6FVO9Evv6Ufq5zjD26wbV2pd+oMuCUdNq6JwNsX9ho
	PPgcbmSSmdXur8ejYn/wS9Weqklczo6fAkPxj3JL+Rmo5EaiZyyKLnU37t8Iaxphw3ghwXktuEt
	xViUS2LM7+650mI1M4zdjHuZ01/aWvd099s8YcIMrRxQCXpt1hdYpkfck6VHrmPI/cIOAtMf0I1
	+QJe/AoHF5Yr+vmKNsnpw80Nzc9z9nQL/hACuGfVUeL6NwgufT+rmHKiCWEyHVnhzJmIFR1ntxV
	Ibz2MwxAOaT9zOc7JXRf88L4utS5PB0GsyWA=
X-Received: by 2002:a05:6000:2285:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4effe8c38e0mr20285555f8f.11.1798244048645;
        Fri, 25 Dec 2026 16:14:08 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:d183:fc11:6285:4ac7:4685])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm41887584f8f.58.2026.12.25.16.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:14:07 -0800 (PST)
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
Subject: [PATCH v13 06/10] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 01:13:37 +0100
Message-ID: <20261226001341.211005-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
References: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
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

The GPIO callbacks rely on the volatile GPIO_CTRL2 register to
read the pin direction and output level. A failed transfer can
currently look like a successful read, so a consumer can inherit
an incorrect state or a subsequent write can modify other pins.

Check both DSP data words before assembling the result. Return
errors from direct access, private register selection and data
transfers. Also propagate reads on the physical map outside DSP
mode, as the write path already does.

Sashiko identified the DSP path. OpenAI Codex assisted with the
implementation, fault tests and commit message.

Fixes: af48f1d08a54 ("ASoC: rt5677: Support DSP function for VAD application")
Fixes: 19ba484d7b15 ("ASoC: rt5677: Use specific r/w function for DSP mode")
Fixes: 6fe17da00ba7 ("ASoC: rt5677: Fix the issue that the regmap_range "rt5677_ranges" cannot be accessed")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 64 ++++++++++++++++++++-------------------
 1 file changed, 33 insertions(+), 31 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 847d2f4c23a82..4f13f401f506e 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -644,8 +644,14 @@ static int rt5677_dsp_mode_i2c_read_addr(
 		return ret;
 	}
 
-	regmap_read(rt5677->regmap_physical, RT5677_DSP_I2C_DATA_MSB, &msb);
-	regmap_read(rt5677->regmap_physical, RT5677_DSP_I2C_DATA_LSB, &lsb);
+	ret = regmap_read(rt5677->regmap_physical, RT5677_DSP_I2C_DATA_MSB, &msb);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(rt5677->regmap_physical, RT5677_DSP_I2C_DATA_LSB, &lsb);
+	if (ret)
+		return ret;
+
 	*value = (msb << 16) | lsb;
 
 	return ret;
@@ -682,7 +688,8 @@ static int rt5677_dsp_mode_i2c_read(
 	int ret = rt5677_dsp_mode_i2c_read_addr(rt5677, 0x18020000 + reg * 2,
 		value);
 
-	*value &= 0xffff;
+	if (!ret)
+		*value &= 0xffff;
 
 	return ret;
 }
@@ -5002,45 +5009,40 @@ static int rt5677_read(void *context, unsigned int reg, unsigned int *val)
 {
 	struct i2c_client *client = context;
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(client);
+	int ret;
 
-	if (rt5677->is_dsp_mode) {
-		if (reg > 0xff) {
-			scoped_guard(mutex, &rt5677->dsp_pri_lock) {
-				rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_INDEX,
-							  reg & 0xff);
-				rt5677_dsp_mode_i2c_read(rt5677, RT5677_PRIV_DATA, val);
-			}
-		} else {
-			rt5677_dsp_mode_i2c_read(rt5677, reg, val);
-		}
-	} else {
-		regmap_read(rt5677->regmap_physical, reg, val);
-	}
+	if (!rt5677->is_dsp_mode)
+		return regmap_read(rt5677->regmap_physical, reg, val);
 
-	return 0;
+	if (reg <= 0xff)
+		return rt5677_dsp_mode_i2c_read(rt5677, reg, val);
+
+	guard(mutex)(&rt5677->dsp_pri_lock);
+	ret = rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_INDEX, reg & 0xff);
+	if (ret)
+		return ret;
+
+	return rt5677_dsp_mode_i2c_read(rt5677, RT5677_PRIV_DATA, val);
 }
 
 static int rt5677_write(void *context, unsigned int reg, unsigned int val)
 {
 	struct i2c_client *client = context;
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(client);
+	int ret;
 
-	if (rt5677->is_dsp_mode) {
-		if (reg > 0xff) {
-			scoped_guard(mutex, &rt5677->dsp_pri_lock) {
-				rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_INDEX,
-							  reg & 0xff);
-				rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_DATA,
-							  val);
-			}
-		} else {
-			rt5677_dsp_mode_i2c_write(rt5677, reg, val);
-		}
-	} else {
+	if (!rt5677->is_dsp_mode)
 		return regmap_write(rt5677->regmap_physical, reg, val);
-	}
 
-	return 0;
+	if (reg <= 0xff)
+		return rt5677_dsp_mode_i2c_write(rt5677, reg, val);
+
+	guard(mutex)(&rt5677->dsp_pri_lock);
+	ret = rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_INDEX, reg & 0xff);
+	if (ret)
+		return ret;
+
+	return rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_DATA, val);
 }
 
 #define RT5677_STEREO_RATES SNDRV_PCM_RATE_8000_96000
