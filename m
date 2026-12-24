Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123847;
	b=L2pc213YBTv8pUT6ynBxd2mw4WC4A682ttfmYwdjsbfS/5k6ktGR9+J6WEdY/b1b0ebl
	 NE0tqAb5zKZXCeL3qmP1hIVHGK0P8Hh5ScILtTyWp3xBWb+/xNtuCeIixukdmUnKHIonR
	 zKGYnB2uWZSCNu+iXZDU4gQ3V6bLaqAn2ebwhYCVA1YKe1v76lctXl2Ph/aQ4IkbUmeAC
	 MHQrGMspReAC7yed7lGNSuxV35h0pnacqJx29OK8vH20pvh8R62EdcUUYkDfwgAAFVy2X
	 DK8s72JDc8peeuLCZdba4pvYOahKhlYIlNIArb9dDRaqFNZxbSnBLsp1K7nyiTn5nYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123847;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c3nOa05UryJtxdnuion0it52PZFtsmyYuxaJtad1wak=;
	b=w57Cr3tEKiu5U+GX7iRsSvb70k+wRC1uqjIXadcmbnu8yWROa7yEjyC3jzgWWRVnMWfc
	 Yz2N938vuF1nNX7utsBT7qQFcMRFOf6r8ZGTMWx7Cl+HAkaKMg2vWmN4PbfeGgr7JsTHY
	 kdiU426uxSER2B54AI9ykpDakeBl6CPwZvFCGMrCh/daRPeqGayhj5XdP0b6j8v0dnNSi
	 6ePZ8vClHCnKCl17oNZQj0ukxf53hwTG5fe1wXnHX4OqcQYxj/swT/R7azCyAt7Q7w0MK
	 MWRXDOChqoxH4rdKDUiO8ygyP+cD0jHEK3YBAYHTCFdO6TTdGxd6AWSBsIt9Y5I4hrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3qhm0qz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B980D606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 14:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3qhm0qz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 197C31F000D9;
	Thu, 24 Dec 2026 14:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123847;
	bh=c3nOa05UryJtxdnuion0it52PZFtsmyYuxaJtad1wak=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j3qhm0qzwvLd7/i82MJQ7R6sAgKQyC8Hxuj5ZfoimQLtrxdkMJxaQR1t9UBghbQqZ
	 3FyMPPSV7/klYJYBhx4FRA3q2kU7awk2BLyl7tC3zhLEMd/zyPkj6wl8WPwWysCI+l
	 Lkdq9a3tkqloQpe2KfdWLkHha/nvvEquA3z2iAYot5BBKnojcaFQBfuTmwTqpIir9t
	 32Jj52UTlnpHyeswya7v/FxFaJTg4xKsJU9srg6Gq6m5iZJ0lsQonhsmwpXvoUbcn7
	 TyYcLmXejVqCUy9v76Eh6SxPHc3TrM9C70Ybq7r530BX5ZeQ2DWpuT1m4wyrLS0zGQ
	 pNRsQoqx4OcLg==
Message-ID: <sashiko-outbox-287448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] ASoC: renesas: rz-ssi: Set substream in
 startup/shutdown and sync IRQs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: linux-sound@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261224143447.519469-4-claudiu.beznea@kernel.org>
References: <20261224143447.519469-1-claudiu.beznea@kernel.org>
 <20261224143447.519469-4-claudiu.beznea@kernel.org>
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
Date: Thu, 24 Dec 2026 14:50:46 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] ASoC: rz-ssi: rz_ssi_interrupt() restarts stopped stream after
  trigger stop
- [High] ASoC: rz-ssi: level-triggered int_req IRQ storm in
  rz_ssi_interrupt()
- [Medium] ASoC: rz-ssi: rz_ssi_sync_stop() bypassed on PAUSED stream
  transitions
- [Medium] ASoC: rz-ssi: rz_ssi_sync_stop() bypassed on
  soc_pcm_trigger() rollback
- [Medium] ASoC: rz-ssi: stale strm_playback check in rz_ssi_interrupt()
  irq_rt path
- [Medium] ASoC: rz-ssi: data race on strm->substream and strm->running
  in IRQ path
- [Medium] ASoC: rz-ssi: rz_ssi_start() TX FIFO timeout leaves other
  stream halted
- [Low] ASoC: rz-ssi: unused substream parameter left in
  rz_ssi_stream_init()
--

commit f915ce4c1b02c60de283038ef70f309c9f14552c
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

ASoC: renesas: rz-ssi: Set substream in startup/shutdown and sync IRQs

This commit moves strm->substream assignment from trigger start/stop to
rz_ssi_startup() and rz_ssi_shutdown(), adds rz_ssi_sync_stop() to
synchronize SSI interrupts, and removes ssi->lock and
rz_ssi_stream_is_valid().  It also changes rz_ssi_interrupt() to snapshot
running streams via rz_ssi_is_stream_running() on entry.

> diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
> index 2dde30a20b5c4..a6b7c20f0c519 100644
> --- a/sound/soc/renesas/rz-ssi.c
> +++ b/sound/soc/renesas/rz-ssi.c

[ ... ]

> @@ -175,33 +173,14 @@ static inline bool rz_ssi_is_dma_enabled(struct rz_=
ssi_priv *ssi)
>  	return !ssi->playback.transfer && !ssi->capture.transfer;
>  }
> =20
> -static void rz_ssi_set_substream(struct rz_ssi_stream *strm,
> -				 struct snd_pcm_substream *substream)
> -{
> -	struct rz_ssi_priv *ssi =3D strm->priv;
> -
> -	guard(spinlock_irqsave)(&ssi->lock);
> -
> -	strm->substream =3D substream;
> -}
> -
> -static bool rz_ssi_stream_is_valid(struct rz_ssi_priv *ssi,
> -				   struct rz_ssi_stream *strm)
> -{
> -	guard(spinlock_irqsave)(&ssi->lock);
> -
> -	return strm->substream && strm->substream->runtime;
> -}
> -
>  static inline bool rz_ssi_is_stream_running(struct rz_ssi_stream *strm)
>  {
> -	return strm->substream && strm->running;
> +	return strm && strm->substream && strm->running;
>  }

[Severity: Medium]
Can removing ssi->lock introduce data races on strm->substream and
strm->running in rz_ssi_interrupt()?

rz_ssi_interrupt() calls rz_ssi_is_stream_running() on both playback and
capture on every interrupt, performing plain loads of strm->substream and
strm->running.  Meanwhile, rz_ssi_startup() and rz_ssi_shutdown() write
strm->substream under pcm_mutex, and rz_ssi_start()/rz_ssi_stop() write
strm->running without any IRQ-safe lock.

In full-duplex mode, opening, closing, or triggering one stream while the
other is generating interrupts causes concurrent plain reads and writes
across CPUs, and on weakly ordered ARM64 rz_ssi_interrupt() can observe
strm->running set before rz_ssi_stream_init() stores are visible.

>  static void rz_ssi_stream_init(struct rz_ssi_stream *strm,
>  			       struct snd_pcm_substream *substream)
>  {
> -	rz_ssi_set_substream(strm, substream);
>  	strm->period_frames =3D 0;
>  	strm->buffer_pos =3D 0;

[Severity: Low]
The substream parameter of rz_ssi_stream_init() is now unused and can be
dropped along with the argument at its call site in rz_ssi_dai_trigger().

[ ... ]

> @@ -592,9 +563,9 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *da=
ta)
>  	struct rz_ssi_priv *ssi =3D data;
>  	u32 ssisr =3D rz_ssi_reg_readl(ssi, SSISR);
> =20
> -	if (ssi->playback.substream)
> +	if (rz_ssi_is_stream_running(&ssi->playback))
>  		strm_playback =3D &ssi->playback;
> -	if (ssi->capture.substream)
> +	if (rz_ssi_is_stream_running(&ssi->capture))
>  		strm_capture =3D &ssi->capture;
> =20
>  	if (!strm_playback && !strm_capture)

[Severity: High]
Can returning IRQ_HANDLED here without clearing SSISR or masking SSICR
error interrupts cause an infinite IRQ storm on ssi->irq_int?

On RZ SoCs, int_req is configured as IRQ_TYPE_LEVEL_HIGH.  If int_req is
asserted while neither stream has strm->running set, returning IRQ_HANDLED
without deasserting the source causes the GIC to re-enter
rz_ssi_interrupt() indefinitely, locking up the CPU.

This happens in rz_ssi_start() when DMA fails to fill the TX FIFO within
the poll timeout: SSICR_TUIEN/SSICR_TOIEN and SSIFCR_TIE are already
enabled before SSISR is cleared and before strm->running is set to 1, and
the -ETIMEDOUT error return leaves them enabled with strm->running =3D=3D 0.
When irq =3D=3D ssi->irq_int fires with no running stream, masking SSICR er=
ror
interrupts and clearing SSISR error flags before returning IRQ_HANDLED
avoids the storm.

[ ... ]

> @@ -660,9 +631,9 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *da=
ta)
>  		}
> =20
>  		/* Resume */
> -		if (ssi->playback.substream && is_stopped)
> +		if (strm_playback && is_stopped)
>  			rz_ssi_start(ssi, &ssi->playback);
> -		if (ssi->capture.substream && is_stopped)
> +		if (strm_capture && is_stopped)
>  			rz_ssi_start(ssi, &ssi->capture);
>  	}

[Severity: High]
Can error recovery in rz_ssi_interrupt() restart a stream that was just
stopped on another CPU, defeating rz_ssi_sync_stop()?

Because ssi->lock was removed and rz_ssi_interrupt() snapshots running
streams on entry without serializing against rz_ssi_dai_trigger(), an
in-flight irq_int handler can call rz_ssi_start() after TRIGGER_STOP has
already run:

CPU0                              CPU1
rz_ssi_interrupt(irq_int)
  strm_playback =3D &ssi->playback
  rz_ssi_stop() -> rz_ssi_set_idle()
                                  rz_ssi_dai_trigger(STOP)
                                    rz_ssi_stop() -> running =3D 0
                                  snd_pcm_sync_stop()
                                    rz_ssi_sync_stop()
                                      synchronize_irq(irq_int) ... waits
  rz_ssi_start(&ssi->playback)
    running =3D 1; re-enable IRQs
  return IRQ_HANDLED
                                      ... returns (stop_operating =3D false)
                                  do_hw_free() -> free dma_area
rz_ssi_interrupt(irq_tx)
  rz_ssi_pio_send()               <-- use-after-free / NULL deref

Once rz_ssi_start() re-enables SSI transmission and interrupts,
synchronize_irq() only waits for the current invocation to exit while new
IRQs keep firing through do_hw_free(), rz_ssi_shutdown(), and
rz_ssi_runtime_suspend().  Because neither rz_ssi_shutdown() nor
rz_ssi_startup() clears strm->running, reopening the stream also makes
rz_ssi_is_stream_running() true before hw_params().  The same race restarts
paused streams on PAUSE_PUSH.

[Severity: Medium]
Does a TX FIFO fill timeout in rz_ssi_start() leave an already-running
full-duplex stream halted and TX interrupts enabled?

In full-duplex DMA mode, rz_ssi_start() (modified earlier in this series by
commit "ASoC: renesas: rz-ssi: Fix channel swap") clears SSICR_TEN and
SSICR_REN and calls rz_ssi_set_idle() before enabling TX error/FIFO IRQs
and polling the TX FIFO.  If the poll returns -ETIMEDOUT, rz_ssi_start()
returns without restoring the running capture stream or disabling those TX
interrupts, and rollback in snd_soc_pcm_dai_trigger() does not stop the
failing DAI.

Capture then stays marked running in ALSA and capture.running while
SSICR_REN is 0.  Similarly, the rz_ssi_start() calls here in
rz_ssi_interrupt() ignore any -ETIMEDOUT return, leaving strm->running at 0
while ALSA still considers the stream running.

> @@ -671,17 +642,17 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *=
data)
>  		return IRQ_HANDLED;
> =20
>  	/* tx data empty */
> -	if (irq =3D=3D ssi->irq_tx && rz_ssi_is_stream_running(&ssi->playback))
> +	if (irq =3D=3D ssi->irq_tx && rz_ssi_is_stream_running(strm_playback))
>  		strm_playback->transfer(ssi, &ssi->playback);
> =20
>  	/* rx data full */
> -	if (irq =3D=3D ssi->irq_rx && rz_ssi_is_stream_running(&ssi->capture)) {
> +	if (irq =3D=3D ssi->irq_rx && rz_ssi_is_stream_running(strm_capture)) {
>  		strm_capture->transfer(ssi, &ssi->capture);
>  		rz_ssi_reg_mask_setl(ssi, SSIFSR, SSIFSR_RDF, 0);
>  	}
> =20
>  	if (irq =3D=3D ssi->irq_rt) {
> -		if (ssi->playback.substream) {
> +		if (strm_playback) {
>  			strm_playback->transfer(ssi, &ssi->playback);
>  		} else {
>  			strm_capture->transfer(ssi, &ssi->capture);

[Severity: Medium]
Should the irq_rt branch check rz_ssi_is_stream_running(strm_playback) and
rz_ssi_is_stream_running(strm_capture) like irq_tx and irq_rx above it?

Unlike DMA mode, PIO mode does not enforce half-duplex on irq_rt channels.
If playback was running at IRQ entry and stops before this check while
capture is still running, testing the stale strm_playback pointer calls
strm_playback->transfer() on the stopped playback stream instead of
servicing capture and clearing SSIFSR_RDF.

[ ... ]

> @@ -803,14 +774,52 @@ static int rz_ssi_dai_set_fmt(struct snd_soc_dai *d=
ai, unsigned int fmt)
>  	return 0;
>  }
> =20
> +static int rz_ssi_startup(struct snd_pcm_substream *substream,
> +			  struct snd_soc_dai *dai)
> +{
> +	struct rz_ssi_priv *ssi =3D snd_soc_dai_get_drvdata(dai);
> +	struct rz_ssi_stream *strm =3D rz_ssi_stream_get(ssi, substream);
> +
> +	strm->substream =3D substream;
> +
> +	return 0;
> +}
> +
>  static void rz_ssi_shutdown(struct snd_pcm_substream *substream,
>  			    struct snd_soc_dai *dai)
>  {
>  	struct rz_ssi_priv *ssi =3D snd_soc_dai_get_drvdata(dai);
> +	struct rz_ssi_stream *strm =3D rz_ssi_stream_get(ssi, substream);
> =20
> +	strm->substream =3D NULL;
>  	ssi->dmas[substream->stream] =3D NULL;
>  }
> =20
> +static int rz_ssi_sync_stop(struct snd_soc_component *component,
> +			    struct snd_pcm_substream *substream)
> +{
> +	struct snd_soc_pcm_runtime *rtd =3D snd_soc_substream_to_rtd(substream);
> +	struct snd_soc_dai *dai =3D snd_soc_rtd_to_cpu(rtd, 0);
> +	struct rz_ssi_priv *ssi =3D snd_soc_dai_get_drvdata(dai);
> +
> +	/*
> +	 * Synchronize IRQs here to avoid accessing substream resources after
> +	 * these are not valid anymore.
> +	 */
> +	synchronize_irq(ssi->irq_int);
> +	if (rz_ssi_is_dma_enabled(ssi))
> +		return 0;
> +
> +	if (ssi->irq_rt > 0) {
> +		synchronize_irq(ssi->irq_rt);
> +	} else {
> +		synchronize_irq(ssi->irq_tx);
> +		synchronize_irq(ssi->irq_rx);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can rz_ssi_sync_stop() be skipped on PAUSED stream transitions, leaving
IRQs unsynchronized before rz_ssi_shutdown() and do_hw_free()?

ALSA core only calls .sync_stop when runtime->stop_operating is true, and
snd_pcm_do_pause() invokes SNDRV_PCM_TRIGGER_PAUSE_PUSH without setting
stop_operating.  If a paused stream is then suspended, snd_pcm_do_suspend()
returns early because !snd_pcm_running(), leaving stop_operating false so
snd_pcm_sync_stop() is a no-op during both suspend and subsequent close().

The same bypass happens on drop() or prepare() if PAUSE_RELEASE fails.
Synchronizing IRQs in rz_ssi_shutdown() as well would close this gap.

[Severity: Medium]
Is rz_ssi_sync_stop() also bypassed if soc_pcm_trigger() rolls back a
failed start?

In soc_pcm_trigger() -> snd_soc_pcm_dai_trigger(), the CPU DAI starts first
and enables SSI interrupts.  If a later codec DAI fails trigger(),
soc_pcm_trigger() rolls rz-ssi back with STOP and returns an error to
snd_pcm_action_group(), which skips snd_pcm_undo_start() for the failing
substream and leaves runtime->stop_operating false.

On subsequent hw_free() or close(), snd_pcm_sync_stop() does not call
rz_ssi_sync_stop(), allowing an in-flight IRQ from that start window to
dereference freed dma_area or substream->runtime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224143447.5194=
69-1-claudiu.beznea@kernel.org?part=3D3
