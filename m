Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402990;
	b=Vn5kY9O9nxRclXwmpfzRXujvu63gGl4bNPb4ZVR89S3c8P9A883Vtl8cT9XiufWAeJY3
	 iDBANOud2k2L+YGOYJV7ArcyZNDZLtciaIbKj+k2zlgv3bb+odgWt6RqtWqgSunJcHLTA
	 fA7UwBurqm89rjrV3SnujSIo3r3cN4u2Bmrd1913UDXF2CGI88mh6tav1stcwJDXNRb3o
	 mNOeMyf4x7V9wyC+l7qHSXRTrACILU9l9kkFMA31kLxKtUvXCrkEKldfnvGmP/QJIo/tG
	 6EmHdp38+m7AmqOl5juqMkurFALrB8m0KoQrB8ePuHOcPAARFPUmmPvFBSZZD6zvJBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=13xLLmLM+czS49rAjSC9TXj12IMvzqAxIKKGArikQZ4=;
	b=M+3u2XEwt/OkrpwVAwh4aWYDnzvkLECTvluI73AS4QHAp/XFdrYmRftVLaPgL2pH017J
	 IhVfUz0lX4xlpzS0unjSVxE/RhRiXt1O4eEyCHHL4StRYbsvPES+gd/26BRmwis6LVd4r
	 ACrDDdRkz48P0akHlquf8qTbeM0Zx63HSIGLQMurqYXNEUgTt13NZfSJfJ1zcTHnetFm+
	 BSTE1KB54V0ZCP8ybAlweXyS+dKlpwrEFJmUEQWroU8Ck+PNfm1p+9PxPuozBMiAHIfkt
	 fL+bnIrcb05Op95bbfqF+RBDT/Xt0NcMLWpmO+SW67L/isI7EejTgaKmUIcX84UqPzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiodAyjL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71706606A322;
	Fri,  4 Dec 2026 16:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiodAyjL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7089B1F000CE;
	Fri,  4 Dec 2026 16:49:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796402989;
	bh=13xLLmLM+czS49rAjSC9TXj12IMvzqAxIKKGArikQZ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oiodAyjLxnM2G7F8pT5VjYkYhO2B90cVMAQBHYZkH3MwwgLMEu9HStEiDddpOKQIg
	 fYwKBzUsgy09XzknYrqW/Aghyd6C8Ac0YHuPMfNCiT8at6GUjDWwUon3j3FnT64+64
	 VMOIhyZccWPuv2JNiq/YRXr97Ggqs4IG5aPE1NbHYq7o1vyyFRwSrFtN/5eaF5vP8H
	 BLqSchBQ4FeqPwoqdteWMmlxh2GOQFIoEevEGfIBVNSYQhtKN+4XdmkyZFAU0LBv2Z
	 NQOrzD3wmyWMvlnb43EVmNAWeULu4V7EymVlxTdxjIvxpIsq8aTcLcUTY7HPGzbxiw
	 CjR1jeyxKGp1Q==
Message-ID: <sashiko-outbox-250234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/19] ASoC: qcom: lpass: add support for optional
 WSA interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-topic-sm8650-el2-v3-9-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-9-8384ef0ac751@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 16:49:49 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ASoC: qcom: lpass: race between lpass_platform_wsaif_irq() and
  close()
- [Medium] ASoC: qcom: lpass: missing wsa_lpaif_map regcache sync on
  suspend/resume
- [Low] ASoC: qcom: lpass: missing regmap name in
  lpass_wsa_regmap_config
- [Low] ASoC: qcom: lpass: lpass_platform_wsa_hardware duplicates rxtx
  struct
--

commit be7127fbdf093a9c69f87b524efb6d872b0f934c
Author: Neil Armstrong <neil.armstrong@linaro.org>

ASoC: qcom: lpass: add support for optional WSA interface

This commit adds optional WSA LPAIF regmap, DMA control, IRQ, and PCM
platform support for the Qualcomm LPASS codec DMA driver.

> diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
> index 3089107442231..db7a0752edb2f 100644
> --- a/sound/soc/qcom/lpass-cpu.c
> +++ b/sound/soc/qcom/lpass-cpu.c

[ ... ]

> @@ -984,6 +1076,16 @@ static struct regmap_config lpass_va_regmap_config =
=3D {
>  	.cache_type =3D REGCACHE_FLAT,
>  };
> =20
> +static struct regmap_config lpass_wsa_regmap_config =3D {
> +	.reg_bits =3D 32,
> +	.reg_stride =3D 4,
> +	.val_bits =3D 32,
> +	.writeable_reg =3D lpass_wsa_regmap_writeable,
> +	.readable_reg =3D lpass_wsa_regmap_readable,
> +	.volatile_reg =3D lpass_wsa_regmap_volatile,
> +	.cache_type =3D REGCACHE_FLAT,
> +};

[Severity: Low]
Should lpass_wsa_regmap_config set .name (for example "lpass_wsa"), like
lpass_cpu_regmap_config and lpass_hdmi_regmap_config do?

Because drvdata->wsa_lpaif_map is registered on the same platform device as
the earlier unnamed drvdata->rxtx_lpaif_map, regmap_debugfs_init() collides
on the bare device name and fails with -EEXIST, leaving the WSA regmap
unexposed in debugfs when CONFIG_DEBUG_FS is enabled.

[ ... ]

> @@ -1143,6 +1254,18 @@ int asoc_qcom_lpass_cpu_platform_probe(struct plat=
form_device *pdev)
>  		if (IS_ERR(drvdata->va_lpaif_map))
>  			return PTR_ERR(drvdata->va_lpaif_map);
> =20
> +		if (drvdata->wsa_enable) {
> +			lpass_wsa_regmap_config.max_register =3D LPAIF_CDC_WSA_WRDMAPER_REG(v=
ariant,
> +						variant->wsa_wrdma_channels +
> +						variant->wsa_wrdma_channel_start,
> +						LPASS_CDC_DMA_WSA_TX0);
> +
> +			drvdata->wsa_lpaif_map =3D devm_regmap_init_mmio(dev, drvdata->wsa_lp=
aif,
> +								       &lpass_wsa_regmap_config);
> +			if (IS_ERR(drvdata->wsa_lpaif_map))
> +				return PTR_ERR(drvdata->wsa_lpaif_map);
> +		}

[Severity: Medium]
Does drvdata->wsa_lpaif_map need to be handled in
lpass_platform_pcmops_suspend() and lpass_platform_pcmops_resume() alongside
lpaif_map and hdmiif_map?

lpass_wsa_regmap_config uses REGCACHE_FLAT and lpass_platform_wsa_hardware
advertises SNDRV_PCM_INFO_RESUME, so resuming a suspended stream runs
TRIGGER_RESUME without re-running prepare().  If the WSA LPAIF loses state
across suspend, DMA base, buffer, and period registers are never restored.

For a stream left in PREPARED state across suspend, the unsynced flat cache
can also return a stale cached dmactl->enable value and cause
regmap_fields_write() to skip writing to hardware.

> diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platf=
orm.c
> index 7dfcae4e6fdaa..902c13c6f2e66 100644
> --- a/sound/soc/qcom/lpass-platform.c
> +++ b/sound/soc/qcom/lpass-platform.c
> @@ -97,6 +97,30 @@ static const struct snd_pcm_hardware lpass_platform_va=
_hardware =3D {
>  	.fifo_size		=3D	0,
>  };
> =20
> +static const struct snd_pcm_hardware lpass_platform_wsa_hardware =3D {
> +	.info			=3D	SNDRV_PCM_INFO_MMAP |
> +					SNDRV_PCM_INFO_MMAP_VALID |
> +					SNDRV_PCM_INFO_INTERLEAVED |
> +					SNDRV_PCM_INFO_PAUSE |
> +					SNDRV_PCM_INFO_RESUME,
> +	.formats		=3D	SNDRV_PCM_FMTBIT_S16 |
> +					SNDRV_PCM_FMTBIT_S24 |
> +					SNDRV_PCM_FMTBIT_S32,
> +	.rates			=3D	SNDRV_PCM_RATE_8000_192000,
> +	.rate_min		=3D	8000,
> +	.rate_max		=3D	192000,
> +	.channels_min		=3D	1,
> +	.channels_max		=3D	8,
> +	.buffer_bytes_max	=3D	LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE,
> +	.period_bytes_max	=3D	LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE /
> +						LPASS_PLATFORM_PERIODS,
> +	.period_bytes_min	=3D	LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE /
> +						LPASS_PLATFORM_PERIODS,
> +	.periods_min		=3D	LPASS_PLATFORM_PERIODS,
> +	.periods_max		=3D	LPASS_PLATFORM_PERIODS,
> +	.fifo_size		=3D	0,
> +};

[Severity: Low]
Can WSA reuse lpass_platform_rxtx_hardware directly instead of duplicating
it?  Every field in lpass_platform_wsa_hardware is identical to
lpass_platform_rxtx_hardware, including the LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE
buffer and period sizes.

[ ... ]

> @@ -1117,6 +1235,35 @@ static irqreturn_t lpass_platform_vaif_irq(int irq=
, void *data)
>  	return IRQ_HANDLED;
>  }
> =20
> +static irqreturn_t lpass_platform_wsaif_irq(int irq, void *data)
> +{
> +	struct lpass_data *drvdata =3D data;
> +	const struct lpass_variant *v =3D drvdata->variant;
> +	unsigned int irqs;
> +	irqreturn_t rv;
> +	int chan;
> +
> +	rv =3D regmap_read(drvdata->wsa_lpaif_map,
> +			 LPAIF_WSA_IRQSTAT_REG(v, LPAIF_IRQ_PORT_HOST), &irqs);
> +	if (rv) {
> +		pr_err("error reading from wsa irqstat reg: %d\n", rv);
> +		return IRQ_NONE;
> +	}
> +
> +	/* Handle per channel interrupts */
> +	for (chan =3D 0; chan < LPASS_MAX_CDC_DMA_CHANNELS; chan++) {
> +		if (irqs & LPAIF_IRQ_ALL(chan) && drvdata->wsa_substream[chan]) {
> +			rv =3D lpass_dma_interrupt_handler(
> +						drvdata->wsa_substream[chan],
> +						drvdata, chan, irqs);
> +			if (rv !=3D IRQ_HANDLED)
> +				return rv;
> +		}
> +	}
> +
> +	return IRQ_HANDLED;
> +}

[Severity: High]
Can lpass_platform_wsaif_irq() race with lpass_platform_pcmops_close() and
cause a use-after-free of substream->runtime?

lpass_platform_pcmops_trigger(STOP) only masks the interrupt, and neither
lpass_platform_pcmops_close() nor a .sync_stop callback calls
synchronize_irq(drvdata->wsaif_irq) before snd_pcm_detach_substream() frees
runtime:

CPU0                                    CPU1
lpass_platform_wsaif_irq()              snd_pcm_release_substream()
  load drvdata->wsa_substream[chan]       lpass_platform_pcmops_trigger(STO=
P)
                                          lpass_platform_pcmops_close()
                                            drvdata->wsa_substream[ch] =3D =
NULL
                                          snd_pcm_detach_substream()
                                            kfree(runtime)
  lpass_dma_interrupt_handler(...)
    snd_pcm_period_elapsed(substream)
      ... dereference runtime           <-- use-after-free

In addition, drvdata->wsa_substream[chan] is read twice without locking or
READ_ONCE(), so clearing it between the check and the call can pass NULL to
lpass_dma_interrupt_handler() and trigger a NULL pointer dereference in
hardirq context.

Calling synchronize_irq(drvdata->wsaif_irq) after clearing the slot in
lpass_platform_pcmops_close() (or implementing .sync_stop) and loading the
substream pointer once with READ_ONCE() would close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-topic-sm86=
50-el2-v3-0-8384ef0ac751@linaro.org?part=3D9
