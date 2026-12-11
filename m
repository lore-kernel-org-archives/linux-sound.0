Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989477;
	b=fzBq42c3Edq5vpH1fzMrKOn6VYt74clr63JR/kBrKG6HhAUHbrO7v0ToNMG5SkJ00VTM
	 mC8iNt46aaMVq9t7d3P1BcPmBKllLhkcPg5iOmRw1ea5rRWdjUlH3A3UzZhBjTb3dSQpH
	 u1BBnQUbbUzeNzbNp6RFk37IU571H5bxuUeD/jgdMNoNDLzenfKRXNNIPykJIZq9x312m
	 v2YUmi52nSJ2xVNhFrlcjxDg6FG8ngApq7lgmP4p0qMWPZRpbNeMSIP4r5eZGYoeIZ4eZ
	 7U2SqlV7sDk7j+cLxJXcuk6sVinYttZLzI0DkRWX5NcTMfizHdzokC85gJ0e0V52mzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989477;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8QH8ZGvtulGYgIaBPBNzATmqObYGAEeNnZgFMZhz62I=;
	b=cQIP8oMu7wUkhbHsp7EMtF4pRctktd4JZhGPb29cqXVRbHphi8FeD5SMdfVIWMa9BPpd
	 c1GXnNh5xmlwvSiRNm6U85ExZtwFo7YVdvleNnVCtGjGkBPhMeLSmIyBNHNN00/BOvtea
	 /77XnlxzhLmd2DrANDNE2CWxFM/lWkr4TuKQA3JB1r5Ni6Kiahi3Iav/IIwRWOJMx3ebw
	 7/tLdrUYPPoZdjI83dCrWqnhVM6bZow+WFlwq6Zd+MB1ye7CJCX46meOoQL4KYekxhQFs
	 iYp3OAPAlZiZtZtq2AK9UWKFHcJKZCfaLy19pOnnKo5Ta6zSDsOD2wtrZ23n8Z6ZCxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LDDb7/LN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27F3606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDDb7/LN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BA661F0092B;
	Fri, 11 Dec 2026 11:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989477;
	bh=8QH8ZGvtulGYgIaBPBNzATmqObYGAEeNnZgFMZhz62I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LDDb7/LNqnGuYnGHkP5TdraMrwSPCwj7DoO47J6XgQhd2mW2G1oVftrab5bq8onwI
	 bFEgKDgPiZTHs2vOzn8kyq4cKixS4HTzJKK8KwneWhc/xZwpcMFpeB0b6HDu7+/dEr
	 qlEQK8WvmeEEkMhj2UjfV2DPEhpc/Yaeo7y2ft7w+1qYZupir0kAhbNpp4UK2wpCH2
	 Di8cH6NGbjQhf65Z8ftUIKFnUtZSfO7XNzG7xDX8ZAMxe2182AHzBD4EdcjzLnXV5+
	 ZofQCXjVORj/ROa9AoeaUh7VGjkJrB82OGydonsCNuP2UWUC7RUWV5iSczM61C1Jwg
	 6eMramPfpGEmA==
Message-ID: <sashiko-outbox-263295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/15] ASoC: mediatek: mt8901: add front-end DAIs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211100320.55882-9-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
 <20261211100320.55882-9-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 11:44:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] ASoC: mediatek: mt8901: wrong error message in
  mt8901_afe_fe_trigger()
- [Low] ASoC: mediatek: mt8901: DL_24CH reuses uplink MT8901_CM0_MAX_CH
  macro
- [Low] ASoC: mediatek: mt8901: commit message inaccurately claims
  startup DAI op
--

commit e411d13f5e1be25b482390b64f1d47773fbff0d7
Author: Trevor Wu <trevor.wu@mediatek.com>

ASoC: mediatek: mt8901: add front-end DAIs

This commit adds the MT8901 front-end DAI operations, supported PCM
rates and formats, and the memory interface DAI driver table.

> Add the front-end DAI operations (startup, hw_params and trigger),

[Severity: Low]
Is listing startup accurate here?  This patch implements
mt8901_afe_fe_hw_params() and mt8901_afe_fe_trigger(), while .startup
reuses the common mtk_afe_fe_startup() helper just like .shutdown,
.hw_free, and .prepare.

> diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c b/sound/soc/media=
tek/mt8901/mt8901-afe-pcm.c
> index 3b20c02e58f37..854cf14abc4c8 100644
> --- a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c

[ ... ]

> +static int mt8901_afe_fe_trigger(struct snd_pcm_substream *substream, in=
t cmd,
> +				 struct snd_soc_dai *dai)
> +{

[ ... ]

> +	case SNDRV_PCM_TRIGGER_STOP:
> +	case SNDRV_PCM_TRIGGER_SUSPEND:
> +		mt8901_afe_enable_cm(afe, cm, false);
> +
> +		ret =3D mtk_memif_set_disable(afe, id);
> +		if (ret)
> +			dev_err(afe->dev,
> +				"%s(), error, id %d, memif enable, ret %d\n",
> +				__func__, id, ret);

[Severity: Low]
Should this error message say "memif disable" instead of "memif enable"?

[ ... ]

> +static struct snd_soc_dai_driver mt8901_memif_dai_driver[] =3D {

[ ... ]

> +	{
> +		.name =3D "DL_24CH",
> +		.id =3D MT8901_AFE_MEMIF_DL_24CH_0,
> +		.playback =3D {
> +			.stream_name =3D "DL_24CH",
> +			.channels_min =3D 1,
> +			.channels_max =3D MT8901_CM0_MAX_CH,
> +			.rates =3D MTK_PCM_RATES,
> +			.formats =3D MTK_PCM_FORMATS,
> +		},
> +		.ops =3D &mt8901_afe_fe_dai_ops,
> +	},

[Severity: Low]
Could DL_24CH use its own max-channels constant instead of
MT8901_CM0_MAX_CH?  CM0 is an uplink channel-merge block for VUL_CM0, so
reusing its macro couples an unrelated downlink playback DAI to it.

This table also repeats 16 nearly identical DAI driver definitions that
could use a helper macro like MT8196_FE_DAI in
sound/soc/mediatek/mt8196/mt8196-afe-pcm.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211100320.5588=
2-1-trevor.wu@mediatek.com?part=3D8
