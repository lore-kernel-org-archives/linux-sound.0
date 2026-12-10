Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905952;
	b=RcXL0ObLSInNz5OsdMVA9H0eTvKScixlfmnSNzONXV/SdA467zq1sBk/asCi/8wHKFp/
	 8VaGvZCAJjqmA+vyKm4TP6TawTwqPRSNDPShN96Cy0OtuwbK2WSvhz8+DpulZlDHKiZWT
	 RFGiTElxO/dcIhCSC+Kz6hdCxDzQA6OqH7znloo8rmI4C7+7h7+l0LUJScPq5ede1xFGM
	 nu3jHGCYQhY0DQgXSAPq1XMWJHlwDEigb5oOY1UYNSXwdL1C2y19NA1GZ5WBMG+Ve4+tO
	 8+eJvYj0e1SGl3mXDnczTZ3qRpd/Ah0F2CLqUDHHyZFqrqlC0LnDce/i9crUySwDejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E1a8p6GO6kH8kuIaTMsiY2GEtk4FUsX0kKtSSJsboz8=;
	b=SCMtDowsj3/VmLPuVaIPemfrRzY3fJYMbn2yz5wQiN1adqWM1nj3MCYkP0SLGF019yHH
	 1JYnvPUJbO4LCogllsxbWJuVyw1BRlIajyzNzcvSLHfRFmv4gx+zpejNe7sLYHD7beNSa
	 xTYzt1apsQ1kkJkEFCESFQFzCZAlBO7V0NTcwdVhXiD8zBvXyfY/0wADw0WhDRT/pQ/hz
	 2KzIXIykTv0J2vXf5eriGNVshkAYgEZOuWxYDHsLm82k//xQ+AgMCoXzVWLURglcsH+lS
	 /coCE9iSV++mjIxdxEFVZ3i2+PeRNUXBg6QFivPXjS18EUNaPu9/OJRi5DVYdPW2elg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6NfFNbd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546CC606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 12:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6NfFNbd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A4571F00936;
	Thu, 10 Dec 2026 12:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905952;
	bh=E1a8p6GO6kH8kuIaTMsiY2GEtk4FUsX0kKtSSJsboz8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i6NfFNbd1FMu4IrQw/8QeHIJQ5U++eKv12ckVJQMkUuuM+OSAdGwTv68Tk7ZpsWu5
	 hzb5H7uFNyUDSQahV2duXxFLBjEINkmAqKbtG/V22pEdoPSBwDOh2qJMTikjogSjcj
	 uMXUFdGIKc1CQGX5ZUqxHUPxiX/8ShjbGIUN1d3vGUoM0Ys9qAJDy4KONdTUdBhY0g
	 pRJoZJENNXyMXmsDLBx/pvwKgLYtDHJqOpMEbC1B0uadI2EzLaD2s0ABw4jeiMndsD
	 1O5J7XD+XUWgbw6Oi9RED4jJOXfbxa4AfqGcy+Jxx4LJGH87XdKvXH5t7fD2GSQ8gR
	 Ks9zcqLVVVDFA==
Message-ID: <sashiko-outbox-261047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ASoC: tlv320aic32x4: Add MAL/MAR analog bypass
 mixer controls and DAPM routes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210-tlv320aic32x4-fixes-v1-3-da719255f913@rambler.ru>
References: <20261210-tlv320aic32x4-fixes-v1-0-da719255f913@rambler.ru>
 <20261210-tlv320aic32x4-fixes-v1-3-da719255f913@rambler.ru>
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
Date: Thu, 10 Dec 2026 12:32:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: tlv320aic32x4: MAL/MAR Power routes hardcoded to IN1
  instead of MicPGA
- [Medium] ASoC: tlv320aic32x4: new volume kcontrols use lowercase
  volume suffix
- [Low] ASoC: tlv320aic32x4: undisclosed cross-channel DAC mixer
  switches and routes
--

commit 4e64f1f2dddaef44368d12944dbd158036d1b1c0
Author: Alex A. Mihaylov <minimumlaw@rambler.ru>

ASoC: tlv320aic32x4: Add MAL/MAR analog bypass mixer controls and DAPM rout=
es

This commit adds register definitions, volume controls, output mixer
switches, and DAPM widgets and routes for the MAL/MAR analog bypass
amplifiers and IN1-to-HP attenuation on tlv320aic32x4 codecs.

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
Should "IN1 to HP volume" and "MIXAMP volume" use a capitalized "Volume"
suffix?

Documentation/sound/designs/control-names.rst specifies "Volume", and
both soc_info_volsw() and userspace ALSA simple mixer parsers match
" Volume" case-sensitively.  These controls will not be recognized as
volume sliders, and renaming them after merge would break userspace ABI.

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
Are these two cross-channel DAC switches (and their matching routes in
aic32x4_dapm_routes[]) meant to be part of this patch?

AIC32X4_HPRROUTE bit 4 routes the negative Left DAC terminal to HPR and
AIC32X4_LOLROUTE bit 4 routes the negative Right DAC terminal to LOL,
which is unrelated to MAL/MAR bypass and absent from the commit message.

If intended, these new userspace controls should be split into a
separate patch or documented in the commit message, with names that
reflect the inverted polarity.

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
Should MAL Power and MAR Power be fed from the Left and Right input
mixer resistor muxes instead of directly from IN1_L and IN1_R?

In hardware, MAL and MAR are fed from the Left and Right MicPGA outputs,
which combine the existing Left/Right Mixer resistor muxes (currently
routed only to Left ADC and Right ADC).

On boards wiring a microphone and Mic Bias to IN3_L (such as
imx8mp-tqma8mpql-mba8mp-ras314.dts and k3-am625-tqma62xx-mba62xx.dts),
hardcoding IN1_L/IN1_R leaves no DAPM path from Mic Bias to MAL Power,
so Mic Bias stays off during analog bypass.

When IN1_L/IN1_R are unconnected on a fully_routed card or wired to a
disabled Line In widget, dapm_update_widget_flags() does not treat them
as active sources and MAL/MAR Power fail to power up for IN2/IN3 bypass.

Conversely, when IN1_L/IN1_R are active, enabling a MAL or MAR switch
powers MAL/MAR Power and the output driver even with all input muxes
Off.  Routing the Left and Right input mixer muxes into MAL/MAR Power
(directly or via shared MicPGA widgets) would match the hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-tlv320aic3=
2x4-fixes-v1-0-da719255f913@rambler.ru?part=3D3
