Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838662;
	b=FRxtnMw1KDunVwGNB9VCZUKu4dXkCYzn04fyVWA+/cYlPwb63f5DIiGJAqGxRZDhKJvk
	 fR+VSL7J3LUsw9UqkKLI524w+Up2mOuy+nbh6xyXJIUSg/lxgv4BtpCM1R8Nn1rBnRsUS
	 g2uHgU7FG4LOt4XjBlE5+ooYxyL/WT+XkkWWNppQC4gqmpzBY4zNtAdXtx2Zumg3cZHGn
	 eRXDjGNACxQBfT6BK+COGEuAnIBmLpEj+lhhajWCD39ymOkk9TXOqxl0tkyokpx2bAXkw
	 /0R1DkuukF3rAf4qJsSu6B0sx3zToo2wWDJm+N/W4j4Y6ti2mLQ6YKl44WW72KAJ4ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838662;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9zRRlh3BEhzNGqMSPfKez3s2aR5XvReZcYQcP6Kd29s=;
	b=PLHvtP1/Bz6at4JhcYlA0bKP3ohvTAn7DZpDd1rH2efA+KzuATRwMYt1Cc/O2tqrqIqC
	 zOpZ+Dz2njqxm9L/2WJUIwsBZBxVzuB65GNpQvjp68/C9597RxMZ1XMV4XSMZAnNfX6Sr
	 YS4ySZnOAYCWt2JWckQhv5yunXT55QJp+pLa5puElYHBA8b+XSclj9Y37Z1xDAdYbN2q6
	 PVCe9qxAg14MkLYYztNHANVl2OBnltQWv9IGiOHNWSaCrTV6CajgRODwsskuE/bHo70P4
	 vGWcw0+VsE+q+FlRlceHq50qZENOmRr7+u8iZNIiiFrbMWlNOilOmT9QZQRU9PZ46YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpD4CTUO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F99A606A31A;
	Wed,  9 Dec 2026 17:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpD4CTUO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B81891F0092B;
	Wed,  9 Dec 2026 17:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838661;
	bh=9zRRlh3BEhzNGqMSPfKez3s2aR5XvReZcYQcP6Kd29s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VpD4CTUOdR2gIHMQXV2lKXZ83KrFNAw+tJJd/JxSrqUtE0TKBke2isTThdJnjsnlQ
	 hL+h3bfzQIrai5kpicp/TFM8f4334ldHh3AaPn0uTkX2JCbhuTTtx0FHCvzhtGAEYx
	 sw6vgFuAyW8XgNMfXzDM29m6DZoryY6STd6hRukpBqB5HS5OCQkN+wJpOPlGq4Ij7R
	 heK2LC/sg2D/Yry9jcZ40ZkJC+1Z5px3mMIvUHxkBu+aTdF/ujcfugujLcDUBQDKBA
	 EAgesgz6nxaWLS/Lqae+wvBnuYBRpeE7fG7YHrfUJjttyZUQKsMKiMXN1LXf2P/jtc
	 c4PO6LlY4wC9Q==
Message-ID: <sashiko-outbox-259316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/8] ALSA: usb: add RME Babyface Pro driver core
 (probe, PCM stream)
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <ismail@ismailbahloul.com>, linux-sound@vger.kernel.org
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209172901.61994-2-ismail@ismailbahloul.com>
References: <20261209172901.61994-1-ismail@ismailbahloul.com>
 <20261209172901.61994-2-ismail@ismailbahloul.com>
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
Date: Wed, 09 Dec 2026 17:51:01 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] ALSA: usb: babyfacepro: TOCTOU race on URB resubmit during
  stream kill
- [Medium] ALSA: usb: babyfacepro: 32-bit hw_ptr wraparound jumps ring
  pointer
- [Medium] ALSA: usb: missing release/acquire ordering in
  babyface_pcm_trigger()
- [Low] ALSA: usb: babyfacepro: data race on chip->shutdown in
  babyface_disconnect()
- [Low] ALSA: usb: babyfacepro: babyfacepro.h pitch range contradicts
  bf_pitch_write()
- [Low] ALSA: usb: babyfacepro: missing include guard in babyfacepro.h
- [Low] ALSA: babyfacepro: commit message contradicts bf_split_period()
  URB queuing
- [Low] ALSA: babyfacepro: missing altsetting 0 restore on
  babyface_probe() error
--

commit cf258ff0309ae18016cce25b5fc5bd89fc868c45
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

ALSA: usb: add RME Babyface Pro driver core (probe, PCM stream)

This commit adds the core standalone USB audio driver for the RME Babyface
Pro and Babyface Pro FS in proprietary mode, implementing device probing,
cold initialization, and full-duplex interrupt-URB PCM streaming.

> The size of the URBs follows the period the application asks for, so
> the latency follows its buffer instead of a fixed queue: hw_params
> splits the period into the fewest URBs of at most frames_per_urb frames
> (256 by default), each a whole number of the device's IN packets and
> not below urb_frames_min (32), and keeps two periods in flight, at most
> nurbs (8).  The three are load-time limits.

[Severity: Low]
Is this description accurate for the default urb_split =3D=3D 0 mode?

When period is 128..256 and (period / 2) * 750 >=3D r->rate (such as 128-
or 256-frame periods at 48 kHz), bf_split_period() returns true, so
bf_urb_frames() halves the URB size and babyface_pcm_hw_params()
decrements the count to keep 3 URBs (1.5 periods) in flight instead of
two periods.  The inline comments in bf_urb_frames(),
babyface_pcm_hw_params(), and babyfacepro.h repeat the same two-periods
description.

> diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/=
babyfacepro.c
> new file mode 100644
> index 0000000000000..8b7ca9e9e5d08
> --- /dev/null
> +++ b/sound/usb/babyfacepro/babyfacepro.c

[ ... ]

> +resubmit:
> +	/* The session is being stopped: babyface_stream_kill() clears
> +	 * ->streaming before it kills the URBs.  A resubmit now would only
> +	 * fail against the kill and be counted as a stream error.
> +	 */
> +	if (!READ_ONCE(chip->streaming))
> +		return;
> +	ret =3D usb_submit_urb(urb, GFP_ATOMIC);
> +	if (ret < 0) {
> +		dev_err_ratelimited(&chip->dev->dev,
> +				    "IN resubmit failed: %d\n", ret);
> +		babyface_urb_resubmit_failed(chip);
> +	}
> +}

[Severity: Medium]
Can a URB completion racing with babyface_stream_kill() still hit -EPERM
and trigger a spurious hardware error?

CPU0 (process)                    CPU1 (<softirq>)
                                  babyface_complete_in()
                                    READ_ONCE(chip->streaming) -> true
babyface_stream_kill()
  WRITE_ONCE(chip->streaming, false)
  usb_kill_urb(urb)
    urb->reject++
    wait for use_count =3D=3D 0
                                    usb_submit_urb(urb, GFP_ATOMIC) -> -EPE=
RM
                                    dev_err_ratelimited(...)
                                    babyface_urb_resubmit_failed(chip)
                                      atomic_set(&chip->urb_err, 3)
                                      schedule_work(&chip->stream_work)

Because babyface_stream_kill() does not clear chip->urb_err after the
usb_kill_urb() loop, babyface_stream_work() later runs on normal teardown
or rate reconfiguration, logs a false stream error, and stops both
substreams with SNDRV_PCM_STATE_XRUN.  babyface_complete_out() has the
same window.

Ignoring -EPERM when !READ_ONCE(chip->streaming) in both completion
handlers and resetting chip->urb_err after the kill loop would close this
race.

[ ... ]

> +static int babyface_pcm_trigger(struct snd_pcm_substream *subs, int cmd)
> +{
> +	struct snd_usb_babyface *chip =3D snd_pcm_substream_chip(subs);
> +
> +	switch (cmd) {
> +	/* The session runs from prepare to hw_free; START and STOP only
> +	 * decide whether the URB handlers move this substream's audio.
> +	 */
> +	case SNDRV_PCM_TRIGGER_START:
> +		/* A URB error may have stopped the session since prepare. */
> +		if (!READ_ONCE(chip->streaming))
> +			return -EPIPE;
> +		/* The other direction may have changed the rate or the
> +		 * URB geometry since this substream was prepared, and
> +		 * START bypasses prepare()'s check.  Starting with a
> +		 * runtime that no longer matches the session would make
> +		 * an URB completion wrap the ring.
> +		 */
> +		if (subs->runtime->rate !=3D chip->rate ||
> +		    subs->runtime->period_size < bf_session_period(chip))
> +			return -EPIPE;
> +		scoped_guard(spinlock_irqsave, &chip->lock) {

[Severity: Medium]
Can an already-prepared substream observe chip->streaming =3D=3D true with
stale rate or URB geometry on weakly ordered architectures?

CPU0 (dir A)                      CPU1 (dir B, already prepared)
babyface_pcm_hw_params()
  mutex_lock(&chip->mutex)
  chip->rate =3D new_rate
  chip->urb_frames =3D new_urb
  mutex_unlock(&chip->mutex)
babyface_pcm_prepare()
  babyface_stream_start()
    WRITE_ONCE(chip->streaming, true)
                                  babyface_pcm_trigger(...)
                                    READ_ONCE(chip->streaming) -> true
                                    read chip->rate / bf_session_period()
                                      <-- sees stale geometry, starts

babyface_pcm_hw_params() updates chip->rate, chip->urb_frames, and
chip->urbs_active under chip->mutex only, and babyface_pcm_stop_both()
does not stop a substream in SNDRV_PCM_STATE_PREPARED.
babyface_stream_start() then publishes chip->streaming with a relaxed
WRITE_ONCE(), while babyface_pcm_trigger() reads chip->streaming with
READ_ONCE() and calls bf_session_period() without chip->mutex, chip->lock,
or acquire ordering.  A substream that slips past this check starts
running against an incompatible session, wrapping its ring buffer within a
single URB and corrupting audio.

Updating the session geometry and chip->streaming under chip->lock (and
checking them inside the chip->lock section already taken here), or
pairing smp_store_release()/smp_load_acquire() on chip->streaming with
WRITE_ONCE()/READ_ONCE() on the geometry fields, would order these
accesses.

[ ... ]

> +	/* alt 1 =3D the default 48-kHz bandwidth class. */
> +	err =3D usb_set_interface(dev, BF_IFACE, BF_ALT_1);
> +	if (err < 0) {
> +		dev_err(&intf->dev, "usb_set_interface failed: %d\n", err);
> +		goto error;
> +	}

[ ... ]

> +error:
> +	usb_set_intfdata(intf, NULL);
> +	snd_card_free(chip->card);
> +	return err;
> +}

[Severity: Low]
Does the error path in babyface_probe() leave interface 5 in altsetting 1
if bf_cold_init(), URB allocation, or card registration fails?

Unlike usb_unbind_interface(), usb_probe_interface() does not reset the
interface back to altsetting 0 when driver->probe() returns an error, so
the periodic interrupt bandwidth reserved by usb_set_interface(dev,
BF_IFACE, BF_ALT_1) stays allocated on the host controller until the
device is unplugged or reset.  Calling usb_set_interface(dev, BF_IFACE, 0)
on probe failure after BF_ALT_1 is selected would release it.

[ ... ]

> +	usb_set_intfdata(intf, NULL);
> +	if (chip->shutdown)
> +		return;
> +
> +	chip->shutdown =3D true;
> +	/* Kill the session before cancelling the work: the URB handlers
> +	 * queue it, and an unplug is exactly when they see errors.  Taking
> +	 * the mutex also waits out a prepare that was already past its
> +	 * ->shutdown check.
> +	 */
> +	scoped_guard(mutex, &chip->mutex) {
> +		if (chip->streaming)
> +			babyface_stream_kill(chip);
> +	}

[Severity: Low]
Is there a data race on chip->shutdown here?

babyface_disconnect() reads and sets chip->shutdown outside chip->mutex,
while babyface_pcm_hw_params(), babyface_pcm_prepare(), and
babyface_stream_work() perform plain reads of chip->shutdown under
chip->mutex.  Moving the check and assignment inside the immediately
following scoped_guard(mutex, &chip->mutex) block would serialize all
accesses to chip->shutdown.

> diff --git a/sound/usb/babyfacepro/babyfacepro.h b/sound/usb/babyfacepro/=
babyfacepro.h
> new file mode 100644
> index 0000000000000..55a8a4dda49f9
> --- /dev/null
> +++ b/sound/usb/babyfacepro/babyfacepro.h

[ ... ]

> +#include <linux/module.h>
> +#include <linux/mutex.h>

[Severity: Low]
Should babyfacepro.h have an #ifndef/#define/#endif include guard?  Since
it defines struct snd_usb_babyface and struct bf_rate for a multi-file
driver, including it twice in a translation unit would cause redefinition
errors.

[ ... ]

> +	int pitch;			/* varispeed in 0.1% (-500..+500) */

[Severity: Low]
Does this comment contradict bf_pitch_write(), which documents -50..50 in
0.1% steps?

In bf_pitch_write(), each bank value is packed into a 24-bit register
word, so values at or below -238 (including -500) overflow 24 bits and
get truncated.

[ ... ]

> +	unsigned long hw_ptr[2];
> +	unsigned long prev_period[2];

[Severity: Medium]
Can 32-bit wraparound of hw_ptr[] jump the ring-buffer position on 32-bit
platforms?

babyface_capture_copy() and babyface_playback_copy() increment hw_ptr[]
monotonically without wrapping and compute the ring offset via
hw_ptr[stream] % buf_frames and period crossings via hw_ptr[stream] /
rt->period_size, and babyface_pcm_pointer() uses the same modulo.  On
32-bit kernels (SND_USB_BABYFACE_PRO has no 64BIT dependency), unsigned
long overflows after 2^32 frames (~6.2 hours at 192 kHz), causing a
discontinuous jump in the hardware pointer, missed or spurious period
events, and audio glitches whenever buffer_size or period_size does not
divide 2^32.

Wrapping hw_ptr[] modulo rt->buffer_size and tracking period progress
separately (or using u64 with div_u64_rem()) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209172901.6199=
4-1-ismail@ismailbahloul.com?part=3D1
