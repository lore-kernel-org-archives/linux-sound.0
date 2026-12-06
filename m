Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796564400;
	b=cuFQCnt3ymBOo+Arg3DvgFhwRfi96DvjuFWmG3Y+XPMOkjv02P/4XmogiWn5HIK/HtKE
	 KKQLtAumBfoQRyqh6Yn5gVNo1ffVm1ALjskP1/b8jkYjf6/8ZE5d0+Dusiei0k10ZSE2p
	 yQbSfDrDgxuOuyfKMDcp2um7ji/+ifvtSa3Y3k4WYUO+m8tFvCl7wUsfp3qFzZE6+GgWx
	 orZ0LH0vz1qODKEEAQze6kchjRNiZcc9/NPNCMMFJQMC1Uw/+JN6Y3cJM1F2PfhriQRwk
	 PWMplcdlrgqEchal5k+m+IetAbKtpLWr5tpE2XzQC3ZJFw++elFcYqIDQCKKn87NQqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YPvQCBjrF6aAHEkq6H3pe0tD2ynHQ0u9WZBWhFGAHqE=;
	b=KFUfdqsW4hxxSyTQnau4zH5kumX/jJJL192IYO1RHUewkcTujx+z8x2pZSfTyHVv7k5k
	 InvRDvh8piceDfqHQ94gXvDr0+ChxshifO8auKx4PeModHXtqSKMxkYh7VD5ktPejs8FR
	 jLutdYZ9t3s+75zo4kVU7tJZjXKd3NY0PdZ7AgHeTuliGA0q574RwOyuee3EK1zbb7tyi
	 obguXhQ56Z5u+jB9lmDhPPx1/YJLEb3xWQVJb5FxVpYS47EAYUCfBHuG0xA0aSkNfvE/n
	 7UZN3kDG2aB56eaw506e+MsZz4k7M30nKpqXHTlTdjympwuyXWg1ayt8BHDGqS3NGdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vs29Qgqs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114A8606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 13:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vs29Qgqs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88D791F0093B;
	Sun,  6 Dec 2026 13:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796564399;
	bh=YPvQCBjrF6aAHEkq6H3pe0tD2ynHQ0u9WZBWhFGAHqE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Vs29QgqsmPg2VRmB5QjXVzxMB0pnzbOOPDdQHOTQrxpmGMLxNf5qRaDxkCBNjQ6Bk
	 Vn9OnFzppcWWM87yBP3f4mA1kbGwrJuPckR6yYCS/ZcGhGrA0wmS+o4Pk7HW8wTGNT
	 08IT+gpxaMH0JV5eIL/utpCMKj5G2YsHPtdw/V9qetyTO2NWuwwjqYKsCLM7ZyQZuh
	 SVDmcAIMXYwwMvVXAr2UM8rDq4PDwdr/GpPOD40FgGyfQdmsN6+nE6u/jNKGPfHKsN
	 PBdBqVGwRNniS6jJhEuLG8RubhvyZACFEsHavS9l38TwE+35qDH92o2PbjNntliumz
	 qD1yUHt7OAEcQ==
Message-ID: <sashiko-outbox-252454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] ALSA: pcm: oss: Change runtime->access properly on
 mmapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261206132511.2045464-4-tiwai@suse.de>
References: <20261206132511.2045464-1-tiwai@suse.de>
 <20261206132511.2045464-4-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 13:39:59 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] ALSA: pcm: oss: missing rw_ref check in snd_pcm_oss_mmap()
  causes UAF
- [High] ALSA: pcm: oss: in_mmap=3Dtrue bypasses plugin check and clobbers
  params
- [Medium] ALSA: pcm: oss: duplicate mmap -EBUSY sets
  runtime->oss.params =3D 1
- [Low] ALSA: pcm: oss: commit message names wrong function and argument
--

commit dda52127d8fc6ede32df7f4bec17b67f63eab9a1
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Change runtime->access properly on mmapping

This commit replaces the direct runtime->access assignment in
snd_pcm_oss_mmap() with a forced snd_pcm_oss_change_params_locked() call
and passes an explicit in_mmap flag instead of checking
substream->mmap_count inside snd_pcm_oss_change_params_locked().

> Now let's forcibly update parameters for the mmap;
> snd_pcm_oss_change_params_lock() receives a new argument is_mmap, and
> this flag is used through the function instead of spontaneous
> atomic_read(&substream->mmap_count) checks.  The callers of this
> function passes the is_mmap flag appropriately from mmap_count checks,
> instead.

[Severity: Low]
This isn't a bug, but the function is named
snd_pcm_oss_change_params_locked() and the new parameter is named in_mmap
rather than is_mmap.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 93068ea04e448..db33eb5efe5f1 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -2939,11 +2940,11 @@ static int snd_pcm_oss_mmap(struct file *file, st=
ruct vm_area_struct *area)
>  		goto unlock;
>  	}
> =20
> -	if (runtime->oss.params) {
> -		err =3D snd_pcm_oss_change_params_locked(substream);
> -		if (err < 0)
> -			goto unlock;
> -	}
> +	/* re-setup params: access is changed to MMAP */
> +	runtime->oss.params =3D 1;
> +	err =3D snd_pcm_oss_change_params_locked(substream, true);
> +	if (err < 0)
> +		goto unlock;

[Severity: Critical]
Can this cause a use-after-free of runtime->oss.buffer and OSS plugins
when mmap() races with a concurrent read(), write(), or SNDCTL_DSP_SYNC?

Other parameter-changing paths use lock_params() to return -EBUSY while
runtime->oss.rw_ref is non-zero, because snd_pcm_oss_read3() and
snd_pcm_oss_write3() drop runtime->oss.params_lock around
snd_pcm_lib_get_and_xfer() while using runtime->oss.buffer or plugin
buffers:

CPU0                                CPU1
snd_pcm_oss_read1()
  atomic_inc(&runtime->oss.rw_ref)
  snd_pcm_plug_read_transfer()
    snd_pcm_oss_read3()
      mutex_unlock(&params_lock)
      snd_pcm_lib_get_and_xfer(...)
                                    snd_pcm_oss_mmap()
                                      mutex_trylock(&params_lock)
                                      runtime->oss.params =3D 1
                                      snd_pcm_oss_change_params_locked(...)
                                        SNDRV_PCM_IOCTL_HW_PARAMS -> -EBUSY
                                        snd_pcm_oss_release_buffers()
                                          kvfree(runtime->oss.buffer)
                                          snd_pcm_oss_plugin_clear()
        writes freed buffer         <-- use-after-free
      mutex_lock(&params_lock)
    plugin->transfer(...)           <-- use-after-free

Even if SNDRV_PCM_IOCTL_HW_PARAMS succeeds,
snd_pcm_oss_change_params_locked() still frees and reallocates
runtime->oss.buffer and clears plugins.  Returning to snd_pcm_oss_read1()
can also hit a NULL pointer dereference or leak freed heap memory via
copy_to_user().

Checking atomic_read(&runtime->oss.rw_ref) under params_lock and returning
-EBUSY before modifying runtime->oss.params would prevent this.

>  #ifdef CONFIG_SND_PCM_OSS_PLUGINS
>  	if (runtime->oss.plugin_first !=3D NULL) {
>  		err =3D -EIO;

[Severity: High]
Does passing in_mmap =3D true to snd_pcm_oss_change_params_locked() break
the plugin check above and silently overwrite negotiated OSS parameters?

When in_mmap is true, snd_pcm_oss_change_params_locked() forces
direct =3D 1, which calls snd_pcm_oss_plugin_clear() and skips plugin
creation, making the runtime->oss.plugin_first !=3D NULL check unreachable.

Instead of returning -EIO when the hardware does not natively support the
requested format, rate, or channel count, it falls back to hardware-native
values and overwrites runtime->oss.format, runtime->oss.channels, and
runtime->oss.rate.  If snd_pcm_mmap_data() later fails, those clobbered
parameters are never restored for fallback read() or write().

[ ... ]

> @@ -2969,6 +2970,8 @@ static int snd_pcm_oss_mmap(struct file *file, stru=
ct vm_area_struct *area)
>  	runtime->stop_threshold =3D runtime->boundary;
> =20
>   unlock:
> +	if (err < 0)
> +		runtime->oss.params =3D 1; /* force to re-setup */
>  	mutex_unlock(&runtime->oss.params_lock);
>  	return err;
>  }

[Severity: Medium]
Will an early -EBUSY return from a duplicate mmap() corrupt an already
mapped stream by setting runtime->oss.params =3D 1 here?

When substream->mmap_count is non-zero, snd_pcm_oss_mmap() jumps to
unlock before changing any parameters.  Setting runtime->oss.params =3D 1
causes the next OSS ioctl (such as SNDCTL_DSP_GETOPTR) to re-run
snd_pcm_oss_change_params_locked().

That drops the running stream and either zeroes the live mapped DMA
buffer or fails permanently with -EBADFD in snd_pcm_hw_params().  Early
-EBUSY rejections should unlock and return without modifying
runtime->oss.params.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206132511.2045=
464-1-tiwai@suse.de?part=3D3
