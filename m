Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322076;
	b=1hBCTuwKThNyXZ6FjzY0615FIsJhjcSPN/9vaoGQZeuB9jktyFZBlfGf1hrVuPi3VD/b
	 PABgzZHCQ2q18/J9M5z6JIoFuvsKNMMAhoTHFxhIyni5hQGhcPNTqLIrYLuWv09f6YkzW
	 ymTTYwC30LFbkPnwYcxwFjbqpx4jLncw304ZN3eMVuUyIUSLaVJnZB1wqpOdvpeMQZG9C
	 cptssjC5/MYhxoXf//iZpu8R628ZVEF0Vh8ATpBi9hMEF6GZmp0IHTT2qxC9iNstfQWUW
	 cQuJRq0Y8Y9tMeK44Agigd+GQwMBPQJOQGjS1y2VOYwc99PSXpDwQMyiegtBwrbfdsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
	b=Ak1q5jeoEhU9a+CqcgtMAVQUbaf8+s7PNRfy3uObc2oBKeJCRN0DwJXSKfYeuWKxRRJ+
	 JekVKN8n2KRz+1dYByA7Mhnqz+AClT5IcQhJDPcRvsrRVe0Wp0QTeUIS6EyK2mpWoPNva
	 vqHTYDvoCz9i+fWiyWZYRQ1mf4yckHyTA3QE2A29jcgBTP36W3n4/in+v9gtOyD0n45R9
	 Zx+4sd4SqtaeuD0/z9AJNyH2Iry5aUfYQeiDdElHax5KMUVpD0R+7JFB1qcFPEeaFt/Z0
	 k9yhLn8RijR5+lpsENhE7+tyry0PYHu5fUerk69zx7QLzZWJOZm6nbpYX72nJNqrpuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbTXRdrO;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3961A606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 21:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3961A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbTXRdrO
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so30733655e9.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 13:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322075; x=1798926875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=MbTXRdrODt5fjo76btNLlwJdGrVgaEOLNvkW2EO+xaNImLaQCsGLqwdFl3ki8yJwJ2
         mYLRGeuNPqQY63ywTJUyinINsie7cY5GpJZ0NmuTe7KZ6ofCpyhiMIi9BxrL0QzW+Cxw
         m+2dzbaRjV1vpgwklggll1RH46y1w5Nqz+tBCx0J9/k4bz8lWAUqoyxCKP0szvgFkypF
         yz1FRlAisEM1Lj7E2jXvBf1qs6hyi/KrzCLGVAlNmGfou06p4kUWQtOyZCr86j0Sdyf0
         zB2nPFGKo/ZzhHYxrkHcVwm0kbHUu0sm6Cc27X5KIF9b1OEY6XfBb0hBBsntYCfKAVgo
         cc8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322075; x=1798926875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=0ixMYe7b+9tbWlFzxiyw83as9iZstkW4AmB4dl4atHJQqsevboQ+esSuP1menXYhIY
         Y/5tiapv0YxAyD9lAN7SnE6A5v/7XI0Ovx3hzcAcDwKSiC/YnRljg0bfY8f/bXqS4AI8
         1RKas56LEUBqXFBUVwnP8H9Ia455Dx9oIofON14Ts6V9xtSjcoYPO1EpJ+d8YxVh/8G2
         06PkQQ9i3c+oipw47rMpLH8Acad5wO4kXKNDRBmpXxn8ZZK3Tn1dgx/wX+REl6MgG7dB
         SgyUiSZTKC6b0t2eMX+KiRyFTGeQiQToLyP04cSs2kuRQJqQsLkuTAceQ6ZO1lzB+gvl
         1xCQ==
X-Forwarded-Encrypted: i=1; AL+hErFu7CeWrlONB8/CI7Qk7aPBXI8KUAIEHFAE5RvSed/emAIKDPAYgvcHt4LEvH5KE6TKAfjrWk4mYJs+gQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH5vfCrxQn+Bihyqlho3y8Gh+4+H2QMxsaW7ys7483d5i7bFnPk
	lF0z9BCm45G/dWhn/Tfh2ldat4i+deU20NCWXH0YBM5ZCOrxrQKPRZQZ
X-Gm-Gg: AZFdTZfhOKfMo6lgqPlWSTH6OOCet/gFmJ6QttRbWjusJpvh2mwEnSdE5+d4c0hQtfS
	ivBwLVJh47opJAm5eYy6v2MkphQgiVQ7w6u7986UuL1PrJKHAtAo0l718ESms1uFRKCS8QAhxsR
	LH74JHjFejA7umpnxSzoa2QbF6fZz7nsyriyLg7FbkQWXhk9LRRyjbxnQv885mHSce0DF8YJGc9
	+WG18k8NnW7RUCuR2ZYQrWoqvuURIfS3UmC1fSXGqInpohgpQxn689M1REESseMDgSFDr9Kc1yd
	tEjg1n0IGbChcBKarSKKNeYW7Q27ngFKcUMwA0PjP/PQ7l//UHiK5uMb9Tm2x2BRNAZlr1fq3vL
	ZHEdmi3P8fve5wkJ2dyBKa7WNycX4RAIsF0NWfUtSv9SJ/4S/gXTBPzrHsgfp3bWJSH/BNwnKWf
	/ShpLf3WBddf8lzff1cvpwAfZXZfPPaS+KII+PkM5E+OhxYJCb2py2ITZvU+LoyGfRoKG7o8D2G
	PT8jKau7eUiJwiMH7bdQbgDct3YeZSftjZhbLyK1ajC8+7CV/bF3sQn5AWIpA+imIU88SfO/VLa
	fDR0tcs7tuhaDZaUOkFiQSlUr45ApDKc26rAK9Zg9cBXF1AtQkYPJ0H7s+rATVyOjRBR75n8krT
	tS3zj1LDefS8idOaVHuiKGm98LEFSkjcyy4E=
X-Received: by 2002:a05:600c:4c29:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bdccf5d1e3mr200046465e9.14.1798322074618;
        Sat, 26 Dec 2026 13:54:34 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm46787370f8f.21.2026.12.26.13.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:54:34 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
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
Subject: [PATCH v20 07/12] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 22:53:59 +0100
Message-ID: <20261226215405.1641970-8-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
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
index 847d2f4c23a8203ea0e717a29226e01ebfce2cc1..4f13f401f506e2c501af708f7f0d6d6986f4d5b9 100644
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
