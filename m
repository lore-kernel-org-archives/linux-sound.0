Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647294;
	b=pY+mYKgl4OP1b+n+ANByTbiB0RvH6J7YeP8E+Z5AJh9Mv9ykIK+DoY9w2eb0SnOZ4fc0
	 nr+lZTSTd+OT4YmAkJmznTdPemzS/qsgJ9yVz4Ewux+NLvHon/NrWoSFrGnoHUj/tS7LV
	 PtyxkSS81yodNCTJ0fv1lgNIx3KmlgWCjeMsw1DXSxSAaHzOXZK8LwM1gg5MfzAhfdysR
	 1lwmPAfZWxpg/mZvidE2lfNzKxAJmueEaiaiqpD569HurlmKh4lLiFgG2x6C7tyVpo8vf
	 3hMa83BzReIbvFcJsjFLKT3LgDYgW1mOAcDhmqfKP+/+sSkoQlIMU/Bo4LiHmoobgww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647294;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=GQm4s4ToWmPO4CQuAfMcq0GK23dU+YnRYYoLQ56G3O0=;
	b=M3JCJ37lw8fRbLbHfU6i4spybK6VdlwzvAUA4YrxPU+TjWC7JpTOL1GVW1GNepJIY/uC
	 L/H/5nom4RWKJniYV86E9VfvvGX4o3jFcmtp8AsW3KX1fhOI720Txh92ljtNQF/KrP4mv
	 b/YufdnhKYhCYl2svNP9jQb52oJa510WTm+cW2Pyp3O45v8jfXqU35f+JfgC56kLTTguF
	 gwEfSiEXjFMQvgRrt498TmYpF/o7id3Fz1vZkH2Ox4NZah0mgMmfXWpEIYugCaH46dVHQ
	 qgJcKrOs01Lc5TOQ8rFV6romAiL+E7rCl1PE3j1wgGWz5FiVIJkZ54Jo33rR+jdx44w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXy+PYoI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5261D606A324
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXy+PYoI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67011F00936;
	Mon,  7 Dec 2026 12:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647294;
	bh=GQm4s4ToWmPO4CQuAfMcq0GK23dU+YnRYYoLQ56G3O0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IXy+PYoItgthVyvY/heSiBdeFop/6AyN3xYxapea2kbT9r14WnxRvMRJI1kmCmrrQ
	 YQsFoMhHSRHs5MIogbkvcE7ftBkbEucnRmstlCMlK+t6pDSuySIWiXx1OgXMJAs+vI
	 ivL7kx65uFeDt6zaarR/+h1vdflvmyrRFa7DkJgpHDdapHDVdKQ/ODshR1bhiCeRz/
	 S3bPZFClbQ8nG2PyqKcmJlLYpGhQrvvfSH7oLvOPvq69u3b6K1i6X5hYG8YoEDlZ9p
	 72o9buqvsGtQ/yPSK6DxqR05BR/rsVTMoFkKkPov8FhAQfXDYnbM0TUhw2dyTvwmhc
	 +cDA+/EfgRmEQ==
Message-ID: <sashiko-outbox-254039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ALSA: Add driver for SGI RAD1 audio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207120642.13104-1-kaloz@kernel.org>
References: <20261207120642.13104-1-kaloz@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:41:33 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Critical] ALSA: rad1: OOB memset in snd_rad1_pcm_resync() on hw_ready
  underflow
- [High] ALSA: rad1: unflushed posted PCI write on DMA stop in
  snd_rad1_pcm_trigger()
- [Medium] ALSA: rad1: unlocked ring memset in snd_rad1_pcm_prepare()
  races with SYNC_PTR
- [Medium] ALSA: rad1: snd_rad1_shutdown() resets hardware without
  disconnecting or stopping timers
- [Medium] ALSA: rad1: race between snd_rad1_pcm_trigger() and
  uncanceled hrtimer
- [Medium] ALSA: rad1: unpreallocated high-order DMA alloc in
  snd_rad1_pcm_hw_params()
- [Medium] ALSA: rad1: unbounded 1 MiB IRQ-off copy/zero and hardirq
  hrtimer polling
- [Low] ALSA: rad1: snd_rad1_poll() restarts hrtimer after synchronous
  stream stop
--

commit e3e6f3786b5c992a432aa18671f8abea2139c0e8
Author: Imre Kaloz <kaloz@kernel.org>

ALSA: Add driver for SGI RAD1 audio

This commit adds a PCI ALSA driver for the SGI RAD1 audio controller
found in SGI Octane workstations, supporting analog and AES3 I/O with a
sign-extended indirect playback ring.

> diff --git a/sound/pci/rad1.c b/sound/pci/rad1.c
> new file mode 100644
> index 0000000000000..b89c1cb1fa55e
> --- /dev/null
> +++ b/sound/pci/rad1.c
> @@ -0,0 +1,1136 @@

[ ... ]

> +/* No interrupt is used for DMA progress; poll the position. */
> +static enum hrtimer_restart snd_rad1_poll(struct hrtimer *timer)
> +{
> +	struct snd_rad1_pipe *pipe =3D container_of(timer, struct snd_rad1_pipe,
> +						  timer);
> +	unsigned int pos, period;
> +
> +	if (!READ_ONCE(pipe->running))
> +		return HRTIMER_NORESTART;
> +
> +	pos =3D snd_rad1_hw_pos(pipe);
> +	if (pipe->starting)
> +		snd_rad1_check_start(pipe, pos);
> +
> +	period =3D pos / pipe->period_bytes;
> +	if (period !=3D pipe->period) {
> +		pipe->period =3D period;
> +		snd_pcm_period_elapsed(pipe->substream);
> +	}
> +
> +	hrtimer_forward_now(timer, pipe->poll_time);
> +	return HRTIMER_RESTART;
> +}

[Severity: Low]
Should pipe->running be re-checked after snd_pcm_period_elapsed()?

On playback drain completion or XRUN, snd_pcm_period_elapsed() invokes
snd_rad1_pcm_trigger(SNDRV_PCM_TRIGGER_STOP) synchronously, clearing
pipe->running without cancelling the timer.  Returning HRTIMER_RESTART
unconditionally schedules one spurious timer wakeup after the stream has
stopped.

[ ... ]

> +static int snd_rad1_pcm_hw_params(struct snd_pcm_substream *substream,
> +				  struct snd_pcm_hw_params *params)
> +{
> +	struct snd_rad1_pipe *pipe =3D snd_pcm_substream_chip(substream);
> +	unsigned int bytes =3D params_buffer_bytes(params);
> +	int err;
> +
> +	if (substream->stream =3D=3D SNDRV_PCM_STREAM_CAPTURE)
> +		return 0;
> +
> +	snd_rad1_pcm_hw_free(substream);
> +
> +	err =3D snd_pcm_lib_malloc_pages(substream, bytes);
> +	if (err < 0)
> +		return err;
> +
> +	return snd_dma_alloc_pages(SNDRV_DMA_TYPE_DEV, substream->pcm->card->de=
v,
> +				   bytes, &pipe->ring);
> +}

[Severity: Medium]
Can this snd_dma_alloc_pages() call stall or fail with -ENOMEM under
memory fragmentation?

Playback leaves substream->buffer_bytes_max uncapped up to SZ_1M and
frees and reallocates pipe->ring on every hw_params call.  On SGI IP30
with 4 KiB pages and no CMA, a 1 MiB coherent DMA allocation needs an
order-8 physically contiguous block, which can trigger reclaim/compaction
stalls or fail once RAM fragments after boot.  Preallocating a reusable
DMA ring at probe (as capture does) would avoid high-order runtime
allocations.

> +static int snd_rad1_pcm_prepare(struct snd_pcm_substream *substream)
> +{
> +	struct snd_rad1_pipe *pipe =3D snd_pcm_substream_chip(substream);
> +	struct snd_rad1 *chip =3D pipe->chip;
> +	struct snd_pcm_runtime *runtime =3D substream->runtime;
> +	const struct snd_rad1_pipe_desc *desc =3D pipe->desc;
> +	dma_addr_t addr =3D runtime->dma_addr;
> +	u32 ctl;
> +
> +	pipe->buffer_bytes =3D snd_pcm_lib_buffer_bytes(substream);
> +	pipe->period_bytes =3D snd_pcm_lib_period_bytes(substream);
> +	pipe->period =3D 0;
> +	if (substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK) {
> +		addr =3D pipe->ring.addr;
> +		memset(pipe->ring.area, 0, pipe->buffer_bytes);
> +		scoped_guard(pcm_stream_lock_irq, substream) {
> +			memset(&pipe->rec, 0, sizeof(pipe->rec));
> +			pipe->rec.hw_buffer_size =3D pipe->buffer_bytes;
> +			pipe->rec.sw_buffer_size =3D pipe->buffer_bytes;
> +		}
> +	}

[Severity: Medium]
Can this memset() on pipe->ring.area race with snd_rad1_pcm_ack() during
a re-prepare?

When a playback stream is prepared again without an intervening hw_free
(such as after DROP or XRUN), pipe->rec.hw_buffer_size is still non-zero
while memset() runs outside pcm_stream_lock_irq.  SNDRV_PCM_IOCTL_SYNC_PTR
does not take snd_pcm_buffer_access_lock() and invokes snd_rad1_pcm_ack()
under pcm_stream_lock_irq:

CPU0                              CPU1
snd_rad1_pcm_prepare()
  memset(pipe->ring.area, ...)
                                  snd_pcm_sync_ptr()
                                    lock(pcm_stream_lock_irq)
                                    snd_rad1_pcm_ack()
                                      /* rec->hw_buffer_size !=3D 0 */
                                      snd_rad1_pcm_copy()  <-- data race
                                    unlock(pcm_stream_lock_irq)
  lock(pcm_stream_lock_irq)
  memset(&pipe->rec, 0, ...)
  unlock(pcm_stream_lock_irq)

Samples copied by CPU1 after memset() passes them remain in
pipe->ring.area after pipe->rec is reset to empty, breaking the
silence-on-underrun invariant.  Zeroing pipe->rec under
pcm_stream_lock_irq before memset() and publishing hw_buffer_size after
closes the window without holding IRQs off across memset().

[ ... ]

> +static int snd_rad1_pcm_trigger(struct snd_pcm_substream *substream, int=
 cmd)
> +{
> +	struct snd_rad1_pipe *pipe =3D snd_pcm_substream_chip(substream);
> +	struct snd_rad1 *chip =3D pipe->chip;
> +
> +	guard(spinlock_irqsave)(&chip->lock);
> +
> +	switch (cmd) {
> +	case SNDRV_PCM_TRIGGER_START:
> +		WRITE_ONCE(pipe->running, true);
> +		pipe->starting =3D true;
> +		pipe->start_tries =3D 0;
> +		snd_rad1_write_ctl(chip, pipe);
> +		hrtimer_start(&pipe->timer, pipe->poll_time, HRTIMER_MODE_REL);
> +		return 0;
> +	case SNDRV_PCM_TRIGGER_STOP:
> +		WRITE_ONCE(pipe->running, false);
> +		snd_rad1_write_ctl(chip, pipe);
> +		return 0;
> +	default:
> +		return -EINVAL;
> +	}
> +}

[Severity: Medium]
Can SNDRV_PCM_TRIGGER_START race with an uncanceled pipe->timer from an
aborted linked start?

If this substream is linked with another atomic substream whose
trigger(START) fails, snd_pcm_undo_start() calls trigger(STOP) and leaves
the stream in SNDRV_PCM_STATE_PREPARED without calling
snd_pcm_sync_stop().  Because SNDRV_PCM_TRIGGER_STOP does not cancel
pipe->timer, a retried SNDRV_PCM_IOCTL_START can race with the still-armed
timer callback on another CPU:

CPU0                              CPU1 (<hardirq>)
snd_rad1_pcm_trigger(START)
  pipe->running =3D true
                                  snd_rad1_poll()
                                    /* sees pipe->running =3D=3D true */
                                    hrtimer_forward()
                                      /* !timer->is_queued */
  hrtimer_start(&pipe->timer, ...)
                                      hrtimer_add_expires()
                                        <-- mutates active RB-tree node

Besides racing on pipe->starting, pipe->start_tries, and pipe->period,
hrtimer_add_expires() mutates timer->node.expires without cpu_base->lock
while the timer is queued in base->active (or hits
WARN_ON(timer->is_queued) if hrtimer_start() completes first).  Calling
hrtimer_try_to_cancel() in SNDRV_PCM_TRIGGER_STOP and serializing the
timer rearm and start state under chip->lock avoids this.

> +static int snd_rad1_pcm_sync_stop(struct snd_pcm_substream *substream)
> +{
> +	struct snd_rad1_pipe *pipe =3D snd_pcm_substream_chip(substream);
> +
> +	hrtimer_cancel(&pipe->timer);
> +
> +	return 0;
> +}

[Severity: High]
Does stopping DMA flush the posted PCI write before the DMA buffers are
freed?

SNDRV_PCM_TRIGGER_STOP clears RAD1_CTL_DMA_EN via a posted writel(), and
snd_rad1_pcm_sync_stop() only cancels pipe->timer without issuing an MMIO
readback.  On close() or DROP followed by HW_FREE, do_hw_free()
immediately releases pipe->ring (or capture buffers larger than 64 KiB)
via dma_free_coherent() while the disable write may still be posted or
upstream capture DMA writes may still be in flight.

With direct 64-bit physical DMA and no IOMMU on SGI IP30, this can cause
DMA use-after-free and silent kernel memory corruption.  Reading back a
RAD1 MMIO register on stop or in snd_rad1_pcm_sync_stop() would flush the
posted write and order prior upstream DMA before freeing the buffers.

[ ... ]

> +static void snd_rad1_pcm_resync(struct snd_rad1_pipe *pipe,
> +				snd_pcm_uframes_t hw_ptr)
> +{
> +	unsigned int start =3D pipe->rec.hw_io;
> +	unsigned int bytes =3D max(pipe->rec.hw_ready, 0);
> +
> +	if (start + bytes > pipe->buffer_bytes) {
> +		memset(pipe->ring.area, 0, start + bytes - pipe->buffer_bytes);
> +		bytes =3D pipe->buffer_bytes - start;
> +	}
> +	memset(pipe->ring.area + start, 0, bytes);

[Severity: Critical]
Can this memset() write out of bounds past pipe->ring.area when
pipe->rec.hw_ready underflows?

In free-running playback mode (stop_threshold >=3D runtime->boundary, which
unprivileged users can set via SNDRV_PCM_IOCTL_SW_PARAMS),
snd_pcm_indirect_playback_pointer() subtracts the DMA advance from signed
32-bit rec->hw_ready with no lower clamp.  During a prolonged underrun
(~93 minutes at 48 kHz stereo S24), rec->hw_ready wraps past INT_MIN to
near INT_MAX (~2 GiB).

If userspace then calls SNDRV_PCM_IOCTL_RESET or SNDRV_PCM_IOCTL_REWIND,
bytes is not clamped to pipe->buffer_bytes, so
memset(pipe->ring.area, 0, start + bytes - pipe->buffer_bytes) zeroes up
to ~2 GiB past the DMA ring buffer and panics the kernel.  Clamping bytes
to pipe->buffer_bytes (or clamping rec->hw_ready) prevents the overflow.

[ ... ]

> +static int snd_rad1_pcm_ack(struct snd_pcm_substream *substream)
> +{
> +	struct snd_rad1_pipe *pipe =3D snd_pcm_substream_chip(substream);
> +	struct snd_pcm_runtime *runtime =3D substream->runtime;
> +	struct snd_pcm_indirect *rec =3D &pipe->rec;
> +	snd_pcm_uframes_t appl_ptr =3D runtime->control->appl_ptr;
> +	snd_pcm_uframes_t frames;
> +
> +	if (substream->stream =3D=3D SNDRV_PCM_STREAM_CAPTURE)
> +		return 0;
> +
> +	/* .ack can run before prepare has set up the ring */
> +	if (!rec->hw_buffer_size)
> +		return 0;
> +
> +	/* a rewind moves appl_ptr back over samples already in the ring */
> +	frames =3D appl_ptr - rec->appl_ptr;
> +	if (appl_ptr < rec->appl_ptr)
> +		frames +=3D runtime->boundary;
> +	if (frames > runtime->buffer_size)
> +		snd_rad1_pcm_resync(pipe, runtime->status->hw_ptr);
> +
> +	return snd_pcm_indirect_playback_transfer(substream, rec,
> +						  snd_rad1_pcm_copy);
> +}

[Severity: Medium]
Can snd_rad1_pcm_ack() hold hard IRQs disabled for milliseconds on a
1 MiB playback buffer?

snd_rad1_pcm_prepare() leaves pipe->rec.hw_queue_size at 0, so
snd_pcm_indirect_playback_transfer() can queue up to buffer_bytes_max
(1 MiB) in one call under pcm_stream_lock_irq.  On a rewind of a full
1 MiB buffer, snd_rad1_pcm_resync() zeroes up to 1 MiB and
snd_rad1_pcm_copy() then sign-extends nearly 1 MiB from vmalloc memory in
the same IRQ-disabled section, blocking interrupts on SGI Octane's
175-400 MHz MIPS CPUs; setting pipe->rec.hw_queue_size to a small
multiple of period_bytes would bound this work.

In addition, pipe->timer is set up and started with HRTIMER_MODE_REL
instead of HRTIMER_MODE_REL_SOFT, so snd_rad1_poll() runs ring clears,
indirect copies, and snd_pcm_period_elapsed() in hardirq context rather
than softirq context.

[ ... ]

> +static void snd_rad1_shutdown(struct pci_dev *pci)
> +{
> +	snd_rad1_free(pci_get_drvdata(pci));
> +}

[Severity: Medium]
Should snd_rad1_shutdown() call snd_card_disconnect() before
snd_rad1_free()?

pci_device_shutdown() invokes snd_rad1_shutdown() directly during reboot,
poweroff, or kexec without disconnecting the card.  Asserting RAD1_RESET
in snd_rad1_free() leaves pipe->running true and pipe->timer armed, so
snd_rad1_poll() continues polling reset hardware and can rewrite
RAD1_CTL_DMA_EN via snd_rad1_check_start().

Undisconnected userspace fds can also call snd_rad1_pcm_prepare() ->
snd_rad1_set_clockgen(), writing RAD1_RESET_RUN to bring the chip back
out of reset and restart bus-mastering DMA during shutdown or kexec.
Calling snd_card_disconnect() first stops active streams, cancels the
polling timers via snd_rad1_pcm_sync_stop(), and blocks further userspace
access before resetting the hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207120642.1310=
4-1-kaloz@kernel.org?part=3D1
