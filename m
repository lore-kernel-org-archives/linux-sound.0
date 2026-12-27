Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798375218;
	b=pROA9H3t//3PbAph/o/Rl0Yq4wCPHAP6mCgdYBda44+uiJXguixb4yh7amJuUpsLLx+M
	 c98ViucJd9InKeziLtc4IT/EjVIof6zJ7s0toi9wDhtwoGXqv4HfRgsziZVocXq9aTJei
	 dIYBup3+AcIcA6YypNGK77df6vKqGURAAy0kCYJma6GOSxb89CPlW7+9ITp/ITTs0BOv8
	 qo6EHsrwK/6Azn9lS6y/9eaKqXLlEGdarVhlRrF5kCKtYUTEM10lz12ccayWk9kfIrAqe
	 nJhdbZU/M4KnjLb85xdWi7CeHPKqgP3mFgnpkcVj4DCAblfESsfQIfK1ZGpGHSpJSJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798375218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1lM2hP/NH+zoyhf+BBRxi0mgMCAdDzlgPkMXcWJp8SE=;
	b=ADRQXePZI5rAv/lMJgJgOyrk+wvg9o6MeNqblyURAIPT+L1bNYBVJgkeQSk7VJ/6BlqF
	 CGJyRIwkx7qeFVktxzXJMWzjK66N2z+mdISmJBAH647CeD6BQ3uk7D3jbEofvBT3dwitJ
	 ncgyKQLtWeJ81U1BnHNfhbUtm27Zbap9qnm+Z7zst5reKFALHkpNj5zTpjzJRdgS+qU8M
	 d9BaJ4eh16+Lg3M7CDIqiAuZOgb1we/ssqwBZEkGF2cAysma1kZZiCVSgznUwyU2cerlz
	 pkmSGJBaP0G2ghcLwvT2TJN5BeojwaEyrkBnmr+imZ9S2g5TDo6xrYKqhfYvvM1IBrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H26HbNOk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9C5606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 12:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H26HbNOk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA36B1F000D9;
	Sun, 27 Dec 2026 12:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798375217;
	bh=1lM2hP/NH+zoyhf+BBRxi0mgMCAdDzlgPkMXcWJp8SE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H26HbNOkb3v9RxIPDSuTxtKgziAGOQ5QGT0h9pb8iZQKXDeqfBM3DdrTwb68ho44Q
	 NAGiOVPMJWQyQ+/oPSYFjqqOqh5mH5c2cGjqNWuvoiQ8INJznUuiHKGa870N1+NInU
	 A6mcSieN96LICzgsIPOBmXyDjxXoy/JQw5WbRBZO1SviAVXREgUH1paoOawotaPKjE
	 rBXoWO/YtYnU45iWRQ++guwnlC4e5JycMDrqiywsxWiMnX0FkjENRhkHd20ErBCM7N
	 2LUV5njFfQaEcRcHIH5CI15Pzd9T79n9W5IyrSHMvKIb5F7qcldEN2VT9tPUKdSDTg
	 8tDNVH34a/AJw==
Message-ID: <sashiko-outbox-289578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Add native DSD support for SMSL T1
 (CM6632A)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Lysyy" <zeleny@mail.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227122227.15973-1-zeleny@mail.ru>
References: <20261227122227.15973-1-zeleny@mail.ru>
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
Date: Sun, 27 Dec 2026 12:40:17 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ALSA: usb-audio: snd_usb_init_sample_rate() halves non-DSD PCM
  rates
- [Medium] ALSA: usb-audio: CM6632A 16-byte quantization bypassed on
  other packet paths
- [Medium] ALSA: usb-audio: clock_ref->rate caches unhalved rate on
  CM6632A DSD
- [Medium] ALSA: usb-audio: overly broad altsetting 4 DSD match for
  CM6632A
- [Medium] ALSA: usb-audio: missing CM6632A DSD quantization outside
  synced path
- [Low] ALSA: usb-audio: URB buffer undersized for 2-frame DSD
  quantization
- [Low] ALSA: usb-audio: misplaced DEVICE_FLG(0x0d8c, 0x0062) in
  quirk_flags_table
--

commit 08b7b645d0c252d0491b697df533c25bba19d0d0
Author: Andrey Lysyy <zeleny@mail.ru>

ALSA: usb-audio: Add native DSD support for SMSL T1 (CM6632A)

This commit adds QUIRK_FLAG_DSD_CM6632A and enables native DSD playback for
the SMSL T1 (0x0d8c:0x0062) on altsetting 4 by halving the programmed sample
rate, quantizing packet sizes to 16-byte multiples, and repacking 32-bit
stereo DSD words into 64-bit per-channel blocks.

> diff --git a/sound/usb/clock.c b/sound/usb/clock.c
> index 74f9923e50158..36ad02083e9c4 100644
> --- a/sound/usb/clock.c
> +++ b/sound/usb/clock.c
> @@ -708,6 +708,10 @@ static int set_sample_rate_v2v3(struct snd_usb_audio=
 *chip,
>  int snd_usb_init_sample_rate(struct snd_usb_audio *chip,
>  			     const struct audioformat *fmt, int rate)
>  {
> +	if ((chip->quirk_flags & QUIRK_FLAG_DSD_CM6632A) &&
> +	    (rate =3D=3D 88200 || rate =3D=3D 176400 || rate =3D=3D 352800))
> +		rate /=3D 2;
> +
>  	usb_audio_dbg(chip, "%d:%d Set sample rate %d, clock %d\n",
>  		      fmt->iface, fmt->altsetting, rate, fmt->clock);

[Severity: High]
Does this halve normal PCM rates on the SMSL T1?

snd_usb_init_sample_rate() only checks QUIRK_FLAG_DSD_CM6632A and the rate,
without checking whether fmt is the native DSD altsetting.  When playing
standard PCM at 88200, 176400, or 352800 Hz, CS_SAM_FREQ_CONTROL is
programmed to half the requested rate while the host streams at the full
rate.  On async endpoints, snd_usb_handle_sync_urb() shifts the half-rate
feedback up by 2x to match ep->freqn, causing FIFO overruns and half-speed
or corrupted audio.

Gating the halving on a per-audioformat flag or fmt->formats would keep PCM
streams unaffected.

[Severity: Medium]
Does halving the rate inside snd_usb_init_sample_rate() leave
clock_ref->rate out of sync with the hardware clock?

update_clock_ref_rate() caches the unhalved ep->cur_rate (for example 88200
Hz for DSD64) in clock->rate, and init_sample_rate() then clears
clock->need_setup after hardware is programmed to 44100 Hz.  If another
endpoint shares the same UAC2 clock source, hw_rule_rate() queries
snd_usb_endpoint_get_clock_rate() and constrains that stream to double the
actual hardware rate.  Likewise, if the shared clock is already open at
88200 Hz with clock->need_setup cleared, init_sample_rate() returns early
and skips snd_usb_init_sample_rate() completely, bypassing
QUIRK_FLAG_ALWAYS_SET_RATE.

> diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
> index 4e92c4db9c48d..29e6d8059fbfe 100644
> --- a/sound/usb/endpoint.c
> +++ b/sound/usb/endpoint.c
> @@ -170,6 +170,18 @@ static int synced_next_packet_size(struct snd_usb_en=
dpoint *ep,
>  		return ep->maxframesize;
> =20
>  	guard(spinlock_irqsave)(&ep->lock);
> +	if ((ep->chip->quirk_flags & QUIRK_FLAG_DSD_CM6632A) &&
> +	    ep->cur_audiofmt && ep->cur_audiofmt->altsetting =3D=3D 4) {
> +		phase =3D (ep->phase & 0x1ffff) + (ep->freqm << ep->datainterval);
> +		ret =3D (phase >> 17) << 1;
> +		if (ret > ep->maxframesize)
> +			ret =3D ep->maxframesize & ~1U;
> +		if (avail && ret >=3D avail)
> +			ret =3D -EAGAIN;
> +		else
> +			ep->phase =3D phase & 0x1ffff;
> +		return ret;
> +	}

[Severity: Medium]
Can 2-frame (16-byte) quantization be bypassed on other packet sizing paths?

synced_next_packet_size() returns ep->maxframesize early when ep->fill_max
is set, and snd_usb_endpoint_next_packet_size() only calls
synced_next_packet_size() when ep->sync_source is set and
ctx->packet_size[idx] is zero.  Adaptive or synchronous endpoints (via
next_packet_size()) and implicit-feedback endpoints (via
ctx->packet_size[idx]) do not quantize packet sizes to even frame counts,
splitting 16-byte DSD blocks across microframe boundaries.

This check also gates on ep->cur_audiofmt->altsetting =3D=3D 4 rather than
ep->cur_format =3D=3D SNDRV_PCM_FORMAT_DSD_U32_LE as prepare_playback_urb()
does, so a non-DSD stream on altsetting 4 would still be quantized.

[Severity: Low]
Can synced_next_packet_size() return a frame count larger than the
per-packet URB buffer sized by data_ep_set_params()?

data_ep_set_params() computes maxsize for a 16-bit fractional accumulator:

sound/usb/endpoint.c:data_ep_set_params() {
    ...
	maxsize =3D (((ep->freqmax << ep->datainterval) + 0xffff) >> 16) *
			 (frame_bits >> 3);
    ...
}

For stereo DSD_U32_LE, that yields odd frame counts (17 frames for DSD64,
67 for DSD256), whereas the 17-bit accumulator here can return 18 or 68
frames when feedback approaches ep->freqmax.  If u->packets is 1 (for
instance with syncinterval =3D=3D 0), packet 0 exceeds ctx->buffer_size, so
prepare_playback_urb() returns -EAGAIN with urb->number_of_packets left at
0 after advancing ep->phase.  In non-lowlatency mode, snd_complete_urb()
ignores that error and submits the 0-packet URB, failing with -EINVAL and
triggering an XRUN.

Rounding maxsize up to an even frame count in data_ep_set_params() for
QUIRK_FLAG_DSD_CM6632A would keep the buffer large enough.

> diff --git a/sound/usb/pcm.c b/sound/usb/pcm.c
> index d4db7ac8bcf0e..01bef5284e8bf 100644
> --- a/sound/usb/pcm.c
> +++ b/sound/usb/pcm.c
> @@ -1473,6 +1473,51 @@ static inline void fill_playback_urb_dsd_dop(struc=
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
> +	for (i =3D 0; i + 16 <=3D bytes; i +=3D 16) {

[ ... ]

> +	}
> +	for (; i < bytes; i++) {
> +		buf[i] =3D src[ofs];
> +		if (++ofs >=3D subs->buffer_bytes)
> +			ofs =3D 0;
> +	}
> +
> +	urb_ctx_queue_advance(subs, urb, bytes);
> +}

[Severity: Medium]
What happens in the trailing loop of fill_playback_urb_cm6632a_dsd() when
bytes is not a multiple of 16?

If an endpoint without ep->sync_source (using next_packet_size()) or with
ep->fill_max enabled produces an odd frame count, this loop copies the
trailing 8 bytes unmodified without [L0][L1][R0][R1] repacking and advances
subs->hwptr_done by an odd number of frames.  That leaves all subsequent
16-byte blocks permanently misaligned on playback.

> diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> index c6dbe5457e7fd..138d3936bc2c2 100644
> --- a/sound/usb/quirks.c
> +++ b/sound/usb/quirks.c
> @@ -2260,9 +2260,12 @@ void snd_usb_ctl_msg_quirk(struct usb_device *dev,=
 unsigned int pipe,
>   * listed here.
>   */
>  u64 snd_usb_interface_dsd_format_quirks(struct snd_usb_audio *chip,
> -					struct audioformat *fp,
> -					unsigned int sample_bytes)
> +				       struct audioformat *fp,
> +				       unsigned int sample_bytes)
>  {
> +	if ((chip->quirk_flags & QUIRK_FLAG_DSD_CM6632A) && fp->altsetting =3D=
=3D 4)
> +		return SNDRV_PCM_FMTBIT_DSD_U32_LE;
> +
>  	struct usb_interface *iface;

[Severity: Medium]
Is matching only fp->altsetting =3D=3D 4 too broad for
snd_usb_interface_dsd_format_quirks()?

parse_audio_format_i_type() calls this for every Type I streaming interface,
including capture and secondary interfaces, and replaces pcm_formats
whenever a non-DoP DSD format is returned.  Without checking that the
endpoint is playback, stereo (fp->channels =3D=3D 2), and 32-bit
(sample_bytes =3D=3D 4), any unrelated altsetting 4 interface loses its PCM
format, and fill_playback_urb_cm6632a_dsd() hardcodes stereo 16-byte
repacking.  Recording a per-audioformat flag here (like dsd_dop or
dsd_bitrev) would also let clock.c, endpoint.c, and pcm.c share one
consistent predicate.

[ ... ]

> @@ -2499,6 +2502,8 @@ struct usb_audio_quirk_flags_table {
>  	DEVICE_STRING_FLG(vid, 0, _manufacturer, NULL, _flags)
> =20
>  static const struct usb_audio_quirk_flags_table quirk_flags_table[] =3D {
> +	DEVICE_FLG(0x0d8c, 0x0062, /* SMSL T1 (CM6632A) */
> +		   QUIRK_FLAG_DSD_CM6632A | QUIRK_FLAG_ALWAYS_SET_RATE),
>  	/* Device and string descriptor matches */
>  	DEVICE_STRING_FLG(0x05ac, 0x110b, /* VID conflicts with Apple */

[Severity: Low]
Should this DEVICE_FLG(0x0d8c, 0x0062, ...) entry be placed in the
/* Device matches */ section in VID:PID order (between 0x0d8c:0x0014 and
0x0d8c:0x0102) instead of above /* Device and string descriptor matches */?

snd_usb_init_quirk_flags_table() uses first-match-wins lookup, so plain
DEVICE_FLG entries placed above the string-descriptor section would shadow
any future DEVICE_STRING_FLG disambiguation for the same VID:PID.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227122227.1597=
3-1-zeleny@mail.ru?part=3D1
