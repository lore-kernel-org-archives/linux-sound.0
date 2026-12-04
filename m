Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404259;
	b=RjYS9LDySs3JgwZwytMoXvLXB/h2CPfyLNhaIDHiW52fPrQM81MS2goS/YRFCbszHBHJ
	 nu72nfHU8ldBAbwbMjCHF9fNhIS/ODoQUrMtp4ZUfLhW1yfyuOi7MI+SvNYh0k12InRX4
	 B9xnbPdbAG+8gdD01fhcpueJOSsoEKu74PTWy7KpQNePY9nJaj3DYF+DO8PdzRP6YTyKI
	 it9Tdw4pJW74pxm9g6qd4btbNhJ0sErd3JTJlh39yjswEF19uFCuKIfuRo4Y2TjzLJmq7
	 9Rgc61a+QLIH4sE6U1uMIJVCIZfQsbPrnvhUUytzc4KqwiFh8COaunIpnvjvEEZEIEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404259;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EiiJ3j6u6BGH8m43cvvplHecRHb5P0YcQVBFL9kL0mk=;
	b=H8/QXZ9HaaDW04lQABf7qhoBlqotU/ZG9T/l3jLsvIx3/tgbqI9h0AtoRMXLRKLpVqFP
	 K9hFWlkKF7g82RCCSuAV1qxYY226FQuas8Qy9mh2Ng1LUjn7RoKXSH4X7yLtWmYBYHzPW
	 2COQXKxC1weROoTsQiXIHxTSY9TS6TLoq1Wn1PhzXC9/4zEzNJuHSQItudu73LgbPlaTi
	 RnM1V693M3lpzsDHHKE+OFQ6qECzlII77riZAiHWawV2niLAZe70EcrYBRJoIT4v7IlL7
	 2rJSsYn0B2GbDuhnb/7uGv2TAZHaq4RkJF9VqbYFzNNbJLLtF3lquOgVwjc5SjThQuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALQ4v5rz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A2D606A333;
	Fri,  4 Dec 2026 17:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALQ4v5rz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47F31F00AD6;
	Fri,  4 Dec 2026 17:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404259;
	bh=EiiJ3j6u6BGH8m43cvvplHecRHb5P0YcQVBFL9kL0mk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ALQ4v5rzeNlX3MGkDjSa6Ah0DtrL1QKD4jz5JYkzV3qUFu23ncd6cOgkhAE4JHw/W
	 I9KI/8J3GDhHXgJqVPkf2q0/HmNoY1zYL+kP0vh76M+lLlx33Q0srrB37ck+OZKPPy
	 0CPWyXEMrL13WLzKVoNUu6+D44HPT/YmIIsexHHqMT+w/RnCISnit7IwaXcjLqwQVZ
	 7zDTFNFLGrRa9Murs4A+DEDbwYUvvzqBVOUldFHVQDUtIFrNhiVUL2Wo0GSKGK9HZW
	 wlTtE0ah6bS4HaiS2OetM9W8xuiN0YG+rytzrLc3bzf4PkoQ9fbEW7u+DvTP+QK7zn
	 uFV8zVrhinAXA==
Message-ID: <sashiko-outbox-250270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/19] ASoC: qcom: lpass: support mapping I2S ports
 to multiple LPAIFs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-topic-sm8650-el2-v3-13-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-13-8384ef0ac751@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 17:10:55 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: qcom: lpass: unconditional RXTX/VA mapping conflicts with
  MI2S LPAIFs
--

commit 1fdcb9a0baa93e845c8500569ac8ec46f6dbb9c0
Author: Neil Armstrong <neil.armstrong@linaro.org>

ASoC: qcom: lpass: support mapping I2S ports to multiple LPAIFs

This commit adds an optional mi2s_desc layout table to struct lpass_variant
so MI2S ports can be mapped across multiple LPAIF instances, probing only
the LPAIFs that have a port described in DT.

> diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
> index b4620fc99e264..902ad65545108 100644
> --- a/sound/soc/qcom/lpass-cpu.c
> +++ b/sound/soc/qcom/lpass-cpu.c

[ ... ]

> @@ -1340,11 +1369,25 @@ int asoc_qcom_lpass_cpu_platform_probe(struct pla=
tform_device *pdev)
>  		drvdata->va_cdc_dma_lpm_buf =3D res->start;
>  	}
> =20
> -	drvdata->num_lpaif =3D 1;
> +	if (variant->mi2s_desc) {
> +		if (variant->num_mi2s_desc > LPASS_MAX_LPAIF)
> +			return -EINVAL;
> +
> +		drvdata->num_lpaif =3D variant->num_mi2s_desc;
> =20
> -	ret =3D lpass_cpu_init_lpaif(pdev, 0, "lpass-lpaif");
> -	if (ret)
> -		return ret;
> +		for (i =3D 0; i < variant->num_mi2s_desc; i++) {
> +			ret =3D lpass_cpu_init_lpaif(pdev, i,
> +						   variant->mi2s_desc[i].reg_name);
> +			if (ret)
> +				return ret;
> +		}
> +	} else {

[Severity: High]
Can lpass_cpu_init_lpaif() fail with -EBUSY when DT combines a Codec DMA
port on one LPAIF with an MI2S port on another?

In of_lpass_cpu_parse_dai_data(), any RXTX, VA, or WSA Codec DMA child node
sets codec_dma_enable, while only WSA has its own enable flag (wsa_enable).
Earlier in asoc_qcom_lpass_cpu_platform_probe(), codec_dma_enable claims
both lpass-rxtx-lpaif and lpass-va-lpaif unconditionally.

If a board uses Codec DMA on one LPAIF (such as RXTX or WSA) alongside an
MI2S port on lpass-va-lpaif (or lpass-rxtx-lpaif), lpass_cpu_init_lpaif()
requests the same MMIO region a second time and fails probe with -EBUSY.

asoc_qcom_lpass_platform_register() hits the same -EBUSY conflict on IRQ
registration, because the codec_dma_enable block unconditionally requests
both lpass-irq-rxtxif and lpass-irq-vaif without IRQF_SHARED after
lpass_platform_init_lpaif() has requested the MI2S LPAIF IRQ.

Gating RXTX and VA LPAIF MMIO, regmap, IRQ, and dmactl initialization on
per-interface enable flags like wsa_enable would avoid both conflicts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-topic-sm86=
50-el2-v3-0-8384ef0ac751@linaro.org?part=3D13
