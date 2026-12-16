Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431723;
	b=kdOQilRvxXZ25ikNEkCfz1gDiKdT2IRuN6OvP5bwBszRXuPgp6SWv1j6DSqFz+gvKaTC
	 sq9oJchqWwOcVIarAih6EsyHGYfHVvYcQPX/geZ9chaRdZqYQdEeNmRgRcuFwnMeypzSA
	 /DfNTaTZ2V9wfYiAYxR1Sq6/nrlMN4vDobRoVY76S8STZWBl6wzd5Wblz4Xwh608pa8g9
	 YnjDj7IJsJ/XIOMKyZJ7cQPGo1bjhJjZBVa6fTNBJnfvbZrah71u3HO28H5lCS/yq8/6s
	 JQWLJCZ63vFhhuBwqA6Nnn/eM8LyVHsNAAFQZI6zDLidsFQz2850pKhgbptPu29iXBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NBsnxXDHPpFEzmbAOqt4I/0mv+AM8U3bPxxilp0Ru0Q=;
	b=G0K1wcCDM3m1elP96gzq/QKPg03R0P8zDkuLk1Do2inC+0HoGNb3KZ6KYAJRYK5v5EmN
	 5EKF73Edxfr89WvA32MECyC0LTjJUknqtkjTzD2IbQWJT38ffLNh+lt+zeK61ozqTJtwg
	 A/dcHg287hB/hTGMTw4xLgTsijZNAWJE57vYt1ae1bOouBLoU5P1HeyRM/GsnEdb/5sip
	 o6GvwNNikpUEc9ACnEPA2s59XwxPB2bLpMMZFslyT8wbql+de+MVV23w6fqpNfZYZJvZ2
	 NgsCYtRZpdi6oWFbKJzUkSvpfeI/2whDYpeOShJlQaiitO4pQCZjUGSpDK2LBs5Lr1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCfMcTOq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063FC606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCfMcTOq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905FB1F00936;
	Wed, 16 Dec 2026 14:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431722;
	bh=NBsnxXDHPpFEzmbAOqt4I/0mv+AM8U3bPxxilp0Ru0Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PCfMcTOqyAM5HFhypGwpEyV3vRostpsjSQJDoRVRAndtMoBNw5hYEoUfmik3uo7sa
	 dtNBE6JaVDt8qDk3RKbI8AmqSBjtuWQbHGCDn0bRGXkZ/VSRANt7JQYyyrBzdE1nQ8
	 ZB7j+MCROj6TEcP4jXk3caA+HBtyHa+VEjHf17dzyP3DhaMyc3LsEAnTlbxGCHjNGP
	 CCgPwOZ2vhq2uhZj6m5KEii/zvfJOxsTKJBOV/pAz2K4miivjia9sXWuoBQ/spzyfH
	 TK9Dwpp5jpJowd3kiwS6kNhWt8bFzbQ94sHlFK6gBN3QfiKnM2jR9sUXYu44WxDXak
	 LMGv4iutQeyVw==
Message-ID: <sashiko-outbox-273230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 21/22] ALSA: mixer_audient: Replace the Audient iD14
 MkI FU 12 control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216140510.908450-22-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
 <20261216140510.908450-22-mrwillporter@gmail.com>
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
Date: Wed, 16 Dec 2026 14:35:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: usb-audio: non-volatile FU 12 control discards Main L/R
  writes
--

commit cafe744dcb2adcb8fcdd11c1ebc00b8595359d1a
Author: Will Porter <mrwillporter@gmail.com>

ALSA: mixer_audient: Replace the Audient iD14 MkI FU 12 control

This commit replaces the generic feature unit 12 control on the Audient
iD14 MkI with a custom cached "Monitor Mix Playback Volume" control that
avoids GET CUR reads and holds Main L/R at 0 dB while exposing 0..127 on
all four channels.

> diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
> index ce123a2bfa004..de076f3833b17 100644
> --- a/sound/usb/mixer_audient.c
> +++ b/sound/usb/mixer_audient.c

[ ... ]

> @@ -858,6 +936,14 @@ static int snd_ctl_audient_set(struct snd_kcontrol *=
kctl,
>  		case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
>  			val =3D e->values[v->enumerated.item[i]];
>  			break;
> +		case SNDRV_AUDIENT_CTL_ELEM_TYPE_ID14_FU12:
> +			if (i < ID14_FU12_MAIN_CHANNELS) {
> +				val =3D ctype->max.integer;
> +			} else {
> +				val =3D snd_audient_fu12_from_ctl(ctype,
> +							v->integer.value[i]);
> +			}
> +			break;
>  		default:
>  			return -EINVAL;
>  		}

[Severity: Medium]
Should Monitor Mix Playback Volume silently discard writes of 0..126 to
Main L/R while remaining a non-volatile read-write control?

SND_AUDIENT_CTYPE_FLAGS_CACHE causes snd_audient_add_ctrl() to omit
SNDRV_CTL_ELEM_ACCESS_VOLATILE and SNDRV_CTL_ELEM_ACCESS_SKIP_CHECK, while
snd_ctl_audient_info() advertises 0..127 on all four channels.  Writing
0..126 to channel 0 or 1 keeps the value at 127 and returns 0 unchanged.

As a result, tools/testing/selftests/alsa/mixer-test fails in
write_and_verify() on every write of 0..126 to Main L/R, and
CONFIG_SND_CTL_DEBUG flags a mismatch in snd_ctl_put_verify() because
kctl->put() returns 0 while ctl_val->value still differs from 127.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216140510.9084=
50-1-mrwillporter@gmail.com?part=3D21
