Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391925;
	b=cMWyVNtU2NhbuhhnMHsIWrO+KJGCf+Jp8mxKn1BCInZX5JRk9gZZMONGjR7aa165FWO6
	 ilxuz1fWD1LKJs8iUmW3LP7as39MKrw6FoGTcp0Yhn1gTHnS6/XiVK5SnK4a6AfO02Tpg
	 QjaFfatHJfgruXTh1gskyG1E3NQ1jGilstoKZyHOAdvvaiK9q2tLzZV1v1Qwc13uoVBZM
	 7c0FHSfMU1nbQ4+c2o6OAj3splYmQ+QtiX1rzbR/mnDNeHHYMq8ArjfTt3BdHb5iOT6mO
	 BuxJ5m+TWXw979etUhKyE4jHVlYGbhjFnjwefMH7uKBy3iiD0Iy+HxM9Ry34t7YC8SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w/i78ThN5mQd2QLSBP81w65XKIASDiRniGxgUud74lY=;
	b=yLq6REPRg3PqnywKHrECDmxwpEiHT9SM31+fKNHPgbgOY03byM6VQ4EhP/6uUL4E7k8L
	 pXTd0GIz/eXZl6BTAQ74I0M4YEr4rNivd9lYD73M3kUM2pwFSU/05+7mitDcOYQ0tnTMh
	 wvb5lPAw9Tw0dMgy4DyOM92UZQSc9+BLkfZTKkxPF+Vt8kV2kpgWB/t0/KrgdXC365LWp
	 kVr2moRgXOazvWAlroUPeidHpWFMxSka9XvDjYhKvGpOSTmJlLztX4bxHS2hKr3Hhnx64
	 WAXlhVs5sO5x/xpum0trrD1f1SLuLmNi4asV7IgZEPCaY6ElqcSARqr+wpHQAkhGPvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8ZBEVeP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042B1606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8ZBEVeP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 868A51F00936;
	Wed, 16 Dec 2026 03:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391924;
	bh=w/i78ThN5mQd2QLSBP81w65XKIASDiRniGxgUud74lY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S8ZBEVePFIycXMxvBYOQT15j/uDVhPVZRZEREDWymet41mMRzJqPxNbvZDQl/HZnS
	 4GQUCz7Cz5niV6OrwD66CiJ8NfZ9djhVts6nS/MGm/6mpeUR+INDW0FtMon9S2l2mc
	 cIJs283kPyUzy2gCUcp59udyEUXap13zjHApMtefTPqfD321u5r360+V5cOldOpuIa
	 tkJ2lMXtlnsNaiyQeDNdAT5gzKq5Zu8Sj6ZqxnmhrgXnWnIXBPGSuz9YlPt48bNdWH
	 EvVRtGS1vmdHhyhm2jjET1hSpMTOENcF9FihTTpTKmXcjqk9r8D6e00E/oWQIFjoS7
	 0kCMUkMWZg6UA==
Message-ID: <sashiko-outbox-271980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/13] ALSA: jockey3: Add MIDI support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216031214.1454822-11-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
 <20261216031214.1454822-11-fvdpol@gmail.com>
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
Date: Wed, 16 Dec 2026 03:32:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: jockey3: TOCTOU race in jockey3_playback_callback()
  drops MIDI OUT
- [Medium] ALSA: jockey3: midi_lock contention in
  jockey3_playback_callback()
--

commit 1669bede411a88212f2c54a321bd23529c03e251
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add MIDI support

This patch adds an ALSA rawmidi device for the Reloop Jockey 3 control
surface, multiplexing rate-limited, Running-Status-expanded MIDI OUT into
playback packets and delivering stripped MIDI IN bytes from the MIDI bulk
endpoint.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index 7b99db67474f3..39bb491c0ffa1 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> @@ -950,6 +1034,13 @@ static void jockey3_playback_callback(struct urb *u=
rb)
>  	 */
>  	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
>  		submit_pkts =3D urb_stream->n_pkts;
> +		/*
> +		 * Whether this URB will go out again, as far as can be told
> +		 * now; the resubmit below tests it again. A URB that will not
> +		 * must not take MIDI bytes from rawmidi that it never sends.
> +		 */
> +		resubmit =3D !urb_stream->stopping &&
> +			   urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS;
> =20
>  		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
>  			urb_stream->consec_errors =3D 0;

[Severity: Medium]
Can this snapshot of resubmit still drop MIDI OUT bytes and desynchronize
chip->midi_state when the stream stops?

CPU0                                    CPU1
jockey3_playback_callback()             jockey3_stop_urbs()
  lock(&playback.lock)
  resubmit =3D !playback.stopping (true)
  unlock(&playback.lock)
                                          lock(&playback.lock)
                                          playback.stopping =3D true
                                          unlock(&playback.lock)
                                          ...
                                          lock(&midi_lock)
                                          midi_stopping =3D true
                                          unlock(&midi_lock)
  lock(&midi_lock)
  jockey3_get_next_midi_out_byte()
    snd_rawmidi_transmit(...)  <-- dequeues bytes, advances midi_state
  unlock(&midi_lock)
  lock(&playback.lock)
  if (!playback.stopping && ...)  <-- false; URB not resubmitted
  unlock(&playback.lock)

The MIDI loop below only tests the stale local resubmit flag and checks
neither chip->midi_stopping nor jockey3_is_disconnected(chip).  It can
dequeue up to submit_pkts bytes from rawmidi and advance chip->midi_state
after a stop has already begun, then skip usb_submit_urb() on the re-check
under playback.lock.

On a sample-rate change, jockey3_start_urbs() overwrites all playback URB
buffers via jockey3_init_out_buf() without resetting chip->midi_state, so
those bytes are lost and Running Status expansion stays out of sync with
the control surface until resynchronized or reopened.

> @@ -975,19 +1066,26 @@ static void jockey3_playback_callback(struct urb *=
urb)
>  		jockey3_silence_out_packet(buf + sp * PLOYTEC_PKT_SIZE);
> =20
>  	/*
> -	 * Every packet reserves one slot for a MIDI OUT byte. Nothing feeds it
> -	 * yet, so it carries the idle byte.
> +	 * The outgoing MIDI data is encapsulated in the playback stream, one
> +	 * real (rate-limited) byte per packet: jockey3_get_next_midi_out_byte(=
)'s
> +	 * leaky-bucket limiter is calibrated on @midi_rate_divisor, which
> +	 * assumes exactly one call per packet interval. Calling it once
> +	 * per URB instead of once per packet would silently divide MIDI
> +	 * OUT throughput by the chosen N. The lock it needs is taken once for
> +	 * the whole URB, though.
>  	 */
> -	for (sp =3D 0; sp < submit_pkts; sp++) {
> +	spin_lock_irqsave(&chip->midi_lock, flags);
> +	for (sp =3D 0; resubmit && sp < submit_pkts; sp++) {
>  		u8 *sub =3D buf + sp * PLOYTEC_PKT_SIZE;
> =20
> -		sub[PLOYTEC_MIDI_OUT_OFFSET] =3D PLOYTEC_MIDI_IDLE_BYTE;
> +		sub[PLOYTEC_MIDI_OUT_OFFSET] =3D jockey3_get_next_midi_out_byte(chip);
> =20
>  		/* Ploytec Sync byte and gap padding */
>  		sub[PLOYTEC_SYNC_BYTE_OFFSET] =3D PLOYTEC_SYNC_BYTE_VALUE;
>  		for (i =3D PLOYTEC_SYNC_BYTE_OFFSET + 1; i < PLOYTEC_PKT_SIZE; i++)
>  			sub[i] =3D 0x00;
>  	}
> +	spin_unlock_irqrestore(&chip->midi_lock, flags);

[Severity: Medium]
Does taking chip->midi_lock here introduce avoidable contention and
IRQ-disabled latency on the playback URB completion hot path?

This lock is taken unconditionally on every playback completion (up to 9600
completions/sec at 96 kHz with N=3D1), even when resubmit is false or no MI=
DI
OUT substream is open.  It is also shared with jockey3_midi_in_callback(),
which holds chip->midi_lock across snd_rawmidi_receive() and
usb_submit_urb() even though the MIDI IN and MIDI OUT fields are disjoint,
so playback completions can spin-wait on MIDI IN USB submission.

Inside the critical section, the loop also writes the URB-private sync byte
and gap padding, and jockey3_get_next_midi_out_byte() calls
snd_rawmidi_transmit() one byte at a time per packet, taking
substream->lock and waking waiters on each byte while holding
chip->midi_lock.  Splitting MIDI IN and MIDI OUT locks, moving the sync/gap
fill outside the lock, and skipping the lock when !resubmit would keep this
off the audio hot path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031214.1454=
822-1-fvdpol@gmail.com?part=3D10
