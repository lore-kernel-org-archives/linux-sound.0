Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741677;
	b=hZzyCKlDapLisrHCt9/KdOgHdG/SNV31SeZTSivsmbZFTgR0pMk0ubLbSa0/EZAE+HAK
	 Q4fxcXcnD9h1JwmzHh8gL6IJ/WCvgDNv/Ueu874TEXsdD0RS0w7dMFPzlNyGTJPzJGKZa
	 xWn6aC1MMK2zXYeG0ecto7WPCntef0Fu3QdA+QiHCoL3RibmPGxVQkQF4e2tkxsZipmC7
	 VWBzTnAay6qwoT5sSkdJgNTozqfxH6BHwJiZDksFjRzWA01toKf+Gm5Fi2sqwZTBgrLUB
	 KXQBkzYAxYfmnIMzeYRs8vqoLqyZjTAqLsVOIYacZnDHX/rGHZihXpx9RllfFd1TjMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uJt8rLltwp6XPfgxPXPWHWi2MV27URRfWkq5SrUcQVo=;
	b=Ug3wQwCl/TPymKTqKvnWGlh5rK8tx6Z/8Gnf3WPrnqCAhM9pxrZS8gPOi1rUvGtrw/Y3
	 6aBoLd5VTnich9vMVBGo6uvL+LfBKQ87YvX1bpRtd92ZWomWppuIwDfGyIs09ZwHqoktW
	 pzCMQcDdTnVR/DstY+va3jeP+wZlScIQqpaQuo1iT7b7EU3inm4vMSKQySxa8dkisHHyF
	 PYlWxnVU8O/XdbX3YmWDh00pr1BBPyJZ4lmRyIFzT/YzIZcP+eviFmkoGJEsoGEEf/QEv
	 y2n5DZt45AUE5qkEnxA0cFbpJRsWz96qVsfi+9KVAr9h+OG1MLaK0IRClKbhMFIpB7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8KAH9Pa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E547F606A685
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8KAH9Pa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8451F00A04;
	Tue,  8 Dec 2026 14:54:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741676;
	bh=uJt8rLltwp6XPfgxPXPWHWi2MV27URRfWkq5SrUcQVo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=d8KAH9Pa3XD3YPXTBzpQ4tRD+M8KH7nxrFIXWKTmjajpXdijHOQ3iWw+Zo6utglGa
	 4Yqymj+2WDm4r6rnZuWnFYezuXiZ4hygAlrmM1jv3mI1YvGRgdkT353Ue5vbljKJoc
	 PNfrB0yVw2vZBLt0DVE+yXy/MGp1i+cmNmHueE+WhIWIUOEUqeUyyqlGicSIbLpugN
	 MhirZElUgISrE+5cPNzG85xs2zxeOteD9NjQkLsyC5qUjjJQJWcf5slCimrOUO6UTQ
	 LjmwTiupHSloKa8daxV2jsEOAvqnTVD2eTaqY4r0qGY/sGkVHL9RLiPlCszCHXgSEZ
	 gXTAOXwbD/U8A==
Message-ID: <sashiko-outbox-256810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 11/11] ALSA: pcm: oss: Fix locking in
 snd_pcm_oss_sync() around writing out
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208142155.2730929-12-tiwai@suse.de>
References: <20261208142155.2730929-1-tiwai@suse.de>
 <20261208142155.2730929-12-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 14:54:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ALSA: pcm: oss: snd_pcm_oss_sync() skips drain on mmapped
  playback streams
- [High] ALSA: pcm: oss: missing buffer access gate in
  snd_pcm_oss_sync()
--

commit a1903df9ff0e2bc90613e3789be3cbc20a1c3337
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out

This commit unlocks runtime->oss.params_lock before calling
snd_pcm_lib_write() and snd_pcm_lib_writev() in snd_pcm_oss_sync(), and
re-acquires it around updating substream->f_flags and
runtime->oss.prepare.

Link: https://lore.kernel.org/sashiko-outbox-252459@kernel.org

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 41b34f488fcca..1215fa1a5295b 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -1688,30 +1688,33 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_fi=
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
Can snd_pcm_lib_write() and snd_pcm_lib_writev() now race with
SNDRV_PCM_IOCTL_PREPARE because they do not acquire
runtime->buffer_accessing?

snd_pcm_lib_write() and snd_pcm_lib_writev() call __snd_pcm_lib_xfer()
without reserving the buffer via SND_PCM_BUFFER_ACQUIRE().  Previously
runtime->oss.params_lock serialized them against snd_pcm_oss_prepare(),
but SNDCTL_DSP_RESET and SNDCTL_DSP_POST only take params_lock:

CPU0                              CPU1
snd_pcm_oss_sync()
  mutex_unlock(&oss.params_lock)
  snd_pcm_lib_write(..., size)
    __snd_pcm_lib_xfer()
      snd_pcm_stream_unlock_irq()
      fill_silence()
                                  snd_pcm_oss_reset()
                                    SNDRV_PCM_IOCTL_DROP
                                    runtime->oss.prepare =3D 1
                                  snd_pcm_oss_post()
                                    snd_pcm_oss_prepare()
                                      snd_pcm_prepare()
                                        snd_pcm_buffer_access_lock()
                                        substream->ops->prepare() <-- races
                                        appl_ptr =3D 0
      snd_pcm_stream_lock_irq()
      pcm_lib_apply_appl_ptr()    <-- overwrites reset appl_ptr

Because runtime->buffer_accessing remains zero,
snd_pcm_buffer_access_lock() succeeds instead of returning -EBUSY,
allowing substream->ops->prepare() to run concurrently with
fill_silence() and letting __snd_pcm_lib_xfer() write a stale appl_ptr.

Calling snd_pcm_kernel_write() and snd_pcm_kernel_writev() instead goes
through snd_pcm_lib_get_and_xfer() and acquires runtime->buffer_accessing.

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
Does moving the unlock label past the drain block cause mmapped playback
streams to skip SNDRV_PCM_IOCTL_DRAIN and runtime->oss.prepare =3D 1?

Earlier in snd_pcm_oss_sync():

sound/core/oss/pcm_oss.c:snd_pcm_oss_sync() {
    ...
		if (atomic_read(&substream->mmap_count))
			goto unlock;
    ...
}

Previously, goto unlock with err =3D=3D 0 unlocked runtime->oss.params_lock
and proceeded to drain the stream and set runtime->oss.prepare =3D 1.  Now
it jumps straight to the end and returns 0, leaving queued playback audio
undrained on SNDCTL_DSP_SYNC.

Jumping to a separate label right before saving substream->f_flags while
runtime->oss.params_lock is held would keep mmapped streams draining.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208142155.2730=
929-1-tiwai@suse.de?part=3D11
