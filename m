Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577035;
	b=ItCeZpDwYoGB3Nxf7imbmi+zDTMAE090r7LXIk8HSz3Dzqrhlp1Q4h/ciYpKHstijTej
	 zo0J2cKd0gQKvHx2YGkJgIdrVm6/2aMW1rfvAtDT7sJEi0bOmQe0PuAuseZ03mNSXXEpF
	 BbC+Vq8qHjUgoZedE/eNz4hOMawfRnP5BYPbcB+Fqbv+zFlP8RdL2yv1UIdqIdxwW9/vh
	 OMO7ikFik1MLkDs6kQNz8UpC7Mc/CumALZYjFd1JpKTBrq+2ZirXf92wlpX1x4hC4OyBX
	 zgShX1WgbwyEVFQMcUel5vXOnx7HISm0oFgF/GaEfBnxBz3G2CGbB9cxw2/nS/oOYKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577035;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YOuCZai4N/+iIHMOK50NqecixlkL7LsouFp93mX722o=;
	b=A/83OaypHCcgH7R2XpErJy0RQaIqdY063Xs4JMOAAwg5vLAGU2dR7gSVTcmIllOLvmt8
	 H9kjtDY6dKqcY3Adn0FgTu9phFVzEEbH02j8RFm9I1BXUnkVShgldGzeRmD/NdpiiRoeQ
	 dQCBLgrjRbQypjNDymDDf2yqx3PiqDbJ5Qnjeoj99OY/cJW24IfqruujQK6ofGidK2vF/
	 VkVGQ1eSk9RcRQdd8Mbvp8YvVjfuyCjUEM66rJNSfC/gKJa/qJWo6yE4oqSGMF7LYX+j2
	 3Sx8D6eQxMm+pQDvgsmWMIs2lyxZ5HCVT6C1k/CzC53TJkw7s90brqDviGw3XvyPiMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrST8Xox;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E73606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrST8Xox
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B66E01F0092B;
	Sun,  6 Dec 2026 17:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796577034;
	bh=YOuCZai4N/+iIHMOK50NqecixlkL7LsouFp93mX722o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GrST8Xoxt2rTRo75U12y4xhtYWuJTxNXzA4biN4PA/ewvvNmhBDGKoJfcF2GGUeIv
	 Y7ZGrrIQmO1oht/Ws9ws409BOYZ4AHWP+/hDNMDvEGUaqfNOtAocWKSkPY1iONhz7O
	 xcc4HVxkbLolFMhgCICtthAP7tpNn1G2YUAXHMZaeWj/r+qOhDNJXUzFWMxdHBjE3V
	 4Css7Dwky3s6FQ2fqGYbK9Px9pdklPopHFqNvQPXVLchJKpvjm6Ej8LC4f+3VDGy6A
	 /ObhLjqZCUOGO74/XqdwotVI0fJDivr0lGob2B9fzTvrktgXp56Kg2W1a5BOZAvvFV
	 /C8iKKf3hiHpQ==
Message-ID: <sashiko-outbox-252608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/21] ALSA: mixer_audient: Allow arbitrary boolean
 control values
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261206164605.3509988-11-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
 <20261206164605.3509988-11-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:10:34 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: mixer_audient: snd_ctl_audient_boolean_get() flips
  non-hw mute channels
--

commit e396510c6184077858601c87db9cb5dfc59db87e
Author: Christian Ruppert <arc@gmx.li>

ALSA: mixer_audient: Allow arbitrary boolean control values

This commit replaces the boolean invert flag in struct snd_audient_ctrl_type
with min.integer and max.integer holding the physical false and true values,
and updates the boolean get, set, and info callbacks accordingly.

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
> =20
>  	return 0;
>  }

[Severity: Medium]
Does this flip the non-hardware channels of Mic Playback Switch from unmuted
to muted?

In snd_audient_evo4_controls[], Mic Playback Switch uses SND_AUDIENT_TYPE_M=
UTE
with channels =3D 4 and hwchannels =3D 2.  Before this change, invert was t=
rue so
channels 2 and 3 returned 1 (unmuted); hardcoding 0 makes them stay muted
since snd_ctl_audient_boolean_set() only writes up to hwchan.

Mapping a default physical value of 0 through the same check
((0 =3D=3D ctype->min.integer) ? false : true) would preserve the previous
behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206164605.3509=
988-1-mrwillporter@gmail.com?part=3D10
