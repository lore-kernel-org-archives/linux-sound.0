Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993140;
	b=K2sgmso1FbrmT62+58bOQgEUWFdIsxbuAhc0EEC+fA6cM3owL9My6fXQt3SUEBcnUBpV
	 cRwsJVf83fNsRGWqScR593SRm5APd5diw5WowZOir+zvrvyeCP4vG2Q62vSH0XrIrZJtc
	 jyDUhcB/hdQqOCY3haz+TWNhNOAISzc2pjbsBdGOXn0wBe7O4gDu8a7O7+wcnbKrZOaZl
	 zqXyWYN1NGDeLbRr30iDoElfqXW5CRw6aDnIA2jcjq0DFivV6/CpDiWFKkylwUCEgSCSC
	 NPuD15IwUCxX4C+wmKgtQey0TxuPk0wf7wQmotbPxJTgfz+xUq1HfpgSD4jyLrx3UZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993140;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2MfxfyXKTzjTmcrf0ZDLYrgCIQ3+fiPnesZ7CkDTpIY=;
	b=yU+pCXIXtG7dyCodbNZkG1lWbbI/jbUovdvbIAbuXRqGe/xgu3TnsPz8cYGSsijuwr4N
	 nGm24skPxxjpAlZZwJ0eYN1erqdIFfAFUv3CsdjBDCg4+gRSQRiIRfk5+71JfNGcu3BPz
	 soZacIlKowPazExccz+0HFxWyGcgbWr1Heywb2y30iOGgmP7dMMlu95Gnxh3PvdZFEiaE
	 SUyOiVBm3wq7i2QQxoWa3Lq3IyaHuL8MkvWi/01d6gst5PD/ASGb9flhicBc3PYA6i+XA
	 sAI9aLdO6ZeIwcbhQzFrf28g71rBzEeuYlhpHtRzOxIACsq6foZN3TTYyVIft55l/RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLEUKhiz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1497606A331
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 12:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLEUKhiz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC6B31F0092B;
	Fri, 11 Dec 2026 12:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796993140;
	bh=2MfxfyXKTzjTmcrf0ZDLYrgCIQ3+fiPnesZ7CkDTpIY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GLEUKhizl6uZdtZ66sVAJqikU6F247OIFS5EgE8r2MA35HTsyy6XVelW0Wtm1okQW
	 kTllVQAQ8zHeER4NkM3ty/KqXPUtSpkuRVRWgYzAq39+yVqIEOLwNceuKia9eRc0cW
	 Zq69TVM7j1KLGmFzdpDbkbeA6HoQ6lPv2p0MQeRusl0L1E0zAW4EKTIfegxAy8Ms7m
	 jOAkbLVRMekhvTfx4PJrfFv4+PNH7QSX+8WorgmsCUDmIbYTKyd06tAUDHYecfo9pb
	 HMU44t8+bm5hDtO69kDKMBPZ3JHRger5bq2JNp5JhxFtS+WVgMRrlrt2x5kLk7vfno
	 7Z3pmjZd/bj9g==
Message-ID: <sashiko-outbox-263428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/15] ASoC: mediatek: mt8901: add probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211100320.55882-13-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
 <20261211100320.55882-13-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 12:45:39 +0000

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [Critical] ASoC: mediatek: mt8901: runtime UAF from missing sync_stop
  for threaded IRQ
- [High] ASoC: mediatek: mt8901: substream UAF on unbind before threaded
  IRQ free
- [Medium] ASoC: mediatek: mt8901: dangling memif->substream UAF with
  const_irq
- [Medium] ASoC: mediatek: mt8901: unmasking AFE IRQs before probe with
  NULL substream
- [Medium] ASoC: mediatek: mt8901: AFE clocks and IRQ masks not disabled
  on error/remove
- [Medium] ASoC: mediatek: mt8901: omitted agent_disable_reg writes
  AUDIO_TOP_CON0
- [Medium] ASoC: mediatek: mt8901: probe unmasks IRQs with no NULL
  substream check
- [Medium] ASoC: mediatek: mt8901: unlocked read-toggle race in
  mt8901_afe_irq_clear()
- [Medium] ASoC: mediatek: mt8901: NO_PERIOD_WAKEUP ignored in
  mt8901_afe_fe_trigger()
- [Medium] ASoC: mediatek: mt8901: unlocked concurrent access to
  memif_priv->domain
- [Medium] ASoC: mediatek: mt8901: order-4 GFP_ATOMIC alloc and MMIO
  sweep in probe
- [Medium] ASoC: mediatek: mt8901: APLL tuners left disabled and
  misordered at probe
- [Low] ASoC: mediatek: mt8901: unused-but-set afe_priv in
  mt8901_afe_pcm_dev_probe()
- [Low] ASoC: mediatek: mt8901: duplicate dev_err_probe() without
  newline in probe
--

commit 3f1b5e378887b016da0b9a09bd3764f104138bf0
Author: Trevor Wu <trevor.wu@mediatek.com>

ASoC: mediatek: mt8901: add probe

This commit adds the PCM hardware description, memif and IRQ sample rate
callbacks, AFE main clock enablement, and the ACPI platform driver probe
for the MT8901 AFE.

> diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c b/sound/soc/media=
tek/mt8901/mt8901-afe-pcm.c
> index a4691f5ddc5d5..2f4f73c2c44cb 100644
> --- a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c

[ ... ]

> @@ -48,6 +56,21 @@ struct mtk_dai_memif_priv {
>  	unsigned int maxlen;
>  };
> =20
> +static const struct snd_pcm_hardware mt8901_afe_hardware =3D {
> +	.info =3D SNDRV_PCM_INFO_MMAP |
> +		SNDRV_PCM_INFO_INTERLEAVED |
> +		SNDRV_PCM_INFO_MMAP_VALID |
> +		SNDRV_PCM_INFO_NO_PERIOD_WAKEUP,

[Severity: Medium]
Should mt8901_afe_hardware advertise SNDRV_PCM_INFO_NO_PERIOD_WAKEUP when
mt8901_afe_fe_trigger() ignores runtime->no_period_wakeup?

On SNDRV_PCM_TRIGGER_START and SNDRV_PCM_TRIGGER_RESUME,
mt8901_afe_fe_trigger() unconditionally configures and enables the period
IRQ.  Userspace requesting SNDRV_PCM_HW_PARAMS_NO_PERIOD_WAKEUP will still
get period interrupts and threaded IRQ wakeups on every period.  Either
drop SNDRV_PCM_INFO_NO_PERIOD_WAKEUP or skip enabling the IRQ when
runtime->no_period_wakeup is set.

[ ... ]

> @@ -1736,3 +1783,140 @@ static int mt8901_afe_init_regs(struct mtk_base_a=
fe *afe)
>  	return regmap_multi_reg_write(afe->regmap,
>  				      init_regs, ARRAY_SIZE(init_regs));
>  }
> +
> +static int mt8901_afe_pcm_dev_probe(struct platform_device *pdev)
> +{
> +	struct mtk_base_afe *afe;
> +	struct mt8901_afe_private *afe_priv;

[ ... ]

> +	afe->platform_priv =3D devm_kzalloc(dev, sizeof(*afe_priv),
> +					  GFP_KERNEL);
> +	if (!afe->platform_priv)
> +		return -ENOMEM;
> +
> +	afe_priv =3D afe->platform_priv;

[Severity: Low]
Is afe_priv needed in mt8901_afe_pcm_dev_probe()?  It is assigned here and
never read afterward, which triggers -Wunused-but-set-variable under W=3D1.

[ ... ]

> +	for (i =3D 0; i < afe->memif_size; i++) {
> +		afe->memif[i].data =3D &memif_data[i];
> +		afe->memif[i].irq_usage =3D mt8901_afe_memif_const_irqs[i];
> +		afe->memif[i].const_irq =3D 1;
> +		afe->irqs[afe->memif[i].irq_usage].irq_occupyed =3D true;
> +	}

[Severity: Medium]
Does wiring memif_data here cause mtk_afe_fe_startup() and
mtk_afe_fe_shutdown() to clobber bit 0 of AUDIO_TOP_CON0?

MT8901_MEMIF_DL(n), MT8901_MEMIF_UL(n), and MT8901_AFE_MEMIF_DL_24CH_0
omit .agent_disable_reg =3D -1, leaving it zero-initialized to 0
(AUDIO_TOP_CON0).  Because mtk_regmap_update_bits() only skips negative
register offsets, opening or closing any of those 13 memifs clears or sets
bit 0 of AUDIO_TOP_CON0.

Similarly, MT8901_MEMIF_VUL_CM(n) omits .domain_reg =3D -1, causing
mt8901_memif_set_domain() to perform spurious volatile regmap reads of
AUDIO_TOP_CON0 during hw_params.

[Severity: Medium]
Does setting const_irq =3D 1 leave memif->substream dangling after stream
close and ASoC card teardown?

mtk_afe_fe_startup() stores memif->substream =3D substream, while
mtk_afe_fe_shutdown() only clears it when const_irq is 0:

sound/soc/mediatek/common/mtk-afe-fe-dai.c:mtk_afe_fe_shutdown() {
	...
	if (!memif->const_irq) {
		mtk_dynamic_irq_release(afe, irq_id);
		memif->irq_usage =3D -1;
		memif->substream =3D NULL;
	}
	...
}

If the ASoC machine card is unbound while mt8901-audio remains bound,
snd_card_free() frees struct snd_pcm_substream while memif->substream
still points to it.  An AFE IRQ for that memif then passes the freed
pointer directly to snd_pcm_period_elapsed() in mt8901_afe_irq_handler(),
causing a use-after-free.

> +
> +	irq_id =3D platform_get_irq(pdev, 0);
> +	if (irq_id < 0)
> +		return dev_err_probe(dev, irq_id, "no irq found");

[Severity: Low]
Can this return irq_id directly?  platform_get_irq() already logs the
error via dev_err_probe(), and "no irq found" also omits a trailing
newline.

[ ... ]

> +	afe->regmap =3D devm_regmap_init_mmio(&pdev->dev, afe->base_addr,
> +					    &mt8901_afe_regmap_config);
> +	if (IS_ERR(afe->regmap))
> +		return PTR_ERR(afe->regmap);

[Severity: Medium]
Does mt8901_afe_regmap_config need REGCACHE_FLAT and num_reg_defaults_raw?

Because regmap_mmio sets fast_io =3D true, regcache_flat_init() allocates
41,016 bytes (order-4) with GFP_ATOMIC and regcache_init() allocates
~78 KB for ~9,700 register defaults, followed by ~9,700 individual MMIO
reads in regcache_hw_init() before mt8901_afe_enable_main_clock() has even
run.  Under memory fragmentation the order-4 GFP_ATOMIC allocation can
fail probe with -ENOMEM, and the mt8901 driver never uses regcache_sync()
or runtime PM.

> +
> +	/* always on clock */
> +	ret =3D mt8901_afe_enable_main_clock(afe);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D mt8901_afe_init_regs(afe);
> +	if (ret) {
> +		dev_err(dev, "afe init regs failed: %d\n", ret);
> +		return ret;
> +	}

[Severity: Medium]
Does mt8901_afe_init_regs() leave both APLL frequency tuners disabled and
run in the wrong order relative to mt8901_afe_enable_main_clock()?

mt8901_afe_init_regs() writes 0x332 to AFE_APLL1_TUNER_CFG and 0x374 to
AFE_APLL2_TUNER_CFG, leaving bit 0 (AUDIO_APLL_TUNER_CFG_ON) clear, and no
other code in mt8901 sets it.  In addition, mt8901_afe_enable_main_clock()
enables APLL1/APLL2/26M in AUDIO_ENGEN_CON0 before mt8901_afe_init_regs()
configures the tuners and AFE_MEMIF_CON0, reversing the sequence used by
sibling drivers such as mt8196.  Configuring AFE_MEMIF_CON0 and the tuner
registers and then setting AUDIO_APLL_TUNER_CFG_ON before enabling
AUDIO_ENGEN_CON0 would match the hardware sequence.

> +
> +	ret =3D devm_request_threaded_irq(dev, irq_id, NULL,
> +					mt8901_afe_irq_handler,
> +					IRQF_ONESHOT,
> +					"AFE_ISR_Handle", (void *)afe);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "could not request AFE IRQ\n");

[Severity: Medium]
Can requesting the IRQ right after mt8901_afe_init_regs() trigger
snd_BUG_ON(!substream) before any stream is opened?

mt8901_afe_init_regs() unmasks all 16 memif IRQs in AFE_IRQ_MCU_EN while
every memif->substream is still NULL.  If any IRQ bit is pending at probe
or a spurious interrupt arrives, mt8901_afe_irq_handler() calls
snd_pcm_period_elapsed(memif->substream) with no NULL check, hitting
snd_BUG_ON(!substream).

[Severity: Medium]
Does probe leave stale per-IRQ enables or pending status bits active from
firmware, warm reset, or a previous driver unbind?

mt8901_afe_init_regs() writes GENMASK(MT8901_AFE_MEMIF_NUM - 1, 0) to
AFE_IRQ_MCU_EN without first disabling AFE_IRQn_MCU_CFG0 or clearing
latched status in AFE_IRQn_MCU_CFG1.  If a hardware IRQ timer enable bit
remained set, mt8901_afe_irq_handler() clears status without disabling the
IRQ and hits snd_BUG_ON(!substream) on repeated spurious interrupts.

[Severity: Critical]
Can the preemptible threaded IRQ handler race with PCM stream close and
cause a use-after-free on struct snd_pcm_runtime?

mtk_afe_pcm_platform defines no .sync_stop callback and card->sync_irq is
not set, so snd_pcm_sync_stop() is a no-op during stream stop and close:

CPU0                                   CPU1
mt8901_afe_irq_handler()               snd_pcm_release_substream()
  reads AFE_IRQ_MCU_STATUS               snd_pcm_drop()
  snd_pcm_period_elapsed()               snd_pcm_sync_stop() (no-op)
    runtime =3D substream->runtime         ...
    (preempted)                          snd_pcm_detach_substream()
                                           substream->runtime =3D NULL
                                           snd_fasync_free(runtime->fasync)
                                           kfree(runtime)
    snd_kill_fasync(runtime->fasync, ...)
      <-- use-after-free

If CPU1 clears substream->runtime before CPU0 evaluates
snd_pcm_running(substream), CPU0 also hits a NULL pointer dereference on
substream->runtime->state.  Synchronizing the threaded IRQ in a .sync_stop
callback (or setting card->sync_irq) prevents snd_pcm_detach_substream()
from freeing runtime while the handler is in flight.

[Severity: Medium]
Can mt8901_afe_irq_clear() race between the threaded IRQ handler and
mt8901_afe_fe_trigger(STOP)?

mt8901_afe_irq_clear() toggles bit 31 of AFE_IRQn_MCU_CFG1 using two
separate regmap calls (regmap_read() then regmap_update_bits()) with no
lock held across the pair:

CPU0                                   CPU1
mt8901_afe_irq_handler()               mt8901_afe_fe_trigger(STOP)
  mt8901_afe_irq_clear()                 mt8901_afe_irq_disable()
    regmap_read(..., &val)                 mt8901_afe_irq_clear()
    (preempted)                              regmap_read(..., &val)
                                             regmap_update_bits(..., ~val)
    regmap_update_bits(..., ~val)
      <-- stale toggle overwrites CPU1

This can collapse two toggles into one or toggle bit 31 against a newly
restarted stream, causing missed IRQ clears or stuck interrupts.

> +
> +	ret =3D devm_snd_soc_register_component(dev, &mtk_afe_pcm_platform,
> +					      afe->dai_drivers,
> +					      afe->num_dai_drivers);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "err_platform\n");

[Severity: High]
Does devres LIFO teardown free struct snd_pcm_substream before freeing the
threaded IRQ on device unbind or removal?

Because devm_request_threaded_irq() runs before
devm_snd_soc_register_component() and mt8901_afe_pcm_driver has no .remove
callback, unbinding runs devm_component_release() -> snd_card_free()
before devm_irq_release() calls free_irq().  With const_irq =3D 1 leaving
memif->substream populated, an in-flight or newly fired
mt8901_afe_irq_handler() calls snd_pcm_period_elapsed(memif->substream) on
the freed substream, causing a use-after-free.  Registering the component
before the IRQ, or freeing the IRQ in a .remove callback, avoids this
ordering bug.

[Severity: Medium]
Is memif_priv->domain synchronized between the *_Domain_Sel kcontrol and
the PCM callbacks?

mt8901_memif_domain_sel_put() writes priv->domain under read-locked
controls_rwsem without checking stream state, while
mt8901_afe_fe_hw_params() and mt8901_afe_fe_trigger() read
memif_priv->domain without any shared lock.  Concurrent modification is a
data race and can leave the memif and channel merge programmed to one
clock domain while the IRQ generator runs in the other.

[ ... ]

> +static struct platform_driver mt8901_afe_pcm_driver =3D {
> +	.driver =3D {
> +		   .name =3D "mt8901-audio",
> +		   .acpi_match_table =3D ACPI_PTR(mt8901_afe_acpi_match),
> +	},
> +	.probe =3D mt8901_afe_pcm_dev_probe,
> +};

[Severity: Medium]
Are AUDIO_ENGEN_CON0 clocks and AFE_IRQ_MCU_EN masks left enabled on probe
error or driver removal?

mt8901_afe_pcm_dev_probe() enables AUDIO_ENGEN_CON0 via
mt8901_afe_enable_main_clock() and unmasks AFE_IRQ_MCU_EN via
mt8901_afe_init_regs(), but neither unwinds them on later probe failures
nor registers a devm cleanup action or .remove callback to disable them on
unbind.

Additionally, mt8901_afe_enable_afe_on() and
mt8901_afe_enable_main_clock() in mt8901-afe-clk.c discard the return
value of regmap_update_bits() and always return 0, making the error check
in probe dead code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211100320.5588=
2-1-trevor.wu@mediatek.com?part=3D12
