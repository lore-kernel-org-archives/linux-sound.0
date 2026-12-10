Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904048;
	b=UwqtLGtqZkSjH2GqnSH4JDR506+viayC0r/s7ZYfEkYNP3eut61I68VVr6+rxWYSdwRC
	 MhLEVDvlRknQ9cRprvC3usOESGX5YH00/0ZqemQniJAjZ3MtUQ7vTWmFtnM7UOp2vEnyA
	 tvKk/GXwNdmt693kfWiOoe3TbEn30EQAtUe0oZ/ZyB7PGRw7ue51b/LReKZge4G4eZcQb
	 3BymBFej5mf03yU5mhYO0OHhhRCZ8etMXuuR0arw2psMOu3aNn6E6BCAsTz4LdEX4QJpC
	 /Luvzt1l5KNsl32mTh6PecMgt+/CNmd4Nv+kTgsQIyd4W4PKuqLDOkgb/xj8p4he6rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904048;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hK4r4kpLUDXvphdeIGN2xtOBWJY3VEKwxfzuZSeT7TQ=;
	b=bF2/pXtuubJtlWhxXF3IYXEhT64/i4Q/469sKwMAmT6H7ewyw00yJInCiHq5WD4r1YhC
	 +L+C3no4zNlVSBKA6iGZNfuysqrMFTbiANxU28BChET2ZGXzUug/bG0BBrLcG8kRBaYqp
	 j3EiSQTjWTlcYuVfxUSa21kucs6raBIuFbdJKde3wHXo3GiCCcPJnFnYkW7nMsb+MXqwi
	 Z+5vLpkYoH7GFXnD7O38bxNnw+tKfl/OU7lJ3wKkh82y230ZEs5MZwfoRwLqsRmvxMMKB
	 cu9wg82cVmJqfudutuECMH2WyKjwcGL1kPGzVWxPOquLbEVax+saaTBmm61LLVPS1oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qk2rA8DP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D84C606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 12:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qk2rA8DP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 482CA1F0092B;
	Thu, 10 Dec 2026 12:00:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904048;
	bh=hK4r4kpLUDXvphdeIGN2xtOBWJY3VEKwxfzuZSeT7TQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qk2rA8DPSEjI/BinwtYttJFJzh8uVQKtbxtl6LCDIh8GWqEW1w9dtv7NSMcSmKdtm
	 HMUdi4GV6pDhjXzFrpi5MhjHd9IfAh/tfD+Td4eLadEvYFWG4Dc1Jt+qMgMYeVzXNo
	 JCFhVwRLmuwVfQoi36G5+gJMVo7vnSi9B4QydPnvnilt8Gpx/6K3VRTHYTmNCcU4z5
	 xw0hDSJe8R39w84Y2Ol16p75eYGwPmVlriUGYwFzvnGyI8HCnIPivyMyVtNop8zEzw
	 NgJnuoj1a2WCU4ti1HeIugdTGVSzpua9GUc7ZPAZ85M/P2OS1xkz8XcpXbKcDfJo41
	 YEay7x5RiDQhg==
Message-ID: <sashiko-outbox-260970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ASoC: tlv320aic32x4: Add MAL/MAR analog bypass
 mixer controls and DAPM routes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210-tlv320aic32x4-fixes-v1-3-243ae2f62b1a@rambler.ru>
References: <20261210-tlv320aic32x4-fixes-v1-0-243ae2f62b1a@rambler.ru>
 <20261210-tlv320aic32x4-fixes-v1-3-243ae2f62b1a@rambler.ru>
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
Date: Thu, 10 Dec 2026 12:00:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: tlv320aic32x4: wire MAL/MAR Power from input mixers
  instead of IN1_L/R
- [Medium] ASoC: tlv320aic32x4: use standard capitalized Volume suffix
  in new kcontrols
- [Low] ASoC: tlv320aic32x4: undisclosed HPR/LOL cross-channel DAC
  controls and routes
--

commit ed959c7caa6bf6a41cc59ef75f0881a8278fa8d2
Author: Alex A. Mihaylov <minimumlaw@rambler.ru>

ASoC: tlv320aic32x4: Add MAL/MAR analog bypass mixer controls and DAPM rout=
es

This commit adds register definitions, mixer volume controls, and DAPM
widgets and routes for the MAL/MAR analog bypass paths and IN1-to-HP
attenuation in the tlv320aic32x4 codec driver.

> diff --git a/sound/soc/codecs/tlv320aic32x4.c b/sound/soc/codecs/tlv320ai=
c32x4.c
> index 30e7c6cd19aa2..59893ec2d4c58 100644
> --- a/sound/soc/codecs/tlv320aic32x4.c
> +++ b/sound/soc/codecs/tlv320aic32x4.c
> @@ -302,6 +302,11 @@ static const struct snd_kcontrol_new aic32x4_snd_con=
trols[] =3D {
>  	SOC_DOUBLE_R_TLV("PGA Level Volume", AIC32X4_LMICPGAVOL,
>  			 AIC32X4_RMICPGAVOL, 0, 0x5f, 0, tlv_step_0_5),
> =20
> +	SOC_DOUBLE_R("IN1 to HP volume", AIC32X4_IN1HPVOLL,
> +		     AIC32X4_IN1HPVOLR, 0, 0x72, 1),
> +	SOC_DOUBLE_R("MIXAMP volume", AIC32X4_MIXAMPVOLL,
> +		     AIC32X4_MIXAMPVOLR, 0, 0x28, 1),

[Severity: Medium]
Should these controls end in capitalized "Volume" ("IN1 to HP Volume" and
"MIXAMP Volume") instead of lowercase "volume"?

Documentation/sound/designs/control-names.rst specifies "Volume" as the
standard suffix, and userspace tools such as alsa-lib simple mixer and
alsamixer match it case-sensitively.  Once merged, these UAPI names cannot
be renamed without breaking existing alsactl state files and UCM profiles.

[ ... ]

>  static const struct snd_kcontrol_new hpr_output_mixer_controls[] =3D {
> +	SOC_DAPM_SINGLE("L_DAC Switch", AIC32X4_HPRROUTE, 4, 1, 0),
>  	SOC_DAPM_SINGLE("R_DAC Switch", AIC32X4_HPRROUTE, 3, 1, 0),
>  	SOC_DAPM_SINGLE("IN1_R Switch", AIC32X4_HPRROUTE, 2, 1, 0),
> +	SOC_DAPM_SINGLE("MAR Switch",   AIC32X4_HPRROUTE, 1, 1, 0),
>  };
> =20
>  static const struct snd_kcontrol_new lol_output_mixer_controls[] =3D {
> +	SOC_DAPM_SINGLE("R_DAC Switch", AIC32X4_LOLROUTE, 4, 1, 0),
>  	SOC_DAPM_SINGLE("L_DAC Switch", AIC32X4_LOLROUTE, 3, 1, 0),
> +	SOC_DAPM_SINGLE("MAL Switch",   AIC32X4_LOLROUTE, 1, 1, 0),
>  };

[Severity: Low]
Are these cross-channel DAC switches (and their routes in
aic32x4_dapm_routes below) missing from the commit message, or should they
be split into a separate patch?

They expose new userspace-visible ALSA mixer controls ("HPR Output Mixer
L_DAC Switch" and "LOL Output Mixer R_DAC Switch") that are unrelated to
the MAL/MAR analog bypass and IN1-to-HP changes described in the commit
message.

[ ... ]

> @@ -488,26 +502,37 @@ static const struct snd_soc_dapm_widget aic32x4_dap=
m_widgets[] =3D {
>  };
> =20
>  static const struct snd_soc_dapm_route aic32x4_dapm_routes[] =3D {
> +	/* Analog Bypass (MAL/MAR) */
> +	{"MAL Power", NULL, "IN1_L"},
> +	{"MAR Power", NULL, "IN1_R"},

[Severity: Medium]
Can "MAL Power" and "MAR Power" be wired directly to "IN1_L" and "IN1_R"
instead of the Left and Right MICPGA input mixers?

In hardware, MAL and MAR take their inputs from the Left and Right MICPGAs
driven by the input resistor MUXes (currently routed only to Left ADC and
Right ADC), not directly from IN1_L and IN1_R.

On a board like imx8mp-tqma8mpql-mba8mp-ras314, where Mic Jack and Mic Bias
are routed to IN3_L without IN1_L/IN1_R, enabling MAL bypass without active
ADC capture leaves Mic Bias off.  On any fully_routed card with IN1_L/IN1_R
unconnected, MAL Power and MAR Power never power up at all.

Conversely, when IN1_L/IN1_R is active, enabling MAL Switch or MAR Switch
powers up MAL Power/MAR Power even if all input resistor MUXes are Off.
Intermediate SND_SOC_NOPM widgets collecting the resistor MUXes and feeding
both Left/Right ADC and MAL/MAR Power would model the hardware path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-tlv320aic3=
2x4-fixes-v1-0-243ae2f62b1a@rambler.ru?part=3D3
