Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273419;
	b=z3Utz2LCSA0R5kMz14PiqbpPJ3gk6/ztZbEjUekex7hIzwCzkqCRQBsJbRHgAUQeNe2t
	 KkFF3UON2aNkP6WO7JnZzAkVwJu2E5hH3kYTszer8ZQNBOmSgUhvFxiHLD69/9dpe5tG5
	 //mKtwB2FU64YivBxto1L3wGKEme1IW0aiIv6kDNamJHNHsFLTS3qUZacpa9Y6deIyh0y
	 4lCknWFZMmocq1h1t2hcipcAda2riFomJ5LOy1YNVQvIeKQZmvKZ5qMvzPvSbAiuPXQrK
	 1ZuUNfL6B7K+LpLFXPFEskXFYkiumhx91LDDNwuSsuoJDy8hpp3KP62gyNsuQaLOU8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273419;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UEOEdPiUxSCLV+6/PvuOzB8+GsPUwlBp2MVh8hzpays=;
	b=pKv507cnBpER4MqWCFy8J0mcj5wDwlp6cQRPOw9xYkEHmE1BHCqXNBBEmsGMdfqLm2WW
	 2L3FqAY6au8MO9M1wuj9x+cscIwHQIcKxSsliqgnpjBg8a5Wfyls0q+AHJ3EmcMFHbT/G
	 1uvotFv7BdgQgVEtSQEEIaDoOGE+hVsdGSuiQi5bOQhYk+BtGd3M9XfBjQHftE/fwjq2+
	 juZbqXrmHbccgNZeEd6za1Bsam/zEXVF7EscMrkg/1gMtpr7pqfDjycE7zoa5QdpGpIkX
	 QAj9xYsV3mOXDVmfzv1X0GcorUpdcvd41S3X1BCZTjLAa/jqXqHY4ZpwjgZq3tr/1Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6n8GbxU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A035A606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6n8GbxU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6536E1F01564;
	Mon, 14 Dec 2026 18:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273419;
	bh=UEOEdPiUxSCLV+6/PvuOzB8+GsPUwlBp2MVh8hzpays=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D6n8GbxUFBTgA0eX4ll1aIUC6rxDl8AInRinDpZ2j0ijXfJ1jVQLNl3qghvB5vImJ
	 ei42WpoGADX/SuHzpgfDnQimNkXr5c8wHX92oPXZ3McbkkgfU692wMKbWDEu6JkesJ
	 MTdNFGVBVDnqLSkhlertr+9PObWJ6ZPamEKeNk9JpRWcmDlIvh2PLL2imxdFLkZoJU
	 sn/rnmFXmWsPhw0y4aN7is0bKOiRPTkUjjawZ3XHtk/WZWOrb7mAmuK003GLPbEqJN
	 FaAt8AV4WtL/MUdPQO3sSnb4ixRmxW4yQcV+ekzy3Wrvf1zUmeyiepLsdWcgEr43/e
	 t4G/gtHLW+QVQ==
Message-ID: <sashiko-outbox-269261@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 07/13] ALSA: jockey3: Coalesce several packets into
 one URB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214182100.412414-8-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
 <20261214182100.412414-8-fvdpol@gmail.com>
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
Date: Mon, 14 Dec 2026 18:36:59 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ALSA: jockey3: live playback N change causes 8x drain XRUNs and
  stalls
- [Medium] ALSA: jockey3: lowering capture N drops frames in
  jockey3_capture_callback()
- [Medium] ALSA: jockey3: coalescing at fixed N_URBS inflates playback
  latency 8x
- [Medium] ALSA: jockey3: 8x IRQ-off spinlock hold and idle memset under
  lock
- [Low] ALSA: jockey3: unused write-only n_shift field in
  jockey3_pcm_urb_stream
- [Low] ALSA: jockey3: signed %d format used for u32 urb->actual_length
--

commit e7ab24bdcc7b4a7c5d0c89504a95a6740dd7c505
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Coalesce several packets into one URB

This commit coalesces up to eight 512-byte Ploytec packets into each
playback and capture bulk URB.  .hw_params chooses the packet count per
direction from the requested period size, and each URB adopts the new
transfer length at its next resubmission without tearing down the ring.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index 8c205cb02c234..f4563a824775c 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> @@ -145,6 +147,36 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " sound=
card.");
> =20
>  #define JOCKEY3_N_URBS 8
> =20
> +/*
> + * Maximum Ploytec packets per URB ("N"), per direction. Several packets=
 are
> + * coalesced into one USB bulk transfer to cut the completion-interrupt =
rate
> + * (rationale and measurements in re/streaming_overhead.md).

[ ... ]

> +#define JOCKEY3_PLAYBACK_N	8
> +#define JOCKEY3_CAPTURE_N	8
> +
> +#define JOCKEY3_PLAYBACK_XFER_SIZE	(JOCKEY3_PLAYBACK_N * PLOYTEC_PKT_SIZ=
E)
> +#define JOCKEY3_CAPTURE_XFER_SIZE	(JOCKEY3_CAPTURE_N * PLOYTEC_PKT_SIZE)

[Severity: Medium]
Does keeping JOCKEY3_N_URBS at 8 while coalescing up to 8 packets per URB
inflate steady-state playback latency by 8x?

With JOCKEY3_PLAYBACK_N at 8, any playback stream with period_size >=3D 80
frames (including low-latency 96- or 128-frame periods) selects n_pkts =3D =
8.
Because all 8 playback URBs are pre-filled and queued serially on EP 0x05,
the USB ring now buffers 640 frames (14.51 ms at 44.1 kHz) instead of 80
frames (1.81 ms).  jockey3_pcm_pointer() does not report this buffering via
runtime->delay either, leaving 14.51 ms of playback latency hidden from
userspace audio servers.

[ ... ]

> @@ -173,6 +206,12 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " sound=
card.");
>   *	successful completion while below JOCKEY3_MAX_URB_ERRORS, and by
>   *	jockey3_start_urbs(). Once it reaches the limit the direction has giv=
en
>   *	up: no URB of it is resubmitted, successful or not, until the next st=
art.
> + * @n_shift: log2 of the Ploytec packets per URB ("N") the next resubmis=
sion
> + *	will carry, in [0, 3]; @lock. Set by jockey3_pcm_hw_params() from the
> + *	period size and reset to the default by jockey3_pcm_close(), so an id=
le
> + *	direction never runs at a stale N. Each URB picks the value up at its
> + *	next resubmission; see JOCKEY3_PLAYBACK_N.
> + * @n_pkts: 1 << @n_shift, mirrored for loop bounds; @lock
>   */
>  struct jockey3_pcm_urb_stream {
>  	struct snd_pcm_substream *substream;
> @@ -188,6 +227,8 @@ struct jockey3_pcm_urb_stream {
>  	wait_queue_head_t drain_wait;
>  	bool stopping;
>  	unsigned int consec_errors;
> +	u8 n_shift;
> +	u8 n_pkts;
>  };

[Severity: Low]
Is urb_stream->n_shift ever read anywhere?

It is initialized in jockey3_probe() and updated via WRITE_ONCE() in
jockey3_pcm_set_n() and jockey3_pcm_close(), while all consumers read
urb_stream->n_pkts directly.  Keeping n_shift local to jockey3_pcm_set_n()
would drop the dead field and avoid maintaining the hardcoded [0, 3] range
in the kernel-doc comment.

[ ... ]

> +		} else if (unlikely(urb->actual_length % PLOYTEC_PKT_SIZE)) {
> +			/*
> +			 * A short trailing partial packet: use the
> +			 * complete ones and drop the rest, but this should
> +			 * not happen on firmware behaving as described above
> +			 * -- log it once so a change in device behavior is
> +			 * visible instead of silently discarded audio.
> +			 */
> +			dev_warn_once(&chip->intf0->dev,
> +				      "Capture URB length %d not a multiple of %d, using %d packet(s=
)\n",
> +				      urb->actual_length, PLOYTEC_PKT_SIZE, n_pkts);
> +		}

[Severity: Low]
Should this format urb->actual_length with %u instead of %d?  struct urb
defines actual_length as u32 (the dev_err_ratelimited() just above has the
same mismatch).

[ ... ]

> @@ -632,7 +695,21 @@ static void jockey3_capture_callback(struct urb *urb)
>  			active =3D true;
>  			substream =3D urb_stream->substream;
> =20
> -			period_elapsed =3D jockey3_process_in_packet(chip, urb->transfer_buff=
er);
> +			/*
> +			 * No more than the N this direction runs at now. A URB
> +			 * still in flight from before jockey3_pcm_set_n() lowered
> +			 * N carries more packets than a period may hold: taking
> +			 * them all could cross several period boundaries, which
> +			 * the OR'd period_elapsed reports as one, or wrap a
> +			 * buffer smaller than the URB within one callback. Only
> +			 * the first few completions of a stream at a lower N are
> +			 * affected, and they lose the excess.
> +			 */
> +			n_pkts =3D min_t(int, n_pkts, urb_stream->n_pkts);
> +
> +			for (sp =3D 0; sp < n_pkts; sp++)
> +				period_elapsed |=3D jockey3_process_in_packet(chip,
> +					urb->transfer_buffer + sp * PLOYTEC_PKT_SIZE);
>  		}
>  	}

[Severity: Medium]
Does clamping n_pkts here cause a silent frame-loss regression on every
low-latency capture start?

jockey3_probe() and jockey3_pcm_close() always arm the idle capture ring at
JOCKEY3_CAPTURE_N (8), so all 8 in-flight URBs carry 8 packets (64 frames)
when userspace opens capture with period_size < 64 frames.  Because
jockey3_pcm_set_n() lowers urb_stream->n_pkts without draining the ring,
the first up to 8 completions silently discard up to 7 trailing packets per
URB (up to 448 of 512 frames over 11.61 ms at N=3D1) and slow period wakeups
by up to 8x.

[ ... ]

>  	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
> +		submit_pkts =3D urb_stream->n_pkts;
> +
>  		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS)
>  			urb_stream->consec_errors =3D 0;
> =20
> @@ -737,9 +835,12 @@ static void jockey3_playback_callback(struct urb *ur=
b)
>  			active =3D true;
>  			substream =3D urb_stream->substream;
> =20
> -			period_elapsed =3D jockey3_process_out_packet(chip, buf);
> +			for (sp =3D 0; sp < submit_pkts; sp++)
> +				period_elapsed |=3D jockey3_process_out_packet(chip,
> +					buf + sp * PLOYTEC_PKT_SIZE);
>  		} else {
> -			jockey3_silence_out_packet(buf);
> +			for (sp =3D 0; sp < submit_pkts; sp++)
> +				jockey3_silence_out_packet(buf + sp * PLOYTEC_PKT_SIZE);
>  		}
>  	}

[Severity: Medium]
Can running up to 8 packets of codec work and idle silence memset inside
spinlock_irqsave(&urb_stream->lock) degrade interrupt latency and lock
contention?

Based on the armhf benchmarks in ploytec_codec.c, encoding 80 playback
frames now holds local IRQs off for ~28.7 us, and the matching loop in
jockey3_capture_callback() holds them off for ~48.8 us across 64 frames,
increasing contention with jockey3_pcm_pointer() and jockey3_pcm_trigger().
In addition, the idle else branch memsets 3840 bytes of the callback-owned
URB buffer under urb_stream->lock at ~551 Hz even though the MIDI/sync loop
immediately below writes to buf without holding the lock; moving the
silence loop outside the lock conditioned on !active would avoid that
IRQ-off memset.

[ ... ]

> +/**
> + * jockey3_pcm_set_n() - choose and arm this direction's packets per URB
> + * @chip: driver state
> + * @substream: the substream hw_params was just called for
> + * @hw_params: the negotiated parameters
> + *
> + * Chooses how many Ploytec packets each USB bulk URB on this direction
> + * carries, called "N" below for brevity: the largest power of two with
> + * N * pkt_bytes <=3D period_bytes. A big period gets the full coalescing
> + * saving, a tiny one falls back to N=3D1 automatically via .period_byte=
s_min.
> + * Takes effect without tearing the URB ring down (see JOCKEY3_PLAYBACK_=
N for
> + * why that is possible): each URB on this direction picks up the new N =
at its
> + * own next resubmission, so the ring turns over onto it within at most
> + * JOCKEY3_N_URBS completions. Until it has, jockey3_capture_callback() =
takes no
> + * more than the new N packets from each URB.
> + */
> +static void jockey3_pcm_set_n(struct jockey3_chip *chip, struct snd_pcm_=
substream *substream,
> +			      struct snd_pcm_hw_params *hw_params)
> +{
> +	struct jockey3_pcm_urb_stream *urb_stream =3D
> +		jockey3_get_pcm_urb_stream(chip, substream->stream);
> +	unsigned int period_bytes =3D params_period_bytes(hw_params);
> +	bool is_playback =3D substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK;
> +	unsigned int pkt_bytes =3D is_playback ?
> +		PLOYTEC_PLAYBACK_FRAMES * PLOYTEC_PLAYBACK_PCM_FRAME_SIZE :
> +		PLOYTEC_CAPTURE_FRAMES * PLOYTEC_CAPTURE_PCM_FRAME_SIZE;
> +	unsigned int max_n =3D is_playback ? JOCKEY3_PLAYBACK_N : JOCKEY3_CAPTU=
RE_N;
> +	unsigned int n =3D max(period_bytes / pkt_bytes, 1U);
> +	u8 n_shift =3D clamp_t(u8, ilog2(n), 0, ilog2(max_n));
> +
> +	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
> +		WRITE_ONCE(urb_stream->n_shift, n_shift);
> +		WRITE_ONCE(urb_stream->n_pkts, 1 << n_shift);
> +	}
> +
> +	dev_dbg(&chip->intf0->dev, "hw_params: %s using %u packet(s)/URB (perio=
d_bytes=3D%u)\n",
> +		is_playback ? "playback" : "capture", 1U << n_shift, period_bytes);
> +}

[Severity: High]
Can changing playback n_pkts live here trigger immediate playback XRUNs
when N increases and startup stalls when N decreases?

Each in-flight playback URB completes at the hardware cadence of the length
it was submitted with, not the new n_pkts.  If hw_params increases playback
from N=3D1 to N=3D8 while 1-packet URBs are still queued (for example on a
same-rate reconfiguration or a reopen within 1.81 ms of close), each
retiring 1-packet URB still completes every 10 frames (0.227 ms), but
jockey3_playback_callback() pulls 8 packets (80 frames) per completion from
runtime->dma_area.  That drains 640 frames in 1.81 ms (8x real time) and
triggers an immediate -EPIPE XRUN in snd_pcm_update_state() for any valid
buffer smaller than 640 frames (such as 2 periods of 128 or 256 frames).

Conversely, when a small-period stream lowers playback N from the idle
default of 8, 8 already-queued N=3D8 silence URBs (14.51 ms) remain ahead in
the host controller, delaying audio output by 14.51 ms and pacing period
wakeups at N/8 speed until they drain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182100.4124=
14-1-fvdpol@gmail.com?part=3D7
