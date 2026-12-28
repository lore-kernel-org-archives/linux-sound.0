Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470037;
	b=e1CQCtdISQeviUEh3gwO9OSdk/jk4hnfBsTsRe3PylxxgxpsKxMB2bwgMrby2G3zuuJh
	 K2sZRYcF0AyPjhXoNM9CC++Dtr5X6Da1YvFwyYekelGMktKzO/DBdmjR49NmO+OLXpcxR
	 iFUFNKRm7GuVD0QCJ3oPYe2uf0s+1rs5yGYC/TAnTXi4t0BtBnHiBjAEFcybuzluV96Ov
	 qrWhzxLqx3xj8y/3NQsZ2Zai9qI8xmUQxxINX/remHiJ2O6GkQiz4oiRvFVMS4tsiTNaO
	 hgcBzU50MVdYHwr/OCBP0oc6YwFmzKCq8/OAVqXK+ic8nPGSavzTHi7DEDJ4byBLCuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z8YjNPhaQrCuKHt2JXEGGDTrRf4dskwFw6cgWr8EaSA=;
	b=KIAPcRzb19EmdIRiRil54Rw8B/IJWbpmWmgOyt2vK2nFQEdHWgnMBQKHeYXGPJlasbuD
	 F9ji3NRVKA/O/TrFi2hSRdek9EAsYl3PPlfS1+glrU/ORN7J8Z1v32AEoj5kg4yt/puG9
	 lIGtT51ErszW08p+/O4lumngJ6i4la2BlyznnhOZHo1js00MpRu06JSzu5GpSRX9Jqmwa
	 /mEqCqw5mI03madqCafr8SSEYhhW53+KpOxTDWsk46kZxLsmmTUjyuatPEIZqKe5KuBFg
	 jJdMKEMl07nn24RhV6zIOXRW6VP/TcNzGtyzkObEvFYcS1A0T1cHypmmuo92uczMUVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxzWAs9S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38B6606A31F;
	Mon, 28 Dec 2026 15:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxzWAs9S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C0B21F000D9;
	Mon, 28 Dec 2026 15:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470037;
	bh=z8YjNPhaQrCuKHt2JXEGGDTrRf4dskwFw6cgWr8EaSA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SxzWAs9SMVfgG0FHgouHrVix/gfEwEeRWI7qH6Wn0m1Utxg3482nkmskxu/7mAIFS
	 xdK83OtXATMMHWiUPdqN6j5POabL2TEwWAZ4fJJXks+ifBjhdTN8zYqXBYV1GVzVqY
	 hGPl9Unn2T+BA3pOMthOdP1+9TkSbU/XCDerC4I4VMHS7KwO22s99w4DHP10yGATA3
	 Q63Z6rc1wknGrpsvYvv26RmrvjkmyQaSZ0NLfpC3qfl9/w55VBbT3stLji84YP6Ier
	 6fw+rhrV3cN4MP2rlifFUj/YKZVwzk59VVyaxUQ4cqli6MqJqTXlrZSKcWBA8VNk1G
	 wXDst2dmQ+oyQ==
Message-ID: <sashiko-outbox-290562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] ASoC: qcom: qdsp6: q6afe: Add support for PCM ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephan Gerhold" <stephan.gerhold@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-qdsp6-pcm-v1-2-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
 <20261228-qdsp6-pcm-v1-2-27884c52e380@linaro.org>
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
Date: Mon, 28 Dec 2026 15:00:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: qcom: q6afe: order-4 allocation for struct
  q6afe_dai_data
--

commit 2b9cd95f841b67bd7e9cb6795ce2316044b34a6b
Author: Stephan Gerhold <stephan.gerhold@linaro.org>

ASoC: qcom: qdsp6: q6afe: Add support for PCM ports

This commit adds Q6AFE port definitions, configuration handling, and clock
IDs for the primary through senary PCM ports.

> diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
> index 4d489db393565..76b101ecec6d3 100644
> --- a/sound/soc/qcom/common.h
> +++ b/sound/soc/qcom/common.h
> @@ -7,7 +7,7 @@
>  #include <dt-bindings/sound/qcom,q6afe.h>
>  #include <sound/soc.h>
> =20
> -#define LPASS_MAX_PORT			(AIF_TDM_TX_12 + 1)
> +#define LPASS_MAX_PORT			(SENARY_PCM_TX + 1)
> =20
>  struct qcom_snd_tdm_slot_cfg {
>  	unsigned int tx_mask;

[ ... ]

> diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
> index 1ac70eb628574..846bbbd1635b1 100644
> --- a/sound/soc/qcom/qdsp6/q6afe.h
> +++ b/sound/soc/qcom/qdsp6/q6afe.h

[ ... ]

> @@ -239,6 +252,7 @@ struct q6afe_port_config {
>  	struct q6afe_hdmi_cfg hdmi;
>  	struct q6afe_slim_cfg slim;
>  	struct q6afe_i2s_cfg i2s_cfg;
> +	struct q6afe_pcm_cfg pcm_cfg;
>  	struct q6afe_tdm_cfg tdm;
>  	struct q6afe_cdc_dma_cfg dma_cfg;
>  	struct q6afe_usb_cfg usb_audio;

[Severity: Medium]
Does expanding LPASS_MAX_PORT and struct q6afe_port_config push struct
q6afe_dai_data over 32 KB into an order-4 allocation?

In sound/soc/qcom/qdsp6/q6afe-dai.c, q6afe_dai_dev_probe() allocates struct
q6afe_dai_data (which embeds port_config[AFE_PORT_MAX]) via
devm_kzalloc_obj().  Bumping LPASS_MAX_PORT from 205 to 217 and growing
q6afe_port_config from 120 to 140 bytes pushes it from ~32 KB to ~38 KB.

On 4 KB-page kernels, kmalloc rounds that up to 64 KB (order 4), exceeding
PAGE_ALLOC_COSTLY_ORDER.  This wastes ~26 KB and makes probe susceptible to
compaction stalls or -ENOMEM under fragmentation, including during ADSP
subsystem restart on memory-constrained platforms like MDM9607.

Converting struct q6afe_port_config to a union, matching union
afe_port_config in q6afe.c, would shrink it to 44 bytes and reduce struct
q6afe_dai_data to ~18 KB since each DAI ID uses only one protocol config.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qdsp6-pcm-=
v1-0-27884c52e380@linaro.org?part=3D2
