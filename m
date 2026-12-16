Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438047;
	b=2Lg0to30YVG5k+9+wG6IcszxESRpBbaaoCIQ9wDhMK38JGeAWpAN50X3AJyBVJDQuh9+
	 wpBiue8CWkT0EyOi2hS909SGEIw2jzeGNgUCsX9zpqxgHGBrXS/U4mExXj+1KmJIakHv9
	 /RnuXy8PyQb6wgBqGyalBKfyF33qEujcKnRmtAzVtDYFOjNra9hZMM2rZO+gNgNqzWS4O
	 LtMmINV0WnRNp+X0lIQ0LsTPNiEIcJtSAxk6UXIY8bE7WOAdJvDJDe0cw3rH2AMfzhAyM
	 QkHZR+axc4kyTQjIQcy90WSiAmaqi9o6/mUv/i88nzF6VYKGlM3Bfuxqkp4FYfYKkJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438047;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6se7gb8uOOjHYngLD+mIV8FFWeq7EP2RkYoFLlqwhu4=;
	b=OtOMtJQrz9KyVYOKIKTERSbNRpNpaV9ursTaGfOX7EHtg3FH1M69THtOuFwIC+UTP1Bw
	 cQ7Z0VaUblq3kCi88h5jiGkYCv+Se+olio81CY6tz57TBF5gfDO6lY4K/djT7dPKHBlDH
	 WXDJrGO2xno/S5DR9S6K793mHjZ5f/DL7le96rvE8OrflLDMz8xHy1xv+LyYwkJX2HANR
	 CE+6jvmCAXVZOukEH1YJkPkyqjDQmc3+TZqc8VfQlXBSgbVWqfyywuG/4och45cOqgN+U
	 uUMDftpbog5VdwRssDS4Gul+0Q/dHZ8u4brbG79bEjMEPiO4YyxLak57q48FcG/tbLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ih2veQV/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4006E606A31D;
	Wed, 16 Dec 2026 16:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ih2veQV/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCBC21F00936;
	Wed, 16 Dec 2026 16:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438047;
	bh=6se7gb8uOOjHYngLD+mIV8FFWeq7EP2RkYoFLlqwhu4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ih2veQV/LeOXzlJcGMowG5WfsGOM3cFgEd5fvZmeJv9kkJSTWUP9j2R1UZuV3EPrD
	 QMk+FjUCKtI31BDX7wGZ5TrOyAMNpSBlXCbKpNO+ISgoKfsSFgReb6yR4cUWfgzfIu
	 qxbBLW8hqXKI9wys+uOmPEGCfTnIRflNL9K6EA3x6/Fp452DEAX6FHCP1hHTJXoIRO
	 V4+Nh4RWa2YveS8LLzZ2TWtv7ai9RqcjtEUbzUot99NSlSwUgj0JzDXx4NUe+MglzG
	 hBKItHJqXmQVlF15I2Q6X6SxJEr90Eh2mIzi1Wu5P1ksCp4lvbi+jSTKxO2+2O1Ohd
	 yHqCPMftgCVaA==
Message-ID: <sashiko-outbox-273455@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/14] ASoC: mediatek: mt8192: Restore the AFE
 registers after system sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-aries-audio-v2-2-1bfa21fab238@yahoo.com>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
 <20261216-aries-audio-v2-2-1bfa21fab238@yahoo.com>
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
Date: Wed, 16 Dec 2026 16:20:46 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ASoC: mt8192: suspend_late tears down AFE under unsuspended
  streams
- [High] ASoC: mediatek: mt8192: suspend_late races with
  mt8192_afe_irq_handler()
- [Medium] ASoC: mt8192: mt8192_afe_resume() omits volatile TDM and ASRC
  regs
- [Medium] ASoC: mediatek: mt8192: resume omits other volatile
  hw_params/clock registers
- [Low] ASoC: mt8192: mt8192_afe_resume() reprograms stale closed memif
  addrs
- [Low] ASoC: mediatek: mt8192_afe_resume() rewrites memif DMA regs
  after AFE_ON
--

commit c6e4f728cb09daeb9e108b20c48b13049b0dc7a6
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: mt8192: Restore the AFE registers after system sleep

This commit adds late system sleep PM callbacks to the MT8192 AFE driver to
force runtime suspend and resume across system sleep, and rewrites the
memory interface DMA buffer addresses on resume.

> diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/media=
tek/mt8192/mt8192-afe-pcm.c
> index d8d75b0b8bdcf..ac3d719e62e61 100644
> --- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> @@ -2322,7 +2322,37 @@ static const struct of_device_id mt8192_afe_pcm_dt=
_match[] =3D {
>  };
>  MODULE_DEVICE_TABLE(of, mt8192_afe_pcm_dt_match);
> =20
> +static int mt8192_afe_resume(struct device *dev)
> +{
> +	struct mtk_base_afe *afe =3D dev_get_drvdata(dev);
> +	int i, ret;
> +
> +	ret =3D pm_runtime_force_resume(dev);
> +	if (ret || pm_runtime_status_suspended(dev))
> +		return ret;
> +
> +	/*
> +	 * The cache restored the memory interfaces, except their volatile
> +	 * end address registers. A suspended stream is only prepared again,
> +	 * so write the buffer addresses of the open streams back here.
> +	 */
> +	for (i =3D 0; i < afe->memif_size; i++) {
> +		struct mtk_base_afe_memif *memif =3D &afe->memif[i];
> +
> +		if (!memif->substream || !memif->dma_bytes)
> +			continue;

[Severity: Low]
Can this check ever skip a closed or freed memory interface on MT8192?

mt8192_afe_pcm_dev_probe() sets const_irq =3D 1 on every memif, so
mtk_afe_fe_shutdown() skips clearing memif->substream, and
mtk_afe_fe_hw_free() never clears memif->dma_bytes.  Once a memif has run
hw_params() once, both fields stay non-zero indefinitely, so every later
active resume reprograms stale, potentially freed DMA buffer addresses into
inactive memif registers.

> +
> +		ret =3D mtk_memif_set_addr(afe, i, memif->dma_area,
> +					 memif->dma_addr, memif->dma_bytes);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Low]
Does calling mtk_memif_set_addr() after pm_runtime_force_resume() rewrite
DMA base and end registers while memif channels are already running?

Because mt8192_mt6359_pm_ops omits .suspend and .freeze, active per-memif
enable bits in AFE_DAC_CON0 are not cleared before suspend_late, and
mt8192_afe_runtime_suspend() only clears AFE_ON.  If suspend aborts before
MT8192_POWER_DOMAIN_AUDIO powers off, mt8192_afe_runtime_resume() sets
AFE_ON while those per-memif bits are still set, restarting DMA before
mtk_memif_set_addr() writes the address registers and risking DMA glitches.

[Severity: Medium]
Are volatile TDM and CONNSYS I2S ASRC registers lost across system sleep
when streams are only prepared on resume?

mt8192_is_volatile_reg() marks AUDIO_TOP_CON3 and AFE_ASRC_2CH_CON2 through
AFE_ASRC_2CH_CON5 volatile, so regcache_sync() skips them.  BCK_INVERSE in
AUDIO_TOP_CON3 is only written in mtk_dai_tdm_hw_params(), and the ASRC
rate and calibration settings are only written in
mtk_dai_connsys_i2s_hw_params(), leaving TDM polarity and CONNSYS I2S ASRC
configuration at power-on defaults after resume and corrupting audio on
those paths.

[Severity: Medium]
Does mt8192_afe_resume() also leave volatile clock gate and APLL tuner
registers unconfigured after MT8192_POWER_DOMAIN_AUDIO powers off?

AUDIO_TOP_CON0 through AUDIO_TOP_CON2 and AFE_APLL1_TUNER_CFG /
AFE_APLL2_TUNER_CFG are marked volatile and skipped by regcache_sync().  On
mt8192-mt6359-rt1015-rt5682.c, where BE links set ignore_suspend and
.suspend/.resume are omitted, active DAPM clock and APLL supplies remain
enabled across sleep, so CCF does not re-enable gates with a non-zero
enable count and APLL tuners are never reprogrammed, alongside the volatile
TDM and CONNSYS I2S registers written only in hw_params().

> +
> +	return 0;
> +}
> +
>  static const struct dev_pm_ops mt8192_afe_pm_ops =3D {
> +	LATE_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, mt8192_afe_resume)
>  	RUNTIME_PM_OPS(mt8192_afe_runtime_suspend,
>  		       mt8192_afe_runtime_resume, NULL)
>  };

[Severity: High]
Can pm_runtime_force_suspend() tear down the AFE underneath still-running
PCM streams during normal system sleep?

soc_new_pcm() sets pcm->no_device_suspend =3D true, so streams are only
suspended if the machine driver hooks snd_soc_suspend().  The only in-tree
MT8192 machine driver, mt8192-mt6359-rt1015-rt5682.c, only wires .poweroff
and .restore in mt8192_mt6359_pm_ops, omitting .suspend, .resume, .freeze,
and .thaw.

During normal suspend or freeze with an active stream, suspend_late stops
the AFE while streams stay in SNDRV_PCM_STATE_RUNNING.  On resume, volatile
AFE_DAC_CON0 memif enables, AFE_IRQ_MCU_CON0, AFE_IRQ_MCU_EN, and APLL
tuner registers are skipped by regcache_sync(), and because snd_soc_resume()
never runs, those streams are never re-prepared or re-triggered and remain
permanently stalled.

[Severity: High]
Can suspend_late race with mt8192_afe_irq_handler() while active streams
and interrupts are still enabled?

dpm_suspend_late() runs before dpm_suspend_noirq() calls
suspend_device_irqs(), and on mt8192-mt6359-rt1015-rt5682.c active streams
and AFE interrupts are still live because .suspend and .freeze are omitted.
mt8192_afe_runtime_suspend() switches afe->regmap to cache-only mode and
disables clocks without disabling AFE_IRQ_MCU_CON0 or synchronizing the IRQ:

CPU0                                  CPU1 (<hardirq>)
dpm_suspend_late()
  pm_runtime_force_suspend()
    mt8192_afe_runtime_suspend()
      regcache_cache_only(..., true)
                                      mt8192_afe_irq_handler()
                                        regmap_read(AFE_IRQ_MCU_EN)
                                        regmap_read(AFE_IRQ_MCU_STATUS)
                                          <-- -EBUSY, uninit mcu_en/status
                                        regmap_write(AFE_IRQ_MCU_CLR, ...)

Because AFE_IRQ_MCU_EN and AFE_IRQ_MCU_STATUS are volatile, regmap_read()
returns -EBUSY without initializing mcu_en or status, so status_mcu is
computed from uninitialized stack memory and written to AFE_IRQ_MCU_CLR.
If the IRQ instead enters snd_pcm_period_elapsed() across the cache-only
transition, mtk_afe_pcm_pointer() fails to read the volatile current
pointer and reports frame 0, corrupting stream position or causing XRUNs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-aries-audi=
o-v2-0-1bfa21fab238@yahoo.com?part=3D2
