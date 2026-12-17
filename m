Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499305;
	b=o9mMCObo8iweR90nFbl06PO8qmDvFE/czzZJqm2EpBoqBl4V1BedqlE5y/yHUCTt77y1
	 ravJZLS7JB9QnDwNNHZ0aCh5rOIUB4KMrY/beCa4xgjhboQJxz4pRETVVoZaUTjlkKDw7
	 lIXZhUhKlqGtO5Kn9SVvC6LU+7AYlnXehZWgbdMlHt16J9ndYIpQDS+TYUMcozFOGHR/Q
	 OK4xYSgLXRwTSjBk0ga+dQXjTJ2TOcADdvz8q5GRnZoyL1i5HxWru61Pa+sBB0wUhF/fP
	 +2n8QvEcshf8Pzxt0HKh3J1eoZop6j/k5DsDvBDOixFu/aEltG8Y+Ba1sjCLWrr+QuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=HWouh/Z5Zk35RKMk9TnYCSlWQmzyfwWSaz71AHXiDSs=;
	b=o4cAmCFxNCA9VQPQqpUuapnLYAi5HDUc2yTyohUW/FV3JAJMm/siafJirDMwcHmKWy4h
	 bvTSbvs1KfVaL8aAangxJUsvJDyf9NeeCM68sYlTfXn95DCfj0NJfeEAPdnMju12nU0YU
	 u4tmN9P79aIqcfLp6a9MpH2HFmr8z5PgvONHxX8ouwh9E90j80ldT43TxLFbZfJH9bBXo
	 ZIkj2e6htPbmdEbKZuIFKl6c7Uiuq4VyKuPCR3dXml70BKTgXER66gZKQK1nYP01PqJBn
	 ztQZGeGAOcJFpyRnwcDP5+bzpN7HNf5d6a2QA62ZFyXSSgQNOSpEGwsSvocBZVtuwXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=swKlWTHh;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5826606A686
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5826606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=swKlWTHh
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so356586f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 01:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499303; x=1798104103; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWouh/Z5Zk35RKMk9TnYCSlWQmzyfwWSaz71AHXiDSs=;
        b=swKlWTHh12DT6f3uYNRAbp9vhV9sKCGeC72ePNM/1T4eVWU7dekd0OMGwUZMMbiCNi
         YZqM/0AbP8NLD4J6MkZfvxvuZfPuUQHd78Koa9zkPJVtWvEhL3IakYoqHagtFkRFlqvv
         /Iol0/EWdroDtZBg1LQOFWR3ICt+lLL+/7Dfarp0Oyk8oQurpr+7COVk7hsN5Chxt8/B
         nTC1Y/gDweHCMfwFiB3+KxY+MObXzCr8CZEBeT3QwC/vahjIlhrnhrnYy7LroEiGZk46
         RttkEWz2BEqSCc9zsvmgKdwGQJeMoJuT1iGuyQPMgS7xWy3qvLhg8i/MOswWIur25bid
         65pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499303; x=1798104103;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HWouh/Z5Zk35RKMk9TnYCSlWQmzyfwWSaz71AHXiDSs=;
        b=uUm3xlibkWwBtr162V3GxrZgdxXCaPI35/UBkWvdbrlTzQnV7HoSWou/gEqJ1+mOHe
         YsiUPtvKpktuKDDHMBzwv2WoP8fYugxUP3O+3QVjkSH7BHe5qUZyvYBA80lJk3djnb4z
         o3B42dFY3ZgMBYk1vbwKhZnKGNcuzE4w/nKqTw0M/ARg63QPRhaaqBCI3qQhFjoHmMKN
         mtsvN2qWcM68nJKaE4O5xJlCppNQTSByw2DC+oiLOAfZMi2X8d8NSHv48kSYOg05lFwB
         rnfvKAvdFPbCxgK/D8jn+ZyvyQXsrW77BdiDpCnzhCY+ZUzOo/ZNDaIaV1VFcnwt7rwQ
         VWmw==
X-Gm-Message-State: AB4q+uHqeKqDQiinelTUEOY9QEmG7P7II14Z16MPnNxZHB4HnW6sQeAD
	2ifojpsGJJVM7vI9rVmdsIWu06z/Zvh/nuN+W30xBU1o0EOBDSIoj2gNNe75h18D4Sw=
X-Gm-Gg: AZFdTZfCsN6ShDVAB6dImG0A2sA8JRAiBAj0Nl9E3vprsfGqyAUHa4Ta1W+xZtFnRJL
	0v2yHo9N1r/jQWYqvoPMFpzipC749kCDORNFh4WLZedSich8T/LFiAtJmsvWamkEhGJZYVSnPV0
	kScWK+POY4wQeb0EwY9kVRjZBrgTiomhljeI43zdv/hPQWb/4oHhH563FZuaWk/pRs6OLj1GaVM
	Kvg/ncYXNLPWYUEzlEJgvI/qvJCpC7ADecA4rnUhPZuVWhW7J//5JfbdXJ1SHpK2iEb1F7r3UVv
	0q7tYAjr0QG6d8AO2eR4i/1Nn7Rjfv0l+t6fda8tJB85y76xryIkMSh4sdtsGssYSywW/aEOfOZ
	8zDloWCFV7LypnjSTgZWGpSDQKLqs/ZNsDnUQ/EjdNtLzXr9s2TGLvQsjwq7iYorI0XttSDiq2Z
	FU1G2fhzPl44yxOOa14gWyWfyM0hl90PCCIK1gXFfDsdFyHtkNB/+JRgRLNB+GnTqhpSG6RdA5r
	VfxtU8MDNO/kj5NJfe+o9I7msiF2D8lh4hlLU4duqntxs6zYpaUUXILJzmD9b8Hs/2nFi/vkcxI
	HosbTrQ2dfZJJyVqYO31xgNL80xD8On9dMyboPf9tKmFJPlGePeimQ9DjguHWNzY4vf7pdA=
X-Received: by 2002:a05:6000:2990:20b0:4a7:35af:c83c with SMTP id ffacd0b85a97d-4ec201101ddmr1557210f8f.43.1797499303064;
        Thu, 17 Dec 2026 01:21:43 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:42 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:32 +0100
Subject: [PATCH v2 08/15] ASoC: qcom: lpass-platform: check the LPM regions
 size when allocating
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-8-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5245;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=yDdC98bAxth9xFBI4yyvmMSyaKfRTVMqYdVxi+tuow4=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mbb2TirkU3HVzQ3e21DeCzOg7A+Ycs/S6IxNcf
 KnWxDsCJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmwAKCRB33NvayMhJ0QgaEA
 C/hZTf+bQfV9TUnvytoffwPsrOQ4i3sx7H5e9pIwLZM6IYAGhnvhRvbEKL3tHnZkGLTquYBrTCJhjD
 F4stdp6l0V3JCOlGjra241DpAyFphnC8Sdnl6ic+rcUlcv9r9lAp7BaYWSihDKM+HgmD94TFaZybVq
 2VSU5NX25DHxpA/NnQmsPuOqIdvfunAcnvrwX0SApa4zPg3rdowFnFPRM+IPsmARkOvR/WBibnFSLd
 e3Er8+ucQkjOOQKmz54XDsk9BhJ8gqHb9msKv7ct0FXdsfna7BKzwfBfeEvpqMPS6f4q3/LjFH48kZ
 IAEHFWvdg7PXGO9gO1N2IT77mI7aZsX0mOsFNcEUSJQvARq50bZP04KM2vsZZy8NUVcndWnYC8jGIp
 RZ+sE4ZHd+9BPV4CLXoOSQsqtPYNQ3C/OY8aG1q9sF8+UM0Hc1VkhU8Gcw2deEhkLsXWRVRx9mmMFR
 3VkxxM1pBpNiUz9Zni8tpg7g90wJmuXAjlDVO0Fa931sTFrk7JnFvBtcjv8LpjADGnbsi805VReLgi
 qNUR5mbDYm6c6Mux3wkRSRh4CSDllqaWv6QOYkLlAf5G3GrfLDwxZzlUE6/PQ5UBjc1ffJlL9aQNlP
 pPcVlHbBzJiPNHeeymVOYdAQvQuI7714nT4npULt2kwhWzfCsEqsXbjN/dHw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The codec DMA LPM buffers are reserved without checking the LPM region
is large enough, so an undersized region makes the remaining size
counters wrap around, defeating the following I2S checks and handing
out offsets past the end of the LPM region.

Also an RXTX LPM buffer can end up on a memory block without a codec_mem
clock, like the optional codec_mem3, leaving it unclocked since
lpass_cdc_dma_mem_clk() returns NULL.

Add helpers checking the remaining size before reserving the codec DMA
and I2S LPM buffers, and that the RXTX LPM buffers have a codec_mem
clock.

Fixes: 1861178fcd77 ("ASoC: qcom: lpass: allocate LPM buffer memory to DAIs")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250318@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250324@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250333@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-platform.c | 88 ++++++++++++++++++++++++++++-------------
 1 file changed, 61 insertions(+), 27 deletions(-)

diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index 4839485bc3bd..7a264b0abf45 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -1531,32 +1531,66 @@ static const struct snd_soc_component_driver lpass_component_driver = {
 
 };
 
+static int lpass_platform_reserve_lpm(u32 *offset, u32 *remain, u32 size, u32 *res)
+{
+	if (*remain < size)
+		return -EINVAL;
+
+	*res = *offset;
+	*offset += size;
+	*remain -= size;
+
+	return 0;
+}
+
+static int lpass_platform_reserve_rxtx_lpm(struct lpass_data *drvdata, u32 *offset,
+					   u32 *remain, u32 *res)
+{
+	int ret;
+
+	ret = lpass_platform_reserve_lpm(offset, remain,
+					 LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2, res);
+	if (ret)
+		return ret;
+
+	/* RXTX LPM buffers must be backed by one of the codec_mem clocks */
+	if (!lpass_cdc_dma_mem_clk(drvdata, *res))
+		return -EINVAL;
+
+	return 0;
+}
+
 static int lpass_platform_allocate_lpm(struct lpass_data *drvdata)
 {
 	u32 rxtx_cdc_dma_lpm_remain = drvdata->rxtx_cdc_dma_lpm_size;
 	u32 va_cdc_dma_lpm_remain = drvdata->va_cdc_dma_lpm_size;
 	u32 rxtx_cdc_dma_lpm_offset = 0;
 	u32 va_cdc_dma_lpm_offset = 0;
-	int port_id;
+	int port_id, ret;
 
-	if (drvdata->codec_dma_enable) {
-		if (drvdata->rxtx_enable) {
-			drvdata->rxtx_lpm_offset = rxtx_cdc_dma_lpm_offset;
-			rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-			rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-		}
+	if (drvdata->rxtx_enable) {
+		ret = lpass_platform_reserve_rxtx_lpm(drvdata, &rxtx_cdc_dma_lpm_offset,
+						      &rxtx_cdc_dma_lpm_remain,
+						      &drvdata->rxtx_lpm_offset);
+		if (ret)
+			return ret;
+	}
 
-		if (drvdata->va_enable) {
-			drvdata->va_lpm_offset = va_cdc_dma_lpm_offset;
-			va_cdc_dma_lpm_offset += LPASS_VA_CDC_DMA_LPM_BUFF_SIZE;
-			va_cdc_dma_lpm_remain -= LPASS_VA_CDC_DMA_LPM_BUFF_SIZE;
-		}
+	if (drvdata->va_enable) {
+		ret = lpass_platform_reserve_lpm(&va_cdc_dma_lpm_offset,
+						 &va_cdc_dma_lpm_remain,
+						 LPASS_VA_CDC_DMA_LPM_BUFF_SIZE,
+						 &drvdata->va_lpm_offset);
+		if (ret)
+			return ret;
+	}
 
-		if (drvdata->wsa_enable) {
-			drvdata->wsa_lpm_offset = rxtx_cdc_dma_lpm_offset;
-			rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-			rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-		}
+	if (drvdata->wsa_enable) {
+		ret = lpass_platform_reserve_rxtx_lpm(drvdata, &rxtx_cdc_dma_lpm_offset,
+						      &rxtx_cdc_dma_lpm_remain,
+						      &drvdata->wsa_lpm_offset);
+		if (ret)
+			return ret;
 	}
 
 	if (!drvdata->mi2s_lpm_enable)
@@ -1568,26 +1602,26 @@ static int lpass_platform_allocate_lpm(struct lpass_data *drvdata)
 
 		switch (drvdata->mi2s_lpm[port_id]) {
 		case LPASS_RXTX_CDC_LPM:
-			if (rxtx_cdc_dma_lpm_remain < LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2)
-				return -EINVAL;
-			drvdata->mi2s_lpm_offset[port_id] = rxtx_cdc_dma_lpm_offset;
-			rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-			rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+			ret = lpass_platform_reserve_rxtx_lpm(drvdata, &rxtx_cdc_dma_lpm_offset,
+							      &rxtx_cdc_dma_lpm_remain,
+							      &drvdata->mi2s_lpm_offset[port_id]);
 			break;
 		case LPASS_VA_CDC_LPM:
 			/*
 			 * VA Codec uses 12KiB, but MI2S uses 2x8KiB for playback
 			 * and capture, so it must be large enough to fit
 			 */
-			if (va_cdc_dma_lpm_remain < LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2)
-				return -EINVAL;
-			drvdata->mi2s_lpm_offset[port_id] = va_cdc_dma_lpm_offset;
-			va_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-			va_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+			ret = lpass_platform_reserve_lpm(&va_cdc_dma_lpm_offset,
+							 &va_cdc_dma_lpm_remain,
+							 LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2,
+							 &drvdata->mi2s_lpm_offset[port_id]);
 			break;
 		default:
+			ret = 0;
 			break;
 		}
+		if (ret)
+			return ret;
 	}
 
 	return 0;

-- 
2.34.1

