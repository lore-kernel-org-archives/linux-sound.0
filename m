Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156375;
	b=k/wxGnEwVvBO5nnqrild53Y8kAjXp7o5nXB2Y1UIQqIcBQXptMpYE2nETx83Lpqixlrj
	 eQFVbemQ59ylp9IAaqVb4IJq+BmiwOxotZCNTZLCIHusMft5arIouexWq/FS1B30UGZ/1
	 PMrBIvulLUxzHA6ksTSEfMUlsbE1E6pcN0N6dJFvtFLphp1rKb0ZPnZw3hiOQFUJiGmsY
	 0Yj1mZ7vVa7ETaILQPKhA188yjgY43mzquwJmVhJ8barJsxyfZvodoCVun7JTBX8N1Y09
	 SCeUBjAkrTFJGkOCRS7rbkI6Sw7yeDIMgHd4DR24KP7tYmr3TFSXZmqjBQmkMMecvTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i4WidzZMxY3mhb4PvrUo3BBHGk49wTKyWcy6elHl/FQ=;
	b=j2o6ATrMIlfpB4vxbf+PF3asEyz28ugBkOIlx8/miJGDK1fNuyhgdA6emVCuftSH28IA
	 YOhepcVJWIJzd2nR2WSK2lsKt8gSHBk9YGp/nG44X9OcC+eckPlguIHLbf5Pj1iYK+Iga
	 g6WvPxnreqEqHpwZiTgyLl53e5QHVv7cozaUJ3Sm5fa7/TnQRQxFcAZ9o4UOb365ODPZw
	 lwe0nUfXtFUHmxY87b5hHxRD6L9HxQTwACU57IWK8qprM6BdbBJ9J4OeyS5uro5g0CrwL
	 KiykwsoRfl4lkO0jkKE+Nd+PBWzhd0U2zXnhq271oNJwwddYquzDR7ts8em5VMmfJYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTKYM556;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAB0606A6AA;
	Sun, 13 Dec 2026 10:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTKYM556
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A02A1F0156F;
	Sun, 13 Dec 2026 10:06:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797156375;
	bh=i4WidzZMxY3mhb4PvrUo3BBHGk49wTKyWcy6elHl/FQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NTKYM556jiXFRoYL/4R6OdZbLz8yY2IodRuAV1yyRiGhTpZLag4bjkwPz/wUCWm5B
	 5+8uHEOIwAMsk2Wkb8nli1I9zk5kOnJTeC3xVJEKTDVrnEYpcL250l0dXb70BS1/h5
	 rap8u+vog2F+vwR24qPsS4AHcNzSnoPHOPrxZMQEHpfb+ScNySQQ9Uu+aonkgJju4U
	 1c5F3gH2mnqS2qaydx4+rZg+rdrd47Q6ZgFtpR6saxDV4OA0oICxvGgg8pJRIx2jtJ
	 2u7iHraTOLg4OpXGqBp1EsZqK3wSjarQDF+roAFaGKWeSYZoMGnZu4FWAeYloxcPr0
	 LMXPdAg49wQOg==
Message-ID: <sashiko-outbox-266600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/11] ASoC: mediatek: mt8192: Add MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-audio-v1-8-686258d9d0d8@yahoo.com>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
 <20261213-aries-audio-v1-8-686258d9d0d8@yahoo.com>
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
Date: Sun, 13 Dec 2026 10:06:14 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] ASoC: mt8192: unclocked and duplicate MMIO regcache init on
  MT6983 probe
- [High] ASoC: mediatek: mt8192: unzeroed audio SRAM tail exposed to
  mmap() on MT6983
- [Medium] ASoC: mt8192: AUDIO_TOP_CON0 RMW race with parent syscon
  regmap
- [Medium] ASoC: mediatek: mt8192: mismatched DAPM widgets for MTKAIF v4
  RX enable/disable
- [Medium] ASoC: mediatek: mt6983_afe_pcm_new() allows silent DDR
  fallback on VUL12
- [Low] ASoC: mediatek: mt8192: MTKAIF v4 hardcodes 48 kHz and writes
  legacy RX_CFG0
- [Low] ASoC: mediatek: mt8192: late of_gen_pool_get() repeats probe
  work on defer
- [Low] ASoC: mediatek: mt8192: duplicate
  MT6983_AFE_ADDA_MTKAIF_SYNCWORD_CFG macro
--

commit 108c7983dfc47b89edc0e9a2fca26c7e0d9aea09
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: mt8192: Add MT6983

This commit adds MT6983 SoC support to the mt8192 AFE driver, using a
private MMIO regmap, MTKAIF v4 ADDA uplink configuration, and audio SRAM
buffers for VUL12 capture.

> diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/media=
tek/mt8192/mt8192-afe-pcm.c
> index 98805beeae74f..08f9d1e03fdab 100644
> --- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c

[ ... ]

> @@ -2161,6 +2166,14 @@ static const dai_register_cb dai_register_cbs[] =
=3D {
>  	mt8192_dai_memif_register,
>  };
> =20
> +static const struct mt8192_afe_data mt6983_afe_data =3D {
> +	.memif_enable_reg =3D AFE_AGENT_ON,
> +	.max_register =3D AFE_AGENT_ON_CLR,
> +	.has_etdm =3D true,
> +	.mtkaif_v4 =3D true,
> +	.own_regmap =3D true,
> +};

[Severity: High]
Does setting own_regmap here cause unclocked MMIO reads during probe?

In mt8192_afe_pcm_dev_probe(), devm_regmap_init_mmio() is called with
REGCACHE_FLAT and num_reg_defaults_raw set to AFE_AGENT_ON_CLR before
pm_runtime_resume_and_get() enables the audio power domain and clocks.
__regmap_init() immediately runs regcache_init() -> regcache_hw_init(),
which falls back to per-register MMIO reads across the AFE register space
while clocks are still off, risking an SError or bus hang on cold boot.

Shortly after, regmap_reinit_cache() tears down that cache and repeats the
same 27,680-byte allocation and full hardware readback.  Initializing the
MMIO regmap with REGCACHE_NONE and num_reg_defaults_raw =3D 0 before
pm_runtime_resume_and_get() would leave a single clocked readback in
regmap_reinit_cache().

[Severity: Medium]
Can setting own_regmap cause a read-modify-write race on AUDIO_TOP_CON0
with the parent audsys clock controller?

devm_regmap_init_mmio() creates a private spinlock separate from the
parent syscon regmap's spinlock.  Since AUDIO_TOP_CON0 is volatile and
also holds CCF clock gates updated through the parent syscon regmap,
mt8192_afe_runtime_resume() can clobber a concurrent gate update:

CPU0                                  CPU1
mt8192_afe_runtime_resume()           mtk_cg_set_bit_no_setclr()
  regmap_update_bits(afe->regmap,       regmap_set_bits(syscon,
                     AUDIO_TOP_CON0,                    AUDIO_TOP_CON0,
                     ...)                               ...)
    lock(&afe_regmap->spinlock)           lock(&syscon->spinlock)
    read AUDIO_TOP_CON0                   read AUDIO_TOP_CON0
                                          write AUDIO_TOP_CON0
                                          unlock(&syscon->spinlock)
    write AUDIO_TOP_CON0 <-- clobbers CPU1's clock-gate bit
    unlock(&afe_regmap->spinlock)

That leaves hardware clock-gate state out of sync with CCF.  Updating
AUDIO_TOP_CON0 through the parent syscon regmap would serialize both sides
on the same spinlock.

> @@ -2173,11 +2186,26 @@ static void mt8192_afe_iounmap(void *base)
>  	iounmap(base);
>  }
> =20
> +static int mt6983_afe_pcm_new(struct snd_soc_component *component,
> +			      struct snd_soc_pcm_runtime *rtd)
> +{
> +	struct mtk_base_afe *afe =3D snd_soc_component_get_drvdata(component);
> +	struct snd_pcm_substream *capture =3D rtd->pcm->streams[SNDRV_PCM_STREA=
M_CAPTURE].substream;
> +
> +	/* VUL12 needs audio SRAM until DDR capture is available. */
> +	if (capture && snd_soc_rtd_to_cpu(rtd, 0)->id =3D=3D MT8192_MEMIF_VUL12)
> +		return snd_pcm_set_managed_buffer(capture, SNDRV_DMA_TYPE_DEV_IRAM,
> +						  afe->dev, SZ_32K, SZ_64K);
> +
> +	return mtk_afe_pcm_new(component, rtd);
> +}

[Severity: High]
Does using SNDRV_DMA_TYPE_DEV_IRAM here expose unzeroed audio SRAM to
userspace via mmap()?

snd_dma_iram_alloc() allocates SRAM with gen_pool_dma_alloc_align(), which
does not zero the pages.  On a non-page-aligned capture buffer size (for
example, 288 bytes), mtk_afe_fe_hw_params() only zeroes runtime->dma_bytes
while snd_pcm_mmap_data() -> snd_dma_iram_mmap() maps the full
PAGE_ALIGN(runtime->dma_bytes) range into userspace.

An unprivileged user with access to the capture PCM device can read up to
PAGE_SIZE - 16 stale bytes per page from the audio SRAM pool, leaking
prior capture audio or data from other SRAM users.

[Severity: Medium]
Can VUL12 silently fall back to non-working DDR here?

snd_dma_iram_alloc() is opportunistic: when gen_pool_dma_alloc_align()
fails, it changes dmab->dev.type to SNDRV_DMA_TYPE_DEV and allocates from
DDR instead of returning -ENOMEM.  If root resizes the buffer via
/proc/asound/.../prealloc (up to the 64 KiB max),
snd_pcm_lib_preallocate_proc_write() allocates the new buffer before
freeing the existing 32 KiB SRAM buffer, so a 64 KiB SRAM pool runs out of
space and permanently overwrites substream->dma_buffer.dev.type with
SNDRV_DMA_TYPE_DEV.

The same silent fallback happens if the DT iram pool is smaller than
32 KiB at probe time, or if preallocate_dma=3D0 allows dynamic allocation
larger than the pool.  Using snd_pcm_set_fixed_buffer() or checking the
gen_pool size and verifying the allocated buffer stays
SNDRV_DMA_TYPE_DEV_IRAM would avoid broken capture without an error.

[ ... ]

> @@ -2357,9 +2385,22 @@ static int mt8192_afe_pcm_dev_probe(struct platfor=
m_device *pdev)
>  	afe->runtime_resume =3D mt8192_afe_runtime_resume;
>  	afe->runtime_suspend =3D mt8192_afe_runtime_suspend;
> =20
> +	if (afe_priv->data->has_etdm && of_property_present(dev->of_node, "iram=
")) {
> +		struct snd_soc_component_driver *iram_platform;
> +
> +		if (!of_gen_pool_get(dev->of_node, "iram", 0))
> +			return -EPROBE_DEFER;
> +
> +		iram_platform =3D devm_kmemdup(dev, platform, sizeof(*platform), GFP_K=
ERNEL);
> +		if (!iram_platform)
> +			return -ENOMEM;
> +		iram_platform->pcm_new =3D mt6983_afe_pcm_new;
> +		platform =3D iram_platform;
> +	}

[Severity: Low]
Could this of_gen_pool_get() check move earlier in
mt8192_afe_pcm_dev_probe()?

Checking for -EPROBE_DEFER right before devm_snd_soc_register_component()
means hardware reset, regmap and cache initialization, IRQ registration,
and all sub-DAI allocations are torn down and repeated if the SRAM
provider probes later.

> diff --git a/sound/soc/mediatek/mt8192/mt8192-dai-adda.c b/sound/soc/medi=
atek/mt8192/mt8192-dai-adda.c
> index d4074e9142b54..12dd531eb99ad 100644
> --- a/sound/soc/mediatek/mt8192/mt8192-dai-adda.c
> +++ b/sound/soc/mediatek/mt8192/mt8192-dai-adda.c
> @@ -38,6 +38,15 @@ enum {
> =20
>  #define SDM_AUTO_RESET_THRESHOLD 0x190000
> =20
> +#define MT6983_AFE_ADDA_MTKAIFV4_RX_CFG0		0x07c4
> +#define MT6983_AFE_ADDA_MTKAIF_SYNCWORD_CFG	0x0e14
> +#define MT6983_MTKAIF_RX_ADDA_EN			BIT(9)
> +#define MT6983_MTKAIF_RX_PROTOCOL3		BIT(11)
> +#define MT6983_MTKAIF_RX_48KHZ			(5 << 4)
> +#define MT6983_MTKAIF_RX_FOUR_CHANNELS		BIT(1)
> +#define MT6983_MTKAIF_RX_EN			BIT(0)
> +#define MT6983_MTKAIF_MISO1_SYNC_DISABLE		BIT(15)

[Severity: Low]
MT6983_AFE_ADDA_MTKAIF_SYNCWORD_CFG duplicates
AFE_ADDA_MTKAIF_SYNCWORD_CFG (0x0e14) from mt8192-reg.h, which is already
used in this file.

[ ... ]

> @@ -220,6 +229,14 @@ static int mtk_adda_ul_event(struct snd_soc_dapm_wid=
get *w,
>  	int mtkaif_dmic =3D afe_priv->mtkaif_dmic;
>  	int ret;
> =20
> +	if (afe_priv->data->mtkaif_v4) {
> +		if (event =3D=3D SND_SOC_DAPM_POST_PMD)
> +			return regmap_clear_bits(afe->regmap,
> +						 MT6983_AFE_ADDA_MTKAIFV4_RX_CFG0,
> +						 MT6983_MTKAIF_RX_EN);
> +		return 0;
> +	}

[Severity: Medium]
Are MT6983_MTKAIF_RX_EN enable and disable attached to mismatched DAPM
widgets?

mtk_adda_mtkaif_cfg_event() sets MT6983_MTKAIF_RX_EN on PRE_PMU for both
ADDA_MTKAIF_CFG and ADDA6_MTKAIF_CFG, while clearing it only happens here
in mtk_adda_ul_event() on ADDA Capture Enable POST_PMD.  ADDA CH34 Capture
uses ADDA6_MTKAIF_CFG without ADDA Capture Enable, so stopping it leaves
MT6983_MTKAIF_RX_EN stuck on, and stopping ADDA Capture or AP DMIC Capture
while ADDA CH34 Capture is active clears MT6983_MTKAIF_RX_EN prematurely.

Returning early here also skips the 125 us POST_PMD drain delay before
ADDA Enable powers down and bypasses the PRE_PMU DMIC setup for AP DMIC
Capture.

[ ... ]

> @@ -352,6 +371,21 @@ static int mtk_adda_mtkaif_cfg_event(struct snd_soc_=
dapm_widget *w,
>  	int delay_data;
>  	int delay_cycle;
> =20
> +	if (event =3D=3D SND_SOC_DAPM_PRE_PMU &&
> +	    afe_priv->data->mtkaif_v4) {
> +		unsigned int rx =3D MT6983_MTKAIF_RX_ADDA_EN | MT6983_MTKAIF_RX_PROTOC=
OL3 |
> +				  MT6983_MTKAIF_RX_48KHZ | MT6983_MTKAIF_RX_FOUR_CHANNELS |
> +				  MT6983_MTKAIF_RX_EN;
> +		int ret;
> +
> +		/* Only the first MTKAIF data line is used: don't sync on the second */
> +		ret =3D regmap_set_bits(afe->regmap, MT6983_AFE_ADDA_MTKAIF_SYNCWORD_C=
FG,
> +				      MT6983_MTKAIF_MISO1_SYNC_DISABLE);
> +		if (ret)
> +			return ret;
> +		return regmap_write(afe->regmap, MT6983_AFE_ADDA_MTKAIFV4_RX_CFG0, rx);
> +	}

[Severity: Low]
Should MT6983_AFE_ADDA_MTKAIFV4_RX_CFG0 derive its sample rate from
hw_params instead of hardcoding 48 kHz?

mtk_dai_adda_driver still advertises 8 kHz through 192 kHz for ADDA
capture, so any machine driver without an external 48 kHz constraint will
program AFE_ADDA_UL_SRC_CON0 to the requested rate while MTKAIF v4 stays
at 48 kHz.  In addition, mtk_dai_adda_hw_params() unconditionally writes
the legacy MT8192 register AFE_ADDA_MTKAIF_RX_CFG0 even when mtkaif_v4 is
set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-audi=
o-v1-0-686258d9d0d8@yahoo.com?part=3D8
