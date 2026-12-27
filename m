Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798389682;
	b=UeWjK/jxdisRB5K7GbUs5j710y1m0QPxDFznujv8nHaKyQpZfch+Nd6WFQqwbhw7Y+l8
	 cn/3/xaBfQYBtGXWH7f4/zf4gch9pzaljwQ/8YWUKH27cxZGWs6+6gilbeLiNMLWTEAQU
	 d+U9DBqC0eqE8ykQjxdxCspGms4OfdOY4ZLZwqpgNbYUMiSHD2yiszt1T4aSCxuwkiIX/
	 EOgzuQ0Q9uvpeGYb7PMwlax9D0mLlqYiC3MaIZFAmdAkg6ySCaAEW88YQcC2yhDIHOYlO
	 5v58qF1WpzPqZ63rKyOT0WG8pbndxyfsaY0t2SU0f/q5ofLv/LBRubNATqpJ2vnkhLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798389682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tDDKL3CzDWCdfEOtXt4gbJ16QTusfl5E1ihPdCZ9l+4=;
	b=dEE2KW6Pyw3bsYyhcyEcXE0fzaBBrC/TOTNMkbWMzbQIPXP81oWQm8MbaX1SaLqI6pwI
	 90kC0+Bxkbk5UgME++HJm1cEqat3S1v62rXseegN1DIQheeGBlMGzfhK8ui5fjaBrY2pU
	 Ph9H4H+jSWbM0tnc+cwImSXcDkaYSxAPKr7FyhUVZnnupi5vJrxVEQKeDXFduPhC0RcZV
	 rHGzGDczuFY3CtSle2eUGb4hNYpH2dy9l8kQSwg2yhCBpu8ADwJeH0uVCMDuBmLuxXZSx
	 aCP/XIIb3X8aEMGMbm+saLcxDa9JkcsC4TPHOTtK01B47IbXDMmijRf68DpEfbHrbdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2xL68dc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2055606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 16:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2xL68dc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591211F000D9;
	Sun, 27 Dec 2026 16:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798389682;
	bh=tDDKL3CzDWCdfEOtXt4gbJ16QTusfl5E1ihPdCZ9l+4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E2xL68dcJo5IBa5bEJKqK5iopqUKuXtPOYY/vnmfezyI3xEPHDYqfeUq1Xr8uhKp6
	 /MjwK9NHBb16eetGfalwK7Z5eNl3MBnsIqGDftd2lZAzE9ytT9dYHrsl42Pl1vjEBr
	 XcwWCO2ZfEG650ebBVvKnLWUroEzJArUda9k73YtsnpwlHhQo30rI+T6p1v9sGrwoq
	 ttdcPq7NQZcqvwEzOE2gW4/rhCPvm/Ne4zong4nTGR1np64eo/swnk8nhIpJuC0aJJ
	 OL6G0qP0ySRnuDCpRLZ2v2ERMYHE3A3wScLxZnt2+nAdgE/x9f6YPJ53VjQOOiJZkI
	 3mlC+MdV3mX2g==
Message-ID: <sashiko-outbox-289673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: SOF: pcm: set up the DSP widgets in hw_params
 again
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227162234.3708703-1-stefan.ghetu@nxp.com>
References: <20261227162234.3708703-1-stefan.ghetu@nxp.com>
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
Date: Sun, 27 Dec 2026 16:41:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: SOF: pcm: stale pre-suspend link DMA tags set up in
  sof_pcm_hw_params()
- [High] ASoC: SOF: pcm: prepare() resets host DMA after DSP widget
  setup
--

commit 67692a197ae793b64c1ea29fd085ecb2f0c81d01
Author: Stefan Ghetu <stefan.ghetu@nxp.com>

ASoC: SOF: pcm: set up the DSP widgets in hw_params again

This patch moves the sof_widget_list_setup() call from sof_pcm_prepare()
back to the end of sof_pcm_hw_params() so DSP DAI widgets are configured
before BE prepare powers up the codec.

> diff --git a/sound/soc/sof/pcm.c b/sound/soc/sof/pcm.c
> index b4305dc43d61e..1eac423db9e37 100644
> --- a/sound/soc/sof/pcm.c
> +++ b/sound/soc/sof/pcm.c

[ ... ]

> @@ -203,6 +205,20 @@ static int sof_pcm_hw_params(struct snd_soc_componen=
t *component,
>  	/* save pcm hw_params */
>  	memcpy(&spcm->params[substream->stream], params, sizeof(*params));
> =20
> +	/*
> +	 * Set up the widgets now and not in prepare: the BE is prepared before
> +	 * the FE and that powers up the codec, which may need the clocks that
> +	 * the DSP provides once its DAI is configured.
> +	 */
> +	list =3D spcm->stream[dir].list;
> +	ret =3D sof_widget_list_setup(sdev, spcm, params, platform_params, dir);
> +	if (ret < 0) {
> +		spcm_err(spcm, dir, "widget list setup failed\n");
> +		spcm->stream[dir].list =3D NULL;
> +		snd_soc_dapm_dai_free_widgets(&list);
> +		return ret;
> +	}
> +
>  	return 0;
>  }

[Severity: High]
Can calling sof_widget_list_setup() in sof_pcm_hw_params() program stale
pre-suspend link DMA tags into DSP DAI copiers on Intel platforms?

On suspend, hda_dai_trigger() releases the link DMA hext_stream and SOF
clears spcm->setup_done[dir] while the BE enters SND_SOC_DPCM_STATE_SUSPEND.
If userspace recovers with snd_pcm_drop(), hw_params, and prepare, the BE
stays suspended and dpcm_be_dai_hw_params() skips allocating a new link DMA.

sof_pcm_hw_params() then sends MOD_INIT_INSTANCE with the stale pre-suspend
copier_data and dma_config_tlv tag (or DMA_CHAN_INVALID on IPC3 HDA) and
sets spcm->setup_done[dir].  When dpcm_be_dai_prepare() later allocates a
new link DMA tag, sof_widget_list_setup() returns early on setup_done.

This leaves the DSP DAI copier programmed with the stale link DMA tag while
hardware uses the new one, causing stream tag mismatches, broken audio, and
DSP firmware errors, regressing 0c0e418dbcf0 ("ASoC: SOF: ipc4-topology:
Refresh copier IPC payload before widget setup").

[ ... ]

> @@ -356,20 +368,10 @@ static int sof_pcm_prepare(struct snd_soc_component=
 *component,
>  		return ret;
>  	}
> =20
> -	list =3D spcm->stream[dir].list;
> -	params =3D &spcm->params[substream->stream];
> -	platform_params =3D &spcm->platform_params[substream->stream];
> -	ret =3D sof_widget_list_setup(sdev, spcm, params, platform_params, dir);
> -	if (ret < 0) {
> -		dev_err(sdev->dev, "failed widget list set up for pcm %d dir %u\n",
> -			le32_to_cpu(spcm->pcm.pcm_id), dir);
> -		spcm->stream[dir].list =3D NULL;
> -		snd_soc_dapm_dai_free_widgets(&list);
> -		return ret;
> -	}
> -
>  	if (pcm_ops && pcm_ops->hw_params) {
> -		ret =3D pcm_ops->hw_params(component, substream, params, platform_para=
ms);
> +		ret =3D pcm_ops->hw_params(component, substream,
> +					 &spcm->params[substream->stream],
> +					 &spcm->platform_params[substream->stream]);
>  		if (ret < 0)
>  			return ret;
>  	}

[Severity: High]
Does leaving spcm->prepared[dir] unset until sof_pcm_prepare() cause host
DMA to be reset and reprogrammed after the DSP widgets are already set up?

On every normal stream start, sof_pcm_hw_params() now instantiates the DSP
host copier and pipeline widgets while spcm->prepared[dir] remains false.
When sof_pcm_prepare() runs next, it re-enters sof_pcm_hw_params() and
calls snd_sof_pcm_platform_hw_params() again after widget and BE setup.

On Intel HDA/ACE, hda_dsp_stream_hw_params() resets the host DMA stream,
zeroes the BDL registers, and on Apollo Lake temporarily clears
PPCTL.PROCEN underneath the active DSP host copier.  On AMD ACP,
acp_dsp_stream_config() rewrites ATU PTEs and flushes the ATU cache.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227162234.3708=
703-1-stefan.ghetu@nxp.com?part=3D1
