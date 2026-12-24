Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123661;
	b=PJqQyfPs8ptjBvbcyJXLw0uuto1kMhF1F1FJ23TlpX7bqYltG9L91KDSgvDcWD22BOSf
	 T5jorCPvHbDai/4FRSAokhIf0HM7VlaCMM4FoGbS+siuKlMzmVK4HxZXUQd9tWlXZTpaF
	 J/g22+6OzVbk9/ltfR7IosVNEnTwVOU7ZVOYYWNOVhH/+nu78RJxZBcavBeJm4G/9bO0+
	 Dd/NgkHl4zB1Ld7KD1FChym90h4QpmiGUMteR++D1BVSX3pFRWYMn3wHSETIZCx7QD4f9
	 N+5egUee44X6cqin3NEYwPNk2YbNOBXe2K8wjbGKtekSm3eIPJCFvPqRRwmam9wl09Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o1YpsId0ULpx9JISLJ0EAZlgSq48ck1x9pLqZ/Pks8w=;
	b=H3kmRsaG7hJ/nPzJwAztOqRruYAXVrcunOy0+3rOnPKlO8ynf/aV4wscTXJbNT5Pbo81
	 TsZvwVUhjko2xJsJWxVEgQSDgTWxx46kplETsr050ugDt/Jjp+hhjaDYNaQUbroEZotC1
	 wiSjF0gZnc5y2fwfMf+POjHAOtg5p9sON3udPXGhgPkXpBtjWkz6z9vYrQZwFqPaSQDbp
	 +dfP3wRonkXO7WGmSBeovYUuF6f1RB/7Pel6I+1eATzbYNY423rX+noRYGAcng7YQhzVE
	 +VHFUAnN1vu8YVjFEriwt7yorIHQNrkTJ/pWykkoCw5vGCyxC2UK9A+WRkmNhx/xVUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MrksMtYk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22C4606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 14:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MrksMtYk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99A211F000D9;
	Thu, 24 Dec 2026 14:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123660;
	bh=o1YpsId0ULpx9JISLJ0EAZlgSq48ck1x9pLqZ/Pks8w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MrksMtYkoJRsQ0dwT80yCGTfFtGe+pvAZ61tgSK7WsrR1n/c8vB9y7l+qdunmyPp3
	 1fYHqEqv2z4F1h6FqebibCBIDL3TPSFzXbJh05g0JHFM+yxftLKy9ZxlUEV5jyiXzt
	 +Iqz6wL24ioTbNoV89Q29NDtaC1c5egQ1LdiHyYCAvP12AYlfyik94K+bC18nRwbDi
	 QT57kpSphk906Pq+vks02njVLpPsqP9Ubhd7MXt8Y2SObPO7PVTcd424ucXKDk/Gam
	 M5BmTAQ2yBGbQSF2I1GSeWYl7cJ+VYRFjyvGi0/QdaEmGKLHlMB7o3b6QzfkB79TD+
	 nkWGTmwDxo6CQ==
Message-ID: <sashiko-outbox-287442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] ASoC: renesas: rz-ssi: Scale SSI state change
 timeout with sample rate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: linux-sound@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261224143447.519469-6-claudiu.beznea@kernel.org>
References: <20261224143447.519469-1-claudiu.beznea@kernel.org>
 <20261224143447.519469-6-claudiu.beznea@kernel.org>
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
Date: Thu, 24 Dec 2026 14:47:40 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ASoC: renesas: rz-ssi: rz_ssi_dai_hw_params() clobbers peer
  state before setup
- [Medium] ASoC: renesas: rz-ssi: rz_ssi_start() skips cleanup on DMA TX
  FIFO timeout
- [Medium] ASoC: renesas: rz-ssi: unlocked data race on
  state_chg_timeout_us
- [Medium] ASoC: renesas: rz-ssi: up to 1.2 ms hardirq busy-wait in
  rz_ssi_interrupt()
- [Low] ASoC: renesas: rz-ssi: Fixes trailer cites 2024 refactor commit
  4f8cd05a4305
--

commit 2fa71dcbd28be4842d9877ea0c8d86f4766077b0
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

> ASoC: renesas: rz-ssi: Scale SSI state change timeout with sample rate
>
> Enabling/disabling the SSI takes effect only on the next frame boundary.
> The fixed 100us timeout used when waiting for the SSI to start or go idle
> is shorter than a frame at low sample rates (e.g. 125us at 8kHz), so
> "timeout waiting for SSI idle/start" warnings can be triggered when
> start/stop is requested just after a new frame TX/RX began.
>
> Compute the timeout in hw_params() as 2 frame periods, store it in
> struct rz_ssi_priv and use it in rz_ssi_start() and rz_ssi_set_idle().
>
> Fixes: 4f8cd05a4305 ("ASoC: sh: rz-ssi: Add full duplex support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

[Severity: Low]
Does the Fixes tag point to the right commit?

Commit 4f8cd05a4305 ("ASoC: sh: rz-ssi: Add full duplex support") only moved
the existing 100us idle poll from rz_ssi_stop() into rz_ssi_set_idle().
Citing it causes stable backports to miss older LTS trees such as 6.1 and
6.6.  The hardcoded 100us poll was introduced by 03e786bd4341 ("ASoC: sh:
Add RZ/G2L SSIF-2 driver") (and fixed to use bitwise & in 1b5d1d3a2f77
("ASoC: sh: rz-ssi: Fix wrong operator used issue")).

> diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
> index 43d12f4d63377..5afeeef49170d 100644
> --- a/sound/soc/renesas/rz-ssi.c
> +++ b/sound/soc/renesas/rz-ssi.c

[ ... ]

> @@ -296,7 +298,8 @@ static void rz_ssi_set_idle(struct rz_ssi_priv *ssi)
>  			      SSISR_RUIRQ), 0);
> =20
>  	/* Wait for idle */
> -	ret =3D readl_poll_timeout_atomic(ssi->base + SSISR, tmp, (tmp & SSISR_=
IIRQ), 1, 100);
> +	ret =3D readl_poll_timeout_atomic(ssi->base + SSISR, tmp, (tmp & SSISR_=
IIRQ),
> +					1, ssi->state_chg_timeout_us);
>  	if (ret)
>  		dev_warn_ratelimited(ssi->dev, "timeout waiting for SSI idle\n");

[Severity: Medium]
Can scaling this atomic poll to 2 frame periods cause up to a 1.2 ms
hardirq stall during full-duplex error recovery at 8 kHz?

rz_ssi_interrupt() is a non-threaded hardirq handler.  On an error
interrupt with both streams running, it calls rz_ssi_stop() ->
rz_ssi_set_idle(), then rz_ssi_start() for playback, and then
rz_ssi_start() for capture, which calls rz_ssi_set_idle() again.

At 8 kHz (state_chg_timeout_us =3D 250 us), those four state-change polls
plus two 100 us TX FIFO polls total up to 1200 us with local interrupts
disabled (up from 600 us), blocking timers and DMA completions on that CPU.

Moving irq_int recovery to a threaded IRQ and avoiding the redundant
playback start/stop cycle in full-duplex recovery would prevent this stall.

[ ... ]

> @@ -377,8 +380,8 @@ static int rz_ssi_start(struct rz_ssi_priv *ssi, stru=
ct rz_ssi_stream *strm)
> =20
>  	rz_ssi_reg_writel(ssi, SSICR, ssicr);
> =20
> -	if (readl_poll_timeout_atomic(ssi->base + SSISR, tmp,
> -				      !(tmp & SSISR_IIRQ), 1, 100))
> +	if (readl_poll_timeout_atomic(ssi->base + SSISR, tmp, !(tmp & SSISR_IIR=
Q),
> +				      1, ssi->state_chg_timeout_us))
>  		dev_warn_ratelimited(ssi->dev, "timeout waiting for SSI start\n");
> =20
>  	return 0;

[Severity: Medium]
Does the earlier DMA TX FIFO timeout path in rz_ssi_start() leave SSI
interrupts armed and a running full-duplex peer stream stalled?

Before polling SSIFSR for TX FIFO data, rz_ssi_start() halts an active
opposite stream in full-duplex mode via rz_ssi_set_idle() (leaving
other->running set to 1), then enables SSI error/FIFO IRQs and clears FIFO
reset bits.  If the SSIFSR poll times out, it returns -ETIMEDOUT directly.

When a DAI trigger returns an error, snd_soc_pcm_dai_trigger() skips stop
rollback on that DAI, so the IRQs stay enabled and the opposite stream
remains stopped in hardware while ALSA considers it running.  In addition,
rz_ssi_interrupt() ignores rz_ssi_start() errors during recovery.

[ ... ]

> @@ -881,6 +884,13 @@ static int rz_ssi_dai_hw_params(struct snd_pcm_subst=
ream *substream,
>  		return -EINVAL;
>  	}
> =20
> +	/*
> +	 * SSI enable/disable takes effect on the next frame boundary. Use 2 fr=
ames
> +	 * timeout to cover corner cases when start/stop is triggered just afte=
r a
> +	 * new frame TX/RX start.
> +	 */
> +	ssi->state_chg_timeout_us =3D 2 * DIV_ROUND_UP(USEC_PER_SEC, rate);
> +
>  	rz_ssi_cache_hw_params(ssi, rate, channels, sample_width, sample_bits);
> =20
>  	ret =3D rz_ssi_swreset(ssi);

[Severity: Medium]
Can a mismatched or failing hw_params() on the opposite stream clobber
ssi->state_chg_timeout_us and hardware state for a prepared or paused peer?

rz_ssi_soc_dai omits symmetric_rate, symmetric_channels, and
symmetric_sample_bits, and the guard only checks strm->running.  If
playback is prepared, paused, or suspended at 8 kHz, a capture hw_params()
overwrites state_chg_timeout_us and hw_params_cache before setup succeeds.

Without rollback on error, playback later starts or resumes via
rz_ssi_trigger_resume() with an undersized timeout (42 us instead of
250 us) and clobbered or unclocked hardware.  Guarding configured peer
streams and updating cached state only after setup succeeds avoids this.

[Severity: Medium]
Is there an unlocked data race on ssi->state_chg_timeout_us between
rz_ssi_dai_hw_params() and the atomic/hardirq readers?

rz_ssi_dai_hw_params() holds rtd->card->pcm_mutex, whereas
rz_ssi_dai_trigger() holds only the per-substream group lock and
rz_ssi_interrupt() runs in hardirq context with no locks.  While playback
runs at 8 kHz (250 us timeout), an error IRQ can race with hw_params():

CPU0 (<hardirq>)                  CPU1
rz_ssi_interrupt()
  rz_ssi_stop(ssi, playback)
    playback.running =3D 0
                                  rz_ssi_dai_hw_params(capture, 48 kHz)
                                    rz_ssi_is_stream_running() -> false
    rz_ssi_set_idle()
      readl_poll_timeout_atomic(
        ..., state_chg_timeout_us)
                                    ssi->state_chg_timeout_us =3D 42
                                      <-- data race / clobbers 250 us
  rz_ssi_start(ssi, playback)
    readl_poll_timeout_atomic(
      ..., state_chg_timeout_us)

The same race occurs between capture hw_params() and playback
rz_ssi_dai_trigger() start, allowing an active 8 kHz stream's timeout to
be clobbered to 42 us and trigger spurious SSI idle/start timeouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224143447.5194=
69-1-claudiu.beznea@kernel.org?part=3D5
