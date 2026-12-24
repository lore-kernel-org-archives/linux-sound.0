Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156315;
	b=QR5c3BkHsfnyUQRVRrUwog15f8tk4SVco+7AqDzQ/AZR23BEaHP73+KD3+T2aqEpIqXB
	 wcSma/9HM5qMfBYYAL+xElBodtU1JdQ+aZ0ExeNlGggEaqIqoxdMVN2cT6iqWXx2WB5c5
	 fThIwHkuwu9XNqEYsFOmr3r6aRy+3eylte29+SJlZHOh58cUwzrDyJod8OfxwKx9BZE4y
	 RO1K24wNIeu+LMrbHM1hVUe/AsSMkQHn9olh2dbEMbAT45T0G6r1fUmad4ccbnJiL3F5G
	 MFgN15P/DpkcmBVnmKR/4lyj7UshcJzu6zAXvlaXZjCYNyjSTKyxzSuynIrxtR+DU2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sRWjgP6Qjwew8FrCR8pKS1sd5bVDz/R/1ieg2b2Nklc=;
	b=OTx6R7tlTin5EOpkrmr/0Kpmy4vrpGrvO0hNMwBC3wvQHOmPgjNXn2ZazL938UbUJ3WM
	 3LaXAspPPQ97s2SsRs6pBdoNjSI8jithoKNncJXvVOuhZ2GFVW+/6phulSeFMMBzjUu9o
	 Gba87VLW63UJ00kX42oU1/FaTL2hDVmgMs+v/oecqk1ooTFNOMEa2sGEgKiGgJ/r4Htsi
	 KMXJtrgA+zOJjVjRgjagiLIS0AmTmaKpMWMRz6O/mHFIr0HHKxXdbYB07N4UOYbMXhic3
	 zky0++couo22DLz7UXWBvAfMdYstYWggfERc9H3sSIo3MXeA4Q9ijhHAZwARTwoprzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DoTD2yJg;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637CA606A324
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 23:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 637CA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DoTD2yJg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1867526f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 15:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798156314; x=1798761114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sRWjgP6Qjwew8FrCR8pKS1sd5bVDz/R/1ieg2b2Nklc=;
        b=DoTD2yJgA9fVXtAd9pZoM23n0xFGVX77TMeu0PlUU5aLxV1sb+9uJ5SW5qWrkKMoal
         LmbWcOt804t7AcUw8xaLC5cayW58FEMxzPdfGs66LUL4qvgfj//w1W8e0sXgG2fI2q61
         YdcPF3JQFa/QyLa/Xps1+EBYeZz6i0izP3440qXg49AnkGjffjV58/YG94S6HzTYY5+d
         WtCTy3W9WkQJhnK+XnYAARz/OV33/YK01giOJlkQb4Gpb8lydT7cclojRPlIHJ9cqOeh
         dp9G7ieiqftae5GleZgJW4/5ju1NxJ5UGCoxVcxjEyICwdg5DgL6QLZ2TV4R+2feZQXS
         Gikw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156314; x=1798761114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sRWjgP6Qjwew8FrCR8pKS1sd5bVDz/R/1ieg2b2Nklc=;
        b=Glu67dE5bGlVWWpq+4uAM99kpWVpxuSK5qHioINAb1PwVollxSK1Q8GmyzreJqEg/F
         aY7NLbTTA0TYLuaZGFwV/WZqQ2tmaRcOqtRwlZXC9qh6RDzzfNZh04T3AdrOC1CG+wVL
         qED1ZExUxUtJZhSUQ1S9kfHHuC8ppJt6LC2oMXKAcw4wFLcY5y8pw/zVBLv4q7oIUL64
         GEukH7TD5nDF1dwoAvqwNr63vFlEJU2UdLErT5WY3fCQUPf+q42GN0Rr56uT98En1e33
         5HP1zoA3GA/AzCzc2qArN9ZBcI7/wHE6W7dn3BeisCw5l15WOJ4YgIHE283vjDYFg3+g
         Fl4g==
X-Forwarded-Encrypted: i=1; AL+hErH0gId0GIusJnwcbHC9+qVlcjjhvCAdH/Koq5VEH2bRiM7XMRNoBpnnuMDDLZyqFCyH5YRi1oOAVCH5Uw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEC6HljwM/xx/1AtXoATjf6JZV/dCkYyBXccWvyUCXTcgW7I3cA
	royeOz2wQmArmenGO2bG00qB7BYSDazNPqkw9zmo0tfSWPOM9PdzQ2MT
X-Gm-Gg: AZFdTZdRq8D2LDovvaE24MqIqj9brwTQ360+91pL2n7v4s7wvBwrQZJ9Rrw18FlTZUH
	CuO1D1X5ThMJp0tQY0Z/6FYqO5ti5/wNqhLemHrGBMo342BT5My2JwPYR4n3+SOLwUq9jBHutak
	5bAmSETYt2b8x4cr5sWYmhfMq3tX5r6Fr45BefvBKyMuYB5gWmK6rFKXJ0lsn+uZUDfRZlj9Ocr
	Araw3EZXeS+IpWR+Rcx71aY6jnzoH6lUdi7KBqnOnGbxT5TcJIW98EHav3kz6iAXWc+4zMahVOQ
	28vrMvUvmviKtbmnRBZXxFelv1PN0+76PgznJqry6KPUbi+OW1AfiJh/QfnrGca4yNhgI8E/qsy
	AQMOmiqSg/d/ElG6WWIdYhLqUL2wZgf7Z0Jhnto4m7wNZ5zu63nWIR5Rtls88tQ1Is2sgh0vn8H
	wGnrkZ1KSW3XFfqnx/v/++1usyVpCFEMHCmj4z6ca5PZy1jRrIUV6JEnHKS8xdqoqxmMcc02CBa
	kbbIlWO/wJ5c/jW5SIw7Lzuk36elmyYeeLY7bsjQQKAtCfm10cfYU0ysNe/ja7Ijrg+mIBpOviA
	aO2pICaKewctrVPOcfbAd2QxBAQvNvbEGUIeRVzKchgQEXUBQfnRHynJurBw7I3UVaL/Q0RJtVj
	W+dIz5QnNfe7Zy0uQsaMTtdVOR790BXS5YoU=
X-Received: by 2002:a05:6000:2507:b0:4f1:580e:44dc with SMTP id ffacd0b85a97d-4f1580e47a1mr840572f8f.41.1798156313796;
        Thu, 24 Dec 2026 15:51:53 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm18208705f8f.10.2026.12.24.15.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:51:53 -0800 (PST)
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
Subject: [PATCH v6 06/10] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Fri, 25 Dec 2026 00:51:26 +0100
Message-ID: <20261224235131.607267-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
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
