Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431505;
	b=WRHbNvdAWuBUwuojGRGadfGxuAXadKP0nlFI0yM6IFA9ESLiqxsybBD9qNb1gtb9YgxF
	 HV25i97zkMudc9WMb2fw8EctSaUE4p0EiauhQDQhMoR4jz807B02FvRfPUMC5JPGsJxQa
	 V/YmO6CwhJ6hBUwjQwxC9et8a7DugVJGQoMN3wNyBu2W7PAzGNOkpyqbO+cORKYllWK/m
	 ZB3Ug+A8wZSOoUKTT3uIlqT6+AvMddOUASyou/xMHzZ3cPiy6eDrfXos0h8QuFVsIZiBO
	 6tno5w14QDI5vcFgCPcHlFqWPA7LTbhMhkib36Of0gnAIZ6pzO1rTLkl30n1l1glUUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431505;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cpfQ1SjGW3akbdfVWGjLZiT2k8xkSQXNBl3uyLJ8daY=;
	b=Lvex3kMu//mOF2hqPaf4xkyxMinNz5z6lJ+ec0uDSYV06mPEORWLUjsgn5ZX/WdU0XZW
	 OXN7iet0DDT/3G7orKQoE12EXaL4uP4CTJx/JnZ63qf4mkDuZ2G/D5Cfa8ee/Pb404R88
	 R2CQXZJPWTz2eVskO3iEyzG41PwTukCghaLfyrfmBP6LgECpbHdOGJVCwfMcfcqDCnxP+
	 YBYXaKMV4OWQ1gVMC7EK5nE2DSC4GkORZYInJUv+JywTlCjv0Z//tUSZ7SH1ulxCb17+E
	 P079Th/oOrrPYpTI9uRmKf+rsIKnnNcr6CQqxg0ANDVh+Ge8oEnm9iZyhVXV2Oghx8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7nX3G4b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF110606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7nX3G4b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88EAF1F00936;
	Wed, 16 Dec 2026 14:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431505;
	bh=cpfQ1SjGW3akbdfVWGjLZiT2k8xkSQXNBl3uyLJ8daY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d7nX3G4b+q2yNiQuEULTGnpBULX8JRry9+bXP6D3uCGu3WQ1n0un4ODjK+yFoiYLv
	 EYcLOZHwNUgWLtnnrCf6Ez4p7v18NE2Xd1bpeEXGxS3RDOZ7bVyA4hhJaSj9Wd6Cdq
	 eYLXgN0RA8AUS9FOJ4to94BfsKJ9Px+wg5174m3P1GhA2CgbgsA1u8KlQQh+9asZ4G
	 Jgq4A43nFiMorMRhDJ0lGiSaeliOA7frpWTG7xSNFu+eeJzdw3m/tIFOyXfjdvF3Z/
	 5XOjMxa9DVspB6xa/usEznmtrilgWBcBMYRO9jirf9oHm0R9rnQxjpbw5KFbNvjR9W
	 0bOK06U/USlYA==
Message-ID: <sashiko-outbox-273225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 19/22] ALSA: mixer_audient: Add Audient iD14 MkI
 controls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216140510.908450-20-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
 <20261216140510.908450-20-mrwillporter@gmail.com>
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
Date: Wed, 16 Dec 2026 14:31:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: mixer_audient: race on elem->cached with
  snd_usb_mixer_interrupt_v2()
--

commit aeb05118d1eefffda94ea2cd0bb82179023f794b
Author: Will Porter <mrwillporter@gmail.com>

ALSA: mixer_audient: Add Audient iD14 MkI controls

This commit adds Audient iD14 MkI mixer, monitor controller, routing, and
write-only input and mode controls to mixer_audient.c, registers the device
ID in mixer_quirks.c, and hides the generic feature and mixer unit controls
in mixer_maps.c.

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
Can these cached mixer matrix controls race with
snd_usb_mixer_interrupt_v2() on elem->cached?

Each entry in snd_audient_id14_mk1_matrix[] uses SND_AUDIENT_TYPE_MIXER
(unit 0x3c, cached, get_cur_broken =3D=3D 0) and is published in
mixer->id_elems[0x3c].

snd_audient_raw_get_one() and snd_audient_raw_set_one() hold mixer->lock
across the USB transfer and then update elem->cached and
elem->cache_val[cidx].  Meanwhile, snd_usb_mixer_interrupt_v2() clears
info->cached in URB completion context without mixer->lock:

CPU0                                CPU1 (URB completion)
snd_audient_raw_get_one()
  snd_audient_get_cur() -> V_old
                                    snd_usb_mixer_interrupt_v2()
                                      clear_bit(channel, info->cached)
                                      snd_ctl_notify(...)
  set_bit(cidx, elem->cached)
  elem->cache_val[cidx] =3D V_old  <-- overwrites invalidation

If a UAC2_CS_CUR status interrupt for unit 0x3c arrives while a get or
set is in flight, the invalidation is lost and later reads return stale
cached values until another interrupt or write occurs.

For a channel 0 notification, snd_usb_mixer_interrupt_v2() also calls
bitmap_zero(info->cached, MAX_CHANNELS + 1).  Since MAX_CHANNELS + 1 is
65, bitmap_zero() runs a non-atomic memset() concurrently with set_bit()
and test_bit(), causing a data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216140510.9084=
50-1-mrwillporter@gmail.com?part=3D19
