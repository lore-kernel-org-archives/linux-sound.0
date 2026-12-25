Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166830;
	b=LVc75pRfugEmKF7PDqoNAh8ZBIdbGFvrCpyxBQr5uBaUV2yrPZqWiFj4YZXrPvIKj+Ia
	 JEpNXbb3Tm/aMffH7huC9wve8KuPGvfxmzr14/F+WqcomWd/mU4Y4+r+9lNU1ipePLD3z
	 L9A9JIoO8mpfWgA74xtiuXGFxQzK+QPgvZPk7P416c9YO9aCeR8dcfPbBNgytgx6yPU3q
	 yvHjIb30zzZPQzHEP6lW1tB6cKEsr12JjBgaU//NmmI2hfBaRROFU7OVe6/vSnRJC2kGV
	 A9s97HX6IaK4QS8NmI2CLTKKTTHdoxppAWux9E/Doq4Ko/Y7YI/b4paEXRjck2boS7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
	b=pzcZzPuRRLaaa1U7WoeG+dTYnVuc8gX7aY/+Zl0cJlqS10wqazkzgnkzwCWqGmiSrmog
	 kWt3wOSxoQWmiRPZcmrx181Pz1LOgxxKjP3gq7uRSk4Dl5V2sgpYb11lZ+Nsrn5IACPSF
	 OFI3Rn3ch4yBVBA2YV90OaNHQHkDgOyv0ZRLJp/Cq2wfSPG4ieTqs9E0AnPsA+CWMeSKL
	 Dlcu6R6QDWXT8o5RuIBzetRoTD8S9uW7uRrmorfdtwk7UeBhZK6sn8yukUE4tExdp+Qv9
	 rZ5rn8TbVDQtufmxdkzxP/PVC4sNyQsFAkUNHsNrQg7Pb8uo6SLWxFE61X+2WMmqDQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slE+FodU;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01CA606A320
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 02:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A01CA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slE+FodU
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso2364393f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 18:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166828; x=1798771628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=slE+FodUbvkVlCyRKsx5I2Hy5GkzL1kv6sWElnxNu8y50Pp3FHwq3RGJMMWJ1CvJ9I
         P+wNzNg2mFOtVRuyt9NpEAHQD34dcibU/NHgWW1VPV89qCMHuAqx8ncoxbIA0cGWKNo+
         row8jHEq2TH+o3VGLpYZvgo3cAobqN5zL+bKGJ7f/CxDfvpbUg2aB30sU5iXxiQciWVz
         Fjd/H0ovMXvtmTVPIaG3Dd2geYysnSyh9/mZ7LEEL17ezDQpzYQREpwh6fP66/F55SOd
         RFZNu6+68WV2iZ3NJDzxiDizx8oZORcZy7YIMvg/3t3pPBg6V761lHih1weDtePHKCkd
         hDGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166828; x=1798771628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=jwuiJUoErGNoxaAFDn1zORtUTSsMrYrjoGOxSYBsOqvfsl33dgEAdWmRhPP5pt7Dqm
         XIDyD0SI9oJ8dPO8d8EYm6HO/kyokTGgHAs3csip9z7h8mETmtiwUN0l6mgql6IK9Od5
         +6JllnwVlEiOI6+2t6/FkdYipNlZEQpOS+fONreF45jgJMFBRSJHraV1EGylFimQTpBm
         wcK6XME6gTpZ2xiJvIaIhKFMiOjlKF0DX0zDMWykrXmxHJsUFSacxqpbA+F23+1QxT2k
         1DqQVild3JCtEZzcR4otA5gkMuy6cxIqagJJQAb6QLr9xKAqtFwKwZtRKmtPNlknwNZ2
         c94g==
X-Forwarded-Encrypted: i=1; AL+hErEMPx/lvc13nOU8jvHPSmaylPF0ck3aeh4NewbaYzGu0YpjP7dXgPqayRblIIIVXo9zBMmpcdA0fpuzBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMmhP3TAxhsxDvMhheHHCKitySCZ7j3dlKKyzlfX9G5bn4Fegf
	BjNieYH9w9B23QNOxyIpd/DuC+MkNWfrdaGi/3EWJVhuk7xfsLP868OG
X-Gm-Gg: AZFdTZdjjJFcHSC7r6kX9h703VKbmQLAhi3Z9Iad3TLHvs0ooUXPMTpLkbzXGQPAj6S
	RNpLod3zYORHXGvrvzBdKEobMHV3+dpBXd0t2C9Wd+UVkzqv7+CO4qIbPlNN9hK57sz0fvxmMU5
	vz7SRqHGpg30r1QwLH8Zu7Gn5OcotSt0srINgmHqgyWg6BWI3nCHHgVPLsrRulHhhp1vLjGyfvp
	jxlxSuBZmv0cYp7qeDZfHMKE8dOe1sbl24+wqsEVzaBR+oIy6SEP5vroL1UkXWksx429jNE1lr4
	CGYFgovTzso8OTGFcJ6z4zhDo8uqdUlhEdA23uhL9zWP2ttQ23SHZ7UBwvIULJzTjPYsWlwkMHL
	LAj0H8f6tePusibfbElCjgf04CEENKjFgNWWE7RCt+AieiCuTdwOhDsBsOzsl7/T45gr6+sTgOe
	sVv8CF1lwRxGltztAXh5bn8gWwLH9XFK220WLOncCfc/joQo9c4BNEUPdN5BB2H8P0nb23TyeTE
	d1KmyONqBoOGQRbrtdubaFVlda2eL4A4J0C5KDpaO2s3c5VmhUZQRm4DW2Ie9bCLXQwVOVlP5jd
	aK+puZPRznEk14zojPrvckx/PVK0/0yfzFaRor9JL5BscHPDZkWG/7P1OCij2E6ylEl4ocgXVEC
	wqb2yn5Lg56lLkSHmuLiDTE9oRNTBpi93Gyy/
X-Received: by 2002:a05:6000:220a:b0:4ef:9836:2790 with SMTP id ffacd0b85a97d-4f00deef10amr19173419f8f.35.1798166828023;
        Thu, 24 Dec 2026 18:47:08 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm41488697f8f.56.2026.12.24.18.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:47:07 -0800 (PST)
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
Subject: [PATCH v8 06/10] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Fri, 25 Dec 2026 03:46:37 +0100
Message-ID: <20261225024641.786815-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
References: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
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
