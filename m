Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728306;
	b=MYRjzpdWaehRE5WITj7hN+3WivTCLeyCUimQUgUQaULmO+5QIAjYtRlcg5fiIzZWzyAF
	 M80RZAXQ/SJyQXcbXBubublQdCqFig7e5p+HaywTcZM0stG0BFrq3piIcOpPV8orlK9Mb
	 qRxY0koRERLsjJO5DjBRPrPvFaaCrrgSqX6GmLg0Cqw9AZstXLJqMjO1RWz7m/4qhZnoS
	 uI7+WuIdyWJuFtGL/l7xDT7mGgslzjF85M2ap5xCEsdMBbcmJzJP3ukRH4FTGuShGRhOE
	 +ImLtSMs4nXYbGTKHlfa1NWiNSOXL6Vn29Dfy69b9FPAXDuCysn7Cs5cHLvgS9G/94g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SN/6yLDjAyOoRElmZJi0DaV5zb/bis93aa/vzxqstWU=;
	b=UL3YYe0t1QkDaebujTYJX2kKkkHns5I9Svse6em/0TnCjM01r02fUZu1KOayFsjilNZp
	 5t9fraiGT33bL765VkMGAiY1Yu955awyvCs/vAGiLOsQ6/BSw7Cza+bTQdhakSPGu1a0P
	 WVPXJ5BSVJHlf8tP1yxVnVUUVVT9RJz8ZXwC1T/LvdHBu2klbUFq94EIQGWnbz7RM3qWP
	 5nG+gxdspcQfX6W73FDcseIiYWLZI1B84btiZTZ5dUCO/933DSfiCYVUQK/mFGrJXZj5i
	 PVCeioyt3Q+OYJtsoP3mCiGDkaY2o+XeIJwSP+84jNW4XcerUnS00NV8kN2CGdqEdAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ho/BJ0I2";
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB034606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB034606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ho/BJ0I2
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1946666b3a.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728305; x=1797333105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SN/6yLDjAyOoRElmZJi0DaV5zb/bis93aa/vzxqstWU=;
        b=ho/BJ0I2GdhGEWS/7od+/oLqHHdQzfdY0mhcWs7T5oqvMxnU0xJOEA9urYnnsZjkkY
         NJBmOYq2X0BY02JyYKnrnWKtPspKQtRNhEMeiaVmBf7hdK23R9QgCWYaGkvXoPbLKt7r
         lAD4Umx1gyU29ZP5dQClKiEwWBFcBkKL0fG1ja89IWL3t6ftWCEySFZ0tPz8eYiGt33t
         XfnVt9pDbZeeO0CPbxKV8Syn7UGo5u1xaZh6R5/cAp3xhqX9sJPdyVBl9s15FSaG9Q8E
         +9SJtbYzXaaXPMgJWd5JIQqqeqfAbgpu6QLegPL6HoR3D1lWjRBr+Rcbz82xt0tySXpf
         nKxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728305; x=1797333105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SN/6yLDjAyOoRElmZJi0DaV5zb/bis93aa/vzxqstWU=;
        b=GoMBPP9Q8DamdjZkMc6lOlE49rfNGnDEaNjtuYsImlEx/3pvsWjYU2AGK8J/cOxl7Y
         UapBFFYsIQNRuhmjxC+qUaiD1ISTCHce73kCZhwqk2aSlBW8gFQdi1XirB9Pd8u0wDAr
         FLNcQQTwvMpPeCrUE8wEG9qZ0lrEBjXj8YhZpRbvKxcD4gjP5BPY/evOqWixLlEas0zy
         DLYd5RuOHV8DF2NK2Ukma8TJYmTb0YRWqxIo7gu7pET+go1F098qYAuQr/vxtNcwL8/t
         QXzDy/1SyZtjDrMra6/R2hC0Yj+osm9CPcqHC7+fkd3fT2hS8zthUFHcGPlc42ifUAHs
         Zr7g==
X-Forwarded-Encrypted: i=1; AL+hErG2nXg/Gmgvh/hpVoEa35HCl7yNTrW0ldp+XK/W7Xbsdw3KpKQrPbn1C1vqlRZzySkdd0TSA3MkNmaIxA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGKD5woIe8m3unnO8xbljZhgszVMcdaZ/nix155wtn1UfmzinRS
	NVhtF75j1mT6XLGMhZwjBweVGP+zNp6gxOU1y7qYhsHou2BfB28Ex5GR
X-Gm-Gg: AZFdTZfPkWGiyn2TuZA+cHjduGL9bmGfHQcEb0P1XDwtEmYaqtyqHROAYE1Um1/Mhci
	d9/hJ+dhfLAgrfYLigcRgEyyUPQHuvZn/JP2n/jgS9Vu5ArhGAFWN1L0SWwKDQn6mVFBFadHYKb
	jCtLbPmz8oZZizCRT+A0Q4rLJTUS3wrJGjeNLnPlpXz6u5yDIxOxUcdvFsUCBPTFvCyxA32QnzR
	auyPeXVSiby3JUmZhZdYqrt1ueURbEUkRGM6YnrW93Wwf/uHv/M62Yb35NdGrqZt0QLrgHDl52j
	gXyMRuF8jaRdv6Kbw3A6goCIxSMujbJOBiC1EwNLjjrbwvb4zgu5QAs8LsleAAcgUHZCs1dufuF
	BUImNGGSDpdWX8hMW3jJ7jwTqPE6lCmcjXsgSpx7lkhVHD8OgSiZnvEnKgg11nAq7iSgSVean8D
	FxMZUKUKn40fEug4CdGLMAUvu3zupLseZ86sKTYHb3SnhOmfJN41dYZ3m1uEYWFLusL36N1bcSj
	KbU6qKlZgPvs09yB2ZGCBDpBTk72wVSgiRdKWQ20TVdc0MKKhPsJxLYlnWbzhsQQN7WHRoAlg4S
	8MWz6IraX49z0qVMwL8VDvEst/9i7QqFq+xcMyDMJZLkqPDosJvekpKA/sqET0gD844zTACRytT
	+geNwKYtLvlAGgxEtRdvpy/aNuTmzo+wsUEKHfPwF+mZyZLuhVsKiV3r7h7GFhrB/og==
X-Received: by 2002:a17:90b:5866:b0:3b0:9deb:d994 with SMTP id 98e67ed59e1d1-3b5e06887b3mr11627750a91.64.1796728305256;
        Tue, 08 Dec 2026 03:11:45 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0daf71c7asm4237726b3a.47.2026.12.08.03.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:11:44 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Chancel Liu <chancel.liu@gmail.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/2] ASoC: fsl_mqs: Use dev_err_probe() for initialization errors
Date: Tue,  8 Dec 2026 18:11:20 +0700
Message-ID: <20261208111121.58855-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111121.58855-1-phucduc.bui@gmail.com>
References: <20261208111121.58855-1-phucduc.bui@gmail.com>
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

Use dev_err_probe() for initialization errors to avoid
unnecessary error messages on -EPROBE_DEFER.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_mqs.c | 31 ++++++++++++-------------------
 1 file changed, 12 insertions(+), 19 deletions(-)

diff --git a/sound/soc/fsl/fsl_mqs.c b/sound/soc/fsl/fsl_mqs.c
index b171120952aa..d1a91b6f217a 100644
--- a/sound/soc/fsl/fsl_mqs.c
+++ b/sound/soc/fsl/fsl_mqs.c
@@ -262,10 +262,9 @@ static int fsl_mqs_probe(struct platform_device *pdev)
 
 		mqs_priv->regmap = syscon_node_to_regmap(gpr_np);
 		of_node_put(gpr_np);
-		if (IS_ERR(mqs_priv->regmap)) {
-			dev_err(&pdev->dev, "failed to get gpr regmap\n");
-			return PTR_ERR(mqs_priv->regmap);
-		}
+		if (IS_ERR(mqs_priv->regmap))
+			return dev_err_probe(&pdev->dev, PTR_ERR(mqs_priv->regmap),
+					     "failed to get gpr regmap\n");
 	} else if (mqs_priv->soc->type == TYPE_REG_SM) {
 		mqs_priv->regmap = devm_regmap_init(&pdev->dev,
 						    NULL,
@@ -285,26 +284,20 @@ static int fsl_mqs_probe(struct platform_device *pdev)
 							     "core",
 							     regs,
 							     &fsl_mqs_regmap_config);
-		if (IS_ERR(mqs_priv->regmap)) {
-			dev_err(&pdev->dev, "failed to init regmap: %ld\n",
-				PTR_ERR(mqs_priv->regmap));
-			return PTR_ERR(mqs_priv->regmap);
-		}
+		if (IS_ERR(mqs_priv->regmap))
+			return dev_err_probe(&pdev->dev, PTR_ERR(mqs_priv->regmap),
+					     "failed to init regmap\n");
 
 		mqs_priv->ipg = devm_clk_get(&pdev->dev, "core");
-		if (IS_ERR(mqs_priv->ipg)) {
-			dev_err(&pdev->dev, "failed to get the clock: %ld\n",
-				PTR_ERR(mqs_priv->ipg));
-			return PTR_ERR(mqs_priv->ipg);
-		}
+		if (IS_ERR(mqs_priv->ipg))
+			return dev_err_probe(&pdev->dev, PTR_ERR(mqs_priv->ipg),
+					     "failed to get the core clock\n");
 	}
 
 	mqs_priv->mclk = devm_clk_get(&pdev->dev, "mclk");
-	if (IS_ERR(mqs_priv->mclk)) {
-		dev_err(&pdev->dev, "failed to get the clock: %ld\n",
-			PTR_ERR(mqs_priv->mclk));
-		return PTR_ERR(mqs_priv->mclk);
-	}
+	if (IS_ERR(mqs_priv->mclk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(mqs_priv->mclk),
+				     "failed to get the mclk clock\n");
 
 	dev_set_drvdata(&pdev->dev, mqs_priv);
 	pm_runtime_enable(&pdev->dev);
-- 
2.43.0

