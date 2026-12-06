Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579703;
	b=4BX1XYkWEDX4nJHS9rlBBAnlb62TLD1y3z5pojcQHY32FcCTLfFix3zfhncYQkyQZSo6
	 eUKzsqWb2bDzj/9nv0qj2w6cPM/pFiUgoFvCwYkM1T/l2ijbQyEPn6SVA2VsQnGl4GcwN
	 N+F9Bk08C7yZX3i3QIy8Z6w/RbpF3HoGnw4rWDANPutzIECm2fTNhiSg8CtkEYXGirldU
	 NSzXIMGlQga3lYGit5xF36LG+4n8DzIStl4i+k2J4equMev5sYGZPUpPJORnNSJqT2BlF
	 rqAfaQnrQdDTRcjkv8zX2c3xvviEBQ0M0jlkTL+dGe5glXWhtZfG3WTvbUb3CvPau1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4yj4hcCGlLYb21M3mYzdm/+RKB73GnJw/ZlkHdj2e9c=;
	b=yIAM9weB9x0VAQ6UvaQQOJEZgvsml96FQe926zEw7QpzlxCj/SDG7pbSxFGHmCyHq6Kt
	 9vKn9g9ViBFRQnBK3193fsZRKzU48zXGOu+3HT91WDWcWmsXXLTIq+t0r6hVkHx7iqAHI
	 RYw16I4n4PAt6ywDEmIcBCJf+4orEmJy/UrlldKQoVqGNFvBolt2XyGnyA/ubECo+41mE
	 i/erAL2SFS9Un8FdqRDvMQww+b/KNbMPLEYaAGv5DIMsOVgRam0mhp3OlB2MFCImyqIYC
	 FKfPd/kNj6XlywoqOAAMlvvHH2ej+gfSWiW9f+rm9jLg6UEIimLSjdNEbeHKRgz+zpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TN04ZGfL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F9E606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TN04ZGfL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 385EA1F00A07;
	Sun,  6 Dec 2026 17:55:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796579703;
	bh=4yj4hcCGlLYb21M3mYzdm/+RKB73GnJw/ZlkHdj2e9c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TN04ZGfL9Ev4ii81Ds4NIjNyaYF+oHd9ACq7qxAiiX+bRXi65Y12kVQhHReI5UiJk
	 OF4t35l+/uyc+JjYouflJrbag4w0GULs5h2G95xPTBXvcMC5ROPzK+YXE8VG5Ft4FA
	 PFbiPoUZsP3dn/ZyeQEVWpNLoo1nskb3mGU3Jf5aII/UIfQXnwUWKs4Gtj+PeKibbg
	 6maWeWahCvtfS62GALaUDPNIaEnyo/cYoV/n70skdUFIQqWY6EPGmPrDkN0pv2SW/O
	 U7XlQyw+ahWVb/uMOJUOcx5DpQieaAH3gGYgTr00YmbP8AiT1ac3T30nTEN6594N01
	 j2X6wBGcQHZPA==
Message-ID: <sashiko-outbox-252682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/7] ALSA: pcm: oss: Change runtime->access properly
 on mmapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261206173412.2111488-5-tiwai@suse.de>
References: <20261206173412.2111488-1-tiwai@suse.de>
 <20261206173412.2111488-5-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:55:02 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ALSA: pcm: oss: snd_pcm_oss_mmap() silently alters and clobbers
  OSS params
--

commit 327fb3466750062299bd6becf8b231109a9dc65a
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Change runtime->access properly on mmapping

This commit stops rewriting runtime->access directly in snd_pcm_oss_mmap()
and instead forces a parameter reconfiguration via
snd_pcm_oss_change_params_locked() with a new in_mmap flag.  It also drops
the runtime->oss.plugin_first check in snd_pcm_oss_mmap().

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index aeb2aa040b51f..17b5fcefcc46b 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -2944,25 +2945,23 @@ static int snd_pcm_oss_mmap(struct file *file, st=
ruct vm_area_struct *area)
>  		goto unlock;
>  	}
> =20
> -	if (runtime->oss.params) {
> -		err =3D snd_pcm_oss_change_params_locked(substream);
> -		if (err < 0)
> -			goto unlock;
> -	}
> -#ifdef CONFIG_SND_PCM_OSS_PLUGINS
> -	if (runtime->oss.plugin_first !=3D NULL) {
> -		err =3D -EIO;
> +	/* re-setup params: access is changed to MMAP */
> +	runtime->oss.params =3D 1;
> +	err =3D snd_pcm_oss_change_params_locked(substream, true);
> +	if (err < 0) {
> +		runtime->oss.params =3D 1; /* force to re-setup */
>  		goto unlock;
>  	}
> -#endif
> =20
>  	/* set VM_READ access as well to fix memset() routines that do
>  	   reads before writes (to improve performance) */
>  	vm_flags_set(area, VM_READ);
> =20
>  	err =3D snd_pcm_mmap_data(substream, file, area);
> -	if (err < 0)
> +	if (err < 0) {
> +		runtime->oss.params =3D 1; /* force to re-setup */
>  		goto unlock;
> +	}

[Severity: High]
Can dropping the runtime->oss.plugin_first check cause snd_pcm_oss_mmap() to
silently alter the configured OSS format, channels, rate, and buffer geomet=
ry
instead of returning -EIO?

snd_pcm_oss_get_caps() unconditionally advertises DSP_CAP_MMAP, so OSS
applications configuring non-native parameters (such as the defaults AFMT_U=
8,
mono, 8000 Hz on 48 kHz stereo hardware) rely on mmap() returning -EIO to
fall back to read()/write().

With in_mmap=3Dtrue forcing direct=3D1, snd_pcm_oss_change_params_locked() =
does
not fail on mismatched parameters.  choose_rate(), snd_pcm_hw_param_near(),
and the format fallback pick the nearest hardware-supported values and
overwrite runtime->oss.format, channels, rate, and buffer_bytes.

Because snd_pcm_mmap_data() only checks that the requested mapping fits
within PAGE_ALIGN(runtime->dma_bytes), mmap() succeeds with mismatched
parameters whenever the hardware buffer is at least as large.  Later
SNDCTL_DSP_GETOPTR calls can then return offsets past the mapped VMA length.

Even when snd_pcm_mmap_data() fails, setting runtime->oss.params =3D 1 does
not restore the overwritten runtime->oss.format, channels, and rate, so a
fallback read()/write() reconfigures the stream with the hardware values.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206173412.2111=
488-1-tiwai@suse.de?part=3D4
