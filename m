Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798407416;
	b=v/RTJLWxqlDTFIUny0WZ35Pexs8hkgPyAvMCOXVXQYy3rZfoYXQ0RfBQPnr30nJLB44h
	 n9ebYw01UzYovBAriPpbPLJnlD97La1SpFzxVDB8rHLnjmHbaOUZ7W5t75y95F/tWknPa
	 x+DUuvsB6T3vKldrU90E6CvNRuPzpoVjEw3UE8upCS8/tg/1Pj0/9zVwjrFvjR6IXSW9N
	 82WCw0t6rXCa1vhPgczEfnlJsC/O/HPj+DLrZmIwOjYgwda2iveKCEyxFBsONIi5QT2eb
	 XDNRS2hlJS90B1KseXIAR/YkyZ5A/i90clnNX292m2wN0VQ3Qn6GNAslft0iyXjf+kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=srrw+arS3R/39lqRU5d8Ggc8De2FtDyL6G/V2x0S8mg=;
	b=xybg+jQ3AWO79+HtTRtMo+aLRLBJfKj3ewjswj1DvOMx1N5r3+nBKMy9rx7S1rcsQKJM
	 zLj4g+L1dHVH8GMnYJ04SChrXOsqybRxT16lU0RMJRleEcbteRZw408usbh3me/B9De5J
	 9pt+MUk4x56gOoWKGlaTJC+cI8KlHD9QFOt6i+EI0sh+rs+cQq4HcP3DM9C/CV6EUnC3w
	 +WVVV8wKursHZmAtTGukvAK7/RFz0PLk5MhbTi6jZl6hBRPk3BDRVXK5v+dZse8+Rs3qY
	 aapEJL3gpoqqHtnx6+TqPGFy5Ag4YK/8UZ23qnf6FjX6ZjIa7XmDUc1w5TQo+3sxpJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvC3d75N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2537606A32D
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 21:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvC3d75N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34AA41F000DC;
	Sun, 27 Dec 2026 21:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798407416;
	bh=srrw+arS3R/39lqRU5d8Ggc8De2FtDyL6G/V2x0S8mg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VvC3d75NaXOXzqUkX570sDUTlkErTQT4wT5Gkk5LGhWsTBnjdiaCRAMEJQ5rQAdpr
	 4L9YPkHHGL2JHulPBnjf3dZlII4vZREeyifei7QXEV5IJsyFMAaZPL4DrOaYncZqqV
	 4UblvGYB3rvyGldi2qOrs2On5Fy140rsuNUykQFR0DTCraRm/1mm6gnLnAmfNTryf5
	 PUi2ZaSlV+yL0mPZqKHBthf8LhIrUDgzvB7x3riRXYeFfY1RlRmDh8IwdjAqWz1azH
	 O2WXrRsRWgHkSaja5Aa1bqaEbyUz2A7qGRN/4GHl3BGyzVN9wyM9bjWNKFT+Hffvez
	 uFqY+XyXq2LEg==
Message-ID: <sashiko-outbox-289810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8] ALSA: usb-audio: Add native DSD support for SMSL T1
 (CM6632A)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Lysyy" <zeleny@mail.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227211742.86171-1-zeleny@mail.ru>
References: <20261227165912.30701-1-zeleny@mail.ru>
 <20261227211742.86171-1-zeleny@mail.ru>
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
Date: Sun, 27 Dec 2026 21:36:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: usb-audio: clock_ref rate mismatch with halved CM6632A
  DSD bus rate
- [Medium] ALSA: usb-audio: zero-frame CM6632A DSD packet causes
  spurious XRUN/-EAGAIN
--

commit 4e13ab790b0b3dc904e8d8ca502843df533a4bbf
Author: Andrey Lysyy <zeleny@mail.ru>

ALSA: usb-audio: Add native DSD support for SMSL T1 (CM6632A)

This commit adds native DSD_U32_LE playback support for the SMSL T1
(CM6632A) USB DAC via a new QUIRK_FLAG_DSD_CM6632A quirk flag.  It halves
the sample rate programmed into CS_SAM_FREQ_CONTROL, quantizes outbound
packet sizes to even frame counts, and repacks 32-bit stereo DSD words into
64-bit per-channel blocks.

> diff --git a/sound/usb/clock.c b/sound/usb/clock.c
> index 74f9923e50158..0b2fc75e384b8 100644
> --- a/sound/usb/clock.c
> +++ b/sound/usb/clock.c
> @@ -621,6 +621,7 @@ int snd_usb_set_sample_rate_v2v3(struct snd_usb_audio=
 *chip,
> =20
>  	if (chip->quirk_flags & QUIRK_FLAG_SWAP_RATES)
>  		rate =3D swap_base_rate(rate);
> +	rate =3D snd_usb_cm6632a_dsd_bus_rate(chip, fmt, rate);
> =20
>  	data =3D cpu_to_le32(rate);
>  	err =3D snd_usb_ctl_msg(chip->dev, usb_sndctrlpipe(chip->dev, 0), UAC2_=
CS_CUR,

[Severity: Medium]
Can halving the bus rate only in clock.c leave ep->clock_ref->rate out of
sync with the actual hardware clock frequency?

update_clock_ref_rate() still stores the unhalved nominal ep->cur_rate in
clock->rate, and init_sample_rate() returns early when !clock->need_setup.

If a capture stream or implicit-feedback sync endpoint on the same clock
prepares first at 88200 Hz, it programs the unhalved rate and clears
clock->need_setup.  The DSD endpoint then skips snd_usb_init_sample_rate(),
leaving the clock at 2x speed and bypassing QUIRK_FLAG_ALWAYS_SET_RATE.

Conversely, if DSD64 opens first, hw_rule_rate() constrains a concurrent
PCM or capture stream sharing fp->clock to 88200 Hz while the hardware
clock runs at 44100 Hz.

[ ... ]

> diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
> index 4e92c4db9c48d..8440ca994a150 100644
> --- a/sound/usb/endpoint.c
> +++ b/sound/usb/endpoint.c

[ ... ]

> @@ -221,6 +269,20 @@ int snd_usb_endpoint_next_packet_size(struct snd_usb=
_endpoint *ep,
> =20
>  	packet =3D ctx->packet_size[idx];
>  	if (packet) {
> +		if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
> +			unsigned int maxf =3D ep->maxframesize & ~1U;
> +			unsigned int total, carry;
> +
> +			guard(spinlock_irqsave)(&ep->lock);
> +			packet =3D min(packet, maxf);
> +			total =3D packet + ep->dsd_frame_carry;
> +			packet =3D min(total & ~1U, maxf);
> +			carry =3D total - packet;
> +			if (avail && packet >=3D avail)
> +				return -EAGAIN;
> +			ep->dsd_frame_carry =3D carry;
> +			return packet;
> +		}
>  		packet =3D min(packet, ep->maxframesize);
>  		if (avail && packet >=3D avail)
>  			return -EAGAIN;

[Severity: Medium]
Can returning 0 frames here trigger a spurious XRUN or stall the
implicit-feedback queue?

When ctx->packet_size[idx] is 1 and ep->dsd_frame_carry is 0, this stores
carry =3D 1 and returns 0.  If data_ep_set_params() shrinks urb_packs to 1
for a small period, a single-packet URB ends up with zero total frames:
prepare_silent_urb() returns -EPIPE and calls notify_xrun().

On the data path, prepare_playback_urb() returns -EAGAIN after
snd_usb_queue_pending_output_urbs() has already dequeued the packet_info
and mutated ep->dsd_frame_carry, pushing the URB back and aborting queue
drainage.

Also, clamping packet =3D min(packet, maxf) before adding ep->dsd_frame_car=
ry
silently drops 1 frame from max-sized packets when ep->maxframesize is odd.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227211742.8617=
1-1-zeleny@mail.ru?part=3D1
