Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991184;
	b=0ICxH2UEMARFsuTUKF6r7GphvP6NhTJP7TOiy9pElQhafjEAmrEBciafZ3ewQC2+a4wX
	 mzjyb9PTjTuQMHvPKqD3JuhfRwcZU/9yi5Dx172Xi8uYle6p0ygINFYMN09V7+hmCkdqS
	 26LKnF0w6glpCMEYZ0s/mQHv7W32LZfK6Hy9y4ZxAwKbWC6wwcymgH4CaSTsUwh/Od70Q
	 laJl8c+2oziOBTW7gZ+RLFJqMorLKYtNX8IF9Vcs5wc1YU0Rc1iYUNwO0N9AuWFhXTuCU
	 3mpBfvpEoYR2fC0oFs302ewIYWZNcwnS7J/vN6Xyd+qjfSn+tGW7KCRkTYZgY9XBX3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iwqLcQW6RjZkxESB4qldsCVYe06k9cBluguhPTZIAm8=;
	b=pgQ8iAiKzpAbyGS/SPy91Pz9GQeQMZ5ygC5ZXjWR0oAgeSJDKhUkuuiaGMo0/57H8sbX
	 nXEV1EwOf/wk4FikIqvthagHdi9iprkIqIaKNV309+bm4LkR1JuCopg2EmWcPZz/cUqdI
	 nNu7HmRvd0KCI6S5IrgljOSlvWdibPZnZbe0m3dGlU0qVpY8HAliPvvSTFzA6fMPMxg0U
	 79ODQOoH/37Prd1+PXPQeEF74lU9kYdQsIUjec7eD/Yp9OQqVEZgZ2nphADu3yvvEf2IU
	 XgQA6uPG89ML3fqZJX4xdDjxSh7O0kZekgkTxshWyaiL73yfylLZGk2TL9mtJHJAxQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKEHB2yZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB04606A336
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 12:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKEHB2yZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75521F0092B;
	Fri, 11 Dec 2026 12:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991183;
	bh=iwqLcQW6RjZkxESB4qldsCVYe06k9cBluguhPTZIAm8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FKEHB2yZKCp+jeRREEJi8XW9fNzpUa9G74jGdd/Vy2ajOIO/UE98Qw3H9DkY5/5Ml
	 eDPlkp+0hC3sIpXjC2uCkt+DkfhJ8N/0kJmtIysxyvkprjJLKv1EQYLHuPFQYKBhiD
	 pUR9Y8I45RIqDdshysqw8XALhHDLN5hXDCegd2K2KFaUZ6QIWxmoxHOyAVe5wJpvFw
	 QmtclzbM1XHOsUKrRFC3rKwZyLhDCM1DENjgIS5o7U5OWvvA9ESozO92CanpVoIcr7
	 UcbF5oAI+PC32o9B16M3BXb2E+WHFV6Cluxi875OCcJwvLZzuCQNdOsll/aah3z6hC
	 EH0ZlFPcSx+wQ==
Message-ID: <sashiko-outbox-263352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/15] ASoC: mediatek: mt8901: add memif data, regmap
 and IRQ handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211100320.55882-11-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
 <20261211100320.55882-11-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 12:13:03 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] ASoC: mt8901: omitted agent_disable_reg corrupts AUDIO_TOP_CON0
- [High] ASoC: mt8901: missing IRQ sync on PCM close in
  mt8901_afe_irq_handler()
- [Medium] ASoC: mt8901: mt8901_afe_irq_handler() misses NULL check and
  IRQ_NONE
- [Medium] ASoC: mediatek: mt8901: unconditional IRQ_HANDLED in
  mt8901_afe_irq_handler()
- [Medium] ASoC: mediatek: mt8901: unsynchronized memif_priv->domain
  access across paths
- [Medium] ASoC: mt8901: REGCACHE_FLAT triggers order-4 GFP_ATOMIC and
  MMIO hole reads
- [Low] ASoC: mt8901: missing .domain_reg =3D -1 in MT8901_MEMIF_VUL_CM
- [Low] ASoC: mediatek: mt8901: mt8901_is_volatile_reg() omits hardware
  monitor regs
--

commit 3e474dd105da88cf29dd05f630be61f7d85a16b6
Author: Trevor Wu <trevor.wu@mediatek.com>

ASoC: mediatek: mt8901: add memif data, regmap and IRQ handling

This commit adds the MT8901 memif and IRQ descriptor tables, the regmap
configuration and volatile register callback, the AFE IRQ handler, memif
DAI registration, and initial register programming.

> diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c b/sound/soc/media=
tek/mt8901/mt8901-afe-pcm.c
> index bdbeb714b7e33..d4866ff2bdcc9 100644
> --- a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c

[ ... ]

> @@ -1171,3 +1173,565 @@ static const struct snd_soc_dapm_route mt8901_mem=
if_routes[] =3D {
>  	{"O026", "I186 Switch", "I186"},
>  	{"O027", "I187 Switch", "I187"},
>  };
> +
> +#define MT8901_MEMIF_DL(n) \
> +[MT8901_AFE_MEMIF_DL##n] =3D { \
> +	.name =3D "DL" #n, \
> +	.id =3D MT8901_AFE_MEMIF_DL##n, \
> +	.reg_ofs_base =3D AFE_DL##n##_BASE, \

[ ... ]

> +	.one_heart_mode_sel_reg =3D AFE_DL##n##_CON0, \
> +	.one_heart_mode_shift =3D DL_ONE_HEART_SEL_SFT, \
> +	.one_heart_mode_mask_shift =3D DL_ONE_HEART_SEL_MASK_SFT, \
> +}

[Severity: High]
Does omitting .agent_disable_reg =3D -1 in MT8901_MEMIF_DL(), MT8901_MEMIF_=
UL(),
and memif_data[MT8901_AFE_MEMIF_DL_24CH_0] corrupt AUDIO_TOP_CON0?

Those fields default to 0, which is AUDIO_TOP_CON0 (0x0000).  Because
mtk_regmap_update_bits() only skips negative register offsets, every PCM
open and close on those 13 memifs clears and sets bit 0 of AUDIO_TOP_CON0
via mtk_afe_fe_startup() and mtk_afe_fe_shutdown().  Setting
.agent_disable_reg =3D -1 as in MT8901_MEMIF_VUL_CM() would prevent this.

[ ... ]

> +#define MT8901_MEMIF_VUL_CM(n) \
> +[MT8901_AFE_MEMIF_VUL_CM##n] =3D { \
> +	.name =3D "VUL_CM" #n, \

[ ... ]

> +	.minlen_reg =3D AFE_VUL_CM##n##_CON0, \
> +	.minlen_shift =3D UL_CM_MINLEN_SFT, \
> +	.minlen_mask =3D GENMASK(1, 0), \
> +	.maxlen_reg =3D AFE_VUL_CM##n##_CON0, \
> +	.maxlen_shift =3D UL_CM_MAXLEN_SFT, \
> +	.maxlen_mask =3D GENMASK(1, 0), \
> +}

[Severity: Low]
Should MT8901_MEMIF_VUL_CM() also set .domain_reg =3D -1?

With .domain_reg left at 0, mt8901_afe_fe_hw_params() ->
mt8901_memif_set_domain() passes its data->domain_reg >=3D 0 check and calls
regmap_update_bits() on AUDIO_TOP_CON0 with mask 0.  Because AUDIO_TOP_CON0
is volatile, this performs an unintended MMIO read on every VUL_CM0..2
hw_params call even though no write is issued.

[ ... ]

> +static bool mt8901_is_volatile_reg(struct device *dev, unsigned int reg)
> +{
> +	/* registers with read-only bits cannot be cached */
> +	switch (reg) {
> +	/* AUDIO_TOP: contains RO status bits */
> +	case AUDIO_TOP_CON0:
> +	case AUDIO_TOP_CON1:
> +	case AUDIO_TOP_CON3:
> +	case AUDIO_TOP_CON4:
> +	case AUDIO_TOP_CON5:
> +	/* AUDIO_ENGEN_CON0_USER1: written by the SoundWire manager */
> +	case AUDIO_ENGEN_CON0_USER1:

[ ... ]

> +		return true;
> +	default:
> +		/* SoundWire registers are controlled by another driver */
> +		if (reg >=3D AFE_SOUNDWIRE_REG_BEGIN &&
> +		    reg < AFE_SOUNDWIRE_REG_END)
> +			return true;
> +		else
> +			return false;
> +	};
> +}

[Severity: Low]
Are hardware-updated monitor and status registers missing from
mt8901_is_volatile_reg()?

AUDIO_TOP_CON2, AUDIO_ENGEN_CON0_MON, AFE_APLL1_TUNER_MON0,
AFE_APLL2_TUNER_MON0, AFE_SPM_CONTROL_ACK, AUD_TOP_MON_RG,
AFE_ADDA_UL0/1_SRC_*MON*, ETDM_IN0/5_MON, ETDM_OUT0/5_MON, and
AFE_GAIN_DL*_CUR_* are omitted.  Because REGCACHE_FLAT snapshots all
non-volatile registers during probe before clocks and tuners are enabled,
regmap debugfs dumps will return frozen probe-time values instead of live
hardware state.

> +
> +static const struct regmap_config mt8901_afe_regmap_config =3D {
> +	.name =3D "afe",
> +	.reg_bits =3D 32,
> +	.reg_stride =3D 4,
> +	.val_bits =3D 32,
> +	.volatile_reg =3D mt8901_is_volatile_reg,
> +	.max_register =3D AFE_MAX_REGISTER,
> +	.num_reg_defaults_raw =3D ((AFE_MAX_REGISTER / 4) + 1),
> +	.cache_type =3D REGCACHE_FLAT,
> +};

[Severity: Medium]
Can REGCACHE_FLAT with num_reg_defaults_raw cause probe failures under
memory fragmentation and thousands of MMIO reads across register holes?

devm_regmap_init_mmio() sets fast_io =3D true (so map->alloc_flags is
GFP_ATOMIC), making regcache_flat_init() allocate 41,016 bytes (order-4 on
4 KiB pages) with GFP_ATOMIC, while regcache_init() allocates 77,552 bytes
(order-5 GFP_KERNEL) for reg_defaults and reads 9,694 offsets across
0x0000..AFE_MAX_REGISTER even though roughly 8,000 of them are undefined
holes.  Since mt8901 does not use regcache_sync() or regcache_cache_only(),
using REGCACHE_NONE (or REGCACHE_MAPLE without num_reg_defaults_raw) would
avoid both the high-order atomic allocation and the hole reads.

> +
> +static irqreturn_t mt8901_afe_irq_handler(int irq_id, void *dev_id)
> +{
> +	struct mtk_base_afe *afe =3D dev_id;
> +	unsigned int val =3D 0;
> +	unsigned int mcu_irq_en =3D 0;
> +	int i =3D 0;
> +	int ret =3D 0;
> +
> +	ret =3D regmap_read(afe->regmap, AFE_IRQ_MCU_STATUS, &val);
> +	if (ret) {
> +		dev_err(afe->dev, "%s irq status err\n", __func__);
> +		goto err_irq;
> +	}
> +
> +	ret =3D regmap_read(afe->regmap, AFE_IRQ_MCU_EN, &mcu_irq_en);
> +	if (ret) {
> +		dev_err(afe->dev, "%s read irq en err\n", __func__);
> +		goto err_irq;
> +	}
> +
> +	/* only handle MCU-enabled IRQs */
> +	val &=3D mcu_irq_en;
> +
> +	for (i =3D 0; i < MT8901_AFE_MEMIF_NUM; i++) {
> +		struct mtk_base_afe_memif *memif =3D &afe->memif[i];
> +		struct mtk_base_irq_data const *irq_data;
> +
> +		if (memif->irq_usage < 0)
> +			continue;
> +
> +		irq_data =3D afe->irqs[memif->irq_usage].irq_data;
> +
> +		if (!(val & BIT(irq_data->irq_status_shift)))
> +			continue;
> +
> +		/* clear IRQ by writing bit 31 of each IRQ's CFG1 register */
> +		mt8901_afe_irq_clear(afe, irq_data);
> +
> +		snd_pcm_period_elapsed(memif->substream);
> +	}

[Severity: High]
Can mt8901_afe_irq_handler() race with PCM teardown and trigger a
use-after-free on substream->runtime?

In commit "ASoC: mediatek: mt8901: add probe", this handler is registered
as a threaded IRQ, while mtk_afe_pcm_platform has no .sync_stop callback,
card->sync_irq is not set, and mtk_afe_fe_shutdown() does not call
synchronize_irq():

CPU0 (PCM close)                  IRQ thread
snd_pcm_drop()
  lock(self_group.mutex)
  dpcm_fe_dai_trigger(STOP)
                                  mt8901_afe_irq_handler()
                                    snd_pcm_period_elapsed()
                                      lock(self_group.mutex)  (blocks)
  unlock(self_group.mutex)
  snd_pcm_sync_stop() (no-op)
  ...
  snd_pcm_detach_substream()
    substream->runtime =3D NULL
    snd_fasync_free(fasync)
    kfree(runtime)
                                    ...
                                      snd_kill_fasync(runtime->fasync, ...)
                                        <-- use-after-free

If substream->runtime is cleared just before snd_pcm_running(), it can also
cause a NULL pointer dereference.  Providing a .sync_stop callback or
setting card->sync_irq would synchronize the IRQ thread before teardown.

> +
> +	return IRQ_HANDLED;

[Severity: Medium]
Should this return IRQ_NONE when val is 0 or no pending bit matches an
active memif?

Returning IRQ_HANDLED unconditionally breaks shared IRQ dispatch and
prevents the core spurious-interrupt detector from disabling a stuck or
unmapped interrupt.

> +
> +err_irq:
> +	/* clear all enabled IRQs on error */
> +	for (i =3D 0; i < MT8901_AFE_IRQ_NUM; i++)
> +		mt8901_afe_irq_clear(afe, &irq_data[i]);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Can mt8901_afe_irq_handler() pass a NULL memif->substream to
snd_pcm_period_elapsed()?

mt8901_afe_init_regs() enables all 16 memif IRQ bits in AFE_IRQ_MCU_EN
during probe while memif->substream is still NULL, so any pending or
spurious interrupt before a stream opens triggers snd_BUG_ON(!substream).
Also, the err_irq loop clears all MT8901_AFE_IRQ_NUM (22) IRQs, including
non-MCU IRQs 16..21.

[ ... ]

> +static int mt8901_dai_memif_register(struct mtk_base_afe *afe)
> +{
> +	struct mtk_base_afe_dai *dai;
> +
> +	dai =3D devm_kzalloc(afe->dev, sizeof(*dai), GFP_KERNEL);
> +	if (!dai)
> +		return -ENOMEM;
> +
> +	list_add(&dai->list, &afe->sub_dais);
> +
> +	dai->dai_drivers =3D mt8901_memif_dai_driver;
> +	dai->num_dai_drivers =3D ARRAY_SIZE(mt8901_memif_dai_driver);
> +
> +	dai->dapm_widgets =3D mt8901_memif_widgets;
> +	dai->num_dapm_widgets =3D ARRAY_SIZE(mt8901_memif_widgets);
> +	dai->dapm_routes =3D mt8901_memif_routes;
> +	dai->num_dapm_routes =3D ARRAY_SIZE(mt8901_memif_routes);
> +	dai->controls =3D mt8901_memif_controls;
> +	dai->num_controls =3D ARRAY_SIZE(mt8901_memif_controls);
> +	return init_memif_priv_data(afe);
> +}

[Severity: Medium]
Is access to memif_priv->domain synchronized between the kcontrols
registered here and the PCM callbacks?

mt8901_memif_domain_sel_put() writes priv->domain under
card->controls_rwsem, while mt8901_afe_fe_hw_params() and
mt8901_afe_fe_trigger() read memif_priv->domain without holding it:

CPU0 (PCM)                        CPU1 (kcontrol)
mt8901_afe_fe_hw_params()
  domain =3D memif_priv->domain
  (configures CM & memif)
                                  mt8901_memif_domain_sel_put()
                                    priv->domain =3D reg_val
mt8901_afe_fe_trigger(START)
  mt8901_afe_irq_configure(..., memif_priv->domain, ...)
    <-- data race / mismatched IRQ clock domain

A concurrent *_Domain_Sel write between hw_params() and trigger() leaves
the memif and its IRQ counter configured for different clock domains.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211100320.5588=
2-1-trevor.wu@mediatek.com?part=3D10
