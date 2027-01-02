Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855629;
	b=HT2BLud5CwUqZj7Zh+n1ySk1qQYs8aNQkMwH5llO651gpkokBUAvd8NZ3xrbk4ZhIMa+
	 YW6JBiQ6C9pvLNTIhw8AXHSJ6mSoupl4xp08NCzW5sl5mr/UJMEsEra0RV7OQ5k/iSRem
	 A5MiVDn8ZX9X/zXGGNTOexLCmCr+XVSzyS3q7sGKIX/1r42FV0oV6YUMFnyM8apsUF86+
	 ugIkKCcikUGIGFXOVEQib/xJbB1QI48a/ui8NMQqojFZqaE4sqaq4KMT4XMfQaEIi1iPV
	 uFCiIP42S0Nk3YfBF4K/GQqkMz1IDuJd7thiJtPhQMNjYMAyIXOXo/C04KN7Fsbsg+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zFaVS53Xd1MGO+z9fZWyaiclW/xQWKj5GVp6vBUN+8c=;
	b=y2IXmydSoRWsOHb9XhGR0bk8Q2G38jdiYnIJ12VFSusFr4LF/WU4YeM1MAg2R7b9F9T1
	 A+HOngzWKf1yMJZe3F7yzGf+xx/uYPCzVQTc7g/pT4UHw//mZ6HG1HtICiXBIw6Pnao9S
	 4+bKqd2WZ7uIpavnfK/xdKr4FN3YfzM6KSOmCONr8wevx7i7Xf2Y4kA08Tyq1vYQpBv2B
	 0XFuaYQ1bA9vDgEr74nebELrAAZgcy6FpCPO6tJmqgspF3m0eTvPoZxVq1z6GRg+G/M1h
	 De66bL9oOp1qI9JiwC3lhFE+aSR9MWH+ct0yvtcB17mC0HcKK+oy6ciMNQWMEBe14DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/zaNiEW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947B3606A31F
	for <linux-sound@vger.kernel.org>; Sat,  2 Jan 2027 02:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/zaNiEW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1385D1F000CA;
	Sat,  2 Jan 2027 02:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798855629;
	bh=zFaVS53Xd1MGO+z9fZWyaiclW/xQWKj5GVp6vBUN+8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e/zaNiEWT5WWAmHt+8Sfb3U90qlFfyaoGIBbmok04fAU/7VXCK0D2uI//erVj9JE/
	 n6wemCDi5zhEP6pe1Yh/xpSq0iiKe7tvsjbXt6iwsbuPMx9PDh+orW7nEl7FDI+T3c
	 yeg2IjiHEOh6cUqx0xEs7j0bDibsO1Rm4lamX5KHiTeASebCOrlWipAc7k+8vHSbLl
	 AK1bSnIBvlYkbqqpweJ6uAKNhBJjinxHkWPwgV3/8l678Mo+S//H6q8M8SOxILEyk6
	 k6XXe4faS1W+lrsZDIG4mAZ5xK1ts5sPKPBUhh59/0y1ur598bA2wdN9ydxzrZXnhE
	 T2q6l6ZaGGeHw==
Message-ID: <sashiko-outbox-295131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ALSA: docs: Fix the resolution formula for
 snd-aloop utimers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chase Fiore" <chasefiore@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20270101205639-aloop-period-9a6685ce811f-1@mail.gmail.com>
References: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com>
 <20270101205639-aloop-period-9a6685ce811f-1@mail.gmail.com>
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
Date: Sat, 02 Jan 2027 02:07:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: docs: utimer resolution formula mismatches 32-bit
  pcm_timer
--

commit 67a5280c356458190b15fa49632e3459cefbd5a6
Author: Chase Fiore <chasefiore@gmail.com>

ALSA: docs: Fix the resolution formula for snd-aloop utimers

This commit updates the snd-aloop utimer resolution formula in
Documentation/sound/utimers.rst to multiply by period_size before
dividing by frame_rate, and notes that snd-aloop requires the exact
period time in nanoseconds rounded down.

> diff --git a/Documentation/sound/utimers.rst b/Documentation/sound/utimer=
s.rst
> index ec21567d3f723..a11d44064997c 100644
> --- a/Documentation/sound/utimers.rst
> +++ b/Documentation/sound/utimers.rst
> @@ -118,8 +118,10 @@ Where ``utimer_id`` is the id of the timer you creat=
ed with
>  userspace-driven timers device (``SNDRV_TIMER_GLOBAL_UDRIVEN``).
> =20
>  ``resolution`` for the userspace-driven ALSA timer used with snd-aloop
> -should be calculated as ``1000000000ULL / frame_rate * period_size`` as
> +should be calculated as ``1000000000ULL * period_size / frame_rate`` as
>  the timer is going to tick every time a new period of frames is ready.
> +Multiply before dividing: snd-aloop stops the stream if the resolution is
> +not exactly the period time in nanoseconds, rounded down.

[Severity: Low]
Does this formula match runtime->timer_resolution on 32-bit kernels?

snd_pcm_timer_resolution_change() uses unsigned long arithmetic, so when
mult * fsize overflows 32 bits it halves mult and multiplies by post after
dividing by rate:

sound/core/pcm_timer.c:snd_pcm_timer_resolution_change() {
    ...
	while ((mult * fsize) / fsize !=3D mult) {
		mult /=3D 2;
		post *=3D 2;
	}
    ...
	runtime->timer_resolution =3D (mult * fsize / rate) * post;
}

For 512 frames at 44100 Hz on a 32-bit kernel, this produces 11609976 ns
instead of 11609977 ns from the documented formula.  Because
loopback_snd_timer_check_resolution() checks for exact equality against
runtime->timer_resolution, snd-aloop still stops the stream with an xrun.

Should this note the 32-bit divergence, or should
snd_pcm_timer_resolution_change() be changed to 64-bit arithmetic?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101205639-aloo=
p-period-9a6685ce811f-0@mail.gmail.com?part=3D1
