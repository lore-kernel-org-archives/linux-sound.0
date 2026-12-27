Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405627;
	b=TnWTL0geRxIUcHiJ/tWkLjuT2h8kFTmjFQqYu1TA3s7n27xCi70rcTu3zzxJms8gTWSO
	 tAW/J0erhkMUW76h0pSusziuhuwWBVg59hE+PIw5tMg2PUCqFi/OkTn6+mircf8mfI1JC
	 Guljq0UpABW6IuWaIzgIXzyt7bkyCaTL1KaH6omziGwD9glqAvgj0OVnz8hKLxrBbaGiA
	 5FLHD40cUk+sl5ixns5ea2B8oec/DBW0mfN/cB8q0LbMxDzzUvCNCn+g8Of3BHmixLnTa
	 MPOt4+u8uDm8Hnw0M6mxNFRF7HlETsLiCjflRujku4ohIHlShpyWrsafGewKzHtGIQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k6dOc521X/iQ1VprHtgHSem7IsWuknPwWOQw86+XkGQ=;
	b=OtvlrCcNo3xXpB2ffTs1cnNik37vIPNBZ+LnY6tupUefcgybLzHQU9TF9NQEyrRMhtRk
	 XrTSgC7xktn3s1W7oyss0T0UbCpa1YZX4DSSyyXBxGbNzJj7uAqstBMvcfXIrCXJYR+XX
	 2DXzbr2cfifc3YAD7/KYKCts8p8nEZ6KhSOTzL94yCXyS1XteJn0w/KaZVQ8ya66LIUBK
	 Zj7UuAB80cbSnWE/iCn3GZzUEB362XX4jEAVMH5sxN2desYx0lLT0Pqvk6BkfWekRkw0b
	 MLJvlevNdqK661f3+C2s4lrliP19vQp8Toy5hTnNFzh0WoNLNca5JJShJK/9BSFXUMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JA0l87wJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6911606A31F
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 21:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JA0l87wJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E34A1F000D9;
	Sun, 27 Dec 2026 21:07:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798405627;
	bh=k6dOc521X/iQ1VprHtgHSem7IsWuknPwWOQw86+XkGQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JA0l87wJA6vaHiGkdpmZhi2GNF+BHIsw72jroZ/NFarYh0fJwA1N6kOuabijx1cTJ
	 DN9w6qpRs7PXYYCPLf73OIiB2VkaeDNWjlnu8ayh/XAzWzSp/WWoneLzJrTYcVZkPH
	 SsEP0Cuvu5fZqRRbr/iTyVyYyq+7tX4XuY6b2AjGAXCmEl332Nz1KsVCTV/sBDnjbI
	 aum8M57VLGKNDY106hF50gjrPkBBB5xSFc6DSu+4aeGaTPjZ+7JLFhdzSn8NPwjnBt
	 Of1MXWbE1op1Eyx+su6diI5LXxt3hOnNJBt/zzhXoswLZBf90o6Av7CuNzfFfpIqD6
	 ZVOQw2/40ir9w==
Message-ID: <sashiko-outbox-289800@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] ALSA: usb-audio: Add native DSD support for SMSL T1
 (CM6632A)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Lysyy" <zeleny@mail.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227204924.77010-1-zeleny@mail.ru>
References: <20261227165912.30701-1-zeleny@mail.ru>
 <20261227204924.77010-1-zeleny@mail.ru>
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
Date: Sun, 27 Dec 2026 21:07:06 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ALSA: usb-audio: clock_ref rate mismatch with halved CM6632A
  DSD bus rate
- [Medium] ALSA: usb-audio: missing avail check on fill_max path in
  next_packet_size()
- [Medium] ALSA: usb-audio: unlocked RMW of dsd_frame_carry and
  sample_accum
- [Medium] ALSA: usb-audio: ep->lock hoisted above fill_max in
  synced_next_packet_size()
- [Medium] ALSA: usb-audio: dsd_raw mismatch in
  snd_usb_interface_dsd_format_quirks()
--

commit ea23e536423346f33e31c04f66a2ce2fec96aa16
Author: Andrey Lysyy <zeleny@mail.ru>

ALSA: usb-audio: Add native DSD support for SMSL T1 (CM6632A)

This commit adds native DSD playback support (DSD64 through DSD512) for
C-Media CM6632A devices such as the SMSL T1 via a new QUIRK_FLAG_DSD_CM6632A
quirk flag.  It exposes SNDRV_PCM_FMTBIT_DSD_U32_LE on interface 1
altsetting 4, halves the UAC2 bus clock rate, quantizes outbound microframes
to 16-byte multiples, and repacks 32-bit DSD words into 64-bit per-channel
blocks.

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
> @@ -637,6 +638,7 @@ int snd_usb_set_sample_rate_v2v3(struct snd_usb_audio=
 *chip,
>  static int set_sample_rate_v2v3(struct snd_usb_audio *chip,
>  				const struct audioformat *fmt, int rate)
>  {
> +	int bus_rate =3D snd_usb_cm6632a_dsd_bus_rate(chip, fmt, rate);
>  	int cur_rate, prev_rate =3D 0;
>  	int clock;

[Severity: Medium]
Does halving the clock rate only inside set_sample_rate_v2v3() and
snd_usb_set_sample_rate_v2v3() break shared clock_ref tracking when another
endpoint uses the same UAC2 clock?

update_clock_ref_rate() records the unhalved ep->cur_rate in clock->rate,
and init_sample_rate() returns early whenever !clock->need_setup.  If an
implicit-feedback sync endpoint (prepared before data_endpoint in
snd_usb_pcm_prepare()) or an already-open PCM stream on the same clock
programs the unhalved rate first and clears clock->need_setup, preparing the
DSD64 playback endpoint sees clock->rate =3D=3D ep->cur_rate and skips
snd_usb_init_sample_rate(), bypassing both rate halving and
QUIRK_FLAG_ALWAYS_SET_RATE so the hardware clock runs at 2x speed and the
DAC never enters DSD mode.

Conversely, if DSD64 opens first, hw_rule_rate() constrains a concurrent PCM
stream on that clock to 88200 Hz while the hardware clock is actually
running at 44100 Hz.

[ ... ]

> diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
> index 4e92c4db9c48d..e07e11102419c 100644
> --- a/sound/usb/endpoint.c
> +++ b/sound/usb/endpoint.c
> @@ -166,10 +166,28 @@ static int synced_next_packet_size(struct snd_usb_e=
ndpoint *ep,
>  	unsigned int phase;
>  	int ret;
> =20
> +	guard(spinlock_irqsave)(&ep->lock);
> +	if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
> +		if (ep->fill_max) {
> +			ret =3D ep->maxframesize & ~1U;
> +			if (avail && ret >=3D avail)
> +				return -EAGAIN;
> +			ep->phase =3D 0;
> +			return ret;
> +		}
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
> +
>  	if (ep->fill_max)
>  		return ep->maxframesize;
> -
> -	guard(spinlock_irqsave)(&ep->lock);

[Severity: Medium]
Why does synced_next_packet_size() now acquire ep->lock before checking
ep->fill_max?

Previously, non-CM6632A synced endpoints with ep->fill_max returned
ep->maxframesize locklessly.  Hoisting guard(spinlock_irqsave)(&ep->lock) to
the top takes and releases ep->lock on every isochronous packet (up to 8,000
times/sec at High Speed) inside prepare_playback_urb(), adding unnecessary
lock overhead and contention with snd_usb_handle_sync_urb().  Since
ep->fill_max, ep->maxframesize, and ep->cur_audiofmt are immutable while
streaming and ep->phase is already zeroed at stream start, the fill_max path
can stay outside ep->lock.

> @@ -188,6 +206,31 @@ static int next_packet_size(struct snd_usb_endpoint =
*ep, unsigned int avail)
>  	unsigned int sample_accum;
>  	int ret;
> =20
> +	if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
> +		unsigned int base =3D ep->packsize[0] & ~1U;
> +		unsigned int rem =3D ep->cur_rate > base * ep->pps ?
> +				   ep->cur_rate - base * ep->pps : 0;
> +		unsigned int step =3D 2 * ep->pps;
> +
> +		if (ep->fill_max)
> +			return ep->maxframesize & ~1U;
> +
> +		sample_accum =3D ep->sample_accum + rem;
> +		if (sample_accum >=3D step) {
> +			sample_accum -=3D step;
> +			ret =3D base + 2;
> +		} else {
> +			ret =3D base;
> +		}
> +		if (ret > ep->maxframesize)
> +			ret =3D ep->maxframesize & ~1U;
> +		if (avail && ret >=3D avail)
> +			ret =3D -EAGAIN;
> +		else
> +			ep->sample_accum =3D sample_accum;
> +		return ret;
> +	}

[Severity: Medium]
Can the ep->fill_max return in the CM6632A branch of next_packet_size()
underflow avail in prepare_playback_urb()?

Unlike the matching fill_max path in synced_next_packet_size(), this branch
returns ep->maxframesize & ~1U without checking if (avail && ret >=3D avail=
).
In low-latency playback mode, when avail <=3D (ep->maxframesize & ~1U),
avail -=3D counts in prepare_playback_urb() becomes zero or wraps around,
causing subsequent packets in the URB to read stale ring-buffer data past
appl_ptr.

> @@ -221,6 +264,19 @@ int snd_usb_endpoint_next_packet_size(struct snd_usb=
_endpoint *ep,
> =20
>  	packet =3D ctx->packet_size[idx];
>  	if (packet) {
> +		if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
> +			unsigned int maxf =3D ep->maxframesize & ~1U;
> +			unsigned int total, carry;
> +
> +			packet =3D min(packet, maxf);
> +			total =3D packet + ep->dsd_frame_carry;
> +			packet =3D min(total & ~1U, maxf);
> +			carry =3D total - packet;
> +			if (avail && packet >=3D avail)
> +				return -EAGAIN;
> +			ep->dsd_frame_carry =3D carry;
> +			return packet;
> +		}

[Severity: Medium]
Is there a data race on ep->dsd_frame_carry here (and on ep->sample_accum in
the new CM6632A branch of next_packet_size()) when prepare_silent_urb()
runs?

While prepare_playback_urb() holds subs->lock, prepare_silent_urb() holds
neither subs->lock nor ep->lock.  During non-lowlatency playback,
snd_usb_endpoint_start() prepares and submits URBs in process context with
IRQs enabled, so an already-submitted URB can complete concurrently in
snd_complete_urb():

CPU0                          CPU1 (<softirq>)
snd_usb_endpoint_start()
  prepare_outbound_urb(urb0)
  usb_submit_urb(urb0)
  prepare_outbound_urb(urb1)  snd_complete_urb(urb0)
    prepare_silent_urb()        prepare_outbound_urb()
      next_packet_size()          prepare_silent_urb()
        update ep->sample_accum     next_packet_size()
                                      update ep->sample_accum  <-- data race

On implicit-feedback endpoints, snd_complete_urb() and
snd_usb_handle_sync_urb() can also both enter prepare_silent_urb()
concurrently via snd_usb_queue_pending_output_urbs() after releasing
ep->lock, racing on ep->dsd_frame_carry.  Lost or duplicated carry or
accumulator updates can perturb packet cadence or cause frame slip.
Protecting these updates under ep->lock would serialize them.

[ ... ]

> diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> index c6dbe5457e7fd..5ed12ce85b88f 100644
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
> +	if (snd_usb_is_cm6632a_dsd_altset(chip, fp) && sample_bytes =3D=3D 4)
> +		return SNDRV_PCM_FMTBIT_DSD_U32_LE;
> +
>  	struct usb_interface *iface;

[Severity: Medium]
Should snd_usb_interface_dsd_format_quirks() require fp->dsd_raw to match
snd_usb_is_cm6632a_dsd()?

parse_audio_format_i_type() sets fp->dsd_raw only when
UAC2_FORMAT_TYPE_I_RAW_DATA is present, and overwrites pcm_formats with any
non-zero mask returned here.  If a device with QUIRK_FLAG_DSD_CM6632A has a
2-channel 32-bit interface 1 altsetting 4 without
UAC2_FORMAT_TYPE_I_RAW_DATA, PCM playback on that altsetting is replaced
with SNDRV_PCM_FMTBIT_DSD_U32_LE while every runtime hook
(snd_usb_is_cm6632a_dsd()) evaluates to false and silently skips clock
halving, microframe quantization, and word repacking.  Checking fmt->dsd_raw
in snd_usb_is_cm6632a_dsd_altset() would keep format discovery and runtime
checks aligned.

Also, Documentation/sound/alsa-configuration.rst and sound/usb/usbaudio.h
describe dsd_cm6632a without mentioning that it only matches interface 1
altsetting 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227204924.7701=
0-1-zeleny@mail.ru?part=3D1
