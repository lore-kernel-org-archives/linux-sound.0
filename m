Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398449;
	b=YlNm9CdN/7An38agKXPRpksxyMQI0c8F2joAgly+vP6O+/+Cq9yMmOPOFs6AIx4CNFpp
	 Sn0GRXN3xaZxhBMaeDKYcBicAfuceQBHQIv81SprvWZKb625CbKszuJetFI1mINHAYdr9
	 9bAa1rKtuT7Q68cndzNEba2Fkyudcf3wTjyPbaWV6iqtiTuJwjyW0IBaoeRTiXwqBfv3t
	 xS0fXueE+BgFWsHh+veKnGyE0ckbIxq3kk9Y4QJlJ7gsBY1wEpd+ZTE3Lms7CERK0IYBz
	 LF1+922KrAFagkwJmVIGIzrtFLH69yCPyz7O39FDI7ApkCTgWH108a7Hdu8VdUBGF5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398449;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JkLf+ElTT50SS2SLOf8boPhWtL2dJ72cWGuDZ7dzNdY=;
	b=lwu3FMYfc9aXw4nDe+lSInSzKtW+zFTUtrkNLjofDmWis4Dg9D6KebiXN5kObPujLGYo
	 9vLyiwbvdGqHCjV2ruKeyw0AlR0CmaYuABDfQNvBCePlrdaKAw9XgNhmrrQOS03ARfIgU
	 d8xCGLPEbRtMlE9+qEWvvzLyXfEU1A1uTFW+wxQK2hnU+QuxUj1bdxtrMqvUZ8FKvvEFY
	 CfGseTh3+K1sXjdjo2ldH+RzFONlw0vAtH8mgT6mf+vcXkEzriH7FXDUhZ4p8p6Z/oAzX
	 qUjy0B3MgWuQpWrWx4HH++fo2A8IYgNsXnfyyLNGDCmKgknoNQ4QGvD6ikuwKQXxDQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkTZE3mZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BE1606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 19:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkTZE3mZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95BE71F000D9;
	Sun, 27 Dec 2026 19:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798398448;
	bh=JkLf+ElTT50SS2SLOf8boPhWtL2dJ72cWGuDZ7dzNdY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hkTZE3mZSMjnB8YlPoLi5IGre0pVZzd9zoR2MKx2Jsi/6Jr4SnnePdYatRkuATrfE
	 nF68P/xdJnYNsKXToDqogbPyZhgYyAdLJYQimzPjhTJnKnjmZQrB8UF4+H7ehGsZHs
	 bFeUw/aXk3nxYDSVZPYtRkTqPxuTmKTF9vf5D/j9g3z8l/RjwL45algOJtFTpX9gjC
	 ll+P8q2uL+rnUivDNReKU8bdChykruBZs2kwg37Cw7JNfLAXEGTUM/A6kalAjfusQI
	 Dq+vRCFF2oC5K/2pwBeF1bJ6AsXrlsyv8DYi9eJJbS9rwbAEzBjzYtKasCGDz11vF5
	 UHKcGLg+kvHnw==
Message-ID: <sashiko-outbox-289764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] ALSA: usb-audio: Add native DSD support for SMSL T1
 (CM6632A)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Lysyy" <zeleny@mail.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227184737.47219-1-zeleny@mail.ru>
References: <20261227165912.30701-1-zeleny@mail.ru>
 <20261227184737.47219-1-zeleny@mail.ru>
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
Date: Sun, 27 Dec 2026 19:07:28 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] ALSA: usb-audio: missing usbaudio.h include for
  snd_usb_is_cm6632a_dsd()
- [Medium] ALSA: usb-audio: init_sample_rate() reprograms locked shared
  clocks
- [Medium] ALSA: usb-audio: CM6632A DSD bus rate diverges from
  clock_ref->rate
- [Medium] ALSA: usb-audio: synced_next_packet_size() fill_max return
  breaks CM6632A DSD
- [Medium] sound/usb: race on dsd_frame_carry in
  snd_usb_endpoint_next_packet_size()
- [Medium] ALSA: usb-audio: mismatched CM6632A DSD predicate and missing
  geometry checks
- [Low] ALSA: usb-audio: validate_sample_rate_table_v2v3() skips CM6632A
  rate halving
- [Low] ALSA: usb-audio: pre-carry clamp in
  snd_usb_endpoint_next_packet_size()
- [Low] ALSA: usb-audio: include placed outside header guard in
  sound/usb/card.h
--

commit d8a00e72940fb41e106948f064d76a2fcd2e97ab
Author: Andrey Lysyy <zeleny@mail.ru>

ALSA: usb-audio: Add native DSD support for SMSL T1 (CM6632A)

This commit adds QUIRK_FLAG_DSD_CM6632A and enables native DSD playback
for the SMSL T1 DAC (0x0d8c:0x0062) by halving the programmed bus clock
rate, quantizing outbound packets to 16-byte multiples, and repacking
32-bit interleaved DSD words into 64-bit per-channel blocks.

> diff --git a/sound/usb/card.h b/sound/usb/card.h
> index f956bcf00f77b..a1e879b695719 100644
> --- a/sound/usb/card.h
> +++ b/sound/usb/card.h
> @@ -1,4 +1,5 @@
>  /* SPDX-License-Identifier: GPL-2.0 */
> +#include <linux/usb/audio.h>
>  #ifndef __USBAUDIO_CARD_H
>  #define __USBAUDIO_CARD_H

[Severity: Low]
Should this #include be moved inside the #ifndef __USBAUDIO_CARD_H guard?
Placing it before the guard prevents the compiler from applying its
multiple-include optimization on repeated inclusions of sound/usb/card.h.

[ ... ]

> @@ -226,4 +228,25 @@ int snd_usb_register_platform_ops(struct snd_usb_pla=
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
> +	       fmt->channels =3D=3D 2 &&
> +	       (fmt->formats & SNDRV_PCM_FMTBIT_DSD_U32_LE);
> +}

[Severity: High]
Does this break compilation of sound/soc/soc-usb.c when CONFIG_SND_SOC_USB
is enabled?

snd_usb_is_cm6632a_dsd() dereferences chip->quirk_flags and uses
QUIRK_FLAG_DSD_CM6632A, both defined in sound/usb/usbaudio.h.
sound/soc/soc-usb.c includes ../usb/card.h without ../usb/usbaudio.h, so
the build fails with an incomplete struct snd_usb_audio type and an
undeclared QUIRK_FLAG_DSD_CM6632A.  Including "usbaudio.h" inside the
header guard of sound/usb/card.h should fix this.

> diff --git a/sound/usb/clock.c b/sound/usb/clock.c
> index 74f9923e50158..9e001feca4161 100644
> --- a/sound/usb/clock.c
> +++ b/sound/usb/clock.c
> @@ -708,6 +708,8 @@ static int set_sample_rate_v2v3(struct snd_usb_audio =
*chip,
>  int snd_usb_init_sample_rate(struct snd_usb_audio *chip,
>  			     const struct audioformat *fmt, int rate)
>  {
> +	rate =3D snd_usb_cm6632a_dsd_bus_rate(chip, fmt, rate);
> +
>  	usb_audio_dbg(chip, "%d:%d Set sample rate %d, clock %d\n",
>  		      fmt->iface, fmt->altsetting, rate, fmt->clock);

[Severity: Medium]
Does halving the rate only here cause clock_ref->rate to diverge by 2x
from the hardware clock rate?

update_clock_ref_rate() stores the unhalved ALSA rate in clock->rate, while
snd_usb_init_sample_rate() programs half that rate to CS_SAM_FREQ_CONTROL.
Because hw_rule_rate() constrains other substreams sharing the same clock
directly against clock->rate, a concurrent PCM stream on that clock is
rejected at the matching bus rate (44100 Hz during DSD64) and instead
permitted at 88200 Hz, reprogramming the shared clock to 2x mid-stream.

[Severity: Low]
Does applying snd_usb_cm6632a_dsd_bus_rate() here instead of inside
snd_usb_set_sample_rate_v2v3() bypass rate halving during rate validation?

When QUIRK_FLAG_VALIDATE_RATES is enabled, validate_sample_rate_table_v2v3()
calls snd_usb_set_sample_rate_v2v3() directly with raw fp->rate_table[i]
entries, so rates above the physical clock ceiling such as 705600 Hz for
DSD512 would fail validation and be dropped.

> diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
> index 4e92c4db9c48d..a834fdea29010 100644
> --- a/sound/usb/endpoint.c
> +++ b/sound/usb/endpoint.c
> @@ -170,6 +170,23 @@ static int synced_next_packet_size(struct snd_usb_en=
dpoint *ep,
>  		return ep->maxframesize;
> =20
>  	guard(spinlock_irqsave)(&ep->lock);
> +	if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
> +		if (ep->fill_max) {
> +			ret =3D ep->maxframesize & ~1U;
> +			if (avail && ret >=3D avail)
> +				return -EAGAIN;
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

[Severity: Medium]
Is the new if (ep->fill_max) block unreachable because of the earlier
if (ep->fill_max) return ep->maxframesize?

On a feedback-synced CM6632A DSD endpoint with ep->fill_max set and an odd
ep->maxframesize, synced_next_packet_size() returns the odd frame count
without checking avail.  That splits 16-byte stereo blocks across
microframes and leaves fill_playback_urb_cm6632a_dsd() copying the trailing
8 bytes unswapped, corrupting DSD output.

[ ... ]

> @@ -221,6 +268,23 @@ int snd_usb_endpoint_next_packet_size(struct snd_usb=
_endpoint *ep,
> =20
>  	packet =3D ctx->packet_size[idx];
>  	if (packet) {
> +		if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
> +			unsigned int maxf =3D ep->maxframesize & ~1U;
> +			unsigned int carry;
> +
> +			packet =3D min(packet, maxf);
> +			packet +=3D ep->dsd_frame_carry;
> +			carry =3D packet & 1U;
> +			packet &=3D ~1U;
> +			if (packet > maxf) {
> +				packet =3D maxf;
> +				carry =3D 1U;
> +			}
> +			if (avail && packet >=3D avail)
> +				return -EAGAIN;
> +			ep->dsd_frame_carry =3D carry;
> +			return packet;
> +		}
>  		packet =3D min(packet, ep->maxframesize);

[Severity: Low]
Does clamping packet to the even maxf before adding ep->dsd_frame_carry
make the if (packet > maxf) branch unreachable and drop an odd frame?

Since maxf is even and ep->dsd_frame_carry is at most 1, clearing bit 0
after packet =3D min(packet, maxf) guarantees packet <=3D maxf.  When
ep->maxframesize is odd and implicit feedback queues a packet of size
ep->maxframesize, the extra odd frame is discarded instead of being carried
in ep->dsd_frame_carry.

[Severity: Medium]
Can concurrent URB completions race on ep->dsd_frame_carry here?

Unlike synced_next_packet_size() and next_packet_size(), this branch
reads and updates ep->dsd_frame_carry without ep->lock.  In
implicit-feedback mode, snd_usb_queue_pending_output_urbs() drops ep->lock
before calling prepare_outbound_urb(), so outbound and sync completions can
run prepare_silent_urb() concurrently on two CPUs:

CPU0                                 CPU1
snd_complete_urb()                   snd_usb_handle_sync_urb()
  snd_usb_queue_pending_output_urbs()  snd_usb_queue_pending_output_urbs()
    prepare_outbound_urb()             prepare_outbound_urb()
      prepare_silent_urb()               prepare_silent_urb()
        read ep->dsd_frame_carry           read ep->dsd_frame_carry
        write ep->dsd_frame_carry          write ep->dsd_frame_carry
                                             <-- data race

A lost or duplicated carry causes sample-count drift and audio glitches
against the implicit-feedback stream.  Guarding this block with ep->lock
would serialize the updates.

[ ... ]

> @@ -1455,7 +1521,8 @@ static int init_sample_rate(struct snd_usb_audio *c=
hip,
>  	rate =3D update_clock_ref_rate(chip, ep);
>  	if (rate < 0)
>  		return rate;
> -	if (clock && !clock->need_setup)
> +	if (clock && !clock->need_setup &&
> +	    !(chip->quirk_flags & QUIRK_FLAG_ALWAYS_SET_RATE))
>  		return 0;
> =20
>  	if (!ep->fixed_rate) {

[Severity: Medium]
Can bypassing !clock->need_setup under QUIRK_FLAG_ALWAYS_SET_RATE reprogram
a locked shared clock while another endpoint is streaming?

Multi-stream devices already carrying QUIRK_FLAG_ALWAYS_SET_RATE (such as
Yamaha MODX M and Mackie DLZ Creator XS) increment clock->locked in
snd_usb_endpoint_start().  Without checking atomic_read(&clock->locked),
preparing a second endpoint on that clock sends SET_CUR to the active
clock, which can glitch or halt the running stream.

If that SET_CUR fails, the error path below also sets clock->rate =3D 0 whi=
le
clock->locked > 0, which disables the clock->locked check in
update_clock_ref_rate() and lets later streams overwrite the clock rate.
This change to QUIRK_FLAG_ALWAYS_SET_RATE semantics is also undocumented
in the commit message, sound/usb/usbaudio.h, and
Documentation/sound/alsa-configuration.rst.

> diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> index c6dbe5457e7fd..82523dc165d00 100644
> --- a/sound/usb/quirks.c
> +++ b/sound/usb/quirks.c
> @@ -2260,9 +2260,15 @@ void snd_usb_ctl_msg_quirk(struct usb_device *dev,=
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
> +	    fp->channels =3D=3D 2)
> +		return SNDRV_PCM_FMTBIT_DSD_U32_LE;
> +
>  	struct usb_interface *iface;

[Severity: Medium]
Does omitting fp->dsd_raw, playback-direction, and sample_bytes =3D=3D 4 ch=
ecks
here mismatch snd_usb_is_cm6632a_dsd()?

If interface 1 altsetting 4 does not advertise UAC2_FORMAT_TYPE_I_RAW_DATA
(so fp->dsd_raw stays false), this still forces SNDRV_PCM_FMTBIT_DSD_U32_LE
while snd_usb_is_cm6632a_dsd() returns false everywhere, skipping clock
halving, 16-byte quantization, and word repacking.  Neither check verifies
!(fp->endpoint & USB_DIR_IN), so a stereo capture altsetting 4 or one with
sample_bytes !=3D 4 would also be misclassified.

Placing this if block before struct usb_interface *iface introduces a
declaration after statement.  Documentation/sound/alsa-configuration.rst
and sound/usb/usbaudio.h also describe dsd_cm6632a generically without
noting the hardcoded UAC2 interface 1 altsetting 4 match.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227184737.4721=
9-1-zeleny@mail.ru?part=3D1
