Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391563;
	b=C2M605dheL6dWD2/u31vrWl8Ybu1u3h7U66/+btFLsJQTOa2sRF8LS9TYKnbwiuL+tvK
	 LYmzLxyPagDrQDi1zYUYSA2v9uWOUGB6aljKvYxs0Dk7qdegFjCWK4+JNJfjGXZuasXDK
	 F7fz0Yr8iHEs05hZyB3M4HRXw4PrKMPPXOnbSd3rWjx36sfubriDNQU3Dgy0YC75v8p/1
	 9t7ykyMe134oyzxKwx6nZSPScWXsuq6NZGsIo/6fVaqWzyWPR78WYD2+nn2z+y7LtmhFc
	 pc/VqUeol7KBH0lvucbB60EJFTGh1+kgCLbr7glixYPdzoMn6CjxlhddJZncaxX1w9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WwN1R3JziFv7PauunnXin72VM4XJkNOvHuzXUW2h+tQ=;
	b=nDzi56PeCZehjRkqqMqoaaqVWeCuj53N0MgMZzniWTTJ3ZwPZJvsN94AJOneAPCOuhB2
	 kCy6nV+lNdPeEXWFob/jC8nBtK6uoZD//n8HXdzs9h4+Sp3HnCYT6dEegWV97xuhvGOiM
	 oWwqRCEsB639Ztgru/+PdDsAnnDgT4fOVW6ZI/de0kA66kenT7ws1kctv5i2rmaFLfTtl
	 2WQaVVZLzSMi0z7ca1n6PAlZX5n+WVoqiSU99tn6EiDu21ucWr5iaj+Z+E7xjQygOKVDd
	 +Q7ytpSTiI1EVFrzs3B9Zp77kgctKadTfkpinnIyUFH7N7VjfHbw3Xz8KRnIl8d6iJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUjBaWlA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15AD606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUjBaWlA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A96081F00936;
	Wed, 16 Dec 2026 03:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391562;
	bh=WwN1R3JziFv7PauunnXin72VM4XJkNOvHuzXUW2h+tQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FUjBaWlA2QkARmSNN4s27/P4d+xV4QqFwxrTY5uYB2d1YyqMRnURCvkgAS5Eg4SnZ
	 6VFbE8eip2+6cVEqEvKFMJg8xDdhK6vS11uoDms/CYw2GRnO/zlWpWyELbNKCiOl0E
	 D2Ip1pIaWOkn/+QQFNS6SrvTF0RslxwdjW9/CjPWyW5oB0qhFpsJHSeN4So/FntfQA
	 jxdD5kx5S4Su7ig+9Ox6RfjRbqjWimx4LvJC2LlqcPXFqoDn9ose4HbhVteCiRhsmx
	 RajRSx48mo1WcmuC4cTM4lBjeTk9RrMm1rYkgwTRDhnU1811qejhPo6mkjV8KQgtav
	 LYdxXc+ITx0HA==
Message-ID: <sashiko-outbox-271972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/13] ALSA: jockey3: Coalesce several packets into
 one URB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216031214.1454822-8-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
 <20261216031214.1454822-8-fvdpol@gmail.com>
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
Date: Wed, 16 Dec 2026 03:26:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: jockey3: jockey3_urb_at_current_n() fails to drain
  mixed-N URB rings
- [Medium] ALSA: jockey3: multi-packet codec loops hold urb_stream->lock
  with IRQs off
--

commit 16dc1ad91c059d75c4f330f48640054b5f42cf63
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Coalesce several packets into one URB

This commit allows each bulk URB to carry up to eight 512-byte Ploytec
packets, selecting the packet count per direction in .hw_params based on
the requested period size and updating transfer_buffer_length on
resubmission without tearing down the URB ring.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index a1a83a1ceb24e..8a6dfedbea59c 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> @@ -583,16 +622,40 @@ static bool jockey3_urb_error_give_up(struct jockey=
3_chip *chip,

[ ... ]

> +static bool jockey3_urb_at_current_n(const struct urb *urb,
> +				     const struct jockey3_pcm_urb_stream *urb_stream)
> +{
> +	return urb->transfer_buffer_length =3D=3D urb_stream->n_pkts * PLOYTEC_=
PKT_SIZE;
> +}

[Severity: Medium]
Can jockey3_urb_at_current_n() let a stream start moving PCM data while
mismatched-length URBs are still queued behind it in the ring?

Because jockey3_urb_at_current_n() only compares the completing URB's
length against the current n_pkts, a non-monotonic transition (A -> B -> A)
within one ring turnover leaves URBs of length A ahead of URBs of length B.
For example, closing a small-N stream resets n_pkts to 8 in
jockey3_pcm_close() while the ring stays live, and reopening at the same
small N before all 8 URBs turn over hits this sequence:

userspace                           URB completion
jockey3_pcm_close()
  urb_stream->n_pkts =3D 8
                                    URB 0..k-1 complete (len =3D 512)
                                      resubmit at len =3D 4096
open() -> jockey3_pcm_hw_params()
  jockey3_pcm_set_n() -> n_pkts =3D 1
prepare() -> trigger(START)
                                    URB k..7 complete (len =3D 512)
                                      jockey3_urb_at_current_n() =3D=3D true
                                      moves PCM data, advances dma_off
                                    URB 0..k-1 complete (len =3D 4096)
                                      jockey3_urb_at_current_n() =3D=3D fal=
se
                                      <-- silence injected / frames dropped

Once the trailing 4096-byte URBs complete mid-stream, playback injects
silence and stalls dma_off behind the initial audio, while capture silently
drops live audio frames.

Separately, jockey3_playback_callback() snapshots submit_pkts from
urb_stream->n_pkts before dropping urb_stream->lock and reuses it at
resubmit, so a concurrent jockey3_pcm_set_n() can leave that URB
resubmitted at the old length behind newer URBs.

Tracking a monotonic generation counter incremented on every n_pkts change,
stamped onto each URB on submission under urb_stream->lock, would ensure
PCM data only flows once the ring has turned over to the current epoch.

[ ... ]

> @@ -629,12 +713,15 @@ static void jockey3_capture_callback(struct urb *ur=
b)
> =20
>  		if (data_valid && !urb_stream->consec_errors &&
>  		    !urb_stream->stopping &&
> -		    urb_stream->running && urb_stream->substream) {
> +		    urb_stream->running && urb_stream->substream &&
> +		    jockey3_urb_at_current_n(urb, urb_stream)) {
>  			urb_stream->callbacks_active++;
>  			active =3D true;
>  			substream =3D urb_stream->substream;
> =20
> -			period_elapsed =3D jockey3_process_in_packet(chip, urb->transfer_buff=
er);
> +			for (sp =3D 0; sp < n_pkts; sp++)
> +				period_elapsed |=3D jockey3_process_in_packet(chip,
> +					urb->transfer_buffer + sp * PLOYTEC_PKT_SIZE);
>  		}
>  	}

[Severity: Medium]
Does running the multi-packet transcode loop under urb_stream->lock hold
the spinlock with interrupts disabled for too long?

Both jockey3_capture_callback() and jockey3_playback_callback() now run up
to eight iterations of jockey3_process_in_packet() or
jockey3_process_out_packet() inside
scoped_guard(spinlock_irqsave, &urb_stream->lock).  When a stream uses
periods large enough to select N=3D8 (at least 64 capture frames or 80
playback frames), this multiplies contiguous IRQ-off hold time by up to 8x:
about 30 us for 64 capture frames and 19 us for 80 playback frames on armhf
per the benchmarks in ploytec_codec.c (and over 200 us with
CONFIG_SND_USB_JOCKEY3_REFERENCE_CODEC).

That increases worst-case IRQ latency on the completion CPU and extends
spin-wait contention for jockey3_pcm_pointer() and jockey3_pcm_trigger(),
which acquire urb_stream->lock under snd_pcm_stream_lock.  Since
callbacks_active already pins substream and runtime->dma_area across the
safe zone and the callback exclusively owns urb->transfer_buffer, could the
codec work be moved outside urb_stream->lock?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031214.1454=
822-1-fvdpol@gmail.com?part=3D7
