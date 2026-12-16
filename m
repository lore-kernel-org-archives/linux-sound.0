Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438238;
	b=xz/kqPbnOX8m5RvDZx0bnt+BriArzSH5yW8PWopNCtIJyIhirK/w4AAvE2xpm2cCwmmh
	 wyQ9BVzRLqwhiJ/gQcAt8Xy6MHz8pbni8MBkHgy0fa75aylsxGLbSd/3lqEJHcifev7wV
	 0yFcFNKBcgdI6r5Pebcw2oG3Dek2JLbZxY+el6q3M1rWYVQqv7ZlPmZXprbykIiVyAyuq
	 I+L0UjvxCely/JwtYL5jWs8fx5h2OTvz+S/Yyebk4H0XPpA7W48PsOTsmqY9URczbpuz8
	 PLYbB281iqg3t83Qydjlpw6r+7wfY2RdI8MGjGwxhHAJjF5qDAKX5GAvcJ7n+4AQt1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438238;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XQhWJKwpNWm+1tbo4fiv5x7Zn9zL64MrJVkdQVQwDpw=;
	b=NMNuyMGr/O20N9HIBdwM0CFhZiKoNODQZAoR0ySRGYFW9u/yDrViwcDHIDAvGZhCd/vG
	 DtKRgW3sHB6Ki6Z3+zkKPQXeTVz0SGaqQOQLAF+Ex95zbZYNlL4vMXWRJ1Ud+EV1R0pw5
	 3KEjYvLzHQZH88IquTq6bNbum+mls6L/+JkSpm672ujd4Wy7NEjCQIvP6MqueZzGQ2sg9
	 nuqnOOpvYnoSTzIUMd0rGwpL+qu4tSIXyceejVBp92nBolqvFbBL269PsmlnoRqKYBO6o
	 n3K2kpxrQ03CFdidlxWpTTuQT+znVVJTXUUdPkDoRUY8NwdQ0l/lQy1W91ExaC5dfLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QudQ8kOE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81A4606A322;
	Wed, 16 Dec 2026 16:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QudQ8kOE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C06E21F01562;
	Wed, 16 Dec 2026 16:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438238;
	bh=XQhWJKwpNWm+1tbo4fiv5x7Zn9zL64MrJVkdQVQwDpw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QudQ8kOEEdDidhgFMkaXcNN+GQqA9ByTj0OlTG1hdCU8aTiGzePrlTr9cF5wq3unH
	 5uYQ9pnsSI0eC2S/FEFCbs4x/UKya4fzKIYu/M6hDr0T8SCnCvNHBxBWe19A+f4DRA
	 /ePi9Q/PMnWrrlP7mtc7etPuXjuQCzaOK4fZFS3yqjR4j2zJOzC9iGKGcpXF6QGTNF
	 v/gLsQ7CPaKOl6r89kJiX8b0WXKj9SBv1gVE5dXrQB9HameMxMZNAO/MUHwYKWlet+
	 KFPSAb1u0i8u3Kvyt3e9PE9NLID3R52xfyyq1euoOFts9wlHZkU9Gcz7zGbfXY9PjD
	 UMlu9aLCOic5A==
Message-ID: <sashiko-outbox-273460@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/14] ASoC: mediatek: mt8192: Add MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-aries-audio-v2-10-1bfa21fab238@yahoo.com>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
 <20261216-aries-audio-v2-10-1bfa21fab238@yahoo.com>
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
Date: Wed, 16 Dec 2026 16:23:57 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ASoC: mediatek: mt8192: missing device_link for iram SRAM
  gen_pool
- [Medium] ASoC: mediatek: mt8192: CH34 paths write legacy RX_CFG0 under
  mtkaif_v4
- [Medium] ASoC: mediatek: mt8192: 48 kHz MTKAIF v4 check rejects
  AP_DMIC rates
- [Medium] ASoC: mediatek: mt8192: mt6983_afe_hw_params() lacks no_pcm
  check
- [Low] ASoC: mediatek: mt8192: ADDA DAIs advertise non-48 kHz rates on
  MT6983
--

commit 626c60919c4473907bce9288f486ee5790133392
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: mt8192: Add MT6983

This commit adds MT6983 (Dimensity 9000) AFE support to the mt8192 driver,
including MTKAIF v4 uplink receiver configuration and an audio SRAM fixed
buffer for VUL12 capture.

> diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/media=
tek/mt8192/mt8192-afe-pcm.c
> index 0be3bbf10ab07..93002db8c68a4 100644
> --- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c

[ ... ]

> +/*
> + * The common hw_params only clears the bytes in use, but mmap() exposes=
 the
> + * whole pages of the SRAM buffer, which other SRAM users may have writt=
en.
> + */
> +static int mt6983_afe_hw_params(struct snd_soc_component *component,
> +				struct snd_pcm_substream *substream,
> +				struct snd_pcm_hw_params *params)
> +{
> +	struct snd_dma_buffer *dmab =3D snd_pcm_get_dma_buf(substream);
> +
> +	if (dmab && dmab->dev.type =3D=3D SNDRV_DMA_TYPE_DEV_IRAM)
> +		memset_io((void __force __iomem *)dmab->area, 0, dmab->bytes);
> +
> +	return 0;
> +}

[Severity: Medium]
Can mt6983_afe_hw_params() wipe the active VUL12 IRAM buffer mid-stream when
invoked for a BE DAI link?

mt6983_afe_hw_params() is installed on the shared AFE component driver used
by both FE memif DAIs and BE DAIs.  If userspace changes DAPM routing while
UL1 is streaming, snd_soc_dpcm_runtime_update() -> dpcm_run_update_startup()
aliases be_substream->runtime to fe_substream->runtime.

dpcm_be_dai_hw_params() then calls __soc_pcm_hw_params() ->
mt6983_afe_hw_params() on the BE substream.  Without a check on
rtd->dai_link->no_pcm, snd_pcm_get_dma_buf() returns UL1's live IRAM buffer
and memset_io() zeroes all 32 KiB while VUL12 DMA is writing to it.

Returning 0 early when snd_soc_substream_to_rtd(substream)->dai_link->no_pcm
is set avoids clearing the FE buffer during BE hw_params.

[ ... ]

> @@ -2197,6 +2257,11 @@ static int mt8192_afe_pcm_dev_probe(struct platfor=
m_device *pdev)
> =20
>  	afe->dev =3D dev;
> =20
> +	/* Check the SRAM pool before any hardware set up, as it may defer */
> +	if (afe_priv->data->has_etdm && of_property_present(dev->of_node, "iram=
") &&
> +	    !of_gen_pool_get(dev->of_node, "iram", 0))
> +		return -EPROBE_DEFER;
> +

[Severity: Medium]
Should this probe path establish a device link to the SRAM supplier device
backing the "iram" gen_pool?

of_gen_pool_get() drops its reference to the supplier platform device before
returning, and fw_devlink has no supplier binding for "iram".  Meanwhile,
mt6983_afe_pcm_new() holds a fixed 32 KiB allocation from that pool for the
lifetime of the VUL12 PCM.

If the mmio-sram device is unbound via sysfs while mt8192-audio is still
bound, devm_gen_pool_release() -> gen_pool_destroy() hits
BUG_ON(bit < end_bit) in lib/genalloc.c and panics the kernel.

> diff --git a/sound/soc/mediatek/mt8192/mt8192-dai-adda.c b/sound/soc/medi=
atek/mt8192/mt8192-dai-adda.c
> index d4074e9142b54..b1c591dc8fb1a 100644
> --- a/sound/soc/mediatek/mt8192/mt8192-dai-adda.c
> +++ b/sound/soc/mediatek/mt8192/mt8192-dai-adda.c

[ ... ]

> @@ -1084,9 +1124,17 @@ static int mtk_dai_adda_hw_params(struct snd_pcm_s=
ubstream *substream,
>  				  struct snd_soc_dai *dai)
>  {
>  	struct mtk_base_afe *afe =3D snd_soc_dai_get_drvdata(dai);
> +	struct mt8192_afe_private *afe_priv =3D afe->platform_priv;
>  	unsigned int rate =3D params_rate(params);
>  	int id =3D dai->id;
> =20
> +	/* The MTKAIF v4 receiver is set up for 48 kHz */
> +	if (substream->stream =3D=3D SNDRV_PCM_STREAM_CAPTURE &&
> +	    afe_priv->data->mtkaif_v4 && rate !=3D 48000) {
> +		dev_err(afe->dev, "Unsupported MTKAIF v4 capture rate %u\n", rate);
> +		return -EINVAL;
> +	}
> +

[Severity: Medium]
Should this 48 kHz restriction check dai->id so it only applies to
MT8192_DAI_ADDA and MT8192_DAI_ADDA_CH34?

mtk_dai_adda_ops is shared with MT8192_DAI_AP_DMIC and
MT8192_DAI_AP_DMIC_CH34, which bypass the MTKAIF receiver.  Without a
dai->id check, AP DMIC capture on MT6983 fails with -EINVAL for every
supported rate other than 48 kHz.

[Severity: Low]
Should ADDA and ADDA_CH34 capture rates also be restricted to
SNDRV_PCM_RATE_48000 in the DAI driver on MT6983?

mtk_dai_adda_driver[] still advertises MTK_ADDA_CAPTURE_RATES (8 to 192 kHz)
and mtk_dai_adda_ops has no .startup constraint.  Any machine driver without
its own 48 kHz constraint will expose unsupported rates to userspace and
fail at hw_params instead of negotiating resampling.

[ ... ]

> @@ -1217,10 +1265,11 @@ static int mtk_dai_adda_hw_params(struct snd_pcm_=
substream *substream,
>  					   0x0 << 0);
> =20
>  			/* mtkaif_rxif_data_mode =3D 0, amic */
> -			regmap_update_bits(afe->regmap,
> -					   AFE_ADDA_MTKAIF_RX_CFG0,
> -					   0x1 << 0,
> -					   0x0 << 0);
> +			if (!afe_priv->data->mtkaif_v4)
> +				regmap_update_bits(afe->regmap,
> +						   AFE_ADDA_MTKAIF_RX_CFG0,
> +						   0x1 << 0,
> +						   0x0 << 0);
>  			break;
>  		case MT8192_DAI_ADDA_CH34:
>  		case MT8192_DAI_AP_DMIC_CH34:

[Severity: Medium]
Do the matching CH34 paths also need the !afe_priv->data->mtkaif_v4 guard
around writes to AFE_ADDA6_MTKAIF_RX_CFG0?

The MT8192_DAI_ADDA_CH34 / MT8192_DAI_AP_DMIC_CH34 branch below still
unconditionally clears bit 0 of AFE_ADDA6_MTKAIF_RX_CFG0.  Likewise,
mtk_adda_ch34_ul_event() still writes AFE_ADDA6_MTKAIF_RX_CFG0 and calls
mtk_adda_ul_src_dmic() when MTKAIF_DMIC Switch is enabled on MT6983.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-aries-audi=
o-v2-0-1bfa21fab238@yahoo.com?part=3D10
