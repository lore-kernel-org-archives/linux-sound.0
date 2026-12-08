Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718458;
	b=hlR8OdI4lTQ7HmDhzpdvSuBBYq3xkXJQkWb1IG8ANG4c0RBNaubrPiXNZZ8hqz5opvL1
	 bN6U3myLUpjt2yjFOETzHGCGohJyvRHr/7L1HZrwryA/JYZW/oJB2foCqF1uu3hfXABzk
	 Rl0vG+foaKJwspowEz/fuH1x+KaxZMIfYXq52yCy3GlcHUM4tT5q/HSb9JjSSnl4DeLGU
	 KGywrKux6vOcGmICTY+XlfWnm3ZXCDkHFus93NqtcQVlfKpBthU5Ot0szRSW3Vtoeo2nY
	 liTZwWQABHUbpniTK9drAT209edFfC0Cy/LfdptQ9YQzfpOZfJke4tSWi7B8h58vvfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718458;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=52ojC0nooPc337nuuFcqVHQXbsZBeeqMMzgr3sBC4OY=;
	b=BS3Y8Qdw8S0zYCj1aIuJYgdiij0CGyfvhHe0MPD4QHlYmbl43Zpok3dIiDnN75cDgu/9
	 c5gARpMN+1YYE+hffiZygpiiIoRI/Emv+v/47NhwhF8vF41zRMFCXKs3s54pwzq2lx9h8
	 32TKn7XfCFSEegKto2KdTces+Rp7YUThT65iByaVh+3a13BIB2d1RbraPzLCCI2bh+jhg
	 6wuJpAk0SwCNA7wj10yRaXnVlMS10ETJSK62UqM7RM0lh19qOTjXjipRqI5ukf4RI/tbr
	 URk31WM+YF+MTuRbO3hP5do+QnTtlcM1bkukb9A4tklsuIjZkJF2ThDBrnMG3TBzwfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzfQXbNz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B60606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzfQXbNz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25CD51F0092B;
	Tue,  8 Dec 2026 08:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796718458;
	bh=52ojC0nooPc337nuuFcqVHQXbsZBeeqMMzgr3sBC4OY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MzfQXbNz77gjeMxHDi2lvUX68YcpjajnQBnTyDFNdOoR8htm9NLYsEGbNzPpeWjzk
	 nsbkTnz2YQpArY5zIh03XlFlAJfCvgb7CKKXcaflq0oHRPAmcEd6NzaRUwwyeXONlw
	 qEHMGK6JI+Z1VIXSPoKvEWfUxdrai+FMn6LCGhjk5FSgsLb/GRdJQPWF68vYGJjHuO
	 nzTyNGKhrlqJHoNejkDdB6a+lNLyN5o517RJZxL+Vmm7KM4Gf+ufkYAn/oQsCK3Pyr
	 o6KHr5xr9t0aOA03ZCJ8v9NsNXUfp81yC2oENOfRv4M30q+v8SNnDmaaOETEGtxl1r
	 +zW+TlAKBoulA==
Message-ID: <sashiko-outbox-255979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 01/10] ALSA: pcm: oss: Serialize concurrent
 reads/writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208080939.2483722-2-tiwai@suse.de>
References: <20261208080939.2483722-1-tiwai@suse.de>
 <20261208080939.2483722-2-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 08:27:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: pcm: oss: unlocked substream->f_flags race in
  read/write
--

commit 80553630e6497b0ff99e7d5eb543dbf210dcc98f
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Serialize concurrent reads/writes

This commit replaces runtime->oss.rw_ref with a new
runtime->oss.buffer_lock mutex to serialize concurrent OSS read(),
write(), and sync ioctl operations while keeping runtime->oss.params_lock
short-lived.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 81f2cea92e32d..544ce5f029456 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -2777,37 +2772,54 @@ static ssize_t snd_pcm_oss_read(struct file *file=
, char __user *buf, size_t coun
>  {
>  	struct snd_pcm_oss_file *pcm_oss_file;
>  	struct snd_pcm_substream *substream;
> +	struct snd_pcm_runtime *runtime;
> +	ssize_t result;
> =20
>  	pcm_oss_file =3D file->private_data;
>  	substream =3D pcm_oss_file->streams[SNDRV_PCM_STREAM_CAPTURE];
>  	if (substream =3D=3D NULL)
>  		return -ENXIO;
> +	runtime =3D substream->runtime;
>  	substream->f_flags =3D file->f_flags & O_NONBLOCK;
> -#ifndef OSS_DEBUG
> -	return snd_pcm_oss_read1(substream, buf, count);
> -#else
> -	{
> -		ssize_t res =3D snd_pcm_oss_read1(substream, buf, count);
> -		pcm_dbg(substream->pcm,
> -			"pcm_oss: read %li bytes (returned %li bytes)\n",
> -			(long)count, (long)res);
> -		return res;
> +	if (substream->f_flags) {
> +		if (!mutex_trylock(&runtime->oss.buffer_lock))
> +			return -EAGAIN;
> +	} else {
> +		if (mutex_lock_interruptible(&runtime->oss.buffer_lock))
> +			return -ERESTARTSYS;
>  	}
> +	result =3D snd_pcm_oss_read1(substream, buf, count);
> +	mutex_unlock(&runtime->oss.buffer_lock);
> +#ifdef OSS_DEBUG
> +	pcm_dbg(substream->pcm,
> +		"pcm_oss: read %li bytes (returned %li bytes)\n",
> +		(long)count, (long)result);
>  #endif
> +	return result;
>  }
> =20
>  static ssize_t snd_pcm_oss_write(struct file *file, const char __user *b=
uf, size_t count, loff_t *offset)
>  {
>  	struct snd_pcm_oss_file *pcm_oss_file;
>  	struct snd_pcm_substream *substream;
> +	struct snd_pcm_runtime *runtime;
>  	long result;
> =20
>  	pcm_oss_file =3D file->private_data;
>  	substream =3D pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
>  	if (substream =3D=3D NULL)
>  		return -ENXIO;
> +	runtime =3D substream->runtime;
>  	substream->f_flags =3D file->f_flags & O_NONBLOCK;
> +	if (substream->f_flags) {
> +		if (!mutex_trylock(&runtime->oss.buffer_lock))
> +			return -EAGAIN;
> +	} else {
> +		if (mutex_lock_interruptible(&runtime->oss.buffer_lock))
> +			return -ERESTARTSYS;
> +	}
>  	result =3D snd_pcm_oss_write1(substream, buf, count);
> +	mutex_unlock(&runtime->oss.buffer_lock);

[Severity: Medium]
Can the unlocked store and read of substream->f_flags in
snd_pcm_oss_read() and snd_pcm_oss_write() race with concurrent callers
on a shared fd?

Because substream->f_flags is written before acquiring buffer_lock, a
second thread entering read() or write() after O_NONBLOCK is toggled via
fcntl(F_SETFL) or SNDCTL_DSP_NONBLOCK clobbers the active holder's mode
even when mutex_trylock() fails:

CPU0                                CPU1
snd_pcm_oss_write() /* blocking */
  mutex_lock_interruptible(...)
  snd_pcm_oss_write1()
                                    snd_pcm_oss_write() /* O_NONBLOCK */
                                      substream->f_flags =3D O_NONBLOCK
                                      mutex_trylock(...) -> 0
                                      return -EAGAIN
    __snd_pcm_lib_xfer()
      substream->f_flags & O_NONBLOCK  <-- spurious -EAGAIN

Similarly, if snd_pcm_oss_sync() clears O_NONBLOCK on substream->f_flags
around SNDRV_PCM_IOCTL_DRAIN between the store and the if
(substream->f_flags) check in an O_NONBLOCK write(), that write() sees 0
and blocks in mutex_lock_interruptible() instead of returning -EAGAIN.

Caching file->f_flags & O_NONBLOCK in a local variable for the lock
decision and assigning substream->f_flags only after acquiring
runtime->oss.buffer_lock would avoid both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208080939.2483=
722-1-tiwai@suse.de?part=3D1
