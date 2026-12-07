Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643829;
	b=xm5YpW5TqVMJlawANzUva2kIdwrC5rcY/doPW63xrtOsUGFtySHLqoKz8bKjiqa+J3ug
	 AmOCbcvAugRhH09l4lZHU4ZKhRXfkJSORnHULspe9JMOWRRFh/XgTrV8O07dh6I0BLhdN
	 Z+AWhPbHyZNIrEQ9x/N06IPZUiso1p4qUlKZKP/Y1366LFtpDJxEsE+FDYyRF0Z4fpx4i
	 Rh4J+Om8InSrNieIYag7h3/7LmHKMCPOWsERYsfyg8Q41F5nWuxiIltXsjXQdVeTRPK/5
	 rRpGXL2tJmIQdI/Rf5jfmeKTrpvo4/pVwV9qcx1bb0lXKXlSYeKwZ1aBnwPMbd8pHvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HQUH2ADgi/87a6iLSxpW2IEH8HUX0RaSl7ARadXesgo=;
	b=MFhJY9hfiIoHDfyoDHmRNaJDekp3Ue5pfcYacuMlo+svBS9XkZ1NJzQa9lwwYtgDeFaZ
	 /zBQTxZ95MZklTT1hyJo8C8zgbBNJGk+rYy5zhuwjsH/HEjY3TnodQok8UpHYfhXCgUAs
	 TXOM13qvAZpBtFh2c8CmB9cG6qGctt8gB5vuymWosyLdsw1l5JdTcFLmlY4uAFN6wWmhV
	 uFF1Zt5bihvXU5zgLYS73Y9rYSVit/9jiJJoBto/8pzw6cBAykkvn4UYaWujNqWmwzuwM
	 7llMMqbMynCkW61Sg8SOEmhpTtN1LrcDEM54/Ozn4XRrHUPIhjUrcIIJU0itjyo4OsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0k/qnVg0";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00281606A326
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00281606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0k/qnVg0
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so960798b3a.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643828; x=1797248628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HQUH2ADgi/87a6iLSxpW2IEH8HUX0RaSl7ARadXesgo=;
        b=0k/qnVg0J5F33R+X+jWaau4qysdjp2zg5iSMCFf7VqjJu/vTuSLOVvlBr1EYU7ybz2
         sugs8SywptS4uw3Mx0u6DOz4vyNGMIi5BnpF0rUCl3C2TqIgzILjnP2UXeGxrvlM6FbA
         g6EYXjgdK2ZIHLsABWzrl3Z5PIb1MOk5jwWzQnE/JSHt2e8bHGdlSRF+1r3cNmWHtr2f
         TTv717x/sERk0/jDoNAEO5R66JngzRtMJtLdGTWsuIT8xWvTPzUXXKf33L6V2Wy18bMJ
         8yT+Px7l3fTzNr2Ru0z7W4E2tMUvrQ5nWnP4MnzWbQntuMQzAxiII4wkeFedEa1YpBZ7
         vlIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643828; x=1797248628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HQUH2ADgi/87a6iLSxpW2IEH8HUX0RaSl7ARadXesgo=;
        b=ao2pw5bAKHd8p3LUCaQznpaTCyd3okYiTjoucXrITPxNJYF9cSoEhEdMMrorXmddSF
         MOdFXczb29o5HVuufOeXF1AjB7+BHfJa12Rmj5/QracShWAovO5qhnIBsIyNMxU2aZGG
         0aHpRrPEa8gjr2T86hgZv4Pk+tGLacZX9tHzL4wd0v4NFv5dWWZpvv4Hh2uQie9imTA/
         Zy0smrcwQ4aNDmSUbaQ4rDGQzFn10bKl8N35ZOLV/Mi8d9HA8k7Yj/NI2oKkr/El65qq
         M3P25uKLGXP+NiZz9y0Y2IdB7I/rCHq9ve2HcV+DBhF8hqIRG1eg2Suk3UOlFvj5duDR
         TrSg==
X-Forwarded-Encrypted: i=1; AL+hErHRs9NJzKBLaURBHOojQlfc2sAfgr5gPi/kSJ/HTtOi8Zu14vRk034kDU0m6b0StVP3ZC/BjRxX+Vc39A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHaOw+lj1Rke3oL59aEJZ8PmI8ZK90lbhDBGC+eL7HplqB7V7/Z
	LwH8Le3o7to3V/TRx3CWy7kQuDWu9kiF92yoAHJQt91MC/0fsNIZVm/l
X-Gm-Gg: AZFdTZc1RKuNoBBrMMss0A7E/f76wJG87MSSYgmuv8IRViEuTBCA1PacItQBDDM3OEn
	4wUAT9nmiVdvEHGUNLNmfGrMjAOA19Uq1oZeSScn35Nfs9Qpe0Ll29gOsmLpXMhiHrRo8ERzC2a
	8Ho7JbpFAIaxwdI6cWYBE1FYtcE7vHPE9/s8fZ5qSdILp0lMCK1+yX6nybP/5W6AR4c9I2y4TSr
	D3KN3Zftmgq4zGKid20bIdySnHcl4ylAz2GuCXrGMut89qkBGn+8hQnNwwWTJ0slVERGxv9wMVV
	SzfnMMMMQ1ker1VrJwj1yRNLc6bHn0RMJIKmy6EqBavhJmZfdAKUlrHHwFgsFIEZQ4Qq31tGWJy
	5zWnmCsyjd98G+s4pOrGzzlrO546ZN/3bjk3NV0WiFeBxxrfca6eEHddIEOL1bYgq8oPszg7h94
	JgbWykyVeIKGESyvNbHSAq7vfmVW1hkqSzmRYDNB7nSSXE4vuFb5TkdscaYPbu2volseG4d50XR
	BjNOx3LXcqXpPplDTFQJVeSEfkaAXHJKERg+dVQqSlLQKQn3DvcrbHsL8urff8d7ENLG+vjG9xC
	1fzcXU53QOsyVYOgJgr8TThE5gL6JvAtBPzgQh7xQc5zM/vv50OfRaWhIfyTS9Cod20zN865JBy
	M/IFeJByCzi06lKR6bB20awX6783eQvEETXlwL6jTrowS
X-Received: by 2002:a17:90b:4c4f:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b5e064ebbcmr9615432a91.42.1796643828111;
        Mon, 07 Dec 2026 03:43:48 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm7574903a91.3.2026.12.07.03.43.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:43:47 -0800 (PST)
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
Subject: [PATCH 2/2] ASoC: fsl: aud2htx: Simplify probe error handling
Date: Mon,  7 Dec 2026 18:43:22 +0700
Message-ID: <20261207114322.491638-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114322.491638-1-phucduc.bui@gmail.com>
References: <20261207114322.491638-1-phucduc.bui@gmail.com>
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

Remove redundant error logging for devm_request_irq()
and use dev_err_probe() for devm_clk_get() to avoid
unnecessary messages on -EPROBE_DEFER.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_aud2htx.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/sound/soc/fsl/fsl_aud2htx.c b/sound/soc/fsl/fsl_aud2htx.c
index fee8da3f3582..b12bebf2f105 100644
--- a/sound/soc/fsl/fsl_aud2htx.c
+++ b/sound/soc/fsl/fsl_aud2htx.c
@@ -212,16 +212,13 @@ static int fsl_aud2htx_probe(struct platform_device *pdev)
 
 	ret = devm_request_irq(&pdev->dev, irq, fsl_aud2htx_isr, 0,
 			       dev_name(&pdev->dev), aud2htx);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to claim irq %u: %d\n", irq, ret);
+	if (ret)
 		return ret;
-	}
 
 	aud2htx->bus_clk = devm_clk_get(&pdev->dev, "bus");
-	if (IS_ERR(aud2htx->bus_clk)) {
-		dev_err(&pdev->dev, "failed to get mem clock\n");
-		return PTR_ERR(aud2htx->bus_clk);
-	}
+	if (IS_ERR(aud2htx->bus_clk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(aud2htx->bus_clk),
+				     "failed to get bus clock\n");
 
 	aud2htx->dma_params_tx.chan_name = "tx";
 	aud2htx->dma_params_tx.maxburst = AUD2HTX_MAXBURST;
-- 
2.43.0

