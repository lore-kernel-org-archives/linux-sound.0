Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286712;
	b=QLkDQN2zbJGq+TBnuSjYCSUfvPBgaT3Yl+kP0LI4UfmkC6iPj46wpcYslyoA2LJi0ExJ
	 uJxoQ4WO0UYFaz9GMSQTCDBRzmHMtzdDLL5xo7z4meX6p8od9/IFZDrD6FkRSlvlKh4vb
	 DQxjhxv7KFLoKdTTDVm0WvOIkCu65gbqTaqgkFs7RtYti08YmVqrzLhSAMAVbYS+qheaA
	 9CRAfiUtlTBwrX07RjZsdfNliG7ovLFil7xlI0ZmM6nCNhHMgfsjIz57D6e1dl7O8y3so
	 G6zH2xKg4R8IStNeFojf20rz1svVB6Gfzny9lKeZ3kTclrV9zE2R8xuFA7DHpUDR0Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
	b=gkD/nhTPBdiuqrIKKUhdfoN7k/opJoM+BHAyErRZS2SPDVz0x+mNNlAWGL+KuAM3u781
	 IxipmWmpAG+D43ouZighT+YQ+nzCDyDClFrmJEwKTrGoMN2pt4y+xU/UR9eUflmZ9LmmP
	 VJ0AgwSnT7/6Pp0rKvevMYEA5phzf0ofgsVKIJng1t5PHAB5DMlj6oiUeK3hmNfUx4zYE
	 oBoZkHFGpWpUqalZ6/1dp6LSZDAo6ffjC2rezZK4LvGKW0gwATSCp3mgeiNH6T1nuH6EE
	 fA3c6LeR0Q0o1rYVa6egpSI4pTMwGd7OlKWepkkgG5xXl1NZSpnoR9dtMh2tYXWnJ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlZUp5uz;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F47E606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 12:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F47E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlZUp5uz
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so26961885e9.3
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 04:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286711; x=1798891511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=PlZUp5uz6baaNq+770Rmzj9sclI1lUa5KodprL1gHiNljdFgfi2ZBx1kj0qqVykyye
         cLKVNSI/kXPpGByzJAzJAsAEZB2hl0yJ/FCbiYgQBAtJIYy1j71XKUnf0GIZfILcwbuw
         gew+wB0tQAliC6U9BvWOSbPMZ+o3e8Te6uAQnqQFCd9ey5P4cwztDskdZIjwD1Zmn39f
         y4vjzZfMwinPW5GPKTJLU8PUw3IPs7ei9JIYqUjlRU7vr7R8r+ymrasecpQJWVQSC5gu
         getNrztI+Tv+0tpsSBIzkuwYR6wogH//7gprBq1l122FHW3waXc7/wmhsivVXlR7+DMB
         7XcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286711; x=1798891511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=stkYR/N8P6iHA4vdd8nYy2BliKsIdICV1GoNmGxt5IIS3X5XykYi3stdWCAsJ2GFyD
         uCI0Ectyt64BDtzZRQHW8r1ByI8wtQ5xHthRKUzNfsA9EE/5E3Jg1OaVwPdD0x8vl1Qs
         A2AF1z4bEGxuNQxV4davb7/mBh4zoKO4muSuJVuK+dtc1UrlxOCNxUUgg5Kh2hsQEF5O
         bA9NLOU90iOInerpzuEze8eB3OtqVc9VwZHSBVNxI1wlsLwWKxD47Gq/Yn6nU18Zv11h
         /yE/jKW/mGSoZekODGRau9RZbeDcXpGkLH0qXinqSkwH+7U6o0IoGKSowjdZckEgRYo0
         jMAg==
X-Forwarded-Encrypted: i=1; AL+hErFfzSvhF3Ki+xrB3OeEvgQ9x/HD6XgWUkVeu+a9ORalEsTmbCP2IHoCARa04z+vDSqq5kKgykkIgEOOkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBI0ox7iG9GH8FcKt9FdhWc0cWOMbcFkVi1pX1Nms29KlI6NwJ
	tu5pp0uCnqtWTRPZClXG0/FmLVPbAfq7QT9b/5nAS1p5Glz7bSbMo2Ed
X-Gm-Gg: AZFdTZfnKWEdZBdTp1PK35sv4axnZLm045Sh7adDM0iHBwnaBY8pErrLHJLGSdHCVzS
	fblerCQErWXPIRL88WAssu1Ac8v4eJ/kU2naARgTZ7YDqJu4pMIZ6nYSYO2ryZ/nvuJ5uyxYGAU
	wwnjRECNpAOyJesU7WIcWrhgkHlCx9WygcXxG6ZVFZDCCL2goOjWrfygDUEam/ZIndX0JQLpiM7
	hhfXD7e29kCa+BqhjRGAzM22BewCYmk0pV/kgdwAtTGfc5EhaRNmzgiezrGqq1f34gdVsGXWySg
	ejmWh3wn+HBOy0TWudl7y0oNE3Fl9Re3KPReSXhTlU1uksbfZBpn0H2CbVLW2HZyQ1ZrCswzxGE
	Q8HgRmRIZ8vqa0SGO4EP+N3gJhGQIqeG+SfA9K9lRYLCnAUqCOEhmHrnbL5dhNpr0AyjOKPhWpz
	zbjv4NOon4MS52+4d7ta+MGjGsgF6gM1hbTxx6ZwwcszIWDu2n4aC0l62qIubYE6hLl+UI5mCck
	iTvgqK6OxtKuUoEW6dG91I8ZkDMfhhTrzWEQ3PM5hFPBfkcyZ4O/4PeStv6MtuYUr5pYDd1u7M2
	WVPWcc2d9dQ3Q8IjW9SYFjWNvWWaLfy6+y9z87q9kQ1HLHsj3S38isuTSel7IXKsyAait03FDbf
	/NKhgeaIbEQ69NHMiCUWhhYdeIQ3VmU9+vw==
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bdcf8b222bmr262906835e9.24.1798286710830;
        Sat, 26 Dec 2026 04:05:10 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm235401805e9.4.2026.12.26.04.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:05:10 -0800 (PST)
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
Subject: [PATCH v14 06/11] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 13:04:05 +0100
Message-ID: <20261226120410.773986-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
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
