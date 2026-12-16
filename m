Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455888;
	b=zjL0cZD4laXPtj3fP4+lEd/xHPAOhB7CyqmQVeHIdbmNpHgMbAZX/RHz1yRHdLaftPqI
	 3rS3Lz8h8Au1rQHcSJGpjC3NCireXVPwRtjtVzalE1tnhn0LXMyL4cs1KmyUFByrnHf5K
	 TwdHmSiBVX4qGprPJHmNFY2aMKobwYU6bDAUM0pFCFyzXh4uxWE6xLpmVnolGeTkxpgKS
	 usSqGiEuedGF1DHKjmATUVkVWcGHeR11c3MgZmTKB+3LwEyfpqyIfzI7RvyynqKLvvGXo
	 XVPIj5KYspT35OZ3po/dXyR8T1yfvvnC89UZ+WYvlq49Nz7G5kihLAGOP5y3FbgL3+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OSJU3E9LfldZvCZzySlAk+eopH2Tpo2jp5yAvytHQwk=;
	b=xSRW0dInQcYHvxbFqarutvB5X0Y1hd8A4wkHOaWVq5Y3VM/hcDtwAx+jDE2Kd8fQkKlE
	 SWozZ1qpxLYAcEGUxEB+xd6jy8FodIoKz4mqqcEwyrd75nckz0fzzzjY/9aHPBffc1OFq
	 DT5uDGVBWcG9u2nPHfjPFAc20LS0n607hbF/EoaoUSrrmhJLFiKvcGKOvy+axQeBtyi2n
	 JhhSDKZpgckxixKt7LhU6BwZiu7MCChMX5qxgs2ie9g7hOt7O89tprGvp64u/VbrsNMYk
	 NPiRmW/1X84WYwgQYonAaCUxcty3ZhoJKJJXuGPPtGUkyYLlP0BMewOMkrfDi6tCZUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXiblBaQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB4B606A31D;
	Wed, 16 Dec 2026 21:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXiblBaQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D73361F01562;
	Wed, 16 Dec 2026 21:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455888;
	bh=OSJU3E9LfldZvCZzySlAk+eopH2Tpo2jp5yAvytHQwk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mXiblBaQ0rsXwe1oDb4ivE2hBAQzYh/4FNpzphttTCwFsOoctH7VG8btA9EDM6dex
	 STlymFBxFEgrkfFgHTwSA4gpti61+5gVqAus/hzG5KnEQE0D9SmuTZCuY36Vhqsc0O
	 gRaxUJ1xlSUgDuHXVeMmV/nKWsM5uY6ImAQFdqaSNYVOd9jjZOfL1AZRGfRD+jRhV6
	 rrFUzbxl47KmYXNBSOwxKI2GIP2Sg8uei2rCDaGxhbUvvAI+bC5dCjGY8Nm9Pw9YaO
	 N7oydiZ3eKwmuymWSqTv4Um9b5MWlzwYPPhnCaRARFVRg7jKFVq0WPKonsqAUYSWus
	 ZxhyTuZRObAYg==
Message-ID: <sashiko-outbox-273927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/16] ASoC: mediatek: mt8192: Restore the AFE
 registers after system sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-aries-audio-v3-3-d756b6ec56c3@yahoo.com>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-3-d756b6ec56c3@yahoo.com>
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
Date: Wed, 16 Dec 2026 21:18:07 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ASoC: mt8192: component suspend/resume bypasses runtime PM
  state
- [High] ASoC: mt8192: mt8192_afe_component_resume() skips SETUP streams
- [High] ASoC: mt8192: UAF on dangling memif->substream in component
  resume
- [High] ASoC: mt8192: unlocked substream->runtime race in component
  resume
- [Medium] ASoC: mt8192: mt8192_afe_component_resume() ignores resume
  failure
- [Medium] ASoC: mt8192: resume omits volatile TDM and CONNSYS I2S
  registers
- [Medium] ASoC: mediatek: mt8192: double runtime_suspend in
  mt8192_afe_pcm_dev_remove()
--

commit 600af39ff1363c1d6a9c8f20519cd021ff433add
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: mt8192: Restore the AFE registers after system sleep

This commit wires up mtk_afe_suspend() and a new mt8192_afe_component_resum=
e()
callback on the MT8192 AFE component driver so AFE registers are saved and
restored across system sleep, and rewrites volatile memory interface buffer
address registers for suspended streams on resume.

> diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/media=
tek/mt8192/mt8192-afe-pcm.c
> index c3ff1567bcb6c..49daf9e4b844f 100644
> --- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> @@ -2159,10 +2159,48 @@ static const dai_register_cb dai_register_cbs[] =
=3D {
>  	mt8192_dai_memif_register,
>  };
> =20
> +/*
> + * The card suspends the streams first, so the registers only need to go
> + * through the cache, as on a runtime suspend: the AFE stays runtime act=
ive
> + * while a stream is open, but its power domain is turned off.
> + */
> +static int mt8192_afe_component_resume(struct snd_soc_component *compone=
nt)
> +{
> +	struct mtk_base_afe *afe =3D snd_soc_component_get_drvdata(component);
> +	bool suspended =3D afe->suspended;
> +	int i, ret;
> +
> +	ret =3D mtk_afe_resume(component);
> +	if (ret || !suspended)
> +		return ret;

[Severity: Medium]
Can mt8192_afe_component_resume() run mtk_memif_set_addr() while the AFE
clocks are off and afe->regmap is still cache-only?

mtk_afe_resume() unconditionally returns 0, both when it skips resuming
because pm_runtime_status_suspended(dev) is true and when
afe->runtime_resume(dev) returns an error.  Because suspended was
snapshotted before the call, mt8192_afe_component_resume() cannot tell
that resume was skipped or failed and still enters the loop.

When afe->regmap is cache-only, _regmap_write() silently drops writes to
volatile AFE_*_END registers and returns 0, and mtk_memif_set_addr()
ignores all regmap return values and always returns 0, leaving the DMA
end addresses unrestored while reporting success.

> +	/*
> +	 * The end address registers of the memory interfaces are volatile, and
> +	 * a suspended stream is only prepared again: write the buffer addresses
> +	 * of the suspended streams back.
> +	 */
> +	for (i =3D 0; i < afe->memif_size; i++) {
> +		struct mtk_base_afe_memif *memif =3D &afe->memif[i];
> +		struct snd_pcm_substream *substream =3D memif->substream;
> +
> +		if (!substream || !substream->runtime ||
> +		    substream->runtime->state !=3D SNDRV_PCM_STATE_SUSPENDED)
> +			continue;

[Severity: High]
Can this loop dereference a freed substream after the sound card is
unbound and rebound?

mt8192_afe_pcm_dev_probe() sets afe->memif[i].const_irq =3D 1 for every
memif, so mtk_afe_fe_shutdown() skips clearing memif->substream on
stream close.  If the machine driver or a sibling codec unbinds while
mt8192-audio stays bound, snd_pcm_free_stream() frees every
snd_pcm_substream, leaving dangling pointers in afe->memif[i].substream.

On a later suspend/resume after the card rebinds with another stream
open, this loop dereferences substream->runtime on the freed substreams,
causing a use-after-free.

[Severity: High]
Can substream->runtime be freed concurrently while
mt8192_afe_component_resume() checks its state?

snd_soc_resume() schedules card->deferred_resume_work asynchronously, so
mt8192_afe_component_resume() runs after userspace is unfrozen.
snd_pcm_open() does not call snd_power_wait(), so a concurrent open() on
another memif that fails in substream->ops->open() can detach and free
substream->runtime while this loop reads it without pcm->open_mutex or
snd_pcm_stream_lock:

CPU0                              CPU1
                                  snd_pcm_open()
                                    snd_pcm_attach_substream()
                                      substream->runtime =3D runtime
snd_soc_card_resume_deferred()
  mt8192_afe_component_resume()
    if (!substream->runtime ...)
                                    substream->ops->open() /* fails */
                                    snd_pcm_detach_substream()
                                      substream->runtime =3D NULL
                                      kfree(runtime)
    substream->runtime->state  <-- NULL deref / use-after-free

An unprivileged user with access to the PCM device can hit this window
on resume to trigger a NULL pointer dereference or use-after-free.

[Severity: High]
Does filtering on SNDRV_PCM_STATE_SUSPENDED skip open streams that were
left in SNDRV_PCM_STATE_SETUP across system sleep?

snd_pcm_suspend_all() skips SNDRV_PCM_STATE_SETUP streams because
snd_pcm_pre_suspend() returns -EBUSY for them.  Their volatile
AFE_*_END registers still reset to 0 when MT8192_POWER_DOMAIN_AUDIO
powers off, while regcache_sync() restores AFE_*_BASE on resume.

After resume, userspace can call prepare() and start() from
SNDRV_PCM_STATE_SETUP without re-calling hw_params().  Because
mtk_afe_fe_prepare() does not rewrite the buffer addresses and the
MT8192 AFE has no IOMMU, DMA runs past the ring buffer into adjacent
physical memory.

> +		ret =3D mtk_memif_set_addr(afe, i, memif->dma_area,
> +					 memif->dma_addr, memif->dma_bytes);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Are other volatile registers configured only in hw_params() also lost
when the audio power domain turns off?

mt8192_is_volatile_reg() marks AUDIO_TOP_CON3 and AFE_ASRC_2CH_CON2..5
volatile, so regcache_sync() skips them as well.  mtk_dai_tdm_hw_params()
is the only place BCK_INVERSE is written to AUDIO_TOP_CON3, and
mtk_dai_connsys_i2s_hw_params() is the only place ASRC rate, calibration,
and channel settings are written to AFE_ASRC_2CH_CON2..5 (while
mtk_dai_connsys_i2s_trigger() sets I2S_BYPSRC on suspend without clearing
it on resume).

Because hw_params() does not re-run for suspended streams, TDM streams
with inverted BCK and CONNSYS_I2S streams lose their configuration after
system sleep.

[ ... ]

> @@ -2293,9 +2331,15 @@ static int mt8192_afe_pcm_dev_probe(struct platfor=
m_device *pdev)
>  	afe->runtime_resume =3D mt8192_afe_runtime_resume;
>  	afe->runtime_suspend =3D mt8192_afe_runtime_suspend;
> =20
> +	platform =3D devm_kmemdup(dev, &mtk_afe_pcm_platform, sizeof(*platform)=
, GFP_KERNEL);
> +	if (!platform)
> +		return -ENOMEM;
> +	platform->suspend =3D mtk_afe_suspend;
> +	platform->resume =3D mt8192_afe_component_resume;

[Severity: High]
Can calling mtk_afe_suspend() and mtk_afe_resume() directly race with
runtime PM and invoke mt8192_afe_runtime_suspend() twice?

mtk_afe_suspend() calls mt8192_afe_runtime_suspend() directly while
leaving runtime PM status RPM_ACTIVE.  If system suspend starts while
afe->dev is RPM_ACTIVE without an open PCM stream (for example, within
pmdown_time while DAPM holds a runtime PM reference), device_prepare()
pins usage_count >=3D 1, so DAPM's pm_runtime_put() during
snd_soc_suspend() leaves afe->dev RPM_ACTIVE and mtk_afe_suspend()
suspends the AFE directly.

On resume, snd_soc_resume() queues card->deferred_resume_work
asynchronously, and device_complete() immediately drops its runtime PM
reference:

CPU0                              CPU1
device_complete()
  pm_runtime_put(afe->dev)
    mt8192_afe_runtime_suspend()  <-- second suspend, clock underflow
                                  snd_soc_card_resume_deferred()
                                    mt8192_afe_component_resume()
                                      mtk_afe_resume()
                                        /* sees RPM_SUSPENDED, skips */

If the second mt8192_afe_runtime_suspend() runs first, it underflows
clock enable counts, polls volatile AFE_DAC_MON while regmap is
cache-only, and sets RPM_SUSPENDED; mtk_afe_resume() then returns 0
without clearing afe->suspended, wedging afe->suspended true permanently.

Separately, when an open stream keeps afe->dev RPM_ACTIVE while
afe->suspended is true during deferred resume, a concurrent
snd_pcm_open() sees pm_runtime_get_sync() return 0 immediately and runs
mtk_afe_fe_startup() while clocks are still off.

[Severity: Medium]
Can unbinding mt8192-audio before deferred resume finishes invoke
mt8192_afe_runtime_suspend() a second time?

Because mtk_afe_suspend() calls mt8192_afe_runtime_suspend() while
leaving runtime PM active and snd_soc_resume() defers component resume
to card->deferred_resume_work, afe->suspended can still be true when
mt8192_afe_pcm_dev_remove() runs:

sound/soc/mediatek/mt8192/mt8192-afe-pcm.c:mt8192_afe_pcm_dev_remove() {
	if (!pm_runtime_status_suspended(&pdev->dev))
		mt8192_afe_runtime_suspend(&pdev->dev);
}

Without checking afe->suspended, mt8192_afe_pcm_dev_remove() calls
mt8192_afe_runtime_suspend() again while clocks are already off and
regmap is cache-only, causing unbalanced clk_disable_unprepare() calls
and a 1-second poll timeout on AFE_DAC_MON.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aries-audi=
o-v3-0-d756b6ec56c3@yahoo.com?part=3D3
