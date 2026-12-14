Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273402;
	b=X97j2ADdOMgmu8P/LLJXAAHIfcjNBllDnPB2gzh3CQjAPvfWUCHtQwb+Wk3FigkrJO4U
	 GJ2wfM9JO4xL9pFp6AHeyjqjRBh6NoLWYICc3hdWpDV/cTptA1YjOpl3b5jTAmjfUmuvL
	 +Jk8M2nhyy0URM/B136YEqp7AYgwpiGUs/8VKM9vw1l38h7RRdjS8jWuK5Ine9Dpbd6ZF
	 Dt79obiIaxJJZ+k6r3e8ASuGlaZUZ7MI4qlvNefDkSemukfOvFIoyqURgwkpw4EEM7Jmz
	 nApgteSFs28fxJGSaYLGVkw4ThIuHF3NeLDaopqmVzzgPpGg8K4wwhd/Ww7szbchFbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273402;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vMmkFOREWKi3xewapGGiXkxFAXFpKY5ErfB8mcWIIgM=;
	b=rZ8OzECpD0zQ2p5zuLNXi1OXjnGC3+SA6S98xza4fKaaSRXnVoUn+Sbshssdki+K/1sV
	 dKE581ikyKfWFdSPiX6GWV3o3fg1J8rDrprOku/Utqrcy/AXn02BoYRYPfgtk45GprohF
	 hHG2nXaJHGzBiR6i5XswhCDK7n/TCRB38NvYYh3lJMlkyVXMSlhFo99EggVyM3/mTK3KI
	 5uOG4CW8b4/+ZcOCmzwstmNNwEFuM1LYLnaTEXy+DrRm4qslNj2FdjX0ibxddZryjsGgt
	 XCNxtRrA8l+yKCqICjx1vjIeLOKcLerpEPYDjOHXjHQpK1MjNt2G07doZJD2+m9xMvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEyAJnCO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E0A606A322
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEyAJnCO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DB881F00936;
	Mon, 14 Dec 2026 18:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273402;
	bh=vMmkFOREWKi3xewapGGiXkxFAXFpKY5ErfB8mcWIIgM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EEyAJnCOWZaivJo3Xu0tEW2HsinYJSi2Xxug672izs76WnmqF+NKFGmQqoooYw7Q6
	 WbMjb2r4gQo1RyTKtreJWACoTwav3PMxfhyul6Kd+qGAUvRMcJ+MUjQ96C3Ip/91sW
	 lluwLKyQVnGnkTL9hlsETLhEGzEwTHZGjfT/klxg9V1KJsSfGiRz2A/X+sbB6+u80G
	 eMm009T5Qz0E+tXcr2NzF6qgklMQ+0aTXaykkCf7Ze3Xun+Ig4Wdzfg+6+uiu2nF6h
	 rXMPCIImAQC5ZYgYJ7Rh9Wo7ZD0xRo2uu05PWN6iWaWajgKG57N2JXqCFwp+BZWiJr
	 VvlDbAZVMheiw==
Message-ID: <sashiko-outbox-269258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 04/13] ALSA: jockey3: Add PCM capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214182100.412414-5-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
 <20261214182100.412414-5-fvdpol@gmail.com>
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
Date: Mon, 14 Dec 2026 18:36:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: jockey3: PCM prepare/trigger succeed after URB ring
  stops on errors
- [Low] ALSA: jockey3: short capture URBs bypass consecutive-error limit
- [Low] ALSA: jockey3: redundant locking and wake_up() in
  jockey3_capture_callback()
--

commit a3b9edc1c70a511e9f958a98aef46c11db480b79
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add PCM capture

This commit adds 6-channel S24_3LE PCM capture support, including the
Ploytec bit-plane decoder, capture URB packet processing, and capture
channel map registration.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index 7344221c419f9..6e823c2264884 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> @@ -554,11 +611,39 @@ static void jockey3_capture_callback(struct urb *ur=
b)
>  	if (unlikely(jockey3_is_disconnected(chip)))
>  		return;
> =20
> -	ret =3D 0;
> +	if (data_valid && unlikely(urb->actual_length < PLOYTEC_PKT_SIZE)) {
> +		dev_err_ratelimited(&chip->intf0->dev,
> +				    "Capture URB too small: %d; required at least %d\n",
> +				    urb->actual_length, PLOYTEC_PKT_SIZE);
> +		data_valid =3D false;
> +	}

[Severity: Low]
Should short capture URBs count toward urb_stream->consec_errors?

When a faulty device repeatedly sends zero-length or truncated bulk IN
packets with urb->status =3D=3D 0, clearing data_valid without calling
jockey3_urb_error_give_up() leaves consec_errors below
JOCKEY3_MAX_URB_ERRORS.

All 8 capture URBs are then resubmitted indefinitely in softirq context,
and an active capture stream stalls without an XRUN.

> +
> +	/* Step 1: Safely fetch the pointer and join the safe zone */
>  	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
>  		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS)
>  			urb_stream->consec_errors =3D 0;
> =20
> +		if (data_valid && !urb_stream->consec_errors &&
> +		    !urb_stream->stopping &&
> +		    urb_stream->running && urb_stream->substream) {
> +			urb_stream->callbacks_active++;
> +			active =3D true;
> +			substream =3D urb_stream->substream;
> +
> +			period_elapsed =3D jockey3_process_in_packet(chip, urb->transfer_buff=
er);
> +		}
> +	}
> +
> +	/* Step 2: the safe zone, as in jockey3_playback_callback() */
> +	if (period_elapsed && substream)
> +		snd_pcm_period_elapsed(substream);
> +
> +	ret =3D 0;
> +	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
> +		/* Leave the safe zone; last one out wakes any waiter */
> +		if (active && !--urb_stream->callbacks_active)
> +			wake_up(&urb_stream->drain_wait);

[Severity: Low]
Can jockey3_capture_callback() avoid dropping and reacquiring
urb_stream->lock on idle and non-period-boundary completions?

Unlike jockey3_playback_callback(), nothing runs between the two lock
sections unless period_elapsed is true, since jockey3_process_in_packet()
completes under the first lock.  Idle and non-period-boundary completions
can resubmit in one lock section without touching callbacks_active.

Even when leaving the safe zone, wake_up(&urb_stream->drain_wait)
unconditionally takes drain_wait.lock on every active completion; since
urb_stream->lock is already held, this could be guarded with
waitqueue_active(&urb_stream->drain_wait).

[ ... ]

> @@ -1045,7 +1150,8 @@ static int jockey3_pcm_open(struct snd_pcm_substrea=
m *substream)
>  	if (jockey3_is_disconnected(chip))
>  		return -ENODEV;
> =20
> -	runtime->hw =3D jockey3_pcm_hw_playback;
> +	runtime->hw =3D substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK ?
> +		      jockey3_pcm_hw_playback : jockey3_pcm_hw_capture;

[Severity: Medium]
Can PCM open, prepare, and trigger succeed after the URB ring has given up
on errors?

Once a direction hits JOCKEY3_MAX_URB_ERRORS consecutive errors,
jockey3_urb_error_give_up() stops all URB resubmission for that stream and
reports XRUN, leaving zero URBs in flight with nothing to restart them.

jockey3_pcm_open(), jockey3_pcm_prepare(), and jockey3_pcm_trigger() only
check jockey3_is_disconnected(chip) and ignore urb_stream->consec_errors.
Standard XRUN recovery (prepare and start) then puts the substream back
into SNDRV_PCM_STATE_RUNNING with no URBs in flight, hanging userspace I/O.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182100.4124=
14-1-fvdpol@gmail.com?part=3D4
