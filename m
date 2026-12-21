Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868162;
	b=MUsE+m5HnvP2P3CGCZ3tLr6HqDtGE4BxpXzaPC8eqzQVuUUyonOCSSoKD2qULDbRQAs9
	 rAcTO+WiI5gObO5Y8tJzLBH5R0a/cvlIvD1XzPwo930uOaIxhaZ1uYMTrMSzdEZwxcB/Z
	 hzB1ByC/fZhJVR/NMdNfgwa+YY+FNZwoDEc7oNUiZ8f3COsXv4qwklN2Ah15j6E6MiZ4o
	 AETSspoASWK2CFcdRhZlBW83qu2KW7JtlZ5Y+qtg6S6Oh4U7GJLuDYhGsHTs4aiInLVzb
	 5MF85DBskbBIw1y2IGt78IuVvcXBnAOk1Tr7oZzGmqAWdyfTk4ouhySgtgNkzp0RGyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+L2JllbXjQjEeL7TfMVkjTymZtISVySeirYS1gfQF/M=;
	b=lVl2Y1UYAPDZYAdENVJtGeqkFyEm5X8YLam6YAlJDMYko/pVgj3/233kNRHGG+KtTpQv
	 lM5/xVxbiPX7SfARxdm6U3wgJWUMrZcy0Np6H686/dygitSAYRnQnnMQZY5oqbEGER5pG
	 yuWD//inen1nE4mORpXr43Bq5E+b6BAnKZ1uWOfGShtuaKdduqTDQ/kpplXgwxpqpjIBY
	 OJILochJvAuVmQCyrB9q7xezSI+4+C+f/97HcdWnTUVDLqB23l5QrvJNYAV41pDLWrLKI
	 mcudlwezjCpDyAE5aUYn1y8ntMy8ghxjhNxJoTqtVGPF7s/wa3yAU5z0/OMfklXY2RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8oMMzn1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A839606A31A;
	Mon, 21 Dec 2026 15:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8oMMzn1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C451E1F000D9;
	Mon, 21 Dec 2026 15:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797868161;
	bh=+L2JllbXjQjEeL7TfMVkjTymZtISVySeirYS1gfQF/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R8oMMzn1PcqPsLf6qEz3DjO8pe6FuVJV2bjyosi0XfmPyqQWea2lnXaOekSHXw3SG
	 vNipV6G6e1mwUkcX4k/b9nq84hcJShQ26eVSz+ivJwDVW40EOP+0EVegDDkyzYa59i
	 tnZ7REXaYGsHsNGDTBOp/vvN4EInuuKBA7JkjCWPVRe2rPT+7IeHW8V3Cl7uzI3wnJ
	 eOcqlaSfjWRMt36fDpUtB5BbCL6OZuSq8RDj4/NmmjzOmNUSrrqimWxY+rE9ubvA30
	 25TXSHRwKX01syOUvgK7XaJStsCkgTPvgoNvdKCMLAdjMNjcSevIHvwhqVQze30a2q
	 w1g5VXamoX9FA==
Message-ID: <sashiko-outbox-281895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/8] ALSA: usb: add RME Babyface Pro driver core
 (probe, PCM stream)
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <ismail@ismailbahloul.com>, linux-sound@vger.kernel.org
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221153136.355620-2-ismail@ismailbahloul.com>
References: <20261221153136.355620-1-ismail@ismailbahloul.com>
 <20261221153136.355620-2-ismail@ismailbahloul.com>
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
Date: Mon, 21 Dec 2026 15:49:21 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ALSA: babyfacepro: babyface_pcm_hw omits SNDRV_PCM_INFO_BATCH
- [Medium] ALSA: babyfacepro: missing ordering/lock in
  babyface_pcm_trigger()
- [Medium] ALSA: babyfacepro: chip->lock held across URB copy loops in
  IRQ context
- [Medium] ALSA: babyfacepro: failed usb_set_interface() leaves
  endpoints disabled
- [Medium] ALSA: usb: babyfacepro: 32-bit hw_ptr wraparound jumps ring
  pointer
- [Low] ALSA: babyfacepro: babyface_pcm_hw omits
  SNDRV_PCM_INFO_JOINT_DUPLEX
- [Low] ALSA: babyfacepro: bf_split_period() double-splits when
  frames_per_urb < period
--

commit 83c01700ffe1310b37aa0c1060f074a83482875a
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

ALSA: usb: add RME Babyface Pro driver core (probe, PCM stream)

This commit adds the core standalone USB audio driver for the RME Babyface
Pro and Babyface Pro FS in proprietary mode, implementing device probing,
cold initialization, and full-duplex interrupt-URB PCM streaming.

> diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/=
babyfacepro.c
> new file mode 100644
> index 0000000000000..a204c5e1a12ce
> --- /dev/null
> +++ b/sound/usb/babyfacepro/babyfacepro.c
> @@ -0,0 +1,1702 @@

[ ... ]

> +static bool babyface_capture_copy(struct snd_usb_babyface *chip,
> +				  struct snd_pcm_substream *subs,
> +				  const u8 *data, unsigned int frames)
> +{
> +	struct snd_pcm_runtime *rt =3D subs->runtime;
> +	unsigned int buf_frames =3D rt->buffer_size;
> +	unsigned int words =3D chip->frame_bytes / 4;
> +	unsigned int chans =3D rt->channels;
> +	unsigned int copy =3D min(chans, words) * 4;
> +	unsigned int pos, f;
> +	unsigned long new_period;
> +	bool crossed =3D false;
> +	u8 *dst;
> +
> +	guard(spinlock)(&chip->lock);
> +	pos =3D chip->hw_ptr[SNDRV_PCM_STREAM_CAPTURE] % buf_frames;
> +	for (f =3D 0; f < frames; f++) {
> +		dst =3D rt->dma_area + frames_to_bytes(rt, pos);

[ ... ]

> +		memcpy(dst, data + f * chip->frame_bytes, copy);
> +		if (chans > words)
> +			memset(dst + copy, 0, (chans - words) * 4);
> +		pos++;
> +		if (pos >=3D buf_frames)
> +			pos =3D 0;
> +	}
> +	chip->hw_ptr[SNDRV_PCM_STREAM_CAPTURE] +=3D frames;

[Severity: Medium]
Does babyface_capture_copy() need to hold the device-wide chip->lock
across the entire per-frame memcpy/memset loop?

babyface_capture_urb() already holds pcm_stream_lock_irqsave(subs), and
babyface_playback_copy() does the same for playback.  Holding chip->lock
with IRQs disabled across copies of up to 1024 frames serializes IN and
OUT completions, delays chip->in_done timestamping in
babyface_complete_in(), and stalls opposite-direction
babyface_pcm_pointer() queries.  Taking chip->lock only around the
pointer read and update avoids holding it across the copy loop.

Also, babyface_complete_in() and babyface_complete_out() drop
pcm_stream_lock_irqsave(subs) on return from babyface_capture_urb() and
babyface_playback_urb() only to immediately re-acquire it in
snd_pcm_period_elapsed(), whereas
snd_pcm_period_elapsed_under_stream_lock() could be called while the
stream lock is already held.

[ ... ]

> +static const struct snd_pcm_hardware babyface_pcm_hw =3D {
> +	/* The URB handlers copy to and from the vmalloc'ed ring the core
> +	 * allocates (rt->dma_area) at the hardware pointer, never through
> +	 * the application, so the ring can be mapped by the application as
> +	 * well - which JACK and other mmap-only clients need.
> +	 */
> +	.info =3D SNDRV_PCM_INFO_MMAP |
> +		SNDRV_PCM_INFO_MMAP_VALID |
> +		SNDRV_PCM_INFO_INTERLEAVED |
> +		SNDRV_PCM_INFO_BLOCK_TRANSFER,

[Severity: Medium]
Should babyface_pcm_hw.info include SNDRV_PCM_INFO_BATCH?

Because babyface_playback_copy() and babyface_capture_copy()
double-buffer whole URBs between rt->dma_area and separate coherent USB
buffers and advance hw_ptr in discrete urb_frames steps, omitting
SNDRV_PCM_INFO_BATCH leads sound servers such as PipeWire and PulseAudio
to treat the stream as smoothly advancing direct DMA, risking
timer-scheduling underruns and ineffective sub-URB rewinds.

[Severity: Low]
Should babyface_pcm_hw.info also set SNDRV_PCM_INFO_JOINT_DUPLEX?

Playback and capture share a single hardware clock, USB session, and URB
geometry, with babyface_pcm_hw_params() rejecting mismatched rates from
another process with -EBUSY and stopping the opposite direction with an
xrun on reconfiguration.  Setting SNDRV_PCM_INFO_JOINT_DUPLEX reports
this coupling to userspace via snd_pcm_hw_params_is_joint_duplex().

[ ... ]

> +static bool bf_split_period(const struct bf_rate *r, unsigned int period)
> +{
> +	return period >=3D 128 && period <=3D 256 &&
> +	       (period / 2) * 750 >=3D r->rate;
> +}

[ ... ]

> +static unsigned int bf_urb_frames(struct snd_usb_babyface *chip,
> +				  const struct bf_rate *r,
> +				  unsigned int period)
> +{
> +	unsigned int pkt =3D r->min_fpu;
> +	unsigned int hi =3D rounddown(chip->frames_per_urb, pkt);
> +	unsigned int lo =3D roundup(max(chip->urb_frames_min, pkt), pkt);
> +	unsigned int urb;
> +
> +	if (!hi || lo > hi || period < pkt)
> +		return 0;
> +	urb =3D rounddown(period / DIV_ROUND_UP(period, hi), pkt);
> +	if (bf_split_period(r, period))
> +		urb =3D rounddown(urb / 2, pkt);
> +	urb =3D clamp(urb, lo, hi);
> +	return urb <=3D period ? urb : 0;
> +}

[Severity: Low]
Can bf_split_period() split a period a second time when frames_per_urb is
configured smaller than the period?

With frames_per_urb=3D64 and a 256-frame period at 48 kHz, DIV_ROUND_UP()
already splits the period into 64-frame URBs, and bf_split_period() then
halves urb again to 32 frames.  That doubles the URB interrupt rate and
causes babyface_pcm_hw_params() to clamp urbs_active to chip->nurbs (8),
leaving only one period in flight instead of two.  Gating
bf_split_period() on period <=3D hi avoids double-splitting.

[ ... ]

> +		if (chip->streaming) {
> +			babyface_stream_kill(chip);
> +			babyface_pcm_stop_both(chip, SNDRV_PCM_STATE_XRUN);
> +		}
> +		ret =3D usb_set_interface(chip->dev, BF_IFACE, r->alt);
> +		if (ret < 0)
> +			return ret;
> +		chip->rate =3D r->rate;
> +		new_rate =3D true;
> +		chip->alt =3D r->alt;
> +		chip->frame_bytes =3D r->frame_bytes;

[Severity: Medium]
Does a failed usb_set_interface() leave the previous altsetting's
endpoints disabled while chip->rate and chip->alt still hold the old
values?

usb_set_interface() calls usb_disable_interface() before allocating
bandwidth or sending USB_REQ_SET_INTERFACE, clearing ep->enabled on the
old altsetting without re-enabling it on error:

drivers/usb/core/message.c:usb_set_interface() {
    ...
	usb_disable_interface(dev, iface, false);
    ...
	ret =3D usb_hcd_alloc_bandwidth(dev, NULL, iface->cur_altsetting, alt);
	if (ret < 0) {
		dev_info(&dev->dev, "Not enough bandwidth for altsetting %d\n",
				alternate);
		usb_enable_lpm(dev);
		mutex_unlock(hcd->bandwidth_mutex);
		return ret;
	}
    ...
}

If switching from alt 1 to alt 2/3 fails with -ENOSPC and the application
falls back to the old rate, babyface_pcm_hw_params() sees
r->rate =3D=3D chip->rate and skips usb_set_interface().
babyface_stream_start() then fails every usb_submit_urb() with -ENOENT
because ep->enabled is 0.  Invalidating chip->alt on error (or restoring
the old altsetting) ensures the next setup re-enables the interface.

[ ... ]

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
> +			chip->hw_ptr[subs->stream] =3D 0;
> +			chip->prev_period[subs->stream] =3D 0;
> +		}
> +		return 0;

[Severity: Medium]
Can babyface_pcm_trigger() observe chip->streaming =3D=3D true together with
stale chip->rate or URB geometry and start an incompatible substream?

babyface_pcm_hw_params() updates chip->rate, chip->urb_frames, and
chip->urbs_active with plain stores under chip->mutex, and
babyface_stream_start() publishes chip->streaming =3D true outside
chip->lock using a relaxed WRITE_ONCE().  Meanwhile,
babyface_pcm_trigger() runs without chip->mutex and reads chip->rate and
bf_session_period(chip) before acquiring chip->lock:

CPU0                              CPU1
babyface_pcm_hw_params()
  chip->rate =3D new_rate
  chip->urb_frames =3D new_urb
babyface_stream_start()
  WRITE_ONCE(chip->streaming, true)
                                  babyface_pcm_trigger(START)
                                    READ_ONCE(chip->streaming) -> true
                                    chip->rate / bf_session_period()
                                      <-- sees stale rate/geometry
                                    return 0 (starts stream)

On weakly ordered architectures, a control dependency from
READ_ONCE(chip->streaming) does not order subsequent loads, and the
compiler may also hoist the plain reads ahead of READ_ONCE().  An
already-prepared opposite substream in the same process can then start
against a larger URB size or different rate, causing ring-buffer wrapping
and corrupted audio.

Updating the geometry fields and chip->streaming under chip->lock and
performing the streaming and geometry checks inside the chip->lock
section already taken in babyface_pcm_trigger() closes this race.

> diff --git a/sound/usb/babyfacepro/babyfacepro.h b/sound/usb/babyfacepro/=
babyfacepro.h
> new file mode 100644
> index 0000000000000..b86a65d975e4b
> --- /dev/null
> +++ b/sound/usb/babyfacepro/babyfacepro.h
> @@ -0,0 +1,196 @@

[ ... ]

> +	struct snd_pcm_substream __rcu *subs[2];
> +	unsigned long hw_ptr[2];
> +	unsigned long prev_period[2];

[Severity: Medium]
Can chip->hw_ptr[] wrap around on 32-bit kernels and jump the PCM ring
pointer discontinuously?

babyface_capture_copy() and babyface_playback_copy() accumulate frames
monotonically into chip->hw_ptr[] and compute both the ring offset
(hw_ptr % buf_frames) and period crossings (hw_ptr / rt->period_size)
from it.  On 32-bit platforms, unsigned long wraps after 2^32 frames
(about 6.2 hours at 192 kHz).

Because buffer_size and period_size are not restricted to powers of two
(for example, 960-frame buffers with 480-frame periods), wraparound
causes babyface_pcm_pointer() and the copy offset to jump backwards,
re-reading or overwriting audio and triggering a spurious xrun.  Wrapping
hw_ptr modulo rt->buffer_size and tracking period progress modulo
rt->period_size avoids the overflow on all architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221153136.3556=
20-1-ismail@ismailbahloul.com?part=3D1
