Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499306;
	b=c93Q+Ar0JT/uAWgjj3ITJPpIh2FvKM26WBaivhEP/4FB+2rSt58LyvGdSX3rWdnffYnJ
	 HltGwmW5Ze7AvAQ1Fjx/hX3/pMl8rRFWvtVW2ImeR2jQJiU+Kgn2SKTSL4lSK3eVqTJDo
	 84h3a0udcm9HX+3Ee9kxu1cVA/RXSLGboJmHRfFujgQ+4go4WjFQJTkX/a8b9ciPCFdQs
	 G1JtfL2USpB7DSVrhscCfDlEC1S5Lw81EOiwzbeY9g4Ma5hXhCwXwKt4gm6mPCdjpzt+o
	 6HSppAPMMbWD7BEgSepbHkNTtKo+2kE7Ewsw+NZX5qTYYN2XK20N3ghVLvDd1N5cdlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=JPWFrF1oSdbrPDulAiX7txv9RC31GTX3wpOxwAuon34=;
	b=MrUnffuMdO2hXDlYQyNf1Em0p8H9hfCHwI75X7HeaBHMi3vkLh+KNCoQoh9FsVwWXqnS
	 D6+mCKppPxZqrbV/HhghLKp6KEhrFIR/+k6/BJItB8TNCdshD6jtY2FdsYJUcZkYuJZ3G
	 su2Gbg583oZ/WEdBFhuEE1ZiJJQnswMZommSgGmbCZWI8OB9VIegZ1h0/WQ5Ga3P1h0HL
	 mLoiOrLRq79rXTg0rmoWYKNemCjGhi80BkY7gTlt9oHbnt0fpKCtIpnhe3QMG3zN1TTmd
	 SZlln9pNuwmKEVnxQ20xfzw/NB/KnPgOncHbr10IJrrmF68zLjekfKLOKQBndOmETjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AQ2wSGDV;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B52C606A690
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B52C606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AQ2wSGDV
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c521de65d01so101875966b.1
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 01:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499304; x=1798104104; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JPWFrF1oSdbrPDulAiX7txv9RC31GTX3wpOxwAuon34=;
        b=AQ2wSGDVCWYN42/KFn0nrIicTgDkmAdltA4uikH5pLbncWT+DRh3Iq+du8bqM3QARd
         Q+wANpXgzJGf4Bs3kyXkFcJVFc8zm9g37xaSAJs8U7FNAZnHbfrkPoX/yr6UXpMdsC46
         UdqCh/kRVS/aoq/Tx81U2AtgsJS+3ydVjSB80EW0j6iiKMCHnLj7hK++FKs0ghpARgY0
         Te4cMY/yPTwNy+cAgpxI+guUwgRAAgr9zZABOCiFC46Bbmbb+FPI1xSB3lalAgGCnlXe
         a1VJRloLYuqaT4cleqHCC2e+8V+BfRYFhWrsG5JpD3VpBzpMkBbnMHSbk46U+y2AZkaw
         H1hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499304; x=1798104104;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JPWFrF1oSdbrPDulAiX7txv9RC31GTX3wpOxwAuon34=;
        b=y8ugTTFPYB05Pzme96iO1IGEcwkdLJYdCGANAqpKaMHsIEyxESWjBvTeBUBx1P1GRz
         mzsYpPDbOji0+idJ0Sq8OItXFnLSD93pCGmNxlNo6DwMUihPHA/KbOeHWQv22DHIm5ck
         l9W8T+c9OAVEg2DSF2uqQf+FSMyDl0dmOGbxzWI6AZKlyUhswGs1GMjbeEVIuULW7uOE
         AlEA6nNvHCFTwSEUn6LOYNFfqTtdu/BEWtPN7mzv0CV0SC8Le8QyQ3VeXybofwVFacQl
         mmNFoPOTlrqgt0egRm18G65QZj/vZ1Z+DEDDkvIdANqjobFsRyrAJxAhbo3ufiQcS7Ab
         5V+Q==
X-Gm-Message-State: AB4q+uGUlXwFaUaRD7EC9v0yydW3Xgn+p+DMwMWzc+aqMfm2LuGB+t6T
	r3CHB86dmXAqYFnItQ/ap2xv0LQII8/cq+Bz1Y0t9EMri4lZexvSb3igvFrvi8wvT4I=
X-Gm-Gg: AZFdTZcea86SlTRy510+3btdy28NR6wsY7Zam1KtXDb6qNLIYU2ZMgKhMStKzPMEiM4
	O1QB0siANkINe2imF4G4B49ykU2+r/Zki9wuzqbaovmtgKR2WhgJHWU/V3mz9cR/yM6i5kyk37y
	ulSib5u4BxY/k85EWRnTPqntfDnLaf4gcT5PCE9B4JKwX4q49KU3GWrYcWRxOjEpeA/XT7MLmTp
	Fy3H7U1zNQskfuLRJdxy+KHO8ydtk7MbMtB42zFyiHr3+2Gpeidrl1G17zJE1ibTmIAGvjQPvPJ
	tzge808olSGZb2lAO8vbsH2ueagggVu1ts1Zl/b0EHS53VzeUc96ECFy/7cKXB6K/f1uqYnZx+Z
	7lexqLf/rZAwfM7SHLIsd6FapFoeXdyq8RBhNZsFgbib+QjpErsv1mqSM+tkDUYuHGGc5lZRSHk
	SVhoSO6Pu8ZaFQ8IUdp7puRhCe6CSS68+pNvJ/8M+v2msbH8S6OAuSbt1uUF6W4f0e6MwEJsf2G
	kqOm4H7yHB42CJXxQVxDeJHB+6HQtOKmKdo+IEtb/GSferzaP4HPOWbfa0+P83/7MIwSYIEOoB7
	z2eSq1eWG0tz+hF+kxFiOrwZlwWY5J0E2QajSTkoSYiJraTBOXE+JwTZl1uDuRog5H1IyTE=
X-Received: by 2002:a17:906:7956:b0:c55:4202:ade0 with SMTP id a640c23a62f3a-c56a35a1a86mr86731366b.8.1797499303984;
        Thu, 17 Dec 2026 01:21:43 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:43 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:33 +0100
Subject: [PATCH v2 09/15] ASoC: qcom: lpass-cdc-dma: use the common
 codec_mem clock rate define
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-9-e7923adc2ccc@linaro.org>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Srinivasa Rao <srivasam@codeaurora.org>, 
 V Sujith Kumar Reddy <vsujithk@codeaurora.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1908;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=0Ni/Qm1sXbVSd7XVB70Tbc+VJcsw9ePU3jntOfHK4/w=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mbSs0kdpNZ13HuAlDYKiovH7LZApXX9wJ6Cg2c
 8RkqLOWJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmwAKCRB33NvayMhJ0fGcD/
 9McMm/kCFIRctBoobdc3V6575ncLSqg0pta31PhuLA8iV3j+cP9iyHiWiCgpmKhyiiD398cIUqQa8X
 k6Ss9fLyu35KijWN3ukVdcz2NV/1X/FjLj943guPlq0eQyCTytAWiOUh8l61SEurbMMh7Hpmwfqsj0
 DrBUM3CIIjRpEGFgmdWKEGLpZmVGw86QoSrOROuc8GtwViszjtiaoazfsnFbjVF17aOf9qMECgGKTp
 95K6sx2LPUbH4WMeigy07rPhU78Qcueb0sjYRxZds/YbYDawDQAf1NzLLSjLvv7ibuZr+V2if5nUCA
 mcuM39mOwwrRHiYCZ/WkYJyDCBbsbyAQh5GYUHvVTL7IqdLXlx2a2ayw93lbq/h85uwTh84fhG0hhJ
 xoxDOM0rdX0DFKhtNp/syHhpQMAM4tsZTbRBHdDOANN7veqgIT/mA4XNfBkBOw3OZZP4hvIQJYipQk
 rZdStLgbuWQaxqZkBnjTMvnPXTRbmlaEkToyWaLJVjNSppkm8oHz9pShXUGBVA3SVfXw9yJ++3c+CD
 Ws/hqnVBcaZ+O821llOq3dCnHwLnLALOovO/78xV6Xoc2FgQ07GPxn6Q6iWe25fcRLz/EV1sA/Rkvi
 wP+DgbDmm29Ah0+1AgmGRAx1zFlhNo8gGmMAx/MQLg3fKWRA+kxmZ1Kf9kNw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

lpass.h now defines LPASS_CODEC_MEM_HZ_NORMAL with the same value as
the local CODEC_MEM_HZ_NORMAL define, use it instead.

Fixes: 7b72e26ec56c ("ASoC: qcom: lpass: enable the right codec_mem clock when usin LPM memory")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250318@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cdc-dma.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/sound/soc/qcom/lpass-cdc-dma.c b/sound/soc/qcom/lpass-cdc-dma.c
index 291c92936043..7cc7f210a45a 100644
--- a/sound/soc/qcom/lpass-cdc-dma.c
+++ b/sound/soc/qcom/lpass-cdc-dma.c
@@ -15,8 +15,6 @@
 #include "lpass-lpaif-reg.h"
 #include "lpass.h"
 
-#define CODEC_MEM_HZ_NORMAL 153600000
-
 enum codec_dma_interfaces {
 	LPASS_CDC_DMA_INTERFACE1 = 1,
 	LPASS_CDC_DMA_INTERFACE2,
@@ -206,17 +204,17 @@ static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
 	case LPASS_CDC_DMA_RX0 ... LPASS_CDC_DMA_RX9:
 	case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX8:
 		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->rxtx_lpm_offset);
-		clk_set_rate(mem_clk, CODEC_MEM_HZ_NORMAL);
+		clk_set_rate(mem_clk, LPASS_CODEC_MEM_HZ_NORMAL);
 		clk_prepare_enable(mem_clk);
 		break;
 	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX0:
-		clk_set_rate(drvdata->va_mem0, CODEC_MEM_HZ_NORMAL);
+		clk_set_rate(drvdata->va_mem0, LPASS_CODEC_MEM_HZ_NORMAL);
 		clk_prepare_enable(drvdata->va_mem0);
 		break;
 	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
 	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
 		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->wsa_lpm_offset);
-		clk_set_rate(mem_clk, CODEC_MEM_HZ_NORMAL);
+		clk_set_rate(mem_clk, LPASS_CODEC_MEM_HZ_NORMAL);
 		clk_prepare_enable(mem_clk);
 		break;
 	default:

-- 
2.34.1

