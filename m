Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643743;
	b=ZZ9s33SFuIPkmUbPdeebOa/dkoI8sDB7pQFBTOU5UvHvMnvbGhen0zNr9nX+M8A/3MXk
	 0gu5fZg5V0PktivLX6ddnaaV3kV099Fks9zC4ODrhYlripZO68JQr5uTZTaa/OcclZCpK
	 7z0l0wHHbCs8V1n+hQBZ2RTyryOjSJwgoZjDTKLt5SfwKUXDxrjXmrMos5nwnngrD7J0a
	 k3RPiIas0YJG9ViAq4l+mRMvefaFB7i6qMdnZECiqEQ4F6G0ujnLe7TEU6gc/zoBYsDc9
	 4nCix8ngkHwN/LUxV4UBXvbx6qFtUZV7KxfjFw5pJr60StVTRBz1HYPuofcNSkkr21Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
	b=zT7nKUSh2gAcLNCDN3lu8JUMk4F28JFVSnlrpDqNtZ3pzOkTlWmKT4E5NvtjTQ658IWq
	 SK0n6eAPCEtE9qTFw6LX3PAw5Z7TxwFu3z0ylkLylcBoppzLYoNrtxIYyUEFq2s+d1u7O
	 lUR5cwFAz7sUGfVfLIfF//i0zrrEMTY/c9SHtQyR0T62FoJoqwiWFrfwkGYKrrtF63aeT
	 STZO6ndweV1FacaJpF3eomYocktSYSgeRObBMM7JwtzXS2tSG2pvxtlJ4ydkF/DnptG73
	 rGPuRyWBNCe0IhRIypp099/STGeO9yjwl96fcU0amf2n9UWy9uzVSAZu/O01XDOHFvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yCIm/kKW";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D92606A324
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D92606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yCIm/kKW
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04f61282dso19114465ad.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643743; x=1797248543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
        b=yCIm/kKWMadSnAHhy/pFYXY/X/hkbbNfplVMg7Y9VxKV3xjigwaBLk9gjWJneV4ahH
         kA/xaHIXZke7t19TymqcqzVdSK+3klHjiJi2pPqPsxpHQ7EkGkYqN8uCb6CH8eHjIpsl
         yWYD4Pe5VjX7cBSDQVVtEGaxunYInP88kdGrmLLJ5/F5TGdKo+wZYwSsHC9l160OGnMF
         KL5na2+AbRCFAxFncbScoK4V9RYD03Q+7EqgU4qyAWyjpgsrPnQlhlPT0ft0fq7J1bRk
         i/24D1kkrOj/rtwZYu4+Z/QorHyNVgLecrRY1T0iaPkZNmO4IlVqTXDzzCDl6mVdfW5R
         jdJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643743; x=1797248543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
        b=qDnWXMw0VOq13notdlVpAB07lNYRsIbRyJsAogHjZvduLigcV8aKd1vT0wJNL2Jab1
         OXwsX5dHStZ5Q3qCNiqPp1PdCmiKo5fA+vGJ9vED3UDZSTIEMpJtcJrrLLzlXUkEXhkP
         s2ckKqaDZRJ4WmtUebddVwPSNHaBsMGKsPw9R9EweIbr/E/KLGRAc4yXqBIYaDuzmbyj
         kHtI89riBFe01FclEtMispJswjqoGDiBFl7GoffZ0GYrQvy2CDy9rkEA/+Igxc7V+fBx
         HvY+6RjhR00Adp6hcQTABrpdgnSaZRv1J7FDN974MkWHhMHbG1+o5WiWN8P+1xOF/kK8
         Gjmw==
X-Forwarded-Encrypted: i=1; AL+hErHxmqhpGZ6VcE8F+9C+tOvg0SoNmtnPIHXTjdweYrGssXzN4vY7keqHpJFUM6B1ab/rShFqgA+V178iwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHdaDTz1aNF3pSdF1/oG2ATFsyUf/u0+CrX/hhpPnefDLJgkW56
	Ogi+ReJZXgMHD38iZLsHsswfV6ee2zmWwU9AEAUJnA/DUz2afy/RuPco
X-Gm-Gg: AZFdTZf/5C8nOC3INZcGcKGlPYIVZsarSO05TlEah8n2zq5IC8v3T0ZRhZwFqXxpfS2
	d2rIm6pS+uyLIQIrkyiGln+Ja7+8HvaW1IsGpYaL+GE05MMjm9RILnqslAZ3JJl5wcyBmdM6Qnx
	BNZu/C1x2w5Zz/6d8OAqS+rmn/5yuo7SnmffphqJO3TZpCq3APfP8HMgNxPnpNkaM+gur6SWziS
	WR0Nt6iQ/JrlLC5imZxcLQ5DKPWnMKU+otbxHTlH31hQBTqnakiWYLFBTzmPD9V1ey6gNADcwzp
	dpbMnnAj/nMm4P2sAVtXtc/BVYPBtyhAVpEZqzLrFD16LRFbaqz47Q0ihlUWcXY9B61vmMVv123
	Lfct4JLfZndwmr02iqZM4Ge4ciUVF4aPglaEem81eHMkt4BXWXc7FHSeyy9x1RpGZx4iOi2/StE
	o0rvOyXQDyrhVwXSXw8g5Eg37PZkP1PiMJtbOcEUMwWIYZkpAaieE43ZaaorXf+nz7EFFpB8Z0l
	Dj8foPbV+rBK+6W4UM3FAhrHG6x78lsX7Xf/cbNEtN+9f66Wyijfo7feJAVDMXAv22vqG7AbuWF
	GR4tPe9rAVhiTSSlsleB9vTDmaMjFfEWLo92JkAbBxIAy5ZPgWQJZ0VbTCplS9LmMeRfR2q4+Fj
	9lUen77mCAfheFVe/rn4c5XOU8Wb1dZ4QRw5m0SuXPz5K46BiD6tTIcSOe35iG1Y7xQ==
X-Received: by 2002:a17:902:e5c2:b0:2f0:44b2:645c with SMTP id d9443c01a7336-2f1b9eb5361mr105171935ad.2.1796643742680;
        Mon, 07 Dec 2026 03:42:22 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48491605ad.1.2026.12.07.03.42.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:22 -0800 (PST)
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
Subject: [PATCH 4/6] ASoC: fsl_micfil: Simplify probe error handling
Date: Mon,  7 Dec 2026 18:41:41 +0700
Message-ID: <20261207114143.491580-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114143.491580-1-phucduc.bui@gmail.com>
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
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
index e5eec68d0d91..206a587a0df3 100644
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

