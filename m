Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391425;
	b=Qa/7hjMkbpDXgOhtmlPQ3EotwbkvBDMFqmWjBgdReQz6k9KEcg3Ij77heM4D/WCFgzlG
	 KsDoZP0VqIGX1dXHm1jpSizqVmPWWqQxKlgpzdHOVRDWi6GJNRH1zDwlSy2PUZsyglRFf
	 Cwjqf0khN5l/zYYT3ROf5DD55tkOVMqT1aXpHZWVIetFoT24R5Zn+MIw/9Dtof/Qnsfta
	 LjIybNVr8g0Lx0UBZT/jD3tteklfV+TTqqMfL2Dig5Z7gBDsFSugCjrofVZ2giuI67bdO
	 Yg5HF+bp4cF+jW/1IqsaCFSMxqLcmeD3c99T+OdY8L5nbd/+4W79TPkfJ3jrt4M6szw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391425;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rn4HNm6xhawC2DRELrhEyTNrWAUDOQcsn7Wd3n9Ebdc=;
	b=rvIW6Tclg/1fCUR5krog/b8KwWIUrQ307DU+HkPxNE2xEcZDp+7D0XpBbNV3iexGm8/u
	 QGB3j0aiOh52LL8pSCjOX0X6s65owAGigZ2Zdg2Rvju70midH/h2VxROwYiL7eoLaiC3i
	 qtlIIvFN0kllbudNEvTZ8T7hMSpCU6TArOfH5ci/zOyMEhBHOvuocewI66H7Q6HT4DfNd
	 6cavfkQ4/3e/zITNhwOGkgUqvf+PBku0sAjoXyUeYIsPc8UBbWTI4O9pGa3QwXtml53B6
	 0/gr9bqIPb4U2PMO4D7uv3WD/4CQfryL8V1U53B1eMbnOUZNidxNueFJCmDTGGVz9cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehIhFw0g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB56606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehIhFw0g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E08481F00936;
	Wed, 16 Dec 2026 03:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391425;
	bh=Rn4HNm6xhawC2DRELrhEyTNrWAUDOQcsn7Wd3n9Ebdc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ehIhFw0gNV5uLeh5cQ5cUPbxLzNR86tiAxzmHWB+iQ2n0kBFTa8jtnL6WR7JIegM7
	 WeVXjSYXb255t7UAKm4xKuvtweeIoi42VSeDAXyPUS5jcW6mXUWSfAWfX76dvGPjJc
	 6QbkRXzXFpa52wHklLrzVjMlIa9elk1aIOlgrWr1nWwWvJqpqa8yfgo8xAH40FtdrI
	 dJzZBQrAbtH4B2x2xcN2SIFnc75vgChRfJqqLTNwPQNHrZ3SBfwQ+Stq+LQ6eS4soT
	 dL6H2bNiHVMsvj4syzJoPlC6T4ru8kXyL6c6HMzZ7gLR0oqKFvdcACBVXiHAs8GTMT
	 MxDvIP1+8qnBA==
Message-ID: <sashiko-outbox-271958@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/13] ALSA: jockey3: Add PCM capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216031214.1454822-5-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
 <20261216031214.1454822-5-fvdpol@gmail.com>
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
Date: Wed, 16 Dec 2026 03:23:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] ALSA: jockey3: short capture URBs bypass consecutive-error limit
- [Low] ALSA: jockey3: ploytec_decode_s24_3le() doc contradicts channel
  layout
- [Low] ALSA: jockey3: redundant locking and wake_up() in
  jockey3_capture_callback()
--

commit 0a3309ec3f24749ac7cb2765796092cc03244a9e
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add PCM capture

This commit adds 6-channel 24-bit PCM capture support and the Ploytec
bit-plane decoder for the Reloop Jockey 3 driver, wiring the existing
capture URB completion handler into the ALSA capture stream.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index 07698d4cc8e46..49eac7c10a16b 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> @@ -556,11 +613,39 @@ static void jockey3_capture_callback(struct urb *ur=
b)
>  	if (unlikely(jockey3_is_disconnected(chip)))
>  		return;
> =20
> -	ret =3D 0;
> +	if (data_valid && unlikely(urb->actual_length < PLOYTEC_PKT_SIZE)) {
> +		dev_err_ratelimited(&chip->intf0->dev,
> +				    "Capture URB too small: %u; required at least %d\n",
> +				    urb->actual_length, PLOYTEC_PKT_SIZE);
> +		data_valid =3D false;
> +	}

[Severity: Low]
Should short capture packets count toward urb_stream->consec_errors?

jockey3_init_capture_urbs() does not set URB_SHORT_NOT_OK, so short bulk IN
transfers arrive with urb->status =3D=3D 0.  Clearing data_valid without ca=
lling
jockey3_urb_error_give_up() leaves consec_errors below JOCKEY3_MAX_URB_ERRO=
RS,
so persistent short packets resubmit all capture URBs forever in softirq.

Routing short packets through jockey3_urb_error_give_up() would bound the
retries the same way as transport errors.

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
> +
>  		/* Resubmit or stop, as in jockey3_playback_callback() */
>  		if (!urb_stream->stopping && !jockey3_is_disconnected(chip) &&
>  		    urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {

[Severity: Low]
Does jockey3_capture_callback() need to drop and re-acquire urb_stream->lock
on every completion, or call wake_up() unconditionally?

Because jockey3_process_in_packet() finishes all substream and dma_area
accesses under the first lock, substream is only used outside the lock when
period_elapsed is true.  Idle and non-period-boundary completions can
resubmit in one lock section without touching callbacks_active.

When callbacks_active does drop to zero, wake_up(&urb_stream->drain_wait)
takes drain_wait.lock on every active URB even with no waiter.  Guarding it
with waitqueue_active(&urb_stream->drain_wait) under urb_stream->lock avoids
that extra lock acquisition in the common case.

[ ... ]

> diff --git a/sound/usb/jockey3/ploytec_codec.c b/sound/usb/jockey3/ployte=
c_codec.c
> index 2c431853b8434..6cbbc26ac5cac 100644
> --- a/sound/usb/jockey3/ploytec_codec.c
> +++ b/sound/usb/jockey3/ploytec_codec.c

[ ... ]

> @@ -85,6 +85,55 @@ static inline void ploytec_encode_s24_3le(u8 *dest, co=
nst u8 *src)
>  	}
>  }
> =20
> +/**
> + * ploytec_decode_s24_3le() - Decode 64-byte Ploytec frame to 6-channel =
S24_3LE
> + * @dest: 18-byte destination buffer (6 channels * 3 bytes)
> + * @src: 64-byte source buffer
> + *
> + * Ploytec Bit-Plane Interleaving (Capture):
> + * Similar to encoding, the capture path interleaves 3 pairs of channels
> + * into bit-planes (bit 0, 1, and 2 of each byte).
> + * - Bytes 0x00-0x17: Pair 1 (bits 0,1,2)
> + * - Bytes 0x20-0x37: Pair 2 (bits 0,1,2)
> + */
> +static inline void ploytec_decode_s24_3le(u8 *dest, const u8 *src)

[Severity: Low]
The kernel-doc comment here says bytes 0x00-0x17 carry Pair 1 and bytes
0x20-0x37 carry Pair 2, which contradicts the decoder below.  Bytes 0x00-0x=
17
actually carry the odd channels (1, 3, 5) and bytes 0x20-0x37 carry the even
channels (2, 4, 6), matching ploytec_encode_s24_3le().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031214.1454=
822-1-fvdpol@gmail.com?part=3D4
