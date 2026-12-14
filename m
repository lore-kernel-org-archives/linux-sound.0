Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273402;
	b=o6r/Lp3Ksj9KogfvtW47s66TxgBNhHn1N6RPP52Q+ep+k+/3GafTOJhZkF2DH1CD5Ek/
	 w4PHYWxmgde9KspRwwzhku+ry4h77C/ou7aEnqT0ozfRzqGCLFGQ73unITj3ifcawVWAh
	 udoWxO/UgUmitKabflKLoTvkWI2ROMi9pIO2PurKpsLr/xpOwT+gDlQUep3qvJdbxO2bm
	 fBfb+/duqBi2eCKD2PxTi5SLgs9yj/iMtT3xVafLOXsZuYC+BgCWoVnoLF2KlRBaV3UaU
	 EDpuvnSDnDxOfv17XAS9sLRmZaguu4WbNWaYV9zwSZDsZcZOHseiYbVVjMhfDKKBHpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273402;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eJvxHyZaHzHiAVMrFhj7bmWiTGNcpGMFwXfxmrlaKt8=;
	b=Pq8miOcRXLpFjzIU4uiegffABFScVGURypHdBI7gMcKGG/+omlXZMrPf3Y5vs8KbyHN1
	 RQKllRFqmSVSYurTxZE3j+DKuXy3FoSeJvWsnl82bQJu0NPLjcRF6PNBK8ydH7ro401jW
	 M4KQY0rss1PJnv60LS9c9O6gee/WOEb48b2d7ecnaxZWNzWRHGKaIoObzoHRAPpbpX0sW
	 oiG2uutJ+nRDzayozA9oMZOYxXJT5ZtzNwIXz2HukqJaSXe4dnWuy+GuMkmKGWbiJnQfH
	 fxLaoVhmxcSwbuIk+1QvNhlAFRjI/4kOIZVsujXbh2NAWgESNTq68QpLnpeCNsiPZMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghAIWxMD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C782606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghAIWxMD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1CAE1F00936;
	Mon, 14 Dec 2026 18:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273402;
	bh=eJvxHyZaHzHiAVMrFhj7bmWiTGNcpGMFwXfxmrlaKt8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ghAIWxMD/yJgYjoNsw5BZ5aQBm5mwMHwLmZboUlRQzQdeMrtsyzZA0X2zARWfzSvG
	 td5uqAKdF27kwpkl2J8zu3/QDmyO2cnlpt+st8rJt91tPxazGHOnOCGcbziumFVXZj
	 xNb9pNay3Az4vaHC63C4CnsfIrJ5/2Sghn8ToBxdn+7E/zLH+msfzAyOrDW+2NmhY6
	 7cHpLKIb6xB2MDufCGqx7zOxG/txOblakt3xF6fdu8veGKvN1jGvBozbMCJC5dnSj6
	 pAF2Y0peQQgWpNoM+a24uf3rLgo4gDRHJwkaO8A8reZ3ynBQamOxRFv5tjdMDAMbAj
	 7Cl2UI3ECJX1w==
Message-ID: <sashiko-outbox-269257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 03/13] ALSA: jockey3: Add PCM playback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214182100.412414-4-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
 <20261214182100.412414-4-fvdpol@gmail.com>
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
Date: Mon, 14 Dec 2026 18:36:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: jockey3: PCM prepare/start succeed after URB ring gives
  up
- [Low] ALSA: jockey3: unconditional wake_up() on every active playback
  URB
--

commit 69a084a82a6093fc5baa13a9e975572e14251563
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add PCM playback

This commit adds a 4-channel, 24-bit 44.1 kHz PCM playback stream and
Ploytec bit-plane encoder to the Reloop Jockey 3 USB audio driver.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index f1f9700abb099..7344221c419f9 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> @@ -480,6 +638,24 @@ static void jockey3_playback_callback(struct urb *ur=
b)
>  	if (unlikely(jockey3_is_disconnected(chip)))
>  		return;
> =20
> +	/* Step 1: Safely fetch the pointer and join the safe zone */
> +	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
> +		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS)
> +			urb_stream->consec_errors =3D 0;
> +
> +		if (data_valid && !urb_stream->consec_errors &&
> +		    !urb_stream->stopping &&
> +		    urb_stream->running && urb_stream->substream) {
> +			urb_stream->callbacks_active++;
> +			active =3D true;
> +			substream =3D urb_stream->substream;
> +
> +			period_elapsed =3D jockey3_process_out_packet(chip, buf);
> +		} else {
> +			jockey3_silence_out_packet(buf);
> +		}
> +	}
> +
>  	/*
>  	 * Every packet reserves one slot for a MIDI OUT byte. Nothing feeds it
>  	 * yet, so it carries the idle byte.
> @@ -491,10 +667,21 @@ static void jockey3_playback_callback(struct urb *u=
rb)
>  	for (i =3D PLOYTEC_SYNC_BYTE_OFFSET + 1; i < PLOYTEC_PKT_SIZE; i++)
>  		buf[i] =3D 0x00;
> =20
> +	/*
> +	 * Step 2: Safe Zone. ALSA core can't free 'substream' because
> +	 * jockey3_pcm_sync_stop() waits for 'callbacks_active' to drain before
> +	 * the core releases the buffer. Our lock is released here to avoid an
> +	 * ABBA deadlock with ALSA's internal locking: snd_pcm_period_elapsed()
> +	 * takes the stream lock, and the order is stream lock -> urb_stream->l=
ock.
> +	 */
> +	if (period_elapsed && substream)
> +		snd_pcm_period_elapsed(substream);
> +
>  	ret =3D 0;
>  	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
> -		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS)
> -			urb_stream->consec_errors =3D 0;
> +		/* Leave the safe zone; last one out wakes any waiter */
> +		if (active && !--urb_stream->callbacks_active)
> +			wake_up(&urb_stream->drain_wait);

[Severity: Low]
Does jockey3_playback_callback() need to enter the safe zone and call
wake_up() on every active playback URB?

Outside urb_stream->lock, substream is only used when period_elapsed is tru=
e.
Incrementing callbacks_active unconditionally causes every active playback
URB to call wake_up(&urb_stream->drain_wait), taking drain_wait.lock under
urb_stream->lock even when nothing is waiting in jockey3_pcm_sync_stop().

Incrementing callbacks_active only when period_elapsed is true and gating
wake_up() with waitqueue_active(&urb_stream->drain_wait) would avoid this
per-URB waitqueue lock traffic.

[ ... ]

> +static int jockey3_pcm_prepare(struct snd_pcm_substream *substream)
> +{
> +	struct jockey3_chip *chip =3D snd_pcm_substream_chip(substream);
> +	struct jockey3_pcm_urb_stream *urb_stream =3D
> +		jockey3_get_pcm_urb_stream(chip, substream->stream);
> +
> +	dev_dbg(&chip->intf0->dev, "PCM prepare stream %d\n", substream->stream=
);
> +	if (jockey3_is_disconnected(chip))
> +		return -ENODEV;
> +
> +	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
> +		urb_stream->dma_off =3D 0;
> +		urb_stream->period_off =3D 0;
> +	}
> +	return 0;
> +}
> +
> +/*
> + * Called by the ALSA core with the substream stream lock held and inter=
rupts
> + * disabled, so this callback must never sleep.
> + *
> + * Lock order here is snd_pcm_stream_lock -> urb_stream->lock, which is =
why the
> + * URB callbacks drop urb_stream->lock before calling snd_pcm_period_ela=
psed().
> + */
> +static int jockey3_pcm_trigger(struct snd_pcm_substream *substream, int =
cmd)
> +{
> +	struct jockey3_chip *chip =3D snd_pcm_substream_chip(substream);
> +	struct jockey3_pcm_urb_stream *urb_stream =3D
> +		jockey3_get_pcm_urb_stream(chip, substream->stream);
> +
> +	dev_dbg(&chip->intf0->dev, "PCM trigger stream %d, cmd %d\n", substream=
->stream, cmd);
> +
> +	/*
> +	 * Refuse only START once disconnected. STOP must still clear @running:
> +	 * the ALSA core ignores the error, and jockey3_pcm_sync_stop() relies =
on
> +	 * @running being false so that no URB completion can join the safe zone
> +	 * after it has drained.
> +	 */
> +	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
> +		switch (cmd) {
> +		case SNDRV_PCM_TRIGGER_START:
> +			if (jockey3_is_disconnected(chip))
> +				return -ENODEV;
> +			urb_stream->running =3D true;
> +			break;
> +		case SNDRV_PCM_TRIGGER_STOP:
> +			urb_stream->running =3D false;
> +			break;
> +		default:
> +			return -EINVAL;
> +		}
> +	}
> +	return 0;
> +}

[Severity: Medium]
Can jockey3_pcm_prepare() and jockey3_pcm_trigger() start a stream onto a
permanently stopped playback URB ring?

After JOCKEY3_MAX_URB_ERRORS consecutive errors, jockey3_urb_error_give_up()
stops resubmitting playback URBs and calls jockey3_report_xrun().  Because
prepare and SNDRV_PCM_TRIGGER_START only check jockey3_is_disconnected(),
userspace xrun recovery succeeds with zero URBs in flight.

With no URBs completing, dma_off never advances and snd_pcm_period_elapsed()
never fires, so poll-based audio servers hang indefinitely and blocking
writes stall until the ALSA write timeout expires.

Checking urb_stream->consec_errors >=3D JOCKEY3_MAX_URB_ERRORS under
urb_stream->lock in jockey3_pcm_prepare() and SNDRV_PCM_TRIGGER_START (and
returning -EIO) would reject recovery onto a stopped URB ring.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182100.4124=
14-1-fvdpol@gmail.com?part=3D3
