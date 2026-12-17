Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504796;
	b=kJu88mvdD6KVAsrzPD6n64ECuwZkbNBJD4TNoGe/F+iZNL+uSNy/lCbMZfsbnx1M78xu
	 dDDCMksnCjymEDQetE0Iqcuy0ivIxMLMiOCQO7TADTnZECCZeorKKdFK4JAuqT0ArVe28
	 +Te2Bz5aWJUAIU6jfGK1o6uXcz37VFCUnM8GvisHsOe5RSJbJfCATUePa5vzXqFiEd866
	 RKAIPlJr7jQyAUGe/LzLW+eP9yr8iFr0el0qa5lTbilY+vjCo5A619AjUI1zSZsLczQSt
	 e2VIHWXdAG4hINOmbCx7kxc34X/18P3mz1GIdJsSanIqMiMx5V+tAbCuAJCg/tG+g8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=iM/wDN3pgF0BnnD7AISE+yuzxMbjc6dzmNpUefMOQ30=;
	b=Z84nUi250wkDZYEUoAauHnGwnkFigtaoouBXFJQJrhDMf0jVzbpqYnVJ++xoX81jm2e5
	 FKzET12ma2b1+Lc3tHmUSIFA5EkcQUA1mxbCaoP4kgsWVtqxjxaJF3MQg8dlM3PN4oS/K
	 ZAiwRcFtuvBbBANG5S8vOWjnWH79MW/lbq1ayKEHr5q0yvsuwp42LrLwhf7ViXs63HORE
	 zAGy4AsftlsMecxeQPDboAZca3C6LlGZ7gohzWvbHcmVlfY1AGcXfmxZYQPcKfbvYcpvZ
	 zlu/OKmUbKOqRZvbNQaiU87OMYzQQITivGCVo/2anAY4cPea1BBNPdugYMN2HO/H+rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bqFEs3JU;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E32B606A32C
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 10:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E32B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bqFEs3JU
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so6352905e9.1
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 02:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797504794; x=1798109594; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iM/wDN3pgF0BnnD7AISE+yuzxMbjc6dzmNpUefMOQ30=;
        b=bqFEs3JUXxKwfOcoxBV3xW5MBgfCEbTpodcMVx8Zxr5J4a5HwFzcW76POjKF4hkuz+
         0PX4zbiylKyceVb1udXeD6Lsums41NLOEUvWKAPZFEl2+38YPEgAV25xagtk+v3f0DX6
         jOJvapqZ0Ry+66jNOKiwApXgWelYBhkENUvxttctXFNTAizPZjRj4p1EblM3O7R5LH7S
         fg7w2UMRHg2O9TjMFPPaghncCOcVuezquXQFihuDbc6QZ3Ymlix5+xvDqVDd1OwPu0Ps
         J7ELhn4OfRV/pxpDrXLAkpK7bDfg1EnD2AmXBnCDennCkUbbZP0uXelTxfJcO5WeQLOZ
         wKQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504794; x=1798109594;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iM/wDN3pgF0BnnD7AISE+yuzxMbjc6dzmNpUefMOQ30=;
        b=FOwETE9SkiRdmeifteUctBNu5ZVPFC1yV1PJCKFsB6zBtWUG7LVkuIOuSfP9IEkGII
         sgMkgRLQI/IEcfnzIjU1qZcYivWhk9DTXDDbiFJqlT19v3vtsspTpxqcuZhmh2q2FiZz
         s37GMgTIWHZgriDA5UU5/jm3+kYgtgpgySSr13b5on8qpDdr/8phKv4mwvylmjYa/BaO
         GeUtiJET81tRPiSngLNjyMm3XMQDzVgPtDVfTOdZEqKg1tUXUl/056Z40ylP2LdqB1OW
         AvbWbWL9V8ZO4FmOlxeOYEfAs/BR0o2gmxNdfEIPxA8JJA6XPKl+yYD/a4gnsmBpslpK
         gYrg==
X-Forwarded-Encrypted: i=1; AL+hErGvAp0/cJ5XURlM8aJBbw8p4mTpOWYhWngh1DxESiQ8iOJiJqGBksEGnHTPKlvG3imyt+haYJrPE7QFXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG59sGPLZ1ZoZEZ50ePRcz8Cy45hM83wvj4njc9u4XGyukP5Ht9
	xRiXvdb16DbrrtHjJXcCsI41tOSW7jjCVA65LRQ/EH3cD1H/xmLOzzcyB2IT4C6J3D4=
X-Gm-Gg: AZFdTZfGEyeh/8mumqZ2x9o5TACtIru5O5YC3HHzBPQvgaupo9OOREy1Y5bW6JCw1bG
	o7hcZYq3KFTK9PHbriIGk1qkD4dz/9sb0KubW4pVbFTiyl2hRV7v38UTwQ/nNpvC1aFSeLefnbh
	Zs2T2xCJPukA4ZPY5Z7GWpKtjAb0wdOfqt8LMUWG4fF/5cfdgJzUQT4iFeQH4pKYOC7V9xMSfvf
	NXwNVcTNchIOi+mKSnVhRAuBBM9NNoqQODxqHwap7LL0LLa4k/27psUOJEq8kpyqu7oMabWzvpR
	ibffOKRMW34WLqdZUCfvIgu/WqwvomTsXMyxrDSO5a8AukFEqDJcxSR7x2TvNFatvVdk/agfeai
	Cy+kV9pIcl8bVHE4aDXs5FuQeqEH4jBqCNw/cVQj6jIP662LnkRe2llm4lkAvoHktDObxuz+N8N
	VCGBt/RYvAkoCtH9gwYvENZv628af0R5Lg3kvQmpJ8BF4qga3Z0iSsPbguxTSh45yX5htMvVt5O
	hkwXeKCklZpboWBvMOufbpHYxCBBzArYAeP1OhZ5qblYge5SCVByDtvvmkhmULnt2l9SZD4vawk
	If+GDV+uIms97drckYen2rhDqH0jn434npMfY0Zq6fpHFYtWCtqgtbxr/5eOwPhlhU+4
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr28241565e9.15.1797504793610;
        Thu, 17 Dec 2026 02:53:13 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm14343606f8f.44.2026.12.17.02.53.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:13 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Subject: [PATCH 0/2] ASoC: meson: audin: extend register range to 1KB
Date: Thu, 17 Dec 2026 11:53:04 +0100
Message-Id: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIABC/I2sC/yXMwQrCMBCE4Vcpe3YhWbQSX0U8xHSs6yHKri1C6
 bsb6/GDmX8hhymcTt1Chlldn7Uh7joq91xHsA7NJEH6KPHIeRq0stZiyA42jGzbTg5xLyGn1Id
 E7f4y3PSzpc+Xv326PlDevx6t6xchfQUGfAAAAA==
X-Change-ID: 20261217-audin-increase-reg-range-251420a99609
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1052; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=8jLdGN0gzRJyQE4xJ1bBlloN5oF9i9lNWcwSQuMPNzo=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNnK+0UtWYwuN56NcnbVuK5+I0Zx48LtGXnpOR8UD7iw/
 9rL4fS6o5SFQYyLQVZMkYVl+r3fBaVqD40TThbAzGFlAhnCwMUpABPZZsPwP/XpvL1RB5bpWjdz
 BofUTEpxX5Z7W/++yc2nC2omNrFvfsTIcO94AFP36fMzXI+GFUs92dsg8bJ73ZTcbqOd3RG+G6R
 6mQA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range, not 0x148 as it was originally
proposed when AUDIN driver was introduced [1].

This work has been tested on 'broonie/for-7.5' because [1] has already
been merged there.

A big thanks to Martin for the help in gathering this information from
the Amlogic team.

[1] https://lore.kernel.org/all/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com/

Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
Valerio Setti (2):
      ASoC: dt-bindings: amlogic,gxbb-audin: extend register range to 1KB
      ASoC: meson: audin: extend regmap range to 1KB

 Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml | 2 +-
 sound/soc/meson/audin.c                                         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
---
base-commit: d4ca287397a87eed6b15ee2b744f647b927fffae
change-id: 20261217-audin-increase-reg-range-251420a99609

Best regards,
--  
Valerio Setti <vsetti@baylibre.com>

