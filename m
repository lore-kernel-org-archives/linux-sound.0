Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394187;
	b=QNScMjXouPHT05dBMdeoWCtkx/NXs62ExpICGMgeePbrpniiM043qX3Bvf45vT+AEmPD
	 KSZtHnRTLciKdkfDS/xGPeClwOOUtVkGdD4nWSRqlBiRT5iLw6DH/+fy+A+hLeUJzSXYv
	 QRA9lzFsv+7WSo8k8Z1aHREkwqmvTT4nkMrqQSq4nA87I2JfhQc70ZCXiReoBLzJwuBop
	 EEUSEMhdXwNhkUDmjvIQqUjgFolRp8ine6GKPpGr5b9fccYTWHktf0A1+wx6H3kCcqyZP
	 pEBCx/B7LNXIhz/huBys20sT1K3wq3pkOLBoj28/f0xCy+obR6ggImkIDvemxk5b7LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394187;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EwSAPFZGv7J32OyuChD1TUPehCG8e2VhymYM6xJfETE=;
	b=P6ZC8z+LBbQjitgmj/XEp3+JkRSjg3hibkkX99cLptlmrIAcZq0xeOFAIx8IBBEIoXNh
	 f2Jv+GMNYV3wt/gJGxxoeYf+bs8mhhatk0RYeC+aGL9NCRAn3dIyuqAEVyrLLyPXqP7Xj
	 OzAK2NoP8nx0fJLgJ9vwjvMoh6NTkZsd+t4ow7f4zA+MEpaStCXl7jtWsbHK9sYTFJUnw
	 iT2Eu06PkleBexPwI4FI7p//VtlHVC93VYW1+KhmtSI9o1Z5gDV5y7vqwHRX0T7LV/5fG
	 t6BYRcuVye6pSX1LZmJKV35ostKcyUhSIkIavi6pjqeBj9efq709a6X85liuB/+qVOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJPukrg6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BAF606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 17:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJPukrg6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4389F1F000D9;
	Sun, 27 Dec 2026 17:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798394187;
	bh=EwSAPFZGv7J32OyuChD1TUPehCG8e2VhymYM6xJfETE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hJPukrg6DOlDDk7XJZ4cJD8cOEdOKYAm018XxVbzDXyFpY5/nGE0Q97qlR8h7Q2NV
	 AIXEDGCUxg1sWNDmy1aAvVuF2RMr+pIo42FYlarEQhe8WZGg6Wy4OwxBMBCootY8hk
	 3Y4TSXM1a76MwGO27lhqKywiWaYvPELjvWyHc/bc7xODz6u2xiWTumyn/l3xRcqPjr
	 j/ie1WV9/IHHVBBdHfTOrkgLPuD8d8R6SLZbE5vrcvEkXzse1UmLpelD9MWTT8VjDM
	 p2AJbgeUadJBH2tLqS0pCMeZMrGX9EvPJbrd9Ysen832BQZVXdSZxzSTxOpUHJMNnf
	 Hl8WZRy0wZT3A==
Message-ID: <sashiko-outbox-289718@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ALSA: usb-audio: Add native DSD support for SMSL T1
 (CM6632A)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Lysyy" <zeleny@mail.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227173447.33940-1-zeleny@mail.ru>
References: <20261227165912.30701-1-zeleny@mail.ru>
 <20261227173447.33940-1-zeleny@mail.ru>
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
Date: Sun, 27 Dec 2026 17:56:26 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] ALSA: usb-audio: undefined fill_playback_urb_cm6632a_dsd() call
- [High] ALSA: usb-audio: incomplete struct audioformat in usbaudio.h
  inline helpers
- [Medium] ALSA: usb-audio: halved CM6632A clock_ref->rate breaks rate
  rules and setup
- [Medium] ALSA: usb-audio: init_sample_rate() ignores rate from
  update_clock_ref_rate()
- [Medium] ALSA: usb-audio: synced_next_packet_size() bypasses CM6632A
  fill_max alignment
- [Medium] ALSA: usb-audio: mismatched CM6632A DSD predicates and
  missing geometry checks
- [Medium] ALSA: usb-audio: init_sample_rate() can skip SET_CUR before
  CM6632A DSD setup
- [Low] ALSA: usb-audio: unbounded sample_accum overflow in CM6632A
  next_packet_size()
- [Low] ALSA: usb-audio: unbounded sample_accum carry in CM6632A
  implicit-fb sizing
- [Low] ALSA: usb-audio: unlocked ep->sample_accum race in
  next_packet_size()
- [Low] ALSA: usb-audio: per-packet ep->lock in CM6632A implicit-fb
  packet sizing
--

commit 49bc1b03266c9f478fb276ae1fc6900e5e8ceac9
Author: Andrey Lysyy <zeleny@mail.ru>

ALSA: usb-audio: Add native DSD support for SMSL T1 (CM6632A)

This commit adds native DSD playback support for the SMSL T1 (CM6632A)
DAC via a new QUIRK_FLAG_DSD_CM6632A quirk flag, halving the nominal bus
sample rate, quantizing outbound microframes to 16-byte boundaries, and
repacking 32-bit interleaved DSD words into 64-bit per-channel blocks.

[ ... ]

> diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
> index 4e92c4db9c48d..9f8166a2ce959 100644
> --- a/sound/usb/endpoint.c
> +++ b/sound/usb/endpoint.c
> @@ -170,6 +170,17 @@ static int synced_next_packet_size(struct snd_usb_en=
dpoint *ep,
>  		return ep->maxframesize;
> =20
>  	guard(spinlock_irqsave)(&ep->lock);
> +	if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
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
Does synced_next_packet_size() miss the ep->fill_max alignment?  The early
if (ep->fill_max) return ep->maxframesize; runs before the CM6632A branch,
unlike next_packet_size() which returns ep->maxframesize & ~1U.  On a
feedback-synced CM6632A DSD endpoint advertising UAC_EP_CS_ATTR_FILL_MAX
with an odd ep->maxframesize, this returns an odd frame count and splits
16-byte stereo DSD blocks across microframes.

> @@ -188,6 +199,30 @@ static int next_packet_size(struct snd_usb_endpoint =
*ep, unsigned int avail)
>  	unsigned int sample_accum;
>  	int ret;
> =20
> +	if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
> +		unsigned int base =3D ep->packsize[0] & ~1U;
> +		unsigned int rem =3D ep->cur_rate - base * ep->pps;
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

[Severity: Low]
Can ep->sample_accum grow without bound and wrap around here?  In
snd_usb_endpoint_set_params(), ep->packsize[1] (frames) is checked against
ep->maxpacksize (bytes), so an undersized wMaxPacketSize can clamp
ep->packsize[0] below ep->cur_rate / ep->pps.  That makes rem >=3D step,
leaving ep->sample_accum increasing by rem - step on every packet until
32-bit unsigned wraparound.

[Severity: Low]
Is ep->sample_accum protected against concurrent access in
next_packet_size()?  Unlike the new CM6632A branch in
snd_usb_endpoint_next_packet_size(), this updates ep->sample_accum without
holding ep->lock.

During non-lowlatency silent pre-roll without a sync_source,
snd_usb_endpoint_start() prepares and submits URBs sequentially in process
context, so URB 0 can complete while later URBs are still being prepared:

CPU0                              CPU1 (<softirq>)
snd_usb_endpoint_start()
  prepare_outbound_urb(urb[0])
    ... -> next_packet_size()
  usb_submit_urb(urb[0])
  prepare_outbound_urb(urb[1])
    prepare_silent_urb()          snd_complete_urb(urb[0])
      next_packet_size()            prepare_outbound_urb(urb[0])
        read ep->sample_accum         prepare_silent_urb()
                                        next_packet_size()
                                          read/write ep->sample_accum
        write ep->sample_accum  <-- data race / lost update

Acquiring guard(spinlock_irqsave)(&ep->lock) in next_packet_size() would
serialize both the new CM6632A branch and the default branch.

> @@ -221,6 +256,23 @@ int snd_usb_endpoint_next_packet_size(struct snd_usb=
_endpoint *ep,
> =20
>  	packet =3D ctx->packet_size[idx];
>  	if (packet) {
> +		if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
> +			unsigned int maxf =3D ep->maxframesize & ~1U;
> +			unsigned int carry;
> +
> +			guard(spinlock_irqsave)(&ep->lock);
> +			packet +=3D ep->sample_accum;
> +			carry =3D packet & 1U;
> +			packet &=3D ~1U;
> +			if (packet > maxf) {
> +				carry +=3D packet - maxf;
> +				packet =3D maxf;
> +			}
> +			if (avail && packet >=3D avail)
> +				return -EAGAIN;
> +			ep->sample_accum =3D carry;
> +			return packet;
> +		}

[Severity: Low]
Can ep->sample_accum accumulate without an upper bound when packet exceeds
maxf?  snd_usb_handle_sync_urb() clamps out_packet->packet_size[i] to
ep->maxframesize rather than maxf, so on an implicit-feedback endpoint
with an odd ep->maxframesize, inbound sync packets of ep->maxframesize
frames grow carry on every packet until packet +=3D ep->sample_accum wraps
around (or, if ep->maxframesize =3D=3D 1, emits 0-frame packets while carry
keeps growing).

[Severity: Low]
Is it necessary to acquire ep->lock per packet here?
snd_usb_endpoint_next_packet_size() runs inside the per-packet loop of
prepare_playback_urb() (up to 8,000 times/s at High Speed) while
subs->lock is already held, contending with snd_usb_handle_sync_urb().
Doing the 2-frame carry quantization once per inbound URB under the
already-held ep->lock in snd_usb_handle_sync_urb() would avoid per-packet
locking here.

[ ... ]

> @@ -1336,7 +1390,8 @@ static int update_clock_ref_rate(struct snd_usb_aud=
io *chip,
>  				 struct snd_usb_endpoint *ep)
>  {
>  	struct snd_usb_clock_ref *clock =3D ep->clock_ref;
> -	int rate =3D ep->cur_rate;
> +	int rate =3D snd_usb_cm6632a_dsd_bus_rate(chip, ep->cur_audiofmt,
> +						ep->cur_rate);
> =20
>  	if (!clock || clock->rate =3D=3D rate)
>  		return rate;

[Severity: Medium]
Does storing the halved bus rate in clock->rate break callers that expect
ALSA frame rates?  In sound/usb/pcm.c, hw_rule_rate() tests
snd_usb_endpoint_get_clock_rate() directly against
SNDRV_PCM_HW_PARAM_RATE without doubling it back for CM6632A DSD.

Because snd_pcm_hw_params() runs snd_pcm_hw_refine() before
snd_usb_hw_params() can close the previously configured endpoint,
reconfiguring a DSD substream with hw_params without an intervening
hw_free sees the halved clock->rate and either rejects the same DSD rate
with -EINVAL or clamps to half speed.  Shared-clock PCM streams and
implicit-feedback sync endpoints hit the same unit mismatch, and
validate_sample_rate_table_v2v3() in sound/usb/format.c still probes
unhalved rates directly via snd_usb_set_sample_rate_v2v3().

> @@ -1459,7 +1514,7 @@ static int init_sample_rate(struct snd_usb_audio *c=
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
Does passing ep->cur_rate instead of rate ignore the reconciled rate
returned by update_clock_ref_rate()?  When clock->rate is already non-zero
(locked or mismatched), update_clock_ref_rate() preserves clock->rate and
returns it so init_sample_rate() does not reprogram the shared clock to a
conflicting frequency.

If stream A configures rate R1 and stream B configures a mismatched rate R2
before stream A prepares, preparing stream B first now programs the
hardware clock to R2 and clears clock->need_setup while clock->rate stays
R1, desynchronizing software clock tracking from hardware.

[Severity: Medium]
Can init_sample_rate() still skip SET_CUR before selecting altsetting 4,
despite QUIRK_FLAG_ALWAYS_SET_RATE?  QUIRK_FLAG_ALWAYS_SET_RATE is only
checked in set_sample_rate_v2v3(), which is never reached when
init_sample_rate() returns early on clock && !clock->need_setup.

Whenever clock->rate is already non-zero (for example, a concurrent PCM
stream or an implicit-feedback sync endpoint sharing the same clock_ref
prepared first), update_clock_ref_rate() returns without setting
clock->need_setup =3D true.  The same happens on retry after a failed
endpoint_set_interface() or with QUIRK_FLAG_FORCE_IFACE_RESET, so
snd_usb_endpoint_prepare() selects altsetting 4 without issuing SET_CUR,
preventing the AK4490 DAC from switching into DSD mode.

> diff --git a/sound/usb/pcm.c b/sound/usb/pcm.c
> index d4db7ac8bcf0e..e7a2bab61cfe8 100644
> --- a/sound/usb/pcm.c
> +++ b/sound/usb/pcm.c
> @@ -1632,6 +1632,10 @@ static int prepare_playback_urb(struct snd_usb_sub=
stream *subs,
>  		if (unlikely(ep->cur_format =3D=3D SNDRV_PCM_FORMAT_DSD_U16_LE &&
>  			     subs->cur_audiofmt->dsd_dop)) {
>  			fill_playback_urb_dsd_dop(subs, urb, bytes);
> +		} else if (unlikely(snd_usb_is_cm6632a_dsd(subs->stream->chip,
> +						   subs->cur_audiofmt) &&
> +				    ep->cur_format =3D=3D SNDRV_PCM_FORMAT_DSD_U32_LE)) {
> +			fill_playback_urb_cm6632a_dsd(subs, urb, bytes);
>  		} else if (unlikely(ep->cur_format =3D=3D SNDRV_PCM_FORMAT_DSD_U8 &&
>  				    subs->cur_audiofmt->dsd_bitrev)) {
>  			fill_playback_urb_dsd_bitrev(subs, urb, bytes);

[Severity: High]
Where is fill_playback_urb_cm6632a_dsd() defined?  There is no declaration
or definition for it anywhere in the tree, so sound/usb/pcm.c fails to
compile and the [L0][L1][R0][R1] DSD word repacking described in the
commit message is missing.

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

[Severity: Medium]
Do the format-detection checks here match snd_usb_is_cm6632a_dsd() and the
hardware geometry?  This returns SNDRV_PCM_FMTBIT_DSD_U32_LE without
checking or setting fp->dsd_raw, checking playback direction
(!(fp->endpoint & USB_DIR_IN)), or checking sample_bytes =3D=3D 4, whereas
snd_usb_is_cm6632a_dsd() requires fmt->dsd_raw and also omits a direction
check.

If interface 1 altsetting 4 does not advertise UAC2_FORMAT_TYPE_I_RAW_DATA,
parse_audio_format_i_type() still overwrites pcm_formats with
SNDRV_PCM_FMTBIT_DSD_U32_LE while snd_usb_is_cm6632a_dsd() returns false,
silently disabling clock halving, 16-byte quantization, and word
repacking.  A stereo capture or non-4-byte altsetting on interface 1
altsetting 4 would also be misclassified, and
Documentation/sound/alsa-configuration.rst documents dsd_cm6632a
generically without noting the hardcoded interface 1 altsetting 4
restriction.

[ ... ]

> diff --git a/sound/usb/usbaudio.h b/sound/usb/usbaudio.h
> index c6d59218d35f7..1a380aad2066d 100644
> --- a/sound/usb/usbaudio.h
> +++ b/sound/usb/usbaudio.h
[ ... ]
> @@ -338,5 +343,24 @@ enum {
>  #define QUIRK_FLAG_PLAYBACK_URB_FIXUP		QUIRK_FLAG(PLAYBACK_URB_FIXUP)
>  #define QUIRK_FLAG_ALWAYS_SET_RATE		QUIRK_FLAG(ALWAYS_SET_RATE)
>  #define QUIRK_FLAG_SWAP_RATES			QUIRK_FLAG(SWAP_RATES)
> +#define QUIRK_FLAG_DSD_CM6632A			QUIRK_FLAG(DSD_CM6632A)
> +
> +static inline bool snd_usb_is_cm6632a_dsd(const struct snd_usb_audio *ch=
ip,
> +					  const struct audioformat *fmt)
> +{
> +	return chip && (chip->quirk_flags & QUIRK_FLAG_DSD_CM6632A) &&
> +	       fmt && fmt->dsd_raw && fmt->channels =3D=3D 2 &&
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

[Severity: High]
Does this compile?  sound/usb/usbaudio.h only includes <sound/core.h>, so
struct audioformat (defined in card.h) is incomplete and
SNDRV_PCM_FMTBIT_DSD_U32_LE (from <sound/pcm.h>) is undeclared here.
Every sound/usb/*.c file includes usbaudio.h before card.h, and files like
sound/usb/helper.c include neither card.h nor <sound/pcm.h>, breaking the
build across sound/usb/.  Moving these helpers into sound/usb/card.h after
struct audioformat (or declaring them out-of-line) would fix the
dependency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227173447.3394=
0-1-zeleny@mail.ru?part=3D1
