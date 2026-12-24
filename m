Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123812;
	b=Jv74Yu6B2ouOCsWtgve5zJVawt57E3vuftDT5R8wfN2vYasJ45o9qCXUPKEN0+o/Zwno
	 ugzgaIunSOf2SpTD/7r8tlRgWMxTWIzMH+lrk35TYPFHuBOZd/QR874qHRyYl6hqkockB
	 H02HTVMPuIiLnsXqu5spk1kHuvHwHuXFgGIdRWAjzGdji+nRumD1VjtzsW2QfbA71oYEF
	 ERF7LI2vKfwOJuSdUqzbzFN9LoTg9LmIepR3SDS41vF5Y8/Z2w/2gl9e3xvHjap5l552w
	 rche/idjV/HMjspY10Uxy5mUAD67CFNwlFuzQUxUmSzTkIXf7dTunvrefvxzdRKwTSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123812;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SgHoFSqagRJQUCSwdA53DahqAHKaIUfpIyBdDlxz+bM=;
	b=L+WiHxIDBLOQG5mhSOX9AWCZDJ0sAqCsJDC+EFBWFCEkoc5xUh8LhIqI7D1lpMgHxuDW
	 sfW6sLzTMrFwtcidWYJMwRSwUo3POFiddPYh8T/uDuHp/JDoVSbt/jzzHaUpL6hw1OSHQ
	 NxDvB36DWGMrm+pka7Jd3fvFm+86AOf1uy5JJ8FgkVWOopZU09RHwQ1N/OB3guqq6kPmJ
	 wSdvTUm41NEUvXC+inyiQFGta8oteHXP9FqEnlLqMInTJwnWztcEx7YtPS8fIGbqXQqyg
	 1Mtv3WWqUZcdnSU5Cj+FxIT8I3OdidUutU21gqXCWFRdXVDoDD2GgdVvIu63rkazfhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndsNTVOJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9274606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 14:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndsNTVOJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65CFD1F000D9;
	Thu, 24 Dec 2026 14:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123811;
	bh=SgHoFSqagRJQUCSwdA53DahqAHKaIUfpIyBdDlxz+bM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ndsNTVOJYuGEPr/RZONmU2lpvKqXSN4a+4H3WGc0nzXqBgbmhL16+XnGLV+cY2TS9
	 Capnp7SmQNapQcUbPWc3PZBSmbQGhJiPGDRl8h3v3kB1o/6hWUDO5/jdE/cx4qkcHC
	 7fZzUivbwxxwfDQYmtLEi1FHOPEyStrOwDo53Y+l7sLtShv3VEDUCc0KLZRPpTPvio
	 WyZzhF5IRO2AIQxgAbIgccjmhOygiPVRNuTv0Elg93xEDBlBiTRaM+4RgRbnwAkWcL
	 6jFDor5H9uzWzxHg8ggHnrbcQ27LxRSBi/9BxApjMeurKYzLe59O9cLQECiFmGWRPF
	 bhkNePIf23Vug==
Message-ID: <sashiko-outbox-287447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] ASoC: renesas: rz-ssi: Fix channel swap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: linux-sound@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261224143447.519469-2-claudiu.beznea@kernel.org>
References: <20261224143447.519469-1-claudiu.beznea@kernel.org>
 <20261224143447.519469-2-claudiu.beznea@kernel.org>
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
Date: Thu, 24 Dec 2026 14:50:11 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ASoC: rz-ssi: full-duplex FIFO reset in rz_ssi_start() can swap
  L/R channels
- [High] ASoC: rz-ssi: unlocked full-duplex races in
  rz_ssi_start/stop/interrupt()
- [Medium] ASoC: rz-ssi: rz_ssi_start() lacks rollback on TX FIFO fill
  timeout
- [Medium] ASoC: rz-ssi: rz_ssi_interrupt() ignores rz_ssi_start() error
  return
- [Medium] ASoC: rz-ssi: up to 600 us IRQ-disabled stall in full-duplex
  rz_ssi_start()
--

commit a2ba07fd8d7624a6ee5d795da793b0be3926c922
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

ASoC: renesas: rz-ssi: Fix channel swap

This commit removes the one_stream_triggered full-duplex deferral from
rz-ssi and starts each stream immediately, waiting for DMA to queue at least
one frame in the TX FIFO and for SSISR.IIRQ to clear after enabling TX/RX.
It also clears cached TEN/REN before updating SSIFCR on half-to-full duplex
transitions.

> diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
> index b9ce2a8c4885c..8bdffb48df4dc 100644
> --- a/sound/soc/renesas/rz-ssi.c
> +++ b/sound/soc/renesas/rz-ssi.c

[ ... ]

> @@ -342,17 +336,19 @@ static void rz_ssi_set_idle(struct rz_ssi_priv *ssi)
>  static int rz_ssi_start(struct rz_ssi_priv *ssi, struct rz_ssi_stream *s=
trm)
>  {
>  	bool is_play =3D strm->substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBA=
CK;
> +	struct rz_ssi_stream *other =3D is_play ? &ssi->capture : &ssi->playbac=
k;
>  	bool is_full_duplex;
> -	u32 ssicr, ssifcr;
> +	u32 ssicr, ssifcr, tmp;
> =20
> -	is_full_duplex =3D ssi->dup.tx_active && ssi->dup.rx_active;
> +	is_full_duplex =3D rz_ssi_is_stream_running(other);
>  	ssicr =3D rz_ssi_reg_readl(ssi, SSICR);
>  	ssifcr =3D rz_ssi_reg_readl(ssi, SSIFCR);

[Severity: High]
Can concurrent unlinked playback and capture triggers race on strm->running
and SSICR/SSIFCR here?

For unlinked substreams, snd_pcm_action_lock_irq() only holds each
substream's own self_group.lock, so playback and capture triggers execute
concurrently on SMP SoCs (such as RZ/G2L and RZ/V2L).  Because the new
100 us TX FIFO poll runs before strm->running =3D 1, two concurrent starts
can interleave like this:

CPU0 (playback START)           CPU1 (capture START)
rz_ssi_start()
  is_full_duplex =3D false
                                rz_ssi_start()
                                  is_full_duplex =3D false
  write SSICR (TUIEN|TOIEN)
  write SSIFCR (TIE|RFRST)
  poll SSIFSR.TDC (100 us)
                                  write SSICR (RUIEN|ROIEN)
                                  write SSIFCR (RIE|TFRST) <-- TX FIFO reset
  timeout -> -ETIMEDOUT

If CPU0 exits the poll just before CPU1 writes SSICR, CPU1 can also
overwrite SSICR_TEN while playback.running remains 1.  A concurrent
rz_ssi_stop() or hardirq rz_ssi_interrupt() likewise races on
strm->running and SSICR/SSIFCR without synchronization, and an error IRQ
that observes both running flags zero returns IRQ_HANDLED without clearing
the level-high SSISR error bits.  Should rz_ssi_start(), rz_ssi_stop(), and
rz_ssi_interrupt() serialize access with ssi->lock?

>  	if (!is_full_duplex) {
>  		ssifcr &=3D ~0xF;
> -	} else if (ssi->dup.one_stream_triggered) {
> +	} else {
>  		rz_ssi_reg_mask_setl(ssi, SSICR, SSICR_TEN | SSICR_REN, 0);
>  		rz_ssi_set_idle(ssi);
> +		ssicr &=3D ~(SSICR_TEN | SSICR_REN);
>  		ssifcr &=3D ~SSIFCR_FIFO_RST;
>  	}

[Severity: High]
Can resetting the FIFOs here during a half-to-full duplex transition still
cause a permanent L/R channel swap in DMA mode?

In DMA mode, RZ DMAC is configured for single-sample transfers (2 or 4
bytes per DREQ) with SSISCR =3D 0.  When playback is already running and
capture starts, rz_ssi_set_idle() clears SSIFCR_TIE asynchronously to the
active cyclic TX DMA and asserts SSIFCR_FIFO_RST, flushing all remaining
TX FIFO samples.

Because TX DMA refills one sample at a time as soon as a slot opens, the
number of samples written before TIE is cleared is odd roughly half the
time.  Flushing the TX FIFO discards that odd residual count without
pausing or realigning the cyclic TX DMA channel, leaving its source pointer
on a right sample; the subsequent TDC >=3D channels poll only checks that t=
wo
samples are queued, not that the first is a left sample, so playback stays
permanently channel-swapped (and capture hits the symmetric case via RFRST
when playback starts while capture is running).

[ ... ]

> @@ -380,22 +376,39 @@ static int rz_ssi_start(struct rz_ssi_priv *ssi, st=
ruct rz_ssi_stream *strm)
>  	rz_ssi_reg_writel(ssi, SSICR, ssicr);
>  	rz_ssi_reg_writel(ssi, SSIFCR, ssifcr);
> =20
> +	if ((is_play || is_full_duplex) && rz_ssi_is_dma_enabled(ssi)) {
> +		unsigned int channels =3D ssi->hw_params_cache.channels;
> +		int ret;
> +
> +		/* Wait for the DMA to transfer at least a frame in the TX FIFO. */
> +		ret =3D readl_poll_timeout_atomic(ssi->base + SSIFSR, tmp,
> +						((tmp >> SSIFSR_TDC_SHIFT) & SSIFSR_TDC_MASK) >=3D
> +						 channels,
> +						1, 100);
> +
> +		if (ret) {
> +			dev_err(ssi->dev, "DMA failed to fill the TX FIFO, TDC=3D%u\n",
> +				(tmp >> SSIFSR_TDC_SHIFT) & SSIFSR_TDC_MASK);
> +			return ret;
> +		}
> +	}

[Severity: Medium]
Does this timeout return leave the SSI hardware and any running peer stream
in an inconsistent state?

Before reaching this error return, rz_ssi_start() has already stopped an
already-running peer stream via rz_ssi_set_idle() in full-duplex mode and
written SSICR/SSIFCR to enable error IRQs, TIE/RIE, and release FIFO reset.
Because snd_soc_pcm_dai_trigger() skips STOP rollback on the failing DAI,
returning -ETIMEDOUT leaves IRQs enabled with FIFOs out of reset and leaves
the peer stream halted in hardware (TEN/REN cleared) while other->running
remains 1.

[Severity: Medium]
Now that rz_ssi_start() can fail with -ETIMEDOUT, should rz_ssi_interrupt()
check its return value during error recovery?

sound/soc/renesas/rz-ssi.c:rz_ssi_interrupt() {
	...
		/* Resume */
		if (ssi->playback.substream && is_stopped)
			rz_ssi_start(ssi, &ssi->playback);
		if (ssi->capture.substream && is_stopped)
			rz_ssi_start(ssi, &ssi->capture);
	...
}

If the playback start times out after DMA has been resumed, the following
capture start sees playback.running =3D=3D 0, takes the half-duplex path wi=
th
leaked SSICR_TUIEN | SSICR_TOIEN bits, and leaves playback halted while its
DMA channel stays running; if the capture start times out instead, both
directions remain halted in hardware while playback.running stays 1.

[ ... ]

> +	if (readl_poll_timeout_atomic(ssi->base + SSISR, tmp,
> +				      !(tmp & SSISR_IIRQ), 1, 100))
> +		dev_warn_ratelimited(ssi->dev, "timeout waiting for SSI start\n");

[Severity: Medium]
Is spinning up to 600 us with interrupts disabled acceptable during
full-duplex error recovery and linked triggers?

In the non-threaded hardirq handler rz_ssi_interrupt(), full-duplex error
recovery calls rz_ssi_stop() (one 100 us idle poll), then
rz_ssi_start(&ssi->playback) (two 100 us polls), and immediately
rz_ssi_start(&ssi->capture), which stops the playback stream it just
started and restarts both (three more 100 us polls).  Linked full-duplex
triggers under pcm_stream_lock_irq hit the same 5-poll start-stop-restart
sequence (up to 500 us).  On single-core SoCs like RZ/G3S, stalling all
interrupts for several hundred microseconds degrades real-time latency and
risks cascading FIFO underruns or overruns on other channels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224143447.5194=
69-1-claudiu.beznea@kernel.org?part=3D1
