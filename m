Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576418;
	b=H0Akqj5KnJRDYA3PoxFCfAj+tad+2AwbMFw4YWFfHhvY1C96xro11Hw+KUBH0Sa5FDxo
	 JpHj86JDvbFZD90Rv4WCoxsq/55I1z97oI56kAQ83U1/ZGXaFumNdd0snB1PKPL/wUXwL
	 H4n9vw+8T+L0dBoMMl5Zyy2p//5A3TyyCAtBqEeZBWKHyol3/ltdLRDoBUgXclpD+3LoE
	 CVfAnH0HxVE+gOiuodyZky4Hj6HoCFUv3DqhNSNmE2M3ovJmEEyVAyyoOdTxWJFtBQiSb
	 M3DuIZbGVCVYf71A30Q+lcWCYrJJ6anLvtAE10yH+jNXOjewdIuGUABdkZO3tNv8TLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576418;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=723SMJfO0r7aklC2iJ0XbrJQe2oOndl4ozAHlvVusnI=;
	b=XT0D1RKISoSNkcu0Vgc07lKvrNPmMdLWkhQSklb3/8AArEWc9CTuSAcFIuJUN0AIvYkh
	 ntgm7cmHXc7w95ZzbRKJcgyDdpGUqpvuQ7pyQjTH03CrCRb2qv9IuLt9X6OQarEiJAIex
	 ylBH+MUu/Ko+z9f+OB7/HKcO+mJWnzMPo2XGzFrXofdvShRPzOs6aFOI9gyfTJHD1O5Cr
	 gE0xrbcaIk0xilUHXPAQ7s4tmNYU65GQ3RvNGOGNJwH2RyYeDHt3EvR40LOJMjGsWcv2A
	 U/9FzVpm0IfkmqdEvYKstdseOgFSTgXT0l4fFcqHt4RrbzFlrtB6oAXCV+/t6TY0Q3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JqCA/O+G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41811606A322
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqCA/O+G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B47FF1F0092B;
	Sun,  6 Dec 2026 17:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796576417;
	bh=723SMJfO0r7aklC2iJ0XbrJQe2oOndl4ozAHlvVusnI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JqCA/O+GQ+LmmXZfEEX9HR20uM+fsng1aGKFw/WeyXpOb35a+qFouauuwmpAVlLhS
	 GMtR+PIJ9FyASvs6iwBTxEtbCFNTGJpNX3zRjWDuwIgDUBJaVwHB6dWNPeLr25PxxX
	 pTf0wqyYdiUpMhzXPOG12xxTWqqdNggEqbecc/VwJYD7b7V5pKSB7bidlJfKdd3sMB
	 jX1ReKQAB1FVv3plcxPBa8XsxcxyaExUj/Ax8vBbjhGjKQH4GXXaxvhkKgmQCJwN8Y
	 qxWKCmfQcNpGkXwyRRTSVqM5qUL0+3A5dKFjVKkNkDGfLPU3XFjtvC6/jynjxhnFYd
	 eRETbGqDwUERA==
Message-ID: <sashiko-outbox-252594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: usx2y: Fix use-after-free of playback URBs at
 close
Reply-To: sashiko-reviews@lists.linux.dev
To: "YuanZhe Liu" <25031212351@stu.xidian.edu.cn>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261206162856.3060-1-25031212351@stu.xidian.edu.cn>
References: <20261206162856.3060-1-25031212351@stu.xidian.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:00:17 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ALSA: usx2y: playback hw_free() unconditionally aborts active
  capture
- [High] ALSA: usx2y: snd_pcm_stop_xrun() in hw_free() races with
  pcm_close() detach
- [High] ALSA: usx2y: snd_usx2y_pcm_hw_free() races with
  snd_usx2y_pcm_trigger()
- [Medium] ALSA: usx2y: usx2y_urbs_kill() allows playback completion to
  resubmit cap URB
- [Medium] ALSA: usx2y: URB resubmission and trigger race in
  snd_usx2y_pcm_hw_free()
--

commit 5132d025aa256ac54fd2c9c98b26b010a7581999
Author: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

ALSA: usx2y: Fix use-after-free of playback URBs at close

This patch changes playback teardown in snd_usx2y_pcm_hw_free() to stop
capture with snd_pcm_stop_xrun(), set both substreams to STATE_STOPPED,
kill all URBs on both streams before freeing either, and restart capture
in snd_usx2y_pcm_prepare() when its URBs are gone.

> diff --git a/sound/usb/usx2y/usbusx2yaudio.c b/sound/usb/usx2y/usbusx2yau=
dio.c
> index ef24c3ec690f5..6230c64a841cc 100644
> --- a/sound/usb/usx2y/usbusx2yaudio.c
> +++ b/sound/usb/usx2y/usbusx2yaudio.c
> @@ -401,6 +401,17 @@ static void usx2y_urb_release(struct urb **urb, int =
free_tb)
>  	}
>  }
> =20
> +/*
> + * stop a substream's urbs, without freeing them
> + */
> +static void usx2y_urbs_kill(struct snd_usx2y_substream *subs)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < NRURBS; i++)
> +		usb_kill_urb(subs->urb[i]);
> +}

[Severity: Medium]
Can usb_kill_urb() let a running playback completion resubmit an idle
capture URB?

usb_kill_urb() decrements urb->reject back to 0 before returning.  If a
capture URB has already completed (use_count =3D=3D 0, stored in
capsubs->completed_urb) while a playback completion is past the
capsubs->state check in usx2y_usbframe_complete(), usx2y_urbs_kill() on
cap_subs returns immediately and clears reject:

CPU0                              CPU1
snd_usx2y_pcm_hw_free()           usx2y_usbframe_complete() (playback)
                                    read capsubs->state (>=3D PREPARED)
  cap_subs->state =3D STATE_STOPPED
  usx2y_urbs_kill(cap_subs)
    usb_kill_urb(cap_urb)
    /* use_count =3D=3D 0; reject -> 0 */
  usx2y_urbs_kill(subs)
    /* waits for CPU1 */
                                    usx2y_urb_submit(capsubs, cap_urb, ...)
                                      usb_submit_urb(cap_urb) <-- succeeds
  usx2y_urbs_release(subs)        /* cap_urb is still in flight */

The capture URB is then live on the bus while usx2y_urbs_release(subs)
frees the playback URBs.  Using usb_poison_urb() here instead keeps
urb->reject non-zero so cross-stream resubmission fails with -EPERM.

[ ... ]

> @@ -824,14 +835,20 @@ static int snd_usx2y_pcm_hw_free(struct snd_pcm_sub=
stream *substream)
> =20
>  	if (substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK) {
>  		cap_subs =3D subs->usx2y->subs[SNDRV_PCM_STREAM_CAPTURE];
> +		/*
> +		 * Both completion handlers use the other stream's URBs, so
> +		 * stop both and wait for the completions still running before
> +		 * releasing either; the capture stream cannot go on without
> +		 * the playback URBs it feeds, so let it report the xrun.
> +		 */
> +		if (cap_subs->pcm_substream)
> +			snd_pcm_stop_xrun(cap_subs->pcm_substream);

[Severity: High]
Is cap_subs->pcm_substream synchronized against snd_usx2y_pcm_close()
here?

snd_usx2y_pcm_hw_free() holds usx2y->pcm_mutex, not pcm->open_mutex,
whereas snd_usx2y_pcm_close() clears subs->pcm_substream without holding
usx2y->pcm_mutex and snd_pcm_detach_substream() then clears
substream->runtime and frees runtime without holding pcm_stream_lock:

CPU0                              CPU1
snd_usx2y_pcm_hw_free()           snd_pcm_release_substream()
  lock(&usx2y->pcm_mutex)           lock(&pcm->open_mutex)
  if (cap_subs->pcm_substream)
                                    snd_usx2y_pcm_close()
                                      cap_subs->pcm_substream =3D NULL
                                    snd_pcm_detach_substream()
                                      substream->runtime =3D NULL
                                      kfree(runtime)
  snd_pcm_stop_xrun(substream)
    snd_pcm_running(substream)    <-- use-after-free / NULL deref

Reading cap_subs->pcm_substream twice can also pass NULL to
snd_pcm_stop_xrun(), causing a NULL pointer dereference in
pcm_stream_lock_irqsave().

>  		atomic_set(&subs->state, STATE_STOPPED);
> +		atomic_set(&cap_subs->state, STATE_STOPPED);

[Severity: High]
Can snd_usx2y_pcm_trigger() race with this state teardown and leave
capture stuck in SNDRV_PCM_STATE_RUNNING?

snd_pcm_stop_xrun() is a no-op when capture is in SNDRV_PCM_STATE_PREPARED
and drops the stream lock before cap_subs->state is set to STATE_STOPPED.
snd_usx2y_pcm_trigger() runs without usx2y->pcm_mutex and does a
non-atomic read-then-set on subs->state:

CPU0                              CPU1
snd_usx2y_pcm_hw_free()           snd_usx2y_pcm_trigger(START)
  snd_pcm_stop_xrun(cap_subs)
    /* PREPARED: no-op */
                                    read cap_subs->state (=3D=3D PREPARED)
  cap_subs->state =3D STATE_STOPPED
                                    cap_subs->state =3D STATE_PRERUNNING
                                    runtime->state =3D RUNNING
  usx2y_urbs_kill/release(cap_subs) <-- capture stalled in RUNNING

Capture then waits indefinitely for data with no XRUN reported, and
overwriting STATE_STOPPED back to STATE_PRERUNNING (or STATE_PREPARED on
STOP) also re-enables i_usx2y_urb_complete() during teardown.  A
concurrent start on playback can similarly overwrite subs->state, and
snd_usx2y_pcm_prepare() does not check !subs->urb[0] for playback.
Updating the state under capture's pcm_stream_lock before stopping it, or
serializing trigger() against teardown, would close this window.

> +		usx2y_urbs_kill(cap_subs);
> +		usx2y_urbs_kill(subs);
>  		usx2y_urbs_release(subs);

[Severity: Medium]
Could a resubmitted capture URB hitting an error during
usx2y_urbs_release(subs) trigger a use-after-free in usx2y_clients_stop()?

If a concurrent snd_usx2y_pcm_trigger(START) resurrects cap_subs->state
while a playback completion resubmits an idle capture URB as above, an
error completion on that capture URB enters usx2y_clients_stop(), which
reads playbacksubs->urb[u]->status and ->start_frame under dev_dbg()
concurrently with usx2y_urb_release() calling usb_free_urb(*urb) before
clearing *urb =3D NULL.

In addition, usx2y_clients_stop() sets subs->state to STATE_STOPPED in its
first loop before checking >=3D STATE_PRERUNNING in its second loop, so
snd_pcm_stop_xrun() is never reached when the resubmitted capture URB is
killed during usx2y_urbs_release(cap_subs), leaving capture stalled in
SNDRV_PCM_STATE_RUNNING.

> -		if (!cap_subs->pcm_substream ||
> -		    !cap_subs->pcm_substream->runtime ||
> -		    cap_subs->pcm_substream->runtime->state < SNDRV_PCM_STATE_PREPARED=
) {
> -			atomic_set(&cap_subs->state, STATE_STOPPED);
> -			usx2y_urbs_release(cap_subs);
> -		}
> +		usx2y_urbs_release(cap_subs);

[Severity: High]
Does unconditionally stopping and freeing cap_subs here regress
full-duplex audio?

In usx2y, capture is the SyncStream master and runs standalone without
playback URBs: i_usx2y_urb_complete() continues processing capture
whenever playbacksubs->state < STATE_PREPARED and
playbacksubs->completed_urb is NULL.  Removing the runtime->state guard
means closing a playback stream, or even failing snd_usx2y_pcm_hw_params()
with an incompatible rate or format (whose error path in ALSA core's
snd_pcm_hw_params() calls ops->hw_free()), aborts an active capture stream
with an XRUN even when playback never started URBs.

When capture is in SNDRV_PCM_STATE_PREPARED, snd_pcm_stop_xrun() does
nothing while cap_subs->state becomes STATE_STOPPED and its URBs are
freed, so a subsequent SNDRV_PCM_TRIGGER_START fails with -EPIPE.  On
US-428, the second capture substream usx2y->subs[3] is never passed to
snd_pcm_stop_xrun() and hits the same -EPIPE on start.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206162856.3060=
-1-25031212351@stu.xidian.edu.cn?part=3D1
