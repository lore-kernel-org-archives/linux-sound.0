Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913584;
	b=e7AJez0Iam3/DGDZbyRy3NmuA9GHV6GY9Uc8EfbE0uI8Wwc/1JPZgbnE6fbNpl07wuis
	 vKb1RTv80qK2C9nBnIhaoj39zzFJPepBKeHCVESmpbfAW59fctUxj5BBw94STMJep3+TC
	 O+T23Dy69iMqKDOrVinJCGPd4NFQ7P9vmcPZ4axqaenZ/J4UxVJR5AOjrgkM2g2+LGkiy
	 TlCpGkaGj623RMJHq58SY2sDDWNQOSc+kPg0YkOp8RgqpMVfmyhFYPbIKrXqaAuvWRPM3
	 MDrJ3tWjddeWSSxNM8BOItrNtK0PUHTDXCV4bLbPHAJS3UEI8YkaLNwvR0qRk0Bv1hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=JPWFrF1oSdbrPDulAiX7txv9RC31GTX3wpOxwAuon34=;
	b=5IC2e+S/VDnBHd4nWObKesLiSf72OhFM6UEHIdK1qJVztS5EnwhGhR+2Mb1ACvMlf9Vd
	 TCVdy+9Hvsficzou7NQamyCWd1YtydHGF0+dmuPpirBbx3qFDUSyAj4/ITQb8GAHlvqcK
	 +MZOei6Ek4Q1ier2kJTEnsIo/1mdjH5Ba54D4i6wFmLwL3Zwx5Afjq+utrxhVnPgWx4BB
	 VlYZIhEqdnOjS+nz4I18b7NzujdBCKMdF8jD7+UliE5gww+JDwC5v7GMGXW82HVv+b903
	 VZ9z9wO5xfZWmQY5MX5PXmsyORk/643NXzvgo43fgPT3NAo+Aqgb1qK2cP1wsCCHyKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=euLeuTal;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A28606A31D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=euLeuTal
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1550220f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913583; x=1797518383; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JPWFrF1oSdbrPDulAiX7txv9RC31GTX3wpOxwAuon34=;
        b=euLeuTaly++/WzNOoxzA0pHahxomP9bbhD+PPMEpkdZoP+2PqngoEqSz7D8PCER46d
         vR88SMqeSCFPIVF6Eua+ahDe0/gvWiOxFUP7cJsohOxWrzYT+C/Ohqd+PViyXI5Mt+Uf
         vWkc7AiXXdl79oHiRQ5zuiuX7xw//J6LRLBVO0+/yOjsWOpFGeDMSiQPYMb0C/aiQt64
         vCwueIkgIwlOErQ5T9J9QeYU+cPAIoJfUGJh9e7+pYaMf8vaIvBo3BTEmEm3Pf6A5n+f
         UBdXx9X/bUeFJJ66vMWtrzPR+vMRoq0BR2Ic7UjEH1ABXdcN77lvKLk1NRktIO4ZWpX5
         nsTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913583; x=1797518383;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JPWFrF1oSdbrPDulAiX7txv9RC31GTX3wpOxwAuon34=;
        b=Ut96sRmgitiVQk3lnVSMa+s33Syky9NFdS6Gv2QiL448+TabOIYfEcbdsqOu6VpsHW
         k3u1QGyoDTbPtc7ZVZoj/u136nVmThFWp/BCYQcEXT1oAOL3jc3F49Acet0UAgI2an57
         4UrI1Czz791B0/8dVtA67iNKCj1O+4sNy9THqtPD2aZp6K2E2xGzmerbNTfQ7LBNgKbZ
         kWfDooUhJdAzDGsgSWUoRJMJYbNyQlqqZX2egbJIsIZp5vuU/BR6cuPZJPvSOQtqwejl
         4EA6PblBNzSjpLkPvzPdDQF7gARMN8kMdLkhkqNWN5TnPeocanVOZRgFv6kuHAC99wbU
         bc1A==
X-Gm-Message-State: AB4q+uEcoaGDGhlQcOOEIN5tjqU0LKoL94abQd4D4BK7X1x9MMApu8f6
	wKMvKjfdBP2F/laihQN3EmCLdiqA241GWy7hhLNNkgKSBy81pXL6GZsPvNJK1RYaFpI=
X-Gm-Gg: AZFdTZfx90lc1gVwEncrQ9TXKKGznrY+tu4Cg6uC9XmPPwm4iuimVf0cySzWw/yqwNP
	DWjfp6L5e6x1/BpBDWbKcn1uPpymRUTpwgKpvJsjKenbDQ5s+cLaCbogYAC76s6YZ1yUfGxkBBE
	nSIgK2CIN6mzPTzlNNo6JF0txullvkdZQNtUyGzAXj/JYUspuhz+XNvt+vZaWwLUteNbXhbwsh7
	k7dU+8vueQLzro7eu4boksLxbuuQmeIG8cPjfR6zyvv+0LaTkz9uhiz1XLXthThzLOwyeFIOEos
	fp+1bry+YrTPSs43uS0RJCZuaJWDZL5VPylPAZxs376ePFkxLRErJZzpjvvNqefS6XEvySQ4GoX
	p9fPi3yufw7t7I13Px41DfLpnkcLu9yDyO7BIeBdsSsimKOPsBOLjTvAU8sWaiyvtWYjdeNJi/c
	X4jscbH43OXqD+ergmkm2huNB6telBE/o9yQLvwx5DpxeiFKDZOyUSDh6QfN3yH9FiMkw4m+wOS
	od9bUn+WFPFrSH6+Su7ScwhLP65CNuAO1LcoPIFDUofyXz1qyKeXj8AetQS5qJszydAtituYQFf
	fA21vLZNmgItqa3XApqKx5+pzWDLaUB6OtnUpCnZ64fZgH/ncw==
X-Received: by 2002:adf:fe4e:0:b0:4a8:5a5b:3b7d with SMTP id ffacd0b85a97d-4e04b4a3284mr8906118f8f.56.1796913582765;
        Thu, 10 Dec 2026 06:39:42 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:42 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:31 +0100
Subject: [PATCH 08/14] ASoC: qcom: lpass-cdc-dma: use the common codec_mem
 clock rate define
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-8-b90ed214e5f3@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1908;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=0Ni/Qm1sXbVSd7XVB70Tbc+VJcsw9ePU3jntOfHK4/w=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmjTbv7DLwSZi9i2vyqtXRw7e8COu/y0lDY0tij
 S/ujjziJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5owAKCRB33NvayMhJ0enYD/
 4z96VXYtof1Y7BQTOPXOXs507fYl4obw/gSD3UV5tzkQCFedT1NJaLVcTQmufVHefWjY9jtFwPxRvp
 1QDsomXSJKRVxSMxDOvKLGDQwsqQ4HthRzu8Q8MHqZuTOnn6UWiK1D9fka3iBjlR8BiQ/3jK5oT79u
 Mnautf8zj8Xw1hT5R6Uu+JOhGGEHNFDSWECpCa5X8y+PsyaH3kut8UeI8uU+lHuR9kr5QUL1Q/wdg5
 CRMQmptr2iogJblLOI/HkvHm3oHMpk6e4ixsH4AeDjD0/94HTbNQMZ0BQyle4T7yty2qsOVTwhjXg3
 JpAZCB0oEwddqaqrWeaey+V4zAQ6wXeODqBqcDbsZOg5iIDAvTcSuajImodrYq+6w00LeHZ4nygq0v
 FFxkrHwpfySXjdrVSbTmTS1tv/jpnb5JyPxKtJkBYOqq4Fj5f4Um9mc38xtTcdBrDBckT3JQJ1NQit
 ciZ69sCR5gmcaiVyo4CT6EduOmy+jzT6Ppj1lx85u75hqGiKGY/RG2finiPXLYUPlgPtu/Le9JD6dh
 DK7EQkQ28L/UgEnz7nvBj3gBIO4y4WxzBb5HbeMMqaQ8c/swWhJ8FeAY/hbg/LzzCaXtLn9NOuFOxX
 sc6ZCFpWGBf1PUmKA16lgzDRd1fDq8I8VrmwIRZrnD1u3qzOcVqJWm4BW+eg==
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

