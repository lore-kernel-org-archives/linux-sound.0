Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318182;
	b=TDJKemoxuNCswIAkG7hxvbFScAQ65rVl42kNm5DBRul0EhI9s+9rC8M+cgE1XtDL4UsR
	 SeOa90Tu7nGF1uhvA7svXdgvtUnNQznoIFtqm6TSPqyXZ6B8y5XplowtGYF2Dd42aDICH
	 tmzPQzoRzj4W5e/bB50PR26MNGvSp37qNhiYB+2ijdHLi7uXjhAplBWVCc/oNoaUx7Y6j
	 5HTU0iG823nExYg7kyL3lQMGDrSa8+iKJK+wcdBi+hVUM4L6zDhoYV9zq0uPgDsXBIUFh
	 LpLD9krqHrESHJj49p9wQpPr6RoVCAxOfMd4XBOuXyCu1w02+kMQ5C0HDQDQDdDMb2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
	b=nXpE6pL44Xt92vmbCLq7lV/ENs4ywSzHDEPwAeEx3ngX5I+O6+za0vx4F9qDaCia3JwL
	 36eGlJ72ghlTPsG5XS9hPIQQnAgyqWLwyXZEQcwDPtYPqbHRmZN7HnZT/9T7fHa7wMsyW
	 0iH+pxRVXn7I68A7ip3sOumjZMgPGlTKpkJNaqKCtD84SZ9K/dQaI0q/4CUn/eR9XYgR0
	 6oFZRShOylahjgGLy6Ecoza43CnjlvMFyearqh97VBPaoGChjpAZA1JHjRnDJR2dMYoOd
	 MeuML8HUJfKR4gxErmxZEU1OTw+bmkEqBMZUcjHVYmIgifKLgu8ybj82Gn7gHo/ShZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3DiFXib;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49458606A320
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 20:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49458606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3DiFXib
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so38621845e9.3
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 12:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798318181; x=1798922981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=h3DiFXibuaxWnB+khI9J8ro/uyfwTGePLo/IAX9/+loByMNb7j7Hfz4oDM6UKv5y8W
         Xvmn3p8/ygeCO5ba7nV1tfjUXv8w1ZG94T89K9HLo/WVgRpHJP+IK+rRcKMYM/F6OpTn
         pGzRLqCmtAPogCahBEtmht8WYIA26wWvSHRpxlYnNsYuDQaiE0tnkTAgLsAeHUQVPC6v
         Pu7lH2W8Jn4OVdhCBphGFdiF6XSWb6+cwy4v5N9Wi4vwRnoQbuZqUaucoDVqlVNfKVb8
         AHz+ymtzdmPDGgR9SBQzVnvt1wIlIo6jS94y1lWHkUWfete7EqU+i2EtFHTXrdMNb2iD
         B22g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318181; x=1798922981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=pMezdb9AWu932Unu2ovjayR2pGovZFSnQpOFGatZW4qzDjwEULn4OlyFJJjyojzJkc
         PUakbOlIswfygjGPBAcjk99ym1hVyWhL2M/E5EObELFz5f58MCWMPpGbOxXUfO78OW37
         S8KiNlLZGjImGmkDgm8248wD2EX+g8L5FOD0SJbTee8Zal7e2yhkuCX1HBSNokckEpEl
         eSnPkSbYYJdVpiwms4V5fpu1xetNGi5Ha523MzoHz4QxQ2pvIo5SmIcSVNWm9JCviMXy
         91JBExJrz/GYr+mtfxVBopI2zfHvgcl5h1o7QEXOM05ugjxpJw8UoR0MHc7phxJWq4Jj
         vv7g==
X-Forwarded-Encrypted: i=1; AL+hErEabTa/E3yQfJPTPvAdG2p7RNlOsscZtInm1hDHXM0wZ6ukGLj6q/jrlqS4RWx4M8ih/HZdPuTUZXzXRg==@vger.kernel.org
X-Gm-Message-State: AB4q+uExUiYnqa0laJ77chEldpTAGJNfdiqAO9Q9qm+IDqN3mi51K4ZM
	EBrQledeWOStfc6RG8s//DsATQDNGViLsl72lsU1MXb0F5Qltz2wUPmz
X-Gm-Gg: AZFdTZd6O5MsYp2KGTXivBYr7rLpUe2jwbGSBkQrmyPGjjnmSkzZZBD7traaxFYnbwo
	9w8fQ37M9ELq4wlS1gY5UvzhvMNb9qk/fxy2f4jW8c5Evh6n0nbmB9SBOetPKyQrITxepHMchA6
	+xWZgWrKoSTPz0TAvT8wHQ1/1rhrgtoaeK0oKucQUTdGbebVosJXalvtxCp4kvEgSybfEHWSh2/
	TBddLfA7l/iU6t5aG2Uq+wvFeCEkUQV58rPRAgwUeLy6JqOnyrII8XiznJYiK7CGgQWVgiXA29B
	VowJloD3i0Ju5bDyuHSZCaGGPLGqHIpCSWjw2w1P9N6D21b08PXNJvhNN3q9lRC07XQ+uTYgcIT
	VG5055dG4xFfPBjKK5ic4X8THVX1tHLKgNA5jifgIChfncpBhtL8eQV741Nvn16FejXLtXl6wzd
	WMDyZTayPeie6ou2UX+nCHq0TVmfuHh2ft6ueYswKQ7zNkkdfZqa/Y+FaYGF88JTfvAG/f2vsBn
	bTZqB62Qe5PBUn3/5t7tXcHdHgXHkaRuuv4McapE9R8imlwmpqlQWTrgzNd9/SmFpSRyBxQFw7f
	92eL/1JLyKUxPebfrAZY4cs+CBFmj2EMzYx8OBYXQ2rMipr6UmjMjkhPm9ZBhTyAOXhRQQkMlXq
	6IFOgh47qWhg5Eo1Ct0VaRdM7TioTMLppSic=
X-Received: by 2002:a05:600d:8:b0:4bd:b2e4:9892 with SMTP id 5b1f17b1804b1-4bdcf85ea62mr201405545e9.2.1798318180595;
        Sat, 26 Dec 2026 12:49:40 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm34200606f8f.47.2026.12.26.12.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:49:40 -0800 (PST)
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
Subject: [PATCH v19 07/12] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 21:49:09 +0100
Message-ID: <20261226204914.1546866-8-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
References: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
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
