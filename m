Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273587;
	b=TcVBX4XxseXn8lvpGNi+mD5QQjLGpwioM4wHy41tyidaJBDxlSb6tr/NsoVkC6W5RXLn
	 q0aa2riMjNWLY6PDugGncJe0cJGgaOy3Gvk8fX3EUJhrGi7ZgRxhpobpE9qxeWMoB9YvQ
	 /rAFCEy6Pg6V3KVCo4GPeF5pokzGuLKa+xMuycLqm97L4b+FJFhBDtxfZQcx7QmeYPK2a
	 SPWz6bozO+igd4h4Tqp2EebPYv/k53fsbXJlY+o9UxnwXxnyr8/qr+501+bEUiC0XUurd
	 cXwmb3ruztUCvc9oj2b6GeN1C6Erq1adZWVWAOgChY3wHknqNoIsEBJv1Dvo9lg4C5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273587;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gYFoTsw3Z3BubFSNGP9PHb3ZXGTOEEJx2TwuoDKCX4c=;
	b=hvT9FjNVsVKHiHPrB0cA/dBsbCH/VdQX4XdJwIJWOU8apVQXCBNBKQQoAGvHZnJCEmAZ
	 2zgPaQ7D2CBDazTEBRABYRtsb5PlUgAbHpiTmQfuR6ZhITI/B9XxbXqqHfYAzDZqnTWNW
	 8qI5N3QzfmYb97YYzKcxKnMd+ClPSrr0eWoSoerSOChaka/4maHZ4gjTbVmXE1nohfwNP
	 lcrMUDYkHPCECsYHX+3xgBUOCC05Vu7OEW1TmX2mbjLxhsGKUsL68RJTSppFyGiu2HgDt
	 WK3xabcg7UBeyg5eqTsxDl+r5VH81vU4Se6PyKXoOj1CGg4EpZwbN8/rP8cYA43oI5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNMot+gk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F80606A321
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNMot+gk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58BE71F01566;
	Mon, 14 Dec 2026 18:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273587;
	bh=gYFoTsw3Z3BubFSNGP9PHb3ZXGTOEEJx2TwuoDKCX4c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SNMot+gkXLZS0fdoCHZovK8wfULYw5Wp3x65YTecC+bks4DIBw3GmRVPot7QmTBTt
	 LMaJ4wUH/x5zNZe8ckyLBK9Jpw7jEhZnj3JFmBszu6I0fuGroYoPzj7AJl8n24z60x
	 vHl9gTdyo8A8btmzk5loF0Ok6jY/LirVFEHgt60/VXCNL2M69xCV+fE9Q5Difs/B/V
	 J0tDsPGl9SmurIS9KnPPf4+bUa2f92myukmDYId0PGHjRkQkygqi9VPiKAVzQvtDrv
	 V/hY+2Zs5IJYEkjUvI8kE32EtuwRh+iFzgJdKUb12K+6/jGj+YVns6F8DyTjoa3grD
	 8KLgzqOkHtaGQ==
Message-ID: <sashiko-outbox-269271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/13] ALSA: jockey3: Add MIDI support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214182100.412414-11-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
 <20261214182100.412414-11-fvdpol@gmail.com>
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
Date: Mon, 14 Dec 2026 18:39:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: jockey3: per-packet midi_lock and 1-byte rawmidi xmit in
  playback ISR
--

commit e00160c8f87972753fc817110f23d391f2ff8303
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add MIDI support

This commit adds ALSA rawmidi support to the Reloop Jockey 3 driver,
multiplexing rate-limited and Running Status-expanded MIDI OUT bytes into
playback packets and forwarding stripped MIDI IN payloads from the MIDI
bulk endpoint.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index d798a91586541..e076fa6f62c8b 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> +static u8 jockey3_get_next_midi_out_byte(struct jockey3_chip *chip)
> +{
> +	u8 b;
> +
> +	guard(spinlock_irqsave)(&chip->midi_lock);
> +
> +	/* The leaky bucket; see the kernel-doc above for the rate */
> +	chip->midi_out_acc +=3D 2500;
> +	if (chip->midi_out_acc < chip->midi_rate_divisor)
> +		return PLOYTEC_MIDI_IDLE_BYTE;
> +	chip->midi_out_acc -=3D chip->midi_rate_divisor;
> +
> +	/* Handle queued byte from Running Status expansion first before consum=
ing from ALSA */
> +	if (chip->midi_state.has_queued_byte) {
> +		chip->midi_state.has_queued_byte =3D false;
> +		return chip->midi_state.queued_byte;
> +	}
> +
> +	if (!chip->midi_out_substream)
> +		return PLOYTEC_MIDI_IDLE_BYTE;
> +
> +	if (snd_rawmidi_transmit(chip->midi_out_substream, &b, 1) !=3D 1)
> +		return PLOYTEC_MIDI_IDLE_BYTE;
> +
> +	return ploytec_midi_running_status_expand(&chip->midi_state, b);
> +}

[ ... ]

> @@ -964,13 +1053,17 @@ static void jockey3_playback_callback(struct urb *=
urb)
>  	}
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
> +	 * OUT throughput by the chosen N.
>  	 */
> -	for (sp =3D 0; sp < submit_pkts; sp++) {
> +	for (sp =3D 0; resubmit && sp < submit_pkts; sp++) {
>  		u8 *sub =3D buf + sp * PLOYTEC_PKT_SIZE;
> =20
> -		sub[PLOYTEC_MIDI_OUT_OFFSET] =3D PLOYTEC_MIDI_IDLE_BYTE;
> +		sub[PLOYTEC_MIDI_OUT_OFFSET] =3D jockey3_get_next_midi_out_byte(chip);

[Severity: Low]
Can the chip->midi_lock acquisition and rawmidi transmit be batched once
per URB instead of running on every packet?

Playback URBs run continuously at 4410-9600 packets/sec (up to 8 packets
per URB), so calling jockey3_get_next_midi_out_byte() per packet takes
and drops chip->midi_lock up to 8 times per URB even when MIDI OUT is
closed, contending with jockey3_midi_in_callback().

When MIDI OUT is active, each byte also calls snd_rawmidi_transmit() for
a single byte under chip->midi_lock, taking substream->lock and waking
waiters per byte instead of once per URB.

Taking chip->midi_lock once per URB around the packet loop and batching
reads with snd_rawmidi_transmit_peek() and snd_rawmidi_transmit_ack()
would eliminate the per-packet lock and wakeup churn, matching the
per-URB batching already used for MIDI IN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182100.4124=
14-1-fvdpol@gmail.com?part=3D10
