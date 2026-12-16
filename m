Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392017;
	b=qcyEjhKajzGRckQiL/VLlafcCZ4RyT+bsQ/BiTKTYY80TxZmAbvbmHUVHLjzwsIgR98p
	 IWYlVSzIj6UvQO089Gxj3mO0MjZy+f+uFSvCnEe/37MKevKtWtJS2Xrvw+ai4j4fNUjrq
	 wecyIWrJP6Ig7m5Ruo8zvEanXv0HwUmcJ4PLSJZM5fj8DuRV0hCBsXQE63h5EhzP7rNBD
	 hYqo6+1aYQFVeVp2Cl9nYESDw6YI+DaeZNUWbtk5ysc2vDDBqab7FeOqUwMiwupThLo3h
	 +VjtcgiiBMY8MtJeOjFaawbo5acLBHz5tKRW5NGaO17va3gVN4qQhnlXPP9Otey8bTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CwOTx4fIj38RgCuYK9OzeBi8/wF+RWm+rfDypTfHcu8=;
	b=gU7DNDedCnp+dFwwroQLcAruEOPpBjwPKgWfyt3mqPO5vfGbPpfnei2HHeiy/P3go2vf
	 6mvQ4s7IEWQb4+Xxy64bz3I2tf6SHW2MwWi6e6jEwLczFgRYfVmnVNckg6RQdJLoLmX2p
	 FvcMk/lGUPYghV17t+HTklGXQTBgd5RnqYAX11XS4EHzVYpFLrHJvkNery8Yt6+SkJWJg
	 7kz/fm7Itf7KlxlNJ4CpAN3IKmo1n1aSQWw9A/ES3emUdD2ZJCOVuGSlCwm2v56uhKyx7
	 8l3A2D06CQDxAbnsz7W5YHf0DsalQUVTgiHYBwYRrCrkS5NJ4dyKc7XQ0xqovCN5PWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeJBtN+H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25038606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeJBtN+H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A38571F00936;
	Wed, 16 Dec 2026 03:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392016;
	bh=CwOTx4fIj38RgCuYK9OzeBi8/wF+RWm+rfDypTfHcu8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LeJBtN+HNU34hd1ErVzsnoF5JGZr9FJqqxtJPpDFv1y50czbTv6qTWvZceAKhQdHR
	 caAUsnZxamXRzqCmaYH4ZYEbdhgzOSASAQNKY0Wx0ctfjl/F4H9theEo68XyOy4JVv
	 /TUbObn00aFSoFHW8xuiO/ETARNOtLA5EqiQIVknmiT1tE9ARueb4YnL/RWXeN55Kx
	 7/HgdRq1stvWmPyPGxmuRMjU+KUC3CbRl9gX/GyQI5fL2t0DzUpfvgKUTULsKd0ObM
	 FK7Q+EnppLrS0+34RiAejNB/QkH9kE/EoaiRdwnpIqlVs9n6BHl715G/83YI8r06T9
	 zN7N0Ht1HYVEQ==
Message-ID: <sashiko-outbox-271986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/13] ALSA: jockey3: Add sample rate switching
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216031214.1454822-10-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
 <20261216031214.1454822-10-fvdpol@gmail.com>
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
Date: Wed, 16 Dec 2026 03:33:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: jockey3: stale rate_committed on failed hw_params
  re-run
- [Low] ALSA: jockey3: mix of scoped_guard() and goto in jockey3_probe()
- [Low] ALSA: jockey3: stale n_pkts left after rate failure or
  jockey3_pcm_hw_free()
--

commit 935e5dd5ff8f2c7c8a10abe4477ce51c441267e9
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add sample rate switching

This patch adds support for switching sample rates between 44.1, 48, 88.2
and 96 kHz by stopping the bulk URBs, reprogramming the device over EP0,
and restarting the rings under a new rate_mutex.  It also adds a PCM hw
rule and per-direction rate_committed tracking so playback and capture
share a single hardware rate.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index c3347ec3ac13a..7b99db67474f3 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> @@ -1642,16 +1779,146 @@ static void jockey3_pcm_set_n(struct jockey3_chi=
p *chip, struct snd_pcm_substrea

[ ... ]

> +static int jockey3_pcm_apply_params(struct jockey3_chip *chip,
> +				    struct snd_pcm_substream *substream,
> +				    struct snd_pcm_hw_params *hw_params)
> +{

[ ... ]

> +	if (chip->current_rate !=3D rate &&
> +	    jockey3_peer_holds_rate(chip, substream->stream)) {
> +		dev_dbg(&chip->intf0->dev,
> +			"Cannot change rate to %u while the other stream holds %u\n",
> +			rate, chip->current_rate);
> +		return -EBUSY;
> +	}
> +
> +	/* Independent of rate and of whether it changes */
> +	jockey3_pcm_set_n(chip, substream, hw_params);
> +
> +	if (chip->current_rate =3D=3D rate && chip->rate_valid) {
> +		dev_dbg(&chip->intf0->dev, "Rate already set to %u, skipping change\n",
> +			rate);
> +		jockey3_set_rate_committed(chip, substream->stream, true);
> +		return 0;
> +	}
> +
> +	chip->rate_valid =3D false;
> +	jockey3_stop_urbs(chip);
> +
> +	ret =3D jockey3_set_rate(chip, rate, false);
> +	if (ret !=3D 0) {
> +		if (jockey3_err_device_gone(ret))
> +			dev_dbg(&chip->intf0->dev,
> +				"Rate change to %u abandoned; device is gone (%d)\n",
> +				rate, ret);
> +		else
> +			dev_err(&chip->intf0->dev,
> +				"Rate change to %u failed: %d\n", rate, ret);
> +		/*
> +		 * Best effort, at whatever rate the device is left at;
> +		 * jockey3_start_urbs() logs what it could not submit.
> +		 */
> +		jockey3_start_urbs(chip);
> +		return ret;
> +	}
> +
> +	jockey3_set_current_rate(chip, rate);
> +
> +	ret =3D jockey3_start_urbs(chip);
> +	if (ret < 0)
> +		return ret;
> +
> +	chip->rate_valid =3D true;
> +	jockey3_set_rate_committed(chip, substream->stream, true);
> +	return 0;
> +}

[Severity: Medium]
Can a failed hw_params() re-run leave rate_committed set while
chip->rate_valid is false?

ALSA allows an already-configured substream to call hw_params() again at a
different rate.  If jockey3_set_rate() or jockey3_start_urbs() fails here,
jockey3_pcm_apply_params() drops chip->rate_mutex without clearing the
calling direction's rate_committed (and on a start_urbs failure,
chip->current_rate already holds the failed rate).

snd_pcm_hw_params() only calls ops->hw_free() after ops->hw_params() has
returned, so a concurrent peer in jockey3_hw_rule_rate() or
jockey3_pcm_apply_params() can observe the stale claim and fail with
-EINVAL or -EBUSY.  On OSS mmap streams (mmap_count > 0),
snd_pcm_hw_params() skips ops->hw_free() on error altogether, leaving
rate_committed stuck until close or a later successful hw_params().

Additionally, the peer-conflict check only tests chip->current_rate !=3D ra=
te.
If chip->rate_valid is false while the peer holds rate_committed, a
same-rate hw_params() bypasses that check, misses the rate_valid fast path,
and stops and reprograms the URBs underneath the committed peer.

Clearing the caller's rate_committed before setting chip->rate_valid =3D fa=
lse
and checking !chip->rate_valid in the peer-conflict guard would avoid both.

[ ... ]

> +static int jockey3_pcm_hw_free(struct snd_pcm_substream *substream)
> +{
> +	struct jockey3_chip *chip =3D snd_pcm_substream_chip(substream);
> +
> +	jockey3_set_rate_committed(chip, substream->stream, false);
>  	return 0;
>  }

[Severity: Low]
Should jockey3_pcm_hw_free() also reset urb_stream->n_pkts to the default?

When userspace calls SNDRV_PCM_IOCTL_HW_FREE without closing the fd, or
when snd_pcm_hw_params() unwinds on failure, n_pkts is left at the old
value since only jockey3_pcm_close() resets it.  The idle ring then keeps
running (and re-arms on peer rate changes) at a stale small N.

Similarly, jockey3_pcm_apply_params() above calls jockey3_pcm_set_n()
before jockey3_set_rate(), so a failed rate change re-arms the ring with
the rejected n_pkts.  Moving jockey3_pcm_set_n() onto the rate-unchanged
path and after jockey3_set_rate() succeeds would avoid that.

[ ... ]

> @@ -2111,7 +2398,8 @@ static int jockey3_probe(struct usb_interface *intf=
, const struct usb_device_id
>  	 */
>  	usb_set_intfdata(intf, NULL);
>  	set_bit(JOCKEY3_FLAG_DISCONNECTED, &chip->flags);
> -	jockey3_stop_urbs(chip);
> +	scoped_guard(mutex, &chip->rate_mutex)
> +		jockey3_stop_urbs(chip);
>  	usb_driver_release_interface(&jockey3_driver, intf1);
>  	snd_card_free_when_closed(card);
>  	return ret;

[Severity: Low]
Adding scoped_guard() here mixes scope-based cleanup with the goto-based
error unwinding in jockey3_probe(), which also contradicts the comment
above jockey3_claim_slot().  Using explicit mutex_lock()/mutex_unlock() or
a small helper would keep jockey3_probe() free of cleanup helpers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031214.1454=
822-1-fvdpol@gmail.com?part=3D9
