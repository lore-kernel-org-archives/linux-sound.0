Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138711;
	b=okjKIpAa+6OBTPO/5yOXJeTDzp+xU7E8ibI/UM4VIkQwmNGqeE009KcBbzmAbbnEYQOr
	 gAnjaTJBqPtQq2vxEq/Km75x9wmoOrIRVw5hi47Ill2eXwEdSkO/GNnIbJQF8Xrv8jbQc
	 q4IxP05hpHJyBBztuuvQWPK5NeBEfTpi93O6KND3PRZ+YeCxRS0iRlJFMQXtrrtkAObde
	 i659f3wRhre3eIcLGCkIK3IDhEHWqnw5UfdpeH+KpGIOKXDS65iRWOwxeKxVWNbpIRZ9p
	 pWw9VrGkQFvO5qMRg8LQnZyW7VrCx8rZNRPQILg+q5epX6l0KQSkpBSN5EXVyZxIQDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138711;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3271RtN1QyRGgoUQVhXuKO8DJzx0Yoz+JQWaqah+uJc=;
	b=i1jzKTqp2YUb09sXtQMfkT0yXJmAHQcoCil5d7O6R3xdZaWZVbEfZR2o+SEHqxawQQQu
	 ZHq12et4n+xIO5SYdvO0kZIdXEW7RJCVEu6Dsev5htMOjC4YQb7ARE5CApeDz4w+RqUtL
	 x6gsGDsld6C/CRdp6Sda5RIYoeOO0jL4IdGiGd3zPyaES9UcigjGigARaXv8+rIlxvyQ4
	 ZmP3puJw1qVFzpUFuQn0QZuvPO8QEmNbekutZvbjSA8c9dND9bo1lK5yelj+RW2OFVFu5
	 4qlAGXgzB2FtArMjJqw6jxEsEXbw5eztYvVA2hXIHoSBOlEsBlkOk4W0QZ7fr7xJxfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aibyxDMf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F39A606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aibyxDMf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECB751F00936;
	Sun, 13 Dec 2026 05:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797138711;
	bh=3271RtN1QyRGgoUQVhXuKO8DJzx0Yoz+JQWaqah+uJc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aibyxDMfifbhtfTeIRzBiqoyt5CePHo0R+aAxfPvjPX1Gv/qjRa3wsgE8J+p+QgZ7
	 4ehJDdUsmzKN0bkHnAdlxRaPK5H8c3mVrttez7D5AdXzG758Vo0nJV6B4YLlo3MKcB
	 irGTEMuQbs16YbNtRmlMo+NbNxlYPlJwYTbokutaN9RRJrwfFU1oIMO5rvf+A0COLZ
	 2YXXboldMC9zPpkuefvyeYJkY6G8cdppcYMO9QYZTtmFHSNALCBF0Apf9ayAE8Gnls
	 8ufIvWLKVOGrDi+hIKdet0sQhteWMj/EJ+PT4O8wNOcvZD1e/gpfLg5jdieuWkk6ej
	 FsyazmUfSsBqw==
Message-ID: <sashiko-outbox-266300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 10/22] ALSA: mixer_audient: Allow arbitrary boolean
 control values
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213050334.4145299-11-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
 <20261213050334.4145299-11-mrwillporter@gmail.com>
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
Date: Sun, 13 Dec 2026 05:11:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: mixer_audient: snd_ctl_audient_boolean_get() flips
  non-hw mute channels
--

commit 8a8a72027c6e052e22ccb1863445a37c06d50dcb
Author: Christian Ruppert <arc@gmx.li>

ALSA: mixer_audient: Allow arbitrary boolean control values

This commit replaces the boolean invert flag in snd_audient_ctrl_type with
per-control physical false/true values stored in min.integer and max.intege=
r,
and updates snd_ctl_audient_boolean_get(), snd_ctl_audient_boolean_set(), a=
nd
snd_ctl_audient_info() accordingly.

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
Does this flip the non-hardware channels of Audient EVO4's "Mic Playback
Switch" from unmuted to muted?

In snd_audient_evo4_controls[], "Mic Playback Switch" uses
SND_AUDIENT_TYPE_MUTE with channels =3D 4 and hwchannels =3D 2.  Previously
SND_AUDIENT_TYPE_MUTE had invert =3D true, so this loop returned 1 (unmuted)
for channels 2 and 3.

With 0 hardcoded here, channels 2 and 3 always report muted, and because
snd_ctl_audient_boolean_set() only updates i < hwchan, userspace can never
unmute them.

Mapping a default raw value of 0 through the same check
((0 =3D=3D ctype->min.integer) ? false : true) would preserve the previous
behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213050334.4145=
299-1-mrwillporter@gmail.com?part=3D10
