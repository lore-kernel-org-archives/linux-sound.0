Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913587;
	b=0bvY8jvl+BKdvOZ+KtqvReHiVV6V02enfJN+T0iaGMUvaOyQ3cMlrjaER63PVKRBMywA
	 3+UjcFrkZCE3MeesxK5ytqrAqyO7r5tUNH9HC/HBjWiFZe/k6/VzLMaRLkIvgfV01RFSE
	 czZfB7q+7rILQWVwjyEo3APhpXY4yA9vbf6/vFckwATQqkCKGlbXXrXr1YWnUxuOStZsI
	 YqNDvB0keV/bP6KE8GzgSYFhHuj6rWHZFz6RUMZf981A7s9WEVEBmQd4riSBXoKLIvmAl
	 V6jPon+FnSZIAZB8zMo325uCxNk82kyzlZ7olm+bzyhwDqdvfqn7n1PgyJ5KeyNPJFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=oyTYTK8diZZvCinG3coChs4e6hZmySNCWizzBL5ejag=;
	b=aU7Ipc+kIEgtoBTRSJE+w0BdmKZqCKy3GlqL+72eo6yaIU8+hyG+ss5wWZzWuKr0xkJX
	 Bav9rlPKsuytHh9lNFO6G/HzzAt5r3eETdXq0ffw9UQ3uJOsxyLLwG5r0Dxpg8s35Xw01
	 3PnH0qK0tRGWJwGWrbXWf386pmsmDLryU1piJTf9rOc/wJNiQ7TdkjYMTL++KOQ0q62bf
	 PRJH6eIW4wjz2/EHpW2yrB6hjkXx+LmT9MNFc2r6P6Gr4k85/spkk7WCptKJ8DpU367G/
	 bGo+nI9seWqPKMGcMEuW3Q5zItkc0LA6E27kCDf6bSnf0pslsDyAV5EbuacZ1AZ6i8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="fJ/tsYfv";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFAF606A32F
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EFAF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fJ/tsYfv
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so667317f8f.3
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913585; x=1797518385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oyTYTK8diZZvCinG3coChs4e6hZmySNCWizzBL5ejag=;
        b=fJ/tsYfvj+NWoM16cGGX0Z3X4ZkqL2qfmBVK8jL0wF8lhSxH00JUmK+pcHrj7xQ33w
         gRCzfsizq8YQSl5HCDu5OZ6eQRqEqdmf7c5s0E7IeHKv5mzhipdPXLCfD9UOIHzzoov+
         8TQwepYIV9umhJddY4ukkf/ulNrGVXRt7zGKjn4jde7rBiiuH4e/OrLBPlyztb6xdCFx
         JiO7CEvZZO28NZ+MR6NdgjNDKZFM9/7xchtk35kYjGfEFq7F0m6eYBgDg90vAE80cE1H
         ReoYLnc5qp29JdVe7sORRtW507toLN1YtN9X3nSC6qszTQekwkxrNBPL9yzsrbMYOR6c
         /ydA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913585; x=1797518385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oyTYTK8diZZvCinG3coChs4e6hZmySNCWizzBL5ejag=;
        b=vvE/0OqVNla8U7i1IttF6TA95kzUXuVmHykGQTG4WGq99bbjmeOz/4/1FOplPfV625
         ukOcQC4u4A238fdXnrpBTVRxtf/gMW1B/X+MU1mXI/lPA43gfgGNDL12hv35X0+i7xjY
         /TgEFnFCfQoPMw2JcR051CYW6cGWOJ1FPyWwGVTy0pGiLiQ3SEVc2TxIumaiKRS1BDol
         4qKEZo3UOn8dzbRcMYNoOdqyxOKboyd10R0h0WHhdLu4k8keny88uRonTtOMBbWdz3fH
         9Von0qSMOpkO2E09zp0S7WJFNpDyYgWwmOxfN+zWS5a+9jyWyiziOld1gnAHjbVx55Co
         xYjw==
X-Gm-Message-State: AB4q+uFQLvtaHu3B5wU8DxS8KaNt2kVNH1vqyPaXS+Ma/GpF7GE3h0o5
	whCoGPDVY61Ed6HK4B6E7y+S1OgTxdv/eQfFrm/68Tnm0PCrwd+Kgjl2d/+91VJHv9o=
X-Gm-Gg: AZFdTZdoii5wJOa1K9GS9xxKTysP1oFDjIGK0vnbBwKlcIiJDBHJAWllbQu9KQmCMxO
	03dpUK375xaGyPARGwQ2WgRDd/VpXnMxEk1zqHyIbVMd3HIf+VCZVZdykhRTXFGt5my8piMtqdk
	7CcXDPVb4glA5xy7gdhN8mthtqer9PTA84twvsZLRJYtsGJWY8r0q/q/WtcRSjhawYVFsAH5spA
	iYtj5GIz8DkHgSEcJWfNSKe71Yq8v26K1ro3N46M2WfyRcog7T9gg+MboFwImpTfB++NSCPnR5m
	DbnjSZO9PUSYgLKlm9dnPQM2yTCrRkdPi3DuSyW3v0Wh3tGutFA5NFyINfVvW+va24SE+3gCBLr
	RtRABe4iWV/yMd3albUj2JbFUHyRm3Sg13Ld28NN/7cMIY0wFHCdSMXIWenkMNoEi6iGEYS+Dot
	cBNiRGWWWYutGUXFE+0LnDS1M/pg8zgk1cFHQF8Fi04t9AA2Ie73j1fwkZhVzJ8D2iguSWdQ5ot
	5UTh1IGvpb5H0IIW2sG/GwiT11zZibLocl5MMPttcpLTI8V+GATDPsTI0+qWOktv9y9qXcNuLs1
	DOMROOybb93eFMN9pieihSDWQZuUJXm10Y6vKXFGDnhnh2vtLg==
X-Received: by 2002:a05:6000:438a:b0:4a6:5c43:6a44 with SMTP id ffacd0b85a97d-4e048a79473mr11484507f8f.34.1796913585220;
        Thu, 10 Dec 2026 06:39:45 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:44 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:34 +0100
Subject: [PATCH 11/14] ASoC: qcom: lpass-platform: fix the interrupt
 handlers race with close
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-11-b90ed214e5f3@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6783;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=jzk7dxAehSpRi9kYuAiGpsR7hYTNA6zPGfQFr1e1MFo=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmkDluAEqee9nJzMM3kPrDffXStn6EPDNW9Z3CV
 Hiu1awGJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5pAAKCRB33NvayMhJ0QcaD/
 44Q1sB9ldEauKzYDuxE7ecKbDJFUSP5wZNkY5FATL2VJuSMu12C+0lPnwxmDIxv8boxYItrs4feWGg
 YA/2mnGvUqxR/ItK41DP79ZU+KZ+C65OvE6TqxHn4Y5Tc7sXaLxz4p3Orv/4dTtykO0RiGknG9Ot+S
 xomcDghhu+r+T45P2AZQLVfelZZp/A6MX/i4lViWlQEobdE9YoLQukFjU2GuI+btN9ttbuBGM24yeP
 HGPIQIPoXcplaVsigsLjfHNejqiqTzpxIpbu/Hsy2bwQ7GdkxD7gPchEWWdC8iZMeA8yraAnYQuTlg
 CVrvgZV/ePVYZHItxLoFWwOkuDX0Ufr+lq+RRkUHY97O3NJhTwXhvxaz6v+1aSt6oZ6VK/UP9jv/mK
 mH6lYXKHPq5ejx3gcIrcSkZbDMIMibsSrc4iyB1P9Crbrj3mZajg03dycpYiN9WKkVTiDfbqCm2fag
 vP1/sE3d2I3sS7XUz39g2edbCgm72rQnilgHnV+/5EVAf0ZhgWHszMo+QvhP+hZy7PR4HJf7wUa27H
 Ck4TwIHYsxhvl4SNGMiMxe4+3B31csfflYMRIR6hULQV/QG/+la11MP90SwwPCiZGL/nAewFpjnTkp
 KRQH2+JG/m2Y7g0EwXJGXuS3g37aMSrawekCw5CxLhbM/jP8l5w2hyRxVvig==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The DMA interrupt handlers read the substream pointer twice without any
locking while lpass_platform_pcmops_close() clears it, and nothing waits
for a running handler before the substream runtime is freed, so a late
period interrupt can pass a NULL substream or use a freed runtime.

Load the substream once in the core LPAIF, HDMI, RXTX, VA and WSA
interrupt handlers, clear it with WRITE_ONCE() in close and wait for a
running handler with synchronize_irq() before releasing the DMA channel.

While at it, check the irqstat register read in the RXTX and VA
handlers like the other ones.

Fixes: c5c8635a0471 ("ASoC: qcom: Add LPASS platform driver")
Fixes: 7d7209557b67 ("ASoC: qcom: Add support for codec dma driver")
Fixes: e3d64d34720b ("ASoC: qcom: lpass: add support for optional WSA interface")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250234@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-platform.c | 68 ++++++++++++++++++++++++++---------------
 1 file changed, 43 insertions(+), 25 deletions(-)

diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index 7a264b0abf45..a4bfdb15f8bd 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -390,6 +390,7 @@ static int lpass_platform_pcmops_close(struct snd_soc_component *component,
 	struct lpass_pcm_data *data;
 	unsigned int dai_id = cpu_dai->driver->id;
 	unsigned int port_id;
+	int irq = 0;
 
 	data = runtime->private_data;
 
@@ -397,26 +398,35 @@ static int lpass_platform_pcmops_close(struct snd_soc_component *component,
 	case MI2S_PRIMARY ... MI2S_QUINARY:
 	case MI2S_SENARY ... MI2S_SEPTENARY:
 		port_id = mi2s_port_id(dai_id);
-		drvdata->mi2s_lpaif[port_id]->substream[data->dma_ch] = NULL;
+		WRITE_ONCE(drvdata->mi2s_lpaif[port_id]->substream[data->dma_ch], NULL);
+		irq = drvdata->mi2s_lpaif[port_id]->irq;
 		break;
 	case LPASS_DP_RX:
-		drvdata->hdmi_substream[data->dma_ch] = NULL;
+		WRITE_ONCE(drvdata->hdmi_substream[data->dma_ch], NULL);
+		irq = drvdata->hdmiif_irq;
 		break;
 	case LPASS_CDC_DMA_RX0 ... LPASS_CDC_DMA_RX9:
 	case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX8:
-		drvdata->rxtx_substream[data->dma_ch] = NULL;
+		WRITE_ONCE(drvdata->rxtx_substream[data->dma_ch], NULL);
+		irq = drvdata->rxtxif_irq;
 		break;
 	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX8:
-		drvdata->va_substream[data->dma_ch] = NULL;
+		WRITE_ONCE(drvdata->va_substream[data->dma_ch], NULL);
+		irq = drvdata->vaif_irq;
 		break;
 	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
 	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
-		drvdata->wsa_substream[data->dma_ch] = NULL;
+		WRITE_ONCE(drvdata->wsa_substream[data->dma_ch], NULL);
+		irq = drvdata->wsaif_irq;
 		break;
 	default:
 		break;
 	}
 
+	/* Wait for a running interrupt handler still using the substream */
+	if (irq > 0)
+		synchronize_irq(irq);
+
 	if (v->free_dma_channel)
 		v->free_dma_channel(drvdata, data->dma_ch, dai_id);
 
@@ -1202,10 +1212,10 @@ static irqreturn_t lpass_platform_lpaif_irq(int irq, void *data)
 
 	/* Handle per channel interrupts */
 	for (chan = 0; chan < LPASS_MAX_DMA_CHANNELS; chan++) {
-		if (irqs & LPAIF_IRQ_ALL(chan) && lpaif->substream[chan]) {
-			rv = lpass_dma_interrupt_handler(
-						lpaif->substream[chan],
-						drvdata, chan, irqs);
+		struct snd_pcm_substream *substream = READ_ONCE(lpaif->substream[chan]);
+
+		if (irqs & LPAIF_IRQ_ALL(chan) && substream) {
+			rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
 			if (rv != IRQ_HANDLED)
 				return rv;
 		}
@@ -1230,13 +1240,13 @@ static irqreturn_t lpass_platform_hdmiif_irq(int irq, void *data)
 
 	/* Handle per channel interrupts */
 	for (chan = 0; chan < LPASS_MAX_HDMI_DMA_CHANNELS; chan++) {
+		struct snd_pcm_substream *substream = READ_ONCE(drvdata->hdmi_substream[chan]);
+
 		if (irqs & (LPAIF_IRQ_ALL(chan) | LPAIF_IRQ_HDMI_REQ_ON_PRELOAD(chan) |
 				LPAIF_IRQ_HDMI_METADONE |
 				LPAIF_IRQ_HDMI_SDEEP_AUD_DIS(chan))
-			&& drvdata->hdmi_substream[chan]) {
-			rv = lpass_dma_interrupt_handler(
-						drvdata->hdmi_substream[chan],
-						drvdata, chan, irqs);
+			&& substream) {
+			rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
 			if (rv != IRQ_HANDLED)
 				return rv;
 		}
@@ -1254,13 +1264,17 @@ static irqreturn_t lpass_platform_rxtxif_irq(int irq, void *data)
 
 	rv = regmap_read(drvdata->rxtx_lpaif_map,
 			LPAIF_RXTX_IRQSTAT_REG(v, LPAIF_IRQ_PORT_HOST), &irqs);
+	if (rv) {
+		pr_err("error reading from rxtx irqstat reg: %d\n", rv);
+		return IRQ_NONE;
+	}
 
 	/* Handle per channel interrupts */
 	for (chan = 0; chan < LPASS_MAX_CDC_DMA_CHANNELS; chan++) {
-		if (irqs & LPAIF_IRQ_ALL(chan) && drvdata->rxtx_substream[chan]) {
-			rv = lpass_dma_interrupt_handler(
-						drvdata->rxtx_substream[chan],
-						drvdata, chan, irqs);
+		struct snd_pcm_substream *substream = READ_ONCE(drvdata->rxtx_substream[chan]);
+
+		if (irqs & LPAIF_IRQ_ALL(chan) && substream) {
+			rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
 			if (rv != IRQ_HANDLED)
 				return rv;
 		}
@@ -1279,13 +1293,17 @@ static irqreturn_t lpass_platform_vaif_irq(int irq, void *data)
 
 	rv = regmap_read(drvdata->va_lpaif_map,
 			LPAIF_VA_IRQSTAT_REG(v, LPAIF_IRQ_PORT_HOST), &irqs);
+	if (rv) {
+		pr_err("error reading from va irqstat reg: %d\n", rv);
+		return IRQ_NONE;
+	}
 
 	/* Handle per channel interrupts */
 	for (chan = 0; chan < LPASS_MAX_VA_CDC_DMA_CHANNELS; chan++) {
-		if (irqs & LPAIF_IRQ_ALL(chan) && drvdata->va_substream[chan]) {
-			rv = lpass_dma_interrupt_handler(
-						drvdata->va_substream[chan],
-						drvdata, chan, irqs);
+		struct snd_pcm_substream *substream = READ_ONCE(drvdata->va_substream[chan]);
+
+		if (irqs & LPAIF_IRQ_ALL(chan) && substream) {
+			rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
 			if (rv != IRQ_HANDLED)
 				return rv;
 		}
@@ -1310,10 +1328,10 @@ static irqreturn_t lpass_platform_wsaif_irq(int irq, void *data)
 
 	/* Handle per channel interrupts */
 	for (chan = 0; chan < LPASS_MAX_CDC_DMA_CHANNELS; chan++) {
-		if (irqs & LPAIF_IRQ_ALL(chan) && drvdata->wsa_substream[chan]) {
-			rv = lpass_dma_interrupt_handler(
-						drvdata->wsa_substream[chan],
-						drvdata, chan, irqs);
+		struct snd_pcm_substream *substream = READ_ONCE(drvdata->wsa_substream[chan]);
+
+		if (irqs & LPAIF_IRQ_ALL(chan) && substream) {
+			rv = lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
 			if (rv != IRQ_HANDLED)
 				return rv;
 		}

-- 
2.34.1

