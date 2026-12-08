Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728362;
	b=Jqry2G6wYZwE13s0g7cRQa9auip/hqFr8F9RoA69pLdxOz/aPoKPRfFtZFcMyiAAHXjy
	 v03RQ19ZmKS81R39yJbVOD7/snrXRDuxlGhoJWNQ+0PT/RfTqmM/mVtZuFEZtSeyMbixi
	 cLeTwAlRkMfqaQDk2D2pBuNIekWj+KcboDIuqkOwHuYC/xMAjItTTow9qumBYLXW0xfbR
	 CIz+0aoBTTFUPDe0a06BaR1HmqIVerRiU025iMAVVHcTNJhdCKJVCc6lMhc40gZyvP7lp
	 iz5WD+lIyYD10w+zjrlugwnmadUtqBf7eowXMdTN/sf21Lb6YNnQ/lf/K74XYhBzo9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
	b=GubRdiJ6MgsFE3WoGEBzHVvcdu4zQ/9wwP0FACv/7Pjnpy2PVFCpm8t78xsmk9UEYCLp
	 a/xx4sM0VkiJE913CHRzOkKti+yA0MrrpQuoDBi8eBXkfpMcZAV1XsnhGypyvUQ6Fm9Dl
	 KqAUdZAG4Jw4L75Wnt98itpxOp1xgdiDIoklvdIuAiXm5GhtEVduMnvRyz7ks4SvGC6AB
	 CyWqBmQSFNABZwNTgi5e/sEVrYj4DaF3QOANXSICUyMAakySJrqa4mOiCpMmPUhLIGJuL
	 w21GTLtIup5biN7YdKK2ggxRzHl9YEBcvvikTY0GvShDf0f+o0sKbbh65du1Wn7F6IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqOjMLQL;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC64F606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC64F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqOjMLQL
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so2690452a91.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728361; x=1797333161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
        b=WqOjMLQLm3DdQvEVGix5qtZPBYfV/MOAaJ0dHrJqibtuv3yjqJWEiCoJ1ttb1wmFxQ
         VbEOtFLHSl56Tjupj/bYOxSNPQ/TfLJ5pY0kVW85Tt6/nxP6vNaPlP8rHA5X+feHPkVN
         PC9yJwGpx4ceh0VWszcPZ39nii/ttG23esDw0g+WroFzaNf04+pzABKYYQWffH18T5ZU
         Q/00ATwVtq7bJAn7JU4mB085t/mezjy0UUFwjWfUdVcbdkaNnKIiPD4x6Gfpk1UJIA4I
         mb5Fdp3+nP7HN3oZyPTk4DNscTS5r8GIzvguxZ1yWQCHI73o5UXPhbTvZL1DwVLD73+j
         Pt5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728361; x=1797333161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
        b=NVF+3jC5GiLKv/AJGlZBM2GT5xCy+H5YBS/qio/PD55E7yGntfvksUraVoMP4aTzTs
         CrBBE3yCfrZ9knmcvG/yg2wHtIXzoRcpvOwsN1HvyL3ZCWzDZ1d6qlMGznwAR7eSr4dy
         wckzXHzVeYtkUERIbz6oNrGxCSNzk6XUFyrkmG0n2DvZ/CKAKNsY+Ob8Uh34eiH5c2bj
         4yFdQX1sVgoR/771UXlBlZFXUWJj5ogpFXSUxPwq9R/4yLz1JNFedgjuI38KCu1CkIL8
         yNumwF2dKjjmb7mHRdqyFJbZi3YmZNz4WXRV2kRg4OfOtuXvuE6siNlG8N6H0KAvQyDQ
         UdLA==
X-Forwarded-Encrypted: i=1; AL+hErGRIPSDPUxmWJCPQ6uBjtWWEjyCeu7YoSpIsZzgCHUEAPp+fMf7EK2iNV22J4zChFZ5QIjeUpC/OOUHeg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHuz03CIZ/fIxGtdXqa6oYXV4Njn7H1pemw+JtBl0Uu8CXPmMbz
	oaLG/hbpqaY3d3AqRSmzwSp1B1FDp540ZEy2s5U8HH4BgOuO9MiZCrrM
X-Gm-Gg: AZFdTZfoSbqNNHBNvz/9292Raz8pjmmW4ghTty/dDsCPMDfoGrSF7H1CzT3U5JAylHn
	yW3f1kKTSkSrV4Ku89Ns9GzzVe+kak0OVrknQe3KC0bMb2uwJzVePIajZmrz7yVIJO9T33FbgHU
	ooFc90hjiGSa8PtC/80bFQNl9quUd5FxlWbWwrgjPXAc+i0f3r6C4ls6fHF0jxgTpGd8Z2tulH2
	JjOZgcKBoEsOWHe9tf7TCffTasfMw3BIbg8N/iXQ0hkI4vlZdzIuNKAyUlhtyZZH4yB5v7KR8g3
	KnOWCCOvYq00SCNYLROxPnHJ7wGm8gG5IIFz5h8sULu1rHUK5yFiVG5PhcS5k7IxNUSu1ANAB2/
	wSVgUXbyn7fBOgVW+iT5dy+dqsxUWVDZoLAfv2hZ996K+PupRAsZMa5kSAPvSET0hkbW7LBdChG
	yryxQEI3UchC8ApgtLOq9CYAmQV3FtWFJFAqkrk7iHwSMyAumRWde5VZXTi9YozdtPG/XTVTVe8
	SpbVODN7sro50n4pD4ZqRu2qEyOsdWC8Glbw3+BhpklMaY77KNW61KNTTKjld9yEPqJxroKFCUP
	3itEHdV1zsBzvqt0rKkkPSSk4UorQ/jBq4rn5D+bs05pj5TWmh099Cgk/A1YURfTZD+3lCx6wF8
	gCSRIrnh8aQswUwXY7SI18g6PtRs3/ipSU4T1QPtNuXQ8
X-Received: by 2002:a17:90b:5906:b0:3a4:adea:50ad with SMTP id 98e67ed59e1d1-3b5e067c3a9mr11573839a91.27.1796728361126;
        Tue, 08 Dec 2026 03:12:41 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm3845968a91.6.2026.12.08.03.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:40 -0800 (PST)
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
Subject: [PATCH v2 4/6] ASoC: fsl_micfil: Simplify probe error handling
Date: Tue,  8 Dec 2026 18:12:06 +0700
Message-ID: <20261208111208.58926-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111208.58926-1-phucduc.bui@gmail.com>
References: <20261208111208.58926-1-phucduc.bui@gmail.com>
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

