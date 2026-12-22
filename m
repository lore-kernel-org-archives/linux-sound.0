Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959117;
	b=KLllrMWxIDHcBrzYephq4XBxIEBJt8eYZ0m9Tt+C9K078fViqlLLL7wR16/ERt+rPs8N
	 zqWBQ51RcZCP19/oZO15eY60L2uvyMXdFicJ7gkuYkj5DCqxOZ5vz7TRJ/ab1rPdBI9DP
	 /koWHObUVKYYb5C/zVqU6ULoN6ODDsifpbAcr/iaD3A1wSW2lGDq+R06WpYnaA1NkrPdb
	 ifwQnGTenlBFqpzwgF8YTqTNgfjH2qz0YYnAFKreeem25Qax55+ScsK+xflDYqSfx6YPD
	 LbS9MCSLrJ84d3B+DSfXzToCbxEPdKHJ593Mt5S2ZbLtVX9MiVjwMeD50AGbusPJDCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dlZ/bpHdrYKl2Us8AO2uHlgO65uxRpUm+J4H6wFBykM=;
	b=CzE6DeUVK6EUDnr4FlRJH8x46CNeZGQINAZoTFrtwF6kEwCoN6Aowl0LQe7N2/LbQDrc
	 grcungQ44dYwau7hFugGfN3ZlJRz43lgMsE2aYtHGqTwo6apxLv7BVJnuoDM4gQWIJTf7
	 cKDDFimNR3zHl01yH/ChGan6Y62nCJPBsxRe/v/SQehSpi0YsZqtD2TS7ec4tosc0y2BV
	 +8lA0cosi7/kA7UpgjCA79XT6rMyVYNylHSPKAi2z2JL2DTeXTI658v0TL/qLr+4UR9a3
	 k/wukvNd2QMxl35KwdDVPIrv8Zly39GEUcoNG0iOL7aaoQcrdev7StkJOBNrL/cYqlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OUrT30Qf;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77E7606A33F
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 17:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C77E7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OUrT30Qf
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so9798905e9.0
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 09:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797959115; x=1798563915; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlZ/bpHdrYKl2Us8AO2uHlgO65uxRpUm+J4H6wFBykM=;
        b=OUrT30QfN7GaDA/YB0kXc2WMBX4v4S+CJzLanGILccdU6WxZzcBulHhhIFvP4PiwdM
         JzpxDJgGSzbt/5mR/bomSsTBIaMICrfg2NdhLEQ1PlBQXysKm6lJKThK31DphSExx67c
         RrjkWrG7kM2/ckzVSCbF/QzNSk3zQ+B/g2y/oomcPgq3EjQt6JAwWnh08vyBHz8AKtUd
         sJ36X8zpUHzPyYwqpe5X6j5x0lwaf4reQn3qPVEGtXOQDrVgO6FFyi4Xaj0xZCpVuatA
         wsSHCfBjieZEu2N0K2LrRIa3O3y3IizjDruGYxzyhT8mU9/hcW5m/xchxMQCkogaEPN0
         AJ3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959115; x=1798563915;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlZ/bpHdrYKl2Us8AO2uHlgO65uxRpUm+J4H6wFBykM=;
        b=ACbKi22mhoZ97kfY11ttO8QDX7yCBwzemG3FpmFxlFhkdJsVyNkzsK6W6GFkvI90KQ
         2jPZs0zVm3TUxjY3qHP7yWOXdAuw3eaiz7jb0rX3dxsi3HgsgoKxvdCdD6DdAuheLcBY
         Kz86RPyMBRawNhleCG6++0VJXXV1TPnrzz0veWjErNmORwhmiVNwSdp8HYhh/lWQamsc
         f8bgzWi/m1vhhtS921azLOND707AknEC3TUu/ebYX8XCLjnxKsAm00Lr4JfrnubaU6eL
         lfVuKY0SbH09Kk3PNUZLVN0tW3sloo1s6MlOV3pc6+fenPRa2Hfh5P/T+p6jRjIA5Lih
         ExCg==
X-Forwarded-Encrypted: i=1; AL+hErEI/QO642TIkGAvEsC8ZO881pM+klaDtPZH/kRly9AW7SkDgRobERyUyp+rdL3Cec85BhSTcx++7q0fdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuAM1sDvrmGzu6BaZiVU5dTSrjOnI9F4tb9tpTNJecjFMQJIhF
	5Lt3QF4vhrY8QRqtNw1VQVxpQ4WvtV/HgNQaeyN6TAgEKNN5zlFuQyq9szBgv0XpOg0=
X-Gm-Gg: AZFdTZc86M07Fw0RCJhWJ2wPO5pWE7kBBpM5bHSWIhntjCT61S0wwyroYbY5ISa42km
	UPppor1pG9j59hs6ORVl2j+Cs4TrrFoBmGo5f08Vrpg7Xi6HDuvCF9cPfdih/0lIsUMo3kZ3ZA/
	gncMn1ebVZYX27FeXl6akSgFLyVq3q7UvnFxhOy2Y09Tb/R/NhSHlio5yRz4dKMTa+xKW6Jg3fq
	03wr3jtAy0vQtmBcL/trgCfncQtsa0da0HacnSyd6nl/72ye90lvbcNck8smFowc7KipXmau3BI
	sTVg2DRptUgfqChkw3bebTAIpAtM+Vtt6trp73mQZvMDWU5B8IIUycSiEBVv09wtizxKR6lGxRZ
	SqGHPAV99uUFUhi9OlJWlkNLIvsyXi9Qj6jde7PjSQ/jyQJjl7WOsR4FP91gKDlSPSXmg3SgEeh
	syzR+dWFXoO25S+RPigjyfkNniCVjoLDMx2Mha9Oi1ub01au8gNjvsFNThcywIsC77WmVZwLMKS
	2NxivMGAoytgXb8ydL3A8pXJDn8A17DRX1cUJJlZDck+3YLQeMOO0y9XSw3xCs1K083chUrGq9r
	XvueYO1uc74lha1KD7+Mb5h5au+eNcyK5zB/ea5h9rtU/T4=
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr49938155e9.29.1797959115083;
        Tue, 22 Dec 2026 09:05:15 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21368686f8f.19.2026.12.22.09.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:05:14 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Tue, 22 Dec 2026 18:05:05 +0100
Subject: [PATCH v2 2/2] ASoC: meson: audin: extend regmap range to 1KB
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-audin-increase-reg-range-v2-2-b2a3fafd59ba@baylibre.com>
References: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
In-Reply-To: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=916; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=WIZu01LMqKvtqbzvEjmOkiZVj8J4zvJWQfD3OQIoYhI=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlaa0/8lmSQyrSZfmiCz8GaI9FHMi94bmeq+nU8ftKxh
 ba2143SO0pZGMS4GGTFFFlYpt/7XVCq9tA44WQBzBxWJpAhDFycAjCRVmlGhk3WlvfiNawF7/68
 vDk2wN+KvezgLf40hgWxZ0MWTL90eCnDf9f0prWlhdmfb5/QzXly9pCLk3ByWc3F6nrTBcnqoVV
 rGAE=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range. Extend 'max_register' to match
the full block.

Fixes: c8874647313b ("ASoC: meson: add AUDIN driver")
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/audin.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/meson/audin.c b/sound/soc/meson/audin.c
index 808e7d4fd31a..88532dccd976 100644
--- a/sound/soc/meson/audin.c
+++ b/sound/soc/meson/audin.c
@@ -120,7 +120,7 @@ static const struct regmap_config audin_regmap_cfg = {
 	.reg_bits	= 32,
 	.val_bits	= 32,
 	.reg_stride	= 4,
-	.max_register	= 0x148,
+	.max_register	= 0x3fc,
 };
 
 static int audin_probe(struct platform_device *pdev)

-- 
2.47.3

