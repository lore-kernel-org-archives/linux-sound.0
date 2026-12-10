Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913589;
	b=LYR2HKKtPguYfVRnMtgEGTUq6IVlrLfDqtRLM+uy6JsfBMOvED7NmtY90KjUYzY9TbAN
	 Xj/Hr5w4L+mc9W648m1MeyCuFbI/TwePyfbNqSeDWO7JgTqBGplt6s18YXoKWnA25rDs7
	 HmfUlPc4Sw2dYQoAOBt/4huJ9fgjQr96SAhKu2ncSbXYkfMFHMtam7WwlY8P33/kvyeRs
	 0DtvrncnGwj/nQ2WJsiOXaMhpw2q0kwehMTsgtz68NVTfIIgABFZHfkAAL0F3yzc6czKr
	 Q8v91AeY+SpPNCijNEZG/yntDBG+BMLf9WKNd90l9/RmHIP+0GCdPmgpEiEvj+LFPuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=bi9CScofojBposxiipSkAh7AqvGxqE5iu9wEcgFnprg=;
	b=eorCo88sbx+pZ9Eq9eKuHPN6FDptiCPU1IBaypanPq30GLmxdsbLq4LYNxzPIHjSLNb4
	 56202XhVG4/ypPAq/P4TYeuAbYs898mlCshaH7vwKzDBfVlQx7+9+dyXCZWaGfU9H2gvs
	 nEJ5/6LeAfIWFB1GnMNqYGi5JkFOxRMzndZ8gB0+2dqXw5Kz5/7wQLuIjUaggpy5XX6Mk
	 4u0dEPApT3E0A7CbUoS0yzUnhmGmNwtlUB2bdVY8RIBU4Ccte2iTGFegpCJLfq8Ia4iPk
	 Kz+EON81oYXW7JOtFkC/fkbXkOTVHvz14nf/dbcqHORZ+Ts6OvB8SpEQ3Z0YXqQdznA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dJ+z34PI;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947C9606A69F
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 947C9606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dJ+z34PI
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1550276f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913587; x=1797518387; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bi9CScofojBposxiipSkAh7AqvGxqE5iu9wEcgFnprg=;
        b=dJ+z34PIa9mcAbm4wjR7xq1Y4OqgkNzeQa/Kho/gWBuQwe3Tq1uUi5lZ5jg+vMCLDk
         87XkEeNXwfyykoosu7kmLV/dlvVRSkkOFNRT4daqW6XzMUX4euZIsmQYyManbNQGzs2c
         DQUOSmsPopVRl/MSVdiBwCzc3xNv0JuzyDwyS7MDxDg+8+tBRuR18cO/05xA4uUEu6k9
         0yDdMAll4ykRaak/e2RVbCxS3WQQ1eQuvqCkH5h2+nk2e5leB8k3/W3sas94K49wqPSR
         k8tUwlrOsXv+q0tIEgw24kzYanJAXVrY4Sf15EEE3VYe+vXSNp3efiLKNW6T9n1sj9kt
         94Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913587; x=1797518387;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bi9CScofojBposxiipSkAh7AqvGxqE5iu9wEcgFnprg=;
        b=g39yPYq/6eaNVUoYPlzSHovNPCdyvY7KjRhiLFCMFqH9cdohpu1f+uUHrawLK4acCo
         eNqrGAOFrFwu8oOPjJXSEnPi8Rj+3rGWg9hgKSF882nf+GzIx9X3/4MrXb1rD8D6n20D
         pPwwY+9rZAPu5KNGCsQiR/mY/cfmPr6ZELFuq4tjUZjryZz2rNP7lGqmFSF03LxIc7y6
         qfkwm3IK75OOLoyN6ZNhJcaibzarTrO9K2udVlNLnHf+WvF0L6TGoihFrhPHyK19O6te
         7GFEt5bEcaltxwPechFWGnzaap8NTHqmKWeBf//lIbbUtDD/A+CTv1tBdmT9Sg4ytp2W
         a3zw==
X-Gm-Message-State: AB4q+uGzkisUzxIcWilQBprWm+SY+lKH8sHjZZdBvr0m8d4yHT8bH9VJ
	keXQAbfyqJxfDKsU2vYqe90k5ZL+IC3cfZL+lDEX5dITJohvokmkHBqBRsEIumS4tK0=
X-Gm-Gg: AZFdTZdyiTOTJ2U73y6iEjfE6n35t4k5aX9alrhGmGS8mlclrJY8AVJgnyxJG+R7T7j
	HG7UUN5TCIBZ9TH+Piq/q5GxOo9aOgA1npYPQikNfkw806SKqfuqhUTpXMxGiXBzzf73q8T2MIo
	acV0gdz1O7us33CifB9Gwk7dnyjf7JND0cDKRqGrJMypvRIVGnuwL8f1fTwBnhCSFlfTWxmGdt2
	+wzxHnVP1kswEUK0qMZAeNNYcIUXQKCSKxnXU1fGpsWQHuKMp5XUovyzyIGLHByW121/Em1mM8S
	leGWIhGLDpG92Q/tQ2PeiEMPxyhcpwZv4VwU2GcvqGq+Z10qQDMx9aGBl5Ei3n0uyCDe3i9qlL9
	aFPaCoqugjrouFEqvWUkVXV+BpcXqTVLJ/5AUwWK56hXalnp+YIz2unC5Y1FSYW3Z1W1U+QkzJm
	ehczHczRg2ayd0/DAoY3yRC6pgluqY8X2zxWi2krR8aFW43yoj2/tmv35FN1BYKGTvwTwgPmOt2
	u3BERHFETF7EYyGWXaHjZ2trtAljJck997iOBboaKLJdzNIrZFMBlThEQcyeVfwiCvwQbUr4nJX
	SaG2VJFdClic8zCflHp3iAbEP0qEghMquLPeIew3LYYeOYq6Zg==
X-Received: by 2002:a5d:658e:0:b0:48e:88e2:fe6a with SMTP id ffacd0b85a97d-4e04b2b6991mr9554619f8f.49.1796913586855;
        Thu, 10 Dec 2026 06:39:46 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:46 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:36 +0100
Subject: [PATCH 13/14] ASoC: qcom: lpass-platform: fix the LPM buffers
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-13-b90ed214e5f3@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4558;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=zWeAzihuFFj9LUYRxskZ1vnCptnoffB/CvZBCwAP44Y=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmlPo/dtTK6l5+UWyke7N1CdLmGWq1vu6cm4Lk6
 cNM+Ea2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5pQAKCRB33NvayMhJ0cXGD/
 4spzUX7gt6VrUuNwsDnxMPnljzmw6LyvAdCuxgwsfqEjY9mLP+rRAOUM2mOxNBxlR14U+AGwKHJoGD
 1wt0NXGE7uvHh7FHmq06Nld+Nc4Xlz6u5OUEPrjWpgD34TSiE3sb/bH91DJELgb6OFA1OVFUhHVRFe
 HqqYnKP90AM4lEp+FdKQTAcoCTfmWBMYi1HSdkeEdKYNStEULawkOBj8MedXv4g+O5HgcnnUJAYlaX
 Yai4heRDJOaQUpP54R/q3JAEAS2Iv0ggUWemCf6MJ1H7pRZC0vlavDZe2dU02hdl+Yhh1yJQkYwfO2
 wuutsNUzs7vBpHGaqqWVMG5QkWY4ZckNgVEhn+mBAVTDpyFmXTcQVhC//9Tskpyy+6mEWoejQZGpjL
 pWyxzPYgZgkQHdne7e61SKBEQO//3hjoQ8xlGKvv/R3K59bJoZ3L4usibekzj9nLZlgMHWzYIFmCd6
 2QscLUbd7Refzo/5wZmDo7Pljw7Yt/b0xen/udKowZK2Vd8iDxrET7jwZnPXFF1I36a5WySAItqUeE
 ckPhEjZxYQOYrM7WYOhTXBnEj2b/WJNw5XUdqulxM0YNvQHJ4RVNnhA9posExBC0H7Lfcr1Dyp2lrw
 gFlF4cR+hMypB5n8l2bPijJ9Fd536SDdGogreZgaEhBsqYdXDhYhi90N30qA==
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
index 41eac130bddb..4d10860900a6 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -1340,6 +1340,15 @@ static irqreturn_t lpass_platform_wsaif_irq(int irq, void *data)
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
@@ -1347,8 +1356,8 @@ static int lpass_platform_prealloc_lpm_mi2s_buffer(struct snd_soc_component *com
 	unsigned int port_id = mi2s_port_id(dai_id);
 	struct snd_pcm_substream *substream;
 	struct snd_dma_buffer *buf;
+	int dir, ret;
 	u32 addr;
-	int dir;
 
 	if (drvdata->mi2s_lpm[port_id] == LPASS_VA_CDC_LPM)
 		addr = drvdata->va_cdc_dma_lpm_buf;
@@ -1368,8 +1377,10 @@ static int lpass_platform_prealloc_lpm_mi2s_buffer(struct snd_soc_component *com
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
@@ -1421,9 +1432,7 @@ static int lpass_platform_prealloc_cdc_dma_buffer(struct snd_soc_component *comp
 		break;
 	}
 
-	buf->area = (unsigned char * __force)memremap(buf->addr, buf->bytes, MEMREMAP_WC);
-
-	return 0;
+	return lpass_platform_map_lpm_buffer(buf);
 }
 
 static int lpass_platform_pcm_new(struct snd_soc_component *component,
@@ -1446,6 +1455,32 @@ static int lpass_platform_pcm_new(struct snd_soc_component *component,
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
 static int lpass_platform_pcmops_suspend(struct snd_soc_component *component)
 {
 	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
@@ -1571,6 +1606,7 @@ static const struct snd_soc_component_driver lpass_component_driver = {
 	.pointer	= lpass_platform_pcmops_pointer,
 	.mmap		= lpass_platform_pcmops_mmap,
 	.pcm_new	= lpass_platform_pcm_new,
+	.pcm_free	= lpass_platform_pcm_free,
 	.suspend		= lpass_platform_pcmops_suspend,
 	.resume			= lpass_platform_pcmops_resume,
 	.copy		= lpass_platform_copy,

-- 
2.34.1

