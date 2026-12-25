Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238250;
	b=u6VWjASkZHOGn/cSCKW9n+MkwZNrosqAy0SmNue+RkAKTBq34BYzrzWwoKQuKkuzqZrw
	 Mw+YXgAPpZzb/A/ZJDb5+01e3BwmxE4k4XXvJv7gb6i90ukZmsB1j0lZJgWV47TxcIvLr
	 b+fQkwBLKotkMo+n26MKTMrcWNvB86K6Sted3xDxEaaqXbq4QUNQYAw931TRLj2Pi1qXj
	 FA9M5GUSTLVSdfoYLvYi5JT7awTyTd2vL1Xu391XYIgcBsMz2dkdBg+1MHaa0nhbAoRuf
	 N+SVgHW8Yn9RrEeINqdFtjPqZ0fTm+Emkm9uO5YugDWWUbG2b1F1uQvfpSaPH1sQ6VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
	b=mHlwFf1gAs36L09YwE6ar5XwCtI6S94HhETz1ncnBSnrp45csRrmw+aaRdSQYf9l9E7k
	 1BLO4wIZTn4lydYNYonc+fcnEkmALtoJt5SYzeFyobSVuzIMmuhUmqX3kSpAuepWDD1rd
	 7LRNS+stxjsOnNnZLn0C1A6c9XFNjpGN5VcZqTP7wBLTSQEBAZrbn1dpytsb1yUgQczgl
	 j03mPgmrhJfS7Jv/ZGY3ZQZWWyNA+zCKd9+cMI7DaYGrxCvK6cfrsosICOSik+rrJUJB0
	 g0aCc00+bmG6PI3m8qk6KPXGI2xfKCpHt68PbohUrmpoywuNfM0l6IRwbPOGkAODWsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gG6aD61b;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BD6606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 22:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BD6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gG6aD61b
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so29566985e9.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 14:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238249; x=1798843049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=gG6aD61bSzynGEDOzrc+oiF4MHaZSh8q2LzoWPoDibVFb9yjrjpgqR1jU3xdPbrkfV
         5OJLedV5HqLSLKdjFwmmYPgIOXoWryVZprZ8XN+F8KwkX9hOVnpm/UFVL0E/DyhVRzIW
         zUM75aDKrzSa7YwzJzSOetRt05caZ7iXgtXcqLcbuYTq68fC8UbVqvL485NQDOc4Phc1
         obPFxP65w3QwrKv+banigvehKs1htzxrVoDCSvJfzu92lClWbNEf5vZoiEGLd3J6EACp
         +uis4rcS9cMLitTUlLD7KOJQVkbDTu1q7WNSGuiprGsiVgtgNM1v5Yk2q427HlgUwtLR
         DJMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238249; x=1798843049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=P5uxgPgNZyvbnpI8yWe0dxbkVfVtfuXUGqF61wkAgTxyz9QoYMEbQF/HDYSazq0gKs
         fIPI1eiBCOx44FWyvEzegTEfkFdHYbVXS76jON9PzjEL7w4INt7kZaF5D11mWHPzRyUd
         lZoRuCZ2oaM10+bYUkT7xY5lJ2Bo3wfRJk5P680Mze30m8XnsuZ8kbPM6wZhpsBohnpL
         SXEqsn8BJ/xMrwVddo7MYRjfwWZoqnXHhoK0wM7Z7aGyzuhZxdQghTUiKEDNj9knVzI3
         w/MQEArAZr2rgCD/QhrCYOU7t5yKeV40rsZvOFlu/B4IXf42BhDqAsF1ONn3sVuQzVjU
         /LXw==
X-Forwarded-Encrypted: i=1; AL+hErEzmFEaAYuwcnU2e9YZpB3uDD7daGCHcTjboTqq8ZV4WEbNqwkTCx2sTvBzUJ3s40gC/Mw40MS1Xyd8aQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHwvj/7wpcr4W64qgksUKSQOtt72gQfws/F7iBT1l7FBfLTINFC
	NSEhkwwnze8aT2reIF1IdxP7z2h/I+UknuQ912hSILOoTmmx8q1lr66C
X-Gm-Gg: AZFdTZf8rPnawTdxX17+vi3KAo6L0doh1y7+Hir+iMGWZuewmYIh7dcvuyy0uuTnWFf
	nyOhQYKY4Xtq27IAhP5pmX+WrMqFb8EqTTYvvEfVPwDwNqpww9gC3Js0s+DDDdyIMo+PyCj2tSf
	9WhaOwCiCYpkKOPQeGDWX8EB7WAZuzWoVCeEP3x2MF/D3+edt+G+WX3ee96xmKjFVVl10W6J+Za
	bUwyKZ3xT+uefj+rPMtOcK1rn3q/+YPNbfXYWnhu9uHoQYCqJhjV92uiZdT9BXWq5VUW0u9QRKd
	bOz1+XFc1sa6NXyNdCetazvXkpeii71yA9SPZzcQTTgw42JK1uHuCPLStjbZE1S+dwNaZmn2cOV
	k8NW/KN8p2/kp577atF1KuelxCaELVuzcN/L6C1dTFuHtOBuZI3HsNwL2Rgm/JumQnK9U9GmPqM
	ljzuzbBBwtZqrn3Cfxf76fkrPilNZCMoodNp9DSA9wLknBBuTNTV8eFHp7A/UuKdjYTWCB1Wp5U
	3MeckyDoTD3+9aHfgkF3jazdhybZ/a1EYheNvFyST9EKis/snsX5HETjKshFPanJcJwZjJZ0aWF
	urQRLaeF1180jEAvuYnc9+sh/a9xsxUhVYxOOI/RlvX27MjqKHJD0Sb+mIkSdkB3Fu4KSaCgACy
	v38Np9c9upPnkotiKw6hWljyNPw9ELO6rXyY=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdcf8e81ecmr214365265e9.33.1798238248961;
        Fri, 25 Dec 2026 14:37:28 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm433222285e9.12.2026.12.25.14.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:37:28 -0800 (PST)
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
Subject: [PATCH v12 06/10] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Fri, 25 Dec 2026 23:37:03 +0100
Message-ID: <20261225223707.128843-7-mauriziocasciano7@gmail.com>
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
