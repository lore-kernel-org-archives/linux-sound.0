Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466284;
	b=T96B5FG2+1JoNQ99HynxKgcrORUXVY6wmli3tcy/QUGhDT1WewhU6dAZJXBkCbMfXY64
	 to0SC4mrOPWEwpLZApSvA4qZS+dcrCZ4oYgiicGmemD+T3EpZ4LwioM2VL1IW600MJrsy
	 CIS9xa6HB51nkm1INOkmDCFxYXKdxc48me4nsnx/SEpDmCfyjs10/NrxrVL2go5qM9TrQ
	 6BcILjHPtgTl+J0ZQoKJXrl9D5K8KaLl9BqzBrKvT+lBDqEAOVCcEDLC9ajCf7sTiDpUU
	 syeRLGEAY4upXIYFO23OaSc8WYUKx769xVqwL3VnTn/kaUi4RI56UMjbKEidBrCqLaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uW+c3jkfV508JrKQEvSrkdoXge6Yhq9JBj4Q/m+IGYc=;
	b=oIlPJQzLbzT1iRugVXKWXg7V/Fx3LUp8mesmF7PYkCUdfqZn3g20PfyxuubHwrfmRzpy
	 AICvoasF+c5P4fkxO15KK3nVDpPOH7eYzftiipYyxjy+311qM13Y95/wP9k8c/qxtGb4i
	 BwU+LFF7EHr3U9sGSHTYvEy9bdVbUg4MU2wSZ7uJU/auEXFUlcORuwWw4E/8L3rbBLM/N
	 KcT7u+PBrzYehQrqMw5JM8/yYGZh0skLOObgCZc+Y1jyEaodQ92gsgS4bqVRb9Hy6zlTD
	 3itV4fL46pgcBQCECsw12G8rZ28+A9tvx9Cwj7miKmzU78TPtDAit+ObrXrNtyRzx6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cgVETBg/";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47873606A320
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 00:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47873606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cgVETBg/
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0464dd6b6so956815ad.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 16:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466283; x=1798071083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uW+c3jkfV508JrKQEvSrkdoXge6Yhq9JBj4Q/m+IGYc=;
        b=cgVETBg/pcTfN1D3tm/e3UIIFch3wqjmQSN3zvw6KXzs4B2pN++2yau0Ix3OTumooQ
         ksKPAQEph+PfsZhLJsUve1Xpuc57N9Njc9uuG11suJGCu7HK8cJi+0u3LM1D94D/Gug2
         Dbm4jcx2nH3dbC1FDIwX+iOvwfucIi+2iu1TKNe+h/Lv73/Sg6lN2V8PYSePl2EhsiAH
         1kaqeprAaFCNwTSrzIdZKzQS8ezZO53UGsZX/PnvDnfYK1lOlAEopQv9qgAa8RWJ7sR+
         vcxvPOfV1kSA1OkS0XF3eV7kfF28hogNYtwBD7zfFJ0WTryhl1Q9CzTCYL/+8ALlqiFv
         38Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466283; x=1798071083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uW+c3jkfV508JrKQEvSrkdoXge6Yhq9JBj4Q/m+IGYc=;
        b=jSDv5zaLzP/JMr7w9DPLz75BVyhB9aHRTTE+gUj1Jm5Ux2YJCyICrZO0qu1zWt/jv0
         FjR6dSkTxYljhAp52NolPfm+/xHknMfDt6hd68pFftOzWOKiVShjzl2TW2xEhVaoU4rO
         d3iJ14PIgyIFOuTlx38hziqlH/iCpyuqjTRDbwUxfaG6yO5K4nKs9SeI+6I/etOtHn1n
         b7bc2eKMi5ysQpQ1zQHjyePpePQlI/An4+mfaM2V7ru5YTH5CjSDeRRMVPyMjIhguxLy
         a02w3in2WuQ86y5JUdYKJNVrbfm8oTr4A96/YHxXGhmURQhNzQzQoNGEAg6xRBIbgEBr
         rHzg==
X-Forwarded-Encrypted: i=1; AL+hErHNzRzCWSMMQu48T9zlbWuOXE3bsLvX+LZCEPE6FROI3lmyVrsfJou3wcpM+5qJ5y8/Y3SLJUaIXRZV9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEcnNdADuY6qa34WIuf779Qqxz1DACrBLjJElEWdUrWpda4cFIE
	1l0dmLMqRMxDGRXWtdOKqg9G8URKfsDADDvWuAxpGhd2YE3IsUnImkUP
X-Gm-Gg: AZFdTZcgDQssSjmF0L6B6riYVsntKTrx9xWPl/daMmKOIvHRhiIMGmFF5c17bTFWVeL
	Y8N6FboLylG/f2huQLk0Kzaji+7nQl2/oLb2YaDcXDGgIsTBbexBJWVSs4Z96FRQTRTdtooNUzQ
	6zBY/Gf6fzZ78CTcSrGHYEV5qkwXf1C/YBzGtmFGG7d4BtiN1RmPLviVlnw/Qt5oi9Rfn3RDVyj
	kCS7QWoU+qRXptizGc7ESotur4DR92sNXR0adJwtj+/URjRaM63RqLQxfOgRFNZz+YnfzjMpZv5
	vj2dFPWIpA0L6ng1Ipthc9vVv4mcRyIvx41K1bSjoC8IlKyE5RouUMiOhUddeII1YQIGcNRNQ5S
	LugLJlNWn4Ew42MokRxHR5pu2pVCQMqStFCV5at+0yIbnWhtg30Wbf4f8c2S4CiuAIDEnYOT0Ux
	oAWD6KNNyX+ZbHxXSRP1GcSda2ZI3aw7gEz7OVQhzSXvxfuZR3C7oIvMmdZ3CqvF6okRKicx0QJ
	emQG/NvGCHlMb7IPuqR/4bgV732H3qPnoDE9H7Ux9EWOActPGJ3YSQmPzAIXpUHQBkHExyVHg05
	+msaIEgMb2Jo9o1oJKNgBV+fmhJZx9MNcrImpGUgaeLNaymOWMc0ZW1gT7ZvCVPc+8Q4ES3C5Vx
	UMM4P9SXW4U9NGJE8ScvTXGkJkYQbc2izgI4SuECOoqPu94Ew+2Jerc8MoaiACixSsaUVzDARnx
	1QtIFPi9mN9I+jXRXjQyH4Pl+vJuw=
X-Received: by 2002:a17:903:1acc:b0:2f1:9012:79fb with SMTP id d9443c01a7336-2f5488e2420mr1498225ad.7.1797466283529;
        Wed, 16 Dec 2026 16:11:23 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54078ff43sm4516735ad.18.2026.12.16.16.11.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 16:11:23 -0800 (PST)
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
Subject: [PATCH v5 3/4] ASoC: fsl_micfil: Simplify probe error handling
Date: Thu, 17 Dec 2026 07:10:48 +0700
Message-Id: <20261217001049.1309-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261217001049.1309-1-phucduc.bui@gmail.com>
References: <20261217001049.1309-1-phucduc.bui@gmail.com>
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

