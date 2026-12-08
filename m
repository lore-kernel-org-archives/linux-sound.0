Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719549;
	b=VhchE3rM4cS3+ul9mpu9L/nPWRZ8We/Cjc1Xxtt3XAD4IdEP9ET0euUlkP3lb2/ZHMnN
	 BT2yIGN3TjKg2Ot691O+cevJ+0UhMI2rkIahOZ5v/uWp8hSQa4GTcCXL4bsoCLF30Rahv
	 i4VYXUbHXW4rjItTYCW6QINzmbCB6YMwGoQMCjgYcAXijWnJaFoLKgK4HsQbVG4VCz219
	 n/mA0rNR6fyLOa1mgA3jtgdqfcHH4PZF+OaSWRbMOAtxd6tO6ifZhKHs9KNpmXlnyx/2K
	 odXx/2F1Azz7/Gg3JECQTpwbxQ4SjVzAU43JC15MaRGWitB3YyK/wXzUZYiuDLuQTzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719549;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XN4G0TjuMUhSOMBfxJ3vY5MEVMvQAqRCenTWnaSThNM=;
	b=KIyRE5xbbM10XxpOMpQXZz9xZl5gzsoqK95R+sgQM+JmoU0ZOqwekqxdMaPqJKdNRgEn
	 loBUVtJ1gXonuw3PRNk5TGIkRPeBMbH8dIlHtbfC8gDGCgtfQHCU/YqwXfbKE2UOG6tZM
	 boIQRFO67HrIp6dwW2aR6cIB2z4cqrHma7l+0H6/sWI59gXH0t0M5CTauKDa1RzWUaY3B
	 bbUlHUcaVZ0tuz3MDfTBX6ue4p9b/GVl3zi8DHI6xE7McWxzeFzOrUy/ujzlWcfpfi5kS
	 Cs1SAYUN05s/ZpjKSxqo7S1M6w3rVtiFriJOJaAEEU0S/fHlUOMmJu3jJvHF06/8cew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dglVhLKz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA53606A333
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dglVhLKz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA3351F0092B;
	Tue,  8 Dec 2026 08:45:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719548;
	bh=XN4G0TjuMUhSOMBfxJ3vY5MEVMvQAqRCenTWnaSThNM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dglVhLKzeN8aa3u5codLUdyX22NszYiFfTv9BQsYRdZMEbTlYs28fDuYu1AR6mKn1
	 Z8QVhhHmnLj9QeACthdMDDWRgTmmJ8aaAgjV7ooPTmXsVJg+XlbwVmtaol4SGpOAx1
	 2gI3CDXAZGxr2/RyZJljZqk+iwFX5jEl2JuZRi/oJIA2CFOMkkfRu4LMcVF+N6rVd1
	 WV3Jt+hWxL1EcJ0nnza+10dcY8f+JNSRip1HqMHdYpVGPAxbVwMiO+YahXOM15L61a
	 qpxnJ0kDbNNge0gZPoETScTlmpLkGoYeiMR8akBEtf6cAajdARs4GS8KaSm1NMZDBi
	 tVVLm3+LpU+OA==
Message-ID: <sashiko-outbox-256006@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 10/10] ALSA: pcm: oss: Fix locking in
 snd_pcm_oss_sync() around writing out
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208080939.2483722-11-tiwai@suse.de>
References: <20261208080939.2483722-1-tiwai@suse.de>
 <20261208080939.2483722-11-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 08:45:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ALSA: pcm: oss: snd_pcm_oss_sync() skips drain for mmapped
  playback streams
- [High] ALSA: pcm: oss: missing buffer access gate in
  snd_pcm_oss_sync()
- [Medium] ALSA: pcm: oss: data race on substream->f_flags between sync
  and read/write
--

commit b573bd7fe9dd5f8ca12c939fc8d802f4cf49a927
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out

This commit unlocks runtime->oss.params_lock before calling
snd_pcm_lib_write() and snd_pcm_lib_writev() in snd_pcm_oss_sync(), wraps
the substream->f_flags updates around SNDRV_PCM_IOCTL_DRAIN with
params_lock, and moves the unlock label to the end of the playback block.

Link: https://lore.kernel.org/sashiko-outbox-252459@kernel.org

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index c4ff80a1a4444..794bae7cf2488 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -1682,30 +1682,33 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_fi=
le *pcm_oss_file)
>  		 * Fill the remain portion of ALSA period with zeros.
>  		 */
>  		size =3D runtime->control->appl_ptr % runtime->period_size;
> -		if (size > 0) {
> +		if (size > 0)
>  			size =3D runtime->period_size - size;
> +		mutex_unlock(&runtime->oss.params_lock);
> +
> +		if (size > 0) {
>  			if (runtime->access =3D=3D SNDRV_PCM_ACCESS_RW_INTERLEAVED)
>  				snd_pcm_lib_write(substream, NULL, size);
>  			else if (runtime->access =3D=3D SNDRV_PCM_ACCESS_RW_NONINTERLEAVED)
>  				snd_pcm_lib_writev(substream, NULL, size);
>  		}

[Severity: High]
Can unlocking runtime->oss.params_lock before snd_pcm_lib_write() and
snd_pcm_lib_writev() let SNDRV_PCM_IOCTL_PREPARE race with the silence
transfer?

Unlike snd_pcm_kernel_write() and snd_pcm_kernel_writev(),
snd_pcm_lib_write() and snd_pcm_lib_writev() call __snd_pcm_lib_xfer()
directly without reserving runtime->buffer_accessing.  Concurrent OSS
ioctls such as SNDCTL_DSP_RESET and SNDCTL_DSP_POST only acquire
params_lock, not buffer_lock:

CPU0                                CPU1
snd_pcm_oss_sync()
  mutex_unlock(&oss.params_lock)
  snd_pcm_lib_write()
    __snd_pcm_lib_xfer()
      /* buffer_accessing =3D=3D 0 */
      fill_silence()
                                    snd_pcm_oss_reset()
                                      /* takes only params_lock */
                                      SNDRV_PCM_IOCTL_DROP
                                      oss.prepare =3D 1
                                    snd_pcm_oss_post()
                                      SNDRV_PCM_IOCTL_PREPARE
                                        snd_pcm_buffer_access_lock()
                                          /* succeeds; resets pointers */
      pcm_lib_apply_appl_ptr()  <-- writes stale appl_ptr

Because runtime->buffer_accessing is 0 while __snd_pcm_lib_xfer() drops
the stream lock around fill_silence(), snd_pcm_buffer_access_lock() does
not return -EBUSY.  substream->ops->prepare() then runs concurrently with
the silence fill and resets hw_ptr and appl_ptr to 0, after which
__snd_pcm_lib_xfer() writes back its stale pre-reset appl_ptr.

Calling snd_pcm_kernel_write() and snd_pcm_kernel_writev() instead would
acquire runtime->buffer_accessing around these silence writes.

> -unlock:
> -		mutex_unlock(&runtime->oss.params_lock);
> -		if (err < 0)
> -			goto error;
> +
>  		/*
>  		 * finish sync: drain the buffer
>  		 */
> +		mutex_lock(&runtime->oss.params_lock);
>  		saved_f_flags =3D substream->f_flags;
>  		substream->f_flags &=3D ~O_NONBLOCK;
> +		mutex_unlock(&runtime->oss.params_lock);
>  		err =3D snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_DRAIN, NULL);
> +		mutex_lock(&runtime->oss.params_lock);
>  		substream->f_flags =3D saved_f_flags;

[Severity: Medium]
Does wrapping substream->f_flags with runtime->oss.params_lock still leave
a data race with snd_pcm_oss_write() and snd_pcm_oss_read()?

Both snd_pcm_oss_write() and snd_pcm_oss_read() assign and test
substream->f_flags before acquiring buffer_lock or params_lock, and
snd_pcm_drain() reads substream->f_flags after params_lock is unlocked:

CPU0                                CPU1
snd_pcm_oss_sync()
  mutex_lock(&oss.params_lock)
  substream->f_flags &=3D ~O_NONBLOCK
  mutex_unlock(&oss.params_lock)
                                    snd_pcm_oss_write()
                                      substream->f_flags =3D
                                        file->f_flags & O_NONBLOCK
                                      mutex_trylock(&oss.buffer_lock)
                                        /* fails, returns -EAGAIN */
  snd_pcm_kernel_ioctl(...DRAIN)
    snd_pcm_drain()
      if (substream->f_flags &
          O_NONBLOCK)  <-- aborts drain with -EAGAIN

In the opposite order, a non-blocking write() can see O_NONBLOCK cleared
between writing and testing substream->f_flags and block on buffer_lock
for the entire drain.

Checking file->f_flags & O_NONBLOCK in a local variable before taking
buffer_lock and updating substream->f_flags only while holding buffer_lock
would serialize both paths.

>  		if (err < 0)
> -			goto error;
> -		mutex_lock(&runtime->oss.params_lock);
> +			goto unlock;
>  		runtime->oss.prepare =3D 1;
> +
> +unlock:
>  		mutex_unlock(&runtime->oss.params_lock);
> -error:
>  		mutex_unlock(&runtime->oss.buffer_lock);
>  		if (err < 0)
>  			return err;

[Severity: High]
Does moving the unlock label here cause mmapped playback streams to skip
draining?

Earlier in snd_pcm_oss_sync(), the mmap_count check still branches to
unlock:

  if (atomic_read(&substream->mmap_count))
          goto unlock;

Previously that jumped just above the drain block so mmapped streams
skipped only the OSS buffer flush and silence padding.  Now it bypasses
SNDRV_PCM_IOCTL_DRAIN and runtime->oss.prepare =3D 1 completely, leaving
queued playback audio undrained on SNDCTL_DSP_SYNC and close().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208080939.2483=
722-1-tiwai@suse.de?part=3D10
