Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500049;
	b=ETR3IqqUOPHkVURfMjzMWxtlwyZN1T/ruYFwdqMH6XUskAhQ+mR33N0hLZdZkFSMt6gV
	 Wfp01z2WTNz1tTeCWQeOzj7BHHA0yDqIU2pR60XyIqHVQM9IlL4Rw8XTxj4dfM9QnMF2U
	 RO4Y7Uk/Bmp0fcrLw8HpmCFizelS7UY++Z2P/1wmLHeHYj7HAhvtXiDO0r5QYeuKUMF8Q
	 QHo60LksJSDy3TNxsssGpBdMV2QBMeEuE0KMp89g/12ZywtlBsbjXxRLdYPNRdlEJbOjX
	 tpNhhLf1Gq3SJYm9QUefMoGSJ+bwX02TdFlTVcSmHN5dblCQ+wvybcfF+kB4eQWAMww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FFxFzp5L8qjjnijYBwX3p0n5l8Jf2xqT5JKOgCBW4WA=;
	b=tfxtYJ6WPF9TXVf+PUoJdA/zW5+lCeIbBhA9xRfu1aOMFHt1I12NlR3kXjhqAoFVuiGJ
	 QTDSy/J5u2iST80HBVKpPcObgnriqqVV3gFW6mAUUHsP/u6wwxCuUY8MCAv3WmhasdHkd
	 Vwhb30KPM/39ranygfzYOvu97lHrlbEbZ63AGhuygWHkm3p/WDfOnUwcRtbmfJUVW19WR
	 iVKq0RhxD8uscIKKxFqRwePDnKm0GsjNmvYl6biomIEEDjTF2HayevUOtjz9bzIyZZpOp
	 vX9AaDQuWn6eBB7PVRqzjNjYkQnCluUVD2POudISCQxpqesPEZUzBcEIEVnUkDwkx6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgTB4Rya;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AF1606A31D;
	Thu, 17 Dec 2026 09:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgTB4Rya
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C557D1F00936;
	Thu, 17 Dec 2026 09:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500049;
	bh=FFxFzp5L8qjjnijYBwX3p0n5l8Jf2xqT5JKOgCBW4WA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VgTB4RyaJVoMtzzgZpahDS9ZI3FSO6DMvLXVVW03E8RdTY+Y5mbUb66RNx/R5ctGs
	 9o7xfEPO8uoJD0t0kCSgzJoy/PRZIry9pt08btWZshLlK269aHiZphIbiOWGd85eBN
	 H0M8AEAWshb1pc9L9AGn/+tOO40bkhyBhpeKak1yqVQOxhCCvzjaQuNNrdBhqzkVud
	 Jh0aenpyN/62kcAA/qzfkuAV2pvjycd8u/WcsntbkP+saluOPLCk31jN8LLGwYZeeq
	 2W1i+EcAi4oBqiSRapfYhgUgZFBe039xZ/0ggZ0foyDYDzP0VKR9jgI65URzM1WC7P
	 wOr3ul6XQcpTg==
Message-ID: <sashiko-outbox-274896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/15] ASoC: qcom: lpass: only map the RXTX & VA
 LPAIFs when used
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-7-e7923adc2ccc@linaro.org>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
 <20261217-topic-sm8650-lpass-cpu-fixes-v2-7-e7923adc2ccc@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 09:34:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: qcom: lpass: missing probe guard for unenabled CDC DMA
  DAIs
--

commit 1396e6037c09538ce159794be3455ef3b987e605
Author: Neil Armstrong <neil.armstrong@linaro.org>

ASoC: qcom: lpass: only map the RXTX & VA LPAIFs when used

This commit adds an rxtx_enable flag and only maps registers, requests
interrupts, allocates dmactl fields, and reserves LPM buffers for the RXTX
and VA LPAIFs when one of their DAIs is described in DT.

> diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
> index a68ca4d4d63c7..a49ffdbca0b9a 100644
> --- a/sound/soc/qcom/lpass-cpu.c
> +++ b/sound/soc/qcom/lpass-cpu.c

[ ... ]

> @@ -1342,14 +1344,19 @@ int asoc_qcom_lpass_cpu_platform_probe(struct pla=
tform_device *pdev)
>  	of_lpass_cpu_parse_dai_data(dev, drvdata);
> =20
>  	if (drvdata->codec_dma_enable) {
> -		drvdata->rxtx_lpaif =3D
> +		if (drvdata->rxtx_enable) {
> +			drvdata->rxtx_lpaif =3D
>  				devm_platform_ioremap_resource_byname(pdev, "lpass-rxtx-lpaif");
> -		if (IS_ERR(drvdata->rxtx_lpaif))
> -			return PTR_ERR(drvdata->rxtx_lpaif);
> +			if (IS_ERR(drvdata->rxtx_lpaif))
> +				return PTR_ERR(drvdata->rxtx_lpaif);
> +		}
> =20
> -		drvdata->va_lpaif =3D devm_platform_ioremap_resource_byname(pdev, "lpa=
ss-va-lpaif");
> -		if (IS_ERR(drvdata->va_lpaif))
> -			return PTR_ERR(drvdata->va_lpaif);
> +		if (drvdata->va_enable) {
> +			drvdata->va_lpaif =3D
> +				devm_platform_ioremap_resource_byname(pdev, "lpass-va-lpaif");
> +			if (IS_ERR(drvdata->va_lpaif))
> +				return PTR_ERR(drvdata->va_lpaif);
> +		}

[Severity: Medium]
Does asoc_qcom_lpass_cdc_dma_dai_ops need a .probe callback to reject
unenabled RXTX, VA, and WSA DAIs?

asoc_qcom_lpass_cpu_platform_probe() still registers every codec DMA DAI in
variant->dai_driver, even when rxtx_enable or va_enable is unset and its
regmap, dmactl fields, and LPM offset are left uninitialized.  Unlike MI2S
with lpass_cpu_daiops_probe(), CDC DMA has no probe or open guard.

If a machine driver references a codec DMA DAI omitted from the lpass DT
child nodes, lpass_platform_prealloc_cdc_dma_buffer() runs memremap() at
LPM offset 0 (aliasing another LPM user or physical address 0), and PCM
open succeeds with NULL regmap and dmactl pointers.

At this commit, lpass_cdc_dma_daiops_hw_params() fails with -EINVAL.  After
commit "ASoC: qcom: lpass-platform: restore the codec DMA registers on
resume", the hw_params error path calls lpass_platform_pcmops_hw_free() and
hits a NULL pointer dereference on dmactl->enable.

Adding a .probe callback to asoc_qcom_lpass_cdc_dma_dai_ops that checks
rxtx_enable, va_enable, and wsa_enable would reject unenabled DAIs cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-topic-sm86=
50-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org?part=3D7
