Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294647;
	b=F+izIwqsmObWvYchO8FE+DCXwDxiLoJtWmWbYJsHmExZVOuEXM0Sb+XJCHJXAHOJ+zer
	 qC07Y4mPi59l4ZIjN4NbY608K+BSiDUTy+5QNAK8/yCRZw7FcGe4wjz8Y2HDVrjZnaULy
	 FBFBi4Qn4ZyDECfhnnKrUr/PLA8xdvRj3RFqlVYsyD4T1tBvzm3RSPPaGGpHoftiI7jns
	 iktWbhnNDIGQStuexWq2PfVKXLl4KSwyraHeHj3+BTO3y3UWAFLgwZnWAQH2Rc53zjgoO
	 TctKe+nFyvKr2oVHNoLKWbcWz6OQEiMO4TfE6kDy0wSrle+dEkhnBWQg7ILUs9TEWdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
	b=bpG9kCW9SwW+Tr8kEqiU3KfN+rDcLH/Q0/PvCQGlTJlURTsvmocLKcZCGZL0hk55jfGK
	 A96MiM/PexJCGYfOfLyf5NqQnlGSkj8oIVRCab4Pd2hlPpFr2HzUoISyA+Nxo4yDry5Zy
	 C76rqOCSNTDwdWnl54ES/hhTgFbGhFFXZt3Sh+v7M83vSq4cpdew2SJ6GVNrVNddv4Gxj
	 7frCD2+jFutdpWP4DqoIDEjZTH3t6RBJIboFY+iQhmdT1wkLmeMfh545IYU2pD0DlxBsx
	 8MU4v61QWY3YR8hd1ZRSXbTjuTrTNjmkQgczr7uZ8FdBe8WHFK4zfiG2zNWmAXCIXng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5W8xjq+;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738C6606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 14:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5W8xjq+
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2207774f8f.3
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 06:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294646; x=1798899446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=H5W8xjq+6jF8+ISqFE+UoiidP+expJ/SxysnUM9SK/dFBhRssDXk5V4TZ3AT1AkSBE
         W7dRuyB45IAVzwfTbvsZTM+ogr2cHsdpL+wbvPp5ylwaZz6FXE94nnhU0OgLGamAUjoU
         TrIbGiwAEHbqnuQmt7B/iX9VoLG6Onq6eTEC75tYGQrn5t4GhahzxvVKXuGCC+hgNfvq
         KGXoOji1H4yjYXR+aSgu3MK+JKSjNoj2i7aiIx+f+Ptyqdk4ys6GQOK1rdKB8Gkl7q8q
         PnbyuPGcLY8ItUy/PU0TJmz59kZ2kCjz9w8G3oCANHa9aVUESAguRIAxPqjM5LajgP2m
         LclA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294646; x=1798899446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=m3anyqQ0BFX5buiMMFVl6MQaUiaFzCJ98piH7vxZP821sDrKf0kJ7AuHNq5bevA8b3
         5cbzREr5sdFxC22fXbyUXXsoiC8iMrousHBPo3NK4RB1LSZo7ud3FCQwveT/5l/mH7aK
         g630f/iqdu2pJme+bu4xrm8GoA0Li20Uk9M8dScntbzEkTgdR3vCDd36OZ5SMMKCqTvX
         ENHJuK9nSPwya+92sslqC0SPoIJ6GHbwvM9Q6p+l6e6+d5WDstmizs/1ASFSG8soO+jJ
         HlmMv3qrRp9hnCVJXwi983SRxMm26Mnya0+6LFpQtapVwtNJyr7dWWZVa1/O49tLOl+g
         Vegw==
X-Forwarded-Encrypted: i=1; AL+hErExW5wq11v7AWWeRV2hOT2ERl6pefegZLMGqmE562Owj2YplNVNaHQ+q6YZQ1ihPV8yC84VFbenPP7jYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbDx0gYVBJeYcaCsmDK/Nch2gDynYND7JVSMM4oenGl3Bkjg9o
	Uic96bB3cspR8MLOQ4X0goeORWIToXfBkojYPl9gC6G3FfjeyBloutT8
X-Gm-Gg: AZFdTZdVCe1ZADfLyaXifgYFd9UP4Pn8Yy1cgG6JRz2w5f1bbFv99QgJqb5mRQLL3DV
	NN/HSwyY0LnvsiofTCiRrrLkktKpQcURd788nLUfJHigrtRYVI61n7riJxfs0BBvZT8XHqZrs2I
	KK4c9nbzDMvXXWmDm5dmR/qtUdRmsbZDRecwiZVal6zsFnhJBGkID3MLbRoL3ceNJWbwSkxWSWk
	wDc2FT1a3oqQsAAw/v1rnDV9hwg4+dcxyC+kI5EG1P62TcOBY2JwADG1g4o8c3Ug/qE35hCtdVt
	b817RZ7JX92yVHrLGcLXOobn7r9FXFHCYzq1vh5poLZXdRPdgyUefbOMwkDaZy5OtP19rj1rQ2+
	XbNJ4e5BCzZcTY8ZLuUuCw/+82mgEmKrbNDcnw71csqTBX+lJpYbIIx7c7GZICLmZuiWc3cYSLh
	dIvsuzAM+B1jHrB0OlAMHnvj8NFxdl5Vs6yxvPyGzDP9xO2ICL+D/mYLEg0r9lRL2mSD8WyHcSz
	Wuu+Gp/tvDrkliMfqsr2qNYVDvS5VEP1yq998gxmPlYrE2y8GrLKzTUO2QopjPswN4KBinGKZj/
	2N+ZUhK4TxonXruYpzkPungKVxVLsJBkOltt+L4VVxf935Ylbd/SqStQ8Of6G7lOGMu1LnMIqtL
	6omwGOVW1q3VuBzu2s3nICVeUWuwLQYAcHg==
X-Received: by 2002:a05:6000:4283:b0:4ef:dfb5:d641 with SMTP id ffacd0b85a97d-4effb79715emr22600448f8f.4.1798294645750;
        Sat, 26 Dec 2026 06:17:25 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm23003123f8f.35.2026.12.26.06.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:25 -0800 (PST)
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
Subject: [PATCH v15 06/11] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 15:16:59 +0100
Message-ID: <20261226141704.961205-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
References: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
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
