Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798413169;
	b=zdaPvnzwkv/zWmjx+8V3kMGcftHALjMWTpno8/hPJkvVkeYZOed9dMss3N0q++Spx2KK
	 B/xO2kUkDLI7WWEjjBcQQnMzact0qlfV2u4N7MeJH9J+zbe090s5FgOaivPPPOvpRn+ox
	 XUiTfyaOYHCpeCPgvXBbzNiFJw0NjLU4m+J53DbJyVe/fkEvXWORihC2AcuVlObw6Kp32
	 QnTw9DsKavxw5mcQCopf437ciBZpHoRR+rZnpFzpMPK7/YWHpXrHAj17iSldhezk3XInj
	 P13kstJqgUwbJI367bj12XGKEnNTtxUl8txrc1UgPhl0AbosGD2iSuBTq26mB8IRpLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RLFpcNuYUXqzHY9XrDbft6yMvBd/KqcMEYvc1jljvFM=;
	b=KXorkhnJG/EImpyTzTjGCDLJvHG6eWKRP0XCZp30UcElNS+6rFmYqGc615CDx8rhdcIn
	 ydyyzB9QnpIXTCgNhP7AhwEuCZ9XVoV43LtDyEuy4vH/4OwLd6+tOm7d/uvQKu1wtjH4G
	 RIbwjRnEtlNMRNfXeY2NUAeS9IpEG8ylKx42Le77NdGcuKQmYz0dCTd9jYbwSykWbMuqC
	 QUvT5OEJSsUW1CCHM9q80CjuKy4pVYoEFuB371E67fMJ3xoPxgu6YYA3w4P0wCVi/JV5z
	 73fwQ+cDDiQ8tlaspQADginqiHZC9Ga0v5mcNFG4rwLyAdoo+zkLjb7PcdosLg4NJ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Op1TS5/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9322E606A32D
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 23:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Op1TS5/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D7051F000DC;
	Sun, 27 Dec 2026 23:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798413169;
	bh=RLFpcNuYUXqzHY9XrDbft6yMvBd/KqcMEYvc1jljvFM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Op1TS5/OOasWm0HzrRRsdcKlKXWJHN2KmfDe2IFU4Se1D+ep+2QfItvQx50wVB7T9
	 fkDNWTxIdsZ4u0k/lQHlnZwx4OA2sD8xtBU0I4y+Te3CjOrHKI40kbZkyE4c+thEow
	 iAQJq1msbPwgUBSikp2wKBLBAXkZ4t+P1x//rBo5Bbkh3u2Z0OjB2wLFon79KtX/zf
	 tZJbrlUd/OYyUbe+J+n1/lLB74Rj5lFnn0D6zfukL0o0CqB+y+vbRYmGNY7X2axQ8F
	 G6AW5vYgk7iWHqTwwnUqVqC9QOA8PoYvwzilOLvZRCSG+Pxa5ZpkohsiB/OaeTA1AG
	 v+fWROdA5N3Bg==
Message-ID: <sashiko-outbox-289862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10] ALSA: usb-audio: Add native DSD support for SMSL T1
 (CM6632A)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Lysyy" <zeleny@mail.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227225408.105042-1-zeleny@mail.ru>
References: <20261227165912.30701-1-zeleny@mail.ru>
 <20261227225408.105042-1-zeleny@mail.ru>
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
Date: Sun, 27 Dec 2026 23:12:49 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ALSA: usb-audio: set_sample_rate_v2v3() compares GET_CUR to
  unhalved rate
- [Medium] ALSA: usb-audio: clock_ref->rate mismatch with halved CM6632A
  DSD rate
- [Medium] ALSA: usb-audio: dsd_frame_carry overflow and 0-frame return
  on CM6632A
- [Low] ALSA: usb-audio: missing maxframesize < 2 check for CM6632A DSD
  setup
--

commit efa5909fb7c3b4fa40fa9bf2689a800a8fb24a84
Author: Andrey Lysyy <zeleny@mail.ru>

ALSA: usb-audio: Add native DSD support for SMSL T1 (CM6632A)

This commit adds native DSD playback support (DSD64 through DSD512) for
C-Media CM6632A devices such as the SMSL T1 via a new QUIRK_FLAG_DSD_CM6632A
quirk flag.  It halves the UAC2 bus clock rate, quantizes outbound
isochronous packet sizes to multiples of 16 bytes, and repacks 32-bit
interleaved DSD words into 64-bit per-channel blocks.

[ ... ]

> diff --git a/sound/usb/clock.c b/sound/usb/clock.c
> index 74f9923e50158..84ed0f40a2733 100644
> --- a/sound/usb/clock.c
> +++ b/sound/usb/clock.c
> @@ -619,8 +619,11 @@ int snd_usb_set_sample_rate_v2v3(struct snd_usb_audi=
o *chip,
>  	if (!writeable)
>  		return 0;
> =20
> +	int req_rate =3D rate;
> +
>  	if (chip->quirk_flags & QUIRK_FLAG_SWAP_RATES)
>  		rate =3D swap_base_rate(rate);
> +	rate =3D snd_usb_cm6632a_dsd_bus_rate(chip, fmt, rate);

[Severity: Medium]
Does set_sample_rate_v2v3() skip SET_CUR when QUIRK_FLAG_DSD_CM6632A is used
without QUIRK_FLAG_ALWAYS_SET_RATE?

When QUIRK_FLAG_ALWAYS_SET_RATE is unset, set_sample_rate_v2v3() compares
prev_rate from get_sample_rate_v2v3() against the unhalved nominal rate.
Switching from 88200 Hz PCM or DSD128 to DSD64 (nominal 88200 Hz, bus clock
44100 Hz) hits prev_rate =3D=3D rate and leaves the clock at 2x speed.

Comparing prev_rate against snd_usb_cm6632a_dsd_bus_rate(chip, fmt, rate)
would prevent the skipped SET_CUR when dsd_cm6632a is enabled standalone.

> @@ -631,7 +634,10 @@ int snd_usb_set_sample_rate_v2v3(struct snd_usb_audi=
o *chip,
>  	if (err < 0)
>  		return err;
> =20
> -	return get_sample_rate_v2v3(chip, fmt->iface, fmt->altsetting, clock);
> +	err =3D get_sample_rate_v2v3(chip, fmt->iface, fmt->altsetting, clock);
> +	if (err > 0 && err =3D=3D rate && rate !=3D req_rate)
> +		return req_rate;
> +	return err;
>  }

[Severity: Medium]
Can keeping clock_ref->rate at the unhalved nominal rate break shared UAC2
clock coordination?

update_clock_ref_rate() stores and compares ep->cur_rate without halving,
and init_sample_rate() returns early whenever clock && !clock->need_setup,
bypassing QUIRK_FLAG_ALWAYS_SET_RATE as well.

On an implicit-feedback stream, snd_usb_pcm_prepare() prepares
subs->sync_endpoint before subs->data_endpoint.  The IN capture endpoint
programs the unhalved rate and clears clock->need_setup, so the DSD playback
endpoint skips the halved SET_CUR and leaves the clock at 2x speed.

Concurrent streams sharing fp->clock hit a similar mismatch in
hw_rule_rate(), which constrains sibling streams to the unhalved
clock_ref->rate instead of the actual hardware bus clock.

[ ... ]

> diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
> index 4e92c4db9c48d..d6bb07a6adc58 100644
> --- a/sound/usb/endpoint.c
> +++ b/sound/usb/endpoint.c
> @@ -166,10 +166,28 @@ static int synced_next_packet_size(struct snd_usb_e=
ndpoint *ep,
>  	unsigned int phase;
>  	int ret;
> =20
> -	if (ep->fill_max)
> +	if (ep->fill_max) {
> +		if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
> +			ret =3D ep->maxframesize & ~1U;
> +			if (avail && ret >=3D avail)
> +				return -EAGAIN;
> +			return ret;
> +		}
>  		return ep->maxframesize;
> +	}

[Severity: Low]
Should snd_usb_endpoint_set_params() reject ep->maxframesize < 2 when
snd_usb_is_cm6632a_dsd() is true?

If a device advertises wMaxPacketSize < 16 bytes (ep->maxframesize =3D=3D 1=
),
synced_next_packet_size() and next_packet_size() mask ep->maxframesize & ~1U
to 0 frames, so prepare_playback_urb() returns -EAGAIN and
snd_usb_endpoint_start() fails with -EPIPE.

Meanwhile, snd_usb_endpoint_next_packet_size() skips quantization when
ep->maxframesize < 2 and emits 1-frame packets that bypass [L0][L1][R0][R1]
repacking in fill_playback_urb_cm6632a_dsd().  Returning -EINVAL in
snd_usb_endpoint_set_params() would reject this cleanly during hw_params.

[ ... ]

> @@ -221,6 +269,19 @@ int snd_usb_endpoint_next_packet_size(struct snd_usb=
_endpoint *ep,
> =20
>  	packet =3D ctx->packet_size[idx];
>  	if (packet) {
> +		if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt) &&
> +		    ep->maxframesize >=3D 2) {
> +			unsigned int maxf =3D ep->maxframesize & ~1U;
> +			unsigned int total, aligned;
> +
> +			guard(spinlock_irqsave)(&ep->lock);
> +			total =3D packet + ep->dsd_frame_carry;
> +			aligned =3D min(total & ~1U, maxf);
> +			if (avail && aligned >=3D avail)
> +				return -EAGAIN;
> +			ep->dsd_frame_carry =3D total - aligned;
> +			return aligned;
> +		}
>  		packet =3D min(packet, ep->maxframesize);

[Severity: Medium]
Can ep->dsd_frame_carry grow without bound or return a 0-frame packet here?

snd_usb_handle_sync_urb() caps queued feedback sizes to ep->maxframesize
rather than maxf.  When ep->maxframesize is odd, each full-size packet
(maxf + 1) clamps aligned to maxf and adds 1 to ep->dsd_frame_carry, pinning
later packets to maxf and eventually wrapping packet + ep->dsd_frame_carry.

Also, when packet =3D=3D 1 and ep->dsd_frame_carry =3D=3D 0, aligned is 0, =
so the
avail check is skipped, ep->dsd_frame_carry becomes 1, and 0 is returned.
On a 1-packet URB, prepare_silent_urb() then returns -EPIPE (triggering an
XRUN), and prepare_playback_urb() returns -EAGAIN after dequeuing the entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227225408.1050=
42-1-zeleny@mail.ru?part=3D1
