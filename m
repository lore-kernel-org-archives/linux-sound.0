Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399606;
	b=1t73dH/+ByxMfP/JuZP+cruDYD9OHALGlwxJGueGdgdxO36k/CDuXQfvVWC/iXE30v+c
	 aGt/0NkoSoQSBEIJ4WHrDvst799S423+tuVM4GCHEtqPuwYC1h0mrfX2cFMSOI5vMlP1Q
	 fvgegAEY36mO4m2+c2eMS2YW5BcukBOIA0fy3sp7/SpLxLmB//lplJDt0kyBI8/nkCY7p
	 hunt0WjR3iBc6E6c30ywUjZkgHqDIOYX0dgcZZHvA/Wu89Gmn0YgBTGJhHufvQBDMzk+9
	 PYolvjAh33ZAfyD/m5s9XIn3L43egrXbFQhg8bb/Q/2dgsP8lDxGALR+k7qDumvFLHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=3OAu/MSmf3rrzBkpfePOqXGHA/qBnhKgILmOD+VOgDQ=;
	b=efJT04GYlYmMpdJmcZHrYkcIT7HeSD3myuF34b+zZ1s2/YyunH2FVOekrZmCq2AkXlyb
	 3ogbZBecDLsQoY9Bj1OW8LXrtosBLg/rMfb316TieuWhYJJIF158WrhYOdf+vJ3taxUiZ
	 ei66bDhAewmqpMgMaJQTMvO7IdWDI2adCX3TCI8MfRTCOXWkTjDaUWsMNjV3aUEJUfjQN
	 fH2akK1gBYmwx8q9+pLvLqG5Iz2+Z7+eE7hYZDNlx14AQqqbUJYpql3Exe/13uglbwJdx
	 Uv1BkceyCTCz+jQItym6rnoJwh6j1Us+EkA2yAs01dHiu617jYKsHDZd8l5rdOiQd+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V6FsdYuG;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47688606A68A
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 15:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47688606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V6FsdYuG
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so9968995e9.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 07:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399605; x=1797004405; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OAu/MSmf3rrzBkpfePOqXGHA/qBnhKgILmOD+VOgDQ=;
        b=V6FsdYuG98rHYJIsUaFqa38wDPCgpvTifoDvhSHFYKs6brbMnCpLz3JgbXj7TUocQ1
         XeZ7x2po3shHHPY2ln7okPj/RQjDI4c8ZJn7pavicRFbTl2+gTddQSoqun0vHZjRJfzA
         GlAxUS0PcFUr1FfBPli11Fkj5E+p9w27CEAORNWcl5EzjozYDWr+kwjnVYJDBAE8mttb
         U4tV5DJeHkN6BASTUN+b6teFnzX3LXSpirXP8ZClzgYIkPClKdfhq/6AAz/WwO1amf+X
         wZIB3NvZx0ZAa2STG/RexKhs1afisybwjEeCS9lyTx9w0GPtmhwQxOArR6m+BHUwSube
         cDqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399605; x=1797004405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OAu/MSmf3rrzBkpfePOqXGHA/qBnhKgILmOD+VOgDQ=;
        b=p0OiljmOXFuHa1CI5byrCNOi0K0KDQl3rs4hMkyS4Oe5i5fVp3xiioh8iBdf2ESSuV
         1NzAVeVl0TQoPKeMdX1vVLe8PPeWLl/1HrmeTpaa3LBf7r+zWMRDgtjsHtP38tbhPbU8
         gbwNbvFcb9sDbSZL9OANUGY357Sfkf8lVOjAKX+zP9gc+GVzsytrBlZF2crez70dHCz/
         u4RvymhvjDQv801QB+QTL9UekKU0I4xKKTFS2+XClig5Ax50jJaYRFWc7/Kssd4npKPH
         a1ioB/BFRGOkHsYh85doLLa463gd0VrX5kvFZSw56XuDmRlFOCnbbKpwXb2wFpVic9aM
         NTkQ==
X-Gm-Message-State: APuU4Z89Aw8n53KmRfy0j6DYIT//A36QPBVvgAizav9cZbxMO9sAzBQo
	+WOQgLAaZLtFjGL4nllpczMlPvbxKr+iN3pshcPAd/ODXI/Ekf3mch7kDXs3wHCKBQM=
X-Gm-Gg: AZFdTZccUQTvdUDblLezYrPHmWII0Kvph5p9dR7nDh/02+CJmh9LASnmKJMnbpq71z7
	KMDtIygU/FhMBr7yg5PqBvjnLXKAdWbjitkCjHqKXJHzDfZKxWNoZARqN+vmx1MFPM7Q4g+Lbby
	4CZdH46dnDXQeBTt6LUL7MwvkOHaVPiCvlcVJof4Tg+EWc+JOfFNcog8lpE1vE5wgLbRYeFaIwj
	3pRpHIucJhi1U0sWTpLqBwuTcMdvdu/WwlUd4X+m5QcMzUUcoEGKgY656i4D0J86egh+RHCy5Go
	JR/W2w5JPvQe7n0esExt/kUDByQEnNcLDY9UWMEiXPVHdvRSe3tqt6ewKLzdUcaUNtna6coxrzo
	KQTE9Irqa1isI1I7YuMKwS4W/H/SzaY4E5L/xSKxy4DHi8SZNmkJpVkPgyO4wk89HS+gNsLf6f+
	nUODtJqWSDZEhKX8ZNEARMvhbuhFoKUz9YG9pLYVvIMpfTAMF22QN9s4UTlkPrewXM/Hg5EddWM
	V0uGfJ9Khc7jiIoQQD+FmqFW9/ibGVOQxEvK3qVrtbL+2ubdFB4h6g4ltZQfwbngzAIT1ODwSx4
	CjOKWKEMTwMkT3WhfdOPS/fb1WB2+9sdQddI7VWAppKc7GHjbQ==
X-Received: by 2002:a05:600c:a113:b0:4bb:f02b:a2bc with SMTP id 5b1f17b1804b1-4bbf02ba419mr15055105e9.29.1796399604574;
        Fri, 04 Dec 2026 07:53:24 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:24 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:10 +0100
Subject: [PATCH v3 02/19] ASoC: qcom: lpass-platform: disable the RXTX & VA
 DMA interrupts on stop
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
Message-Id: <20261204-topic-sm8650-el2-v3-2-8384ef0ac751@linaro.org>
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
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2073;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=iI4tlw/6EvxIwv4dxBsE6gwsQjSRSkUUMu1NBQ06jLg=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHq7FecAkSjW0LBbz9lFTpOBTxxE4lwfmYFQDsK
 odavG8SJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh6gAKCRB33NvayMhJ0XYZEA
 CL2vcgCbRS6GNuBMIl0ezZOo0nPx2Q+YnFGoyQj/fBFNBcx1BDgjDT0XEM97vMPRiZyGQX26H9r9Cx
 MqGDCpPwyssm6T3xqzBUNGSjLV4pL/M0V1hkfkzZrMNWlIbmG6l+FUEXE4uClzUt+rRgeVKgLThVKj
 3YtCLp4vmAZASBQI4j5DQXMxwpYBt5UhvjSA2mwdweJGyUab4foW7vjKh6/EEkneM6xDCLXsdY5OFp
 AtYI+32ZhJlFL3+xz0uMTjd8tmWjrmJS0BGAA2/rBQ+cxSqDc7GtgDKTfYWvffh49XArJmS2pS8Dfs
 9wzU/t2k0uBiWAuXOeRckAP4QPNX1h9uBsaf1g7Bx2xYtfnMnyUfCxLRM0jOE2Z8qYKbiA/ZS1Cjn3
 clUtybzLacmAE/E/pPq/ZnhMzC/6Tz3KXrKf+tE6NAclHxl/yYH2Sfyr/mM9ZYEnhWTSMdUHb4mhkf
 A8UNEFR8uoNnjsuALz3rxwCngnVITKI/WG8SzZNRv9ViGNUdOO6rYGSwvPpLYrDpntqkOEmnNvXVAe
 HDYlMFGZrcgKc1KFim3Ce/z5xPOB31Gk3PT9+fHGiTab6c6Efs1EAAijJbZoklUnMj5AQdDLQ5dCXq
 poKySwEuGQTajT4ybUKXenIPhkq/o6hLhnFgn73ZUfkjbiRou+pNZtzt3I0A==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

On SNDRV_PCM_TRIGGER_STOP, SUSPEND and PAUSE_PUSH, the RXTX and VA codec
DMA cases set val_irqen to LPAIF_IRQ_ALL(ch), so the channel interrupts
are kept enabled instead of being disabled like for the MI2S and HDMI
DMAs. Once the stream is closed the substream is cleared, and the
interrupt handlers ignore the pending interrupts of the channel
without clearing them.

Disable the channel interrupts on stop, and drop the irq clear
register setup which is unused on stop.

Fixes: 7d7209557b67 ("ASoC: qcom: Add support for codec dma driver")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-213518@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-platform.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index 594cdd21c3d3..7dfcae4e6fda 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -814,12 +814,9 @@ static int lpass_platform_pcmops_trigger(struct snd_soc_component *component,
 				return ret;
 			}
 
-			reg_irqclr = LPAIF_RXTX_IRQCLEAR_REG(v, LPAIF_IRQ_PORT_HOST);
-			val_irqclr = LPAIF_IRQ_ALL(ch);
-
 			reg_irqen = LPAIF_RXTX_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST);
 			val_mask = LPAIF_IRQ_ALL(ch);
-			val_irqen = LPAIF_IRQ_ALL(ch);
+			val_irqen = 0;
 			break;
 		case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX8:
 			ret = regmap_fields_write(dmactl->dyncclk, id, LPAIF_DMACTL_DYNCLK_OFF);
@@ -829,12 +826,9 @@ static int lpass_platform_pcmops_trigger(struct snd_soc_component *component,
 				return ret;
 			}
 
-			reg_irqclr = LPAIF_VA_IRQCLEAR_REG(v, LPAIF_IRQ_PORT_HOST);
-			val_irqclr = LPAIF_IRQ_ALL(ch);
-
 			reg_irqen = LPAIF_VA_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST);
 			val_mask = LPAIF_IRQ_ALL(ch);
-			val_irqen = LPAIF_IRQ_ALL(ch);
+			val_irqen = 0;
 			break;
 		default:
 			dev_err(soc_runtime->dev, "%s: invalid %d interface\n", __func__, dai_id);

-- 
2.34.1

