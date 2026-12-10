Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913586;
	b=fRwYDkBW5hSuq7wyWTlfTsTJfQAwNEbU42oxp5lfgV//xGagBfLlA8ZlZKX6lPmqwRDR
	 XMmtKUJpTCnFU5QN81LrQoo9SKz12xIdg4zHl5AcsRZrq2oQOEoHoKi4QytGvkGJm2qCi
	 Qyduw/xFrKm6IQwMjC2KAe0nKHmzlVHdAaQYJqzLmAmGF0nYxOh/SYZWTioXvLI0q0v2l
	 E4EepknnolaxLphxZ1I/dk8fIP+XVEIU2EV+tg9eeaFluV+rAnIiHvYUCp2eifPS4Abfr
	 0+ejQZxzjTK2n2N1n+e7i+Pqsz8bU5kZn4FPoLJWyfBsFGXZYDMqePLraVLN4CIarMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=OGBvyrhvhOdBoNxVWY8MgmkAjLjySB0zfh1yeAci+a4=;
	b=a/BteDiuCGTY3dm9GXpgvblz8ME9pkTebBVP5ilftd74MGcpVCIRcJHnkJWneYLs9wGE
	 BKdmZPaUnpODP1yYJh9O6sz80y0+ByXJbcD0CzKuFgjt6DtcQcRxoh9r42VVepJTZ229Z
	 RSLLk9AT4Gi+rvuXJ4Z1c0XfmffT4+AV7OBPq9103jVYS2hUCGKch+CmJ/KE87nkSXIBX
	 mN9ikwD4+xOIidOIdv0e1mm224V2Ekpf0qHp13nQqSD513lr8ESTxhuIpTuMJKYEMj8HB
	 g2u05W0uQoE1x3G1VncTNC27B7vAYqZo6QDazyA8Xu4cgJWJemFaZhbeF4QzqMgLa2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tHQU4i7f;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79255606A331
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79255606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tHQU4i7f
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so565876f8f.3
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913584; x=1797518384; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OGBvyrhvhOdBoNxVWY8MgmkAjLjySB0zfh1yeAci+a4=;
        b=tHQU4i7frAlKwslaXEaC+t7kMmh4WY8fyTF4LTdMmQTCjDLTuMkG+FPCwEG9bmDFnY
         pTfig8WbizbeoY8/+FKKYfmkqILN9P97Mueq67V87S9kU8Ih4Ghts4Vb/BR6HVGIGD+7
         gVjXK6N+S5qdO5RGBnbw7UqdL6OibsYiS/Xvuw4Wsqo77amOzC8aKAQ2/Q5+nfxmlhe9
         Zhoz0zfFKGuFPQxw7FYOey8kc5OldXMdHukxCMvzujqAb/lQ2YwXs3vb8jnY5o0Ih8dO
         9K4haryM2KC87lm1WLKu/YwD0jxVW8ZIYlGfUbkNb1ECvQ50YiuYYfqL7iuD1orCKGkK
         YMLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913584; x=1797518384;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OGBvyrhvhOdBoNxVWY8MgmkAjLjySB0zfh1yeAci+a4=;
        b=vmHkPJmKLhc+qrg9AYsxOD4Raiz2DwaVBkuSlonjFvGBRLiOatCfzwZJPH+CXyLHDq
         AAElXGUQ/YAmalUhuyOg/NgiU5eJPSBXiudrQBLx9fHFxkskX0yCtD8Brat2LEj6efHi
         SHLDAWtWYMjdteerdALOZBWxR0ff2rzabkybZFFRufz0fOhBA9DPnfFpq3WPppZ9Ba/H
         tCQBa40M6AozIRr5Gyca8NcyVbXoYYZNz3+2XROC0a1kRJZT0PnFuQd4qZ/hFDIwI/wD
         ohBTUWvUEKL+vsCFwO2r7CthjkpoPp5QsNIG09YPd3J2+AliGOSl08KnVpZzfGa5W7hh
         5F2g==
X-Gm-Message-State: AB4q+uEFKWjkIQVTFGdpNR0LmSfBte3Iw7CxitwGfCVkAJ02Q0XZ5+eM
	/GRYFI3Ux0XkO1x0fAjXQ5the2q434uwgrwa8l3hdLWZaHjg8kCxetYSTsKKGlmgU2A=
X-Gm-Gg: AZFdTZfxFD2ets5mklSnMFXrCH8TJHBzhsECX2Q20QcZlDkKpyP6qUoWuf+5gO34Wc8
	fXXkoRFolY29hhvLjUeHvyNPGysZV40U25uS3twOIsa675b2VGBnyEQLwdg7jeoKLpyynQhBQsq
	tFd1lbkPfTZCz2lfdkQH3UYdbRFD9joR5D/1gdL4acmb4Hm+4pDmJJkOiTSeI2zFJH99+s1vicb
	UTSCOdNFzr2KOGCKzLlLhjf/f5AONdKNYe5QS3CD8PNtDrckdPSDn5K7QAKMxFw/ekXnPpYdg/s
	wZKH/mHITp6uM+/k7x+gPlip6Xga7FEO2mfYu1/1ZI0rHueXoz9VqD6oJ+rr2NjZN6rC9K8VdEm
	kmiTxoDzFudzHOPncig9uFW/LKVTVQJXJTZIXhPFAWS4P5+3vl0trqMHZVaTsTkms2e2K2y179e
	z2/lVCfzdClgJ1wjOptNNBiVKoNRv5x5U43Agf0NZpF8uKB+G5PNieM8phxQdBMRwdD3PAIdkSx
	Hntigtso5chm6ijRhrT50fI9EsWG77lFiJr4fkyDozGhO2NmQvE061CtBUuhmEQsTU5aL89Nczv
	nb4O4S1J6B0uSaUQ5JbwkkXqiMW73OsyZBeE08WOGavzapXfMQ==
X-Received: by 2002:a05:6000:454f:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4e045b74f20mr8682898f8f.15.1796913583588;
        Thu, 10 Dec 2026 06:39:43 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:43 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:32 +0100
Subject: [PATCH 09/14] ASoC: qcom: lpass-cdc-dma: check the codec_mem clock
 enable in startup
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-9-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4634;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=hzzefD2ggiP6WQgVIwVsf+RKkS3iwIIJqVStX1gWZQY=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmjYobAvJSLiNye7AmB2W2hxKCRVlKSsh6sBrXg
 XWJJVbqJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5owAKCRB33NvayMhJ0VFRD/
 99X9g0Z4JKy96cF81lUAZrl+N4Cjz8s+qJSCUYP5Znakhx7eC8FoOWFc21OeQ2kQW4yL8wgwIcarNB
 rncVU+JCJpHgWUi1dxhvAs3ZTtjX/11E2MYxdwMwaBL2Ckr0UNQHp3fVLqOsWSVDqmT9gEhb1UUT1A
 191a0UNfGPvnvns4s+vEFgAWZ/EKjVOrltEumyWWBgtBt2zT1p6jT85Ut/UrGjyOgjXN/1Censphlz
 MeoID01sOIa5tb2S/YAW8RsUUEk6bKISyCGkCOpyV8F5SBaRjyIqjeoCf4t6N1UsE0xRt9CQjVTenl
 tZ+nDm5QuveF9hqSo8FeEgR6Ck86hK/AO7LgyLGLWsOphWy7SuJcIbylQZhp5UkWzOo3XaawMCnpxd
 MBf1Tz7bX02BL27cLLiyayr1+aRl2PvmjNAZJYULRXn8WJgrhjrWei0c8AIIbzxyngy958Iu1avswr
 ASKulDV+iT9d5RGJw7tBwWvrvk0jsT9HIj/74/zglRV45J/PhnIqdn3w828tgaqr3kneXSvcQ0gcge
 JjMUekvH3qMdV4u0kyklOmxLYLT6e7wfW8UC6wtWbKKJPno7rO5AMWTuMFCmNHWMYVwE5jCfIGlfnU
 1Cz0laVd0yg02olom78lXYY7vC8d+br3CH+cU06eGZh2y0L3J6bKR2z6ZhRQ==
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

