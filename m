Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410419;
	b=amKhgKzRtpRqAMaA6f9zsZG5qLNcst7Qz9AuYHsC0QX0DDCuKmKIj5fDOhaOUyHjkEiY
	 pecDKerSC9JnqPXZ19mVLZSEgZucW5XHmEvakdwCzMxF2m9vbavwi0QggCWa+LxB+sKny
	 Q/VHTt0FotayuZz9IZ8qvnqVfSPl93HVEPEBUcgkvHA7IuBD+weVX4TDqkAV6hnYRGZgu
	 HxG4axCUeNJ1s2hpP0x3dYtiKzqxjY68Rfdn2+wi8bh4kbmNK66XNeymtsD3WDPLpxZwC
	 jFQdjo53Uhc4cYZIx/7LmWIOFXDISKyiDF9oJJ0jlP0gHHbdSNDnf+0XFMiX9ktSgfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410419;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jct64YDd04cpP4NKNHWBCqdtUfWB6zhoWfnS+dzIeUo=;
	b=PAsXlbsd705SfgVq+O3e3LntuZGIbCt3tCYAf2rpoJiGgrPLcnHzJCoSHhig4RiqfXYg
	 FN7O0qT5huhXhoroMa9i6AjTsLOWu2e31PoHoLEM++pqyPcnCTWWYMtASA8XKmDBocu1m
	 ktxQlIImrxJYgz1SWG7G5c0NGc4sfvbgW6QMUMOeny179HHPEHlfitkT7zzqx0nJUkNeF
	 u1dge4O4Tdd6p4kgtHvv/ZJRJMjq/ON98fyCc/yuHIwmkP551hHeq7hZ6wDK6cefX8axF
	 SJpCWw4vNDFux1eyEuuYx95/TgAPew76uRar69xOM5/JJYOlaS0noex9ZeStrMdheVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGWxtBhp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5887606A31F
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 22:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGWxtBhp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BE231F000D9;
	Sun, 27 Dec 2026 22:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798410419;
	bh=Jct64YDd04cpP4NKNHWBCqdtUfWB6zhoWfnS+dzIeUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iGWxtBhp0u6CvXpvmuwsIcx9pyqHlxuCUvelgEnFvhhhbihp+0JDiJpPcWHvAo1UV
	 PpTrNPr8TOomjEO8XSJ1qCzyC8euMej8oCviWCYZfakpl1wI/iLAl4fOPmQWTUKQBp
	 +/aBULEXtcPq3g/XBwQQvofSrpFe1bA1sHavSadBfkeTHpfEW1zcff7+Ax1Fzse74P
	 W9nBjRR++SRPaopaLVevuUK60sV78t/ztay4rI4Pwr7EvWEQeHsoHVtolGZfS+xujk
	 ntTy1HcTnGcd6KD7EE8xDUf9xaoaIFCq0/Lc//uXUHTGbH9DEOxZqm44ItjAUb5OAl
	 T68dc7GtgFtcQ==
Message-ID: <sashiko-outbox-289832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9] ALSA: usb-audio: Add native DSD support for SMSL T1
 (CM6632A)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Lysyy" <zeleny@mail.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227220730.95900-1-zeleny@mail.ru>
References: <20261227165912.30701-1-zeleny@mail.ru>
 <20261227220730.95900-1-zeleny@mail.ru>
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
Date: Sun, 27 Dec 2026 22:26:58 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ALSA: usb-audio: set_sample_rate_v2v3() checks GET_CUR
  against un-halved rate
- [Medium] ALSA: usb-audio: clock_ref rate mismatch with halved CM6632A
  DSD bus rate
- [Medium] ALSA: usb-audio: unbounded negative dsd_frame_carry on
  1-frame DSD packets
- [Medium] ALSA: usb-audio: pre-carry clamp drops odd frame in
  implicit-fb DSD sizing
- [Low] ALSA: usb-audio: maxframesize < 2 stalls playback or emits
  zero-frame packets
- [Low] ALSA: usb-audio: byte-wise ring-wrap copy in
  fill_playback_urb_cm6632a_dsd()
--

commit 0786553e873729c35401cecb1dbaea1abfd0eaa9
Author: Andrey Lysyy <zeleny@mail.ru>

ALSA: usb-audio: Add native DSD support for SMSL T1 (CM6632A)

This commit adds a QUIRK_FLAG_DSD_CM6632A quirk and enables it for the
SMSL T1 DAC (0x0d8c:0x0062) to support native DSD_U32_LE playback on
interface 1 altsetting 4.  It halves the programmed bus sample rate,
quantizes outbound packet sizes to even frame counts, and repacks 32-bit
interleaved DSD words into 64-bit per-channel blocks.

> diff --git a/sound/usb/clock.c b/sound/usb/clock.c
> index 74f9923e50158..6bd3049c23eef 100644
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
Can set_sample_rate_v2v3() skip SET_CUR when QUIRK_FLAG_DSD_CM6632A is
enabled without QUIRK_FLAG_ALWAYS_SET_RATE?

Because snd_usb_cm6632a_dsd_bus_rate() is only called inside
snd_usb_set_sample_rate_v2v3(), set_sample_rate_v2v3() compares prev_rate
from get_sample_rate_v2v3() against the un-halved ALSA rate.  Switching
from 88200 Hz PCM to DSD64 (88200 Hz nominal, 44100 Hz bus clock) matches
prev_rate =3D=3D rate and jumps past snd_usb_set_sample_rate_v2v3(), leaving
the hardware clock at 2x speed.

Even with QUIRK_FLAG_ALWAYS_SET_RATE set, the cur_rate !=3D rate check in
set_sample_rate_v2v3() compares the halved bus rate against the un-halved
nominal rate and logs a spurious mismatch on every DSD setup.  Comparing
against snd_usb_cm6632a_dsd_bus_rate() in set_sample_rate_v2v3() would
avoid both issues.

[Severity: Medium]
Does halving the bus rate only in snd_usb_set_sample_rate_v2v3() break
shared clock_ref tracking?

update_clock_ref_rate() stores the un-halved ep->cur_rate in clock->rate,
and init_sample_rate() returns early when !clock->need_setup, bypassing
both bus-rate halving and QUIRK_FLAG_ALWAYS_SET_RATE.  When implicit
feedback is active, snd_usb_pcm_prepare() prepares subs->sync_endpoint
before subs->data_endpoint; the capture sync endpoint does not match
snd_usb_is_cm6632a_dsd(), so it programs the un-halved rate and clears
clock->need_setup, causing the DSD data endpoint to skip its halved
SET_CUR and leaving the clock at 2x speed.

For concurrent streams sharing the same clock source, hw_rule_rate() also
constrains sibling PCM streams to the un-halved clock->rate rather than
the actual bus clock.

[ ... ]

> diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
> index 4e92c4db9c48d..a3dd9845d89c9 100644
> --- a/sound/usb/endpoint.c
> +++ b/sound/usb/endpoint.c

[ ... ]

> @@ -221,6 +269,20 @@ int snd_usb_endpoint_next_packet_size(struct snd_usb=
_endpoint *ep,
> =20
>  	packet =3D ctx->packet_size[idx];
>  	if (packet) {
> +		if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
> +			int maxf =3D ep->maxframesize & ~1U;
> +			int total, aligned;
> +
> +			if (maxf < 2)
> +				return -EINVAL;

[Severity: Low]
What happens if snd_usb_endpoint_next_packet_size() returns -EINVAL here?

prepare_playback_urb() breaks out of its packet loop on any negative count
and returns -EAGAIN when no frames were queued.  On the implicit-feedback
path, snd_usb_queue_pending_output_urbs() has already dequeued the
packet_info, treats -EAGAIN as temporary, and pushes the URB back onto
ready_playback_urbs, stalling playback instead of reporting XRUN.

synced_next_packet_size() and next_packet_size() also lack a maxframesize
< 2 check and return 0-frame packets.  Rejecting ep->maxframesize < 2 for
CM6632A DSD in snd_usb_endpoint_set_params() would fail hw_params cleanly
for all packet-sizing paths.

> +			guard(spinlock_irqsave)(&ep->lock);
> +			total =3D min_t(int, packet, maxf) + ep->dsd_frame_carry;

[Severity: Medium]
Does clamping packet to even maxf before adding ep->dsd_frame_carry drop
an odd frame?

snd_usb_handle_sync_urb() bounds packet_size[] by ep->maxframesize.  When
ep->maxframesize is odd (for example 13 frames) and an inbound capture
packet carries ep->maxframesize frames, min_t(int, packet, maxf) truncates
it to 12 before carry accounting, permanently discarding the 13th frame
instead of carrying it into a following smaller packet and causing sample
drift between capture and playback.

> +			aligned =3D clamp(round_down(total, 2), 2, maxf);
> +			if (avail && aligned >=3D avail)
> +				return -EAGAIN;
> +			ep->dsd_frame_carry =3D total - aligned;
> +			return aligned;
> +		}

[Severity: Medium]
Can ep->dsd_frame_carry grow arbitrarily negative on repeated 1-frame
implicit-feedback packets?

With aligned clamped to at least 2, each 1-frame packet from
snd_usb_handle_sync_urb() emits 2 frames and decrements
ep->dsd_frame_carry by 1 without bound.  2-frame packets cannot repay the
negative carry, pinning subsequent packets to 2 frames and causing stream
rate drift or underruns; sustained 1-frame packets eventually underflow
signed int ep->dsd_frame_carry past INT_MIN.

[ ... ]

> diff --git a/sound/usb/pcm.c b/sound/usb/pcm.c
> index d4db7ac8bcf0e..85c5bc01c31f6 100644
> --- a/sound/usb/pcm.c
> +++ b/sound/usb/pcm.c
> @@ -1473,6 +1473,52 @@ static inline void fill_playback_urb_dsd_dop(struc=
t snd_usb_substream *subs,
>  	urb_ctx_queue_advance(subs, urb, queued);
>  }
> =20
> +static void fill_playback_urb_cm6632a_dsd(struct snd_usb_substream *subs,
> +					  struct urb *urb, unsigned int bytes)
> +{
> +	struct snd_pcm_runtime *runtime =3D subs->pcm_substream->runtime;
> +	const u8 *src =3D runtime->dma_area;
> +	u8 *buf =3D urb->transfer_buffer;
> +	unsigned int i, ofs =3D subs->hwptr_done;
> +
> +	if (WARN_ON_ONCE(runtime->channels !=3D 2))
> +		return;
> +
> +	for (i =3D 0; i + 16 <=3D bytes; i +=3D 16) {
> +		u8 tmp[16];
> +		int b;
> +
> +		for (b =3D 0; b < 16; b++) {
> +			tmp[b] =3D src[ofs];
> +			if (++ofs >=3D subs->buffer_bytes)
> +				ofs =3D 0;
> +		}
> +		buf[i + 0] =3D tmp[0];
> +		buf[i + 1] =3D tmp[1];
> +		buf[i + 2] =3D tmp[2];
> +		buf[i + 3] =3D tmp[3];
> +		buf[i + 4] =3D tmp[8];
> +		buf[i + 5] =3D tmp[9];
> +		buf[i + 6] =3D tmp[10];
> +		buf[i + 7] =3D tmp[11];
> +		buf[i + 8] =3D tmp[4];
> +		buf[i + 9] =3D tmp[5];
> +		buf[i + 10] =3D tmp[6];
> +		buf[i + 11] =3D tmp[7];
> +		buf[i + 12] =3D tmp[12];
> +		buf[i + 13] =3D tmp[13];
> +		buf[i + 14] =3D tmp[14];
> +		buf[i + 15] =3D tmp[15];
> +	}

[Severity: Low]
Could fill_playback_urb_cm6632a_dsd() avoid per-byte ring-wrap checks and
byte-wise DMA writes?

prepare_playback_urb() calls this under spin_lock_irqsave(&subs->lock) in
URB completion context and already guarantees bytes <=3D subs->buffer_bytes,
so the ring buffer wraps at most once per URB on an 8-byte frame boundary.
Checking ofs >=3D subs->buffer_bytes on every byte and writing 16 individual
bytes to usb_alloc_coherent() memory adds avoidable IRQ-off CPU overhead
at DSD512 (5.64 MB/s) and can cause byte-wide DMA write amplification
compared to splitting at the wrap boundary and copying 32-bit words.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227220730.9590=
0-1-zeleny@mail.ru?part=3D1
