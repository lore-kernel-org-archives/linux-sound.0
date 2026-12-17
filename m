Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484894;
	b=cETmffugkvJdEc3ycVO7pVPfPC5xT4GHJTnJKR1xx6nlCNpW/CNnj/m/PYxM1CFIdYDe
	 dtRcOe+DAmrtXhGOwUMg72CnUGA8xpUnZE0xaTM7xzaWq3N/aMokFuJQuprMWjwYPQWPW
	 oIPddYtMAJiKDELYNViS+UOlsF3Pjqo98A2tbfSc+pzrI0uTREXAo0Qtjz030pfLg8j7R
	 8/P8cQOCu25D4EkZMH4ijUk1qb4niddpvTgT/VhBTCPhkdmCSlEBwWWFxn3mCzsYLHN9W
	 1L6lWLQ5lwB16518bFWXOTqnwOTpx4RZ209Muxcd267BzKS7GF6V0KMilswcvshTTXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484894;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hmu0RYmuaU83SHyzyxrD74yeOnletiqjBjyydU8yT9Y=;
	b=5oeFHT56kRts41lJELoF1tH8hYnn8vpuww/JVzunWMFSIpKL0NWynsbTtH26vXdyOUSt
	 prGhOXB2jlp0urL2kLrPX75O1CBKiMDNivURNI+pgQ5X3e7USklf8FkcSm/L/Og419pxm
	 F4pjpW/zasKu8swMshM6XRcfvCMwVyPqLUCIShaEYmw9pOOfdtLJ9pWzDPOqyGCUoEWOL
	 5fTm66jQdXtxPmeVpXr+6et7N4pOFoHAs65g4xAOCa8iNyS6XJPLJqYxvZV9bzQ6e2eqe
	 h7NyO0+ylggOwEnAglCnXDytX6WHa8v94tkEz6nGLEdvz6LObAkPp6rChS0nSLWYTfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+15hIkh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8DF606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 05:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+15hIkh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 032AA1F00936;
	Thu, 17 Dec 2026 05:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484894;
	bh=hmu0RYmuaU83SHyzyxrD74yeOnletiqjBjyydU8yT9Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I+15hIkhIpW7Nt1QK1YPwPqWQG5nfUvqY7AVOb3bo9o2PJ0RSOMk9U8rodsh/42e/
	 rdnDWq+E07TcN78r4EysmWm7cy6UNmGrKzFeOjVfn/SkUO7QvI6hodgBdDZb7UPE7x
	 Oi7PcSGRh36MD5ghb/04LgzLucZaNUD+GBvR4zCHZEgivgmuHjbFn4NT+i2pAXwgL7
	 MVKsdSa5YMifSey1C2vdZXB5YYFRA8s4k3oFXrr/qknbx1ozdPtG46+ZlPdVoD3T+5
	 qqH2Dz4bBBenBLkh4p8jAEnh4L8Xd+B1p8HqsxpUsOBmJPyqMV5s15VrDBUvUF4poJ
	 IFF4WySgxaziw==
Message-ID: <sashiko-outbox-274501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ALSA: aloop: Fix format mismatch bypass via
 paused/suspended capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217050217.496-1-luob87709@gmail.com>
References: <20261217050217.496-1-luob87709@gmail.com>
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
Date: Thu, 17 Dec 2026 05:21:33 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ALSA: aloop: loopback_stop_capture_work() corrupts linked PCM
  groups
- [Medium] ALSA: aloop: suspended PREPARED/XRUN capture forced into
  DRAINING
- [Medium] ALSA: aloop: lock-drop TOCTOU in loopback_stop_capture_work()
- [Medium] ALSA: aloop: loopback_trigger() skips stop_capture_work on
  delayed timer start
- [Low] ALSA: aloop: Fixes trailer references unknown commit
  c18fb26595b6
--

commit 72b8a7991f14638ca1bc158cbd0a14a5a44e76d5
Author: Bin Luo <luob87709@gmail.com>

> ALSA: aloop: Fix format mismatch bypass via paused/suspended capture
>
> In aloop, loopback_check_format() previously only stopped a mismatched
> capture stream when cruntime->state =3D=3D SNDRV_PCM_STATE_RUNNING, and
> loopback_trigger() never checked parameter compatibility on
> SNDRV_PCM_TRIGGER_PAUSE_RELEASE or SNDRV_PCM_TRIGGER_RESUME.
>
> If a capture stream is paused (or suspended) while playback is started
> with incompatible parameters (for example, different access mode,
> channel count, format, or rate) -- which is possible even with the
> default notify=3D0 because rule_format/rate/channels do not constrain
> access mode or buffer geometry -- capture can later be unpaused or
> resumed and run concurrently with playback.  On the next timer tick,
> copy_play_buf() copies between mismatched buffers and panics in
> interrupt context:
>
>   BUG: unable to handle page fault for address: ffffc90000c30000
>   RIP: 0010:copy_play_buf+0x441/0xa20
>   Call Trace:
>    loopback_jiffies_timer_pos_update+0x5f3/0x9e0
>    loopback_jiffies_timer_function+0x4f/0x1c0
>
> In addition, calling snd_pcm_stop(dpcm_capt->substream, ...) directly
> inside loopback_trigger() both lacks dpcm_capt's stream lock when
> unlinked and self-deadlocks on group->lock when playback and capture are
> linked via SNDRV_PCM_IOCTL_LINK.
>
> Fix this as follows:
>
> 1. Replace the XOR active-stream check (cable->running ^ cable->pause)
>    with a dedicated helper (cable->running & ~cable->pause), guard
>    cable->ops->stop() on was_active, and clear stale running/pause bits
>    in loopback_prepare(), loopback_hw_free(), and free_cable().
> 2. Defer stopping a mismatched RUNNING, PAUSED, or SUSPENDED capture
>    stream to a cable work item (cable->stop_capture_work), scheduled
>    after playback starts/resumes and cancelled in free_cable().  The
>    worker acquires dpcm_capt's pcm_stream_lock_irq, re-validates that
>    playback is active and parameters still mismatch, clears cable bits
>    for PAUSED/SUSPENDED capture, and calls snd_pcm_stop(..., DRAINING)
>    with the proper lock held.
> 3. Check format compatibility in loopback_trigger() on
>    SNDRV_PCM_TRIGGER_PAUSE_RELEASE and SNDRV_PCM_TRIGGER_RESUME:
>    playback schedules stop_capture_work if needed, while capture
>    returns -EIO whenever cable->valid =3D=3D CABLE_VALID_BOTH and
>    parameters mismatch (matching SNDRV_PCM_TRIGGER_START).
> 4. Guard copy_play_buf() in loopback_jiffies_timer_pos_update() and
>    loopback_snd_timer_period_elapsed() with loopback_params_mismatch()
>    as defense-in-depth before the async worker completes.
>
> Fixes: c18fb26595b6 ("ALSA: aloop: Fix runtime UAF in loopback_check_form=
at()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

[Severity: Low]
Does commit c18fb26595b6 ("ALSA: aloop: Fix runtime UAF in
loopback_check_format()") exist in mainline or tracked maintainer trees?
That SHA and subject cannot be resolved in repository history.  Should this
reference 826af7fa62e3 ("ALSA: aloop: Fix racy access at PCM trigger")
instead, which introduced the cruntime->state =3D=3D SNDRV_PCM_STATE_RUNNING
check in loopback_check_format()?

> diff --git a/sound/drivers/aloop.c b/sound/drivers/aloop.c
> index 824d320b665bf..04dec30150cb3 100644
> --- a/sound/drivers/aloop.c
> +++ b/sound/drivers/aloop.c

[ ... ]

> @@ -384,15 +385,93 @@ static bool is_access_interleaved(snd_pcm_access_t =
access)

[ ... ]

> +static void loopback_stop_capture_work(struct work_struct *work)
> +{
> +	struct loopback_cable *cable =3D
> +		container_of(work, struct loopback_cable, stop_capture_work);
> +	struct snd_pcm_substream *substream =3D NULL;
> +	struct loopback_pcm *dpcm_play, *dpcm_capt;

[ ... ]

> +	scoped_guard(pcm_stream_lock_irq, substream) {
> +		struct snd_pcm_runtime *cruntime =3D substream->runtime;
> +		bool should_stop =3D false;
> +
> +		scoped_guard(spinlock, &cable->lock) {
> +			dpcm_play =3D cable->streams[SNDRV_PCM_STREAM_PLAYBACK];
> +			dpcm_capt =3D cable->streams[SNDRV_PCM_STREAM_CAPTURE];
> +			if (cruntime &&
> +			    dpcm_capt && dpcm_capt->substream =3D=3D substream &&
> +			    cable->valid =3D=3D CABLE_VALID_BOTH &&
> +			    (loopback_active_streams(cable) &
> +			     (1 << SNDRV_PCM_STREAM_PLAYBACK)) &&
> +			    dpcm_play &&
> +			    loopback_params_mismatch(dpcm_play, dpcm_capt) &&
> +			    (cruntime->state =3D=3D SNDRV_PCM_STATE_RUNNING ||
> +			     cruntime->state =3D=3D SNDRV_PCM_STATE_PAUSED ||
> +			     cruntime->state =3D=3D SNDRV_PCM_STATE_SUSPENDED)) {

[Severity: Medium]
Should this SNDRV_PCM_STATE_SUSPENDED check (and the matching one in
loopback_check_format()) also inspect cruntime->suspended_state?

snd_pcm_pre_suspend() allows never-started SNDRV_PCM_STATE_PREPARED and
SNDRV_PCM_STATE_XRUN capture streams to enter SNDRV_PCM_STATE_SUSPENDED.
Forcing those into SNDRV_PCM_STATE_DRAINING when playback starts with
mismatched parameters breaks post-suspend recovery, causing
SNDRV_PCM_IOCTL_RESUME, SNDRV_PCM_IOCTL_HW_PARAMS, and
SNDRV_PCM_IOCTL_HW_FREE to fail with -EBADFD.  Only suspended streams whose
suspended_state is SNDRV_PCM_STATE_RUNNING or SNDRV_PCM_STATE_PAUSED should
be stopped into DRAINING.

> +				should_stop =3D true;
> +				if (cruntime->state !=3D SNDRV_PCM_STATE_RUNNING) {
> +					cable->running &=3D
> +						~(1 << SNDRV_PCM_STREAM_CAPTURE);
> +					cable->pause &=3D
> +						~(1 << SNDRV_PCM_STREAM_CAPTURE);
> +				}
> +			}
> +		}
> +		if (should_stop)
> +			snd_pcm_stop(substream, SNDRV_PCM_STATE_DRAINING);
> +	}

[Severity: Medium]
Can this snd_pcm_stop(substream, SNDRV_PCM_STATE_DRAINING) call corrupt
linked PCM groups?

snd_pcm_stop() runs snd_pcm_action_group() across every substream linked
via SNDRV_PCM_IOCTL_LINK.  If capture is linked with a playback stream,
snd_pcm_do_stop() stops that playback stream's timer or DMA while
snd_pcm_post_stop() sets its state to SNDRV_PCM_STATE_DRAINING; because
snd_pcm_running() treats playback in DRAINING as still running, that
playback peer is wedged.

In addition, if a linked peer is in SNDRV_PCM_STATE_OPEN,
snd_pcm_pre_stop() aborts with -EBADFD without stopping capture, yet
cable->running and cable->pause were already cleared above so a later
unpause or resume skips cable->ops->start().  Stopping only the mismatched
capture substream (as snd_pcm_drain_done() does) avoids both problems.

[Severity: Medium]
Can snd_pcm_stop() hit a lock-drop TOCTOU race here when capture is part of
a contended linked group?

loopback_stop_capture_work() validates state and clears cable->running and
cable->pause while holding only substream->self_group.lock.  If another CPU
holds group->lock, snd_pcm_stream_group_ref() drops self_group.lock to
acquire group->lock in order:

kworker                             CPU1
loopback_stop_capture_work()        snd_pcm_drop()
  pcm_stream_lock_irq(capt)           lock(&group->lock)
  clear cable->running/pause          lock(&capt->self_group.lock)
  snd_pcm_stop(capt, DRAINING)          (blocks)
    snd_pcm_stream_group_ref()
      trylock(&group->lock) fails
      snd_pcm_stream_unlock(capt)
                                      acquires capt->self_group.lock
                                      sets capt to SNDRV_PCM_STATE_SETUP
                                      unlocks capt and group->lock
      lock(&group->lock)
      snd_pcm_stream_lock(capt)
    snd_pcm_post_stop()
      state =3D DRAINING  <-- forces dropped stream into DRAINING

Similarly, a racing pause-release or resume during that unlocked window
sees the prematurely cleared cable->running bit and skips
cable->ops->start() before snd_pcm_stop() unconditionally overwrites its
state to SNDRV_PCM_STATE_DRAINING.

[ ... ]

> @@ -487,14 +561,19 @@ static int loopback_trigger(struct snd_pcm_substrea=
m *substream, int cmd)
>  			cable->pause &=3D ~stream;
>  			err =3D cable->ops->start(dpcm);
>  		}
> +		if (!err && stop_capture)
> +			schedule_work(&cable->stop_capture_work);

[Severity: Medium]
Can this !err check (and the identical one in the
SNDRV_PCM_TRIGGER_PAUSE_RELEASE / SNDRV_PCM_TRIGGER_RESUME case below)
silently skip scheduling cable->stop_capture_work on a delayed timer start?

When snd-aloop uses a non-slave global ALSA timer_source (such as global
hrtimer or system timer) that is already running, snd_timer_start1()
returns 1 for a delayed start and loopback_snd_timer_start() propagates
that value unchanged.  snd_pcm_action_group() treats positive returns as
success and transitions playback to SNDRV_PCM_STATE_RUNNING, while !err
evaluates to false and leaves a mismatched capture stream unstopped.
Checking err >=3D 0 (or normalizing positive returns to 0 in
loopback_snd_timer_start()) avoids skipping the work item.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217050217.496-=
1-luob87709@gmail.com?part=3D1
