Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122920;
	b=X8zmJAKzQui0nQ43K6zQRqSxvrEX+n0UZK1tEzx4LkMxUwbxTktsVVBOYn0x7QebQ8Vb
	 UEOw0cXhPC3MNLsDFpwQTm2Wriiw4RVYemGshUG3HUIPeIAWYUqY8Q76QT6ygy0emyCZY
	 vzVh4n6+Xep1lR/YXA5Pr5ckEsigSs10YLVwl6vcpelwkLb3NBj74NuFU/WrHAdWHh1r3
	 ASoN3sKbbLudWsNPlm2yb1lq1Jtvs3nvys7tFX8kYeCdIdATV4p+pjq01L5dUVR0XrXKC
	 0GZhmniqJ8gnE4ZCIQ6BV7Fnt6Ie3T4lMM07M0ENRGWBHGb1Xj8Po40MeW0ftquboag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=w9gGwxUmVcl4uxm3dcTbN7ftlFJro9fP0cB0EGbxXgw=;
	b=aN91Tw4f9ZdrCJg7RqPJ6rAZGK7rmrqYp+uPNf/SYl7oN4nXN66uMBd3T6ecYYmZy1cU
	 zYOQkt243JkxnHQTMkgIwKF1maNvF3CL94JQNvVrpmdGRfTNpaT+Zc9UGw+12/NdCviSH
	 JXR76LQGGM3BLHWxjBiXc0Eo56fLUjZmnan5jZq1a2fUwNqYsk9pqFZKk+nrkD5Qgsf9L
	 7dNq8c02CZT1mFMvx1EZCsSQVJbE9uqxR5Vla9v7T/n2WcHnURgF5W5PltaZpqWyqQlEc
	 HINTOAcKEpD5BxBNIbIWwT/f0CBW5SSqHepHW3fSEzl21tVeaYJFpDqzCp//eOolxUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=TpziLzw+;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8477C606A320
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 14:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8477C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=TpziLzw+
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so2260213f8f.3
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 06:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122918; x=1798727718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9gGwxUmVcl4uxm3dcTbN7ftlFJro9fP0cB0EGbxXgw=;
        b=TpziLzw+1g0v9vREO3Qm4ExaXv/DLDeu4dv+jctKkWmSAtfezBhj4aCvvsyS0inWgz
         ISZHkhxj1ZHJmdNdjyD/FBYfDY14HkurE5gGL7nR099IbzZaSEG6KYSKykOAZggLkN4e
         qVq26aLbfTNPO2FB0Hdczt8itc0PwsQi9qgVHd4PO6cDcP/o/kH7ZUNj33gDUu+MNct1
         HBYJiOhajPz61R+gURgc6fYSB9xRpu9adC0ys45mW+KEuwqvGvEdr860Oc1TQmLeK1Qc
         u//i5G3U+Or3Wiy/JWhXThQlEFx4mHcjCebp7XmhOnpUKIgYYrmRBrbiMu0QBkBkUYMA
         m01A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122918; x=1798727718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w9gGwxUmVcl4uxm3dcTbN7ftlFJro9fP0cB0EGbxXgw=;
        b=fXt9F1kxm3t5quESJEqdKpqhdm5kf3rbkjypu+kRzsAQMTHt1VbqrXaBL3wAOxgR9v
         wUw9DRB5nJsJmm6iHfZ1WSKFIny+vgabFJ8m1o2xBDE54IoYGnWTDLX9ef7VCzGLVgd7
         NDcsFHZOrTV2mvkPSGqphx1ccmnDFLnJVjk05vzVtKVc0zzigtBD3mM/zZs+J6FzqhUe
         KHU5GQLKztzKIFr+IB/z6lP+tChRDIYOUVpy7Zh9BIZidzE40h6TJQyYmjfbCwGk3NHh
         ChwvSohBMsywWeyF1TiRcYg5DHkk9VORXfh24Ux5qiiPEoV6RvCLknFiTxcQkywZiger
         Qt7A==
X-Forwarded-Encrypted: i=1; AL+hErFDLO9pQgMijVNKZ/OjWL+dWBUvPgOrOmcBfRgpC21b7+fqweuR9aiQ8IcV+tr/ZZjn1YhslhC/HZGpeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGaS4UM7d8oXH6eTXkuW9HnmEKBgFSSNvIWDyV0xcVYsqpyLZp8
	z1v5QBSmmf3qkZ1u0nJ43IkfbpCmLuZRkMocrJebmfoDqoOK7ut7SIIUK0170dkZdOg=
X-Gm-Gg: AZFdTZctKzwJ6uwx/nwMTmbgXRhnV6+85+V5NoM4Opsp7aXv2PJGq0g+/IYYE7KoAdu
	DFWXGK5Nio8jvXDW38AKgmqtU7V5lhRH1HcXL0gYIostTJCVYTLRpk+Jvltas9RAhLJgKhr4NNq
	GeoXScuHmn2EnMipBmEhGAnQPwR3yBVw+7FotT+ks4puJGe9KR27TkWvxsAiRhTp8oTOHcKGdY1
	czOQ+If3HzuZkILDnMYEcc1NVlMTmXXozn2lMto2diI+rpkh7MFk4izLEVTwslqp5CncWPR87yR
	RNe8vQJq/DQRogxH398notvUdsTS0WWUJ/bHtXpTOBQ71Qfac634hTFOxroRCRUbEf6/5mlZHdQ
	7XBQ1oAr7OQ468Rzet80cfnZH/DiYLXolkgZ9ybVdno9AiR/GqCS8O9XXxSHrV+yPaC0VTjTjrD
	+wN/6pypaZeCnyYaE4mv3Sh2Ob+6Ph4rcHARPFO95ekOqMtmiyDUOsXAGzksTgNYTJD5VP01gck
	PMkhe7n/Xc/vEZRMOm4swQSpUlXW0PJSpYLKtj9SvB1cirzpyL/IAPBX8Wczl56xxjjvE8o2rN3
	5EpFL/p/D2JH/vJGYdjtSsjhdld7BA8p/87+636TCjoBs+42wQem8rN0b2Qa4lSOsRbAGeKlyiH
	t5k9NLD51HAZ5+uKvt6lslSsEL3E=
X-Received: by 2002:a05:6000:26cd:b0:4f1:4e8c:495b with SMTP id ffacd0b85a97d-4f14e8c4b20mr4686421f8f.14.1798122918004;
        Thu, 24 Dec 2026 06:35:18 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:17 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: biju.das.jz@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	tony.tang.ks@renesas.com,
	kuninori.morimoto.gx@renesas.com,
	claudiu.beznea.uj@bp.renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-sound@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/6] ASoC: renesas: rz-ssi: Set DMA address width per stream in hw_params
Date: Thu, 24 Dec 2026 16:34:45 +0200
Message-ID: <20261224143447.519469-5-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224143447.519469-1-claudiu.beznea@kernel.org>
References: <20261224143447.519469-1-claudiu.beznea@kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

The DMA address width is set in rz_ssi_clk_setup(), but in a full-duplex
configuration rz_ssi_clk_setup() is called only for the first stream. This
leaves the DMA address width of the second stream unset or stale.

Set addr_width in rz_ssi_dai_hw_params() instead, based on the sample
width, so that every stream gets its own value.

Fixes: 9fcaec81ac56 ("ASoC: renesas: rz-ssi: Use generic PCM dmaengine APIs")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 sound/soc/renesas/rz-ssi.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
index a6b7c20f0c51..43d12f4d6337 100644
--- a/sound/soc/renesas/rz-ssi.c
+++ b/sound/soc/renesas/rz-ssi.c
@@ -210,7 +210,6 @@ static int rz_ssi_clk_setup(struct rz_ssi_priv *ssi, struct snd_pcm_substream *s
 	static u8 ckdv[] = { 1,  2,  4,  8, 16, 32, 64, 128, 6, 12, 24, 48, 96 };
 	unsigned int channel_bits = 32;	/* System Word Length */
 	unsigned long bclk_rate = rate * channels * channel_bits;
-	struct snd_dmaengine_dai_dma_data *dma_dai;
 	unsigned int div;
 	unsigned int i;
 	u32 ssicr = 0;
@@ -253,8 +252,6 @@ static int rz_ssi_clk_setup(struct rz_ssi_priv *ssi, struct snd_pcm_substream *s
 		return -EINVAL;
 	}
 
-	dma_dai = &ssi->dma_dais[substream->stream];
-
 	/*
 	 * DWL: Data Word Length = {16, 24, 32} bits
 	 * SWL: System Word Length = 32 bits
@@ -263,15 +260,12 @@ static int rz_ssi_clk_setup(struct rz_ssi_priv *ssi, struct snd_pcm_substream *s
 	switch (ssi->hw_params_cache.sample_width) {
 	case 16:
 		ssicr |= SSICR_DWL(1);
-		dma_dai->addr_width = DMA_SLAVE_BUSWIDTH_2_BYTES;
 		break;
 	case 24:
 		ssicr |= SSICR_DWL(5) | SSICR_PDTA;
-		dma_dai->addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
 		break;
 	case 32:
 		ssicr |= SSICR_DWL(6);
-		dma_dai->addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
 		break;
 	default:
 		dev_err(ssi->dev, "Not support %u data width",
@@ -870,10 +864,13 @@ static int rz_ssi_dai_hw_params(struct snd_pcm_substream *substream,
 	}
 
 	/* Save the DMA channels for recovery. */
-	if (rz_ssi_is_dma_enabled(ssi))
+	if (rz_ssi_is_dma_enabled(ssi)) {
 		ssi->dmas[substream->stream] = snd_dmaengine_pcm_get_chan(substream);
-	else
+		ssi->dma_dais[substream->stream].addr_width = sample_width == 16 ?
+				      DMA_SLAVE_BUSWIDTH_2_BYTES : DMA_SLAVE_BUSWIDTH_4_BYTES;
+	} else {
 		ssi->dmas[substream->stream] = NULL;
+	}
 
 	if (rz_ssi_is_stream_running(&ssi->playback) ||
 	    rz_ssi_is_stream_running(&ssi->capture)) {
-- 
2.43.0

