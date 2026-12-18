Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582576;
	b=iP80CVNYgpNAya89f9+HcJ4Xva8YIXCRIoGO2OjFnwH6eQ8Be7RI5V1LrfHtFAWMbbYn
	 CtVy1Ic3WFIY21qxPei9xbXJ+Tn/T/pHiYROQrQr2a7bprpOELQo2vcG97FJhol5feOcx
	 q6Z7Z2QMvaZ3b/nb+M6nkWkhKOtNGGYypNVzaM1ddWFt90U1LaYWD6Kzy+fpblpJ5s212
	 JycDGXjhdx+AEELe9xcGQJFUaKCj/p0pgGqhckIdJOn5betrwHb8SXPpvLG95NNS9kuoR
	 cvXwNA4ZgJbu5k0nDi+f+f3C6kMhXJeOKd1rtqVY7sH2UfqORciRJXRD6ZMEfDfeq3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VOJhc8qcDvn1S2lLabTqfO+4LWoctxAANYyNaHYTUYM=;
	b=i01h8wJeXJi3+NBsWcVj+ZHjvZkMThJrtAtK4GK/uzYLVEcWGL3vVEygiu9ZSHbv/HqW
	 vsoFDUZuizro/mT4a9uwVHueteGrVAhyI74jVD4LoX9ToMQYrglryHFR1m8LgbeBjoj3H
	 FeYUGdXwNpdyqkBRFszuxJyyjaBi0alXbvYltA3qSfDuIPCwD52Y7Bi5PQyL9P4r1MEJF
	 nM2kGfBaufM91P5p6e7WPJTIvJgX5QqUwptmdvth3JS2yNXh+dNJY3xelWK2swh5aKlFq
	 WcIBwf3nMUSGjSQVY+F1JBlzmdgINWSGt6/GB8s1opwDKGaD3lpo6STwyBiFD0SHePA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeyGJgZi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8432606A680
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 08:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeyGJgZi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321ED1F000DB;
	Fri, 18 Dec 2026 08:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582575;
	bh=VOJhc8qcDvn1S2lLabTqfO+4LWoctxAANYyNaHYTUYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TeyGJgZi4TJ6WkiDMDOoZPIOI4d76XkCsmWpeRGwk54BeRaE1fAVY3k0jI3oar8t1
	 nxnoUv1OT9HSqLb5psCW7sUsO5PhVWmLGq1ccpG0Z976dVWMqtXlFmJvzTJiRjdk9k
	 2V0+qWQzz8NjgG7jvEQB+lt0hT59LZ0Y5YjiuYP7S3eyaF+d2N5KLr3pPi+ullPtK9
	 /Z1UtwcZBw7ZzLIpkyOcwbCRigMQEuECchcnXpLFXzeP3znsPw7+/ShRAtZ5jp7j6r
	 fJKp7SINhOzS0Ge5Goou+OeIYTP5YhRAnsg2BH2FZESB/pdT9yjMHnTzJeUFpB8kLN
	 ptS56NZufSb6g==
Message-ID: <sashiko-outbox-276999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ALSA: pcm: Don't start a linked stream alone at
 drain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sanghyun Park" <z2ad0nam@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261218081108.146209-1-z2ad0nam@gmail.com>
References: <20261218062937.142935-1-z2ad0nam@gmail.com>
 <20261218081108.146209-1-z2ad0nam@gmail.com>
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
Date: Fri, 18 Dec 2026 08:29:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: pcm: snd_pcm_drain() ignores errors from
  snd_pcm_action_drain_start
- [Medium] ALSA: pcm: race between two snd_pcm_action() calls in
  snd_pcm_drain()
- [Low] ALSA: pcm: data race in snd_pcm_pre_drain_start() before
  state/buffer check
--

commit c2eb942f4e040ab4cdbd49d82aba14bc7547e465
Author: Sanghyun Park <z2ad0nam@gmail.com>

ALSA: pcm: Don't start a linked stream alone at drain

This patch moves starting prepared playback streams out of
snd_pcm_do_drain_init() into a separate snd_pcm_action() call in
snd_pcm_drain() so linked streams are started together only when all of
them are prepared playback streams with queued data.

> diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
> index eea710ae59fa5..46aa9cbf15625 100644
> --- a/sound/core/pcm_native.c
> +++ b/sound/core/pcm_native.c
> @@ -2158,6 +2158,26 @@ static int snd_pcm_update_linked_hw_ptr(struct snd=
_pcm_substream *substream)
>   * drain ioctl
>   */
> =20
> +/*
> + * drain start callbacks: start the prepared playback streams with data,
> + * either all linked streams together or none of them
> + */
> +static int snd_pcm_pre_drain_start(struct snd_pcm_substream *substream,
> +				   snd_pcm_state_t state)
> +{
> +	if (substream->stream !=3D SNDRV_PCM_STREAM_PLAYBACK ||
> +	    snd_pcm_playback_empty(substream))
> +		return -EPIPE;
> +	return snd_pcm_pre_start(substream, state);
> +}

[Severity: Low]
Can calling snd_pcm_playback_empty() before snd_pcm_pre_start() introduce
a data race on runtime->buffer_size, runtime->boundary, and
runtime->control->appl_ptr?

snd_pcm_hw_params() and snd_pcm_post_prepare() write those fields under
runtime->buffer_mutex with runtime->buffer_accessing < 0 and without the
stream lock.  snd_pcm_pre_start() checks the stream state and
buffer_accessing < 0 first to synchronize against them.

Checking snd_pcm_pre_start() before snd_pcm_playback_empty() avoids the
data race.

[ ... ]

> @@ -2270,6 +2285,10 @@ static int snd_pcm_drain(struct snd_pcm_substream =
*substream,
>  		return result;
> =20
>  	snd_pcm_stream_lock_irq(substream);
> +	/* start the prepared playback streams with data, all at once */
> +	if (runtime->state =3D=3D SNDRV_PCM_STATE_PREPARED)
> +		snd_pcm_action(&snd_pcm_action_drain_start, substream,
> +			       SNDRV_PCM_STATE_DRAINING);
>  	/* pre-start/stop - all running streams are changed to DRAINING state */
>  	result =3D snd_pcm_action(&snd_pcm_action_drain_init, substream,
>  				ACTION_ARG_IGNORE);

[Severity: Medium]
Should the return value of snd_pcm_action(&snd_pcm_action_drain_start, ...)
be checked for real start errors?

Discarding it conflates intentional group skips (empty buffer, linked
capture stream) with failures such as substream->ops->trigger() returning
-EPIPE (as in azx_pcm_trigger()) or snd_pcm_pre_start() returning -EBADFD
when buffer_accessing < 0.

When that happens, snd_pcm_do_drain_init() moves the PREPARED or XRUN
stream to SNDRV_PCM_STATE_SETUP and returns 0.  Queued playback data is
silently dropped, and blocking drain returns 0 instead of an error while
non-blocking drain returns -EAGAIN on a stream that will never wake poll().

[Severity: Medium]
Is there a race window between the two snd_pcm_action() calls after DMA
has already been started on linked playback streams?

The first snd_pcm_action() starts all linked playback streams in
SNDRV_PCM_STATE_DRAINING and then releases the sibling stream locks and
group lock.  Before the second call acquires them, a linked sibling P2
can finish draining and move to SNDRV_PCM_STATE_OPEN:

CPU0 (draining P1)                CPU1 / <irq> (sibling P2)
snd_pcm_action(drain_start, P1)
  starts P1 and P2 in DRAINING
  unlocks P2 and group
                                  snd_pcm_period_elapsed(P2)
                                    snd_pcm_drain_done(P2) -> SETUP
                                  snd_pcm_hw_free(P2)
                                    snd_pcm_set_state(P2, OPEN)
snd_pcm_action(drain_init, P1)
  snd_pcm_pre_drain_init(P2)
    returns -EBADFD               <-- skips wait loop, P1 still running

snd_pcm_drain() then jumps to unlock and returns -EBADFD while P1 is
still running DMA in SNDRV_PCM_STATE_DRAINING, without waiting for it or
stopping it.  Handling the start and drain-init steps under a single
group lock avoids this unlocked window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218081108.1462=
09-1-z2ad0nam@gmail.com?part=3D1
