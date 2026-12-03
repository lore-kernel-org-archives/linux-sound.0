Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302063;
	b=oUP38rcQiDGqR4ck7F50XdUhfbXI2BVohxFNaRbOttc9glBR97IvX2X1PkEVlTZHJJce
	 bgRfeXlmLSa9bx+yKU1VfG20iV5CogFXjcbqpy5UUj8vFCZlCEHmKqoSU3M3aeuLjQuD8
	 zcp9VBw3aTZvJ6eR9UFIUVzT2qRIXOgzVCTZdCGLiejuopVEx1cNtafZqxr9ez0C3a7sS
	 ypCk226xV6R1DOJHIjnjzsBM1C5c44JYSXfXoQs/ud2I06ym8y50bydP6Bs0SgV0e7Zif
	 G/avdqxHCvizZ+xxQ8feF9kvpj7RkzRxZiJiRxOOIxSWmFwoPHuv/WtSUCe8jWuYv5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YNu0EvafrzHxrrCp3PkXBWZQHW7taJsfmj0v+JAO0wI=;
	b=DaATeMFn55/5q3UN9fgsmbArqIcDagEHnPUp59A3aKb4W2hCt0B3Xc0YkwKKTFHC1tsp
	 0C11xD++ayfmQ1l/EHc+J7HOd/4HPZMilQ5uvfs+qLUjgIEeT0M5m6uXuRLL0k5I6wob3
	 +s4Ok4mFxGkHaGC3OLQBLx5jZor2WQ2jRLNRsR+fudZKwA2RtLgWoNtSzbRn1H9xj1+nf
	 hOjuN020350gb1Bdu1vDWg/fq55Ee2Fsu24KuBQ/XxeGddSQoLGSo2xKX+5as3+n51UzI
	 E7X+lpEQ7ye3mpCUkbf46X/sT/7aZY7ovdgU+3Nif+ategQyhX7KGhYd6wx4f4pOsMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srHY7tPR;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6262E606A336
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6262E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srHY7tPR
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so2383467f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 04:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302062; x=1796906862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YNu0EvafrzHxrrCp3PkXBWZQHW7taJsfmj0v+JAO0wI=;
        b=srHY7tPRNf3zUyetOtiGFHVwiXPeyjl9xQ9A8EGnZahXZvA/UPh4YGG8nnFrxWAt3D
         tjDVwpfG8OgPJmAu4OkKrbOWGmKq35hJWCLcgttTgYshNwCYpNlwa12xG4PxHR+BnUrG
         fPbee1mnQrNxNpxfULrzh94+UL49yii3HkQ9OBGmJDBV7tQePbx4pGCVoqNqhKr6tD4I
         EHg4qL1EGJ/Qz9OURrOsmoulr3RoCGy1zduYdC4oNWrilZlWElPzxVr/Bo078VzpCG6S
         qI6jzjW6YEZCat6hMxCaTtpuqXMEHADNpL//EbV0RwHnAJ0ehHTvVds4S82+LyaRuDFW
         u6/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302062; x=1796906862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YNu0EvafrzHxrrCp3PkXBWZQHW7taJsfmj0v+JAO0wI=;
        b=QmRinTv5xbwhfUtKBpNqfQ2QtjCX5oH82uaqCZXLe6LJp/otqwV9rrr4YNndU86E4T
         tlAJRIcOQpswIswAhGPD0N3Xr0iO8gge5lWDki85Qxnd/ydATIchcpe3BGB+aPD/KKDP
         XjtAQF3w7+NHhvJV1d3L4L6eVaLoTBxMjvQc0hTXO9wE5o3mLnUNnqMqYSJBqmq0e3Wh
         ZPYuOGAeHLAkXYIQERcAMcOgZj523b19FXh5ViW+y0+mn6/vzsgD8V4wgxKPIpyeeIQY
         knEiVIgm+7tjOxvbY6UbIvJTh32ItdBSBh/ZwTCrjXuPxtDOhh/r/L8WEIVoNmKxE8ra
         r3pg==
X-Forwarded-Encrypted: i=1; AL+hErF0nPq+D2kPH5R16Hkw93WCAf0zcAYx30zwRztTQ9GNk20RoDrXCCXR5UhJ/vVgGwPZ1DttXWga4zLESA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+3iU1nh6jtwSU6G015da3PwYYcndcDFMhK4VLKCbyeEHsaViDl
	FpasoKhc+u/a9JErYfW0ka07ImdN0/KI1ZwgoeQtK98bhp6+fbx3Myxzq5mFcKej
X-Gm-Gg: AZFdTZfaA9BUJeCyJSWDltPG+xj+A2M0K0gQ0LGV/39UlgLTlAIOmiIvloAqH+N/zje
	gGDtPKTS7u0BLciotIM8e8x9z4uzRr5ug3TWoo3+a46+jgT4hFLOGHj8KH0BVQh2SiDYo56Etuf
	mOmGWljudfb09xn8wqrD/vC53HHUigylrcT2JvaPLxz2gEGsIFhXZM9QdT0idHzoUv5cxxqPos1
	cbg8NGCl1Tswe5gi4TW9ViTx1XOkPEEYl0wSCBLOQrBS2O5ZdFSGlO+V4O/T+bwpiYy4tQ35vPX
	H6WypcyPsf+9zJFnXAZJ0LIwAH8CNP3Fg5BsfZ5Zs1UkaDzpoERZHSBdGErRNDtBZbrMLYr+513
	2oXvF32IcJoII8On4oQLzNJO9QdM2zTrV5ExtVshG7HGJfKWLiKBkegeJiplKlbELB5Jbr1pLTz
	bJaSI2H9V0892lTAXfQDh8Y7Yv0DIxG43s4268fspG4h9jM/vRBc1wW2m2l4Ye5HzrhOEk3OyC9
	WNVEbalMiJem1MNaOoUMZuwCcNSpnqL1Y3LU0SQgw1JavXSUO1rraM4cX9kFPFYrQqeSFlnZUCo
	F3pLht2EcFMTsx68ZbnCh4Y/7ZlFdbaqXpg=
X-Received: by 2002:a05:6000:2990:20b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4abb0e46a25mr63334154f8f.18.1796302061886;
        Thu, 03 Dec 2026 04:47:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:41 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 6/7] ASoC: nau8810: Don't reconfigure PLL to the same values
Date: Thu,  3 Dec 2026 13:47:32 +0100
Message-ID: <20261203124733.2101884-7-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Record the input and output frequency of the PLL and skip programming
it again when asked for the same values, as nau8822 does. As the PLL is
then not programmed on every stream, hw_params() selects the PLL and its
prescaler itself.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 14 ++++++++++++++
 sound/soc/codecs/nau8810.h |  2 ++
 2 files changed, 16 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 1a309d5c7454..a27fa63a2887 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -561,6 +561,10 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	struct nau8810_pll *pll_param = &nau8810->pll;
 	int ret, fs;
 
+	if (freq_in == pll_param->freq_in &&
+	    freq_out == pll_param->freq_out)
+		return 0;
+
 	if (freq_out == 0) {
 		dev_dbg(nau8810->dev, "PLL disabled\n");
 		return 0;
@@ -593,6 +597,9 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	regmap_update_bits(map, NAU8810_REG_CLOCK,
 		NAU8810_CLKM_MASK, NAU8810_CLKM_PLL);
 
+	pll_param->freq_in = freq_in;
+	pll_param->freq_out = freq_out;
+
 	return 0;
 }
 
@@ -772,6 +779,13 @@ static int nau8810_pcm_hw_params(struct snd_pcm_substream *substream,
 		ret = nau8810_mclk_clkdiv(nau8810, params_rate(params));
 		if (ret < 0)
 			dev_err(nau8810->dev, "MCLK div configuration fail\n");
+	} else {
+		/* master clock from the PLL, through its prescaler */
+		int sel = nau8810->pll.mclk_scaler << NAU8810_MCLKSEL_SFT;
+
+		regmap_update_bits(nau8810->regmap, NAU8810_REG_CLOCK,
+				   NAU8810_MCLKSEL_MASK | NAU8810_CLKM_MASK,
+				   sel | NAU8810_CLKM_PLL);
 	}
 
 	return ret;
diff --git a/sound/soc/codecs/nau8810.h b/sound/soc/codecs/nau8810.h
index 6a7cacbe044a..33cf0d599c17 100644
--- a/sound/soc/codecs/nau8810.h
+++ b/sound/soc/codecs/nau8810.h
@@ -273,6 +273,8 @@ struct nau8810_pll {
 	int mclk_scaler;
 	int pll_frac;
 	int pll_int;
+	int freq_in;
+	int freq_out;
 };
 
 struct nau8810 {
-- 
2.56.0

