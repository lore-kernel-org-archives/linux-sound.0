Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916092;
	b=WZz2I6hK10Xc7J0fIEvL9unX9GNBCHn6t4UVRJxY/150WTJvf1RdFjVQjTMAEw9CUGiN
	 UKyrJ7+tfFQDpinxFm2n07PhWe9ieIM+Gh72XO352kFU9Fp2PqpohTl4gK2mgQ0RtRVMh
	 a7XyREi5dEtf8TYDdP2AeJSlGqtzMAmq71t0aPHgnU7fjtiks6fC1f9Xa9zcTkJyojVQp
	 oOVTct0CJ0qT/VLE2LOFJ75njDo0GAoZzTVnMG/ZZOCoyjgZPssKM0uU25THyV6xh3Ms2
	 +p5HH1mm+1JW8VpED/HuxdpHKU859xwfXkvQMuShf333iJ3o/O1urW89SbgmUr+zvqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wnxGha+qENb6uHrSpLeI+Tm+bq7LzjwxhSX6lReHLUQ=;
	b=bp9T0AnwLemGsUVIlYRRymdCP8nxaefEm3HS0q/CYpcbyiOuEx0aEe97GlKSZImrSZgD
	 cp6GXXqsOMW6sNnFJjrDHcFYrHwY2+5hgeDCaemzgUHsJ9Zhmn+Wuzsg6tLsTnPjKSMzA
	 fEqYL043YQDIzuFHAVVNWazKrC5QflcI099czsqKn9fMs0qmJZLkGbQwIVIiA2rIh2D9W
	 eKSIBLCAIFETZiKdLIe+td9ziFgZQGFCa0QW5XrQNEP44hnRSO/eatdyygWB26UhVdB9+
	 McukTcCqXTKvZrZlbk5GfSXvSAzH/efYOD6gRZCHZGNE6C0YyNRWhlcZ+8PXTNnbzBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3a7ouUe;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B35606A31A
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 05:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3a7ouUe
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f59c999af7so3429305ad.2
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 21:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916092; x=1798520892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wnxGha+qENb6uHrSpLeI+Tm+bq7LzjwxhSX6lReHLUQ=;
        b=e3a7ouUe8YUDkjyU3uJgaF+KZ5MDB0K7LJBk/yVK+QkaceW9Zr6XenTOn9l2+Y7bNi
         z75avB28ehPFpPKwVjq6TstS+N790eKlSjHh+sxNbdkIeqhR6N3/ob3fh7AIqBPFrHSJ
         YLagufHspu42HAkzEWeZU2s9UrC8hcQ9ML3yxy4vXo+FeIJnnykeSHHAIHn7xyGRO8iu
         OQrgbGRd7B4MLHtt3rrAyZIQmOtHKkF4lI01z6bafLXvhAGleAEeA0k00Ew+K6jqCSw9
         LFQz0HeTnMMT0vquHPfvyzGFoRDNiQwSiricES/ixFjm+qbaleg6aqtf22XQPHffBE+q
         AsPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916092; x=1798520892;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wnxGha+qENb6uHrSpLeI+Tm+bq7LzjwxhSX6lReHLUQ=;
        b=egQuvoE0Z6dPu+BfBFZKjje8zsqtWUsxk8Z4aMJ6Yk3Ga08qAadSAtPU972/edBX06
         NudRMereidDhXwfy47oZSeO3UelfL1DuzqoYoctY4XJ8OnxnkZMnnQUFeV3DjJdT3ZLd
         vEJjnBOJYdwge7JSSBsC4DUlcoPAZY1IBsCoVdHM/foVJdnO380Vt1A9btaQjA+cibr8
         7qC3V+MgWoX8p5Se2z0lv/w/OdgAkVQzmIhdbnworma7cglydO+7IEStHneKmoRXju7/
         3p0PN8eL/+QBZJwcKx8hnMyKda8YDXKNzRAxKeQAlnt5WPGgun+OwnYZRqcW/TsphxO3
         Xc5w==
X-Forwarded-Encrypted: i=1; AL+hErFASaNNpNiTs+tTCsSY7A9vbX0cYjoXMmyI6WXODeBTjn+0ZmonGOKPT3oFum1UcYrV2Qth5YqMMWLoNw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEUII//iCDiS/sm48RG+eTjo+EeKgUhE3628d0rMsh6KJK2TH5r
	Et0lqrFcqeXfQCviutStI3IPXNb8rSlLDUbQ8MC4sFZR82jHQrZ5Iz8x
X-Gm-Gg: AZFdTZc45P+bGnx4O9uwTX59qTkl5E/UMrH1fTRuVMkh7chlAZjckSYHjHl2FSdYE9t
	nFm6vB/NjQpURnmoS8fDwEu0bOzoJpKN4pMU5M0lBwOVsIIa7M63B5hD9IkcErAPpRtUNILO94K
	8t2pCotMrIWe2EJjS2N9tQJC/QKfqhBjppZeeR0uI7vjPErTRtod0wzJsuDKKG3ZmebEaHrnUnB
	wkkO6BOwUnehRemoaFLU+QcuZNnzF8IemuDdh6DAyhKzfCkPPreLPyKwRmnCmKEfnPCN2IgYmYK
	pG7Tfz/eIQLFGW4LbEWymCGSBdpyv4zJ7dhSHQYGk7jgzGd7PcaI4AuiAmZ8mHKtGzAwdEBWM0w
	IPofwkrdsXBp7AaVccXid1d2Kdl7AEjcggJWZt46Nt1mu9UFwJ9I1TQrumJqnaTsT4oTiAP2uC9
	/7/eu24DPnz+Umg4pT+bwNJ3DX1TO/IebgGItIE5AON2kfV51TpqOnOaWk9/uB5qSyK1/10vEo0
	2QCzfytwriCjP7rO3uXjR3qZF5tS3GzR3JhjYBbdXUHtV4+LhO6SMD3IeeKvudfa+2o0wDPSXPX
	61hXhI6hL0QxPYpWsIkg9GqO/MLHO42JIW8IVTbzucjfwEykDiz7kuqN/DYd2ErfrET2A5b9/ek
	yQ7z4fLbjmSVVs4ijfGcPkgQcfsbexE44hh7sCTFinBhW7QxEW9KQOJUmagkkTy/E6o86ekxjOq
	3TU2RmgcWjliI=
X-Received: by 2002:a17:902:fda3:b0:2e9:5ed2:c3a3 with SMTP id d9443c01a7336-2f772334770mr7575115ad.37.1797916091665;
        Mon, 21 Dec 2026 21:08:11 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm27892765ad.35.2026.12.21.21.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:08:11 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH] ASoC: rockchip: rockchip_pdm: Gate hclk while runtime suspended
Date: Tue, 22 Dec 2026 12:07:55 +0700
Message-ID: <20261222050755.42282-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Use devm_regmap_init_mmio_clk() to enable hclk only during register
accesses, allowing runtime PM to disable it while the device is idle.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Compile-tested only.

I also considered managing hclk entirely through runtime PM, with the
regmap in cache-only mode while suspended. That is a larger change which
I can't validate without a board, so I went with the smaller one here.

 sound/soc/rockchip/rockchip_pdm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_pdm.c b/sound/soc/rockchip/rockchip_pdm.c
index e60cd99a7905..ad9fd2fa5ac6 100644
--- a/sound/soc/rockchip/rockchip_pdm.c
+++ b/sound/soc/rockchip/rockchip_pdm.c
@@ -601,8 +601,8 @@ static int rockchip_pdm_probe(struct platform_device *pdev)
 	if (IS_ERR(regs))
 		return PTR_ERR(regs);
 
-	pdm->regmap = devm_regmap_init_mmio(&pdev->dev, regs,
-					    &rockchip_pdm_regmap_config);
+	pdm->regmap = devm_regmap_init_mmio_clk(&pdev->dev, "pdm_hclk", regs,
+						&rockchip_pdm_regmap_config);
 	if (IS_ERR(pdm->regmap))
 		return PTR_ERR(pdm->regmap);
 
@@ -617,7 +617,7 @@ static int rockchip_pdm_probe(struct platform_device *pdev)
 	if (IS_ERR(pdm->clk))
 		return PTR_ERR(pdm->clk);
 
-	pdm->hclk = devm_clk_get_enabled(&pdev->dev, "pdm_hclk");
+	pdm->hclk = devm_clk_get(&pdev->dev, "pdm_hclk");
 	if (IS_ERR(pdm->hclk))
 		return PTR_ERR(pdm->hclk);
 
-- 
2.43.0

