Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796564860;
	b=pRVWTAh8o8owkrCkKX6QiLyda+RSvarlLoYUxLxi9e0ihWWmlbwX+NoEhOvkW5LeJhV6
	 DoKuwXqfmvYt4EyNKvng2GvFXOs5n5DBa+SlnzclhTqyfIAwWIf/mKkhK5Rc+COeEZpQE
	 V7QO13bwMoxGjma8IuAm2Z8+0e7Q4bw2FLaS+Rv0hZRr2DksYT1jJnMKqRG//XAagDV9d
	 tdklxBOqXaF2dK9hEy02d4clTjGQSaP7TDGoVYn4nlN2wASHymP80Mep4PUsp013B7JXB
	 2jKxiUhgc/IXlwuMAnkIJ5Nq5Bm2xxjsDZDB8vcG2GGgXX0uxL1hqUzqIzRsWQiVbKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564860;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=g/D/Ua45IT1hgTBNYsFm/oyVuivl/jq/NieUe2bcWSs=;
	b=nWIx+S9dpBc8J6uR4Ym6mp7q7BGVmhwaWBJDLaTpqefrSNrN5HrNUNp4/Yeha1iAxaDn
	 iqCbHaPt1ejAI7hEsbO05waG/0YHXEvQscki6EZy9YyS0Xj7aPWu3pe9HWE1QD/aVXlxo
	 kFIyACbI75kruegDDmQYcc+2GPglFhJGGx8S7zMsdKvII+WFb9kpiO2HaBjC3dxfxGAYI
	 5QyW9eRRGptuw5v0oNHQ4sLENcjnVjh8zxg8uvPZIhTjM6eFlFDus/e13wsBJOQusC3Sa
	 iL3FKm+LYyI5PFD61h4HcT47JnY9hCsrPJJzbzj/WiaHPF7YlAI+mIHYW6UxJpkFjWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fP+3AfuJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F91606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 13:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fP+3AfuJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CDCA1F0093B;
	Sun,  6 Dec 2026 13:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796564860;
	bh=g/D/Ua45IT1hgTBNYsFm/oyVuivl/jq/NieUe2bcWSs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fP+3AfuJjBL6cJXL/pQI2VaonoLr73YralhoM5yvIuTFEExya3sVaJlK1H4MgRGOb
	 PSlLF3Hxe3wfm7cVwiGsXYPHVh9q4Go2UTOe3h6VKGhNBJPb4vtgaTCia4+0zn2s8e
	 /qdHyApli/IH0sUTYdNCdc6LxwBDJaGrGE96WK41Wk6Omt4sdVh8XVCBLzfbuS1psj
	 3duNrNmT+VWBougbDi5cjIGLpOTc++BdiG3o50rLbXqBwbLLt2/P5qPw6u5NX9knEA
	 pZ84H7/dtwvaxYqkwPFmlHUn/UnzZZatrLmriQsd2IFKX+uNsnc9emOcunoBtgDzX4
	 AtRR17iM0bwIA==
Message-ID: <sashiko-outbox-252458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] ALSA: pcm: oss: Fix races at preparing substreams
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261206132511.2045464-5-tiwai@suse.de>
References: <20261206132511.2045464-1-tiwai@suse.de>
 <20261206132511.2045464-5-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 13:47:39 +0000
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
- [High] ALSA: pcm: oss: unconditional return in snd_pcm_oss_sync()
  skips capture sync
- [Medium] ALSA: pcm: oss: snd_pcm_oss_mmap() sets oss.params on -EBUSY
  error path
- [Medium] ALSA: pcm: oss: uninterruptible params_lock stalls reset
  behind sync sleep
--

commit fa66c110aeaf6c45e8fc6c3e077618c02d0e0439
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Fix races at preparing substreams

This commit expands runtime->oss.params_lock coverage across OSS PCM ioctl
handlers so parameter changes, preparation, and START/DROP ioctls run under
a single lock acquisition, and replaces several mutex_lock_interruptible()
calls with mutex_lock() or guard(mutex).

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index db33eb5efe5f1..ee5252fee0920 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -1586,13 +1551,12 @@ static int snd_pcm_oss_reset(struct snd_pcm_oss_f=
ile *pcm_oss_file)
>  		if (!substream)
>  			continue;
>  		runtime =3D substream->runtime;
> +		guard(mutex)(&runtime->oss.params_lock);
>  		snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_DROP, NULL);
> -		mutex_lock(&runtime->oss.params_lock);
>  		runtime->oss.prepare =3D 1;
>  		runtime->oss.buffer_used =3D 0;
>  		runtime->oss.prev_hw_ptr_period =3D 0;
>  		runtime->oss.period_ptr =3D 0;
> -		mutex_unlock(&runtime->oss.params_lock);
>  	}
>  	return 0;
>  }

[Severity: Medium]
Can moving guard(mutex)(&runtime->oss.params_lock) ahead of
SNDRV_PCM_IOCTL_DROP stall SNDCTL_DSP_RESET in TASK_UNINTERRUPTIBLE behind a
sleeping snd_pcm_oss_sync()?

snd_pcm_oss_sync() still holds params_lock across two blocking waits:
schedule_timeout(10 * HZ) in snd_pcm_oss_sync1() (when O_NONBLOCK is set and
the playback ring buffer is full) and snd_pcm_lib_write() /
snd_pcm_lib_writev() (when appl_ptr is not period-aligned and the buffer is
nearly full).  Previously, calling SNDRV_PCM_IOCTL_DROP before acquiring
params_lock invoked snd_pcm_post_stop(), which woke runtime->sleep and
runtime->tsleep so snd_pcm_oss_sync() exited immediately.  With the lock
taken first, reset cannot wake the sync thread and blocks uninterruptibly
until hardware advances or the timeout expires.

Similarly, replacing mutex_lock_interruptible() with uninterruptible
mutex_lock() or guard(mutex) in snd_pcm_oss_sync(), snd_pcm_oss_set_trigger=
(),
and the other ioctl handlers leaves concurrent callers stuck in
TASK_UNINTERRUPTIBLE (ignoring SIGINT and SIGKILL) behind those same
snd_pcm_oss_sync() sleeps.  Temporarily dropping params_lock around
schedule_timeout(10 * HZ) in snd_pcm_oss_sync1() and around
snd_pcm_lib_write() / snd_pcm_lib_writev() in snd_pcm_oss_sync() would avoid
this regression.

[ ... ]

> @@ -1674,13 +1639,10 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_fi=
le *pcm_oss_file)
>  	substream =3D pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
>  	if (substream !=3D NULL) {
>  		runtime =3D substream->runtime;
> -		if (atomic_read(&substream->mmap_count))
> -			goto __direct;
>  		atomic_inc(&runtime->oss.rw_ref);
> -		if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
> -			atomic_dec(&runtime->oss.rw_ref);
> -			return -ERESTARTSYS;
> -		}
> +		mutex_lock(&runtime->oss.params_lock);
> +		if (atomic_read(&substream->mmap_count))
> +			goto unlock;
>  		err =3D snd_pcm_oss_make_ready_locked(substream);
>  		if (err < 0)
>  			goto unlock;

[Severity: Critical]
In commit "ALSA: pcm: oss: Change runtime->access properly on mmapping"
earlier in this series, does the missing runtime->oss.rw_ref check in
snd_pcm_oss_mmap() allow a use-after-free of runtime->oss.buffer and the OSS
plugin chain during active read() or write()?

snd_pcm_oss_read3() and snd_pcm_oss_write3() temporarily drop params_lock
around snd_pcm_lib_get_and_xfer() while ptr points into runtime->oss.buffer
or a plugin buffer, relying on runtime->oss.rw_ref to block concurrent
parameter reconfiguration.  However, snd_pcm_oss_mmap() acquires params_lock
and calls snd_pcm_oss_change_params_locked(substream, true) without checking
rw_ref:

sound/core/oss/pcm_oss.c:snd_pcm_oss_mmap() {
	...
	if (!(mutex_trylock(&runtime->oss.params_lock)))
		return -EAGAIN;

	if (atomic_read(&substream->mmap_count)) {
		err =3D -EBUSY;
		goto unlock;
	}

	/* re-setup params: access is changed to MMAP */
	runtime->oss.params =3D 1;
	err =3D snd_pcm_oss_change_params_locked(substream, true);
	...
}

CPU0                                  CPU1
snd_pcm_oss_read1()
  atomic_inc(&runtime->oss.rw_ref)
  mutex_lock(&runtime->oss.params_lock)
  ...
  snd_pcm_oss_read3()
    mutex_unlock(&...params_lock)
                                      snd_pcm_oss_mmap()
                                        mutex_trylock(&...params_lock)
                                        snd_pcm_oss_change_params_locked()
                                          snd_pcm_oss_release_buffers()
                                            kvfree(runtime->oss.buffer)
                                            snd_pcm_oss_plugin_clear()
    snd_pcm_lib_get_and_xfer(...)     <-- use-after-free

Even when SNDRV_PCM_IOCTL_HW_PARAMS fails with -EBUSY due to the active
transfer, the failure path in snd_pcm_oss_change_params_locked() calls
snd_pcm_oss_release_buffers(), freeing runtime->oss.buffer and all plugins
while CPU0 is still using them.  CPU0 can then invoke plugin->transfer() on
a freed struct snd_pcm_plugin or dereference a NULL or shrunk
runtime->oss.buffer in snd_pcm_oss_read1().

Checking atomic_read(&runtime->oss.rw_ref) under params_lock in
snd_pcm_oss_mmap() and returning -EBUSY when non-zero (without setting
runtime->oss.params =3D 1) would prevent this.

[ ... ]

> @@ -1723,37 +1685,37 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_fi=
le *pcm_oss_file)
>  		}
>  unlock:
>  		mutex_unlock(&runtime->oss.params_lock);
> -		atomic_dec(&runtime->oss.rw_ref);
>  		if (err < 0)
> -			return err;
> +			goto error;
>  		/*
>  		 * finish sync: drain the buffer
>  		 */
> -	      __direct:
>  		saved_f_flags =3D substream->f_flags;
>  		substream->f_flags &=3D ~O_NONBLOCK;
>  		err =3D snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_DRAIN, NULL);
>  		substream->f_flags =3D saved_f_flags;
>  		if (err < 0)
> -			return err;
> +			goto error;
>  		mutex_lock(&runtime->oss.params_lock);
>  		runtime->oss.prepare =3D 1;
>  		mutex_unlock(&runtime->oss.params_lock);
> +error:
> +		atomic_dec(&runtime->oss.rw_ref);
> +		return err;
>  	}
> =20
>  	substream =3D pcm_oss_file->streams[SNDRV_PCM_STREAM_CAPTURE];
>  	if (substream !=3D NULL) {
> -		err =3D snd_pcm_oss_make_ready(substream);
> +		runtime =3D substream->runtime;
> +		guard(mutex)(&runtime->oss.params_lock);
> +		err =3D snd_pcm_oss_make_ready_locked(substream);

[Severity: High]
Does the unconditional return at error: skip the capture substream block on
full-duplex streams?

When playback sync succeeds (err =3D=3D 0), execution falls through into er=
ror:,
decrements rw_ref, and returns 0.  On an O_RDWR OSS handle with both
playback and capture open, the capture substream is never dropped and its
buffer_used and prepare fields are never reset.  Guarding the return with
if (err < 0) return err; restores full-duplex capture sync.

[ ... ]

> @@ -2285,8 +2241,10 @@ static int snd_pcm_oss_get_space(struct snd_pcm_os=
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
In commit "ALSA: pcm: oss: Change runtime->access properly on mmapping"
earlier in this series, does the -EBUSY path in snd_pcm_oss_mmap() corrupt
the state of an already-mmapped stream by setting runtime->oss.params =3D 1?

When atomic_read(&substream->mmap_count) is non-zero, snd_pcm_oss_mmap()
sets err =3D -EBUSY and jumps to unlock:, where if (err < 0) sets
runtime->oss.params =3D 1 even though no parameters were modified.  The next
OSS ioctl such as snd_pcm_oss_get_space() then enters
snd_pcm_oss_change_params_locked(), stopping the active mmapped stream with
SNDRV_PCM_IOCTL_DROP and calling SNDRV_PCM_IOCTL_HW_PARAMS (which can fail
with -EBADFD and leave runtime->oss.params stuck at 1).  Unlocking
params_lock and returning -EBUSY directly avoids touching
runtime->oss.params.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206132511.2045=
464-1-tiwai@suse.de?part=3D4
