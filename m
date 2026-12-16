Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392033;
	b=LmS12mEPTmJOAu0sJu8LRLViPaWGm+IoBcDX8n8CXNI0UfbNXRyLvUvf5ozIThPr97q9
	 EXMuC6lWc1GVEU0aA6U27y4frjlvr6Klf0Vi/F5QJeA9I1dehySCEPsy2Ho2kqZDq9TDW
	 kFWJViHcksujoz8nOlKVGPcCWUTBWua27GFWGJi4iXS81Ni85DfF3P4uSiM7KiG7cXCoQ
	 BuuwGfDp4BcD7FiW8xJQcwp7rkR+7QDxPkupJwl413ZBdvYFN4oXDdsAMmXiq8dZ0c25L
	 G3PY1uvft9iDTAPJYDq289AfP1UhNBAFjiMX1o36OtcVljOXt0Bfw14XY0FD+vI6Itw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lfdZvd+BmhcH4azQKTsqkPmZui4cyiEdX2Kn+Y2dr0s=;
	b=N9baT0GkbuhOL3sEEyNokQkvng5vEefwg8YE8HYbWalXA++CUPc53hz5qc2haD4GYSnM
	 2F+h+nsOIyIfiO05lQJwFQiMWu8btBvoVBPerZq3R4p3Bx7wu1oWBAY1azbk0mHFfWJ07
	 kywO0oxSy9EW/ZKOpeicF2UVTAKJrHrRDRJXJtDNIbB8VkW2V5AZxDEIeFo4bWrD/npsU
	 zsUFtzNm2VGQrOOOyFNLO3DaGm+5evwowGYRXlNIBwQwr2xGlg/IGPzEyvpBFceCXksxr
	 jnL0YllH1vPcktgGaE/awmdSqMCogrMVziH95HqVIizGBb/Xpsk1lqB3s/X3Axsw6vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3s1eoZK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B683B606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3s1eoZK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43F5B1F00936;
	Wed, 16 Dec 2026 03:33:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392033;
	bh=lfdZvd+BmhcH4azQKTsqkPmZui4cyiEdX2Kn+Y2dr0s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H3s1eoZK8W4GVNFb88Waj1/15VrkoV27Sxni8CY9ZsEbc/Qmgqv5lmZGuNpcSrz5Q
	 XQE3prkzv/owbNwwaK1AmN1rs/s0Rnl//alj8lcXbXMt/unq290aNgVT9t0+6/OD7S
	 /mHfU3Nmhd0+EfaSFmG7TJSPa1z5d0QJRJ1w49077BszeIQi0JAkRHhrbWWC8+vvO2
	 DkCrXUWoe+8fFG0jj/iWPaUH5ZPi52OSD0Xnm05s7EG1uD6H7LR6DSgCjvomEl9OYJ
	 PI9qPIn/yv8juE71xpbO4qOZ0G9vy4YSP6DRZJPO2FiekBz767moVdZr3dzA3p5gPj
	 01VZBHxjSWjjQ==
Message-ID: <sashiko-outbox-271988@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 11/13] ALSA: jockey3: Add power management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216031214.1454822-12-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
 <20261216031214.1454822-12-fvdpol@gmail.com>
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
Date: Wed, 16 Dec 2026 03:33:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: jockey3: prepare() ignores invalid rate after failed
  resume bring-up
--

commit fee07604ecb17026d9150fd859525106b700789b
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add power management

This commit adds USB suspend, resume, and reset_resume callbacks to the
jockey3 driver, stopping URBs and marking the card D3hot on suspend and
reprogramming the device rate and restarting URBs on resume.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index 39bb491c0ffa1..3e18eb05c9069 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> @@ -2698,6 +2703,117 @@ static void jockey3_disconnect(struct usb_interfa=
ce *intf)
>  	usb_set_intfdata(intf, NULL);
>  }
> =20
> +/*
> + * Bring the device back up after a suspend: the initialization handshak=
e if
> + * @init, then the rate, then the URBs. Caller holds rate_mutex.
> + *
> + * Stops at the first EP0 step that fails, since on a device that does n=
ot
> + * answer each one waits out a full control timeout. The URBs are started
> + * regardless: that also schedules jockey3_stall_work(), which reports a
> + * device that stayed silent. A device that did not come back at all is
> + * NOTATTACHED and on its way to jockey3_disconnect(), so it gets nothin=
g.
> + *
> + * A failure leaves @rate_valid clear, so the next jockey3_pcm_hw_params=
()
> + * programs the device again.
> + *
> + * Return: the first error, or 0.
> + */
> +static int jockey3_bring_up(struct jockey3_chip *chip, bool init)
> +{
> +	int ret =3D 0;
> +	int err;
> +
> +	lockdep_assert_held(&chip->rate_mutex);
> +
> +	chip->rate_valid =3D false;
> +
> +	if (chip->dev->state =3D=3D USB_STATE_NOTATTACHED)
> +		return -ENODEV;
> +
> +	if (init)
> +		ret =3D jockey3_initialize_ploytec(chip, NULL);
> +
> +	/* Unconditionally, as the vendor sequence does */
> +	if (!ret)
> +		ret =3D jockey3_set_rate(chip, chip->current_rate, true);
> +
> +	err =3D jockey3_start_urbs(chip);
> +	if (!ret)
> +		ret =3D err;
> +
> +	chip->rate_valid =3D !ret;
> +	return ret;
> +}

[Severity: Medium]
Can a suspended PCM stream restart with chip->rate_valid still false after a
failed resume?

After snd_pcm_suspend_all(), ALSA recovers suspended streams via
jockey3_pcm_prepare() without calling jockey3_pcm_hw_params().  Because
jockey3_restore_device() restores D0 and jockey3_start_urbs() clears
urb_stream->stalled on error, jockey3_pcm_prepare() never checks rate_valid.

On reset_resume, if jockey3_initialize_ploytec() succeeds (leaving the devi=
ce
at its 44100 Hz default) and jockey3_set_rate() fails for another
chip->current_rate, the URBs still complete so jockey3_stall_work() never
flags a stall, and the recovered stream runs at the wrong sample rate.

A partial URB start or silent ring is also accepted until stall detection
fires (or indefinitely while some URBs complete).

Once one direction is running with chip->rate_valid clear, a peer hw_params=
()
at the same rate misses the rate_valid fast path in jockey3_pcm_apply_param=
s()
and stops the URBs and reprograms the device underneath the active stream.

Should jockey3_pcm_prepare() check chip->rate_valid and either reprogram the
hardware or return an error when it is false?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031214.1454=
822-1-fvdpol@gmail.com?part=3D11
