Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499311;
	b=RMeQ8o8NCsjCzs46CWB+dV68wzOkvjLtRul9uUAoeYN8GP4b0R1/ArrfsMHzeAPADMsQ
	 rM4kBm5kzCAlCEIWIgYkodqKLfpvm6YpDgloNgqyD7bDNj2RUizlz5Bes2YcoJ+4qyTyr
	 Y9LCV5YulrLgMb7+oZf1+O27yWqdryaEZV5AEVMdbBqSSPo6iM1TDLCHf9Cxd6jThHIkd
	 /E6oMZvrkbhlcEHe6loqfrvAn+0AFwPG5R3paSbn8QSwMuib+oOZyxuf86BMP0CIb5oCd
	 H8+g4HiGAKwXKB31xMgWnZMkZwfKd9tqyrdvwoCtsMv++sscVvd2XGS+1MjT/agY3zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=40UxniWYuplJfYAbi9NyE+Fjhwi/n3pOUP1ZsVINepE=;
	b=3HWis9pl4YhclKH5eC5kfgQ+KdGhv5N6a+7Qe+wnr0/qpsjN50plXCmk5yf5Ql9blcwJ
	 oRBMJP3Ea5g25YCCZYZq1dnPiAUTJPUDELoXGj5j096tf50I4FXnoVRalyIIUDBthZ0ZI
	 g9isruNpbXys3BxqrGedLXtJIfe6tLrqmF9srVWJ2D/XrsfCclyYE/ty5+Ek1DwsRefo7
	 uDxm37o1ygcD0V8h1LH8vLkFCAJxeepo20Lq+W/kvkz05ENWzVnCGxWAI4trKVypzblGP
	 tgPgY04PLovEXvbnLLgRmfvKrlkyN3ZNPKZiwH9/VhoDPm9LRFlCqePFi/iGipyAfBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WYvSuplg;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96390606A681
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96390606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WYvSuplg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a32576da88so271769f8f.3
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 01:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499309; x=1798104109; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=40UxniWYuplJfYAbi9NyE+Fjhwi/n3pOUP1ZsVINepE=;
        b=WYvSuplgc1J1qlYrjrQTLBozeYlyvD3ePNg7s5Ay5PcPnXfOS1RNOoODsb8DsgYU1J
         4Vv/4SC5Cmt7oR7xQWt/03MHUZ7XR83OfAR+UNag8hBmfW2nDbyqUCFQ0/kLIGIBZCcr
         nNj3NuHA/Vg/VTZlESuIcgGyHrczeoveyvsoa6hNT8hQhhMGCOuLTdrnwfcAxK7WCx5h
         yrmZcY8zkeq9zYFYB0Wz4ahJjQ0JiPSUm0oLaNGb3ECaowgpIXJMFElJW/hWcNzjAdh5
         7BocmPLDv3tjRWglvervMBkYC3inffyYu+ALbI6h7Z+JgYAas8ezsfdAf8yicVdsGW7d
         P/jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499309; x=1798104109;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=40UxniWYuplJfYAbi9NyE+Fjhwi/n3pOUP1ZsVINepE=;
        b=Z4Td3HUpvo4JZg+b9gJSJ5A5I1jif89JmfTaklG/p4ynhl50Y45djYt5NJsk/l7uBr
         53uBdsQ6orbn5Kk7/xZv6GWcJnJjipEauDt5SDnKBuXBKWeBhmh/fUYbqc/vp6AFP6LS
         3k7mUDP39CsMzc+AToBZY6eUZFia7+lv1DLN23JY0y1BKx1/YSDyL8kB9I0WbN8XAf9s
         Szc2XKxAKNRMwOm8F+8qu2flvN9Ov1JAVdBBb4tJrm/whYd5qoqBRgNC+GVRKkasv/aE
         sClAWbrBl6hmgLWC4f7d4c0qbU3tYFkH49IQ+wUieuUk+DP2uq/+fkHfnZ0DkuL9cuek
         9a6Q==
X-Gm-Message-State: AB4q+uEx/ikrfGjkOAPh/CLreRUcJhhyHEr3Jovfgu7gjKV1mPsgECvp
	T/qdvPTUldFxquGVTXuYhoRFrOG5yQROHBWUPrSOpAtWU5QCvBShKQUWN0DsNTjethU=
X-Gm-Gg: AZFdTZedEV7vkEnH3g40iua8YEHE3gXY7PeFVOERvs+xdJXoDEA1JxjwyBxBVZUVghO
	gK8K0PbOp+sf7GzDJvgGPVgaXyFx0a679C4ZrVMuBuSbZXFJfZooZTe1Iby5sfqINl9JDpMpFxC
	LG+fGztq5QwuOYTA8oZ7llz5kQE/Dnx4ZI8Do4JvjRwPHJF30N1ppNRGxmuaUYC65Pubm2ZfRYf
	/k/pcjbRV4B9WuEUstXs8y41u5SPfix5vj2g0c+skYaQdIp9BRfWdzxNEs2os7crrG0DgJLynFE
	GoFIAsSzQm0lFNNlDBpmpsQXWZjZTLkQxvbHc6erdwSaxBQ1JmygsFOkwXe+B085gQNSFID5NX8
	EqucM42WV/0PtMdYJnJHRHyGz9ulW/aXpEjJlf/wkIK57qg5kALXgfEGDPfv3LOoQe+czYEn7IY
	ird/65gEEvUk6Ya0IIAQPkGmuNaIkqEhk3Ol+kQmeCcmh/J7OvgIRXXASeXkXT2lzJvyUj+1GQN
	5kd86/GQ3Zpo5HpkSKHOSftJCVKR5Sz2tEEt1pLlv3tYZa79lYZCeSzS/B5/H8wkiFvO2h5uvDq
	KGGEFLIJJBKdwKdmDENxYsZ8O2JfvUgoxnt+VzieydqJ/i4C97mARxN5zFkdXMZHbV18bX8=
X-Received: by 2002:a05:6000:230f:b0:4ea:ee80:7fb1 with SMTP id ffacd0b85a97d-4ec1d5ae638mr2284175f8f.44.1797499308773;
        Thu, 17 Dec 2026 01:21:48 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:48 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:38 +0100
Subject: [PATCH v2 14/15] ASoC: qcom: lpass-platform: fix the LPM buffers
 mapping lifetime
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-14-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4463;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=ivfAi78QSJRFlznr+bsdezgova2A4GcGsj6yvTRXU4M=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mecI3FAnpunSVU+Tzs9C8d/CprZR6/l09cuhdh
 7pKstiuJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpngAKCRB33NvayMhJ0UZkD/
 wM/ETP9Giy6NmJ7A7tGf2eAKcw3s7FZzeX6H16q1SQm9ma5VS1zk0R73w9YWVZvi6Buw9VcQcsHAQm
 lxS67G9C0NVJfu5DscGIQAKCxJjvJQYJPOrqrxqUPeCiFMJSC0dWF3WgEgXlb+u/4Wy6J79fHHuhqE
 Q6O9o8MNgAD5ijw7WE2k3C98cDcsWAGIIrjyX2kbnQP8qrhh/cAPHveInHRDPj/L1M56OCwQhhLFjK
 pa7ucLwx5w3T8bKWtdfcmpT42f2Lj5IDg8xdjCPKRPoGPxvJGOTEUBo7GSiejub5ZQYNq8VWbL0CRz
 P/6v4+/9Sgrf6f75NNTsabFFJA4/bdtGTvrQYQJH5oEIdTctx3mCWRYPa2SB6psuaxHwPK0mgZZQ01
 SegTATF+rylgD4LkOJubLstiNFMUQ81FzUhBSrVPb6tMMDf9m9iOhDwVY7VeKKLmH8vXwIq/ppfw2v
 c5wKGs7nN7OOc3O+vBP3qT8OpgPbk6NEb7rK/RCoC9DAt/hGX0dy+cy/vG0C+7+NTorYpiEfFh6vB3
 C9cO8UGwCrDkbXAy4BewAXyC9XpRe+SfgykyyF9sT0fjMw69ytJK0fR9zDdjcOBfpyQaCY1u7uk9Qf
 kO2XZBXJ1Ecu10F2fX8e5PQHFr4d4i6CLLNSs1zxbXCihitX3N3Xozr9vblw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The codec DMA and I2S LPM buffers are mapped with memremap() but the
result isn't checked, so a failed mapping leaves a NULL dma area which
lpass_platform_copy() dereferences on the first read or write.

The mappings are also never unmapped, and since the buffers are
declared as SNDRV_DMA_TYPE_CONTINUOUS the PCM core frees the mapped
address with free_pages_exact() when the card is released.

Return an error when the mapping fails, and add a pcm_free callback
unmapping the LPM buffers and clearing the dma area so the PCM core
leaves them alone.

Fixes: 7d7209557b67 ("ASoC: qcom: Add support for codec dma driver")
Fixes: 1861178fcd77 ("ASoC: qcom: lpass: allocate LPM buffer memory to DAIs")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250324@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250333@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-platform.c | 48 +++++++++++++++++++++++++++++++++++------
 1 file changed, 42 insertions(+), 6 deletions(-)

diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index 753c0194666f..4c311f229650 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -1383,6 +1383,15 @@ static irqreturn_t lpass_platform_wsaif_irq(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+static int lpass_platform_map_lpm_buffer(struct snd_dma_buffer *buf)
+{
+	buf->area = (unsigned char * __force)memremap(buf->addr, buf->bytes, MEMREMAP_WC);
+	if (!buf->area)
+		return -ENOMEM;
+
+	return 0;
+}
+
 static int lpass_platform_prealloc_lpm_mi2s_buffer(struct snd_soc_component *component,
 						    struct snd_pcm *pcm, int dai_id)
 {
@@ -1390,8 +1399,8 @@ static int lpass_platform_prealloc_lpm_mi2s_buffer(struct snd_soc_component *com
 	unsigned int port_id = mi2s_port_id(dai_id);
 	struct snd_pcm_substream *substream;
 	struct snd_dma_buffer *buf;
+	int dir, ret;
 	u32 addr;
-	int dir;
 
 	if (drvdata->mi2s_lpm[port_id] == LPASS_VA_CDC_LPM)
 		addr = drvdata->va_cdc_dma_lpm_buf;
@@ -1411,8 +1420,10 @@ static int lpass_platform_prealloc_lpm_mi2s_buffer(struct snd_soc_component *com
 		buf->private_data = NULL;
 		buf->bytes = lpass_platform_lpm_mi2s_hardware.buffer_bytes_max;
 		buf->addr = addr + dir * LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE;
-		buf->area = (unsigned char * __force)memremap(buf->addr, buf->bytes,
-							      MEMREMAP_WC);
+
+		ret = lpass_platform_map_lpm_buffer(buf);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
@@ -1464,9 +1475,7 @@ static int lpass_platform_prealloc_cdc_dma_buffer(struct snd_soc_component *comp
 		break;
 	}
 
-	buf->area = (unsigned char * __force)memremap(buf->addr, buf->bytes, MEMREMAP_WC);
-
-	return 0;
+	return lpass_platform_map_lpm_buffer(buf);
 }
 
 static int lpass_platform_pcm_new(struct snd_soc_component *component,
@@ -1489,6 +1498,32 @@ static int lpass_platform_pcm_new(struct snd_soc_component *component,
 					    component->dev, size);
 }
 
+static void lpass_platform_pcm_free(struct snd_soc_component *component,
+				    struct snd_pcm *pcm)
+{
+	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
+	struct snd_soc_pcm_runtime *soc_runtime = pcm->private_data;
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(soc_runtime, 0);
+	unsigned int dai_id = cpu_dai->driver->id;
+	struct snd_pcm_substream *substream;
+	struct snd_dma_buffer *buf;
+	int dir;
+
+	if (!is_lpm_mi2s_port(drvdata, dai_id) && !is_cdc_dma_port(dai_id))
+		return;
+
+	/* Make sure the PCM core doesn't free the LPM buffers as pages */
+	for (dir = SNDRV_PCM_STREAM_PLAYBACK; dir <= SNDRV_PCM_STREAM_CAPTURE; dir++) {
+		substream = pcm->streams[dir].substream;
+		if (!substream || !substream->dma_buffer.area)
+			continue;
+
+		buf = &substream->dma_buffer;
+		memunmap((void __force *)buf->area);
+		buf->area = NULL;
+	}
+}
+
 struct lpass_cdc_dma_pm {
 	struct regmap *map;
 	int irq;
@@ -1674,6 +1709,7 @@ static const struct snd_soc_component_driver lpass_component_driver = {
 	.pointer	= lpass_platform_pcmops_pointer,
 	.mmap		= lpass_platform_pcmops_mmap,
 	.pcm_new	= lpass_platform_pcm_new,
+	.pcm_free	= lpass_platform_pcm_free,
 	.suspend		= lpass_platform_pcmops_suspend,
 	.resume			= lpass_platform_pcmops_resume,
 	.copy		= lpass_platform_copy,

-- 
2.34.1

