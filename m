Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391557;
	b=J7QlwERhdxavCp3bxFY9hEzSoVe2SSxIZyazuHxmJstfuGD8xqrhblqa1c+JXIxuaVNV
	 jm4gjcTvnEv13nt6X6Mr6QuKR0P3V6bshICfsEbpaNoTA+BZyv2wRWQacGfk32jtTa7rj
	 XeaC+KRr8BhiKaBjArLzLJfg0XnXcIfUfBG6k88GwY+9TvGtuhEmAikcX5C0NiOta7HPE
	 5SiGYY2X4QLO0sFPq44HqHSvxT/7uPoKRSWnvu7jZtu4vN4JTDNoCtjNyRQkaCcHHLsjv
	 zHOpKUEHt96l4102jCuYhaTuVPuFvY27oR2fKo3uyYLjUCaL+b/1k/HP3Gwvg9tvH9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391557;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PeOmAhf3PTepKuWvl+4FLU9xirnx9zCGoAPLWKMxqno=;
	b=haL+FH9soTa2CsehMe8kPr8oV/tJ+SQSiXynphsGMPePz5Mi72tmvDhDqw4658GcEWkM
	 cFvVL9Rktl0O7Xki9iJDoBtDCe6ynNnPx/vyeIl2aO/4fe7HgQGeSayCMvQN5WMUORAaC
	 7b908Fd2b5Gmycr5y2I9alieWv/GFxoxNnFa5XWJY+Y/XTIxhLjfWKVLMWlkECPh3KlrK
	 3RJgxohSMrxONiyq8g2PQzD0jRoWaX49QUPbqbjKNZfgvz1B/WV83rNzWA4suBklCCfSr
	 kOs9UCxAPaMdN5y7kpwMwEKHa0zbaXFm4jjfPOIWfjy5OhBhvSQU5GY0mrCFFDDKuoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6l4H42O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AFD606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6l4H42O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CF7C1F00936;
	Wed, 16 Dec 2026 03:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391556;
	bh=PeOmAhf3PTepKuWvl+4FLU9xirnx9zCGoAPLWKMxqno=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W6l4H42OloGPR92GNH3Nng53mhUGEfCvW3qwZyOro3+U0ve9jeLr+IdlAWBs6wPRk
	 OQb72PzLdhXantIu38anOw3CZMHw+Vq1Ld/GW5k96AdD14hNeWpFgf1h9/DLUviaSO
	 rRMJT/SAyOM8lKiDt1VrdmUSzMeGZpk8BEGIRp4QD3QrA2SKNZKviUI7xlbH4EPq6x
	 RPQcx1pqKnKbLSM95grs/1ZWSUnnp/gK67BiqA2qAtmZDVJb/2F5a00KEFK0mo/A6t
	 GMdBA/iwn0xEqYEF7CTUbDvL0IIsrM043rEAwq7veMnV4KaIisCijOguIpiIp3yQHu
	 uVy/b96nOia6w==
Message-ID: <sashiko-outbox-271971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/13] ALSA: jockey3: Add PCM playback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216031214.1454822-4-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
 <20261216031214.1454822-4-fvdpol@gmail.com>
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
Date: Wed, 16 Dec 2026 03:25:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: jockey3: unconditional wake_up() on every active playback
  URB
--

commit d176e5afb9e272c0424769cc3904a888ff654cbc
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add PCM playback

This commit adds a 4-channel, 24-bit 44.1 kHz PCM playback stream and the
Ploytec bit-plane encoder for the Reloop Jockey 3 driver.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index a2ae5606abd52..07698d4cc8e46 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> @@ -482,6 +640,26 @@ static void jockey3_playback_callback(struct urb *ur=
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
> +		}
> +	}
> +
> +	/* Outside the lock: the buffer belongs to this URB alone */
> +	if (!active)
> +		jockey3_silence_out_packet(buf);
> +
>  	/*
>  	 * Every packet reserves one slot for a MIDI OUT byte. Nothing feeds it
>  	 * yet, so it carries the idle byte.
> @@ -493,10 +671,21 @@ static void jockey3_playback_callback(struct urb *u=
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
Does jockey3_playback_callback() need to enter the callbacks_active safe zo=
ne
and call wake_up(&urb_stream->drain_wait) on every active playback URB?

jockey3_process_out_packet() runs under urb_stream->lock, so substream is
only used outside the lock when period_elapsed is true.  Bumping
callbacks_active unconditionally makes every active completion (4,410 Hz)
call wake_up(&urb_stream->drain_wait), taking drain_wait.lock when empty.

Only incrementing callbacks_active when period_elapsed is true and gating
wake_up() with waitqueue_active(&urb_stream->drain_wait) under
urb_stream->lock (safe because jockey3_pcm_sync_stop() waits under that loc=
k)
would avoid touching drain_wait.lock during steady-state playback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031214.1454=
822-1-fvdpol@gmail.com?part=3D3
