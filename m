Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031038;
	b=D6oxqtAZia9II86Xn3ydAkYHhOuD3c94DjXqpHDzyZfAteEPADAYBJAVx3dujb13OrYQ
	 LSmpX3dxK8ny6/yNcH/kl36g0Kw7Chy9vtDH6+lFaovheH8JVPTq+wOTidGRB2ERrJ3OV
	 v6AyXC9LZCIWiqIgU/oR2A5MOh/LfGP8378xxlQW21wJ3ZIrk5PDEgCBqC/D31oNTewzb
	 VO47ECYSaWXWYOaQKiRvCTH6PKLHAJxWeNwOjoxbOGiW4nMtP4yhGfK6bhQ64U3Z6wYOo
	 3HAHkBk8e/NOo3XCE5L4JNibaWLoRtLmDQfjWW6FXnkFXSOLweVcaF73tKe5QJKo5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031038;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BSCgpxQ6Al7W5Jn77+XlckPJv121VbUbEOX4aJxmXa0=;
	b=elrV6o2C+m68DbjEQ4aNOMGGWV3y7DaCCeKIPe0UD6II0IL7dGIMKUOvLZpnAaaszAfw
	 Vd7j7m7K8/s8p9BoINa6CQgWfkdnN7SEoDoMIeOH8jbTtEpdVukl8FSNmHWREwm8+b26H
	 mSYiWMv+CWQ7ECngo4bUowdV+0cwUj0KiHyGfc5XAvLTQJTCfm3HdPZVovosjoXtAz0be
	 jO+hGi+bWUzYbtcJO8cS4tIw3KatWPJxJf+rjbN1xbWChpZpDDHVo5ffXqf185etoIGET
	 3T2c/xGMnEzwoMb2/vnqVrt3yrxbNEOWWG0joRJpgHKNRBEU2CuPWmRrJkSetsOc9hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgyIookC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26111606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 13:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgyIookC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E49721F000D9;
	Wed, 23 Dec 2026 13:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031038;
	bh=BSCgpxQ6Al7W5Jn77+XlckPJv121VbUbEOX4aJxmXa0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XgyIookCZZOpXbpCXbhgu/OFAb7ctrmZpWccBeTZpp7AnVxCTX6Np6Q0YZY78ZbCm
	 CFtcA4iQYEwV70Y0b1n+EY0eCJvpOt7CYeO+JMIygMNcxa2SYNbzhJHe47W5rIx9EM
	 35BQ+gLyKgGhkNwMHjK5lLoWbsWzBYg3ceEDEopXkSHRIeqdCdj+wPj/uxVuxrUh5G
	 g3L5krWQ7OAjrsYNLu7XYdapC8RX+oWPw8u3U7K7riJSeC2VYpzbzhStlyEfJ0fM+H
	 jbWchGUdqJNg3dfMRXVVwEmzOKfJXMCIRLnr1N/9AND4ifdJN6Ng0VvX/OJh97f5L9
	 BOjAzTVENMtkQ==
Message-ID: <sashiko-outbox-286203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: wake the remote control hwdep reader
 on disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenwen Liang" <zhenwenliang@google.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261223125312.812404-1-zhenwenliang@google.com>
References: <20261223125312.812404-1-zhenwenliang@google.com>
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
Date: Wed, 23 Dec 2026 13:03:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: usb-audio: wake_up() misses extra EPOLLEXCLUSIVE
  waiters on disconnect
- [Low] ALSA: usb-audio: unmarked data race on mixer->disconnected in
  sbrc hwdep
--

commit 757fcc647f9d26268f87a1fa2e274011de57a007
Author: Zhenwen Liang <zhenwenliang@google.com>

ALSA: usb-audio: wake the remote control hwdep reader on disconnect

This commit wakes mixer->rc_waitq in snd_usb_mixer_disconnect() so that
tasks blocked in read() or poll() on the Sound Blaster remote control
hwdep device return -ENODEV or EPOLLERR | EPOLLHUP when the device is
unplugged.

> diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
> index 7c89c24c491d8..d7c8cddb49458 100644
> --- a/sound/usb/mixer.c
> +++ b/sound/usb/mixer.c
> @@ -4161,6 +4161,9 @@ void snd_usb_mixer_disconnect(struct usb_mixer_inte=
rface *mixer)
>  	if (mixer->private_free)
>  		mixer->private_free(mixer);
>  	mixer->disconnected =3D true;
> +	/* wake up a blocked remote-control hwdep reader */
> +	if (mixer->rc_urb)
> +		wake_up(&mixer->rc_waitq);
>  }

[Severity: Medium]
Should this be wake_up_all(&mixer->rc_waitq) instead of wake_up()?

Although hwdep->exclusive rejects a second open(), one file descriptor
can still be added to multiple epoll instances with EPOLLEXCLUSIVE.
Because wake_up() passes nr_exclusive =3D 1, __wake_up_common() wakes
only the first EPOLLEXCLUSIVE waiter.

Since the URBs are already killed and disconnect runs once, any
remaining epoll waiters stay blocked until a timeout or signal.

[ ... ]

> diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
> index 6ab868182ff5d..4377744924dd8 100644
> --- a/sound/usb/mixer_quirks.c
> +++ b/sound/usb/mixer_quirks.c
> @@ -229,7 +229,10 @@ static long snd_usb_sbrc_hwdep_read(struct snd_hwdep=
 *hw, char __user *buf,
>  	if (count !=3D 1 && count !=3D 4)
>  		return -EINVAL;
>  	err =3D wait_event_interruptible(mixer->rc_waitq,
> -				       (rc_code =3D xchg(&mixer->rc_code, 0)) !=3D 0);
> +				       (rc_code =3D xchg(&mixer->rc_code, 0)) !=3D 0 ||
> +				       mixer->disconnected);
> +	if (err =3D=3D 0 && !rc_code)
> +		return -ENODEV;
>  	if (err =3D=3D 0) {
>  		if (count =3D=3D 1)
>  			err =3D put_user(rc_code, buf);
> @@ -245,6 +248,8 @@ static __poll_t snd_usb_sbrc_hwdep_poll(struct snd_hw=
dep *hw, struct file *file,
>  	struct usb_mixer_interface *mixer =3D hw->private_data;
> =20
>  	poll_wait(file, &mixer->rc_waitq, wait);
> +	if (mixer->disconnected)
> +		return EPOLLERR | EPOLLHUP;
>  	return mixer->rc_code ? EPOLLIN | EPOLLRDNORM : 0;
>  }

[Severity: Low]
Is this an unmarked data race on mixer->disconnected?

snd_usb_mixer_disconnect() writes mixer->disconnected =3D true without
holding mixer->rc_waitq.lock, while snd_usb_sbrc_hwdep_read() and
snd_usb_sbrc_hwdep_poll() now read it locklessly, triggering KCSAN
warnings.

Using WRITE_ONCE() in snd_usb_mixer_disconnect() and READ_ONCE() in
both hwdep callbacks would annotate the concurrent access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223125312.8124=
04-1-zhenwenliang@google.com?part=3D1
