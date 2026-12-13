Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187987;
	b=FreEqE2vZ66yUqawm65PEpAnMbSi8fXac++AbUQmy/sGIvWt+7FZjwQ0kPbaHBrwB8/S
	 ZPnOC+v3tOrHMdKUR7zVYnnleRtMHZU3DLxtzB+kFJ0izMO07Ob6w61d49Jme7YWvnMq6
	 l020TSHDQFEKWNRjSc4Vvw1T+79dsnXdkCpCkyGq5G9zz5PmFbyX8/+aKxkrbE7+81xyS
	 nrn1K9bk6nfmL/k3lHleAp2/M4cc1sRx7+ApbiJGVTdkZg1F83+gfzHXwhWRlivSztmIQ
	 KvdX3PNF6E1OHTSIotAAeyBSn0H76ANBSrWe3R69G1V7sxF2hDpErO6ovgZjs1v4sHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O+qDGnhcHNdNrcUhX2SWUKed/V9VEluBCqknj9PY0lA=;
	b=4zN9PCTgImXQW1Vixw08ZidiwK0prjaK9wBvMgc+QnhQ9f2ncHL/GvsilzB/cV57g59w
	 4TTZh6zehQ/6XFo2YSLw+8SqhSK/vUOjGzl2YsVaw5qxhgDH6+G9GSnUB604q64VmFCif
	 sSp+IKBKuHsgrFLPK+cKb4jLIpPx6fPzDpFvgKUbs6nHgFHRJw+4wNNOOQR1mPVpbk+DG
	 A9lfGm3ghOupVTMwrVPV7nGi7D1s9ayQim2xXVtqX5YXhtEnqqqqQRulWg6CxkpbLc57y
	 r2l7MNbusssPz79gB+l6bcHYnUYYnxzOeh0qz6MWFlNO6Qn8kvfUhoFsFC5OYJyhmrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pszh7jf4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156E0606A327
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 18:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pszh7jf4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CF901F00936;
	Sun, 13 Dec 2026 18:53:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797187986;
	bh=O+qDGnhcHNdNrcUhX2SWUKed/V9VEluBCqknj9PY0lA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pszh7jf4Q204cH8YZMq7gn4o7BcoGAglA2Dow21qPjBlLGsTCCOU69tkdWj3LvYeu
	 YhDFy0WhGisbUk2lFhlclSz+1d5ySFnGTGQeTzBrn9W5Bhb4Y1EXcVz3dOgDz0nopp
	 818SHX3clHfDifw79al7WEJ8/e8bVThsdgfWB98pf0gUq5PI9H3ggdVFvAYufV+y64
	 eAOdvRpXxvgGnQLkwZOstr+znelRQe/D06CfOsqbHH+cF0iU8g6eNNwTTMkJtPYBMy
	 bPV3YOAt3aMDuNNtgFbfSkp1B5HqIYZ+t47o+GJdcfvHr2xI9ClP+jxo6dPslYb8xO
	 qkF3qW6jqJv8A==
Message-ID: <sashiko-outbox-267151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] ASoC: qcom: sdm845: Only attach headset jack on RX
 DAI links
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213-wcd-mbhc-no-jack-v1-4-40a3cda068d0@ixit.cz>
References: <20261213-wcd-mbhc-no-jack-v1-0-40a3cda068d0@ixit.cz>
 <20261213-wcd-mbhc-no-jack-v1-4-40a3cda068d0@ixit.cz>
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
Date: Sun, 13 Dec 2026 18:53:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: qcom: sdm845: sdm845_dai_init() overloads jack_setup
  for SLIMBUS RX
- [Medium] ASoC: qcom: unstarted WCD934x MBHC leaves active IRQ with
  NULL mbhc->cfg
- [Low] ASoC: qcom: jack_setup and SLIMBUS RX gating misdetects jack
  codecs
--

commit 4bbc41b4b640fb245e6525224c2d9e939c2d3836
Author: David Heidelberg <david@ixit.cz>

ASoC: qcom: sdm845: Only attach headset jack on RX DAI links

This patch defers creation of the "Headset Jack" until a playback RX DAI
link is initialized and restricts SLIMbus jack attachment to
SLIMBUS_0_RX..SLIMBUS_6_RX links.

> diff --git a/sound/soc/qcom/sdm845.c b/sound/soc/qcom/sdm845.c
> index 1da049a4a9486..49cea9085f85e 100644
> --- a/sound/soc/qcom/sdm845.c
> +++ b/sound/soc/qcom/sdm845.c
> @@ -316,13 +316,13 @@ static int sdm845_dai_init(struct snd_soc_pcm_runti=
me *rtd)
>  	struct snd_jack *jack;
>  	int rval, i;
> =20
> -	rval =3D sdm845_jack_init(card, pdata);
> -	if (rval)
> -		return rval;
> -
>  	switch (cpu_dai->id) {
>  	case PRIMARY_MI2S_RX:
> -		jack  =3D pdata->jack.jack;
> +		rval =3D sdm845_jack_init(card, pdata);
> +		if (rval)
> +			return rval;
> +
> +		jack =3D pdata->jack.jack;
>  		component =3D codec_dai->component;
> =20
>  		jack->private_data =3D component;
> @@ -335,21 +335,39 @@ static int sdm845_dai_init(struct snd_soc_pcm_runti=
me *rtd)
>  		}
>  		break;
>  	case SLIMBUS_0_RX...SLIMBUS_6_TX:
> -		/* setting up wcd multiple times for slim port is redundant */
> -		if (pdata->slim_port_setup || !link->no_pcm)
> +		if (!link->no_pcm)
>  			return 0;
> =20
>  		rval =3D sdm845_slim_port_setup(rtd, pdata);
>  		if (rval)
>  			return rval;
> =20
> -		for_each_rtd_codec_dais(rtd, i, codec_dai) {
> -			rval =3D snd_soc_component_set_jack(codec_dai->component,
> -							  &pdata->jack, NULL);
> -			if (rval !=3D 0 && rval !=3D -ENOTSUPP) {
> -				dev_warn(card->dev, "Failed to set jack: %d\n", rval);
> +		switch (cpu_dai->id) {
> +		case SLIMBUS_0_RX:
> +		case SLIMBUS_1_RX:
> +		case SLIMBUS_2_RX:
> +		case SLIMBUS_3_RX:
> +		case SLIMBUS_4_RX:
> +		case SLIMBUS_5_RX:
> +		case SLIMBUS_6_RX:

[Severity: Medium]
Can skipping snd_soc_component_set_jack() on TX-only SLIMbus boards leave
WCD934x MBHC with active IRQs and a NULL mbhc->cfg?

wcd934x_comp_probe() unconditionally calls wcd934x_mbhc_init() ->
wcd_mbhc_init(), requesting and unmasking mbhc_sw_intr before
wcd_mbhc_start() populates mbhc->cfg.  Since wcd934x_regmap_irq_chip
omits init_ack_masked, any latched interrupt is not cleared first.

When wcd_mbhc_start() is never called on a TX-only board, mbhc->cfg stays
NULL, so any latched or spurious mbhc_sw_intr makes
wcd_mbhc_mech_plug_detect_irq() dereference mbhc->cfg->typec_analog_mux
and oops.  The HPH kcontrols also remain registered on jackless boards.

> +			if (pdata->jack_setup)
> +				break;
> +
> +			rval =3D sdm845_jack_init(card, pdata);
> +			if (rval)
>  				return rval;
> +
> +			for_each_rtd_codec_dais(rtd, i, codec_dai) {
> +				rval =3D snd_soc_component_set_jack(codec_dai->component,
> +								  &pdata->jack, NULL);
> +				if (rval !=3D 0 && rval !=3D -ENOTSUPP) {
> +					dev_warn(card->dev, "Failed to set jack: %d\n", rval);
> +					return rval;
> +				}
>  			}

[Severity: Medium]
Does checking pdata->jack_setup here skip jack attachment on a jack-capable
SLIMbus codec when an earlier RX link has no jack support?

sdm845_jack_init() creates the Headset Jack and sets pdata->jack_setup
before any codec accepts it.  If an earlier SLIMBUS_*_RX or PRIMARY_MI2S_RX
link has only -ENOTSUPP codecs, a later SLIMBUS_*_RX link with wcd9340
skips snd_soc_component_set_jack(), leaving jack detection broken.

Because wcd934x_codec_set_jack() stops MBHC on a second non-NULL jack call,
tracking codec jack attachment separately and only setting it when a codec
returns 0 (or making wcd934x_codec_set_jack() idempotent) would avoid
overloading pdata->jack_setup.

[Severity: Low]
Is gating jack attachment on SLIMBUS_*_RX links an accurate proxy for a
physical 3.5mm headset jack?

On boards such as sdm845-db845c.dts, SLIMBUS_0_RX also carries SoundWire
speaker and earpiece playback alongside WCD934x.  A jackless board using
WCD934x RX for earpiece or speakers will still invoke
wcd934x_codec_set_jack() -> wcd_mbhc_start() on unconnected MBHC pins.

In addition, because pdata->jack_setup is set before checking whether any
codec supports a jack, an earlier non-jack RX link can still prevent a
later WCD934x RX link from attaching the jack.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-wcd-mbhc-n=
o-jack-v1-0-40a3cda068d0@ixit.cz?part=3D4
