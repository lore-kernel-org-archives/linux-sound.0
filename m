Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578179;
	b=CULnPf4TCnA3No7SUXBh0N0FmZCh8mjD3cnJvOpNBBHtgwifnGGXvqnqPBjOuifF+GU3
	 psyY5zgkohSScH+Pl4Dn11kR1wVKT9sBRL6oHLTw+wRxc1Rf0AyADuKy9UzlI/Jz7zlIS
	 uLB1WBT+tm7QOPtH67cipAyE5MkBB2MxZaBW7i8XxawsSsOK2/OrQrUcD5cY8RMmQV2ZD
	 hlcym4UQOgGp4sCRkVSAkCTDiLSs6+2BLc2hCXqK9k721R7k9/njRTG0QTr0ZttMR/f3I
	 kbek6kLhEzZS4CrrCyHzdIFLUrDip7Tfmd6lmEINWKGIsF4bXyImtwMN1thhg0hXBFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oeRr69xMUSY/aeK1904kgNh1/0LJAojCcYKfnqpieJ4=;
	b=4K/zQtBo9wVV6DvlfL0ss+KKCnh2qfXCikK9IBX3R0xCESXeR1lFFPQkrKHI5IlhgP31
	 WkYOs2gfOx7ZGbiNaL5Nhi0l08zOpb8Sq75H5KdX6tNECHnrtmFAuHgmuMLDEmT1wDVLB
	 gOFzZ12sgeNIzqLEcmMo4zCHhQjID34FHDPGPe4jbS3RBrvaPRyvgEZsRRoI+67A7B/Wc
	 v0ELLzoK84BwnNuXPXTfbpdy5LrZO0rPDwlwXZWN6POfDZPT6lmoOm3GxoBcFA1Lk43Od
	 juBr64B5YLwSHAdpKoUzSaccA/NrKYoJCeYqgWeI8U2iIAe9Gc21Rrcpf/rX5+BikHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSij0xfX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D4F606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSij0xfX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E6051F0092B;
	Sun,  6 Dec 2026 17:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578179;
	bh=oeRr69xMUSY/aeK1904kgNh1/0LJAojCcYKfnqpieJ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gSij0xfXGLog9qiw/3keHx7iL4Qb5DRBuEwbZPZdQMj1LsrT+yGECu8c9ffc3hCab
	 gyJEa6WCM3cIHw6SKqkP56TKBDIdUF2kz0AURDJYVLdFRhI20rdjrD9b7GUaQPJ84E
	 yn3uYhzAmUpiNWtCJukiK2pWwyLwhbs+asdCqI/8XE8bh9+4rr8UftPn2dOQMQfbe3
	 KYV39SlUX9C3lobp0ugH/g6Nhn+pwvhKz/bJhnVO7aHAo9mSms1InziNmZlbxLYHhd
	 8Cx+7xExZdbl+E3U19I6Q8EikAKsJBVHFEnszfwGAVXEFO+AHhF4M21RtEadoT+DZ9
	 quLFQZEa9BR2w==
Message-ID: <sashiko-outbox-252652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 19/21] ALSA: mixer_audient: Add Audient iD14 MkI
 controls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261206164605.3509988-20-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
 <20261206164605.3509988-20-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:29:38 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: usb-audio: snd_audient_add_ctrl() lacks resume for
  cached controls
- [Low] ALSA: usb-audio: commit message misstates probe reads and
  control flags
--

commit f787924feee0d81a3959d3f08519f5e1aec38c02
Author: Will Porter <mrwillporter@gmail.com>

ALSA: mixer_audient: Add Audient iD14 MkI controls

This commit adds ALSA mixer control definitions and mixer map entries
for the Audient iD14 MkI, covering monitor, routing, input boost and
polarity, talkback, digital input mode, and the mixer matrix.

> map. The driver reads each crosspoint at probe and writes nothing to
> the mixer.

[ ... ]

> These controls use the cache, init and force-set flags: they show the
> last value written, every put sends its value, and the probe writes

[Severity: Low]
Are these two commit message descriptions accurate?  SND_AUDIENT_TYPE_MIXER
only sets SND_AUDIENT_CTYPE_FLAGS_SIGNED and SND_AUDIENT_CTYPE_FLAGS_CACHE,
and snd_audient_add_ctrl() does not read crosspoints at probe; the cache is
populated lazily on first access.

Also, ID14_WO uses SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN rather than a
force-set flag.

[ ... ]

> diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
> index 77f48d9a74917..62f87283485d0 100644
> --- a/sound/usb/mixer_audient.c
> +++ b/sound/usb/mixer_audient.c

[ ... ]

> @@ -61,6 +85,154 @@ struct snd_audient_enum {

[ ... ]

> +/*
> + * Write-only: GET stalls or does not report writes. Show the last value
> + * written, write the init value at probe, and send every put.
> + */
> +#define ID14_WO	(SND_AUDIENT_CTYPE_FLAGS_CACHE		\
> +		 | SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN	\
> +		 | SND_AUDIENT_CTYPE_FLAGS_INIT_HW)

[Severity: Medium]
Does snd_audient_add_ctrl() leave elem->head.resume unset for these cached
controls?  On suspend/resume or reset-resume, usb_audio_resume() calls
snd_usb_mixer_resume(), which relies on list->resume to restore cached
controls without re-probing.

When a bus-powered iD14 MkI loses power across suspend, the hardware resets
to power-on defaults while elem->cached and elem->cache_val[] retain
pre-suspend values.  Reads of the ID14_WO controls then return stale values
that disagree with the hardware.

For the SND_AUDIENT_TYPE_MIXER crosspoints (without GET_BROKEN), writing
back the pre-suspend level via alsactl restore hits val =3D=3D value in
snd_audient_raw_set_one() and skips snd_audient_set_cur(), so userspace
cannot restore those levels without writing a different value first.

Setting elem->head.resume in snd_audient_add_ctrl() to write back cached
values on resume would keep the cache and hardware in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206164605.3509=
988-1-mrwillporter@gmail.com?part=3D19
