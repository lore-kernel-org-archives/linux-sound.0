Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989613;
	b=4H9geOje8aFdqkVRVqGEQzEryeli7QE8TrdibH7DHeyFHr1Q0dtetnsYlL+l6kkW6h3C
	 vWxJeQORFiuhkNJIAs5uVcXxLeoqU4808BSvjN/3XxSh4W9s50EOwONRoagUVWLZNxIUU
	 y181q4CB7r2KJXBPC282V0XhkkqEfHuh9tWlyABJOTdaGDvZGf3vA5vNvPYEZBBmYIYa1
	 Ib/64POvW/ohCuf4h0NrAmrxLWYskETENGgzilCLQfAu4qWL6iqUnLuwCC9zmLTdpxx55
	 fJVfQ9Tcu62L2nlZja4wCkBjfgNBsjK3qViWp7rsMAX1FODZuWO/K9kFLgDeFU28GYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uW+c3jkfV508JrKQEvSrkdoXge6Yhq9JBj4Q/m+IGYc=;
	b=dbIkSRWTBZzPv/NX+DdL9fxyWeGEu+c4iXJPldMYPYX6b0OeK+aQD++dZu81Z5/979UU
	 BTbc2j4aMzL1m1wnyOnVNtSzGcRPwbvo02iYCV8u2UdScRktvU2UP7nlb4xogx/fcx8Yg
	 FxIHqN9b/JPU23IY/vosgVaiRXCm3VszAoFKXKvKcr17IezmrFyTRVnG+mUm4WqnFPicE
	 Fef4k2DZbylblyVDQpiqJniF+7+VvbrcThbg7sLso1OjMzFDx1/kswxqeZ1BwdK+45QAZ
	 ITxAU2+JZWkadZqk+uLJ2/M/kRS+E+fS9zVQ5Ju8Fua9vWIbdYwdrEBcGbw/TqgMFZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yCKEp7Q0;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBDF606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CBDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yCKEp7Q0
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f066274caeso5091555ad.2
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 03:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989613; x=1797594413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uW+c3jkfV508JrKQEvSrkdoXge6Yhq9JBj4Q/m+IGYc=;
        b=yCKEp7Q0IlBnx6uP9gU4xvqf+FSr9c0O1CvO7NOGecJzz7VxokFLUcf/s9gDOw8RNj
         MKPTIfvMskL9hr/JOhyYuVqRiQrwpZEDYLy33IKUxSR1LlprmGLHxPLj/FZso0Eyk0ie
         dau5kJkRv0Potn7z+bPJZS+dpgl14qFVmQg1sCjsIdW/q7+DdmGfyiJ+qhzYJbGF8no4
         XP7L0JUdU8I+W1KZENTbvxJvtwyRKT+gAWIQJRjTUj71iHL2zP/fRIXq6a8PsWf9ZYxA
         JSNYX0Bc6kIY5jW5H5qwqiyoF6eO6GUY/62zg9wvnDFXDDa4IZnqhokB9bLM/NYFwoR4
         2cBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989613; x=1797594413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uW+c3jkfV508JrKQEvSrkdoXge6Yhq9JBj4Q/m+IGYc=;
        b=ofoLiRKbDwXCyNt6JsPbQNc2+00RI4Frs4jTV/tAGM85UCQTqs99aSzY/KIpeuC1aD
         Pi6Bz+Hsma835UdE4QUzbowMCYPvL26vAf3QSM1o6BeMzglWQy+JgEYCoa4smOpFeGRj
         DX7Q4jafPW72gIvp7e9VtLZvVOkczTQfayUU3I/1VSdpCWfYDNbqjbKzN4/zLfFkcSU3
         p8Er7eu5+eG65UxOw7gDVKKgGWA4E9AzEsMk2qY3J5l+DS1KhODyUrExXYUgapGLgADk
         NhenVgE/YoQzIEUmb/K4XU9Y6z920nayGbryuk+nEq11kwWYzDl8s9R6VIRP12y/5rfv
         2+AQ==
X-Forwarded-Encrypted: i=1; AL+hErEPQY090l/D8VkLWd8bnqVU5dDA7ZsBura7BAfnIls48g/IPTCIpx+ifvbNbcDqd+RtkX3M3dH9//Lmkw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+98tgsH/3T6oWEK/CHmFkHvB1h1cEn/PWih4oQ5B2AZvu/xND
	+tSEq8jOOG1IvArut1fPV1W0Dbi6ErUrrhdgqr0SfZoT6hrjYVxrwR1q
X-Gm-Gg: AZFdTZf9e8MV4VNKSOMIUgf9SQkNjFI1s5CbwoRP93nDF7hwLynYao5mTT76URLa8iG
	t8J1TllKJGM+inGCFXPfeUjsUxrBbfjo85gZqqZOwjS5Qs5Gzdcq/LVsV/G+IV6PrXiGtxZsDdG
	4x4qZmis+kv20rVeN4ICN+GlxRERNa88MwMJpM+fR0XirZFF89JShmrcyRKM9beUYRnDQZmGCG3
	okTgeJ5NSeCxxiZcekgaAiA/Alkpj1k9801J+XEiCKUcSo33v7wNPzgncEppeBxUcKdjxMn+B6C
	JijWUhdl08TGLO08Fpf/SS+5bc//lz1LqIXIAd+7sHxyYtcDzLPKPfDAqe019FjYzoj9sFPFM+o
	8AhWupL/hoojHCSVEi1P3uYxVmEx2qtnWEIQjSphHl1X8vEpAux/v463r8XdlHVvUaviTR08C6m
	KfKrQ9EjrmspVkz5uKvuP7FAGRXGXt6wdv/5uAlh4xD50yZX5t8JIcAJfnadiJMTXIH5oYpClMr
	IroGeacMfH6cBfvczNrji/c0WuwokfloTAKXxEfwOnzjAj174ClxorM+P1uYX4J9/myaKS4ZLZg
	XasExlF+AcW8w9zcMEO9TCH/LtmgK19lPRv+157NcagKobFjGwNpaDju8Y0oqKIz3Oy9M8SeCVC
	rmZDtg4AXvN62n9UvP4BdaFB/gxp8l9BdOXRyC26oBPUW
X-Received: by 2002:a17:903:251:b0:2ef:ee3d:895a with SMTP id d9443c01a7336-2f47bb2215amr24855945ad.59.1796989612912;
        Fri, 11 Dec 2026 03:46:52 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm16234885ad.20.2026.12.11.03.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:46:52 -0800 (PST)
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
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v4 3/5] ASoC: fsl_micfil: Simplify probe error handling
Date: Fri, 11 Dec 2026 18:46:00 +0700
Message-ID: <20261211114602.787526-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211114602.787526-1-phucduc.bui@gmail.com>
References: <20261211114602.787526-1-phucduc.bui@gmail.com>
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

Use dev_err_probe() for clock errors and remove redundant
error messages when requesting IRQs. The existing IRQ error
messages also report incorrect IRQ numbers.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_micfil.c | 36 ++++++++++--------------------------
 1 file changed, 10 insertions(+), 26 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 976cac4ba383..0ed6f3152754 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1523,18 +1523,14 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	 * ipg_clk_app is used to operate the filter
 	 */
 	micfil->mclk = devm_clk_get(&pdev->dev, "ipg_clk_app");
-	if (IS_ERR(micfil->mclk)) {
-		dev_err(&pdev->dev, "failed to get core clock: %ld\n",
-			PTR_ERR(micfil->mclk));
-		return PTR_ERR(micfil->mclk);
-	}
+	if (IS_ERR(micfil->mclk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(micfil->mclk),
+				     "failed to get core clock\n");
 
 	micfil->busclk = devm_clk_get(&pdev->dev, "ipg_clk");
-	if (IS_ERR(micfil->busclk)) {
-		dev_err(&pdev->dev, "failed to get ipg clock: %ld\n",
-			PTR_ERR(micfil->busclk));
-		return PTR_ERR(micfil->busclk);
-	}
+	if (IS_ERR(micfil->busclk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(micfil->busclk),
+				     "failed to get ipg clock\n");
 
 	fsl_asoc_get_pll_clocks(&pdev->dev, &micfil->pll8k_clk,
 				&micfil->pll11k_clk);
@@ -1596,41 +1592,29 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	ret = devm_request_irq(&pdev->dev, micfil->irq[0],
 			       micfil_isr, IRQF_SHARED,
 			       micfil->name, micfil);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to claim mic interface irq %u\n",
-			micfil->irq[0]);
+	if (ret)
 		return ret;
-	}
 
 	/* Digital Microphone interface error interrupt */
 	ret = devm_request_irq(&pdev->dev, micfil->irq[1],
 			       micfil_err_isr, IRQF_SHARED,
 			       micfil->name, micfil);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to claim mic interface error irq %u\n",
-			micfil->irq[1]);
+	if (ret)
 		return ret;
-	}
 
 	/* Digital Microphone interface voice activity detector event */
 	ret = devm_request_threaded_irq(&pdev->dev, micfil->irq[2],
 					hwvad_isr, voice_detected_fn,
 					IRQF_SHARED, micfil->name, micfil);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to claim hwvad event irq %u\n",
-			micfil->irq[0]);
+	if (ret)
 		return ret;
-	}
 
 	/* Digital Microphone interface voice activity detector error */
 	ret = devm_request_irq(&pdev->dev, micfil->irq[3],
 			       hwvad_err_isr, IRQF_SHARED,
 			       micfil->name, micfil);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to claim hwvad error irq %u\n",
-			micfil->irq[1]);
+	if (ret)
 		return ret;
-	}
 
 	micfil->dma_params_rx.chan_name = "rx";
 	micfil->dma_params_rx.addr = res->start + REG_MICFIL_DATACH0 + micfil->soc->fifo_offset;
-- 
2.43.0

