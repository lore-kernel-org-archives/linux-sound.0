Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333248;
	b=g8B8lqiie3vTH8bvWEosBZr8326NQBJyTurluvEjMpUcE8GyFMoERlWXyDwQCyAQPpl2
	 6AFWija8klDIIdBZ6PBggjvedF96ovuU0xnztgCJVk9jujt3hm6Lg4Vtyj2L7N2AlRbUx
	 Rde7erEJBUrqhxAO74i0cbEpu/TIf7UoDgR+BNI1TGRRt7xFRXaNB33x7OYsMsqxPLPGf
	 w2hXv1PfdApo9Vg+DS9YjeHT1qYnNgc8et0UrTc1aS+xnr8YDSBQZ9nBjvYzHDLEvb20k
	 bZanpArC7v1CDEvWYjRcs1zcYjgzahZZs1JeVhB4DCyZoQTU5VX8J+iotWgTeS/SlQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bmay/XdDmqIsSBBmKEokwlE7okhFSM38rARueFhDmhk=;
	b=1SXvNze9SEtDoF3yCFR+7OBHp967AEABXdo7I6DM0gMHeyRojlptGbeLfoBviGoCGKqd
	 K+aAtZJyA8Vg8sRydevU9rZMUs3I5kROoHtQgg11K6gpzG9xpDFJSShe6v+b0B3nsu6TA
	 JTZRo/uT3Pi3bkvhlUS11vdK5gF9etB1UFpRpBt9b8+PuxwIzYEZBY4zuxuElc9qPGK6J
	 L+L1RD8wMjAMGgcmblr6L+L1YPRymFLGkXNXi4sBSxBCN0aZQRTKYVp45LhuZb8h8LW65
	 5z+G293rjb0qvSNmkxiSNeIhjgQ3914OXlypngGDQvKrBB6e5nwGk8oJoh/W7Ojd8EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pwh+86P6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4306D606A31F;
	Tue, 15 Dec 2026 11:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pwh+86P6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904461F00936;
	Tue, 15 Dec 2026 11:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333247;
	bh=bmay/XdDmqIsSBBmKEokwlE7okhFSM38rARueFhDmhk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pwh+86P6bfE8f3RAoW/1nQwapcGzg8sLN0AlXPBOqKYTuYG0REZ0fEkjl8Q3ohLVS
	 J8ys6A4jNv/JFzIe7F3yceL4b36NPNox9CFaUuLMgus4hTECVxGIq9AsozeL7y3L6d
	 PyHWDMr7GH7uIwL2i6+ig3PjqZ0Zn7BTgdZxz5cVdFOX08aGlNpTVR2Qdj991cb+uE
	 iOqwi6EvDr8pF4mWBio+OBxTAIICk6bXiW4pYJ0OHrl2OdqS5OS4uOYxeL4azqSnL8
	 A43dLuv7KSYxny0ipQj4Ol/X4eMLw8ZDond+FbwZr+H++ul08JrW+FsSaG+YV1KzxU
	 dgmRcnSf5QtEA==
Message-ID: <sashiko-outbox-270466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Laurentiu Mihalcea" <laurentiumihalcea111@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215105811.704-3-laurentiumihalcea111@gmail.com>
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
 <20261215105811.704-3-laurentiumihalcea111@gmail.com>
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
Date: Tue, 15 Dec 2026 11:14:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: wm8962: wm8962_runtime_resume() clears cached
  WM8962_OSC_ENA
- [Medium] ASoC: wm8962: wm8962_set_fll() never clears WM8962_OSC_ENA
--

commit 52cebdfe497b4afa8a4bd05c03df65ba7cc925ea
Author: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk

This commit adds a board-specific platform data entry and compatible string
("fsl,imx95-navq-wm8962") so the MR-NAVQ95 board selects WM8962_FLL_OSC as
the WM8962 PLL source for its external XTAL.

> diff --git a/sound/soc/fsl/fsl-asoc-card.c b/sound/soc/fsl/fsl-asoc-card.c
> index c21bd0da145a2..e0153dbc0b17d 100644
> --- a/sound/soc/fsl/fsl-asoc-card.c
> +++ b/sound/soc/fsl/fsl-asoc-card.c
> @@ -744,6 +744,22 @@ static const struct fsl_asoc_card_pdata fsl_asoc_wm8=
962_pdata =3D {
>  	.num_dapm_routes     =3D ARRAY_SIZE(audio_map),
>  };
> =20
> +/*
> + * MR-NAVQ95 quirk: codec uses external XTAL for clock generation.
> + * Otherwise, same configuration as the generic "fsl,imx-audio-wm8962".
> + */
> +static const struct fsl_asoc_card_pdata fsl_asoc_navq95_wm8962_pdata =3D=
 {
> +	.codec_dai_name      =3D "wm8962",
> +	.dai_fmt             =3D DAI_FMT_BASE | SND_SOC_DAIFMT_CBP_CFP,
> +	.codec_mclk_id       =3D WM8962_SYSCLK_MCLK,
> +	.has_pll             =3D true,
> +	.codec_fll_id        =3D WM8962_SYSCLK_FLL,
> +	.codec_pll_id        =3D WM8962_FLL_OSC,

[Severity: High]
Does system suspend/resume break audio when WM8962_FLL_OSC is used?

This is the first in-tree user of WM8962_FLL_OSC, which makes
wm8962_set_fll() set WM8962_OSC_ENA in the non-volatile WM8962_PLL2.  On
system suspend with a configured PCM stream, snd_soc_suspend() leaves the
FLL enabled, and resume runs wm8962_runtime_resume():

sound/soc/codecs/wm8962.c:wm8962_runtime_resume() {
    ...
	/* Ensure that the oscillator and PLLs are disabled */
	regmap_update_bits(wm8962->regmap, WM8962_PLL2,
			   WM8962_OSC_ENA | WM8962_PLL2_ENA | WM8962_PLL3_ENA,
			   0);

	ret =3D regcache_sync(wm8962->regmap);
    ...
}

Because WM8962_PLL2 is cached without regcache_cache_bypass(), that update
clears WM8962_OSC_ENA in the regcache before regcache_sync() runs.  The FLL
is restored enabled with the oscillator as its reference while the
oscillator stays off, breaking DAI clocks until hw_free() or close().

Even retrying hw_params() with the same parameters returns early in
wm8962_set_fll().  Bypassing the regcache around that WM8962_PLL2 write in
wm8962_runtime_resume() would preserve WM8962_OSC_ENA across resume.

[Severity: Medium]
Does wm8962_set_fll() leave WM8962_OSC_ENA enabled after the FLL is stopped?

When fsl_asoc_card_hw_params() enables the FLL with WM8962_FLL_OSC,
wm8962_set_fll() sets WM8962_OSC_ENA in WM8962_PLL2.  When
fsl_asoc_card_hw_free() disables the FLL (Fout =3D=3D 0) or FLL lock times =
out,
wm8962_set_fll() clears WM8962_FLL_ENA but never clears WM8962_OSC_ENA.

As a result, the external crystal oscillator keeps drawing power while the
codec stays active after hw_free(), such as during DAPM pmdown_time or when
CONFIG_PM is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215105811.704-=
1-laurentiumihalcea111@gmail.com?part=3D2
