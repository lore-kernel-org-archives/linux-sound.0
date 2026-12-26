Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298450;
	b=Jci/q856L7Hhgr+V8hCB2aLkZTm+pucJEOhuM4k89yft+UXbD2y7b4YquFtAb1U/uqU8
	 gr2aqbda7n+fTtVHg7cSG1F3rLasJvbVetMwK4Ji4y+5BpXtKIc2k7tnxZEWb/86QTJZ8
	 NIqQ0wpoq3UX/PLODYMrfzxqz1h0UkbukbLxW2fjO6lB4p5ZeMrh0GQMM1mrfjP/rMJWP
	 CalM3i6HqwbXwMRe0b4rnzCfmvWCAu1irzh85yuOtAGbmM3a8XrEFYhM1LcM/6LLlw1r6
	 RBQBsKz742AKEWhsQ2k51mWlvoY+tJEexqv0E6eT7mhpDn706xJQsZIQNfjPTzdJRRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
	b=lbP4T+hGoBUygWWUxrdC9s4i/7vh8AZyBUbQ+RxP7ju5G2FSIulVAeg/KhUulTTPO2EZ
	 RV6ghpc1o/hhAcoSYr5Y+aYS2wUFoZJqUm1jWC1ptX78nK/A5tHbm2MJkEgNaWdSclvR7
	 axYe9/zqp2UU2MX5Jmu5maTMJv+1eSM/sV13eOeEwp20Ql9/Dmiw8mOVDcvjUBlbYCzty
	 pqa/18X3XP9hXD+FVQ7Fa7KU7U4VRBiWwdFXLF51crpJH8QVlYQtSAWFo1sl9kUNhS9Hq
	 E7ApmUKSP4VRiTT0XRniXMo1xJhmV9IlsxLhYSTG0t8exCIpXZthLH+BNESrkYqTjBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlaeJv9C;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BD6606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 15:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4BD6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlaeJv9C
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so38145155e9.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 07:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298448; x=1798903248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=xlaeJv9CqeEYetV5alYzXvWq69KL7waNrUX6sGQ+jnKlhSpDgt8lXwTghZboIkB+JT
         oy0/NbaMQ7w+PPFcywAeMjZMFNNhomlWV2MZVPVdn8pDvpLxOgzCZnV/owmzMJn7N8Fw
         yI3AWe0eqhVtwmf2p4WWats2uOECLKtpPSaQWCrd1t1AL35d38LRIadYkqXcjOYEH+zj
         NqcUVZQY1tfuuYCwUJGIZOp3j4eYiOev1TAhjWebJ1UOFi3ynjJ9Dd6d+LgD6C7jMfuZ
         7cl15WvLFO28vo+XyPKnygnU7k9foSr2bkehTiB5/OZ1K769JE5HYJ0uDmL3ghlDEOeU
         h5MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298448; x=1798903248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=bIH7v19KQ5RAsvfWHEkjw/0GKe9/jUCJpyphmTw17HM5PVVwM54IhuofrFzVGFci++
         qRL1enY3g8j2aVTvIQDNIWlKy81DBHFscQZN/28Yzbb0l8t7mZbvSqmrPQo4T8Ei+CPg
         xSoqxtoALoiuCgwKuVB2GLqfsBnc7RrEa3mhHfnNNI/W52CB/ibKUt/f3JE12qglDOO0
         5m4CvSibTGiYvA+cQd8AgIsQVZ7fHY4zTXuo2x2YcPd74u+El4mkCGUMks3ltXoGA1Bx
         xAbD6adbZwpXcWt8wDCQf+VAIrOSuibj8R7f6fID1yGcwjILq1i3X0El1saNqDSUg9MD
         UUag==
X-Forwarded-Encrypted: i=1; AL+hErF/BFhfzmlqmUMFahZxZGrd1KOTXvkz5RwSqsuv0D3RoJU7tTodeSDAACczcSOw617AI6ScC8V7j3x7yw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGp8d/7q8QICNG1/I9ZDDp2hk6cEtikd2dykfjXZrTYZo+VPJ9r
	p0WKJYrI7N8fpVBOTCqVdHZ49eZdG06iBuagLCqKF6nowVNyo5DFRGjp
X-Gm-Gg: AZFdTZeC52TMi8KoJ80DtGaoQIye8Q8CoY80DHzoO5AYEJEtLrk6C07S/gVE4oRpSF4
	bnjll2I75VaH07ROUf1R4lP900mKR1h8sd4+yoaVu23qqMKUJpdE4TOTAnjBdE7O94tq7SmkSGs
	lDDcgCbhHvuXFSuYVKX+s9xLDfJ8VIHj/LYkWqZO1HLSABRKjF2nwxqjlJIdPt5moQC8zXQczSs
	+Xvc7Ds100bR+8TseR3U5XchWZvMP4NtXTGIJsgfbLUCygxGQqyxuVEy4LzuHzOymgSlo0rVzjJ
	IXTgnpFyBG3PcbsWjCC8VEFhsX68btSuMZfKeHIRtbsUa5AcTLcWEEaQSyjfKxNFLsq+P/jnTz0
	FpiTpla28ig192fKgN/ur411NACxM7s3+UNArSW1jlfylw9xIoKVUhHXokzyMN0Ida5gYLkbbP4
	k/yOQoM3XSOSDbrgl1Ic85hGcLlhu2uhSH5l6IxFDsyK3GN6EnRi2OLVjI+fafOJ1/z4u8+pPrA
	8X8t5WZCvLL8/gc3bWpI8dgvRpPNPVe5ndcXrSJYp/H9llAeoBYEb2x7womtFRyWWpPzVeFm72N
	XjQGFi/Bw0UQr5/T7AUgsHjTlgrQJQDUCeWDuqAlD/LUvJtq83cUG/WYWZYkYU3KpRXUHR60HKN
	m0pmLpG73olS+x3kA0ruQpjleIl916tSaUw==
X-Received: by 2002:a05:600c:4f4e:b0:4bd:c1f8:d00 with SMTP id 5b1f17b1804b1-4bdcf8bcae4mr241235365e9.26.1798298447823;
        Sat, 26 Dec 2026 07:20:47 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:47 -0800 (PST)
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
Subject: [PATCH v16 06/11] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 16:20:22 +0100
Message-ID: <20261226152027.1039334-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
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
