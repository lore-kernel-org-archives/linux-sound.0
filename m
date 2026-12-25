Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207568;
	b=2FiH7yvC0HUxlbP5K3cAUno7tPS7gb0PQMtmc773MWK0tWslL7yv+kOLy3H5Z9a9hDvD
	 pQ+QBpDuGqUUeyxby98U88sQg2bnjwJvSKvq/yYviM2o+SUOZ+8edfUerim69Oy1K5h9Z
	 BUroYmpBp7xwZ3RfnZ4HX3acxp4s0C3ZV7rj06AGwAC+nmWIr9pyxjeBwraA65+Hp/ZFd
	 ChBXmEgg0klXBKnZAvWXobyypRIS4D8TWNQm+DbHqDtnzsJrrsGdwyrXxLUYSuJVBGMXB
	 mIN2mhNnUtWDtmb8ybmvHMbQ2dFoJVzQHCdmZqLp/RRbL7Gm/BBLyVwoJAbsPDJ4xZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
	b=hNBAgrZvoaX/Zy1w3CPt0NJwfTXZ550x9Bm5cCcYife042+KTPzPKAlkDjTmRR1ARwhC
	 r3UPVngRZEUJa2QO/Mo8s4TFQpqnTSjZec7B2i+1RWy2B77yYyB0K12I3oG4K1uAruySp
	 Xs9aho09Br1hFm9GEayjRUWb0BoNYDIOe6BtYWhXYN+Zmb9NeZsvV977ggoxaaaJ6zF8l
	 2M8rLY5op5RUkZ/ipCa1t7xw4uWdgwE7WS3d26aw6BRny3Pk2H7olYp2/jnaZMrTByiNj
	 tcFW85i2nVggB5leWHTA3HqCtTk5FW1yPL+o92rpyukGRDQ+sGQpoU98HGEOO+0SEZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWIR67Ih;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CB7606A324
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 14:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CB7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWIR67Ih
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2215462f8f.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 06:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207567; x=1798812367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=wWIR67IhiVwGCv3PF686WSaBce+YY279OsQpjaSwO2N9gGS3LzXoOcEp1wwwiD+Atw
         OcLv/IlawTz6x8t0g9W9TcIxt0XMVLnIYdOdJdh+L17euCuNBTrTW9t1vq5C0EO7lXff
         6a7UMk69Khx2dptopvGe+k+GYPEZW40Z3ubb9vzpqsez3xXK9iaLxcyTninG8oAkkj7z
         co5hHTQGgwwJgOy/4r9KijEaV4bk7YeiOY5OHSrZ2ULeNJhhH2WZl0xYQiyJZfHSp9lF
         k9SSupsb5KwtOyTCUuMRlvZMNkXjjlcdzdw9h/G9fwF7GMsEImILU4BZt8WBe2V9IaUL
         AuFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207567; x=1798812367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=UjSFwOpy4qDSjGPQbO3Wm9zE6jv3XT+gTGBdtfTXZjSad5cSGfbJrB1DrsYQipcNpg
         3r/lof1RD6HOdyV0cJ+//fHYc3I3eS9hGPirnv6VU977wu5Li8WGdFXhqtLNk1sL8dtr
         K2RgeaGFzTpBgQi0dFlxNu5kJThhqZzGVdvWhR75IlbCWAT5Mh3u0SsP9MEbl6ZsRvPf
         XTSjlOQ1Oz3WzV7luH9P8GNBq6rVDLMH8z2nky1K1APJpNjA4376p4ojvqRz4dTEx+3a
         YNqTVEIG5VAMZOmbSfMqVGvFnSerQyUzkNMdxXaC1rlyMbE+PLP/m3AlwZ9UYg658pWR
         y4Hg==
X-Forwarded-Encrypted: i=1; AL+hErG7LPUOE/4XVdIAzbHysvEftFFzm9WYazCFaQKpGZA1la0PNp1ozNSxGQpIT27URa1+s8S5jwz+KgBIjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG94HREJlJb05cH57A/FCsCel/PuqoeI5Axh8wwD8o/14y2Jyk7
	8KfJOsTDLrVXFApJorTXrnkf1VzkL5UJxTA+jCScnSjzoiyYkJw32LAf
X-Gm-Gg: AZFdTZe0BkymMTb0PIv13qCK8Mpp29bybX5XB3/mjUX6NlbBVopcjcB7V6dcP0TZRsy
	UFjrkoUV5jzt4iMWvWyz3RKN8nuwPrUYtvhpy6j+KXEi2fcDxfvkJoUwlHPlDYxdnt/M9Xx0AzH
	ReUJT/o1DYwjJfVmq3mVUGGXjCC0cPGR/f6cf9aDzThktBTplc3+U03dfABEicNOpcV7N5OhyAd
	5lgvRbIuZsxCI1VjWlXqlOEMQd/FqF46lLoR4l7GtV6jEM2O4TUz5XsIG0T5kBgiZJE1HlI00XF
	ccwGqmPAY7wYyY69roglHreOP6baeT8d2o2GjgP3UilD3T9yzE0/XUNe1Aa7eTlXRwWD2+vFsDl
	vRNBqz6REdCPIUaZq+L5Ebk9j9rE4Yzp7kWFGHl7SvwjqO6aZR9pau4ZVjoLofULAux1DyhbgJq
	rMRPwUrAZ8J6gQsLTFTRKSXsDi+lNEEo0kt6zxFsHXc3Q52kDBQw6BIz02Kl02JHQYUmK1ref+f
	s7TVlWS897Wp3v2WtidWkGI1xHezbGwohCqqjkxk3VzPK6yk4NC8uvyClx4YQWLdQL647kC8Jwd
	AEsLmmLJVN+jYP0hZd+CLafU4OCMwTTkzKoyd5ticDckS/0OwXR4m3NxD3G4d5KDDQhwyra5ORF
	vI7btz3rXjR0xrv9WgXBcDD+T4DHQhxXx1k5hcI+lg5Puqg6Usfja
X-Received: by 2002:a05:6000:240e:b0:4ef:da21:c102 with SMTP id ffacd0b85a97d-4effbcc6eabmr18558776f8f.22.1798207566691;
        Fri, 25 Dec 2026 06:06:06 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.06.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:06:06 -0800 (PST)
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
Subject: [PATCH v9 06/10] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Fri, 25 Dec 2026 15:05:41 +0100
Message-ID: <20261225140546.445667-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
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
