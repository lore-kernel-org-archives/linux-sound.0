Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273413;
	b=Nc6R1wxIVpZxz2Isk+OXKSght4QVbVARWw8W3RZEW7zGWNysAzhFZW9yBhIG1CPilV/X
	 +v2GVnO4U5WRd75WAgrdxxUhEikmlgHCCc9iaFoPBaK5VGXSkwqO3ewioiptvoWo5mvcp
	 K7Z3a1nwRglfqYDJFn430QnqXpvl6/V9AkqlREr+iJoq1mqYFDIkMTNyTRQec6xktPVNS
	 UdRQIobLDADaHHyEg1wXj1DTuAXeHvpoTiciwErmHkuQJFJG7NsDwXn9xbw9p6sPljDqv
	 YJ5UMat121lsAg33xkuVy32VOESNwk4hjUcABsi96BaT1MOBgtH5jmBYAcFMcF782fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UzVNKEtGcEbbc/7lpLSo+VonUTtLwED08rTFSYKn0nE=;
	b=KVpkMQqMW/e7FNaZdJqIsBpyv+ZV5zvJMM07P9a691vac+7kld3VtmG4WHNwNPvIe61r
	 0GeDy66Lnn3AqVNhg/9/WdFL/cDGt/v0sqZrAH5qVPJIpDVwoFhtyNkADx8a2sPaUwduA
	 Q+nEyoYyzVVq5cUgf6oRehq00XNdbhyv86g7RXNjY4bUX5UoIOaHomGhYVgzC0/T/IQ2i
	 NvcjwUsAQU9anIEtvl1cJ0QCgtr4FRPNFxHuMUQlXOGqKbNPLvDIc7/Stgs0cIwegptMa
	 yl62WbogmrRUI/StjqCvQZVJZbMYp1JPP9BEaA0+XHrMdMLrE7O177Iu4XS2QeyQGJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRkkEqCF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24F5606A322
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRkkEqCF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10DFC1F00936;
	Mon, 14 Dec 2026 18:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273413;
	bh=UzVNKEtGcEbbc/7lpLSo+VonUTtLwED08rTFSYKn0nE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IRkkEqCFi3U+dggLwxIShZQ37Q9quRwJkHLkSaHF1INC/+xMk/4dyb62V3vZK6zjw
	 hQJpgyvSsjMHwEePdBUIjQnn4355ymzzpd+FjtOdsHQmqgKaBlhqvuutAax3bR9Boj
	 arwk8qZ/qkMBMMOSafXNfGOJowMBLtuWhZA+tD9p5RIJw14pRB0KbGR1+cWfx3CCgF
	 c+w0uJAvi/nsOBu4ANK20FCbdGbdGkvap9fMuizHh4N8XBcKH7SjwGcYg9nVMtxJZT
	 ptiyoG6CV1JOht8aAa6+Iz8wGStEkX+wTsKxC8r6HesdwUSmZg+Ke43+RcT8CzxS8+
	 yJ2VSA4KX8EdA==
Message-ID: <sashiko-outbox-269259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 08/13] ALSA: jockey3: Report a stalled stream
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214182100.412414-9-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
 <20261214182100.412414-9-fvdpol@gmail.com>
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
Date: Mon, 14 Dec 2026 18:36:52 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ALSA: jockey3: jockey3_pcm_trigger() starts stream into
  stalled URB ring
- [Medium] ALSA: jockey3: XRUN recovery after URB give-up hangs on dead
  ring
- [Medium] ALSA: jockey3: timeout in jockey3_pcm_sync_stop() risks
  runtime UAF
- [Low] ALSA: jockey3: jockey3_stall_check() clears stalled after URB
  give-up
--

commit 53e53cd711e2afce3689941e64f9cf1137758998
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Report a stalled stream

This commit adds a delayed work item that checks once a second whether each
PCM direction has completed at least one URB with data, reporting an xrun
and failing .prepare with -EIO while a direction is stalled.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index f4563a824775c..9abe6654fa87f 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> @@ -951,6 +977,85 @@ static void jockey3_midi_in_callback(struct urb *urb)

[ ... ]

> +static void jockey3_stall_check(struct jockey3_chip *chip,
> +				struct jockey3_pcm_urb_stream *urb_stream, const char *type)
> +{
> +	bool stalled, was_stalled, gave_up;
> +
> +	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
> +		gave_up =3D urb_stream->consec_errors >=3D JOCKEY3_MAX_URB_ERRORS;
> +		was_stalled =3D urb_stream->stalled;
> +		stalled =3D urb_stream->completions =3D=3D urb_stream->completions_see=
n;
> +		urb_stream->completions_seen =3D urb_stream->completions;
> +		urb_stream->stalled =3D stalled;
> +	}
> +
> +	if (stalled =3D=3D was_stalled || (stalled && gave_up))
> +		return;
> +
> +	if (!stalled) {
> +		dev_info(&chip->intf0->dev, "%s stream is completing URBs again\n", ty=
pe);
> +		return;
> +	}

[Severity: Low]
Can this clear urb_stream->stalled and log a recovery message after the
direction has permanently given up?

If an already-stalled direction completes one valid URB and then suffers
JOCKEY3_MAX_URB_ERRORS consecutive errors within the same poll interval,
completions differs from completions_seen, so stalled evaluates to false
while gave_up is true.  That logs that the stream is completing URBs again
and reopens jockey3_pcm_prepare() for a full second on a dead ring.

Incorporating gave_up into stalled (stalled =3D gave_up || ...) would keep
the direction marked stalled.

> +	dev_err(&chip->intf0->dev,
> +		"%s stream stalled: no URB completed for at least %u ms\n",
> +		type, JOCKEY3_STALL_POLL_MS);
> +	jockey3_report_xrun(urb_stream);
> +}

[Severity: Medium]
Can calling jockey3_report_xrun() from preemptible workqueue context cause
a use-after-free on substream->runtime?

jockey3_stall_work() runs on system_percpu_wq in preemptible context.  In
jockey3_report_xrun(), urb_stream->lock is dropped before calling
snd_pcm_stop_xrun(), relying on urb_stream->callbacks_active to hold off
teardown.  However, jockey3_pcm_sync_stop() waits with
wait_event_lock_irq_timeout() for 1000 ms and returns 0 on timeout even
when callbacks_active is still non-zero:

kworker                           CPU1
jockey3_stall_check()
  jockey3_report_xrun()
    callbacks_active++
    unlock(&urb_stream->lock)
    [preempted > 1000 ms]
                                  snd_pcm_release_substream()
                                    snd_pcm_sync_stop()
                                      jockey3_pcm_sync_stop()
                                        /* 1000 ms timeout, returns 0 */
                                    snd_pcm_detach_substream()
                                      substream->runtime =3D NULL
                                      kfree(runtime)
    snd_pcm_stop_xrun(substream)
      snd_pcm_running(substream)  <-- use-after-free / NULL deref

snd_pcm_detach_substream() clears and frees runtime without holding
pcm_stream_lock, so snd_pcm_stop_xrun() is not serialized against it.
Because nothing inside the callbacks_active safe zone sleeps or waits on
teardown, jockey3_pcm_sync_stop() can wait unconditionally with
wait_event_lock_irq().

[ ... ]

> @@ -1376,6 +1498,10 @@ static int jockey3_pcm_prepare(struct snd_pcm_subs=
tream *substream)
>  		return -ENODEV;
> =20
>  	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
> +		/* Nothing would move its data; see jockey3_stall_check() */
> +		if (urb_stream->stalled)
> +			return -EIO;
> +
>  		urb_stream->dma_off =3D 0;
>  		urb_stream->period_off =3D 0;
>  	}

[Severity: Medium]
Can a substream that was prepared before a stall still be started into a
stalled URB ring?

If the direction stalls while a substream is in SNDRV_PCM_STATE_PREPARED
(for example while prefilling a playback buffer before start_threshold),
jockey3_stall_check() sets urb_stream->stalled =3D true, and
jockey3_report_xrun() does nothing because urb_stream->running is false.

When userspace later starts the stream, jockey3_pcm_trigger() checks
jockey3_is_disconnected() under urb_stream->lock but not
urb_stream->stalled, so it sets running =3D true.  Later stall ticks then
see stalled =3D=3D was_stalled and skip jockey3_report_xrun(), leaving the
stream stuck until the ALSA core times out.

Re-checking urb_stream->stalled and returning -EIO on
SNDRV_PCM_TRIGGER_START would close this window.

[Severity: Medium]
Can immediate xrun recovery after JOCKEY3_MAX_URB_ERRORS restart a
substream into a permanently stopped URB ring?

When a direction hits JOCKEY3_MAX_URB_ERRORS, jockey3_urb_error_give_up()
stops resubmitting URBs and calls jockey3_report_xrun(), but does not set
urb_stream->stalled.  If a valid URB completed earlier in the current poll
interval, urb_stream->stalled remains false for up to two poll intervals
while userspace runs snd_pcm_prepare() and starts the stream again.

When jockey3_stall_check() later sets stalled =3D true, the
(stalled && gave_up) check suppresses jockey3_report_xrun(), leaving the
recovered stream stuck in running state until the ALSA core times out.

Checking urb_stream->consec_errors >=3D JOCKEY3_MAX_URB_ERRORS in prepare
and trigger (or setting stalled =3D true when crossing the error limit)
would prevent starting into a dead ring.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182100.4124=
14-1-fvdpol@gmail.com?part=3D8
