Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579859;
	b=iPQ6O1SLmEOUaZI20eZtRBYOJTl+5fB7QmV0/RVxYNpQYnmN9RsmKUX20ZiFXdSjHMO5
	 tqjWzwPAxdJI9rQ+skeRrc8wxH6cNIIN8qksBPAKEAbUAIB9+ZF6WHo2QGLB38AHW6sE8
	 0/YZrzBjDM2Sv0aJDwk5L4g8b62AuySd/J8osUxiytE+6pVXp2ZGN9NxtbR/gzZzI9X1E
	 RIoLUSSV51JWPg8hf88DuEnWXvrUQlxw7tI6QVSgFomEmNlEfOuz0p3YCXPRuqkGMwf7G
	 gngEvx8/qbpVbgMI+UTRCVtue7mGvl4grUS1cZG9sL3Upb6YUVb+E3JDICraTFoMCOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579859;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cb6qOEynpk8IeyWQXfQOuAJgtB5QRekFilm+UklKs6Q=;
	b=KEikIai6KbO8OwOox0Oou+9eaAFVIBwc5xVgwQ+/fH1XLKRs8eJYlQM51sklImYE7YIe
	 zMI72cLPKfjkYQeBhtYhmhSjVPs6Sv2AmFeqqfKCaX+wkLAy2Yla/DlNJQf0VSSK+6lT4
	 f7nIbTuMFqjir6umtSiS78fSJfK8iK28v5WvzaDjPZQiJBV/93mBHW2I2HEivsQRBjHaj
	 /AidOsHkuk/LlsWcleaB69CyKHbI02npA/q9iOMo8hY6jIzzUAWWsEJYcgP2YM+8lXR1W
	 N57+awx5XiE2yKkV2ZlvNM3knBLWmqZkciuD94vuWKhpmdfc86c9h30yxnQdFxJv39g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BG3T+x+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA1C606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BG3T+x+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B6C31F00A07;
	Sun,  6 Dec 2026 17:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796579859;
	bh=cb6qOEynpk8IeyWQXfQOuAJgtB5QRekFilm+UklKs6Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BG3T+x+jx/VSRhMqfd4GCT1k8pFEqkazQlqPLzhBLjgPbuINuODVCXKM/Ywm4+rzn
	 qX1enbEGOCQbmQ1QXOk2wpG+Kbm13XKlDYqYISsp2U58y45XZjv4pJrR+j2aUbpQ2l
	 Txs9pQiqJ6w5kIdknpvVYtRA+GwObBEQ9LDmqFFsjF3LVXLF+J4cS/0MsKpOQHRLzo
	 GhvlGvM8YYxBcHenMFvd7n/mswvP+hLTFMCx3reuXLs2YyL/uiw9Lh5iLBQFJvCfjE
	 t5Xei1yu9Fw4O1Wytbcz1CYUn28YEbfcU4pbSNHsFf19TGh87I4ZB1cPb+//KRWW9I
	 pH0BY8hEvDQkw==
Message-ID: <sashiko-outbox-252684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/7] ALSA: pcm: oss: Fix races at preparing
 substreams
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261206173412.2111488-6-tiwai@suse.de>
References: <20261206173412.2111488-1-tiwai@suse.de>
 <20261206173412.2111488-6-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:57:38 +0000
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
- [High] ALSA: pcm: oss: unconditional return in snd_pcm_oss_sync()
  skips capture sync
- [Medium] ALSA: pcm: oss: snd_pcm_oss_sync1() sleeps under params_lock,
  stalling reset
- [Medium] ALSA: oss: snd_pcm_oss_set_trigger() prepares capture after
  starting playback
- [Medium] ALSA: oss: unconditional return in snd_pcm_oss_sync() skips
  capture sync
--

commit 1b492d7d00135e4131912202d8c4a4fa27495bf2
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Fix races at preparing substreams

This commit expands runtime->oss.params_lock coverage across OSS PCM
ioctl handlers so that parameter setup, preparation, and start/drop
triggers run under a single lock, replacing mutex_lock_interruptible()
with mutex_lock() and guard(mutex) in several paths.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 17b5fcefcc46b..c8be37332c060 100644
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
Can acquiring runtime->oss.params_lock before SNDRV_PCM_IOCTL_DROP here
stall SNDCTL_DSP_RESET in uninterruptible sleep behind snd_pcm_oss_sync1()?

On an O_NONBLOCK playback stream with a full ring buffer and buffered
partial period data, snd_pcm_oss_sync() calls snd_pcm_oss_sync1() while
holding params_lock.  When snd_pcm_oss_write2() returns -EAGAIN,
snd_pcm_oss_sync1() sleeps in schedule_timeout(10 * HZ) on runtime->sleep
without dropping params_lock:

CPU0                                CPU1
snd_pcm_oss_sync()
  mutex_lock(&params_lock)
  snd_pcm_oss_sync1()
    snd_pcm_oss_write2() -> -EAGAIN
    schedule_timeout(10 * HZ)
                                    snd_pcm_oss_reset()
                                      guard(mutex)(&params_lock)
                                        <-- blocks uninterruptibly
                                      /* cannot reach IOCTL_DROP */

Previously, SNDRV_PCM_IOCTL_DROP ran before params_lock and called
snd_pcm_post_stop() -> wake_up(&runtime->sleep), waking snd_pcm_oss_sync1()
immediately.  With this change, SNDCTL_DSP_RESET (and the other ioctls
converted to uninterruptible mutex_lock()/guard(mutex)) can block unkillably
for up to 10 seconds per iteration.

Temporarily unlocking runtime->oss.params_lock around schedule_timeout() in
snd_pcm_oss_sync1() (where runtime->oss.rw_ref is already held) would avoid
this stall.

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

[Severity: High]
Does the unconditional return err under error: skip the capture substream
sync on full-duplex streams?

When an OSS PCM device is opened O_RDWR, both playback and capture
substreams are populated.  Once playback draining succeeds (err =3D=3D 0),
execution falls through into error: and returns 0, leaving capture running
without SNDRV_PCM_IOCTL_DROP or resetting buffer_used and prepare.

Changing this to if (err < 0) return err; keeps the rw_ref decrement on all
paths while still syncing the capture substream on success.

[ ... ]

> @@ -2085,21 +2047,13 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm=
_oss_file *pcm_oss_file, int tr
>  	psubstream =3D pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
>  	csubstream =3D pcm_oss_file->streams[SNDRV_PCM_STREAM_CAPTURE];
> =20
> -	if (psubstream) {
> -		err =3D snd_pcm_oss_make_ready(psubstream);
> -		if (err < 0)
> -			return err;
> -	}
> -	if (csubstream) {
> -		err =3D snd_pcm_oss_make_ready(csubstream);
> -		if (err < 0)
> -			return err;
> -	}
>        	if (psubstream) {
>        		runtime =3D psubstream->runtime;
>  		cmd =3D 0;
> -		if (mutex_lock_interruptible(&runtime->oss.params_lock))
> -			return -ERESTARTSYS;
> +		mutex_lock(&runtime->oss.params_lock);
> +		err =3D snd_pcm_oss_make_ready_locked(psubstream);
> +		if (err < 0)
> +			goto _skip1;
>  		if (trigger & PCM_ENABLE_OUTPUT) {
>  			if (runtime->oss.trigger)
>  				goto _skip1;
> @@ -2117,19 +2071,20 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm=
_oss_file *pcm_oss_file, int tr
>  			cmd =3D SNDRV_PCM_IOCTL_DROP;
>  			runtime->oss.prepare =3D 1;
>  		}
> +
> +		err =3D snd_pcm_kernel_ioctl(psubstream, cmd, NULL);
>   _skip1:
>  		mutex_unlock(&runtime->oss.params_lock);
> -		if (cmd) {
> -			err =3D snd_pcm_kernel_ioctl(psubstream, cmd, NULL);
> -			if (err < 0)
> -				return err;
> -		}
> +		if (err < 0)
> +			return err;
>  	}
>  	if (csubstream) {
>        		runtime =3D csubstream->runtime;
>  		cmd =3D 0;
> -		if (mutex_lock_interruptible(&runtime->oss.params_lock))
> -			return -ERESTARTSYS;
> +		mutex_lock(&runtime->oss.params_lock);
> +		err =3D snd_pcm_oss_make_ready_locked(csubstream);
> +		if (err < 0)
> +			goto _skip2;

[Severity: Medium]
Can moving snd_pcm_oss_make_ready_locked(csubstream) after playback's
SNDRV_PCM_IOCTL_START skew full-duplex start timing or leave playback
running on error?

Calling SNDCTL_DSP_SETTRIGGER(0) before starting sets runtime->oss.prepare
to 1 on csubstream.  On the subsequent enable of both directions, playback
starts before csubstream runs SNDRV_PCM_IOCTL_PREPARE (and potentially
HW_PARAMS).

This inserts blocking driver prepare latency (such as USB or DSP IPC setup)
between playback and capture start, and leaves playback running if
preparing csubstream fails.

Pre-running snd_pcm_oss_make_ready_locked() under params_lock for both
substreams before the trigger phase, while keeping the locked check inside
each trigger block, would preserve the race fix without this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206173412.2111=
488-1-tiwai@suse.de?part=3D5
