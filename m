Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430797;
	b=W6GX36Gzd/I+NW9JPzYCwgjevZYGcrg1NFTj2hB0vV+5V+Un2IuVwSohVn2vFaLcUfff
	 3dtX9ubQGlarqFG3aH/QTYyGWOMLZDeh8JinFOElgsSyPWOYzoxWfhlhoIIouc/qr/07b
	 E9NXPuwKPkY3lo+fdNcShMyfj6cLiXwVsX1JKcX6DBg1+vUg2G0Pkfadgqq18R5VDI9/0
	 pkgY5wGuHZ/OcyA2bmYS2AAEKkqQU3CgIpOa7TRUkfLLWZU+JMMIW/cCjKyuVsoMvyWK0
	 mGRdRkPWqkrcHYIBc3ApXmHwORReAAmPyU0na5g9+lZkWJJtyGlXO081VbEvqM+HJtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v3tGyJwSU5r4R4RMYcF6rpjIToUed8jWxHWyr8/nrLY=;
	b=PhzOQ4626s1fszQmWEUq6TQjpf2KAVT+HtQzWpixSuX5+AyBUxKhGmbXAMACm7wIGEaY
	 4arRM+5tq+BQIN922Z3yqEUfXbCLbrBVI2AWpLFB5ITqoc0uDSe0fg0KeXrr43IHmGqKX
	 RGfjbGGVAttNTgS686Yf9etEIul3K9c2ZGi/YJNeWvMXDPZaTurxv36u5NJt6gZ/jJZWg
	 HjxDUQzQex2ftSJSxa5Sj8tGPTJopgbfHor76J40a3FuTsukIsRiqlLIebBuDIRYeGFoO
	 3YdE8puv0FO8QQdL49zXb31eYTLVGgQYmaJhxXFo0c2kKsO1aUWhuT/78coEYW/8S9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyLPYoEe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD9F606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyLPYoEe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C9F51F00936;
	Wed, 16 Dec 2026 14:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430797;
	bh=v3tGyJwSU5r4R4RMYcF6rpjIToUed8jWxHWyr8/nrLY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LyLPYoEez36aSjMBzmadDxMW2KF3vI4ihmlD5XPbpwB8C94Pc5DJOkxWmgIctNt0O
	 3UoM9dqS0LDWSKhcoQjntVj88FfC3cQDHDYScZJO0Eh8mqWTDHUu1HQOw2gOWTd/Re
	 KSLxzD63V58D7IXW/ddHxT9gnQ7ENqSeorY/2U8OtECR90daxHyRgVl/fQogfXe3kD
	 D5usWmJmwy5+zEARreXNq8nA7NQMMwRGqIGJEjzUE9TP5X3GeHeLuwtfJboKW/TQOh
	 yPr/EwSKeBmH66/7xpcwgjGQIh83NIGFBSqez4SAJKNA2e5t0yCs0WqFngRo06w0de
	 5mM5Vc6S8IY+w==
Message-ID: <sashiko-outbox-273199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 10/22] ALSA: mixer_audient: Allow arbitrary boolean
 control values
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216140510.908450-11-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
 <20261216140510.908450-11-mrwillporter@gmail.com>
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
Date: Wed, 16 Dec 2026 14:19:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: mixer_audient: snd_ctl_audient_boolean_get() mutes
  non-hw channels
--

commit ca914ed890afb47f1489b40e709f377b31e781db
Author: Christian Ruppert <arc@gmx.li>

ALSA: mixer_audient: Allow arbitrary boolean control values

This commit replaces the boolean invert flag in struct snd_audient_ctrl_type
with arbitrary physical min and max integer values representing false and
true.

> diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
> index 57d856d252716..4b20db9a82e24 100644
> --- a/sound/usb/mixer_audient.c
> +++ b/sound/usb/mixer_audient.c

[ ... ]

> @@ -359,16 +355,12 @@ static int snd_ctl_audient_boolean_get(struct snd_k=
control *kctl,
>  		if (ret < 0)
>  			return ret;
> =20
> -		ctl_val->value.integer.value[i] =3D buf ? 1 : 0;
> -
> -		if (ctype->invert)
> -			ctl_val->value.integer.value[i] ^=3D 0x1;
> +		ctl_val->value.integer.value[i] =3D (buf =3D=3D ctype->min.integer)
> +						  ? false : true;
>  	}
> =20
>  	for (; i < nchan; i++)
> -		ctl_val->value.integer.value[i] =3D ctype->invert
> -							? ctype->max.integer
> -							: ctype->min.integer;
> +		ctl_val->value.integer.value[i] =3D 0;

[Severity: Medium]
Does this break non-hardware channels on inverted mute controls like Mic
Playback Switch on the Audient EVO4?

In snd_audient_evo4_controls[], Mic Playback Switch uses
SND_AUDIENT_TYPE_MUTE with channels =3D 4 and hwchannels =3D 2.  Previously,
channels 2 and 3 reported 1 (unmuted); hardcoding 0 leaves them stuck
reporting muted because snd_ctl_audient_boolean_set() only writes hwchan.

Mapping a default physical value of 0 through the same conversion
((0 =3D=3D ctype->min.integer) ? false : true), or storing an explicit defa=
ult
in struct snd_audient_ctrl_type, would preserve the existing EVO4 behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216140510.9084=
50-1-mrwillporter@gmail.com?part=3D10
