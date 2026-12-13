Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139152;
	b=cx3u+43dN/YlD5u1UXbym1tqvo4ib7pqsqwRhUCQL14oGMQ26ScMwJGjWqqkAEhpKAX/
	 wRAO+0b0FzCa9N7M8BghJx00QPwS/yk3T37vgrCdyTMmuAEQf3TXXpVQv9byDe+t+Mn1U
	 vYV1ucoeP/DBDqYAuIYGPTK2/9ZJKgNAU39bq8QMScNfFRGxNzw8qNyPh6geg8w+FgsQn
	 R2com2MFpwpXhDeqwF7cdFLzxs02Qke9pWGD7nBK4US9waTwlNXy0TYpFYaBPtXhd5HNn
	 AF/lPg/i0Vh+AMc8rbY2A+yJKX9kU7UWCYamJnJ6N3K6iBEYNw+VpAWO1q7VjUvQ/vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8khGJANNHNvvnzFEQ/HMVhTvvZThAGZb1y6cAvsPjoc=;
	b=gFz7qYj8QEoFq/FsC6mmarZXbjCMZs/HXeQPSDnIjeca4qvxxDFuAIq5bw2LhWOWipfP
	 b3aJFkqvEsDwvOdoJN9JR2ozW3N5BQdlFnwruwXZ0DMZiT7wnriLVadtjuikqgW06y4O+
	 /WKWw4eLsiRDeGqAqTivqcu1spTFkXLsejhji0ehR2fiZk0bdFL/s0kdbCnzeRG2yeH5D
	 QjP9DbB0HD8INx1Arou+MCxKGZIvM9sB+vrcHedcBDI/PzrFQR5gUcGvzCQ2vZmu15hZL
	 HNcWZAqdU92EJHqnU5gszHuy9aqeGGn1zMKTRe1CnLcdXBsuu64PJoseJKs/xfQMvGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sk0nDEXV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF75606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sk0nDEXV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE84A1F01562;
	Sun, 13 Dec 2026 05:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797139152;
	bh=8khGJANNHNvvnzFEQ/HMVhTvvZThAGZb1y6cAvsPjoc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sk0nDEXVEE/HtrNmdmNTWzZFI72UyGPSnGMw3TzxrKYH2wBYpZTWDU0vTQrzrQL4q
	 zEW2QbS94kknGWD+OSThtoZkOXmUpYqyxbL9UkwA20N74ktmvP8QikvqlwTrK2pZkQ
	 AO229oL4SO3UXhgmrZr+BNAELxjJVNsQjvsHwLHtINuQfyHiJawDZXkbApCXmzBORW
	 EXy1WVvqPL1qPmhPCXKDIgdRRm4i1/AksmEJ08HQSYLqsBma8uB3KkiEZDinakPQv/
	 02RfQWWnEhaINboBh4v+61CR7qyzOEO5Zifac1y89ac8F8UgKTfxaSv40Pe3/JRZaR
	 7gwUvxzBSd/Xw==
Message-ID: <sashiko-outbox-266307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 19/22] ALSA: mixer_audient: Add Audient iD14 MkI
 controls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213050334.4145299-20-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
 <20261213050334.4145299-20-mrwillporter@gmail.com>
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
Date: Sun, 13 Dec 2026 05:19:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: mixer_audient: race on elem->cached with
  snd_usb_mixer_interrupt_v2()
--

commit 866fb7d55a6a439e04a6e345790ee5e8690a67bf
Author: Will Porter <mrwillporter@gmail.com>

ALSA: mixer_audient: Add Audient iD14 MkI controls

This commit adds ALSA mixer control and matrix tables for the Audient
iD14 MkI (2708:0002), wires it up in mixer_quirks.c, and hides the
generic feature and mixer unit controls in mixer_maps.c.

> diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
> index dfb800289fb61..7e217eb2159b9 100644
> --- a/sound/usb/mixer_audient.c
> +++ b/sound/usb/mixer_audient.c

[ ... ]

> +/*
> + * iD14 MkI mixer: unit 60, 14 inputs x 4 outputs, CN =3D input * 4 + ou=
tput
> + * (outputs Main L, Main R, Cue L, Cue R). Each input has a Main and a C=
ue
> + * pair, so with 2 channels per element, element n starts at CN 2 * n.
> + */
> +#define ID14_MIX(in) "Mix Main " in " Playback Volume",	\
> +		     "Mix Cue " in " Playback Volume"
> +
> +static const char *const snd_audient_id14_mk1_matrix[] =3D {
> +	ID14_MIX("Mic 1"), ID14_MIX("Mic 2"),
> +	ID14_MIX("Digi 1"), ID14_MIX("Digi 2"),
> +	ID14_MIX("Digi 3"), ID14_MIX("Digi 4"),
> +	ID14_MIX("Digi 5"), ID14_MIX("Digi 6"),
> +	ID14_MIX("Digi 7"), ID14_MIX("Digi 8"),
> +	ID14_MIX("DAW 1"), ID14_MIX("DAW 2"),
> +	ID14_MIX("DAW 3"), ID14_MIX("DAW 4"),
> +	NULL
> +};

[Severity: Medium]
Can these matrix controls race on elem->cached with
snd_usb_mixer_interrupt_v2()?

Each entry in snd_audient_id14_mk1_matrix[] uses SND_AUDIENT_TYPE_MIXER,
which caches values with get_cur_broken cleared on unit 0x3c.
snd_audient_raw_get_one() and snd_audient_raw_set_one() run under
mixer->lock, perform a blocking USB transfer, and then unconditionally
re-populate elem->cached and elem->cache_val[cidx].

Meanwhile, snd_usb_mixer_interrupt_v2() runs in URB completion context
without taking mixer->lock and invalidates info->cached before calling
snd_ctl_notify():

CPU0 (get/set)                    CPU1 (URB completion)
snd_audient_raw_get_one()
  snd_audient_get_cur() -> old
                                  snd_usb_mixer_interrupt_v2()
                                    clear_bit(channel, info->cached)
                                    snd_ctl_notify(...)
  set_bit(cidx, elem->cached)     <-- restores stale cache entry
  elem->cache_val[cidx] =3D old

Subsequent userspace reads then hit the cache and return the stale
crosspoint value until another interrupt or write occurs.

In addition, when a channel 0 (master) notification arrives,
snd_usb_mixer_interrupt_v2() runs non-atomic bitmap_zero() on
info->cached concurrently with test_bit() and set_bit() in
snd_audient_raw_get_one() and snd_audient_raw_set_one(), resulting in a
data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213050334.4145=
299-1-mrwillporter@gmail.com?part=3D19
