Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499307;
	b=LwUa/ag+iZa6JHPc7W9PXG7uCdqZkS6P72vC4sXZvexmgKTIghsN3IOblA3rcnOWNKIV
	 uWeC2AJjadf+eRfBIFVCkdt6LlikIm1ucGrFWzo5INjbWgq+ElqP4SAvszs6nLuOzXqkV
	 OY1GyHswp5khRwyP0ZtKcuCrvJzjYvgqW7JoH/Tb9y/YGV1AyxaoYT2h9p/fQM1W+j7xO
	 Ph+wAvpC15i8v9jhu7c6AYsorNi33yX7pN10zXVlwOrA0RZAefCZK96Gwmk0ILlyOmSFU
	 /OWiRxxecRCjh89LD/E+2Eo2brErhr++iK10iRJrNK0KEeJTLf16+aU3nbJzMtkH8rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=OGBvyrhvhOdBoNxVWY8MgmkAjLjySB0zfh1yeAci+a4=;
	b=mUbMTusLO4IuwmM5Lnv7J+oaIb5ydfOEaneGzPIVhhkGRUs0JDBnGERFVa8hPPNMBYsQ
	 fAvXpN0iVp47zeWLXH4yHhhr2nawUq7I2JI/f+UC/fe4LLcNP6MofbQrxgmV6MwQXHJeU
	 k1sEXCUaSBk0JqOpkMt67XLsP011O98vwH8JBvXmPWLJvodUT6hCB1R7D9o9vZvbr2I+z
	 iPhmhbM4bjPd0xdkDkkG2yxHh+n/yzmzFVRDG1PhyLpB+tq/AkfPr1zSe3NOvwGWRth9V
	 dD8kPxmbJSlXZ9diOAB29IvpUX2YfG7jxEUCFKYKNKjPho/4lqR/aB5I85rpJRq9Wrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OF99zi2y;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEAA606A338
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEAA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OF99zi2y
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e09aa5264so304295f8f.2
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 01:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499305; x=1798104105; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OGBvyrhvhOdBoNxVWY8MgmkAjLjySB0zfh1yeAci+a4=;
        b=OF99zi2yopFdpRLPmPv4Oq2A8c6Y5b7MB5BPGTpt20DBzqgGHEaFJ2ct2Bhk3hAOBj
         eDzn03l78nDhWayOwxP9HdSVPffo2p8I9yd33bHSX2FaVPYyJnVmPjKmRP2ZnGT63zwN
         LQNb3pdLBST6HHxY7wniS8VJ8vHf/PWn0mXb2ZNxC1m/spUA25dz/Mie98uOtSrP+4K3
         /6Rn6pioG2P4DayuVjvzgLRD5RwkegoIu8W+FBeYiTvTdAuO78e99Tv7JM1BB1MpVj8v
         qzKcMkI2DNmEWlvN0KIMcWyEyhN6uaJHGQkkJl8hKc1v+PRSHKMwq+urwnel+X6L+Iki
         DD/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499305; x=1798104105;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OGBvyrhvhOdBoNxVWY8MgmkAjLjySB0zfh1yeAci+a4=;
        b=hwJM9K/7uSb/cLguzJd5V+fCC6b/sTHHztMWlE8VkE8JZZhWS1QRYRhsqLSmtxxqOA
         X1erZq8dbEKNd3GNeklIlksy4p5f01d1NQf+7/LYodeCIoxd1S+SnParReUYZ9BiC28s
         OSaWTRm9gx3hoD61m0S5JE/ZGrpVgoKOz6UZRFQuBhsk/y2wCvgcOV9jS9r+KCyp0fyf
         XOrlAVRRqryxhU+y4PT/M9ZbTJFSFdB1u+rwIbffXmHgLIstJqE/gJsvHUYqeBo/OPxp
         2wtjA240AddILD2WUKXPgwy/F0bZYnH9kAgIwR8R0643hXiYFsM2T6GFNR1ItlF7vRok
         6dPA==
X-Gm-Message-State: AB4q+uF4sy/EvLS1W0ll1+hh00CLVcbzAqKZcHy3dyCeT97DMXfiuhd+
	qCUDv3n3423a7eGhJkwTgQHw3EqLXFCmrcLFlR9HsdonR3RdZ3KTkDxNY/DwApQAWYE=
X-Gm-Gg: AZFdTZfrXfoGDpizZjJ7BDd56XI63c47B8HG+5f54EX/v8kngjFMmPTM0VUq2LaGV6M
	FiYFiVZJtJRLAfFj/1LHcbDwDUQthfqhi39jmqC4wymqpN/eex/VRXGrzFSLuf+uBeE9psBFlV5
	L21U8LEZRRathd+9bwovKfvCOWt9FB3EnSBX+wiRXZa3n2Lnw4jsgo/v5IAvmFY7v2FxKXiCn4c
	dqhkgDPfIrvtimQl1FCRpahJvXnUyXl+HtVbBjIVDdcVIJ7Brl+Rjbz3G5XmrTH8INg+HN+w+/S
	xy610oQfD1vmyDIXOnvfpVvfbIPtyjdd4BT6vfZBZLm2YUrBoC4fq2zx8g25l6GzmW6Zf9fkx8L
	/pDZg+Z1huBREx69rHkHuxyRSjDlXLOgVCRJOBjHBpYFOFQL2udCAm0lW5Y5RKG/PxflMcMvRNs
	O+lxcZe1oUcMnGTWVzE8gYo2ZsxRoHvl4oPOpWD+uEM8a52ooU5sLQdlo9DNGLl5FsvWrY9sw/T
	fkI6j7JJQab4wYn+ZpZX3jpQbGi+Y2DoxnMXo6BHjbpoeU51hyVP35DblpaxB5KXf7JRbqUGIT2
	7go73LjxQf4FBtup0ihSFrXLlBZlkOPO1Nc8mH+ZGsze7YN6XEE0rau/+hZOSRSMcLatCp78cDJ
	jJqiMGsfhBp+aCe/0
X-Received: by 2002:a05:6000:1883:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4ec1e70a23bmr1718795f8f.18.1797499304891;
        Thu, 17 Dec 2026 01:21:44 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:44 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:34 +0100
Subject: [PATCH v2 10/15] ASoC: qcom: lpass-cdc-dma: check the codec_mem
 clock enable in startup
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-10-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4634;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=hzzefD2ggiP6WQgVIwVsf+RKkS3iwIIJqVStX1gWZQY=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mcNnjstNdTdtBg8CTYdz04wZjrR2BnYMfmdMZi
 /3JvDRKJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpnAAKCRB33NvayMhJ0Z+0EA
 C50wcT7GSTbPJNHHaPmWzLz7B5f+wGpEJDfIrEXD9YiXqEgfcYw7euL0iyYg6qfFmVyQ7NfjlON6Tz
 kR530BkT9uVwFnvjwA2UMtdwKpPvKWKOpe+hrDUpvbGhK5OY81xKeTq/uR4E3a6kKKbEPbqlrPvtSr
 l4ZZsQmHfClMo+KZxhDXL21W3XrT9qbq+rf5Nmc6XvK+cN1jYJgKjei8iLZLVpoZKLIjafuWsHB1Kv
 Q+uCzNfRSGoO79NbCKmwYCmLLsupgfQgmY/yMkDdorAcneyMEbawUkQd1o+O0/gc8ugZu1wt0DRKdn
 IDOnlDI1wETZo+2tQa1DXb/W0l8GX8VYonxq2EnIGCycspIigtwMb1V5UAOKNvIFO3rHAduTt1BMUb
 GlPFLF5iH/S7BQPZ/5He55jQjtWUm29Yi01rLcfXMYYMWs7zQBoNrNCMhqa+30+yPZtDXVzkSLaoDD
 m6UjGGcY02ORTHvKX83QjDqwzAZTwavSqs8IleSa5JZKv/KmMieJQXDT4xh0H/6zWbbvQmx0WKaB28
 phuZEUNxJqQfRU7btst776Jn6FrOSadILB1RkbcLmQLKNfxP84HkaIab39dlLUWh5lck6wddH4KZrH
 GpoUyngsSFtyhlEYvhlNxUqY76CuaIjomgBo4Whd3janLstYoqnjMxBCWVZw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

lpass_cdc_dma_daiops_startup() ignores the clk_set_rate() and
clk_prepare_enable() errors and always returns 0, so the dai is marked
as started even if the LPM memory clock is not enabled, and the
shutdown unbalances the clock enable count.

Get the LPM memory clock of the RXTX, VA and WSA dais from a helper,
propagate the errors in startup and return an error for an invalid
interface.

Fixes: b81af585ea54 ("ASoC: qcom: Add lpass CPU driver for codec dma control")
Fixes: 5d7a83bac1f7 ("ASoC: qcom: lpass-cdc-dma: add support for WSA codec DMA")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250218@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cdc-dma.c | 76 +++++++++++++++++++++---------------------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/sound/soc/qcom/lpass-cdc-dma.c b/sound/soc/qcom/lpass-cdc-dma.c
index 7cc7f210a45a..dc2385bd2503 100644
--- a/sound/soc/qcom/lpass-cdc-dma.c
+++ b/sound/soc/qcom/lpass-cdc-dma.c
@@ -193,34 +193,48 @@ static int __lpass_platform_codec_intf_init(struct snd_soc_dai *dai,
 	return 0;
 }
 
-static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
-				    struct snd_soc_dai *dai)
+static struct clk *lpass_cdc_dma_dai_mem_clk(struct lpass_data *drvdata, int dai_id)
 {
-	struct lpass_data *drvdata = snd_soc_dai_get_drvdata(dai);
-	struct snd_soc_pcm_runtime *soc_runtime = snd_soc_substream_to_rtd(substream);
-	struct clk *mem_clk;
-
-	switch (dai->id) {
+	switch (dai_id) {
 	case LPASS_CDC_DMA_RX0 ... LPASS_CDC_DMA_RX9:
 	case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX8:
-		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->rxtx_lpm_offset);
-		clk_set_rate(mem_clk, LPASS_CODEC_MEM_HZ_NORMAL);
-		clk_prepare_enable(mem_clk);
-		break;
+		return lpass_cdc_dma_mem_clk(drvdata, drvdata->rxtx_lpm_offset);
 	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX0:
-		clk_set_rate(drvdata->va_mem0, LPASS_CODEC_MEM_HZ_NORMAL);
-		clk_prepare_enable(drvdata->va_mem0);
-		break;
+		return drvdata->va_mem0;
 	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
 	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
-		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->wsa_lpm_offset);
-		clk_set_rate(mem_clk, LPASS_CODEC_MEM_HZ_NORMAL);
-		clk_prepare_enable(mem_clk);
-		break;
+		return lpass_cdc_dma_mem_clk(drvdata, drvdata->wsa_lpm_offset);
 	default:
+		return ERR_PTR(-EINVAL);
+	}
+}
+
+static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
+				    struct snd_soc_dai *dai)
+{
+	struct lpass_data *drvdata = snd_soc_dai_get_drvdata(dai);
+	struct snd_soc_pcm_runtime *soc_runtime = snd_soc_substream_to_rtd(substream);
+	struct clk *mem_clk;
+	int ret;
+
+	mem_clk = lpass_cdc_dma_dai_mem_clk(drvdata, dai->id);
+	if (IS_ERR(mem_clk)) {
 		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
-		break;
+		return PTR_ERR(mem_clk);
 	}
+
+	ret = clk_set_rate(mem_clk, LPASS_CODEC_MEM_HZ_NORMAL);
+	if (ret) {
+		dev_err(soc_runtime->dev, "error setting mem clk rate: %d\n", ret);
+		return ret;
+	}
+
+	ret = clk_prepare_enable(mem_clk);
+	if (ret) {
+		dev_err(soc_runtime->dev, "error in enabling mem clk: %d\n", ret);
+		return ret;
+	}
+
 	return 0;
 }
 
@@ -228,27 +242,13 @@ static void lpass_cdc_dma_daiops_shutdown(struct snd_pcm_substream *substream,
 				      struct snd_soc_dai *dai)
 {
 	struct lpass_data *drvdata = snd_soc_dai_get_drvdata(dai);
-	struct snd_soc_pcm_runtime *soc_runtime = snd_soc_substream_to_rtd(substream);
 	struct clk *mem_clk;
 
-	switch (dai->id) {
-	case LPASS_CDC_DMA_RX0 ... LPASS_CDC_DMA_RX9:
-	case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX8:
-		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->rxtx_lpm_offset);
-		clk_disable_unprepare(mem_clk);
-		break;
-	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX0:
-		clk_disable_unprepare(drvdata->va_mem0);
-		break;
-	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
-	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
-		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->wsa_lpm_offset);
-		clk_disable_unprepare(mem_clk);
-		break;
-	default:
-		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
-		break;
-	}
+	mem_clk = lpass_cdc_dma_dai_mem_clk(drvdata, dai->id);
+	if (IS_ERR(mem_clk))
+		return;
+
+	clk_disable_unprepare(mem_clk);
 }
 
 static int lpass_cdc_dma_daiops_hw_params(struct snd_pcm_substream *substream,

-- 
2.34.1

