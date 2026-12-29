Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558932;
	b=p1nW7qtydrt3J6IrBwde8Dfla0Fgz8FrWB0oSWeAxAEN2Q1spoer44bpTu9H+Ln35mRM
	 LdP8OXsUU1dWFrAKukxvCt8tU0zLnULeFbowbdthgW376QQzJToMxedSJKcPGApgtS07l
	 npbgcailcwFbpwDmEee2Og9GGVloqFwo3l20RfB+aPjfDjLWR5wT9/v21FaIOtGPbB9dH
	 Fdha1+tbHHLxcQkiXc6v3gELNq/92t7wTa3L+vwxA+rkEGJLCHXlA64gkb44BblaMFP7H
	 u43om4L2/znoTrCivFq52cjDCU9IdySjT6h/+h4FoUq+ofe96tp12dwn1YuijOyWA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558932;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4o8b2q2rW0yjTITk/Oa5w4ngod1rbhMGhjUymHu4fv4=;
	b=HD95A8+cL8oJuSAudL3BC3fnMQ2JWQxTRmIlbCWppO/BTONuHGfV+lWLdE9xF3vfvagH
	 EMTLNR5ZDhD2oXvFjmyZ7wng8t92ZeNeppXU5x3y4bxOK35gkAoOemKDvCoH+dKWkuIgG
	 djgCXWgtdLFnkwGgOjJC/Afyt3oOFANQ0SRXJ7GJm3YA4l+RipNDRJ66SaZ4VUrooqvMK
	 k05jpP4ZGTxJUH3E4R7kO+mtsxWknbMYRVto03JlHxT7nA7TfPRuA1iIQcG+8UIAJMwqi
	 OTlaMYcMOrMpy9amVNGWYEGwIvF0zgDXDaohpTVLtiOm2k/F1rQ+4fjJ/Flbi4JfYCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jx426xhi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5D5606A31F;
	Tue, 29 Dec 2026 15:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jx426xhi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E17B01F000DA;
	Tue, 29 Dec 2026 15:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798558932;
	bh=4o8b2q2rW0yjTITk/Oa5w4ngod1rbhMGhjUymHu4fv4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jx426xhitcf1FGyzB5/s8gT08LkbXsKfAw0Paz67AbLTWhzZ24QdEP+ugneYy4+Ow
	 HP9BAX4TfFKDbunPbKZtwmZQ4tLu9i7OrDIGO+Nm56GuVXAkz0fYZ9rELsjxHeJJ+b
	 BPLPIPsHOeRRJu+4LPUaaFXesaiS+Eh17nKRDHA9+NMdQAf+vd5kFq4eCx7kB8Cmoj
	 c81MRX53oH7RsYGN4UBqsnAQ+isuBsCNyik/OoTglpTSjeJrMAzENg+lVJvZLcgEqv
	 QS8a1WrfCQC6yvkrgoghCJEyEt7uxkKqU3zfDS42qz4w1GKVSmS85vpNwklyafHehs
	 e1T7MRnuPxYmw==
Message-ID: <sashiko-outbox-291743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] ASoC: mediatek: mt8188-mt6359: add WM8962 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gary Bisson" <bisson.gary@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-mtkaudio-v1-3-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
 <20261229-mtkaudio-v1-3-07b0e52667f0@gmail.com>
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
Date: Tue, 29 Dec 2026 15:42:11 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ASoC: mediatek: stale ETDM MCLK on WM8962 rate change within
  pmdown_time
- [Medium] ASoC: mediatek: duplicate Ext Spk init when WM8962 coexists
  with ETDM codec
- [Medium] ASoC: mediatek: ETDM MCLK enabled after WM8962 SYSCLK and
  DSPCLK_DIV probe
- [Low] ASoC: mediatek: adding depends on INPUT narrows
  SND_SOC_MT8188_MT6359 configs
- [Low] ASoC: mediatek: orphaned Headphone widget and accdet mismatch on
  wm8962 card
--

commit a06c385202b47eb96eb1753efec4dd4ab88de903
Author: Gary Bisson <bisson.gary@gmail.com>

ASoC: mediatek: mt8188-mt6359: add WM8962 support

This commit adds WM8962 codec support to the MT8188-MT6359 ASoC machine
driver with a new mediatek,mt8188-wm8962 card, MCLK configuration on the
ETDM interfaces, and Kconfig dependencies for SND_SOC_WM8962.

> diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
> index ff2869641a35f..8f48dc2d65bc2 100644
> --- a/sound/soc/mediatek/Kconfig
> +++ b/sound/soc/mediatek/Kconfig
> @@ -266,7 +266,7 @@ config SND_SOC_MT8188_MT6359
>  	tristate "ASoC Audio driver for MT8188 with MT6359 and I2S codecs"
>  	depends on SND_SOC_MT8188 && MTK_PMIC_WRAP
>  	depends on SND_SOC_MT6359_ACCDET || !SND_SOC_MT6359_ACCDET
> -	depends on I2C
> +	depends on I2C && INPUT
>  	select SND_SOC_MT6359
>  	select SND_SOC_HDMI_CODEC
>  	select SND_SOC_DMIC
> @@ -275,6 +275,7 @@ config SND_SOC_MT8188_MT6359
>  	select SND_SOC_NAU8825
>  	select SND_SOC_RT5682S
>  	select SND_SOC_ES8326
> +	select SND_SOC_WM8962
>  	help
>  	  This adds support for ASoC machine driver for MediaTek MT8188
>  	  boards with the MT6359 and other I2S audio codecs.

[Severity: Low]
Does adding INPUT to depends on restrict existing MT8188 configurations
unnecessarily?

SND_SOC_MT8188_MT6359 is shared across five boards, and none of the other
codecs depend on INPUT, so this makes the driver unselectable with
CONFIG_INPUT=3Dn and prevents building it in when CONFIG_INPUT=3Dm.  Since
mt8188-mt6359.c has no link-time dependency on snd-soc-wm8962.o, could
this use imply SND_SOC_WM8962 instead of select and drop INPUT from
depends on?

> diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediat=
ek/mt8188/mt8188-mt6359.c
> index 0406e3bcaa407..f719309c07a1c 100644
> --- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
> +++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c

[ ... ]

> @@ -973,6 +984,60 @@ static const struct snd_soc_ops mt8188_es8326_ops =
=3D {
>  	.hw_params =3D mt8188_es8326_hw_params,
>  };
> =20
> +static int mt8188_wm8962_hw_params(struct snd_pcm_substream *substream,
> +				   struct snd_pcm_hw_params *params)
> +{
> +	struct snd_soc_pcm_runtime *rtd =3D snd_soc_substream_to_rtd(substream);
> +	struct snd_soc_dai *cpu_dai =3D snd_soc_rtd_to_cpu(rtd, 0);
> +	struct snd_soc_dai *codec_dai =3D snd_soc_rtd_to_codec(rtd, 0);
> +	unsigned int mclk =3D params_rate(params) * 256;
> +	int ret;
> +
> +	ret =3D snd_soc_dai_set_sysclk(cpu_dai, 0, mclk, SND_SOC_CLOCK_OUT);
> +	if (ret) {
> +		dev_err(rtd->dev, "failed to set cpu sysclk: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret =3D snd_soc_dai_set_sysclk(codec_dai, WM8962_SYSCLK_MCLK, mclk,
> +				     SND_SOC_CLOCK_IN);
> +	if (ret) {
> +		dev_err(rtd->dev, "failed to set codec sysclk: %d\n", ret);
> +		return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Is ETDM MCLK actually running yet when WM8962 enables SYSCLK and probes
DSPCLK_DIV on cold stream startup?

mtk_dai_etdm_set_sysclk() only caches the MCLK parameters in software;
hardware MCLK output is not enabled until mtk_etdm_mclk_event() runs on
ETDM*_MCLK during SND_SOC_DAPM_PRE_PMU.  In dapm_power_widgets(),
dapm_pre_sequence_async() transitions WM8962 to SND_SOC_BIAS_PREPARE
before dapm_seq_run() powers up DAPM supplies, so wm8962_configure_bclk()
enables SYSCLK and reads hardware-derived DSPCLK_DIV with MCLK still off.

Even inside dapm_seq_run(), ETDM*_MCLK has SUPPLY_SEQ_ETDM_MCLK (1), so
it powers up after WM8962's SYSCLK, Charge Pump, and TOCLK supplies
(subseq 0).  In codec-master mode, probing DSPCLK_DIV without MCLK can
program wrong BCLK_DIV and AIF_RATE dividers, and in CPU-master mode
WM8962 still enables SYSCLK and its charge pump before MCLK is present.

[ ... ]

> +static int mt8188_wm8962_codec_init(struct snd_soc_pcm_runtime *rtd)
> +{
> +	struct snd_soc_card *card =3D rtd->card;
> +	struct snd_soc_dapm_context *dapm =3D snd_soc_card_to_dapm(card);
> +	int ret;
> +
> +	/* "Headphone Jack" widget and switch are shared with the headset codec=
s */
> +	ret =3D snd_soc_dapm_new_controls(dapm, mt8188_nau8825_widgets,
> +					ARRAY_SIZE(mt8188_nau8825_widgets));
> +	if (ret) {
> +		dev_err(rtd->dev, "unable to add Headphone Jack widget, ret %d\n", ret=
);
> +		return ret;
> +	}
> +
> +	ret =3D snd_soc_add_card_controls(card, mt8188_nau8825_controls,
> +					ARRAY_SIZE(mt8188_nau8825_controls));
> +	if (ret) {
> +		dev_err(rtd->dev, "unable to add Headphone Jack controls, ret %d\n", r=
et);
> +		return ret;
> +	}
> +
> +	/* speaker outputs */
> +	return mt8188_dumb_amp_init(rtd);
> +}

[Severity: Medium]
Can calling mt8188_dumb_amp_init() here fail card registration with
-EBUSY when WM8962 coexists with another simple ETDM codec?

mt8188_mt6359_soc_card_probe() tracks init_wm8962 and init_dumb
independently.  If a mediatek,mt8188-wm8962 board also connects a simple
amp such as NAU8315 on another ETDM link, mt8188_dumb_amp_init() runs
twice and the second registration of "Ext Spk Switch" fails with -EBUSY
in snd_ctl_add_replace().

[ ... ]

> @@ -1320,6 +1385,18 @@ static struct snd_soc_card mt8188_mt6359_soc_card =
=3D {
>  	.fixup_controls =3D mt8188_fixup_controls,
>  };
> =20
> +static struct snd_soc_card mt8188_wm8962_soc_card =3D {
> +	.owner =3D THIS_MODULE,
> +	.dai_link =3D mt8188_mt6359_dai_links,
> +	.num_links =3D ARRAY_SIZE(mt8188_mt6359_dai_links),
> +	.dapm_widgets =3D mt8188_mt6359_widgets,
> +	.num_dapm_widgets =3D ARRAY_SIZE(mt8188_mt6359_widgets),
> +	.dapm_routes =3D mt8188_mt6359_routes,
> +	.num_dapm_routes =3D ARRAY_SIZE(mt8188_mt6359_routes),
> +	.controls =3D mt8188_wm8962_controls,
> +	.num_controls =3D ARRAY_SIZE(mt8188_wm8962_controls),
> +};

[Severity: Low]
Does reusing mt8188_mt6359_widgets without fixup_controls leave the
"Headphone" DAPM widget orphaned on mt8188_wm8962_soc_card?

The other external headset codecs free "Headphone" in
mt8188_fixup_controls(), whereas this card keeps both "Headphone" (with
no pin switch) and WM8962's "Headphone Jack".  If a board also configures
mediatek,accdet, mt8188_mt6359_accdet_init() binds "Headset Jack" to the
orphaned "Headphone" widget rather than "Headphone Jack".

[ ... ]

> @@ -1395,6 +1473,13 @@ static int mt8188_mt6359_soc_card_probe(struct mtk=
_soc_card_data *soc_card_data,
>  					dai_link->exit =3D mt8188_headset_codec_exit;
>  					init_es8326 =3D true;
>  				}
> +			} else if (card_data->flags & WM8962_PRESENT &&
> +				   !strcmp(dai_link->codecs->dai_name, WM8962_CODEC_DAI)) {
> +				dai_link->ops =3D &mt8188_wm8962_ops;
> +				if (!init_wm8962) {
> +					dai_link->init =3D mt8188_wm8962_codec_init;
> +					init_wm8962 =3D true;
> +				}
>  			} else {
>  				if (!snd_soc_dlc_is_dummy(dai_link->codecs)) {
>  					if (!init_dumb) {

[Severity: High]
Can back-to-back playback streams at different sample rates leave MT8188
driving a stale MCLK to WM8962?

soc_component_dev_wm8962 sets .use_pmdown_time =3D 1 (5 seconds by default)
and this branch does not set dai_link->ignore_pmdown_time =3D 1, so
ETDM*_OUT_MCLK stays powered on after playback stops.  If a new stream
starts within 5 seconds at another rate (for example 48 kHz followed by
44.1 kHz), mtk_dai_etdm_set_sysclk() only updates the cached frequency
and APLL in software, and dapm_power_one_widget() skips
mtk_etdm_mclk_event() because ETDM*_OUT_MCLK is already powered.

MT8188 then keeps outputting the previous stream's MCLK while WM8962 is
configured for the new rate, causing corrupted playback timing or clock
failure.  Setting dai_link->ignore_pmdown_time =3D 1 on WM8962 links (or
reconfiguring active MCLK in the ETDM driver) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-mtkaudio-v=
1-0-07b0e52667f0@gmail.com?part=3D3
