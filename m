Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819210;
	b=GpRhMplif7Oo+UT2LI6FlOQJ3Fg9ARGpX1luCtnmYHeQwxVenCDnWHAs9PAeb0T6G88Y
	 3/NA6rfp/QX6lKMlCr1yzodHeT+SOBP6239DReC25eLqHtOAXjRZRPa092/JM4Y946Wat
	 672UihdbQ2u6CPqqCLf2vO6+uQ5fDXZB2LXHn1DcOlYuAKbZYR23wiJSutShQUS1XzzVC
	 NO3Y2Z75sz3UwCxCNWGeLuOBBMXzdkNtJcf5Eoena0+rsOWBk68FktaGNvyOOGQQ+uLo9
	 fZWqYhsUNBWQv9JajwhdU7YgWKzWXyJCFHdq7mb1uMVpimB/q8FdLzvfmTQViWxIC4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fdnIenGv4Vz4/LASqgN5pO05cDQqcxP/omXQ/IpKN9k=;
	b=n08VEPO1D3V8B3qylDEpl5bxc3h+uC+x0D2LemT+Lj+DMWSs+8H8qV+ILjIVRrss3LMo
	 Gh6InhpHIZNm/f7YtjfBCWGJIr9YZEXO7h28rolGCx1DgVAvhwcd2YLNGEuFyCX7SlZTd
	 yloc8iW9i2l1i4XMiEfNopJWEYgpKq7bPiHjPA+uNV6BEEiACCDeV9CGCUGDFB8VhszW5
	 0joQc2I7/h5PBMQiy1KGVvshJ/PkWZ89buz+HyjbSC0H9Srkzl4Up3rHVKDOBnIH32E0z
	 LLOzYX5bB7Z9FhSpGHKZ24vcSxgGZmwBWdvK4Wy0/EXZrSE0o7g9/0F3h01uIWxJ/ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gij+Qc2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E06E606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 12:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gij+Qc2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33E3D1F0092B;
	Wed,  9 Dec 2026 12:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819210;
	bh=fdnIenGv4Vz4/LASqgN5pO05cDQqcxP/omXQ/IpKN9k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gij+Qc2Kkc/LGskMnbL5gyy1rdENMoXyqsPSTJzenl8MoYUtn32/9Xeox7QaDpnQB
	 mmWnprIAfdsLY5omMBF9IArg6gthSuYEw1Z7l0TSk27C5thPl5SqI/TaT45EEFj370
	 jAWI0DswgofJFr90WZm6ZMKdT5hJEXeuXFmWtgPO0relz6U9cZIYV1GDsbYaVk3BIA
	 IOvOyQYaTgOI9Mg9ZLgVuVCgMntKU3Oq6YuiGxv7OlJeRE7ym+OW+SI7rZeB2GvEX/
	 8Nmjs2NMc+vlBhnAERvmI5jaCWGMbBA+1hslWUP5FiW4sATtGsRIkEJBUCQomfMMPb
	 fUDgYUCexCarQ==
Message-ID: <sashiko-outbox-258730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] ASoC: wm8731: activate the interface after the
 inputs, before the outputs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rafael Diniz" <rafael@riseup.net>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209121316.1052729-1-rafael@riseup.net>
References: <20261209121316.1052729-1-rafael@riseup.net>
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
Date: Wed, 09 Dec 2026 12:26:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: wm8731: Converters supply unconditionally powers both
  ADC and DAC
--

commit 9a67100c9a294c61069b89bf40ed46aa59eddb5d
Author: Rafael Diniz <rafael@riseup.net>

ASoC: wm8731: activate the interface after the inputs, before the outputs

This commit replaces the WM8731 ACTIVE supply widget with a shared Converte=
rs
supply for ADCPD and DACPD, moves OUTPD to an Outputs widget, and manages t=
he
ACTIVE bit from ADC, DAC, and Outputs DAPM events.

Link: https://github.com/raspberrypi/linux/issues/7776

> diff --git a/sound/soc/codecs/wm8731.c b/sound/soc/codecs/wm8731.c
> index f22f57b05ff27..eba99ba6b1d78 100644
> --- a/sound/soc/codecs/wm8731.c
> +++ b/sound/soc/codecs/wm8731.c

[ ... ]

>  static const struct snd_soc_dapm_widget wm8731_dapm_widgets[] =3D {
> -SND_SOC_DAPM_SUPPLY("ACTIVE",WM8731_ACTIVE, 0, 0, NULL, 0),
>  SND_SOC_DAPM_SUPPLY("OSC", WM8731_PWR, 5, 1, NULL, 0),
> -SND_SOC_DAPM_MIXER("Output Mixer", WM8731_PWR, 4, 1,
> +{	/* ADCPD and DACPD together */
> +	.id =3D snd_soc_dapm_supply, .name =3D "Converters", .subseq =3D 1,
> +	.reg =3D WM8731_PWR, .shift =3D 2, .mask =3D 0x3,
> +	.on_val =3D 0, .off_val =3D 0x3,
> +},
> +SND_SOC_DAPM_MIXER("Output Mixer", SND_SOC_NOPM, 0, 0,
>  	&wm8731_output_mixer_controls[0],
>  	ARRAY_SIZE(wm8731_output_mixer_controls)),
> -SND_SOC_DAPM_DAC("DAC", "HiFi Playback", WM8731_PWR, 3, 1),
> +SND_SOC_DAPM_OUT_DRV_E("Outputs", WM8731_PWR, 4, 1, NULL, 0,
> +		       wm8731_outputs_event,
> +		       SND_SOC_DAPM_PRE_PMU | SND_SOC_DAPM_POST_PMD),
> +SND_SOC_DAPM_DAC_E("DAC", "HiFi Playback", SND_SOC_NOPM, 0, 0,
> +		   wm8731_dac_event,
> +		   SND_SOC_DAPM_POST_PMU | SND_SOC_DAPM_PRE_PMD),
>  SND_SOC_DAPM_OUTPUT("LOUT"),
>  SND_SOC_DAPM_OUTPUT("LHPOUT"),
>  SND_SOC_DAPM_OUTPUT("ROUT"),
>  SND_SOC_DAPM_OUTPUT("RHPOUT"),
> -SND_SOC_DAPM_ADC("ADC", "HiFi Capture", WM8731_PWR, 2, 1),
> +SND_SOC_DAPM_ADC_E("ADC", "HiFi Capture", SND_SOC_NOPM, 0, 0,
> +		   wm8731_adc_event,
> +		   SND_SOC_DAPM_POST_PMU | SND_SOC_DAPM_PRE_PMD),

[ ... ]

> @@ -199,8 +307,8 @@ static int wm8731_check_osc(struct snd_soc_dapm_widge=
t *source,
>  static const struct snd_soc_dapm_route wm8731_intercon[] =3D {
>  	{"DAC", NULL, "OSC", wm8731_check_osc},
>  	{"ADC", NULL, "OSC", wm8731_check_osc},
> -	{"DAC", NULL, "ACTIVE"},
> -	{"ADC", NULL, "ACTIVE"},
> +	{"DAC", NULL, "Converters"},
> +	{"ADC", NULL, "Converters"},

[Severity: Medium]
As reported by Mark Brown on v3 [1], should the Converters supply
unconditionally power up both the ADC and DAC when only one direction is
active?

Previously the DAC and ADC widgets controlled WM8731_PWR_DACPD and
WM8731_PWR_ADCPD independently.  With both routed through Converters,
every single-direction playback or capture stream powers up the unused
converter, regressing active power consumption.

This also affects platforms that do not need coupled converters, such as
playback-only boards (sound/soc/atmel/sam9g20_wm8731.c) and clock-consumer
configurations (SND_SOC_DAIFMT_CBC_CFC in wm8731_set_dai_fmt()) where
clearing ACTIVE does not stop the bus clocks.

[1] https://lore.kernel.org/r/179605768224.253439.5326941105161680687.b4-re=
view@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209121316.1052=
729-1-rafael@riseup.net?part=3D1
