Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223872;
	b=FppPpEzlsiQgO4MxTZ8rQTiyki3Ny/VZ9iVX8T69iomPx01Do5dWrMa6MNkDuffMYniI
	 eEi2mtL+W+pUzbFwqD1OKdkD0qmYNF/t0GEogo3kJnCdW7ZGXDr0jKcx9NL+zkfFAHMgd
	 pdwJbROU0LKLwcWMKW62TC2aLwjaiOjxJr2xzW5sXATUYJYFBLvRcIo53xpv7y9xscpTI
	 Lv/EnoBMi+adU3JHknilBrGndPDkXtiLq+W5ng0Xn6Ym5KN6B/RafOiUzXyPWsm1LYTWM
	 Lo23DxDcWRw6QeGP1kFheaA2cvGyO/g2Wg62URZYlvvNmJ2jt5Zg2qS9ooyNMmI1OPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
	b=jVBhbzeY2GVL1ZHcz1rQf/+Scf5WOR9y8Sq0BrOuDozoKlFvy98Eu6f0+PjpxltiSlIO
	 0YxA98NZdQ898OZAX7f5P4gvl92C9krJSq05gEWl3qcMPfbNR2TTSF9dfqnOGApl5f8dq
	 6sgGZoTdvFjC5pDgnJmBTZeBm/20rWE/p3P5TpGh3i1q2uTMloi1uOl3hPRGeZx14ShAW
	 +AH84BG+iWj9TE0jpEW4swl9mFzTviWG3+hs87XxRsuKPwYDj48GN+EvYGAFqa/4WnCdf
	 3jH88d9dd/BcOZI5s7a9g3E02udOU3/G1fpUwvqUbAnrOjmPT63Mq1PDIYio7Kj8N4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdHeQZzk;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52AF606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 18:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D52AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdHeQZzk
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso451697f8f.3
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 10:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798223870; x=1798828670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=fdHeQZzkgxqginUfm8d20M9rlyFN9dRhrk3mrdPXcdglZeXVGK1+gG3U0RyG6PlKQD
         cdWhY6Nr4vZvlThzYt2EPiuiFa9XBOsQmQLGraRBgmljeVyIvT2+NXDxO5NB8mYPbmUS
         jCyVM+oKCsjd/5azS7fpcRSjY151hD1h6fE1INGrnpdcYUQnwNJbajgGBpKti8xZdtH+
         6b6Dwf/qu7AhR/A2UGFcTE24RoOqZ8Azw0gtghVl4kbpFCSao1o2EkwDP/ke+Cu0nzSa
         adyLZ2//+uy+qkavzqOFV0iLTa44p5s0fpIe+UOqoj69IFY4MDCrNCdXOIcgDqlOGKdb
         g5FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798223870; x=1798828670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=QnVHJ6gCYO/nXNZo3KgoBKqjUkKLAnP2oWmZnIp2aSIKpWN4R9XkI2eOaNbK8QLOdo
         uc3GKgprA8jZOt2dWJE+FfGxgjyNtdAawZ/s49ehoPGxCksXnw5NzNqZppOqodcrK1ev
         DixjJugdXkpatCQgAkmO7donyCsMyB7PQOROqbBJi00kEE36LFcD41dEhgtevoiDhhMB
         Q246aHRoPl4cpx8qLpb4Owec8LC3+g7Zo234Gn1LeJRno9buUek0bH9eX3hQ26WzJKWj
         s8Q5l7kVDbF/j2R7BnEvwja2BJQNHwV3ZT1T6QzH21WQby5NYkEJrCNAxMQr84ehOHhq
         I2og==
X-Forwarded-Encrypted: i=1; AL+hErGWOKQMBIffMw0jcsVH03tkSZt4WE2o0/emfgvN9osCbDd5ZCzx36EWO//XqwXxh485tnjOUEhCfHc8Hw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH3e7+I3L9vLJ4Ib353hP3O7AKHAZ2co/5EaJ7NN6M0CO36FFqA
	kmRKgliUvqeMJMWuNLu1q8Ku8mjdBeDPZas5P5Rwtp67PZQLDcqgJLjD
X-Gm-Gg: AZFdTZdbWJ4Uuv6HMHBUq5dEa2Xen1vwIxGHwiqe84HqRzVOHZoN6p/duqmCpkAKoMz
	5iFem1+Rq8skuEDkXTTjktt9SBJFrwUxRHi152hezBoR8mvWebHkCuxlQI4iz/UuJ37borP59h6
	nCfYsDXysh6rKtac4QkIobQQW+pUsGIOuhx2aLhfztxukl40LsyAKZ02aKR+kRHacAbD0WpcBZp
	ZQf3M8/jQfQ34Dsi70TmI6t4Wmxi7YX+RcmKMe/lzzvnvVSAyD3tiKg6YOvHg0r1AChIBNgPtyJ
	FCFCp0Mbn2vFNOV0kmgTQ5iNYCwq6OUlo8+rgr+sYvouNdmU5Qlg9hakqG2y0b8UemlKw43d/kA
	BcMIgEcyuxwImIWOIW7E8WbGL0RfhR24TMO1/XzR2MxwhImPQDL2JUQbZVYbzyUXoIecV1vMwi5
	Pb9j+zJG7g26FWfkyTwZ/Gj4ybHHPz0gkm42HBcK/J44W4rkeRTx5wp5rrMlvnl3OiYus2zDWnY
	qZr032r/tJOXAxnd4fazjKsaKEK3wNl1rRuVRVEEP2fTKxMxdYZRixk0XGCLFRONLQDVw0rxi9U
	+QY4GPC+9piNOYmB26fPJzgXiP2NrwWfKqjU+F9QeHvTamIJrQ+42UVwdlOLHyZ4slR7RbBULgX
	IxL5/Rm+RCC/1RdLC1ezRVbxU8eBmm4WDlz4=
X-Received: by 2002:a05:6000:24c4:b0:4f1:4ee7:4309 with SMTP id ffacd0b85a97d-4f14ee74342mr10048071f8f.3.1798223870077;
        Fri, 25 Dec 2026 10:37:50 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:fc8e:8753:f467:f494:bc6d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm13119646f8f.2.2026.12.25.10.37.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:37:49 -0800 (PST)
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
Subject: [PATCH v10 06/10] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Fri, 25 Dec 2026 19:37:24 +0100
Message-ID: <20261225183728.805928-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
References: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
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
