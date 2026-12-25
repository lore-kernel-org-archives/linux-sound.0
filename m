Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161443;
	b=CNGgX+SSlqkYc7CvseT6ajMjnaWwUkb3BQ0IJ8zm+srVsVGW7aMNdGPDsUYJnIQBYnSM
	 c88s/u81Nl9Vbf4giX7J3lTJxAcZ8Nb0bhOKwDXnMYpJn7xxc7oQoQ5uLiold8zZ/+kDN
	 JN8WPZcckd0PpPZ1OB44WBP+1rGCwncyYCE9p/8d2cLMJNaEu1mBNNl4Y7MBeALxfbcgH
	 oPKKfyHlrelk6TmeANpoWwZhi+2brnQRx3Kw2ze+ZXuZNaC6bNEu3MuJpFl0a6qOQVlZP
	 C8tRmsPpOa2YyYAw1jbbpvr8ukp2jCk7SNdEJNC2P8/kXzSgmxvqdH/4Jj38dYGEv1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
	b=c5OB52KfF25z19hWtlMia/otCRoOTs79lHEv0S1tdD6xeJ33rofIkmaK00N6LWnBgFcG
	 KfkflX0T0K6FLNvigc63Bh9bGbrR6q/SaBqI73g+bWXUExg7vIcKJ8rwI72QtTGK1IOpT
	 AEvYN5n2GBeiTzMdmUOAWLWx2LGQXYil5foYxBJC/SXoh03CymHOrxP1xE+KIHwNdEkuM
	 mDmJOBMP5y687mSFDhQzc4xoFY7FDeWEkotoOQ4PBfyFtNDtziBuNKtGWnqLsL1tbgLnC
	 im7coKHuKhDagH5/Rk4XZF7VXtMsjhdpn0EOtKon5AMRZK7+oQNQS8MC2X65xgMr4CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XwqByUCx;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD12606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 01:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XwqByUCx
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so2061879f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 17:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161441; x=1798766241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=XwqByUCxgwTgpHOIDFEdNxOhD2r1kHF/Xv7CbhLBI7I9npFnmUSFG1fXi+1QLMF8TO
         sAoqVagvPwek1C5xzvNPFa7Kj+yW14qsPkWeChR2nR9mfKSjzg0uS837CGjH5QdHroB2
         DiC01BoIX+IjOaS5/1PnAG1q7+Cu/bvOdd9Ly1bznSVoZXVt4krNxU/oYryIPsKP3dKn
         FPODswNRFNqQtDS/RH1mN2MbxFypHQ7UvDkO9TSALfH0Jm0yenc+U5AG1sGAeIGxsCaM
         elnMLZKMWcgPFtAtZ2IiY17srffSxS8+wabC+tiT8CeGQljgB3DkFvR01o4XhZB0LzwT
         A0pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161441; x=1798766241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=r+kFUIH0jL+UhR4mfiOJNsi0SneI/avn+542+zV/spOUlUT8piA1uanj/DIzKpU9Lz
         SNHWe1U2Wu3Qn9TsgrxUX8Hcg5GmAdw5S9rD9EEjIfePsnJE+6o9/zKCtjP2skysM23N
         DTio8seVmkE8hyg+y4/atLUyBbZp+FQC9+7Xld61cygQ8n/YRYewBAFXa3SjS3jVkohp
         uviRN/GFBq41mSufnKKUBvGpfIsLjfpzOck7Ygea39W7e4r0r0H/6b6MsKq+U7L+oMyj
         Z/aod5iVwX8gBzrJQK9QBT9lOCfTaDOLCSv9Dgnu9m8fGcIi1bFAhsOgHwVWK6iBCbcs
         d9sQ==
X-Forwarded-Encrypted: i=1; AL+hErHEjJemRuOW/9afhuAOphIwqrXvhIQ4cUpOYf9yi/cPgaIvNxHIHN5oVmv55BEqx/LJs2F/sprkf1FkvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxZlE/zPwRKuLzw3Jfu9OGI13xCYljm/T3QSesiA2n/9mqKqe8
	D40QDKrqOxxQ5XI26qmX6DJmCqGNnbMnJIvBthJqdRONcqD/V6eCEw6a
X-Gm-Gg: AZFdTZdLXk107N+vg8pu+ZtpTDmUzlptUJnjS/nB9OjPDMpcnLTHhBoUWWQgYkLFufs
	zAwEBQ4Cad33jOafKslnHqwkyU+YzpF3pSeUzDNEG3nWYOk6EhPBFntYd5huyQHlPnaWBQ2PH23
	JqOgSj+c9fSmkrtmAbWPwsu8z6sjLdBLZ4GiEGCcI66pw9T1XgeSCqodokAz52OZHvbzKVK4L0X
	yJHc7z/g5Qda2BjrFZgkAkMvLiRf7eR1a+2U1qgoGzjrBbCmh1V1pR2NnZmLUmN+9m40CGZVqZT
	daWe0mLs7lBARzlEMtlUouo01p6ZKCOBSKy3rku2bQJcZXBFHGaoznSUHYgzSj/k7qiyWGRr19x
	dtXEs1PymkB91Hwed0JP8uvwCPzgfwkabpj4tRq2KvmcHBEmaR7KFJOtox4p1fAxvjQ+yG6POvI
	8gyMeE/tzl6xf2fZmmNnSKHTu0Q+ShTtgfgWtYTad+bMOgEYTjCk5+01N91F6uwOEakz6OPrZTJ
	ZsJv7ehrsJGnrjNhQfeqlrf76rPUkqVfV1HwVNo2ZpfrFdYTpOBYHS1A/Up575aukFLzRfGXihm
	n/SXs4xhj7zFitiuyNktLUnmLcAo0HZOm32sLSIcBomkzwURg5L/oWc09MFgISQXEQsf1VbaAHQ
	MU+pVPiyBQDjQX0/xNVl3vsIsQ0d0Yyjb598=
X-Received: by 2002:a05:6000:26d2:b0:4f1:4b09:431f with SMTP id ffacd0b85a97d-4f14b094542mr9089256f8f.18.1798161441257;
        Thu, 24 Dec 2026 17:17:21 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm9005009f8f.2.2026.12.24.17.17.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:17:20 -0800 (PST)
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
Subject: [PATCH v7 06/10] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Fri, 25 Dec 2026 02:16:55 +0100
Message-ID: <20261225011659.702203-7-mauriziocasciano7@gmail.com>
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
