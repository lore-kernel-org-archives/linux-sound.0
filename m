Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404240;
	b=Wuzyxj89+hk14FBK0ZeBWbTDe1tPpVHEuW6k1Qkvstv43ZgcV5dOWoagiIulxpz3AwOh
	 6qlV9jQVJHLsKUqzPZkEJQOaI6mOKAnNTuRwOLfXxGhiWAGeP6/7Xmonvg8k4SVqOMnl0
	 C/r4R1zJ6rNCIZhq3Vwo2Q63rHc0x2NMntrQpUFYK07PR+vbhvc6qa5e1tNEbHaDYqKN4
	 TikNW5585YcgS7t1uz9GzwIxILCp6XByu8QlLAI3NmkKyAjEvE6Dw2iSIPS1BrK/RUKoa
	 RkaprDS6ZtLYsIo0OwLzNslZCf8PszkDHd1HYlCh2XvOVyKDcYggzoNFnxc5nBJXG2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v3F1g3ChswB2ZSAR38XfJc4zWc6mTm5WcI6ZKZFJUd8=;
	b=tWT3OvUwsREZFGDyQAfra7J/I5aqHJSNLGGSqdfGWadNROznCake31/CkTJKtoTkermP
	 lv7XJ+VP4qJWq1WPSPoZOShz7bteBWkgieyLI44XVcAjR0gbbUeUwnHyJwI4Ef38bTEHK
	 sypoX1hokFxG3GGVvK3ugnTVTa097XDldGYFWWd7+zlgHIeugzpEYMTTseTgpCzyvcHCr
	 mgb/vPq2NX2xeOxBr2gYTJOxnnFzwFtmx9m1H9Lge/wHQYjKyxw3lSyOxNcVX9qeCfGWI
	 xsP9Ii0aPd8VdJMndygao0BP9TB9U6vk4uBu3k8muvL5iMq8OlK1B7VLLwrYrimlS7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImmzDJjI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62685606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 20:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImmzDJjI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0E41F000D9;
	Sun, 27 Dec 2026 20:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798404239;
	bh=v3F1g3ChswB2ZSAR38XfJc4zWc6mTm5WcI6ZKZFJUd8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ImmzDJjItTzq00PcE4cbyHFCQcxIAKANn6RMxU2MmtByYOp5mO3/3+d5U79uSKHFN
	 4yMwXVwi4KzpdMoN3ZhoG2BTol6msrNa8L18TgRGyKK3FB2VfiIC01osUc/iuU8eyo
	 v+JQtYs39Er6FAm+wL6oHpkxZCS2do490TF+/dCmp15uRprhhRDSFXuvOcYT/l21c9
	 pRdqbjQJMkbNbbzPPHEt9AL7vPaCE9xj16LkKpAGw/mGPXIYQzFfP+0KVR/1hSbDWA
	 kCAudxbd2K8cy4clgpXnHAMRjIkYmG05il9ERqiwAthirEMlfEIbFO+jDLO5J8P+Td
	 xasXp0VcPmkrg==
Message-ID: <sashiko-outbox-289792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] ALSA: usb-audio: Add native DSD support for SMSL T1
 (CM6632A)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Lysyy" <zeleny@mail.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227202748.63574-1-zeleny@mail.ru>
References: <20261227165912.30701-1-zeleny@mail.ru>
 <20261227202748.63574-1-zeleny@mail.ru>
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
Date: Sun, 27 Dec 2026 20:43:59 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ALSA: usb-audio: halved clock_ref rate breaks hw_rule_rate()
  and shared clocks
- [Medium] ALSA: usb-audio: stale clock->need_setup and clock->locked
  race in clock setup
- [Medium] ALSA: usb-audio: -EAGAIN on total < 2 drops implicit-fb
  packets in CM6632A DSD
- [Medium] ALSA: usb-audio: per-packet ep->lock and modulo in
  packet-size fast paths
- [Medium] ALSA: usb-audio: dsd_raw mismatch in
  snd_usb_interface_dsd_format_quirks()
--

commit ab9fd0d93e7c7f758d3efb598a1cdcf8915e08e9
Author: Andrey Lysyy <zeleny@mail.ru>

ALSA: usb-audio: Add native DSD support for SMSL T1 (CM6632A)

This commit adds native DSD64-DSD512 playback support for the C-Media
CM6632A-based SMSL T1 DAC via a new QUIRK_FLAG_DSD_CM6632A quirk flag
that halves the nominal clock rate, quantizes microframes to 16-byte
boundaries, and repacks 32-bit DSD words into 64-bit per-channel blocks.

> diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
> index 4e92c4db9c48d..e2b7c81c11d32 100644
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
> @@ -188,6 +206,36 @@ static int next_packet_size(struct snd_usb_endpoint =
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
> +		guard(spinlock_irqsave)(&ep->lock);
> +		if (ep->fill_max) {
> +			ret =3D ep->maxframesize & ~1U;
> +			if (avail && ret >=3D avail)
> +				return -EAGAIN;
> +			return ret;
> +		}
> +
> +		sample_accum =3D (ep->sample_accum % step) + rem;

[Severity: Medium]
Does hoisting guard(spinlock_irqsave)(&ep->lock) above ep->fill_max in
synced_next_packet_size() regress the lockless per-packet fast path for
all synced USB audio devices?

prepare_playback_urb() calls this on every microframe (up to 8,000 times
per second at high speed) while already holding subs->lock.  Because
ep->fill_max, ep->maxframesize, ep->chip, and ep->cur_audiofmt are
immutable while streaming, acquiring ep->lock on the non-CM6632A fill_max
path adds unnecessary lock contention with snd_usb_handle_sync_urb().

Similarly, the CM6632A branch of next_packet_size() acquires ep->lock on
the read-only ep->fill_max path and performs a redundant modulo
(ep->sample_accum % step) on every packet under nested IRQ-disabled
spinlocks, even though ep->sample_accum starts at 0 and is kept below
step by subtraction.

[ ... ]

> @@ -221,6 +269,24 @@ int snd_usb_endpoint_next_packet_size(struct snd_usb=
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
> +			if (total < 2) {
> +				ep->dsd_frame_carry =3D total;
> +				return -EAGAIN;
> +			}
> +			packet =3D min(total & ~1U, maxf);
> +			carry =3D total - packet;
> +			if (avail && packet >=3D avail)
> +				return -EAGAIN;
> +			ep->dsd_frame_carry =3D carry;
> +			return packet;
> +		}

[Severity: Medium]
Can returning -EAGAIN when total < 2 drop implicit-feedback packets and
desynchronize playback timing?

Callers treat -EAGAIN from snd_usb_endpoint_next_packet_size() as
low-latency avail exhaustion, not as carrying an odd frame across a
microframe.  When a 1-frame capture packet arrives with
ep->dsd_frame_carry =3D=3D 0, prepare_playback_urb() breaks out of its pack=
et
loop (truncating remaining packets in ctx->packet_size[] if i > 0, or
returning -EAGAIN if i =3D=3D 0), and prepare_silent_urb() immediately abor=
ts
the URB with -EAGAIN.

In snd_usb_queue_pending_output_urbs(), next_packet_fifo_dequeue() has
already popped the snd_usb_packet_info entry before calling
prepare_outbound_urb(), so an -EAGAIN return pushes ctx back onto
ready_playback_urbs without re-enqueueing the entry, permanently
discarding those packets while leaving ep->dsd_frame_carry mutated.

[ ... ]

> @@ -1336,10 +1404,17 @@ static int update_clock_ref_rate(struct snd_usb_a=
udio *chip,
>  				 struct snd_usb_endpoint *ep)
>  {
>  	struct snd_usb_clock_ref *clock =3D ep->clock_ref;
> -	int rate =3D ep->cur_rate;
> +	int rate =3D snd_usb_cm6632a_dsd_bus_rate(chip, ep->cur_audiofmt,
> +						ep->cur_rate);
> =20
> -	if (!clock || clock->rate =3D=3D rate)
> +	if (!clock)
>  		return rate;
> +	if (clock->rate =3D=3D rate) {
> +		if (!atomic_read(&clock->locked) &&
> +		    (chip->quirk_flags & QUIRK_FLAG_ALWAYS_SET_RATE))
> +			clock->need_setup =3D true;
> +		return rate;
> +	}
>  	if (clock->rate) {
>  		if (atomic_read(&clock->locked))
>  			return clock->rate;

[Severity: Medium]
Can setting clock->need_setup =3D true here issue a SET_CUR request against
an actively streaming shared clock on QUIRK_FLAG_ALWAYS_SET_RATE devices?

Because update_clock_ref_rate() runs during both hw_params and prepare, a
second stream B can set clock->need_setup =3D true during hw_params while
stream A is prepared but not yet started (clock->locked =3D=3D 0).  Once
stream A starts and increments clock->locked, stream B's prepare sees
clock->locked =3D=3D 1 in update_clock_ref_rate() without clearing
clock->need_setup, and init_sample_rate() only checks clock->need_setup
before issuing SET_CUR.

The same check also races with snd_usb_endpoint_start(), which increments
clock->locked from atomic trigger context without holding chip->mutex:

CPU0 (Stream B prepare)           CPU1 (Stream A trigger START)
update_clock_ref_rate()
  atomic_read(&clock->locked) =3D=3D 0
  clock->need_setup =3D true
                                  snd_usb_endpoint_start()
                                    atomic_inc(&clock->locked)
                                    /* URBs start streaming */
init_sample_rate()
  snd_usb_init_sample_rate()      <-- SET_CUR on active clock

If the device rejects SET_CUR while streaming, init_sample_rate() resets
clock->rate =3D 0 while clock->locked > 0, disabling active-clock protection
in update_clock_ref_rate() for subsequent streams.

[ ... ]

> @@ -1459,7 +1534,7 @@ static int init_sample_rate(struct snd_usb_audio *c=
hip,
>  		return 0;
> =20
>  	if (!ep->fixed_rate) {
> -		err =3D snd_usb_init_sample_rate(chip, ep->cur_audiofmt, rate);
> +		err =3D snd_usb_init_sample_rate(chip, ep->cur_audiofmt, ep->cur_rate);
>  		if (err < 0) {
>  			if (clock)
>  				clock->rate =3D 0; /* reset rate */

[Severity: Medium]
Does storing the halved DSD bus rate in clock->rate break hw_rule_rate()
and shared-clock rate enforcement?

snd_usb_endpoint_get_clock_rate() returns clock->rate verbatim to
hw_rule_rate(), which constrains ALSA's SNDRV_PCM_HW_PARAM_RATE interval
directly against it.  If userspace calls snd_pcm_hw_params() again on an
active CM6632A DSD stream without hw_free, snd_pcm_hw_refine() runs
before snd_usb_hw_params(), sees the halved bus rate (for example 44100 Hz
for DSD64 at 88200 Hz), and rejects even the same 88200 Hz configuration
with -EINVAL.

For shared clocks, hw_rule_rate() similarly rejects compatible PCM+DSD
pairs while permitting 2x-mismatched ones, and on implicit-feedback
streams snd_usb_hw_params() configures sync_endpoint with the unhalved
rate before data_endpoint computes rate / 2 and hits the mismatch path.

In addition, changing init_sample_rate() to pass ep->cur_rate instead of
the rate returned by update_clock_ref_rate() affects all USB audio
devices: if a shared clock already has clock->rate set with
clock->need_setup =3D=3D true and a second endpoint with a different
ep->cur_rate prepares first, hardware is programmed to ep->cur_rate while
clock->rate keeps the other endpoint's rate.

[ ... ]

> diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> index c6dbe5457e7fd..431f39c2fccd0 100644
> --- a/sound/usb/quirks.c
> +++ b/sound/usb/quirks.c
> @@ -2260,9 +2260,17 @@ void snd_usb_ctl_msg_quirk(struct usb_device *dev,=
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
> +	    !(fp->endpoint & USB_DIR_IN) &&
> +	    fp->protocol =3D=3D UAC_VERSION_2 &&
> +	    fp->iface =3D=3D 1 && fp->altsetting =3D=3D 4 &&
> +	    fp->channels =3D=3D 2 && fp->fmt_bits =3D=3D 32 &&
> +	    sample_bytes =3D=3D 4)
> +		return SNDRV_PCM_FMTBIT_DSD_U32_LE;
> +
>  	struct usb_interface *iface;

[Severity: Medium]
Should this check require (or set) fp->dsd_raw so it matches
snd_usb_is_cm6632a_dsd()?

parse_audio_format_i_type() sets fp->dsd_raw only when bmFormats includes
UAC2_FORMAT_TYPE_I_RAW_DATA, and replaces pcm_formats with any non-zero
return from snd_usb_interface_dsd_format_quirks().  If a device with
QUIRK_FLAG_DSD_CM6632A has a matching interface 1 altsetting 4 without
UAC2_FORMAT_TYPE_I_RAW_DATA, PCM on that altsetting is replaced with
SNDRV_PCM_FMTBIT_DSD_U32_LE while snd_usb_is_cm6632a_dsd() evaluates to
false everywhere at runtime, silently bypassing clock halving, 16-byte
microframe quantization, and word repacking.

Placing this early return ahead of struct usb_interface *iface also
introduces a declaration-after-statement, and
Documentation/sound/alsa-configuration.rst omits the hardcoded interface 1
altsetting 4 restriction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227202748.6357=
4-1-zeleny@mail.ru?part=3D1
