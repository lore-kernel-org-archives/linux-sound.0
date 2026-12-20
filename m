Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794618;
	b=Olc8zGmKyWnEkB4WJqTujACrndjkeJdT7pscSNrQ+Zxe2FCm9KDoEKQKrXqbcwq0agzj
	 5eD9KRDl5WN0B6L7GkA6goiZylx15IsbXVURfQF7Q02xCkJLbz7W8+RJ5LvZBO5vhwY/A
	 YVcp87qgA8QFVq1wT0m4yePykSdwCFLFrFGEU76M9FI614RkqdpiuI0S/3fGjNA7TijQD
	 XmtCLSOZrl82wr9Gfhz0D0TyNehFkxo6RmdaIMmqGp2dcoTbupt3zUCkQz2uY7aI7whn1
	 PtbKH8PXX51cFwnooyRXt4ECqRLUHKr33O0oJkgaAfyrZGzWwKB3y3p8GKXwIJY7BPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uIu2YFSttf0j2OfK0STprG6+eZYojHc6VOvHhqZKNW8=;
	b=UkKOZmD+eayBeCQbUkSxuxyGjULAe3VuObEBUJcAyR5hi3F+ZkGE23k4K+qtgcKnZzRg
	 X4XpZEvl0sVFktd8oSBMhx77YEbON5utfLBXd3uRRgVf3uajMn/KlmS58AZIt6lu5cgYd
	 iV8bjpBlWqX4mbChI/1RjnSjBiTgHK0oNlSSnxq0tEzuUwWxPf9VQQqJQKyqPEt1ahooU
	 fqaCTQhIKNRA/1UyU6o+3zBJEnYzg9d0ncqjDmVSk3e+tm94F0lEHYwp3P9ht90FN2E+x
	 isPg9AftZB3DPkY+THWTeG3SQPfAzQFDQKwgOh481ptOrRmZ6Bl8YlhpYAcgDtq9q9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9PvHZ2g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86838606A31A
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 19:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9PvHZ2g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F19C21F000D9;
	Sun, 20 Dec 2026 19:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794618;
	bh=uIu2YFSttf0j2OfK0STprG6+eZYojHc6VOvHhqZKNW8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=B9PvHZ2gu8W/b6G2F5qdi9BsAytH/Rhiq1159Kyqf7KDEXMs46fcDPO1jL6QCP1ox
	 wTsq5UgtUzR9DNTfrjMApyIARpNyYkkGfUxMs4xsBTR+uZI3uy2EMrSDZ2S78VZmJB
	 KnInHqw/0vRQONHiE0V3l0sSuvkKc9hldofER9OoVpqPKgSIwSsWE1d4FKhm8eGSP6
	 rJ2BawA8Kx0Yyd3z2EzDnhsTH0vXKF60QLuq6yEC1mSglST8+ncZLS6lmn9EoN4rWj
	 mtg2YD4KgXmfQRR0mXwTuf+4L8gJm/SlaSDwdXYjAbxRu0JRcKUwoauTMYWdGkVzDM
	 r/s4kmtVSvOLA==
Message-ID: <sashiko-outbox-280641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: codecs: lpass-rx-macro: apply compander switch to
 live path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roman Stingler" <roman.stingler@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261220191437.165424-1-roman.stingler@gmail.com>
References: <20261220191437.165424-1-roman.stingler@gmail.com>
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
Date: Sun, 20 Dec 2026 19:23:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: lpass-rx-macro: missing boolean range check in
  rx_macro_set_compander()
--

commit 2a673fce3e450c97fc2ed7b4870179a14a45618e
Author: Roman Stingler <roman.stingler@gmail.com>

ASoC: codecs: lpass-rx-macro: apply compander switch to live path

This commit updates rx_macro_set_compander() so toggling RX_COMP1 or
RX_COMP2 Switch immediately programs the hardware compander when the path
is already powered, instead of waiting for the next DAPM power cycle.

> diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-r=
x-macro.c
> index ded0cb1c2dfba..4b397221b40df 100644
> --- a/sound/soc/codecs/lpass-rx-macro.c
> +++ b/sound/soc/codecs/lpass-rx-macro.c

[ ... ]

> @@ -2508,14 +2513,39 @@ static int rx_macro_get_compander(struct snd_kcon=
trol *kcontrol,
>  }
> =20
>  static int rx_macro_set_compander(struct snd_kcontrol *kcontrol,
> -			       struct snd_ctl_elem_value *ucontrol)
> +				  struct snd_ctl_elem_value *ucontrol)
>  {
>  	struct snd_soc_component *component =3D snd_kcontrol_chip(kcontrol);
> +	struct snd_soc_dapm_context *dapm =3D snd_soc_component_to_dapm(compone=
nt);
>  	int comp =3D ((struct soc_mixer_control *)  kcontrol->private_value)->s=
hift;
>  	int value =3D ucontrol->value.integer.value[0];
>  	struct rx_macro *rx =3D snd_soc_component_get_drvdata(component);
> =20
> -	rx->comp_enabled[comp] =3D value;
> +	/* rx_macro_enable_interp_clk() maintains main_clk_users[] under the DA=
PM
> +	 * mutex, so take it to keep the live update consistent with power chan=
ges.
> +	 */
> +	snd_soc_dapm_mutex_lock(dapm);
> +
> +	if (rx->comp_enabled[comp] !=3D value) {
> +		rx->comp_enabled[comp] =3D value;
> +
> +		/* The path may already be powered: apply the change to the live
> +		 * compander instead of only recording the flag for the next
> +		 * power-up.
> +		 */
> +		if (rx->main_clk_users[comp] > 0) {
> +			if (value) {
> +				rx_macro_load_compander_coeff(component, rx, comp,
> +							      SND_SOC_DAPM_PRE_PMU);
> +				rx_macro_config_compander(component, rx, comp,
> +							  SND_SOC_DAPM_PRE_PMU);
> +			} else {
> +				rx_macro_compander_disable(component, rx, comp);
> +			}
> +		}
> +	}

[Severity: Medium]
Should rx_macro_set_compander() validate ucontrol->value.integer.value[0]
against 0..1 before truncating it to int?

CONFIG_SND_CTL_INPUT_VALIDATION defaults to n, so snd_ctl_elem_write()
passes raw userspace long values directly here.  When the compander is
active on a powered path, writing 2 bypasses rx->comp_enabled[comp] !=3D
value, reloads coefficients, and pulses soft reset without halting first.

On 64-bit platforms, a non-zero long with zero lower 32 bits (such as
1L << 32) also truncates to 0 and disables the live compander.  Rejecting
long values outside 0..1 with -EINVAL avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220191437.1654=
24-1-roman.stingler@gmail.com?part=3D1
