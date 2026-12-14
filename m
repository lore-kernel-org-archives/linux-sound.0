Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273692;
	b=uq3sDZSxOxbAp0Yd4e7HEYwknGAGe66cvtre9lzrHFt3e+EEHpE/p+HHHnrJRrjScSe5
	 +8819+TLhyJhhD6+Nuf2zvLanshcCCwj9YtbJSX2qYc+Tv6xKJrJde4blcbhsfCH/tWOn
	 kPZF8x/TQJp1PvdjmSIyxa6jxqLdODgK6Wv47NciJNAXL5J7hstZ2ADiEYDIqjtwD8WFH
	 /cltH4gXV+QabH5pfS4bDoUGnQLaGrFywzGjIoAyuiZUqJcPggnqXXy4G+Nau548NKCYN
	 N2v1TBSKgOx7qWzU2Dn/WmIwgKPpwIR4nb9L6+jzTEV4E0PfNOHZSZ3wYmA8TRLlxXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BVWRr/w0paDDodcjkvMYiqWQIgq8x2DklSMZ/tT36SI=;
	b=PPc+aIjjCizQXG51z8dJHCVpQplvX44+l5TBBVAQohWRQSwHUCvldrAoh7aWfHxUqSfT
	 uWy+PvuKqD6dPOC6NSKwApLsRI8LMK8hiLSTq2aPfclADXOI6sVxe7jDO8fgMqeJpQAn8
	 W10xTBYXIEw+gv7Zo5j7BkP240K8LK45NJjZcwtLx0DejbYN1cLtgwwnKmfAgG97e/wJn
	 2p6Kvn7XML73KxRLvd52BPJCLUCBXM6AcKxlU5rLmJwnFZ5FvWVGZlf24IcMOm3xejdFx
	 ql79tbSqYoBWV2xYYycAu1cIfoJKewHoh9Tj6RpY5NIVNWXhyEmClxePpIgPvj+TFMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPKHCGEz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC552606A31F
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPKHCGEz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 529BC1F00936;
	Mon, 14 Dec 2026 18:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273692;
	bh=BVWRr/w0paDDodcjkvMYiqWQIgq8x2DklSMZ/tT36SI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GPKHCGEzNQZvX10Q11zUF1XeXL1c7h6Eu2+SZEaLPOId9DdNO5zwAhpb2TSkuZKxN
	 TWQpiAEq9cEYP010t9OVJhD/84h5BNtzkQoS2P7cMmPl1o9k+yGTIg0MOLFWh9zn1S
	 mlUm7PTLDx1X/YcJWvtit35qx+qTHqF1mzESDXtlgV6J0CudN/FL7SL/xGYg9BLA1H
	 8RtqOlcrnqAtE/Iinwqq4vTZ8ei96G2LVOpWtZEc/tSzCU4BZ1ZGnj1ec6IM7daLT/
	 ZD772rkHCYg6qlxKgcvVUccT7bHCLXmEZ+OpzSnTXFpSzgu8rxGw8niEYTIwl7iiEM
	 c7XOpqAkqg7KQ==
Message-ID: <sashiko-outbox-269275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 09/13] ALSA: jockey3: Add sample rate switching
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214182100.412414-10-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
 <20261214182100.412414-10-fvdpol@gmail.com>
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
Date: Mon, 14 Dec 2026 18:41:31 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] ALSA: jockey3: deadlock from device_lock() under buffer_mutex
  in hw_params()
- [Medium] ALSA: jockey3: static open-time rate constraint bricks peer
  on rate switch
- [Medium] ALSA: jockey3: stale current_rate skips recovery after
  rate-change failure
- [Medium] ALSA: jockey3: premature rate_committed clear breaks OSS mmap
  rate interlock
- [Low] ALSA: jockey3: trigger() locking comment contradicts
  jockey3_pcm_prepare()
- [Low] ALSA: jockey3: missing SNDRV_PCM_INFO_JOINT_DUPLEX flag in
  JOCKEY3_PCM_INFO
- [Low] ALSA: jockey3: caches requested rate despite ploytec_set_rate()
  mismatch
- [Low] ALSA: jockey3: jockey3_pcm_hw_params() sets n_pkts before rate
  validation
--

commit 0b1b163d0a303bbe08d4e6da1b0b9c135ab230d4
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add sample rate switching

This commit adds 48, 88.2, and 96 kHz sample rate support to the Jockey 3
driver, serializing hardware rate changes and URB restarts under a new
rate_mutex and constraining the peer direction to the committed rate.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index 9abe6654fa87f..d798a91586541 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> @@ -1341,14 +1438,17 @@ static int jockey3_set_rate(struct jockey3_chip *=
chip, unsigned int rate, bool c
>  				 SNDRV_PCM_INFO_BATCH |		\
>  				 SNDRV_PCM_INFO_MMAP_VALID)
> =20
> -#define JOCKEY3_PCM_RATES	SNDRV_PCM_RATE_44100
> +#define JOCKEY3_PCM_RATES	(SNDRV_PCM_RATE_44100 |	\
> +				 SNDRV_PCM_RATE_48000 |	\
> +				 SNDRV_PCM_RATE_88200 |	\
> +				 SNDRV_PCM_RATE_96000)

[Severity: Low]
Should JOCKEY3_PCM_INFO include SNDRV_PCM_INFO_JOINT_DUPLEX now that
multiple sample rates are supported?  Playback and capture share a single
hardware clock, so without this flag userspace querying
snd_pcm_hw_params_is_joint_duplex() is not told the two directions are
coupled.

[ ... ]

> @@ -1408,6 +1508,26 @@ static int jockey3_pcm_open(struct snd_pcm_substre=
am *substream)
>  	if (ret < 0)
>  		return ret;
> =20
> +	/*
> +	 * Rate constraints under rate_mutex, which also excludes a concurrent
> +	 * rate change in jockey3_pcm_hw_params(). Re-check for disconnect here:
> +	 * the check above raced with anything that happened while we were not
> +	 * holding the mutex.
> +	 */
> +	scoped_guard(mutex, &chip->rate_mutex) {
> +		if (jockey3_is_disconnected(chip))
> +			return -ENODEV;
> +
> +		if (jockey3_rate_committed_streams(chip) > 0) {
> +			/* Force the new stream to match the existing hardware rate */
> +			ret =3D snd_pcm_hw_constraint_single(runtime,
> +							   SNDRV_PCM_HW_PARAM_RATE,
> +							   chip->current_rate);
> +			if (ret < 0)
> +				return ret;
> +		}
> +	}

[Severity: Medium]
Can pinning the rate with snd_pcm_hw_constraint_single() at open time leave
an open substream with no usable sample rates?

If capture opens while playback holds 44100 Hz, capture is permanently
constrained to 44100 Hz for the lifetime of that open.  When playback later
calls hw_free() or closes and commits 48000 Hz, capture cannot configure
48000 Hz (-EINVAL from the stale open-time constraint) or 44100 Hz (-EBUSY
from jockey3_pcm_change_rate()) until it is closed and reopened.

Conversely, if both directions open while idle and playback commits
48000 Hz, capture has no rate constraint and keeps advertising all four
rates in hw_refine().  Registering a dynamic rule with
snd_pcm_hw_rule_add() on SNDRV_PCM_HW_PARAM_RATE (like hw_rule_rate() in
sound/usb/pcm.c) would re-evaluate the peer's commitment on each refine
instead of freezing it at open time.

[ ... ]

> @@ -1510,7 +1634,14 @@ static int jockey3_pcm_prepare(struct snd_pcm_subs=
tream *substream)
> =20
>  /*
>   * Called by the ALSA core with the substream stream lock held and inter=
rupts
> - * disabled, so this callback must never sleep.
> + * disabled, so this callback must never sleep. In particular it must no=
t wait
> + * for a rate change or a device reset: a URB completion can re-enter he=
re via
> + * snd_pcm_period_elapsed() -> snd_pcm_stop_xrun(), and blocking would t=
hen
> + * stall the very rate change it is waiting on.
> + *
> + * Serialization against a concurrent rate change is provided by rate_mu=
tex in
> + * the sleepable callbacks instead; the ALSA state machine guarantees .p=
repare
> + * runs before TRIGGER_START and after every XRUN.

[Severity: Low]
Does jockey3_pcm_prepare() actually take rate_mutex?  It only checks
jockey3_is_disconnected() and takes urb_stream->lock, so this comment
contradicts the implementation right above it.

[ ... ]

> @@ -1621,16 +1756,131 @@ static void jockey3_pcm_set_n(struct jockey3_chi=
p *chip, struct snd_pcm_substrea

[ ... ]

> +static int jockey3_pcm_change_rate(struct jockey3_chip *chip,
> +				   struct snd_pcm_substream *substream,
> +				   unsigned int rate)
> +{
> +	int ret;
> +
> +	/* Held across the whole stop/set-rate/start sequence; see DOC: Locking=
 */
> +	guard(mutex)(&chip->rate_mutex);
> +
> +	if (jockey3_is_disconnected(chip))
> +		return -ENODEV;
> +
> +	/*
> +	 * Drop this direction's own claim on the rate before counting:
> +	 * an application is free to hw_free and run hw_params again at
> +	 * a different rate, and its previous commitment must not be
> +	 * what blocks it. Cleared inside rate_mutex, so the other
> +	 * direction cannot observe the gap and reprogram the hardware.
> +	 */
> +	jockey3_set_rate_committed(chip, substream->stream, false);
> +
> +	if (chip->current_rate =3D=3D rate) {
> +		dev_dbg(&chip->intf0->dev, "Rate already set to %u, skipping change\n",
> +			rate);
> +		jockey3_set_rate_committed(chip, substream->stream, true);
> +		return 0;
> +	}
> +
> +	/*
> +	 * The other direction already holds the rate. The ALSA core
> +	 * should have enforced the constraint from jockey3_pcm_open(),
> +	 * so this is a backstop -- but it is also the only check that
> +	 * covers a stream which opened while the device was idle and
> +	 * only now asks for a rate the other direction has since fixed.
> +	 */
> +	if (jockey3_rate_committed_streams(chip) > 0) {
> +		dev_dbg(&chip->intf0->dev,
> +			"Cannot change rate to %u while the other stream holds %u\n",
> +			rate, chip->current_rate);
> +		return -EBUSY;
> +	}

[Severity: Medium]
Can clearing rate_committed before checking for a peer conflict break the
rate interlock for mmapped OSS streams?

Under CONFIG_SND_PCM_OSS, snd_pcm_hw_params() permits re-running hw_params
while substream->mmap_count > 0, and on error it skips resetting the state
to SNDRV_PCM_STATE_OPEN and skips ops->hw_free(), leaving the stream
configured at its old rate.  If such a stream requests a new rate while the
other direction holds the old one, this clears its rate_committed and
returns -EBUSY; once the other direction closes, a new peer can reprogram
the hardware rate and stop the URBs underneath the still-configured stream.

Similarly, if jockey3_start_urbs() fails later while mmap_count > 0,
chip->current_rate is left at the new rate while ALSA retains the old
runtime->rate.  Checking the opposite direction's rate_committed directly
instead of clearing this direction's claim up front avoids dropping the
commitment on failure.

> +	jockey3_stop_urbs(chip);
> +
> +	ret =3D jockey3_set_rate(chip, rate, false);
> +	if (ret !=3D 0) {
> +		if (jockey3_err_device_gone(ret))
> +			dev_dbg(&chip->intf0->dev,
> +				"Rate change to %u abandoned; device is gone (%d)\n",
> +				rate, ret);
> +		else
> +			dev_err(&chip->intf0->dev,
> +				"Rate change to %u failed: %d\n", rate, ret);
> +		/*
> +		 * Best effort, at whatever rate the device is left at;
> +		 * jockey3_start_urbs() logs what it could not submit.
> +		 */
> +		jockey3_start_urbs(chip);
> +		return ret;
> +	}

[Severity: Medium]
Can a failure in jockey3_set_rate() or jockey3_start_urbs() leave
chip->current_rate out of sync with the hardware so later hw_params() calls
skip recovery?

jockey3_set_rate() calls ploytec_initialize_device() with bounce_alt0=3Dtru=
e,
which switches interfaces to alt 0 (disabling endpoints on error inside
usb_set_interface()) before selecting alt 1, programming the new rate, and
calling ploytec_start_streaming().  If any intermediate step fails,
chip->current_rate still holds the old rate, and jockey3_start_urbs() is
called unconditionally with its return value ignored; a later hw_params()
for the old rate then hits chip->current_rate =3D=3D rate and returns 0 wit=
hout
re-selecting alt 1, reprogramming the rate, or restarting failed URBs.

The same bypass happens if jockey3_start_urbs() fails at the end of this
function, since chip->current_rate is already updated to the new rate
before the URBs are submitted.  Invalidating chip->current_rate (e.g.
setting it to 0) when either step fails would force the next hw_params() to
reinitialize the device and rings.

> +	jockey3_set_current_rate(chip, rate);
> +	jockey3_set_rate_committed(chip, substream->stream, true);
> +
> +	return jockey3_start_urbs(chip);
> +}

[Severity: Low]
Can chip->current_rate record a rate the hardware did not accept?

ploytec_set_rate() reads the rate back via ploytec_get_rate() and logs a
warning on mismatch, but still returns 0.  Caching the requested rate here
then leaves chip->current_rate pointing at the unaccepted rate,
constraining the peer direction to it and causing later hw_params() calls
for that rate to skip reprogramming.

>  static int jockey3_pcm_hw_params(struct snd_pcm_substream *substream,
>  				 struct snd_pcm_hw_params *hw_params)
>  {
>  	struct jockey3_chip *chip =3D snd_pcm_substream_chip(substream);
> +	unsigned int rate =3D params_rate(hw_params);
> +
> +	dev_dbg(&chip->intf0->dev, "PCM hw_params rate %u, rate_committed_strea=
ms %d\n",
> +		rate, jockey3_rate_committed_streams(chip));
> =20
>  	if (jockey3_is_disconnected(chip))
>  		return -ENODEV;
> =20
> +	/* Independent of rate and of whether it changes; see jockey3_pcm_set_n=
() */
>  	jockey3_pcm_set_n(chip, substream, hw_params);

[Severity: Low]
Should jockey3_pcm_set_n() wait until jockey3_pcm_change_rate() validates
the rate under rate_mutex?

Updating n_shift and n_pkts here mutates the live URB coalescing state
before jockey3_pcm_change_rate() can reject the call with -EBUSY or fail
jockey3_set_rate(), and can race with a concurrent jockey3_start_urbs() on
the other direction.  Because jockey3_pcm_hw_free() does not reset N to
default_n (only jockey3_pcm_close() does), a rejected hw_params() or an
explicit hw_free() leaves the idle ring running at a small period-tuned N
until the fd is closed.

> +	/*
> +	 * Programming a rate calls usb_set_interface(), which the USB core
> +	 * serializes against usb_disconnect() with the device lock and nothing
> +	 * else; both reach remove_intf_ep_devs(), whose only guard is the
> +	 * unlocked bitfield intf->ep_devs_created.
> +	 *
> +	 * The lock cannot move down into ploytec_initialize_device(): that also
> +	 * runs from callbacks the USB core makes with the lock already held,
> +	 * and it is not recursive. It goes outside rate_mutex, which is the
> +	 * order those callbacks take the two in.
> +	 */
> +	guard(device)(&chip->dev->dev);
> +
> +	return jockey3_pcm_change_rate(chip, substream, rate);
> +}

[Severity: High]
Can acquiring the USB device lock here deadlock against USB disconnect or
sysfs unbind?

snd_pcm_hw_params() holds runtime->buffer_mutex across ops->hw_params(),
which closes a four-lock cycle with jockey3_disconnect():

CPU0              CPU1              CPU2              CPU3
----              ----              ----              ----
lock(&dev->mutex)
                  lock(&open_mutex)
                                    down_read(
                                     &link_rwsem)
                                                      lock(&buffer_mutex)
lock(&open_mutex)
                  down_write(
                   &link_rwsem)
                                    lock(&buffer_mutex)
                                                      lock(&dev->mutex)

 *** DEADLOCK ***

CPU0: usb_disconnect() -> jockey3_disconnect() ->
      snd_card_free_when_closed() -> snd_pcm_dev_disconnect()
CPU1: snd_pcm_release() -> snd_pcm_release_substream() -> snd_pcm_unlink()
CPU2: snd_pcm_prepare() -> snd_pcm_action_nonatomic() ->
      snd_pcm_buffer_access_lock()
CPU3: snd_pcm_hw_params() -> jockey3_pcm_hw_params()

Lockdep does not catch this because dev->mutex uses
lockdep_set_novalidate_class().  When triggered, it wedges USB disconnect
and global ALSA locks (register_mutex and snd_pcm_link_rwsem), blocking PCM
operations across all sound cards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182100.4124=
14-1-fvdpol@gmail.com?part=3D9
