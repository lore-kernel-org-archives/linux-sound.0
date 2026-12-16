Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423009;
	b=I727bR1uMu2HoXuYOhNTKaofDG+ZaMVSxEdw+RhHNnaKAVhLVF/GcBOTpR+1usO04gJN
	 jBC70O9gP56vzZNdC4yjUywH11qZSWaPRSu87GjedbJVzV88s61l/MqBASPfPKFb6HWPk
	 4R86F8UWAUJ2hhuQDkOKM73mElY1Mfn/ku7v8mTbCPxZMB7EhHFn0s9UNslYCZdzbkSmh
	 8omaLApTybE1YUBUYlvoTHTEd720HThSTz14sZlTbjykdJ+AAdHQxNP8/lIvVA8b6ZfjF
	 PgXAZ50LLdkrq/CniPltz244NMVBx1N/AZ1kwcb6e/HHpdgGTrt91rlc49iC10TgWiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pUK+cjXLfPo38z6uajWqcO7ud0n0J9g1cIncS6OEh28=;
	b=jT8NxX6b0lfaC7XjdDNTfeDrNuJFFVroyt0RvPnE55vSenb3lBHFkGl0BivfeA+8tA5h
	 7KfKpIeRviNBXeeKKNqgfzUAVhxTTKxisQrQaPst4jcnAfhUV74Ivh8DR7hD6gXzIpNTy
	 x1v35cTW0rE6eHTkpTEr9+WpN4iarMN5lxCRoAAm8XAFP/W7znwre6lLR4f7aPWTHeEnY
	 M1Bcie9ZYazJSDJZriiiwIkZcjuAXiUbIZt8ndUOR8+P4JGa+6ESk3hiDL3RpNvLJlrHe
	 FcEjmlYYw/4wzfRoaxoVnA69KdBeeZkyr/gPgDAusYZ98QDoTzpNhqf1rlgZjCBZmdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3tZbFdJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78DA606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3tZbFdJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E4D91F00936;
	Wed, 16 Dec 2026 12:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423009;
	bh=pUK+cjXLfPo38z6uajWqcO7ud0n0J9g1cIncS6OEh28=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f3tZbFdJ3HhxFbkxf2cr2pQNJyAgk+oblX4eNuDJ+KXPtfhzuZJeIWtkFPwiegYRF
	 3YpaybAqQUjMYdj4gPebtPJLKNb5to5JTCmlcDBlt4Fm5nfr3Vk3KspIUZDkguwk+j
	 kiTDCNf3TzJbKeG7ytqJe2mpwK0J6f9So8x0E2VD3qoRWQk/+LAvWlYS46pVV2df6P
	 gc4HB5hUyBWeHlBOc29RICe8Q6dvu+5/anUvnin/nejy4AH8PuVgEFuTFEjhBRK8M0
	 IaZ33OXoqYHBAojPy1EYGKFzlHEovUq1EIecLb2N99tUf/OfirObHj6FpS3bvp1b3P
	 FCbEPqlc0nk3A==
Message-ID: <sashiko-outbox-272975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: aloop: Fix format mismatch bypass via
 paused/suspended capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216115338.399-1-luob87709@gmail.com>
References: <20261216115338.399-1-luob87709@gmail.com>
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
Date: Wed, 16 Dec 2026 12:10:08 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] ALSA: aloop: PAUSE_RELEASE -EIO inverts running^pause via
  snd_pcm_undo_pause()
- [High] ALSA: aloop: cruntime->state check and capture-only recheck
  allow param race
- [Medium] ALSA: aloop: PAUSE_RELEASE -EIO breaks drain, drop, prepare,
  and close
--

commit c0d3a6313ca4d73be52f614a8e59000bc08a25c6
Author: Bin Luo <luob87709@gmail.com>

ALSA: aloop: Fix format mismatch bypass via paused/suspended capture

This commit extends loopback_check_format() to stop paused or suspended
capture streams on parameter mismatch, adds parameter checks to
SNDRV_PCM_TRIGGER_PAUSE_RELEASE and SNDRV_PCM_TRIGGER_RESUME as well as
under cable->lock in loopback_trigger(), and serializes cable->valid
updates with cable->lock.

> diff --git a/sound/drivers/aloop.c b/sound/drivers/aloop.c
> index 824d320b665bf..89392e9c6399b 100644
> --- a/sound/drivers/aloop.c
> +++ b/sound/drivers/aloop.c

[ ... ]

> @@ -419,7 +430,14 @@ static int loopback_check_format(struct loopback_cab=
le *cable, int stream)
>  			 */
>  			if (check && stream =3D=3D SNDRV_PCM_STREAM_CAPTURE)
>  				return -EIO;
> -			else if (check && cruntime->state =3D=3D SNDRV_PCM_STATE_RUNNING) {
> +			else if (check &&
> +				 (cruntime->state =3D=3D SNDRV_PCM_STATE_RUNNING ||
> +				  cruntime->state =3D=3D SNDRV_PCM_STATE_PAUSED ||
> +				  cruntime->state =3D=3D SNDRV_PCM_STATE_SUSPENDED)) {
> +				if (cruntime->state !=3D SNDRV_PCM_STATE_RUNNING) {
> +					cable->running &=3D ~(1 << SNDRV_PCM_STREAM_CAPTURE);
> +					cable->pause &=3D ~(1 << SNDRV_PCM_STREAM_CAPTURE);
> +				}
>  				/* close must not free the peer runtime below */
>  				snd_refcount_get(&cable->stop_count);
>  				stop_capture =3D true;
> @@ -483,6 +501,12 @@ static int loopback_trigger(struct snd_pcm_substream=
 *substream, int cmd)
>  		dpcm->pcm_rate_shift =3D 0;
>  		dpcm->last_drift =3D 0;
>  		scoped_guard(spinlock, &cable->lock) {
> +			if (substream->stream =3D=3D SNDRV_PCM_STREAM_CAPTURE &&
> +			    cable->valid =3D=3D CABLE_VALID_BOTH &&
> +			    (!cable->streams[SNDRV_PCM_STREAM_PLAYBACK] ||
> +			     loopback_params_mismatch(cable->streams[SNDRV_PCM_STREAM_PLAYBAC=
K],
> +						      dpcm)))
> +				return -EIO;
>  			cable->running |=3D stream;
>  			cable->pause &=3D ~stream;
>  			err =3D cable->ops->start(dpcm);

[Severity: High]
Can checking cruntime->state here still let playback and capture run
concurrently with mismatched parameters?

ALSA core updates cruntime->state to SNDRV_PCM_STATE_RUNNING in
snd_pcm_post_start() only after loopback_trigger() has set cable->running
and released cable->lock.  Because loopback_check_format() checks
cruntime->state rather than cable->running, and the recheck in
loopback_trigger() only runs for SNDRV_PCM_STREAM_CAPTURE, a playback
start can slip past an already-started capture stream:

CPU0 (capture)                    CPU1 (playback)
loopback_trigger(START)
  lock(&cable->lock)
  cable->running |=3D CAPTURE
  cable->ops->start()
  unlock(&cable->lock)
                                  loopback_prepare()
                                    cable->valid =3D CABLE_VALID_BOTH
                                  loopback_trigger(START)
                                    loopback_check_format()
                                      cruntime->state =3D=3D PREPARED
                                    lock(&cable->lock)
                                    cable->running |=3D PLAYBACK
                                    cable->ops->start()  <-- both running
snd_pcm_post_start()
  cruntime->state =3D RUNNING

Both streams then run with mismatched parameters, re-triggering the
vmalloc out-of-bounds read in copy_play_buf_part_n().

In the same window during a capture pause-release or resume,
loopback_check_format() sees cruntime->state !=3D SNDRV_PCM_STATE_RUNNING
and clears cable->running without stopping capture's timer, after which
snd_pcm_post_pause() or snd_pcm_post_resume() sets cruntime->state to
running and allows a later pause or suspend to invert
cable->running ^ cable->pause.  Conversely, if capture transitions from
running to paused or suspended after loopback_check_format() releases
cable->lock and before snd_pcm_stop() runs, snd_pcm_do_stop() skips
trigger(SNDRV_PCM_TRIGGER_STOP) and leaves capture's running and pause
bits set.

> @@ -510,7 +534,16 @@ static int loopback_trigger(struct snd_pcm_substream=
 *substream, int cmd)
>  		break;
>  	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
>  	case SNDRV_PCM_TRIGGER_RESUME:
> +		err =3D loopback_check_format(cable, substream->stream);
> +		if (err < 0)
> +			return err;
>  		scoped_guard(spinlock, &cable->lock) {
> +			if (substream->stream =3D=3D SNDRV_PCM_STREAM_CAPTURE &&
> +			    cable->valid =3D=3D CABLE_VALID_BOTH &&
> +			    (!cable->streams[SNDRV_PCM_STREAM_PLAYBACK] ||
> +			     loopback_params_mismatch(cable->streams[SNDRV_PCM_STREAM_PLAYBAC=
K],
> +						      dpcm)))
> +				return -EIO;
>  			dpcm->last_jiffies =3D jiffies;
>  			cable->pause &=3D ~stream;
>  			err =3D cable->ops->start(dpcm);

[Severity: Critical]
Can returning -EIO on SNDRV_PCM_TRIGGER_PAUSE_RELEASE invert the
cable->running ^ cable->pause active-stream check?

When loopback_trigger(SNDRV_PCM_TRIGGER_PAUSE_RELEASE) returns an error,
snd_pcm_action_single() runs snd_pcm_undo_pause(), which unconditionally
calls loopback_trigger(SNDRV_PCM_TRIGGER_PAUSE_PUSH) and sets
cable->pause |=3D stream.  If playback's loopback_check_format() has just
cleared capture's cable->running and cable->pause bits before calling
unlocked snd_pcm_stop(), capture can end up with running=3D0 and pause=3D1:

CPU0 (playback)                   CPU1 (capture, PAUSED)
loopback_check_format()
  lock(&cable->lock)
  cable->running &=3D ~CAPTURE
  cable->pause &=3D ~CAPTURE
  unlock(&cable->lock)
                                  snd_pcm_pause(capt, false)
                                    loopback_trigger(PAUSE_RELEASE) -> -EIO
                                    snd_pcm_undo_pause()
                                      loopback_trigger(PAUSE_PUSH)
                                        cable->pause |=3D CAPTURE
                                          <-- running=3D0, pause=3D1
snd_pcm_stop(capt, DRAINING)
  !snd_pcm_running() -> skips STOP

Because loopback_jiffies_timer_pos_update(),
loopback_snd_timer_period_elapsed(), and loopback_snd_timer_stop() compute
active streams via cable->running ^ cable->pause, capture is treated as
active while stopped.  Playback's timer then invokes copy_play_buf() with
mismatched parameters, accesses a freed dma_area after hw_free(), or
dereferences a NULL cable->streams[SNDRV_PCM_STREAM_CAPTURE] after
close().

[Severity: Medium]
Does failing SNDRV_PCM_TRIGGER_PAUSE_RELEASE with -EIO break teardown and
drain of a paused capture stream?

In sound/core/pcm_native.c, snd_pcm_drop() (also called during close() by
snd_pcm_release_substream()), snd_pcm_prepare(), and snd_pcm_drain() all
call snd_pcm_pause(substream, false) on a paused stream and ignore its
return value, expecting it to transition to SNDRV_PCM_STATE_RUNNING.

If playback is prepared with mismatched parameters while capture is
paused, returning -EIO leaves cruntime->state in SNDRV_PCM_STATE_PAUSED.
snd_pcm_drain() then returns 0 without stopping capture, and
snd_pcm_drop(), snd_pcm_prepare(), and close() skip
trigger(SNDRV_PCM_TRIGGER_STOP) in snd_pcm_do_stop(), leaving capture's
bits permanently set in cable->running and cable->pause.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216115338.399-=
1-luob87709@gmail.com?part=3D1
