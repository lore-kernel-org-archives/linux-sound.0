Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643852;
	b=urF8sbz9ZoOcBoOX7sd5xC1Lh/sc5PbvPQ+NX+27WdNvgicQ5C2RSKQ0lBxcuFGFmbgD
	 m2kKccyupKaElKm2gHP7gONPYNHJ5W927j4ZD4er/sHHbU03O+RhsB92ay8TPDiUvqauf
	 X9RSl5/wydWXMOVhIDXK4pmfBk+RnZpa245B9UIty1RGijDCQZpq/K0zktGKFTyKEa3dY
	 ezlBW5IPVvNsB9vZTktupPUhHl1DgoASmTcaYV2n+yJ1xryYsWXuNiZ9XajFTLU8jbj3J
	 Fx5bDSfYrMXUlZ/TXYqmo388obYg1cP7dkhnxhK4cV3AHhvMsPtBonqCtH/7LQNlgIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5V+MPeFo5O3bjOKAd7fteOO236iVYMZE+qeTVPoZ4bs=;
	b=YIaV8YRSl+Hu18GnjJML0ovpNLTc7O2f5KlFFjgNQE5t5jOFEpcTnua9YpO0t8XE1uf5
	 JSCZj3WJvR6SKSJpAKX3dRx2MO44iFLv7hH2tL9x4kiiVFtyjoZafrNHCVCE+op+TFwiA
	 7gO9ljJCNbFQPE10NHtJu7h35fozQUPfqdWHVjH7gWhp5qeAZ6ZOHbgSgTasuPQ1AquVP
	 //8Thrvq8jtP4L9uScq1aQi3n4HG4A7AEVo+fkFw1czajc6ZA0u5eGfyfi67lFY0sqtq9
	 H4Leg7nxNQ2vwhbk0fqjt+Itrg2dEmL/RNPyuAMh9eVuQj4BcUEioCkD5zPDbYWZTZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZAFkjYY;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92EEF606A326
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92EEF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZAFkjYY
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f06ff94acfso21155415ad.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643851; x=1797248651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5V+MPeFo5O3bjOKAd7fteOO236iVYMZE+qeTVPoZ4bs=;
        b=dZAFkjYYf2pT3Ph/BFmyzTAKziKalZUk0e0a1PO2XT4Vh/vvLurT5kbF16CFRoKZ+Y
         RheRi8mj+SYFs0MmcAf4kfYBpzUejFJf0qeRwBOYjCFf47vjPp+wqqkBVel78t0Yb18J
         csc7TjOwyQH49I1JBVyQRJJM2aEUPg2TVn3J1WU3et33D5JZyZMtCcO9vBj6JQIpQcGk
         DdJFsJ9SovHDpFbN24bdmftSGJpa1vElnFF9DB642NEUQcJjrAbR8l206j0BP89x/UFU
         OkHuSXWDqCRIeg+mg/HCagNsW3IQ06ptkvexH/VU74oWhHU/BZKWi3UMwhaae67W6upX
         YiFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643851; x=1797248651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5V+MPeFo5O3bjOKAd7fteOO236iVYMZE+qeTVPoZ4bs=;
        b=Ut8T/0WTYsjDjI7m+KPzoxSC3rxMBFStHha0U93Wbse8NDCTJcZef0QatzSoHr+MeU
         dCicksOGWd5OVvk1uyv1LurI3uvJcMJKGjJyqto8HcUKN7CoVD6ApchLvUgEHBmg2qBZ
         MOyoqECTFzgSDFi0GEIDlBLNRuSEROlH2u4my0pqOY8IjppGONEiwhgcskGHDSBZlHzW
         nLPdPZcxrnKIvkU6L9xBN0dfsqrO5dGXYMuayLau2ie+uY38XASsuGRAtk6FcUIz7ZKS
         tWy/13UqsU+HHs91W9D4paznoaC9G4ZHkq4l3pc7mMPhdPbrhxE9feWYxaWe8IfQbfQg
         Hj+A==
X-Forwarded-Encrypted: i=1; AL+hErH9Z/pjxBLR+1Rxo/3DE/sdEf5smPsEp2FghvJk6INk3H7Rps0aD8gbkvD5pcvHSiNCPdwVZfqSB1q5Fw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGI2fL4rzDPSsmwC4mM/U7fXAWuF1Y+WBGjm00ex/8P7vtKPaND
	wI+f1wwfl/Js1aQJgP/6Eq1wRBJHv0IQo2TUtGqp0SbjpycgsHHHIjXq
X-Gm-Gg: AZFdTZfGPeWvURzB/YynBCJ+iC0RAHIUaOo3ySvfMUbAY0zUlmfkKnJvHtZdGZsSYFA
	n7YTRSrd4ArAbgLs377NMJYvBYWjgUJRP67YvQI41RsAkOu7KYYOEE4o5r761SeBpb90gHk6tpA
	FukuLq8mmeZW8ujm/zTmpF6TTVAQNOiVdIX8jcI7evTb99uzwrq06ZgB3/Q3OTZkEO/cHtvrIiT
	mtyTqsFNxet/MClpCG8+7EFjatZ5WYGDjz2r8RPDt9UhNhjPjm4z4IGp6ITivzOEyEYq67F9SQh
	OraCub3Rxw7eRDW287K4ZzBwN3FQ+QWe98ghkzPzJYcQIryKTNcDHF3gLghYGMKctFMylAeTt7A
	7Lw9zhqvLBkOYxBCcvotuyX5zbCS5aXxbPglIih/oS8RMcxBkvTxRn+bB3x7gnyZq3gDreI1uhk
	wXcSAbNY4Nho3GlNygmtghDGp1ufj9DHUjfgMg3ROQbRcIsq61RcS1cwfJLMWVQBHMYv8I79fxc
	o0ckwPidqrgvuylLyrNZ9w4pmrNi8QX3z61Kv3TpdYIfjf/7WFxlNd5b+mqsFBxGgg+EU2zlz/p
	3vvwjMxHxx8jqdxcNZ3Ic5YmVRJT3HOjQKXlcFOB9QUUiPeGv0aHej5nI03doyWkg8JMrVS8bYY
	rF56CbmQ5B7WZVb7eBGk0KmFDzZS4vkxrgMOd2cXj4YmzpyQfNzJTEs1NpiDBbaxFtw==
X-Received: by 2002:a17:902:ebc2:b0:2dd:ad73:5b68 with SMTP id d9443c01a7336-2f1ba16ba1amr90243895ad.24.1796643850816;
        Mon, 07 Dec 2026 03:44:10 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48522865ad.1.2026.12.07.03.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:44:10 -0800 (PST)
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
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/2] ASoC: fsl_mqs: Use dev_err_probe() for clock errors
Date: Mon,  7 Dec 2026 18:43:52 +0700
Message-ID: <20261207114353.491662-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114353.491662-1-phucduc.bui@gmail.com>
References: <20261207114353.491662-1-phucduc.bui@gmail.com>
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

Use dev_err_probe() when getting clocks to avoid unnecessary
error messages on -EPROBE_DEFER.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_mqs.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/sound/soc/fsl/fsl_mqs.c b/sound/soc/fsl/fsl_mqs.c
index b171120952aa..d916abfa246a 100644
--- a/sound/soc/fsl/fsl_mqs.c
+++ b/sound/soc/fsl/fsl_mqs.c
@@ -292,19 +292,15 @@ static int fsl_mqs_probe(struct platform_device *pdev)
 		}
 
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

