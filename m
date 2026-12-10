Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922146;
	b=KWeSuC5XVlZyIrBEw1elOIiwvRiykpfXjKbAiycUNlY9yGDN62opQ5A8yga739PEueyg
	 9ZlRbws56XDFek5JEUftf73cT3omaYY3KeAtShJ8+5uqhj10et52PJZL8bpv9KHd6kkLi
	 xFCM1MKG+esYVxxeZKyBC+OGwvRt4dqCspKxd5uKPL9tJRT2nHjkkRmi3OvGGE9LrjVma
	 IQG8KZqkgLJSCuXdQrzzfjoxk55aneo66IeZ5eyMw1r2uJRO5PjZ9A0MEGAQk2Lz6LiEW
	 IsvxjMEyMwQqsoZm4Czf1yfHmCgsUCOXHLcR4wOJY/0tG9L8tu1QzyVAYmt+IP0Ug+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BjPuJBwEJ/mYGpJFrkI0YfX4NOM+2j2Ec3aN0IPBJkw=;
	b=n5v7fsJraJDL+kZzituaBhYVWvJwTGkwoJEzuSMMA9v5OWW2QgJTZGSZoQdFKWdbT8Po
	 l1hctMJNAmAR42lSXmZ0hkeZwrUfA2Lhunj6XmVpLNaFWBjcmqHpIODM135b6EhxyFIbA
	 t0Ia6cZy2ROCc7Y9OGUBZx1EdFyzEGymFbWjJh4+ALqVl0orPv5O0RoktNjh8NaPJzxf5
	 Dd+NKVlPp+xLZTLa53qBiGynAJBSuZJ+jBpjWPh5VfTA7+2speJQesXalIvLHXNGK07Y/
	 5VLXgQ2LJKDsc5sG/8eSpu1mxU0XmfF7HjZYYbbKhjZ5n/y9RojWiIWLD9jSnSituow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RF7iXouj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFB5606A31A;
	Thu, 10 Dec 2026 17:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RF7iXouj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 888D81F0092B;
	Thu, 10 Dec 2026 17:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922146;
	bh=BjPuJBwEJ/mYGpJFrkI0YfX4NOM+2j2Ec3aN0IPBJkw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RF7iXoujfN02Q0BWBd5fwEBY997LdWjxiNxOamfBjafqkD63+G71BG/TMzZ9utsue
	 FgEinqnjvFTiwBd0Kc8UIP8gUJ5vK7kEythaXCmJMN0zbFO194n9bMe58o0hXe95mj
	 6Z0OrY2EMSAL5xbgMLqYDuZ0YGcWLndCli+yepTNivzNwFjSga7AO0gmcCu+olB8Ts
	 hDkb8nkMNPIRaPG7V1c6dBdNl7F+jTskn81+F3UFjuIhy8WEe+VxjZpKgUdv2H2/W0
	 tFb8uAXgQY/lks2egs325t2FSlPbelYkXWL5zB32wyu2Z2UAsLOtkOC4vY3EQxb3KS
	 g6JmKF+68pwoA==
Message-ID: <sashiko-outbox-261701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/14] ASoC: qcom: lpass-platform: restore the codec DMA
 registers on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-12-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
 <20261210-topic-sm8650-lpass-cpu-fixes-v1-12-b90ed214e5f3@linaro.org>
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
Date: Thu, 10 Dec 2026 17:02:26 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ASoC: qcom: lpass-platform: regcache_sync() enables codec DMA
  before DMABASE
- [Medium] ASoC: qcom: lpass: regcache_sync() clobbers unwritten codec
  DMA registers
- [Medium] ASoC: qcom: lpass: suspend races with codec DMA IRQs on
  cache-only regmaps
- [Medium] ASoC: qcom: lpass: regcache_sync() scans sparse codec DMA
  maps with IRQs off
- [Medium] ASoC: qcom: lpass: regcache_sync() restores DMACTL before
  base/buff/per
--

commit a637dfb354dcbaf369b74f361ead06dd15f0f30a
Author: Neil Armstrong <neil.armstrong@linaro.org>

ASoC: qcom: lpass-platform: restore the codec DMA registers on resume

This patch switches the RXTX, VA, and WSA codec DMA regmaps to cache-only
mode on suspend and syncs them back on resume alongside the HDMI and core
LPAIF regmaps.

> diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platf=
orm.c
> index a4bfdb15f8bd2..41eac130bddbb 100644
> --- a/sound/soc/qcom/lpass-platform.c
> +++ b/sound/soc/qcom/lpass-platform.c

[ ... ]

> @@ -1466,12 +1471,25 @@ static int lpass_platform_pcmops_suspend(struct s=
nd_soc_component *component)
>  		regcache_mark_dirty(map);
>  	}
> =20
> +	for (i =3D 0; i < ARRAY_SIZE(cdc_dma_maps); i++) {
> +		map =3D cdc_dma_maps[i];
> +		if (!map)
> +			continue;
> +		regcache_cache_only(map, true);
> +		regcache_mark_dirty(map);
> +	}

[Severity: Medium]
Can switching cdc_dma_maps to cache-only mode race with an in-flight codec
DMA interrupt handler?

During system suspend, snd_soc_suspend() runs before suspend_device_irqs().
Because lpass_component_driver has no .sync_stop callback and
lpass_platform_pcmops_suspend() does not call synchronize_irq() on
rxtxif_irq, vaif_irq, or wsaif_irq, an IRQ handler can still be running.

CPU0                              CPU1
snd_soc_suspend()
  snd_pcm_suspend_all()
                                  lpass_platform_rxtxif_irq()
  lpass_platform_pcmops_suspend()
    regcache_cache_only(map, true)
                                    regmap_read(..., IRQSTAT)  <-- -EBUSY

Because IRQSTAT and IRQCLEAR are volatile, _regmap_read() returns -EBUSY
once cache_only is set, causing the handler to log an error and return
IRQ_NONE without clearing IRQCLEAR.  Calling synchronize_irq() on the
codec DMA IRQs before enabling cache-only mode would close this window.

[ ... ]

> @@ -1493,6 +1511,16 @@ static int lpass_platform_pcmops_resume(struct snd=
_soc_component *component)
>  			return ret;
>  	}
> =20
> +	for (i =3D 0; i < ARRAY_SIZE(cdc_dma_maps); i++) {
> +		map =3D cdc_dma_maps[i];
> +		if (!map)
> +			continue;
> +		regcache_cache_only(map, false);
> +		ret =3D regcache_sync(map);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Will regcache_sync() re-enable an idle codec DMA channel before its buffer
registers are restored?

lpass_platform_pcmops_prepare() sets dmactl->enable to
LPAIF_DMACTL_ENABLE_ON, and if the stream is closed without being started,
lpass_platform_pcmops_hw_free() returns early for is_cdc_dma_port(dai_id)
without clearing DMACTL while shutdown disables the LPM memory clock.

Because REGCACHE_FLAT syncs registers in ascending offset order via
regcache_default_sync(), regcache_sync() writes DMACTL (+0x00) with enable
set before DMABASE (+0x04), DMABUFF (+0x08), and DMAPER (+0x10).  This
enables an idle channel with zeroed buffer registers and a gated LPM clock.

[Severity: Medium]
Does regcache_sync() overwrite untouched codec DMA registers with zero on
every resume?

lpass_{rxtx,va,wsa}_regmap_config use REGCACHE_FLAT with no reg_defaults,
while marking all IRQEN ports (including non-host ports) and all DMA
channels writeable and non-volatile.  Unlike REGCACHE_FLAT_S,
regcache_flat_read() warns once and returns 0 for unwritten entries.

As a result, regcache_default_sync() logs "using zero-initialized flat
cache, this may cause unexpected behavior" and writes zero to non-host
IRQEN ports and unused DMA channels, clobbering non-zero reset defaults
such as LPAIF_DMACTL_RESET_STATE.

[Severity: Medium]
Could syncing these sparse REGCACHE_FLAT regmaps introduce multi-millisecond
IRQ-disabled latency spikes on every resume?

rxtx_lpaif_map, va_lpaif_map, and wsa_lpaif_map are 0x1000-strided MMIO
regmaps with reg_stride =3D 4 and max_register up to 0x1e010 (over 90,000
steps across the three maps on SM8650).  Because regmap_mmio sets
fast_io =3D true, regcache_sync() holds spin_lock_irqsave() across the walk.

regcache_default_sync() therefore runs the linear-scan accessibility
callbacks twice on every 4-byte hole with local IRQs off during deferred
ASoC resume, even when no codec DMA stream is active.  Switching these
regmaps to REGCACHE_MAPLE or REGCACHE_RBTREE would avoid scanning holes.

[Severity: Medium]
What happens if a codec DMA stream is suspended in SNDRV_PCM_STATE_PREPARED
and started after resume?

snd_pcm_do_suspend() skips SNDRV_PCM_TRIGGER_SUSPEND when the stream is not
running, leaving dmactl->enable set in the regcache.  On resume,
regcache_default_sync() restores DMACTL (+0x00) with enable set before
DMABASE (+0x04), DMABUFF (+0x08), and DMAPER (+0x10).

A later SNDRV_PCM_IOCTL_START then calls regmap_fields_write() on
dmactl->enable, which _regmap_update_bits() elides because the bit is
already 1 in cache, so hardware sees no fresh enable transition.  Clearing
dmactl->enable before suspend or restoring buffer registers first fixes it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-sm86=
50-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org?part=3D12
