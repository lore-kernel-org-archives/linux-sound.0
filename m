Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823569;
	b=0opnS8TzfgYuFSqEcJEPgf7lpysSaE9CZplQz4Wg2ty+ehpeSIKMoo/v+d2qC15Y3UT1
	 ElgZQ60U0opWCzVNOrsU4oYdJN7Fy7H/tovhJCUrP3AktX2E84HpSszo6EM5CNvy44Rsw
	 WOnE7AiRY3Q3Tyc27yo3PWsCa78w8HIfTbRoDj4TNN7lVtvR3fZA+9JnvuVhw17LQb9k3
	 OWMyzarr87qutgRnBrAWKsLvoUPK//PZhFGML3w8laaDTwAju4NX+zXsMmIhWgPBJoOd0
	 86URBKPXqM+LM47t8J40l8wHyXaX3WNm0DsK1NMnKNJkPzYH5VBEt5WC2xFnrA6Ycyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
	b=e3IQa7qtlMfsfSQ+VNEnpl+dxCKkJqNV5ksYMJRwmTvCPgKXX0ZatuFOjaeHQ/MV6sLb
	 xXtbm/6tFV/XtZxnK8fuL3Q11lvvuW1dh5VJjZ3hlOUouKFOfokJn7uzxqj07LVFock0G
	 MnEMyB6Cvjq/cly//BUHb3sbMGSXhTP/VBDx1scpkeqzM1igeEW1SVhLQrPyLNLioRffV
	 rGFQXiBKPq8Y/aLPRap36ZjjutNuj/e2a0SMnCj/EawhSw7YmCoGXYbuDPBrg7+w/gPD+
	 ImeKoPxuj8WIZKtSYj+Ai4zzKrNkZUQ/3k6ka2T+lAxjcEMqCL1SLhZPtp2xL9gT0Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcU61J4P;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663A4606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 663A4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcU61J4P
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38692f62b22so1882095eec.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823568; x=1797428368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
        b=mcU61J4PhpyeIvl75CMKP5MnVJuOG9PLLi3kM6HA+reUR3+H8no6JbY92k2xnIMte7
         knxQ1rvNsNQ0u9l9OWri5kVh0iLeDAJVpojEbi4TX03nf/7nMcRp1HDMMVqR9Wed+mqj
         9hvimQcw6KgfodFUTSXhtstJh2jZSG6x1MStvj9XUPzLkR5S+Te+bsXQ9sMbdRVFqsz7
         3EnTwIXa33N8rY2jv6meWm7CPXCzARwH33coDEKzp4kAvH9t+BMc1tBmew5a5YW44OVB
         i2Z9wIBJxEHnf0QUShZU1Fj1zKWANLQ3jGniyVu5lU08KCRerMiTPt9+otCy5DmMjW52
         N5aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823568; x=1797428368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
        b=uBq/AkAivSLOsLnJLQTD/lG9EBxesccCjVEvLIco1wqdmKNAWO9AZBiGPEaiYsDq47
         bnY8MG8AB9PAwVD2mLmj+cH3BHxKlhWhEWZcdvDq6zWqKIpAfh1o48sAV2i1r0PBsya6
         DgPg7KlpGkKFIlVfPC2R0rZcbA+ovf2tczdM7Floxxh+Td/O0V4ek1ml9bMEi/aoL2Ak
         AELg7zPYUOZN1VFUgwH0D6dSAUTbYUTx/9ps4kOO7hiVaI/FthG9frPAf7wMhybV2BFX
         DQu8pJAj+4uRugjerlIjnorXzzlEPmDJDP4QoYsPHpnucgo89kZ7FDl0TEADZ/WGjjEo
         9GVw==
X-Forwarded-Encrypted: i=1; AL+hErFRU02jBzqjnLThPZy2d+5lB86spwEnNdilyClnj1hNXNGNSMWbkGO6NGWPybWOXUeuxKM8sJO6IsAWZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEGiCG4EJfVF1M5pZ6frcX5PB7Unui7Sbj4VnNHcabgOprXxVW0
	6pTPEjuPWwYiLaliidmVDXiTzkuFMjNqo2h/nZnhmuq53WMznmPpxDq3
X-Gm-Gg: AZFdTZeCkjzKf2zFDVLSQaolOKnrIvPNpbI7NNxGfcj56BrROumG3baKrxj0YMZEVsJ
	jII7gNut2/0KQ4QGf+HwmgHv/t+5dSBpStQsNVhE7RcAjJDMaIeTWOT8yg4RfPlOvEFhQv6/cmS
	0+oEg7p77bVuZVso87q1F5bVO2XV0F9xWAskyOO/T+iOEkzIKxc2GlTLPqCj9FmsVobKkO6IH9R
	uLgogokDppckShtxBgevexXfhsUX3we0xXECqMcw5NkiXTaTRr/1PmRBUhSZnyMGT51CUzTYaqa
	29Zp4kqSembu1LBbz8bsbCbqmItN9OnAkj0iKW2C8THiKNUPEADAXmXjHDiydPC9ZInnm+kcO4X
	1P7h8ijRhcTTekyu2WF03dmp66nbBvvOvFIKEW21sF33I2APupYEFBXmzncZ1Cld7Xz/3PKuZFT
	b0F/YWFjTFBW92LTmEI7CzqlUDDH23ZWce76ZGlGg57AkfArnhfsyZ3stJDhLpd1fF0+pmYO4uz
	UwxFgWHbRq9NtcPfKuBlGaGkvDyIbgsrKUtx+b16lqXARojv1MjbHXiUO8JZdGBs0JdGt08ZusA
	Ey9fccxW8ZtVtoTuGl/FnkIMIVx6l/096B8sKjU1o+6B0G/0UU0z7zNkDVbPphPgU4HxRpv2LM0
	tkVvhR39SIMBnXxwr7v/EJ/B3MplgdkMoVle2DPr7AQV3NDFeoiRfONjUjNTASgk8/fX2yOf/Gx
	D9
X-Received: by 2002:a05:7300:ce86:b0:386:119b:731c with SMTP id 5a478bee46e88-389bc566d15mr2941679eec.35.1796823568402;
        Wed, 09 Dec 2026 05:39:28 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm19051573eec.3.2026.12.09.05.39.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:39:28 -0800 (PST)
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
Subject: [PATCH v3 4/6] ASoC: fsl_micfil: Simplify probe error handling
Date: Wed,  9 Dec 2026 20:38:49 +0700
Message-Id: <20261209133851.1244-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133851.1244-1-phucduc.bui@gmail.com>
References: <20261209133851.1244-1-phucduc.bui@gmail.com>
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

