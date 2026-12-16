Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399643;
	b=wIbSsAU4KzgIqugyuUSFNnob3ZbrbpFQzdaZNITN6Vk31ypLJHdOMVrsJY6KBrI4gH8k
	 jUgSrAJP3QRG/1UefSAYkW7N9RGbiS56tBylwsJQsTdrK85wxybdXMLPD7RE2oRvX3DRA
	 XiMhlOBLGuMTH9wJXoA444AYOHxQlWLyYFa54lv3y19VJZokjvzFLm9pj3V59ueyQTNYc
	 RLcHiCP0eieUts4QsTxlNEgSy53yc2zUxDaFIKzqnfTIytT8ab6atgG1KI7VIzNk/QXSp
	 4IFiZ09ZDa4801JeG+4QswFL/lNGQ5j4zXxpn0Xeh5mtaJlHFSQtWYTC/OxVn+SnW6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399643;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+teXZwUwbjsW8nNDL3HcWfoe14FE+dZk7xukcS5FfZE=;
	b=YAE3WMy2Z0ao4RB15Yd6euA9Uff3JMX5CCLtoIZzqUWL7RFALEER6KiMZrCD/OmiZmIL
	 WsZmrufUJQrMcUNftZ2xVslznZtDZyRIJsWqEtzHDOtK5y6CTLsnpzlMdPyi7WRDy684g
	 eRLYHk25Xt0bg5N/IRpThGPiEiz/Jgdyv1xlZhs3+Y+CbeI0mt8dWQT+KACgWISoOCaJJ
	 2qq9gyBLY0XKa9V4WbBFWVezYdXJ3GHIegbpbu6NKazatGIhWROB7qY5xNV/XlzNFnlbY
	 kl4O9jGKPFCz4zXny2WOx6ujpi9wTNdSPSlpEI5A2YpKhsGv2VhphcEj7AcLTyHbrkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzI6Tu9V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9B4606A331
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 05:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzI6Tu9V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3633A1F01569;
	Wed, 16 Dec 2026 05:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399643;
	bh=+teXZwUwbjsW8nNDL3HcWfoe14FE+dZk7xukcS5FfZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XzI6Tu9V3qm/8N9qhmqy1DDLitXD5D4x/iPivCIpeV9ceRndd5YISax+P9DtjzUlk
	 Tsm4lv5inFWc/tc3r2NX87IXqnQmSJ6wSUPwwdzhEbDH+42RInTQV8wSnespLjYXMr
	 ynO9p3K+b/xXDag+JAc8j0hlLvapnAeoV96dfg0OSMpvTq5OsKYLIj4QrXmf9obDnb
	 1s4qKPqALKFvm6m1fNvFUPz9ZeHsSeihjYTYF2yyup5+ioFDOS0XPE7NeDpc7fiqn6
	 4PZL+jdAattU6aiFrassjMKhiNVkp8UDNHXZIaXMH+xygw/F3dD8Uib50a9P/AvbyU
	 AJrROBy1kxqbA==
Message-ID: <sashiko-outbox-272188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] ASoC: wm8962: don't turn off SYSCLK that
 configure_bclk() didn't turn on
Reply-To: sashiko-reviews@lists.linux.dev
To: "Siddharth Chintamaneni" <sidchintamaneni@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216053028.14001-1-sidchintamaneni@gmail.com>
References: <20261216053028.14001-1-sidchintamaneni@gmail.com>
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
Date: Wed, 16 Dec 2026 05:40:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: wm8962: TOCTOU race on SYSCLK_ENA in
  wm8962_configure_bclk()
--

commit c68b1e2039d6e14e65cc24bf25eee8948d29da43
Author: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

ASoC: wm8962: don't turn off SYSCLK that configure_bclk() didn't turn on

This commit tracks whether wm8962_configure_bclk() provisionally enabled
WM8962_SYSCLK_ENA and only clears it afterward when this function turned it
on.

> diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
> index 5ea5b8d285777..89441588b57fb 100644
> --- a/sound/soc/codecs/wm8962.c
> +++ b/sound/soc/codecs/wm8962.c

[ ... ]

> @@ -2506,11 +2507,17 @@ static void wm8962_configure_bclk(struct snd_soc_=
component *component)
> =20
>  	/* DSPCLK_DIV can be only generated correctly after enabling SYSCLK.
>  	 * So we here provisionally enable it and then disable it afterward
> -	 * if current bias_level hasn't reached SND_SOC_BIAS_ON.
> +	 * if current bias_level hasn't reached SND_SOC_BIAS_ON. If SYSCLK
> +	 * is already running (DAPM may hold it on below BIAS_ON, e.g. for
> +	 * microphone detection), leave it alone.
>  	 */
> -	if (snd_soc_dapm_get_bias_level(dapm) !=3D SND_SOC_BIAS_ON)
> +	if (snd_soc_dapm_get_bias_level(dapm) !=3D SND_SOC_BIAS_ON &&
> +	    !(snd_soc_component_read(component, WM8962_CLOCKING2) &
> +	      WM8962_SYSCLK_ENA)) {
>  		snd_soc_component_update_bits(component, WM8962_CLOCKING2,
>  				WM8962_SYSCLK_ENA_MASK, WM8962_SYSCLK_ENA);
> +		sysclk_forced =3D true;
> +	}
> =20
>  	/* DSPCLK_DIV field in WM8962_CLOCKING1 register is used to generate
>  	 * correct frequency of LRCLK and BCLK. Sometimes the read-only value
> @@ -2522,7 +2529,7 @@ static void wm8962_configure_bclk(struct snd_soc_co=
mponent *component)
>  	usleep_range(500, 1000);
>  	dspclk =3D snd_soc_component_read(component, WM8962_CLOCKING1);
> =20
> -	if (snd_soc_dapm_get_bias_level(dapm) !=3D SND_SOC_BIAS_ON)
> +	if (sysclk_forced)
>  		snd_soc_component_update_bits(component, WM8962_CLOCKING2,
>  				WM8962_SYSCLK_ENA_MASK, 0);

[Severity: Medium]
Can this still clear WM8962_SYSCLK_ENA behind DAPM's back when
wm8962_configure_bclk() races with a concurrent DAPM transition?

soc_pcm_hw_params() calls wm8962_hw_params() under card->pcm_mutex without
card->dapm_mutex, while DAPM paths such as wm8962_beep_work() ->
snd_soc_dapm_sync() hold only card->dapm_mutex:

CPU0                                 CPU1
wm8962_hw_params()
  bias_level =3D=3D SND_SOC_BIAS_ON
  wm8962_configure_bclk()
                                     wm8962_beep_work()
                                       snd_soc_dapm_sync()
                                         bias_level < SND_SOC_BIAS_ON
                                         clear WM8962_SYSCLK_ENA
  bias_level !=3D SND_SOC_BIAS_ON
  WM8962_SYSCLK_ENA =3D=3D 0
  set WM8962_SYSCLK_ENA
  sysclk_forced =3D true
  usleep_range(500, 1000)
                                     wm8962_beep_work()
                                       snd_soc_dapm_sync()
                                         set WM8962_SYSCLK_ENA
                                         bias_level =3D SND_SOC_BIAS_ON
  if (sysclk_forced)
    clear WM8962_SYSCLK_ENA          <-- clobbers DAPM SYSCLK

Because the post-sleep check was changed from bias_level !=3D SND_SOC_BIAS_=
ON
to sysclk_forced, CPU0 now disables WM8962_SYSCLK_ENA even after DAPM has
powered SYSCLK back on and reached SND_SOC_BIAS_ON.  That leaves the SYSCLK
widget believing the clock is enabled, causing DC servo timeouts and silenc=
e.

There is also a smaller window between snd_soc_component_read() and
snd_soc_component_update_bits(): if DAPM sets WM8962_SYSCLK_ENA in between,
sysclk_forced is still set and the clock is cleared after the sleep.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053028.1400=
1-1-sidchintamaneni@gmail.com?part=3D1
