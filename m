Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479753;
	b=tNTYWNM8sm7Ub5JJ3ZINHphNIeBFSJ0wxD76CLgSusmLzCqa965tNY7OoRIuc03O/+97
	 Cy0xfXlEAlo6X7sLmT815qzgqQGxiWAFudniSPD4iAfSX/7xWp76/Tca7dE+lp4iRhbkx
	 wW7T28W/Z5qD+A9i4oAswxd35GV1bTNKeOrJKwPhKbw8CCVmhsxgecba3mwBZ7SznT7EL
	 cWYY8ARl6G4TJCvDatbbYwXW++Y0SrF3mQDWouhuINmTuvG/IHNhLkhIgyFWGuWS1mruI
	 t/L+NVw38bAkudluZDb0mZbP0FOwWIHF1arXPKF8nNppoIKRImYOx2r/tHyTX5/EQ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479753;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lgoi8ZfwprYPdYBVRDlACd7JYi+A0xhkig53KzTy54c=;
	b=Qd++IXC/dkFMXqvkg2DQOYcJSo5MsHZGn+dBqI9Ch5PYsQ5OYbqvfZdHx6cXVhJUJSpR
	 YdU73W9/K+Ou6wAGfhiNuQDVAiNno3Qxsr2GLq4GxS85m3zwSWzrwtUycasMPqgKSuVju
	 jEWp4A1qI63xO2hK8mjD0Pp55I2LDOVLAvmpYijMg3B5dSeOcX900fxuUkj21KTRFGlWo
	 1ZyRN2Xfc/Bs0l28vtXLRbaIDPmsEY8X6M/6SjU02kRHFCrOwdUcWWYsjdrpeK7ujtXZb
	 r4mnn+6FowUN1AV/24eVqiIIHX1L1DSJ3+Mjw5B4qyJRXvbPKyeTtPK5bO84yO1095Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZREMNdwI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6598B606A320
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 03:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZREMNdwI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECA691F00936;
	Thu, 17 Dec 2026 03:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797479753;
	bh=lgoi8ZfwprYPdYBVRDlACd7JYi+A0xhkig53KzTy54c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZREMNdwIzrykkK88qqzPX0jr7kpolGIlqSICbWV1nN5NOXt5B8/GZJY+fBPeYCsfw
	 7bETZKY9Rfblu1sjnCkdpSOnt906pJatuf/9R4TVdDQ/EpyNBr+XvHLR8TNwalsVZO
	 9PSXgV32kK/jeH/gu4WNd1Wz+ZsvfKulOgeZU0EbWalqsqI0a5pCvoy5gxKqjsYprZ
	 HUMfiu+FtYb4IDFG8oTHg1526OjGt1eKrvAR9Oa+8jidxAo90fIMIEz43FiVvAyg3z
	 86s3+cwRFE4hFPJZDAXVzWgMezFNcT7d33YRN8idNlO91P7ZNsQ1EMp4HuutcrRSaN
	 ftW3TTxByTfBg==
Message-ID: <sashiko-outbox-274431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: aloop: Fix format mismatch bypass via
 paused/suspended capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217033753.521-1-luob87709@gmail.com>
References: <20261217033753.521-1-luob87709@gmail.com>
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
Date: Thu, 17 Dec 2026 03:55:52 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ALSA: aloop: self-deadlock on snd_pcm_group lock on linked
  playback RESUME
- [Medium] ALSA: aloop: capture PAUSE_RELEASE/RESUME wedges RUNNING and
  skips mismatch
- [Medium] ALSA: aloop: loopback_check_format() forces inactive capture
  to DRAINING
- [Medium] ALSA: aloop: races in loopback_check_format() wedge capture
  in RUNNING state
--

commit 99c30dafbc6744fafafdd2cf312c863d7e3e2669
Author: Bin Luo <luob87709@gmail.com>

ALSA: aloop: Fix format mismatch bypass via paused/suspended capture

This patch prevents playback and capture streams from running together with
mismatched parameters by tracking active streams with cable->running &
~cable->pause, stopping paused or suspended capture streams in
loopback_check_format(), checking format on playback resume/unpause, and
guarding buffer copies against parameter mismatches.

> diff --git a/sound/drivers/aloop.c b/sound/drivers/aloop.c
> index 824d320b665bf..4e0a02e122791 100644
> --- a/sound/drivers/aloop.c
> +++ b/sound/drivers/aloop.c

[ ... ]

> @@ -419,7 +435,11 @@ static int loopback_check_format(struct loopback_cab=
le *cable, int stream)
>  			 */
>  			if (check && stream =3D=3D SNDRV_PCM_STREAM_CAPTURE)
>  				return -EIO;
> -			else if (check && cruntime->state =3D=3D SNDRV_PCM_STATE_RUNNING) {
> +			else if (check &&
> +				 ((cable->running & (1 << SNDRV_PCM_STREAM_CAPTURE)) ||
> +				  cruntime->state =3D=3D SNDRV_PCM_STATE_RUNNING ||
> +				  cruntime->state =3D=3D SNDRV_PCM_STATE_PAUSED ||
> +				  cruntime->state =3D=3D SNDRV_PCM_STATE_SUSPENDED)) {
>  				/* close must not free the peer runtime below */
>  				snd_refcount_get(&cable->stop_count);
>  				stop_capture =3D true;

[Severity: Medium]
Can this force an already stopped or never-started capture stream into
SNDRV_PCM_STATE_DRAINING?

After system suspend moves a running capture stream to
SNDRV_PCM_STATE_SUSPENDED, cable->running remains set alongside cable->paus=
e.
If userspace recovers with SNDRV_PCM_IOCTL_DROP, snd_pcm_do_stop() skips
loopback_trigger(SNDRV_PCM_TRIGGER_STOP) because the stream is not running,
so cruntime->state becomes SNDRV_PCM_STATE_SETUP while cable->running is
still set.  A mismatched playback start or resume then matches
cable->running and calls snd_pcm_stop(..., SNDRV_PCM_STATE_DRAINING),
overwriting SETUP with DRAINING.

The same happens to a never-started PREPARED capture stream suspended to
SNDRV_PCM_STATE_SUSPENDED.  Once forced into DRAINING, subsequent
SNDRV_PCM_IOCTL_HW_PARAMS and SNDRV_PCM_IOCTL_HW_FREE calls fail with
-EBADFD, breaking post-suspend recovery.

[ ... ]

> @@ -454,6 +474,17 @@ static int loopback_check_format(struct loopback_cab=
le *cable, int stream)
> =20
>  	if (stop_capture) {
>  		snd_pcm_stop(dpcm_capt->substream, SNDRV_PCM_STATE_DRAINING);
> +		scoped_guard(spinlock_irqsave, &cable->lock) {
> +			if (cable->streams[SNDRV_PCM_STREAM_CAPTURE] =3D=3D dpcm_capt) {
> +				bool was_active =3D loopback_active_streams(cable) &
> +						  (1 << SNDRV_PCM_STREAM_CAPTURE);
> +
> +				cable->running &=3D ~(1 << SNDRV_PCM_STREAM_CAPTURE);
> +				cable->pause &=3D ~(1 << SNDRV_PCM_STREAM_CAPTURE);
> +				if (was_active)
> +					cable->ops->stop(dpcm_capt);
> +			}
> +		}
>  		snd_refcount_put(&cable->stop_count);
>  	}

[Severity: Medium]
Can these two races around snd_pcm_stop() leave capture wedged in
SNDRV_PCM_STATE_RUNNING with its timer stopped?

First, snd_pcm_stop() is called without holding dpcm_capt's stream lock, so
it can race with a concurrent capture start before snd_pcm_post_start() sets
SNDRV_PCM_STATE_RUNNING:

CPU0                              CPU1
snd_pcm_do_start(capt)
  loopback_trigger(START)
    cable->running |=3D CAPT
    cable->ops->start(capt)
                                  loopback_trigger(play, START)
                                    loopback_check_format()
                                      snd_pcm_stop(capt, DRAINING)
                                      cable->running &=3D ~CAPT
                                      cable->ops->stop(capt)
snd_pcm_post_start(capt)
  state =3D RUNNING                 <-- wedged with timer stopped

Second, because cable->lock is dropped across snd_pcm_stop(), capture can
observe DRAINING, drop, reconfigure matching parameters, and restart before
cable->lock is reacquired.  The cleanup block only checks
cable->streams[SNDRV_PCM_STREAM_CAPTURE] =3D=3D dpcm_capt without rechecking
loopback_params_mismatch() or cruntime->state, so it clears cable->running
and stops the newly restarted matching capture stream's timer.

In both cases capture stays in SNDRV_PCM_STATE_RUNNING with no timer armed,
stalling read() and poll() until timeout.

[ ... ]

> @@ -510,10 +547,26 @@ static int loopback_trigger(struct snd_pcm_substrea=
m *substream, int cmd)
>  		break;
>  	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
>  	case SNDRV_PCM_TRIGGER_RESUME:
> +		if (substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK) {
> +			err =3D loopback_check_format(cable, substream->stream);
> +			if (err < 0)
> +				return err;
> +		}

[Severity: High]
Can calling loopback_check_format() from SNDRV_PCM_TRIGGER_RESUME cause a
self-deadlock on group->lock when playback and capture are linked?

If playback is running and capture is prepared with mismatched parameters
(for example, non-interleaved playback and interleaved capture), system
suspend moves both into SNDRV_PCM_STATE_SUSPENDED, which allows linking them
via SNDRV_PCM_IOCTL_LINK.  Resuming the linked group then re-enters
snd_pcm_action() while group->lock is already held with IRQs disabled:

snd_pcm_resume()
  snd_pcm_action_lock_irq()
    snd_pcm_stream_group_ref()
      spin_lock(&group->lock)
    snd_pcm_action_group()
      loopback_trigger(play, SNDRV_PCM_TRIGGER_RESUME)
        loopback_check_format()
          snd_pcm_stop(capt, SNDRV_PCM_STATE_DRAINING)
            snd_pcm_stream_group_ref(capt)
              spin_trylock(&group->lock)  /* fails */
              snd_pcm_group_lock(group)
                spin_lock(&group->lock)   <-- spins forever

This produces a deterministic single-CPU hard lockup.

>  		scoped_guard(spinlock, &cable->lock) {
> +			if (substream->stream =3D=3D SNDRV_PCM_STREAM_CAPTURE &&
> +			    cable->valid =3D=3D CABLE_VALID_BOTH &&
> +			    (loopback_active_streams(cable) & (1 << SNDRV_PCM_STREAM_PLAYBACK=
)) &&
> +			    (!cable->streams[SNDRV_PCM_STREAM_PLAYBACK] ||
> +			     loopback_params_mismatch(cable->streams[SNDRV_PCM_STREAM_PLAYBAC=
K],
> +						      dpcm))) {
> +				cable->running &=3D ~stream;
> +				cable->pause &=3D ~stream;
> +				break;
> +			}
>  			dpcm->last_jiffies =3D jiffies;
>  			cable->pause &=3D ~stream;
> -			err =3D cable->ops->start(dpcm);
> +			if (cable->running & stream)
> +				err =3D cable->ops->start(dpcm);
>  		}

[Severity: Medium]
Does returning 0 here without starting capture's timer leave capture wedged
in SNDRV_PCM_STATE_RUNNING on direct SNDRV_PCM_IOCTL_PAUSE(0) or
SNDRV_PCM_IOCTL_RESUME?

Unlike snd_pcm_drop() or snd_pcm_prepare(), direct userspace unpause and
resume do not follow up with snd_pcm_stop(); when loopback_trigger() returns
0, snd_pcm_post_pause() and snd_pcm_post_resume() unconditionally set
cruntime->state to SNDRV_PCM_STATE_RUNNING.  Capture then has no timer arme=
d,
so read() and poll() stall until the 10-second timeout returns -EIO, and in
sound timer mode a later stop or pause after playback stops fails in
snd_timer_stop() with -EBUSY.  Note that SNDRV_PCM_TRIGGER_RESUME is only
called from SNDRV_PCM_IOCTL_RESUME, not from drop, prepare, or drain.

Separately, gating the mismatch check on loopback_active_streams(cable) lets
capture unpause or resume against a mismatched PREPARED, PAUSED, or
SUSPENDED playback stream while cable->valid =3D=3D CABLE_VALID_BOTH, which=
 is
inconsistent with capture SNDRV_PCM_TRIGGER_START.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217033753.521-=
1-luob87709@gmail.com?part=3D1
