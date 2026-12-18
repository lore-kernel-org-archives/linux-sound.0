Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612548;
	b=0BZ2gDXWKJUOEX3tGeGLk1nYtRxRtQNBtZyLX6ddzJGlzVDwhRjtcTRadd/b4JSdniVe
	 nofh+q2opQbSqijDF+lbGck/JOimb4gUoz++wNHzV4bVuwT6CmsM3WTium7eZe5MeNgcY
	 9PO+VhJa9lQkw3hbx79W/ZxJX4BeHOI3uh08TKpuve7M0IyF+fZWj3HueeflWIx/iDCHO
	 OoIoc4cP+rLFgkFpbWThav60a1JtYhSyS8Qr2vp7kJb3nPpY2TlpKoYlVSNdgeghXIEYA
	 0tpF00XcRAoM1VyQP4EmRzpR0+CSQsgV2xJEmIMb52R8YsSAwetIKz4bMLE21hC69PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612548;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KGlvh8JpBGDJRdiuLXWY+X726X8OKj1c/zP8dUc3WcI=;
	b=nVUZfy2Pone7BkPp14GkjG1g3wHKP+0rCcC+C8qsXU4jz3Cg7jDbDpjddBNVOCxIUrs0
	 LIoCdKFgp6BhnRx/sNKRHr9kP0xv/LuAr3AcmZDEF1xuiQzfu5FyvS+ix15kYJkm0Q4ut
	 /tQAUdizCC0nlfIaeTykFAgEQGA/DmDT+Y07Trk4SjggmhTPDMsrLgmQ5LIdsMLrVp+cd
	 /bizw6a0Gecrtk1fgwaKBnLHyjukcKgU/b3wGNngjpuTMtZcK8Zo9srREx1TprmpWxUrE
	 8+hLXwBIe8Z82mgZNXbfsXFi/YcYz+jwUQBqj8Q4o4yT+wknhh7jG9N68Uu3ghIujoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWh9u5bj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E676606A683;
	Fri, 18 Dec 2026 16:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWh9u5bj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61A31F000DE;
	Fri, 18 Dec 2026 16:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612548;
	bh=KGlvh8JpBGDJRdiuLXWY+X726X8OKj1c/zP8dUc3WcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oWh9u5bjYBCk5zTPqXqMSkIpdg7BjdyZYEYZROEc06vhBS0S5NSlQBTqbfQ5auStW
	 HjXv1w3nE0rIC3epz2kgvZbJGJ4yGPMaqg6A3PiWZY8J88EqnlD8DZONoKhYG1O5nL
	 GByx9eViPiDhFMvVZFeY2/kqx7ju2WKI3qKCi1MDA6AaKAfHHigncQAbB7AItTgRVB
	 Rzw+g3PIIiP0TvDZsgbXNZqnv8eDP/mFgg5p3tA/L2teZZjP7eDlLpHIdRCToxi3aI
	 RsbbzSw4WgjMpLco8lQrUY+VCwAepUnIxLaY1JOgNyXyMdmL9raqe9+R33mBblkYAu
	 vD2/9Xdca8Knw==
Message-ID: <sashiko-outbox-278203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ASoC: tegra: machine: Add the SHIELD Portable
 RT5640 card
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-tegra-rt5640-amps-v1-3-8c1d66b818e2@gmail.com>
References: <20261218-tegra-rt5640-amps-v1-0-8c1d66b818e2@gmail.com>
 <20261218-tegra-rt5640-amps-v1-3-8c1d66b818e2@gmail.com>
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
Date: Fri, 18 Dec 2026 16:49:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: tegra: SND_SOC_TEGRA_RT5640 does not imply
  SND_SOC_TFA989X
- [Low] ASoC: tegra: duplicate RT5640 card instead of dynamic DT codec
  resolution
--

commit 8191d7d98e6640a210319311f3371de23f5df425
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

ASoC: tegra: machine: Add the SHIELD Portable RT5640 card

This commit adds a Tegra ASoC card definition and OF match entry for the
NVIDIA SHIELD Portable, placing two TFA989x amplifiers on the RT5640 DAI
link.

> diff --git a/sound/soc/tegra/tegra_asoc_machine.c b/sound/soc/tegra/tegra=
_asoc_machine.c
> index b73a6fbee70b9..8db63bcacddbd 100644
> --- a/sound/soc/tegra/tegra_asoc_machine.c
> +++ b/sound/soc/tegra/tegra_asoc_machine.c
> @@ -904,6 +904,39 @@ static const struct tegra_asoc_data tegra_rt5640_dat=
a =3D {
>  	.add_hp_jack =3D true,
>  };
> =20
> +SND_SOC_DAILINK_DEFS(rt5640_tfa989x,
> +	DAILINK_COMP_ARRAY(COMP_EMPTY()),
> +	DAILINK_COMP_ARRAY(COMP_CODEC(NULL, "rt5640-aif1"),
> +			   COMP_CODEC(NULL, "tfa989x-hifi"),
> +			   COMP_CODEC(NULL, "tfa989x-hifi")),
> +	DAILINK_COMP_ARRAY(COMP_EMPTY()));

[Severity: Medium]
Should SND_SOC_TEGRA_RT5640 in sound/soc/tegra/Kconfig imply
SND_SOC_TFA989X?

The new rt5640_tfa989x link requires two tfa989x-hifi codec components,
but SND_SOC_TEGRA_RT5640 only selects SND_SOC_TEGRA_MACHINE_DRV and
SND_SOC_RT5640.  Default Tegra configs such as tegra_defconfig enable
CONFIG_SND_SOC_TEGRA_RT5640 without CONFIG_SND_SOC_TFA989X.

Without SND_SOC_TFA989X enabled, soc_dai_link_sanity_check() returns
-EPROBE_DEFER indefinitely on SHIELD Portable, preventing the entire
sound card (including RT5640 headphones) from binding.  SND_SOC_TFA989X
only depends on I2C, which SND_SOC_TEGRA_RT5640 already depends on.

[ ... ]

> @@ -1216,6 +1249,7 @@ static const struct of_device_id tegra_machine_of_m=
atch[] =3D {
>  	{ .compatible =3D "nvidia,tegra-audio-max98090", .data =3D &tegra_max98=
090_data },
>  	{ .compatible =3D "nvidia,tegra-audio-rt5631", .data =3D &tegra_rt5631_=
data },
>  	{ .compatible =3D "nvidia,tegra-audio-rt5640", .data =3D &tegra_rt5640_=
data },
> +	{ .compatible =3D "nvidia,tegra-audio-rt5640-roth", .data =3D &tegra_rt=
5640_tfa989x_data },

[Severity: Low]
Can tegra_asoc_machine_probe() resolve secondary codecs dynamically from
nvidia,audio-codec instead of adding a board-specific compatible and
duplicating the RT5640 card definitions?

Because tegra_asoc_machine_probe() loops over static
card->dai_link->num_codecs, every board with I2S speaker amplifiers
needs its own compatible and duplicated card structs, and generic
compatibles silently ignore extra nvidia,audio-codec phandles.

Counting the nvidia,audio-codec phandles in tegra_asoc_machine_probe(),
allocating codecs[] when there is more than one, and resolving entries
past index 0 with snd_soc_get_dlc() would avoid both the board-specific
compatible and the duplicated definitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-tegra-rt56=
40-amps-v1-0-8c1d66b818e2@gmail.com?part=3D3
