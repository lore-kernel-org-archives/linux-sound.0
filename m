Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499304;
	b=kCMBum2PNG/FcjmBTvDPavttNUn6Z4J1agqkMwX5B90FjP7323vBSpiHdM65wo69JqkV
	 V3QZ+yK7D1zXCNvjOpl3wwufajK/po/mDBKX4VCVzsSHrdQ30x/awhOMhJG8n5npgjBNl
	 /rcWgzayLfXQS2/uTPgKB/U79YJe2rcIR08YQuqIJoV9nlH80YROBYvbijB1lzXKQHrio
	 sntCVQfKIrEfNCq4U/K5XFfMhPeuePApI0Fq76g6hDPusmZKPJn+5eDnLkDXpzwNzbPck
	 CLRO1Kfu9ncOyZG5XaHJb6WXbGS5t30z26dgcZm0XjiVTeZYfiOTRMYL3js2XMssPUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Pkc75H8eIvn7Je9wQiCdrZitxb3RFx1jNA7c7liZfUo=;
	b=jpdVHmJ+rGABssy0/wl4yQNpyDbeo6NW6YLUHElB7KF1XFtjh1clreXgCnef1MKO4e4f
	 vrkCZI4uqzBae5Qk22Jydwi8Wc7HS2ZSjgpYPy6BDfQM8/AcPU8d5gbM+A8H3XvRy/gSc
	 9BFhY2QiClLjo0X+NKKVvJVG/XKGgLuFuUJx4+2nX7nkn6DnPrv9Y+KLfp0hRX7N92lF/
	 7eqktNV/E5VcdIFropU+kdPnJ7weP5mfYADMnYTMETP1ClkmrmIezvL7ICKiDfEynVSgg
	 XhVG2Sf3C60onDxQo/y4quJdJB8L5X+35Ec6H8BElpuRcX1fV0VrpnnXgc+zgdVbLUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cleMxXw7;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045AF606A332
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 045AF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cleMxXw7
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so376760f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 01:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499302; x=1798104102; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pkc75H8eIvn7Je9wQiCdrZitxb3RFx1jNA7c7liZfUo=;
        b=cleMxXw7A36Qam01qaLMHRh2+zDiHsxE7oiu41opwNYrob7CHPA1qiCKEPm+vxmsq4
         29hVeohDCiLKPVxWuCJfFxYIC8uhHu6pHNLdO/m3PhL7NGxVeoYrkmPw0U4AE2Lr5fVS
         wc3lphSrnxlrXZotdv+Jq0mFlXJlIsgSLAwHu2kkeE8h+PB8+8BUoWqSg19Y+5Mj9QP6
         WQxia6chW8HY6zP0c/gpchOVTPiRXCb12U3tLhJoNViReOjzW7W8704D23mFKZ+niXKg
         XocvudL9SZ3aDtCHCh1Ay1Ke+SjyAjBs1SO9gOw1ffXT3sYBBPnUn4n68AjBYQ4S5ZTs
         2aew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499302; x=1798104102;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pkc75H8eIvn7Je9wQiCdrZitxb3RFx1jNA7c7liZfUo=;
        b=p9dkGEJpaPRLppTt6x+S2EIrIEEsJnINEeS4XU6YGJpj4fCBpVen92LWIG6VQ6ds1q
         HYQ4zyWKcIFUSpStz5tJGPUDL0YMScdaUivVnHzdn+KfB/+hPvumtqbuFe6zhWevkqPY
         0CBEUOnqiTub0ZS/KHkX7Z5KgP62BnXH4blv2/ym9OyacEttgNanz21Hr6MaA1dHV11C
         L8f0UAJV44sVXsqVbuBEC/mV+WCgipDLvdnecbLkW/SlCCMjRohyZAodd+1FVPzCS+ON
         f1hnPMaBJU9cvOcRshPrMiwmtQCwjM3skFs+jpw52k/4FCchwsShQrq2NjcQ6LkvYJ7M
         LIPA==
X-Gm-Message-State: AB4q+uHwvBPKJgOAOKOWSuap7j8Defd9G84CIRhqmNoMDjTktIT5Tsyg
	YpGlsLNZt+MBtDDm5M3tqVIwyDJRKEDzDTIFMX/L9n8INwGEwTlWBmrESzc69rs1FFo=
X-Gm-Gg: AZFdTZf+M/xF7e7LiU7WR7HkOaL1p+Saky0l9cXOtFyMfHkSxfFEMPEa9ePBPB8QnGq
	/0CPACgEepffHstzASviPd4kOpQe3oA3SoUQylY8bh7iMYG9Gqt61hukOmRo6R5I7txMTshH6II
	3nSSOy2K/r5G711+njxu8y3QT2Qb0fIXjMa5Tbyyz7DJXeVeDNtLZsuOU0j626NBj5nhN7hULIC
	WWqtsJ3uosdxy4OXhhwK4uYiT4Yd4izPGAhOz/Jn7QB6S8TEpKrrbOgrXxgzllr4F14868+Hws2
	CJTKPzgRwcRv/3P5UHK+o+caPJdfVw8CQBSi3v2TizVmIsmGXiDWWyrSgNNGKGjcalRNar+0XRG
	gPJ7RUiI35cnHzZF+bh5rk97LGN8j4bGxdWHVyYR2UcQleB/yGgEExYuyToLd/DG9KHIpWoeoyj
	6v/DJ/GYotg4azWLPAM51/zann7qUspTIcyd6nIDCVFK1M9mr27dmmxYWDVjmJ45urOZoMVZ0Z+
	OZ5xASgn5hK6BiMZ2ntH5MnlA/w9qfsCHYT3cDvWfr5cwHxx0Xj100UXleB2aMT2aD9FF/2bE55
	lgLvWuzc83GFJmmjdCN2QARgnKAGtpVgOpK0xZRsPNrzqv7h5dFoDGe4yhBml3mtfWZU8hAr2OC
	HtqhNU64touq7aVyEOg==
X-Received: by 2002:a05:600d:1c:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bd9e0bf255mr15831155e9.17.1797499302168;
        Thu, 17 Dec 2026 01:21:42 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:41 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:31 +0100
Subject: [PATCH v2 07/15] ASoC: qcom: lpass: only map the RXTX & VA LPAIFs
 when used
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-7-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8953;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=z1kPC0uPp/OlvzUtUUchCrhthmkYCevBW+d/p1pqo9o=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mbK4macXpMHxWpKwDx/U5jgQvm6xgRKZiNih/7
 pHbzXxiJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmwAKCRB33NvayMhJ0eKhEA
 CeRnZXI0MXn3mYIqc+mE1nJcPglfIw+QqtFyDBsZzNji6zSHPGqM4SAk2IhsRTUoAEN5tUORHYORO7
 gyfSoAUko0NpCpmcICBdQIhIfeva8rzq7DyRMw7KRbTgd5c5bIUE4uCFV1ZgQQaeNVnemibDJVxnNJ
 BQIiFHSrfLr2bQ0+CCG4TslvuUQP97QBuFDgBlPIphBsycR+7mZfMEuw1xnuTRjwfFs33fkNLt2f/Z
 ozF8V/7GfLvcmWSkWIDB1tVmv9wa4gJUbe1WuffGci/ksdcOBDF5fNELtB25V1I2Gstjcj5U7kkNCq
 juCV4O1vIJi6sA14yIu2VWN/lfA9STw2LpY1RVFwWO2ceF1YSOczp0RWe1o29O7Y45DUZOEMg6IVHk
 S1OisTDMCCp5lEL3ZzAc7lHUdMK5ja/Sr+rvEd22Yb8+yoNnXB9puog3FlREHHcPAYvTrINRK8C5r5
 SAc3umumhPo25Wpt24wF0rhH7Uxe0N8hqts2ZY4y3rVQ2sD+JaVpNWQpUA8GnCOABuzp2jDWJLCQv8
 gPsHAIWzHJXsErdi2ajEcz00zAPregAhfz7NqY/tsQK4nROJ4kDgmm23HkFrOiruWVri6thstV71TB
 njGsyuIaitkHd/ghLR55U4ZQsmiYPH3FYiEBnWumvZ/e4KYcp1V6jWzspNvQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Any codec DMA dai described in DT enables both the RXTX and VA LPAIFs,
mapping their registers, requesting their interrupts and reserving the
RXTX LPM buffer even if only one of them, or only the WSA LPAIF, is
used.

On SM8650 the I2S ports can use the RXTX or VA LPAIFs instead, so
mapping a codec DMA LPAIF for nothing makes the I2S LPAIF mapping and
interrupt request fail with -EBUSY.

Add an rxtx_enable flag like for VA and WSA, and only map, request the
interrupt and reserve the LPM buffer of the RXTX and VA LPAIFs when
one of their dais is described.

Fixes: 78926bf3f633 ("ASoC: qcom: lpass: support mapping I2S ports to multiple LPAIFs")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250270@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250324@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c      | 55 ++++++++++++++++++------------
 sound/soc/qcom/lpass-platform.c | 74 ++++++++++++++++++++++-------------------
 sound/soc/qcom/lpass.h          |  1 +
 3 files changed, 75 insertions(+), 55 deletions(-)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index a68ca4d4d63c..a49ffdbca0b9 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1203,7 +1203,9 @@ static void of_lpass_cpu_parse_dai_data(struct device *dev,
 			data->codec_dma_enable = 1;
 			if (is_wsa_cdc_dma_port(id))
 				data->wsa_enable = 1;
-			else if (!is_rxtx_cdc_dma_port(id))
+			else if (is_rxtx_cdc_dma_port(id))
+				data->rxtx_enable = 1;
+			else
 				data->va_enable = 1;
 		} else if (is_mi2s_port_id(id)) {
 			unsigned int port_id = mi2s_port_id(id);
@@ -1342,14 +1344,19 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 	of_lpass_cpu_parse_dai_data(dev, drvdata);
 
 	if (drvdata->codec_dma_enable) {
-		drvdata->rxtx_lpaif =
+		if (drvdata->rxtx_enable) {
+			drvdata->rxtx_lpaif =
 				devm_platform_ioremap_resource_byname(pdev, "lpass-rxtx-lpaif");
-		if (IS_ERR(drvdata->rxtx_lpaif))
-			return PTR_ERR(drvdata->rxtx_lpaif);
+			if (IS_ERR(drvdata->rxtx_lpaif))
+				return PTR_ERR(drvdata->rxtx_lpaif);
+		}
 
-		drvdata->va_lpaif = devm_platform_ioremap_resource_byname(pdev, "lpass-va-lpaif");
-		if (IS_ERR(drvdata->va_lpaif))
-			return PTR_ERR(drvdata->va_lpaif);
+		if (drvdata->va_enable) {
+			drvdata->va_lpaif =
+				devm_platform_ioremap_resource_byname(pdev, "lpass-va-lpaif");
+			if (IS_ERR(drvdata->va_lpaif))
+				return PTR_ERR(drvdata->va_lpaif);
+		}
 
 		if (drvdata->wsa_enable) {
 			drvdata->wsa_lpaif =
@@ -1358,23 +1365,29 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 				return PTR_ERR(drvdata->wsa_lpaif);
 		}
 
-		lpass_rxtx_regmap_config.max_register = LPAIF_CDC_RXTX_WRDMAPER_REG(variant,
-					variant->rxtx_wrdma_channels +
-					variant->rxtx_wrdma_channel_start, LPASS_CDC_DMA_TX3);
+		if (drvdata->rxtx_enable) {
+			lpass_rxtx_regmap_config.max_register = LPAIF_CDC_RXTX_WRDMAPER_REG(variant,
+						variant->rxtx_wrdma_channels +
+						variant->rxtx_wrdma_channel_start,
+						LPASS_CDC_DMA_TX3);
 
-		drvdata->rxtx_lpaif_map = devm_regmap_init_mmio(dev, drvdata->rxtx_lpaif,
-					&lpass_rxtx_regmap_config);
-		if (IS_ERR(drvdata->rxtx_lpaif_map))
-			return PTR_ERR(drvdata->rxtx_lpaif_map);
+			drvdata->rxtx_lpaif_map = devm_regmap_init_mmio(dev, drvdata->rxtx_lpaif,
+						&lpass_rxtx_regmap_config);
+			if (IS_ERR(drvdata->rxtx_lpaif_map))
+				return PTR_ERR(drvdata->rxtx_lpaif_map);
+		}
 
-		lpass_va_regmap_config.max_register = LPAIF_CDC_VA_WRDMAPER_REG(variant,
-					variant->va_wrdma_channels +
-					variant->va_wrdma_channel_start, LPASS_CDC_DMA_VA_TX0);
+		if (drvdata->va_enable) {
+			lpass_va_regmap_config.max_register = LPAIF_CDC_VA_WRDMAPER_REG(variant,
+						variant->va_wrdma_channels +
+						variant->va_wrdma_channel_start,
+						LPASS_CDC_DMA_VA_TX0);
 
-		drvdata->va_lpaif_map = devm_regmap_init_mmio(dev, drvdata->va_lpaif,
-					&lpass_va_regmap_config);
-		if (IS_ERR(drvdata->va_lpaif_map))
-			return PTR_ERR(drvdata->va_lpaif_map);
+			drvdata->va_lpaif_map = devm_regmap_init_mmio(dev, drvdata->va_lpaif,
+						&lpass_va_regmap_config);
+			if (IS_ERR(drvdata->va_lpaif_map))
+				return PTR_ERR(drvdata->va_lpaif_map);
+		}
 
 		if (drvdata->wsa_enable) {
 			lpass_wsa_regmap_config.max_register = LPAIF_CDC_WSA_WRDMAPER_REG(variant,
diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index d8726e1c52e6..4839485bc3bd 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -1540,9 +1540,11 @@ static int lpass_platform_allocate_lpm(struct lpass_data *drvdata)
 	int port_id;
 
 	if (drvdata->codec_dma_enable) {
-		drvdata->rxtx_lpm_offset = rxtx_cdc_dma_lpm_offset;
-		rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-		rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+		if (drvdata->rxtx_enable) {
+			drvdata->rxtx_lpm_offset = rxtx_cdc_dma_lpm_offset;
+			rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+			rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+		}
 
 		if (drvdata->va_enable) {
 			drvdata->va_lpm_offset = va_cdc_dma_lpm_offset;
@@ -1650,19 +1652,14 @@ int asoc_qcom_lpass_platform_register(struct platform_device *pdev)
 			return ret;
 	}
 
-	if (drvdata->codec_dma_enable) {
+	if (drvdata->rxtx_enable) {
 		ret = regmap_write(drvdata->rxtx_lpaif_map,
 			LPAIF_RXTX_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
 		if (ret) {
 			dev_err(&pdev->dev, "error writing to rxtx irqen reg: %d\n", ret);
 			return ret;
 		}
-		ret = regmap_write(drvdata->va_lpaif_map,
-			LPAIF_VA_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
-		if (ret) {
-			dev_err(&pdev->dev, "error writing to rxtx irqen reg: %d\n", ret);
-			return ret;
-		}
+
 		drvdata->rxtxif_irq = platform_get_irq_byname(pdev, "lpass-irq-rxtxif");
 		if (drvdata->rxtxif_irq < 0)
 			return drvdata->rxtxif_irq;
@@ -1681,6 +1678,15 @@ int asoc_qcom_lpass_platform_register(struct platform_device *pdev)
 				"error initializing rxtx dmactl fields: %d\n", ret);
 			return ret;
 		}
+	}
+
+	if (drvdata->va_enable) {
+		ret = regmap_write(drvdata->va_lpaif_map,
+			LPAIF_VA_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
+		if (ret) {
+			dev_err(&pdev->dev, "error writing to va irqen reg: %d\n", ret);
+			return ret;
+		}
 
 		drvdata->vaif_irq = platform_get_irq_byname(pdev, "lpass-irq-vaif");
 		if (drvdata->vaif_irq < 0)
@@ -1700,33 +1706,33 @@ int asoc_qcom_lpass_platform_register(struct platform_device *pdev)
 				"error initializing va dmactl fields: %d\n", ret);
 			return ret;
 		}
+	}
 
-		if (drvdata->wsa_enable) {
-			ret = regmap_write(drvdata->wsa_lpaif_map,
-				LPAIF_WSA_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
-			if (ret) {
-				dev_err(&pdev->dev, "error writing to wsa irqen reg: %d\n", ret);
-				return ret;
-			}
-			drvdata->wsaif_irq = platform_get_irq_byname(pdev, "lpass-irq-wsaif");
-			if (drvdata->wsaif_irq < 0)
-				return drvdata->wsaif_irq;
+	if (drvdata->wsa_enable) {
+		ret = regmap_write(drvdata->wsa_lpaif_map,
+			LPAIF_WSA_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
+		if (ret) {
+			dev_err(&pdev->dev, "error writing to wsa irqen reg: %d\n", ret);
+			return ret;
+		}
+		drvdata->wsaif_irq = platform_get_irq_byname(pdev, "lpass-irq-wsaif");
+		if (drvdata->wsaif_irq < 0)
+			return drvdata->wsaif_irq;
 
-			ret = devm_request_irq(&pdev->dev, drvdata->wsaif_irq,
-					       lpass_platform_wsaif_irq, 0,
-					       "lpass-irq-wsaif", drvdata);
-			if (ret) {
-				dev_err(&pdev->dev, "wsa irq request failed: %d\n", ret);
-				return ret;
-			}
+		ret = devm_request_irq(&pdev->dev, drvdata->wsaif_irq,
+				       lpass_platform_wsaif_irq, 0,
+				       "lpass-irq-wsaif", drvdata);
+		if (ret) {
+			dev_err(&pdev->dev, "wsa irq request failed: %d\n", ret);
+			return ret;
+		}
 
-			ret = lpass_platform_alloc_wsa_dmactl_fields(&pdev->dev,
-								     drvdata->wsa_lpaif_map);
-			if (ret) {
-				dev_err(&pdev->dev,
-					"error initializing wsa dmactl fields: %d\n", ret);
-				return ret;
-			}
+		ret = lpass_platform_alloc_wsa_dmactl_fields(&pdev->dev,
+							     drvdata->wsa_lpaif_map);
+		if (ret) {
+			dev_err(&pdev->dev,
+				"error initializing wsa dmactl fields: %d\n", ret);
+			return ret;
 		}
 	}
 
diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
index a37b980f69ff..b719bdb413d1 100644
--- a/sound/soc/qcom/lpass.h
+++ b/sound/soc/qcom/lpass.h
@@ -197,6 +197,7 @@ struct lpass_data {
 
 	int hdmi_port_enable;
 	int codec_dma_enable;
+	int rxtx_enable;
 	int wsa_enable;
 	int va_enable;
 	int mi2s_lpm_enable;

-- 
2.34.1

