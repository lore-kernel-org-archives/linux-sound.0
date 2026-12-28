Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456498;
	b=b2dXTm6KipdgMn7IIDD/uP3tNQtXq9x/mgwRAfVJoQpX8T8OG1RvuGOeSw0YMFCJhiMz
	 wXnhDBzi4ia2+2EP3pm9K0mg9ctTSWaRqPxdYkx+N+34MHX2LnZlNyX/MRRpPwbXg3+1m
	 c7rlAdjyHj8Xls9jnKBjFeo1+hL7D0ANbvpX7coDsJIj1JJxYhXTKd78Bo6Y0SJkDV1o1
	 3krGXdh0mQ6gNDeOtPM6MakRxVq+6OLBZ/+TAzkLsrFFaGubAlV9WRp9x9jnlzPC8YQo/
	 ++pgknEFF8EoYXDgnHwFaxUT1Bi7rhA5T9TUpg/9ksIw4MWie9GA6TFNo1kxXAiCV4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WWfk3AYGwAXuiz3+84/PxT9slkkMBd5aJiKz3W16CiA=;
	b=btq5SIB1//XmJYVOoHNhB/ogkZ7N0zCi6qa7onjLO4C1LlFBEWYhLo40fxf82TVV8HYj
	 KqmcK3plpYbpMLhXY2RT4sXGsJW2YDFuKtdZ4/6CjMyaH20VCWY1ernL6o1nIa/n0ksD+
	 /RX9mIERz5xO9wRZiH33iXpjUx4HiYG5srDogqosFCTD0TFHmEKroHKt8q72Cmf80RdWS
	 zpamPD6rR8Mrzh83C+8Cx3KjjhafPeoUrfm1p4x6aMsGlcCEUhI0ALFYeJYR99Dm0Z+3B
	 vtkLSQtYgXTWt6AwrTHAv2eXEqpxqg5JmCzol3lpEvbfH2+aukbGbMqF9zdaQfciK1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCiZD1FJ;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ED6606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 11:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76ED6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCiZD1FJ
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso3527193a12.2
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 03:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456498; x=1799061298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WWfk3AYGwAXuiz3+84/PxT9slkkMBd5aJiKz3W16CiA=;
        b=dCiZD1FJgv/YXNfBge5sV6FxNFQluwghLpVk7s/16blX/Sn+bxjWYthhqiOYhaT2Np
         J06oDQ4ZfIfIDgjFzKyUYV7RAlqXn/Qs6/OyAGwI9TNJ9BNHYZITIOI/Q5yCCSSqpQMZ
         gA3NG/IGoR9XWbCyXTUksr0L8kgvbfVjwOoJH6PU1xvu+Zz2ynW+Dj+s2aPdPW7Ae3pL
         Th2EaHJU6/bFHYA0RSx1N5y258/f6Vr177CKh1fbfhE+WDUYiZ5WR7E6/F63/bufXjq4
         2q7l2WWyHs57X2CSobAroC+nNW9pJWbGyeHCnVLf6cCkkiRtGGJ/06gTHxjaXNpYBfMg
         +NkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456498; x=1799061298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WWfk3AYGwAXuiz3+84/PxT9slkkMBd5aJiKz3W16CiA=;
        b=2Eak76Un5g2g1+zOm2wkBL3QBJIwhtt0HmEL2tIwuF1Lmbtxvj82PY3iySEccB2+ZC
         75hhyzzYMTb1u+Ys8sKHJWpfxK/axI8r974pOVEkhgDCR9GxZzDitD0a33Jnz4shyBcD
         hvfZ1VlLbre4Gr1FP40NoKvC/e58Yl418SPNVQjn/TTiMR54fV5D7AjDnoGAvuvUS8Qb
         epfFLoe3bcBUE2AT112AJR2lyflf6Zn9Onm4ru+un4NTcoKDZZtplzYL8K7Mc73qOgOR
         6bt9IYoUWWwwPfRmcIvZ8wZaxrS4hTqrQsuGIzHHt9sPib2cIPzh11CzGeRlqkkd1TFR
         HSQQ==
X-Forwarded-Encrypted: i=1; AL+hErFokt1mWXqSQ4Yxth+McXwEHU9y/aQiU555xoqFSRQhQKak8Ttx6EaXIRCbSmLOtMogSA3gReCKiJz2gA==@vger.kernel.org
X-Gm-Message-State: AB4q+uET5iRJnt5yySg9LzOKR+3i9CRroXJT6Nz1wU1pvsPi43fgcLQF
	FZwWbfSyuLYNBy7SsyQMJQBkXn2zLGgANzimsObDmq3rSzpIemJ+ms9J
X-Gm-Gg: AZFdTZeUJqKEy0IhCY71WS7qloDnm8JDmh1JqouasflFVDgbsN07KbUMNpnVH9E+Qln
	HJVJZRRMXLP5xhxydUv/t4/G5RsO4V11DAwEHe06vt577u9aSdZvQEnNubTdbEzfk/bw3FY0MD/
	sRvm9jfHkn4BSH3qGTlLHIBIyl8gnvsqy2ytpf6WJmPIt2WN4z1d92t+c+F0jDDSCIyFoql27Um
	S7ncsEEYC+P7SjTDJ5bmrzXjlXCVfIPBQDiRrRX/4JZUlBm39UEejTWFfqihwQCuyeBUhxfuGED
	NftKiIiF7P8X75yeJCnlso2ZKqaxFtGBKWj2+1356/eNslyEIbCK0J2HzO7BggDMijB2DqyaCuJ
	uIas/8Lbpas06s311pE9mBQRXfVOO2iFg0Dxa00rfMh7nczF5T+dVHvcKxGRkcH604u2mq+J0FR
	4JtgLptsid73zFE2ukf3k/UCPUsLQnfnC4/CjT9AePh2u8yaUzULbgzqOC9zj/CZevulcZGgUDz
	1sbS8nOdWviqEjHqfVSECLTDM7Wd1Obp8dr4Br/13ryfkkWKF9KkVeotn+OKefLxXi5MeyArl8K
	COcDQ6UAS9aNE4tp8dcw26ehVi+nLvjSPEzZDBfvlSkJVvRZdLro7w17Hq88/ICBui1ONTZcix3
	ZmaRpShfZEAgt6e9a8CLXmkcpepdzFobSf1vqAcUbw9LvebBFZG/e/PLzUzv7pcDUfA==
X-Received: by 2002:a05:6300:218d:b0:42f:2fca:38c4 with SMTP id adf61e73a8af0-430de5e70a0mr17533035637.70.1798456497708;
        Mon, 28 Dec 2026 03:14:57 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm4472905a12.13.2026.12.28.03.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:14:57 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v3 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk
Date: Mon, 28 Dec 2026 18:14:26 +0700
Message-ID: <20261228111426.153806-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228111426.153806-1-phucduc.bui@gmail.com>
References: <20261228111426.153806-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

hclk is acquired with devm_clk_get_enabled(), so it stays enabled until
the driver is unbound, even while the device is runtime suspended. This
wastes power.

Get hclk with devm_clk_get() and enable it from the runtime PM callbacks
together with mclk, so that it is only on while the device is active.

As hclk is now off until the first runtime resume, set the regmap to
cache-only mode in probe() to avoid accessing the registers before then.

Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Note: Compile-tested only; no hardware testing has been performed.
It would be great if someone with Rockchip hardware could test this
patch and help verify its power-saving benefits.

Changes since v2: 
 - Add a blank line between the two clk_prepare_enable() calls.
Changes since v1: 
 - Set the regmap to cache-only mode in probe()

 sound/soc/rockchip/rockchip_i2s.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 0791045bb790..424b7c81361b 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -92,6 +92,7 @@ static int i2s_runtime_suspend(struct device *dev)
 
 	regcache_cache_only(i2s->regmap, true);
 	clk_disable_unprepare(i2s->mclk);
+	clk_disable_unprepare(i2s->hclk);
 
 	return 0;
 }
@@ -101,9 +102,16 @@ static int i2s_runtime_resume(struct device *dev)
 	struct rk_i2s_dev *i2s = dev_get_drvdata(dev);
 	int ret;
 
+	ret = clk_prepare_enable(i2s->hclk);
+	if (ret) {
+		dev_err(i2s->dev, "hclk enable failed %d\n", ret);
+		return ret;
+	}
+
 	ret = clk_prepare_enable(i2s->mclk);
 	if (ret) {
-		dev_err(i2s->dev, "clock enable failed %d\n", ret);
+		clk_disable_unprepare(i2s->hclk);
+		dev_err(i2s->dev, "mclk enable failed %d\n", ret);
 		return ret;
 	}
 
@@ -114,6 +122,7 @@ static int i2s_runtime_resume(struct device *dev)
 	if (ret) {
 		regcache_cache_only(i2s->regmap, true);
 		clk_disable_unprepare(i2s->mclk);
+		clk_disable_unprepare(i2s->hclk);
 	}
 
 	return ret;
@@ -783,7 +792,7 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 	}
 
 	/* try to prepare related clocks */
-	i2s->hclk = devm_clk_get_enabled(&pdev->dev, "i2s_hclk");
+	i2s->hclk = devm_clk_get(&pdev->dev, "i2s_hclk");
 	if (IS_ERR(i2s->hclk))
 		return dev_err_probe(&pdev->dev, PTR_ERR(i2s->hclk),
 				     "Can't retrieve i2s bus clock\n");
@@ -805,6 +814,9 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 		return PTR_ERR(i2s->regmap);
 	}
 
+	/* hclk is off until the first runtime resume */
+	regcache_cache_only(i2s->regmap, true);
+
 	i2s->bclk_ratio = 64;
 	i2s->pinctrl = devm_pinctrl_get(&pdev->dev);
 	if (IS_ERR(i2s->pinctrl)) {
-- 
2.43.0

