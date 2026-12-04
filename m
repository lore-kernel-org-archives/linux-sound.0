Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399614;
	b=W1iq2q5w6Q+n0rv0L0cKnzjNBrEmfApd7iBiLHRN7EBipRuyWQ680LUxMHB1eyJQ1ngf
	 VBQpp+lQ9EAUuENHVqVsuJGmPa9xWPdYcvX2grum17XTPo2lfLSpP5X0gJZLJQmOmqjgP
	 ok3obwJjJkL1TFozKdePk0/jSq3vZASW9R246HjBCP/pxRQre8YzKejrLbsVmulGzEtNI
	 sx8pfpObIN9Iq6fsbReqmLZCZVzuotRzNdcd6NS4gz9asbufc65fOazbao6/nkIuVtwhR
	 xvWFu7l1eCrRZMx3hZ8BNGmd2XnjEG37radGYvw41x2aPX7nYWnNja+RN3p/cLxsESQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=pU00y6ZXZp2/m5IiYMuEoa3EZ2Cw1dtKHvVqjAksugM=;
	b=jiW2X78n29vGT6nwJI2M3GhNjdEO7pmNpN8IpI+khNXhb9/B9XOEBwQQuYFh76Du/7UE
	 cse2FNG8AakqHc47ABoVKE5fuZTDPpjWknLfgY5eRArOEJug4zQRC/MJFlLthY8Ah0bBz
	 ePYoyD5tHrP6J/H2H+N4xJgVjQJNwqDH/+vEsWK1guhsVRLUZUlOmwYSCBdQszvtlwPA+
	 veUJWYafueEbo+/J/OUVRC7TbYCrr0W2JNUW5RON0laLhGc5ZwGm2v7GDnbjFbSooznKS
	 FUXCEsbYM/t2ifd6GjbX0Jv2G4dgVMcIxGDJx2YGggefRTIRN1olizdtjfCmLbwGX7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PlYEJUH8;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB3060A382D
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 15:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB3060A382D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PlYEJUH8
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e3b22e971so593135f8f.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 07:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399612; x=1797004412; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pU00y6ZXZp2/m5IiYMuEoa3EZ2Cw1dtKHvVqjAksugM=;
        b=PlYEJUH8EVw5Q1/9RnFPrcvf2yOZhXQDq99edlHSd80gA2j27iYQv5JhsqSs5+wrGg
         KgSkzl7oCs375e6shKpOBTuFfs2/AAA1u3fmrQ2cszMEXQV7ZBHTD61N53XGVo0r4k8E
         K2sVA4tU5a25qh4iaV0IuLoeogkWEXasKoqi48tF6ymNhM+1JT834/pKJhee6tQVhk11
         xuHUJpN7J4k2laK5cwP7pb9qgR13xFWYVDRkge0oaLEqk6kgNMruIlNe+BPCqaoYXZkU
         LlWkHGYjXIPKPo0bWola1TvOahPpL2H7coH03X4KqIYdvK3WI75uB0dJNI4nlyggfNsF
         hjzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399612; x=1797004412;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pU00y6ZXZp2/m5IiYMuEoa3EZ2Cw1dtKHvVqjAksugM=;
        b=2lvXPkLxqIPHFDnsqiRHjhp6QqLfqtHXOomIKOK0UA0jIXDDoMmyhT7JAURWiWz7+1
         aqftGEWoAz3n2glQ6o6Obqtx9euGN3T5zKTgTsRct91ee/dlgf5hrYVpL2Rph0ZqhxAi
         wv9J30aSKRQtmY2uMXXUhCWAVVnMyr2bFxpjjo4NP0excRjfBLNqqYcBN9QHz17CbyxK
         FhVsOt85MPBTXD4G6RDT6yAoZJoN0mYqsk7dZ4a3mTMTiec8p8Lu1w6HdqshaFNQZUhk
         fyysnc5VuLHgoUF+9s80t6//bHAtGep1lNyiomZKpykuTBAGUWFCrr8T2mNmi9r/3coO
         ZO9Q==
X-Gm-Message-State: AB4q+uEzlPVEHxDHRXrpYoQip/0MbxyjbHweQ5pGjU0RsKQKsNPhB3OV
	x7am0se9bEzOQpUMauPEwk4TzA/B0TStsHkX/yryqGTdAafJrjFr5Q25TUlDZlE78HQ=
X-Gm-Gg: AZFdTZccdzHhIBvIDXSnFZxxL8gbdyFQO7TUgfIU0dNgGDHtKUTT34qvJaCxq3n3OGI
	v+/NhSClahWXPEFfofIYALktPFWuvMgXrh2W2+TWiDkwSSqnnWVkE/6EYPytuCqbCovJHvgbpCM
	SWCkRbgoiXLqpBEj8JEz8WhVph2A/fgg5E5gNWtzc64HtFDsBtYy+wS/h0odAAMK2D9WG31hcjn
	nj6rGrqvhD0QpiZdNoT30UpsewjpqR7LqDNBy3vbBiyMBZnO8Jxf24tiOsbP5F3HUpln0wed/QJ
	jmVsG74SrNi/1pCHKHCAdrr/0W3NYDgApE62jnx7S6df/Wp74ZunAuWDDgrZHh1TbKYFDRm0Dr+
	wLqrwtiFKAmqNz538aZ9FysH/6NAVvIcbL4tsBroKAmU4VK6pzaOG2fGVakauecKe57h3oYEkzw
	hUvIo5weDsg4GOY063iHf3+DFQHXSLi98Mg1qxBOXv10vMgLRL0Uqe3pTftqXY8dP2EnRIOvW8n
	dm1JfJNgg1c3XTDtTBP9CI4fzwKitG8TbwjoyVKWVHDGsvPjCvSHleGBFT+ZVxXo02+EH3Lif9j
	w6Ha9jdfRZZJyxx/of3zDLwgTCKegMp2e18IQvG4Wl9WNdfSgA==
X-Received: by 2002:a05:6000:2b89:b0:4b3:71c7:42bb with SMTP id ffacd0b85a97d-4d1e8dbce66mr3096847f8f.19.1796399611831;
        Fri, 04 Dec 2026 07:53:31 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:31 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:18 +0100
Subject: [PATCH v3 10/19] ASoC: qcom: lpass-cdc-dma: add support for WSA
 codec DMA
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
Message-Id: <20261204-topic-sm8650-el2-v3-10-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4127;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=/ovRO+UOcxnf5QLSf5azXxbgOEDV96r9W1Eg013mBDQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHtQ9w7bOfrRium9xJPq2v9CN3pK/P3xqrxdCrf
 qHDK7x2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7QAKCRB33NvayMhJ0YWVD/
 4szrNsEuWzaEfWVn1XqpuYuKczTSmW6Atj6vOb6Ah49FdzLegNRxyZtaMkkh+8ngHycfZjNuIUPvV5
 QkUyHvlzSDqSnEFq/2YXJKkxLFshKjtKJDdhwSZMY1owgMFDPE0+a8Psyr4SlUw8WR/QraqZ1sULKf
 F+JBUV5vmSWIrVcVNfo+WDBvoc8+39ILH9YaXA4reYo9SEl4Lmo03xZnTjabu6k4k2ECy1OquTlW34
 mcF/ypVmAInavJVrCxPe1q/LrNb4zmGKd2Zc8EOdG49S2D+QItf/Egd0D5d4lmtiT+CTFUi4DuRN0s
 ylPcV/oYRAPn3cEasBCH+JSvpytYNhzGQaPE3bf4z3vUO+gUtOWrcNJvoPBBv2h3l0yOiEbiYtgDQd
 9D8oHWF7b891OH7mdkJKVrsv4aPlTRAIgfvzUI/b2pgaHNB9f1ES88BDbAioS/s/sPcxG/LTTeUMgi
 i2XoS4dyLgPQ75ppBv21aQHmhLcTwRebLZWXVl5azsgg8AE6Bjq7K3uFTP6BhlPz1QH7QpdsXopJp3
 P4YADKDgjpRo4KmVD1ARzTawirmY2nteY5dsKVcHZswUu76V5muA6H/GsYygs5pgCBxCIkfkZDihKK
 oRQokWU6SSKDMpxkkW8045W88zu/DMvOyllpEkW6Ikwf9gNGYbab+W6oVRfQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the plumbing for the WSA interface in the lpass codec
DMA driver.

The WSA interface uses the same LPM buffer as RXTX and
need to enable more LPM codec mem clocks.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cdc-dma.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/sound/soc/qcom/lpass-cdc-dma.c b/sound/soc/qcom/lpass-cdc-dma.c
index 2dc8c75c4bf0..d7f85a4f9d99 100644
--- a/sound/soc/qcom/lpass-cdc-dma.c
+++ b/sound/soc/qcom/lpass-cdc-dma.c
@@ -54,6 +54,14 @@ static void __lpass_get_dmactl_handle(struct snd_pcm_substream *substream, struc
 		*dmactl = drvdata->va_wr_dmactl;
 		*id = pcm_data->dma_ch - v->va_wrdma_channel_start;
 		break;
+	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
+		*dmactl = drvdata->wsa_rd_dmactl;
+		*id = pcm_data->dma_ch;
+		break;
+	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
+		*dmactl = drvdata->wsa_wr_dmactl;
+		*id = pcm_data->dma_ch - v->wsa_wrdma_channel_start;
+		break;
 	default:
 		dev_err(soc_runtime->dev, "invalid dai id for dma ctl: %d\n", dai_id);
 		break;
@@ -68,49 +76,68 @@ static int __lpass_get_codec_dma_intf_type(int dai_id)
 	case LPASS_CDC_DMA_RX0:
 	case LPASS_CDC_DMA_TX0:
 	case LPASS_CDC_DMA_VA_TX0:
+	case LPASS_CDC_DMA_WSA_TX0:
+	case LPASS_CDC_DMA_WSA_RX0:
 		ret = LPASS_CDC_DMA_INTERFACE1;
 		break;
 	case LPASS_CDC_DMA_RX1:
 	case LPASS_CDC_DMA_TX1:
 	case LPASS_CDC_DMA_VA_TX1:
+	case LPASS_CDC_DMA_WSA_RX1:
+	case LPASS_CDC_DMA_WSA_TX1:
 		ret = LPASS_CDC_DMA_INTERFACE2;
 		break;
 	case LPASS_CDC_DMA_RX2:
 	case LPASS_CDC_DMA_TX2:
 	case LPASS_CDC_DMA_VA_TX2:
+	case LPASS_CDC_DMA_WSA_RX2:
+	case LPASS_CDC_DMA_WSA_TX2:
 		ret = LPASS_CDC_DMA_INTERFACE3;
 		break;
 	case LPASS_CDC_DMA_RX3:
 	case LPASS_CDC_DMA_TX3:
 	case LPASS_CDC_DMA_VA_TX3:
+	case LPASS_CDC_DMA_WSA_RX3:
+	case LPASS_CDC_DMA_WSA_TX3:
 		ret = LPASS_CDC_DMA_INTERFACE4;
 		break;
 	case LPASS_CDC_DMA_RX4:
 	case LPASS_CDC_DMA_TX4:
 	case LPASS_CDC_DMA_VA_TX4:
+	case LPASS_CDC_DMA_WSA_RX4:
+	case LPASS_CDC_DMA_WSA_TX4:
 		ret = LPASS_CDC_DMA_INTERFACE5;
 		break;
 	case LPASS_CDC_DMA_RX5:
 	case LPASS_CDC_DMA_TX5:
 	case LPASS_CDC_DMA_VA_TX5:
+	case LPASS_CDC_DMA_WSA_RX5:
+	case LPASS_CDC_DMA_WSA_TX5:
 		ret = LPASS_CDC_DMA_INTERFACE6;
 		break;
 	case LPASS_CDC_DMA_RX6:
 	case LPASS_CDC_DMA_TX6:
 	case LPASS_CDC_DMA_VA_TX6:
+	case LPASS_CDC_DMA_WSA_RX6:
+	case LPASS_CDC_DMA_WSA_TX6:
 		ret = LPASS_CDC_DMA_INTERFACE7;
 		break;
 	case LPASS_CDC_DMA_RX7:
 	case LPASS_CDC_DMA_TX7:
 	case LPASS_CDC_DMA_VA_TX7:
+	case LPASS_CDC_DMA_WSA_RX7:
+	case LPASS_CDC_DMA_WSA_TX7:
 		ret = LPASS_CDC_DMA_INTERFACE8;
 		break;
 	case LPASS_CDC_DMA_RX8:
 	case LPASS_CDC_DMA_TX8:
 	case LPASS_CDC_DMA_VA_TX8:
+	case LPASS_CDC_DMA_WSA_RX8:
+	case LPASS_CDC_DMA_WSA_TX8:
 		ret = LPASS_CDC_DMA_INTERFACE9;
 		break;
 	case LPASS_CDC_DMA_RX9:
+	case LPASS_CDC_DMA_WSA_RX9:
 		ret  = LPASS_CDC_DMA_INTERFACE10;
 		break;
 	default:
@@ -184,6 +211,11 @@ static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
 		clk_set_rate(drvdata->va_mem0, CODEC_MEM_HZ_NORMAL);
 		clk_prepare_enable(drvdata->va_mem0);
 		break;
+	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
+	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
+		clk_set_rate(drvdata->codec_mem1, CODEC_MEM_HZ_NORMAL);
+		clk_prepare_enable(drvdata->codec_mem1);
+		break;
 	default:
 		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
 		break;
@@ -205,6 +237,10 @@ static void lpass_cdc_dma_daiops_shutdown(struct snd_pcm_substream *substream,
 	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX0:
 		clk_disable_unprepare(drvdata->va_mem0);
 		break;
+	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
+	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
+		clk_disable_unprepare(drvdata->codec_mem1);
+		break;
 	default:
 		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
 		break;

-- 
2.34.1

