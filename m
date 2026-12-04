Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402863;
	b=doc9AxNXOQ/aFw7SM/I+cOGIw3Uq3Z4qinEBuT1d5YrM9bdlqVsklP37bWPlJVIvAQd5
	 ObLFX9so6WVy5AvuIVXYFH9KHHSYWtjeKibDCQnE9/id5/4FFNKP2lojLiONbp6jEwY6m
	 3MEqRyuGgcoCBBCpQgP7mNG+ssY87qWOQGnltMpf4mTCH1gzBKvTx1/VrmpWI/lSWQtQZ
	 buWBXXRMek2HgajFml6POs0R7EYjhBx09JChcGJHcMeU5yxSye9VMCC5YEAbtNQgIcCwt
	 LWGRPuZhb+173nkI8RR1i8GCeOf0co9DMUE4gklFL1K12S6eqZfWyqfZboo2RM2mz+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402863;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dV4bIdH9RPqKipwepfnGGd6PiOXKUHQhTmkvGT/4jT4=;
	b=d0ITW97r78AnCU9altm4A03w8f8hVfLyYuscdfJyRFVMv1xeaHNB9SiJ4qUPNj4CoS7E
	 GL7e0ndQSqA9bFT/Tk9SHbxfFSz9zosrLE4cD4gS+wzd+WUEksbAJbimUj9SeSNCRJjla
	 fYWVqvs2pwE6V1hvpktFskjXCjmswnibcr9GH9Xe3wDOe2GVl9yCh4J2BcMTyhZiW46qS
	 flOZtlkCgPTSg5p9zb2ztdXW18JafZlty2UlbbAnW8j1cE35c0GOdooXNJGmgQycGPDab
	 otclPEdZ3FkCI7r+MF/OEDtk0eEjFrMU4cgCxO5rb4gTB9wmZgqDYZvmYPBFQ1Ax1Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlNNghn9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5CE606A32C;
	Fri,  4 Dec 2026 16:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlNNghn9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 120531F000C2;
	Fri,  4 Dec 2026 16:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796402863;
	bh=dV4bIdH9RPqKipwepfnGGd6PiOXKUHQhTmkvGT/4jT4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MlNNghn9jgYStcLs2X1oyn15teSKx9kI1g5lDJniGiWaFP4Nxw5WXUQNNf/5iu4Sm
	 W/TBCmtctcTXszZBIXvsryvFTiyinzF2K+XVvXH9xPxx6zSO6o9Mt1NCt6IfK+mvaf
	 MXqzhd9PdMGJQYuRDD+kFB4EaZTZGsh+qNbh7rfM6yyYknvqWt5WtcKuxy+sI52yD+
	 y5g58diLkq0PGDvHXx79ZN42sKoJ5hosf4qsFUr8jfISUE/Fopl4CHoc1T/jDWItz4
	 gQLAOzRgInS5J+gR7zm+BlmycvbL3ln8xnWsjZvFV/Pa3e7L398lcv+Tf6E6B8Awtf
	 2NCqIzmBWnRCw==
Message-ID: <sashiko-outbox-250218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/19] ASoC: qcom: lpass-cdc-dma: add support for WSA
 codec DMA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-topic-sm8650-el2-v3-10-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-10-8384ef0ac751@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 16:47:42 +0000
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
- [Medium] ASoC: qcom: unchecked clk_prepare_enable() in
  lpass_cdc_dma_daiops_startup()
--

commit ff90ba0facc4134cb0b60ca59d61de202064760a
Author: Neil Armstrong <neil.armstrong@linaro.org>

ASoC: qcom: lpass-cdc-dma: add support for WSA codec DMA

This commit adds WSA RX and TX codec DMA DAI cases to the LPASS codec DMA
driver, wiring up their DMA control handles, interface mappings, and
codec_mem1 clock handling.

> diff --git a/sound/soc/qcom/lpass-cdc-dma.c b/sound/soc/qcom/lpass-cdc-dm=
a.c
> index 2dc8c75c4bf08..d7f85a4f9d999 100644
> --- a/sound/soc/qcom/lpass-cdc-dma.c
> +++ b/sound/soc/qcom/lpass-cdc-dma.c

[ ... ]

> @@ -184,6 +211,11 @@ static int lpass_cdc_dma_daiops_startup(struct snd_p=
cm_substream *substream,
>  		clk_set_rate(drvdata->va_mem0, CODEC_MEM_HZ_NORMAL);
>  		clk_prepare_enable(drvdata->va_mem0);
>  		break;
> +	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
> +	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
> +		clk_set_rate(drvdata->codec_mem1, CODEC_MEM_HZ_NORMAL);
> +		clk_prepare_enable(drvdata->codec_mem1);
> +		break;
>  	default:
>  		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, da=
i->id);
>  		break;

[Severity: Medium]
Should the return values of clk_set_rate() and clk_prepare_enable() on
drvdata->codec_mem1 be checked and propagated here?

Because lpass_cdc_dma_daiops_startup() always returns 0,
snd_soc_dai_startup() marks the DAI as started even if enabling the
clock fails.  On close or open-path unwind,
lpass_cdc_dma_daiops_shutdown() still calls clk_disable_unprepare().

That unmatched disable triggers clock refcount underflow warnings or
prematurely gates drvdata->codec_mem1 while another WSA stream is
active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-topic-sm86=
50-el2-v3-0-8384ef0ac751@linaro.org?part=3D10
