Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719423;
	b=qetvEovURIdZkERS4wWiA4in3Ig4K88ZiwVha88TUlyjU37ZjdmjEGGSBRkwYefsntCB
	 nKA91xytXM/PEuLjVNeIFx24sn4VSDmkqthZe+AuPoiyJaX5ICLMjmB9cDz4Cqid27IgH
	 rU07PCLJ+pZcKnRsH2ZGv0d/8TMIwqlTgdD038R+80Z1iCPf2h2KlpZbizeI1SIhEwer/
	 ml4GNNLZYf81uTXba1btjXcggeLl2FYrKviPSTpEKOXIXvRu8KfRPY98tUwwXGnYbPKyq
	 puljBHdC8WoedZabN4C3yhvJym9hyRkZYp6JbCaQZli/aXbWU1q0p7tvasNhBzqofRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719423;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pnal3vabRnoaRW2YeiJLKTilgQa8lEV1xB+njXSrscE=;
	b=ZF6E+8PjaeHFWFnGVPYJmSEkCCHz9KXlDM6407akDkFaDn03fPBv03TzqiTERa5Qg2PT
	 ajtcTr+LeCUeEvjluw/iTpkO0KqJDWlFZ7eh+mWc7kAfANb7EQbAHXnBuAYg5OtxBy/D+
	 ivzGXsErVulH+SzBz9zUQyeCnC/Hz4A91UMTePVinAgpMgI2XxH6cvBIWosIOxUWR9tmC
	 +Epw37Sb39ObKIa0FJJ/rgVqTbVCV/CwMtBO/SICaPsGq/5tpDy5H8kgfGk1irgAQFZ7s
	 jhA4RzIK9Lzsnm0415li7rAzFxGiOBFtnauVMYu26o7ubhDI69uuY4h9o3MLCsp/PPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NirY1fXH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9CF606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NirY1fXH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACCE51F00936;
	Tue,  8 Dec 2026 08:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719422;
	bh=pnal3vabRnoaRW2YeiJLKTilgQa8lEV1xB+njXSrscE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NirY1fXHB1Mp4p/sedBWhuZHKXE5xkzCa9j45YDMqwmN/SKWMwvmh3wCfWf5A3qsN
	 6SdEzW5rtN/hUWir22r8rfPHTqAZ2b8KZvTke5nEj3Ub4kHvs86RUG0T9I7qfVo0Om
	 GcQ4js9iDcjitlVudM6G+3/LtJwEJlWKAeJAfZoZi5tK4Vomqz7kw3FRZ1uWF/N/gX
	 9kWSRT2he/0JGgu4hYsaLs+e82UFtdq/Ztf5pxnfOEKo9GTCzGw5pDMeC1MGQ632Ci
	 XFZhIKU7gbguf1XcjpDD53v7WL9kJGgaojdTWUl6Wpv6Halgy2thtx1yPVD29LgCW4
	 6R9C6po16MPmA==
Message-ID: <sashiko-outbox-256003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 08/10] ALSA: pcm: oss: Fix races at preparing
 substreams
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208080939.2483722-9-tiwai@suse.de>
References: <20261208080939.2483722-1-tiwai@suse.de>
 <20261208080939.2483722-9-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 08:43:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: pcm: oss: params_lock held across copy_to_user() in
  get_ptr/get_space
- [Low] ALSA: pcm: oss: missing Fixes tag for 02a5d6925cd3 on race-fix
  commit
--

commit 16b1163046d83c4cb1dc4c6b5686ecedaee66c41
Author: Takashi Iwai <tiwai@suse.de>

> ALSA: pcm: oss: Fix races at preparing substreams
>
> snd_pcm_oss_make_ready() still has a small race window between
> snd_pcm_oss_change_params() and snd_pcm_oss_prepare() calls, as the
> runtime->oss.params_lock is taken separately at each place.  So it's
> still possible that an unexpected state change is sneaked in between
> those calls.
>
> Also, some ioctls manipulate or refer to runtime->oss.* attributes
> without locking and/or calling the PCM trigger outside the lock, which
> might lead to unexpected state changes, too.
>
> For covering those, in this patch, we apply runtime->oss.params_lock
> more widely; namely,
>
> - The calls of snd_pcm_oss_make_ready() are changed to
>   snd_pcm_oss_make_ready_locked() in the params_lock, as done for each
>   ioctl handlers like snd_pcm_oss_post(), snd_pcm_oss_sync(), etc.
> - SNDRV_PCM_IOCTL_START and SNDRV_PCM_IOCTL_DROP ioctl calls and
>   parameter are done in a single lock.
> - Reduce the unnecessary uses of mutex_lock_interruptible() and use
>   more guard(), instead.
>
> Signed-off-by: Takashi Iwai <tiwai@suse.de>

[Severity: Low]
This fixes race windows introduced by commit 02a5d6925cd3 ("ALSA: pcm:
Avoid potential races between OSS ioctls and read/write").  Should this
include a Fixes: tag?

  Fixes: 02a5d6925cd3 ("ALSA: pcm: Avoid potential races between OSS ioctls=
 and read/write")

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index ced7d3a6a1e6a..9f6ea5493648e 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -2215,10 +2186,11 @@ static int snd_pcm_oss_get_ptr(struct snd_pcm_oss=
_file *pcm_oss_file, int stream
>  	substream =3D pcm_oss_file->streams[stream];
>  	if (substream =3D=3D NULL)
>  		return -EINVAL;
> -	err =3D snd_pcm_oss_make_ready(substream);
> +	runtime =3D substream->runtime;
> +	guard(mutex)(&runtime->oss.params_lock);
> +	err =3D snd_pcm_oss_make_ready_locked(substream);
>  	if (err < 0)
>  		return err;
> -	runtime =3D substream->runtime;
>  	if (runtime->oss.params || runtime->oss.prepare) {
>  		memset(&info, 0, sizeof(info));
>  		if (copy_to_user(_info, &info, sizeof(info)))
> @@ -2287,8 +2259,10 @@ static int snd_pcm_oss_get_space(struct snd_pcm_os=
s_file *pcm_oss_file, int stre
>  		return -EINVAL;
>  	runtime =3D substream->runtime;
> =20
> +	guard(mutex)(&runtime->oss.params_lock);
>  	if (runtime->oss.params) {
> -		err =3D snd_pcm_oss_change_params(substream);
> +		err =3D snd_pcm_oss_change_params_locked(substream,
> +						       !!atomic_read(&substream->mmap_count));
>  		if (err < 0)
>  			return err;
>  	}

[Severity: Medium]
Should runtime->oss.params_lock stay held across copy_to_user() in
snd_pcm_oss_get_ptr() and snd_pcm_oss_get_space()?

The function-scoped guard(mutex) keeps params_lock held while copying the
local info struct to user space, after substream->runtime is no longer
accessed.  A stalled page fault (for example via FUSE or userfaultfd) then
holds params_lock for the duration of the fault.

Since this patch also converts the OSS ioctl paths to uninterruptible
mutex_lock()/guard(mutex), concurrent threads on the same fd block in
uninterruptible sleep and ignore SIGKILL.  Contention on params_lock also
causes snd_pcm_oss_mmap() to fail with -EAGAIN via mutex_trylock().

Using scoped_guard() so copy_to_user() runs outside params_lock, and
keeping interruptible locking on the ioctl paths, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208080939.2483=
722-1-tiwai@suse.de?part=3D8
