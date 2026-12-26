Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313592;
	b=dVV1By2D9I0Krg5ZHOmI4rvzGWb+kGhUaUIz/AILlpBJKvgYAjrg9AANAeevSW51d5F5
	 nAznSLmagdWR02swOw+9SRuWOxfAfAeCEs7BLZpk5eMZioaApFOwW4isX2mcbNUZ7vAqv
	 7pHEtWZWOykdPVqDgvqbO2aMLvx0p25Ka7zJ0ADeySPQYogpcaqe2PziSah1lR7DisoES
	 sfqX/x6w6Y6WnEsPM1Vyp+VDxFdekXI6pVhriFHIeCVfruAl2lnWU2fZGlxF56RMRdKLa
	 9XSuRyq8oDot1S4zmflAiiAsjeu9A3m3MU09Z3ECYMDfCyaipH+5M1KtOBtbXU+iTZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
	b=pynpFe0vZhAQijnt1WL0uGQgrA8pKG34EC3naj7sg+FB1MHFDqszMTRpSbFHlD/o1sHY
	 6RWDKxYqVBPJ3fJnYE9s9yTGSaSSPJxMInslOBHy9NX/4NKDanQZHVmYocQYQgfGdbTge
	 jZhVbYT/om8e42TLzWPvh67NJJycHPRWaGeqXmIgBEMZz1vFKDnXY/dmKCLVisQTcRG4Y
	 L6xQm8Ph7jQhd2VnMarLPDQvjk/LuH+BfHl8vyZBe9v16CtRlJVyMSCdqj3y9fYQ8EXcy
	 zyNGTttd01nCUdgNYlvE3YemgwGsWdRP77LeKTJUX7pvPwcW4cXEFlYxBvQpUzC/WoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x5RmNYrm;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A200606A324
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 19:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A200606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x5RmNYrm
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f14dee8137so1350316f8f.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 11:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313590; x=1798918390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=x5RmNYrmEsATGZ17req2HDv7T0VwASzPjkpC91iROfzUDdNnxJndmTDdIoUqNpfhHP
         91fHleJYqTcd+uvCN4hmdffBejnrNAe3CamN0BQJNQSf3z3ymWWBuLaNKHqPXSaIHnJp
         l1lw4XfZYXoM9yj6n9G5hVvCCv10C33fqa8vaHgTDFlQCLgEuoLHPX9cxGhMPjW+kI3f
         yksb7Wl9dCeY2/uXGE+fdbaSCe1j1ohugcA6D5d5qCPRjNVv0bBbjy/N1gcOLbcqc6mc
         c5ZnFg5bIDEUlQa7P19JxsHNiElH6j68ZGp03JdMWq6/UuGhboG2QKGhPwmSB1AI2Br0
         9gCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313590; x=1798918390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=P2RkK6Q02MB535IM/XvyPNsz7D7ji58I9ADuQGelEEiWqWbpP5G86SNsBw2QhNBdIj
         BmqsZJ5vlHDg65cyR9l/ndcA4mN3Zewa1xmdsB/ckunSxpSLxZoLo5wWOAu+IGkiMcS2
         /U3Uz4b4PiyE/gvgD2o/CXwnnOL5ZZg8/QO+F4AA6E4HOAMB7HaMb5onjec2hvMnlyIr
         jM/CoaMxxJTnSCRvCnKei3ZfRce/BHHnuvG0vc/QbM0iE/SxXyjubZrTyaXjq8KZw4FV
         hL0qw9wWf3GnN23wwGeK/9edTdvKt/Ze7SpVfkVBPu8RB2Vp4S0wjkVLW4oH5tF7c6Sc
         CvYg==
X-Forwarded-Encrypted: i=1; AL+hErG/cBu4jkQpn7uDvFwZd3P/TpKYjT/qvalgJPJLjcauD0ydzjRlnN0VOMmuTWioCreoravsXtFckCWioA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGMDBE+KO1ht1aEZq5qtgGWLfFkh1ZzZbLM1Lz+6kkW8/BZghha
	AhPhSPsqBbLoD3iNpj+ZWZ71fn7zDt7LR5D6foy/SPfUFzjHsmqYqOgj
X-Gm-Gg: AZFdTZd0sBkCN6REi2uHpUNRxERik2quC95namtC6QysWp0uACrcvR/lYFx03Nutgog
	Z1pOCaNpvC+nRUktyGPWn2yrW/RacNd3MR/+ImMPTKzf1kAUH/cI7uSv/wYks0r5wX/Da0GGv5H
	Yd+T6UruuMcwHQa30L7zBZ3gbDXpKCf5UZEnylPWG86ah3H+TGArpT+/Nw+NLdm7c99xS0R+b4J
	/U6m7+EGwW7WwE2Mjfnq2CWeqPR6w+C5uXm6BQQKwzaIZdVrKshQavMmIfaGzywV46RDxZdpjHy
	rclWhZZUyqyf9agaEuf/J9wGKWOeoeINleFYp7q+KzURUYr7A5+XrlGgpAQn/hCxF5VBdzwII8N
	wLEAWtCbf1vwf2A+MT0/u0xbbvIG5LUKHnegt5KHc4qExkjEAia+LXjSPzWxUvEnzkLRxWsxcl/
	d7Nv5xS4xmUjAunmOa6r6w2tIkhYbxjy1ORt+/KcablDmJayaYCJBkhtk54oFLQDF1evAm1LPaa
	GAQ9FOKIWPs7GG/5D/l6kjg3CYu9ZPQ1Ql21Ukgb5ZVidh3Jlw9/q3VUb0M6HO0isEMWD22+Mm7
	LCpuipCxUF2g2uNCcyOp1k4qNwZSxNv38f3YNeDZIgfOTCW9PNI7Rx1q9DsT5co/P6HBOCyQ9sy
	MI0dNUKkUL563B31nGDvGVzOBkUub7QIdCdQ=
X-Received: by 2002:a05:6000:2381:b0:4ef:9d48:1176 with SMTP id ffacd0b85a97d-4effb7b54dcmr23747322f8f.1.1798313590451;
        Sat, 26 Dec 2026 11:33:10 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm23235207f8f.29.2026.12.26.11.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:33:09 -0800 (PST)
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
Subject: [PATCH v18 06/11] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 20:31:19 +0100
Message-ID: <20261226193124.1454905-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
References: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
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
