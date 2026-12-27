Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391747;
	b=h1DbIWUjroH3ENcgzjlE78vVWBY17tudk8cD07yKrMK3e5BZlIaftCIbd+6r2fCh+4eX
	 /WLRT7VaILFw7BKIkSUNx7hHp3sLcJNa8dBSSMWRNDrO6vfciTzVSWHcm+kO6KCtd0wl+
	 RJZ7WO8yAMGcJgqBhcdRGhHSJGoUASceC+rZIlq8louy7yOosXNx8kfqS2GRXy/XeMmfC
	 903/tBX8HuJldcPvce+v2Rr8cXmkobPcADTUD+SPdxeb4XgqzQKcG9pPnzF9Nxh28iTwu
	 +HPzbgCuW6CkZEm2q6VnXWup3BSa4jbIDuCl+LKTIFv4Rr7VR4CA1EUxjZ4nF3NdNzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391747;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qBGSJ+qc3dlcH2QHn5xeNJOqJ1Q9GpFnHX6kb1Tqpmo=;
	b=CIdNKTmE6MQB7rpVELO1SsQLmO73o32GjR2XHwCgvZh7QQXUzyEIGw6lyJLmj0aKUV72
	 9Ib1IE3hdRTMs8U/3/Em/3dntob6XhOA5tgKgK1Mr5mPKE5txr6SsEOLr9bTnFHyElzfM
	 ohG4uWMx5rVxeUjJPHzXfjVIpUbEZAxImiuad/i6nIQYGFyWAYQIuPsIb8RMHLqzaeqf9
	 Knza3B5RrQYdyhvD55xgCzNdYVsNg2GpzYZeMatFHkBnq39w14qrAfd4/MEX1HqdETtWt
	 oZkQkJVz1KPsE4SYnphXQyJ5eCzJAyXwLDqIg2D2BhQwZ2eEU1iyypJPLn9pCdAv1iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZBgYsqZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9450E606A331
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 17:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZBgYsqZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 413FD1F000DD;
	Sun, 27 Dec 2026 17:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798391747;
	bh=qBGSJ+qc3dlcH2QHn5xeNJOqJ1Q9GpFnHX6kb1Tqpmo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FZBgYsqZhB4SUbt3Y01Ng3FtgcpXkcNoovcFSMIpEcbQdKgW+hm7FgaPNBp804ptB
	 MuXkAKhugTM/F6lA+AQcKTl3R0Jar9S0oPDL652ExVITNuVnFKr9+DwZYdP1Xoy5Qc
	 MHAepq8tKRp3UwLsoesUXUaCcmdkVnAVDNBzgosi7maw3lEerHm3cdhYflWyiMO91g
	 jyma5QQOfzTHU14oGT2NyzXhObH6foaH3a/A2dXj8kMNhy2A9A6SZ02eze5eRnYdub
	 BD5zD71YWrUrxk6SUtfLyHNVusQZAcNSXLGqhLoKrok6L4MVTLguFLl7OAutxtoKAm
	 Z+VG73TqOkFYw==
Message-ID: <sashiko-outbox-289692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: usb-audio: Add native DSD support for SMSL T1
 (CM6632A)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Lysyy" <zeleny@mail.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227165912.30701-1-zeleny@mail.ru>
References: <20261227165912.30701-1-zeleny@mail.ru>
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
Date: Sun, 27 Dec 2026 17:15:46 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ALSA: usb-audio: clock_ref->rate caches unhalved CM6632A DSD
  rate
- [Medium] ALSA: usb-audio: CM6632A packet quantization drops odd frames
  without carry
- [Medium] ALSA: usb-audio: ep->fill_max bypasses CM6632A 2-frame DSD
  quantization
- [Medium] ALSA: usb-audio: inconsistent CM6632A DSD predicates and
  geometry checks
--

commit 9ae946fdc476345d6c2a62de7a28bf64730e4c42
Author: Andrey Lysyy <zeleny@mail.ru>

ALSA: usb-audio: Add native DSD support for SMSL T1 (CM6632A)

This commit adds the QUIRK_FLAG_DSD_CM6632A quirk flag and enables it for
the SMSL T1 DAC (0x0d8c:0x0062) to support native DSD playback.  It exposes
SNDRV_PCM_FMTBIT_DSD_U32_LE on interface 1 altsetting 4, halves the
programmed clock rate for raw DSD, quantizes packets to 2 frames, and
repacks 32-bit interleaved DSD words into 64-bit per-channel blocks.

> diff --git a/sound/usb/clock.c b/sound/usb/clock.c
> index 74f9923e50158..7d0af22f93af9 100644
> --- a/sound/usb/clock.c
> +++ b/sound/usb/clock.c
> @@ -708,6 +708,11 @@ static int set_sample_rate_v2v3(struct snd_usb_audio=
 *chip,
>  int snd_usb_init_sample_rate(struct snd_usb_audio *chip,
>  			     const struct audioformat *fmt, int rate)
>  {
> +	if ((chip->quirk_flags & QUIRK_FLAG_DSD_CM6632A) &&
> +	    fmt && fmt->dsd_raw &&
> +	    (rate =3D=3D 88200 || rate =3D=3D 176400 || rate =3D=3D 352800 || r=
ate =3D=3D 705600))
> +		rate /=3D 2;
> +
>  	usb_audio_dbg(chip, "%d:%d Set sample rate %d, clock %d\n",
>  		      fmt->iface, fmt->altsetting, rate, fmt->clock);

[Severity: Medium]
Does halving the rate inside snd_usb_init_sample_rate() leave
snd_usb_clock_ref caching the unhalved ALSA rate while the hardware clock
is programmed to half that rate?

When two endpoints share a UAC2 clock and PCM is already running at 88200
Hz, opening DSD64 at 88200 Hz matches clock->rate in
update_clock_ref_rate().  init_sample_rate() then returns early, leaving
the clock at 88200 Hz without sending SET_CUR to enter DSD mode.

This also makes hw_rule_rate() expose the unhalved rate to concurrent PCM
streams, lets a non-DSD implicit-feedback sync endpoint clear
clock->need_setup before data_endpoint prepares, and is bypassed by
validate_sample_rate_table_v2v3() under QUIRK_FLAG_VALIDATE_RATES.

> diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
> index 4e92c4db9c48d..c254f13e9b170 100644
> --- a/sound/usb/endpoint.c
> +++ b/sound/usb/endpoint.c

[ ... ]

> @@ -170,6 +177,17 @@ static int synced_next_packet_size(struct snd_usb_en=
dpoint *ep,
>  		return ep->maxframesize;
> =20
>  	guard(spinlock_irqsave)(&ep->lock);
> +	if (is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {

[ ... ]

> @@ -191,6 +209,26 @@ static int next_packet_size(struct snd_usb_endpoint =
*ep, unsigned int avail)
>  	if (ep->fill_max)
>  		return ep->maxframesize;
> =20
> +	if (is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {

[Severity: Medium]
Can ep->fill_max bypass the 2-frame quantization here and in
synced_next_packet_size() when ep->maxframesize is odd?

snd_usb_endpoint_set_params() computes ep->maxframesize without rounding
to an even frame count.  With UAC_EP_CS_ATTR_FILL_MAX and an odd
maxframesize, both functions return odd frame counts, splitting 16-byte
DSD blocks and misaligning fill_playback_urb_cm6632a_dsd().

[ ... ]

> @@ -222,6 +260,8 @@ int snd_usb_endpoint_next_packet_size(struct snd_usb_=
endpoint *ep,
>  	packet =3D ctx->packet_size[idx];
>  	if (packet) {
>  		packet =3D min(packet, ep->maxframesize);
> +		if (is_cm6632a_dsd(ep->chip, ep->cur_audiofmt))
> +			packet &=3D ~1U;
>  		if (avail && packet >=3D avail)
>  			return -EAGAIN;
>  		return packet;

[Severity: Medium]
Does masking packet with ~1U drop odd frames permanently without carrying
the remainder to later packets?

For implicit-feedback streams, snd_usb_handle_sync_urb() fills
ctx->packet_size[idx] with exact capture frame counts.  At DSD64 (11.025
frames per microframe), nearly every 11-frame packet is truncated to 10,
slowing playback by ~8.8% and causing underruns (or 0-frame packets).

[ ... ]

> diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> index c6dbe5457e7fd..7452e37c22c58 100644
> --- a/sound/usb/quirks.c
> +++ b/sound/usb/quirks.c
> @@ -2260,9 +2260,14 @@ void snd_usb_ctl_msg_quirk(struct usb_device *dev,=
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
> +	    fp->iface =3D=3D 1 && fp->altsetting =3D=3D 4)
> +		return SNDRV_PCM_FMTBIT_DSD_U32_LE;
> +
>  	struct usb_interface *iface;

[Severity: Medium]
Should this check agree with the runtime hooks on dsd_raw and validate
playback direction, channels =3D=3D 2, and sample_bytes =3D=3D 4?

This matches iface 1 altsetting 4 without checking fp->dsd_raw, while the
runtime hooks in clock.c, endpoint.c, and pcm.c all gate on dsd_raw.  If
altsetting 4 lacks UAC2_FORMAT_TYPE_I_RAW_DATA, its format is still
replaced with DSD_U32_LE while rate halving and repacking are skipped.

Conversely, another altsetting or capture stream with RAW_DATA is not
matched here (unlike the generic dsd_cm6632a docs), yet clock.c and
endpoint.c still halve its rate and quantize packets without checking
playback direction or DSD_U32_LE.

Neither this check nor the runtime hooks verify channels =3D=3D 2 or
sample_bytes =3D=3D 4, even though fill_playback_urb_cm6632a_dsd() hardcodes
stereo 32-bit 16-byte repacking and endpoint.c assumes 8-byte frames.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227165912.3070=
1-1-zeleny@mail.ru?part=3D1
