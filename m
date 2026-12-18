Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590475;
	b=4D5MaAuO8Grurhf7daEx34974/gdEeZq0V8mLj4c7frIZdIiS7CBlAuqjnufG8mDXbSR
	 +6ZYSqJCGLoB/PvjSATtCBXTVvf8+qkldQLcpxzAGJhOqFHS6SKo4nGjzBuqDbQ6086uf
	 SOZob1GEv1jsOVrEC+t36t4/WcD+zLLpFPhlqXRqoLnhsu0/5K06Ghm8pw+v5zuBVg3ZJ
	 6vkrlPWjAXNHry1mlQsQ6QxyzzTUoXjdZg7ulRh6pC73avjcijnClqEoWa+KLaCB0fHJY
	 1dqhBjzY0ikEs+KO54COejtX5nmMcWEQZMT6lUdkWYdjmgZEEHZiyjuB3VOP/1R/4Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590475;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B7cg7M3yYtAa/YwElbIxCykkqYJyPmAlwuaeCo3K3Ps=;
	b=T0uhSfmnwHLJz226MBWG3ZuIclx9TVg3SCumjYYN9AgHiOJWm6skFYHaAnlaPbUyqmLS
	 uOWv6HwI5twsG4INt0BsJkX1emRe8KA6iqL8rHxBCDXuqzHx1UY2UetFvM8+GYx6EGWQ9
	 8sdR89psJyXvAMwB2nou5PeVLTTmzEBgtxds/PihR0UnmwDwVo5vbrTDFOhcKvXOeN1s0
	 dkLfy6Kz/3INT8Ns78G3Sd2IzZ6gB7GDEERsZI5/WlAYpVA7vn5Ug0AphDPSDmBaNXRxc
	 CttmKnvswENf96Kc3vywzoi34C+gWhJbV2wbHpDJit68BHY6tUiWCSasgXGhwDqOiMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InN9lzsd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8280F606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 10:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InN9lzsd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A46D1F000DA;
	Fri, 18 Dec 2026 10:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590475;
	bh=B7cg7M3yYtAa/YwElbIxCykkqYJyPmAlwuaeCo3K3Ps=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=InN9lzsd5qRUrYU+/kQo3xJwai9BL0gz01PrDLO/P8BkG+Mt69D0M6aDdksw8Bb7N
	 LQffbMDphHuiF0UnErEQB721po+3F/B8y5MSXmZB3GbiNgmnC+k3c6OHV8m0JfnJBd
	 cuXJdAA22v6ralovV5cufMig8xPLXEkJ3h1G7DPCYQiPN/FQdJwrWx9/kwlxDVHVfw
	 OZy2LQdnA+jPXd9q6+DaIGeBtiMrspaXJGvuPj9LO+NyLP/A32toKQ1VPBYZcbdKZF
	 jpzYiWNtNKmWmQK8Yw1bcrms5pm/SmPHfmGbHJ2Jj5jN2URsD20uX/vbo3oRCLDntU
	 jNImIFBHg7W1Q==
Message-ID: <sashiko-outbox-277350@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: fsl-asoc-card: Exclude S20_3LE for S/PDIF
Reply-To: sashiko-reviews@lists.linux.dev
To: shengjiu.wang@oss.nxp.com, linux-sound@vger.kernel.org
In-Reply-To: <20261218103217.3394647-1-shengjiu.wang@oss.nxp.com>
References: <20261218103217.3394647-1-shengjiu.wang@oss.nxp.com>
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
Date: Fri, 18 Dec 2026 10:41:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: fsl-asoc-card: SDMA S/PDIF 3-byte limit worked around
  in machine driver
- [Low] ASoC: fsl-asoc-card: Fixes trailer cites wrong commit
  fa7d8ea56c58
- [Low] ASoC: fsl-asoc-card: stale exclude_format comment in
  fsl_asoc_card_pdata
--

commit 913e1d0d45791c3149e40f598d63e4467e057801
Author: Shengjiu Wang <shengjiu.wang@nxp.com>

> ASoC: fsl-asoc-card: Exclude S20_3LE for S/PDIF
>
> SDMA advertises three-byte transfers because scripts such as
> mcu_2_app and mcu_2_shp support them. The mcu_2_spdif transmit
> script rejects the three-byte descriptor command used for S20_3LE,
> so playback can underrun and trigger cyclic DMA channel restarts.
>
> Exclude S20_3LE during PCM format negotiation for S/PDIF cards.
> This does not affect eDMA-backed S/PDIF, whose CPU DAI already
> limits playback to S24_LE. The eDMA driver does not advertise
> three-byte transfer widths.
>
> Fixes: fa7d8ea56c58 ("ASoC: fsl-asoc-card: exclude S20_3LE format for WM8=
960/WM8962 + SAI")
> Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>

[Severity: Low]
Does the Fixes tag cite the right commit?  Commit fa7d8ea56c58 ("ASoC:
fsl-asoc-card: exclude S20_3LE format for WM8960/WM8962 + SAI") only
added exclude_format for SAI with WM8960/WM8962 and did not introduce
the S/PDIF failure.

The issue was introduced when 288109387bec ("dmaengine: imx-sdma:
Support 24bit/3bytes for sg mode") exposed 3-byte bus widths globally on
SDMA, or 6d174cc4f224 ("ASoC: fsl-asoc-card: merge spdif support from
imx-spdif.c") if scoped to fsl-asoc-card.

> diff --git a/sound/soc/fsl/fsl-asoc-card.c b/sound/soc/fsl/fsl-asoc-card.c
> index e0153dbc0b17d..93f8f7c49688e 100644
> --- a/sound/soc/fsl/fsl-asoc-card.c
> +++ b/sound/soc/fsl/fsl-asoc-card.c
> @@ -598,6 +598,8 @@ static int fsl_asoc_card_spdif_init(struct device_nod=
e *codec_np[],
>  		return -EINVAL;
>  	}
> =20
> +	priv->exclude_format =3D priv->pdata->exclude_format;
> +
>  	priv->dai_link[0].playback_only =3D true;
>  	priv->dai_link[0].capture_only =3D true;

[Severity: Medium]
Should this 3-byte transfer limitation be handled in imx-sdma or
fsl_spdif instead of the machine driver?

Because the mcu_2_spdif script limitation is independent of the machine
driver, excluding S20_3LE only in fsl-asoc-card leaves playback
underrunning when fsl_spdif is paired with another machine driver such
as simple-audio-card.

Clearing BIT(DMA_SLAVE_BUSWIDTH_3_BYTES) for IMX_DMATYPE_SPDIF in an
imx-sdma device_caps() callback would let
snd_dmaengine_pcm_refine_runtime_hwparams() filter out S20_3LE for all
machine drivers automatically.

> @@ -853,6 +855,7 @@ static const struct fsl_asoc_card_pdata fsl_asoc_wm89=
04_pdata =3D {
>  static const struct fsl_asoc_card_pdata fsl_asoc_spdif_pdata =3D {
>  	.codec_dai_name =3D "spdif",
>  	.dai_fmt        =3D DAI_FMT_BASE,
> +	.exclude_format =3D SNDRV_PCM_FMTBIT_S20_3LE,
>  	.probe_init     =3D fsl_asoc_card_spdif_init,
>  };

[Severity: Low]
The kernel-doc comment on struct fsl_asoc_card_pdata still describes
@exclude_format as "(for SAI + WM8960/WM8962)", which is now stale with
fsl_asoc_spdif_pdata using it for S/PDIF as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218103217.3394=
647-1-shengjiu.wang@oss.nxp.com?part=3D1
