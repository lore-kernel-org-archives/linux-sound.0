Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402502;
	b=ALglu4tLRTVaVqfJ4w1o5PEMGFPFQTo/xXUVrJ1eteTtY8tuIbWMxwK1mYCJhB97YFlt
	 VlKvaFOi9gC7LcnjsqMZuMxH9RmtXZZbjQSe7GUqlOPkwlSAp/VD95GR9usmFud1DGnsi
	 uYzrWEwyFsYhP7VmFW3PbLOu7wuqf5agIHD/GxRkYRPrsyDfBvnKSBDhwoVjjf7mzQ6oe
	 mvtwPPbk2bCpDT5Jc/R8CrjgORrSlNfW4KqQbC+mSOzf2gMjsXaKeRDuBvbM5HiE1lKce
	 4XsN6jVl992kdmGK1sSFtVvJUr9odGnWYMqFbc+nqbEbhomEr+iXchYhJ0akDhOl5BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402502;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hQudsDrgq1qLO+mW+jzTysYzfzp7/HcTX8c96+anAXE=;
	b=u1nz4Q9q7oobgOYgCYOGP8QOmjgVH8UYg5dzYpcYgNC1MC3fGzad9RPdXcmnCDqCPRjW
	 SHim1MPzCtmOIqIcd75SAMND1iLMITYOc0XNVMiKGLucddROlZqv+vKRmk2CyMQmF+wdw
	 pdoU5FjxA9qh31nFEwx+5khyh2CJLc9yFMp6Llhh6cNEnC+87xKXfVth7h1wI89K4LhVV
	 uT3MZ7dakkWEfPSjFdRhXkmKM9p7jpVoUEetjgWr1QvZbYNBBQZQTM2wV0tsC3MBgiipW
	 KvwY3BbvpJ1x5p7J6hdUtSuhHgyK+GqLiWjF8/1W9g/4Wl/tEcyxYnzGreNtYsK650g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BIx0IG/1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B21E606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 20:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIx0IG/1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4251F000D9;
	Sun, 27 Dec 2026 20:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798402502;
	bh=hQudsDrgq1qLO+mW+jzTysYzfzp7/HcTX8c96+anAXE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BIx0IG/14hMdXe8EaYNlwd+tsMJ0Zh+EB3MfDmTHEI1RHuDUhKhj1WZQWjPIRMPeH
	 w8tBJJCuiTtyOnEqlIzhfKhn2WmdcPf+dJwZDXbsWwH/jkgeI/yZ0JrchIUGtrEVal
	 9Bt1nd3ub+eRODMN+Glon4sxYtGYOzlsu4pLjLF8xCHe7mPxfRSrT161X9Fk+2oRZT
	 pDz28z0O4TuneEoyW3m9YEv52Tw9ZFMzRBaHxicnRz1sCSG6mDj4ebr/DPRPuSP62I
	 txGeJ3DOt35NdXIAhLSZau1UNfGH7zk1kwcrHgiWRxjIkM4723HQbAQCmmjCh/MFLe
	 L6u/ufY6rwEdA==
Message-ID: <sashiko-outbox-289781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] ALSA: usb-audio: Add native DSD support for SMSL T1
 (CM6632A)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Lysyy" <zeleny@mail.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227195613.57486-1-zeleny@mail.ru>
References: <20261227165912.30701-1-zeleny@mail.ru>
 <20261227195613.57486-1-zeleny@mail.ru>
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
Date: Sun, 27 Dec 2026 20:15:01 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ALSA: usb-audio: synced_next_packet_size() fill_max bypasses
  CM6632A DSD
- [Medium] ALSA: usb-audio: set_sample_rate_v2v3() compares bus rate to
  nominal DSD rate
- [Medium] ALSA: usb-audio: CM6632A DSD bus rate diverges from
  clock_ref->rate
- [Medium] ALSA: usb-audio: unbounded carry and zero packet in CM6632A
  DSD sizing
- [Medium] ALSA: usb-audio: TOCTOU race on clock->locked in
  init_sample_rate()
- [Medium] ALSA: usb-audio: mismatched CM6632A DSD predicate on dsd_raw
  and direction
--

commit 569db9926adb337185b1bd94895c06734c54e38a
Author: Andrey Lysyy <zeleny@mail.ru>

ALSA: usb-audio: Add native DSD support for SMSL T1 (CM6632A)

This commit adds native DSD playback support for the SMSL T1 (CM6632A)
by exposing DSD_U32_LE on interface 1 altsetting 4, halving the nominal
sample rate sent to CS_SAM_FREQ_CONTROL, quantizing isochronous packets
to 16-byte boundaries, and repacking 32-bit interleaved DSD words into
64-bit per-channel blocks.

> diff --git a/sound/usb/card.h b/sound/usb/card.h
> index f956bcf00f77b..467d9722994c7 100644
> --- a/sound/usb/card.h
> +++ b/sound/usb/card.h

[ ... ]

> @@ -226,4 +230,25 @@ int snd_usb_register_platform_ops(struct snd_usb_pla=
tform_ops *ops);
>  int snd_usb_unregister_platform_ops(void);
> =20
>  void snd_usb_rediscover_devices(void);
> +static inline bool snd_usb_is_cm6632a_dsd(const struct snd_usb_audio *ch=
ip,
> +					  const struct audioformat *fmt)
> +{
> +	return chip && (chip->quirk_flags & QUIRK_FLAG_DSD_CM6632A) &&
> +	       fmt && fmt->dsd_raw &&
> +	       fmt->protocol =3D=3D UAC_VERSION_2 &&
> +	       fmt->iface =3D=3D 1 && fmt->altsetting =3D=3D 4 &&
> +	       fmt->channels =3D=3D 2 && fmt->fmt_bits =3D=3D 32 &&
> +	       (fmt->formats & SNDRV_PCM_FMTBIT_DSD_U32_LE);
> +}
> +
> +static inline int snd_usb_cm6632a_dsd_bus_rate(const struct snd_usb_audi=
o *chip,
> +					       const struct audioformat *fmt,
> +					       int rate)
> +{
> +	if (snd_usb_is_cm6632a_dsd(chip, fmt) &&
> +	    (rate =3D=3D 88200 || rate =3D=3D 176400 || rate =3D=3D 352800 || r=
ate =3D=3D 705600))
> +		return rate / 2;
> +	return rate;
> +}

[Severity: Medium]
Does halving the rate only at the USB control message layer cause
clock_ref->rate to diverge from the actual UAC2 bus clock?

update_clock_ref_rate() stores the unhalved nominal ep->cur_rate (for
example 88200 Hz for DSD64) in clock->rate, while hardware is programmed
to 44100 Hz.  hw_rule_rate() constrains sibling streams sharing that
clock against clock->rate, so an active DSD64 stream rejects compatible
44100 Hz PCM streams and permits 88200 Hz PCM streams that run at half
speed.

Conversely, when a sibling PCM stream is already running at 88200 Hz
with clock->locked set, DSD64 is permitted and init_sample_rate()
returns early without halving, streaming DSD64 against an 88200 Hz
clock.  If the sibling PCM stream is prepared but not yet started,
init_sample_rate() under QUIRK_FLAG_ALWAYS_SET_RATE reprograms the
shared clock to 44100 Hz behind its back.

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

[Severity: Medium]
Does halving rate inside snd_usb_set_sample_rate_v2v3() break the rate
comparisons in set_sample_rate_v2v3()?

When QUIRK_FLAG_DSD_CM6632A is enabled without QUIRK_FLAG_ALWAYS_SET_RATE
(for example via quirk_flags=3Ddsd_cm6632a), set_sample_rate_v2v3() reads
prev_rate from the device and compares it against the unhalved nominal
rate.  Switching from 88200 Hz PCM or DSD128 to DSD64 (nominal 88200 Hz,
required bus clock 44100 Hz) matches prev_rate =3D=3D rate and skips SET_CU=
R,
leaving the DAC clocked at 2x speed.

Even with QUIRK_FLAG_ALWAYS_SET_RATE set, cur_rate !=3D rate always logs a
frequency mismatch on successful DSD rate changes.  In addition,
Documentation/sound/alsa-configuration.rst and sound/usb/usbaudio.h
document dsd_cm6632a as a standalone flag without noting its dependency
on always_set_rate or the hardcoded interface 1 altsetting 4 check.

> diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
> index 4e92c4db9c48d..f4bee3b0a0be4 100644
> --- a/sound/usb/endpoint.c
> +++ b/sound/usb/endpoint.c
> @@ -170,6 +170,24 @@ static int synced_next_packet_size(struct snd_usb_en=
dpoint *ep,
>  		return ep->maxframesize;
> =20
>  	guard(spinlock_irqsave)(&ep->lock);
> +	if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
> +		if (ep->fill_max) {
> +			ret =3D ep->maxframesize & ~1U;
> +			if (avail && ret >=3D avail)
> +				return -EAGAIN;
> +			ep->phase =3D 0;
> +			return ret;
> +		}

[Severity: Medium]
Is the new if (ep->fill_max) block here unreachable dead code?

The earlier "if (ep->fill_max) return ep->maxframesize;" runs before
snd_usb_is_cm6632a_dsd() is checked.  On a feedback-synced CM6632A DSD
endpoint with ep->fill_max set and an odd ep->maxframesize, packets carry
an odd number of 8-byte stereo frames, bypassing the avail check and
ep->phase reset and causing fill_playback_urb_cm6632a_dsd() to copy the
trailing 8 bytes without [L0][L1][R0][R1] word reordering.

[ ... ]

> @@ -221,6 +269,19 @@ int snd_usb_endpoint_next_packet_size(struct snd_usb=
_endpoint *ep,
> =20
>  	packet =3D ctx->packet_size[idx];
>  	if (packet) {
> +		if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
> +			unsigned int maxf =3D ep->maxframesize & ~1U;
> +			unsigned int total, carry;
> +
> +			guard(spinlock_irqsave)(&ep->lock);
> +			total =3D packet + ep->dsd_frame_carry;
> +			packet =3D min(total & ~1U, maxf);
> +			carry =3D total - packet;
> +			if (avail && packet >=3D avail)
> +				return -EAGAIN;
> +			ep->dsd_frame_carry =3D carry;
> +			return packet;
> +		}

[Severity: Medium]
Can ep->dsd_frame_carry accumulate without bound when ep->maxframesize
is odd?

snd_usb_handle_sync_urb() clamps implicit-feedback packet sizes to
ep->maxframesize rather than maxf.  With repeated full-size packets
(maxf + 1), clamping packet to maxf makes carry =3D total - packet grow by
1 on every packet instead of staying in 0..1, distorting later packet
sizes.

Also, when packet is 1 and ep->dsd_frame_carry is 0 (or maxf is 0), this
commits ep->dsd_frame_carry =3D 1 and returns 0.  On a 1-packet URB,
prepare_silent_urb() then returns -EPIPE (triggering an XRUN), and
prepare_playback_urb() returns -EAGAIN after already mutating
dsd_frame_carry and dequeuing the packet_info.

[ ... ]

> @@ -1455,7 +1518,9 @@ static int init_sample_rate(struct snd_usb_audio *c=
hip,
>  	rate =3D update_clock_ref_rate(chip, ep);
>  	if (rate < 0)
>  		return rate;
> -	if (clock && !clock->need_setup)
> +	if (clock && !clock->need_setup &&
> +	    (atomic_read(&clock->locked) ||
> +	     !(chip->quirk_flags & QUIRK_FLAG_ALWAYS_SET_RATE)))
>  		return 0;

[Severity: Medium]
Can this race with snd_usb_endpoint_start() on a shared clock when
QUIRK_FLAG_ALWAYS_SET_RATE is set?

init_sample_rate() holds chip->mutex, while snd_usb_endpoint_start()
increments clock->locked without chip->mutex (for instance from
snd_usb_substream_capture_trigger()):

CPU0 (stream B prepare)           CPU1 (stream A trigger)
init_sample_rate()
  atomic_read(&clock->locked) =3D=3D 0
                                  snd_usb_substream_capture_trigger()
                                    start_endpoints()
                                      snd_usb_endpoint_start()
                                        atomic_inc(&clock->locked)
                                        usb_submit_urb(...)
  snd_usb_init_sample_rate()  <-- SET_CUR hits active clock

If the device rejects that concurrent SET_CUR, init_sample_rate()
unconditionally clears clock->rate =3D 0 while clock->locked > 0.  Because
update_clock_ref_rate() only checks clock->locked inside if (clock->rate),
a later stream can then overwrite the active clock frequency mid-stream.

> diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> index c6dbe5457e7fd..8fbcca1ea009f 100644
> --- a/sound/usb/quirks.c
> +++ b/sound/usb/quirks.c
> @@ -2260,9 +2260,16 @@ void snd_usb_ctl_msg_quirk(struct usb_device *dev,=
 unsigned int pipe,
>   * listed here.
>   */
>  u64 snd_usb_interface_dsd_format_quirks(struct snd_usb_audio *chip,
> -					struct audioformat *fp,
> -					unsigned int sample_bytes)
> +				       struct audioformat *fp,
> +				       unsigned int sample_bytes)
>  {
> +	if ((chip->quirk_flags & QUIRK_FLAG_DSD_CM6632A) &&
> +	    fp->protocol =3D=3D UAC_VERSION_2 &&
> +	    fp->iface =3D=3D 1 && fp->altsetting =3D=3D 4 &&
> +	    fp->channels =3D=3D 2 && fp->fmt_bits =3D=3D 32 &&
> +	    sample_bytes =3D=3D 4)
> +		return SNDRV_PCM_FMTBIT_DSD_U32_LE;
> +
>  	struct usb_interface *iface;

[Severity: Medium]
Should this check fp->dsd_raw and playback direction to match
snd_usb_is_cm6632a_dsd()?

parse_audio_format_i_type() only sets fp->dsd_raw when
UAC2_FORMAT_TYPE_I_RAW_DATA is present, yet unconditionally replaces
pcm_formats with any non-zero return here.  If interface 1 altsetting 4
omits UAC2_FORMAT_TYPE_I_RAW_DATA, DSD_U32_LE is exposed while
snd_usb_is_cm6632a_dsd() evaluates to false everywhere, skipping clock
halving, 16-byte quantization, and word repacking.

Neither predicate checks !(fp->endpoint & USB_DIR_IN), so a matching
capture altsetting would also be forced to DSD_U32_LE.  In addition,
placing this if block before struct usb_interface *iface; introduces a
declaration after a statement.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227195613.5748=
6-1-zeleny@mail.ru?part=3D1
