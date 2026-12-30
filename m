Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621027;
	b=lJNsowKh7Z3TTGU7V5dsGCd1D9cZ+yvlqLC1aX44PNSbKrWSwrSNYSP4t2AegUtFXPU/
	 CvzJvns4Nd9nrT+5cNH/hykC+DsDG0X9Wta9XA9KCUCb2a1VRF9XYYjOW/2udMN5cc6us
	 nJHbhrMbOI+RNX938X0ojhMD+clfGtSmNDAtxcEYjUEDhA5kmyuu+BtfApSlZagDIviQr
	 zFnT7QMWcOXo8Wpr/Y/nBbUZBh6CFXSC/z4sZb6KUwab1/mbYeQXgzxRbCmgXA6Ft6c0Q
	 kXdAb74utY+7hLFslo8rQKsOJVRqxVN4a9sOXC20038j22agMn8u7LifvzVF030n38g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621027;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uaJIRqLE8oQevV7EhBT0SAjeYTX+jI1uysNJBsKo4Uw=;
	b=Ok7anUhLITuzRosFVWjNoaoTfZpzX2xIuJKKQFnQ56WBs4Twrjln8OrB6MGZ51btn/0Q
	 kMwthHaOUyq3G1DpDd+dJMwkVL3zh59OUn7MNHhitmSY6ZKuEKlkPkIyazV8aUeB8ZEYM
	 C6tYAMcs+kVeeRkOzYspfLhMZL8h7LCQ1p59GMc2i8QpKgjjmb6PSBXzL34PMo3V17hsY
	 tpwclEyj3bNednoQXPistelZcodb09RBo0K77BFzTwlUhNH9OKmWCR/NzfzAp8Gq/BIKF
	 Zyarzv0YxbgSj0Q6d/zUmrvwieqeOzwRlMmcep4iy6FAq3LqNoXQ/7NRp5A3CdcLDhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0wXvS5K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1112E606A31F;
	Wed, 30 Dec 2026 08:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0wXvS5K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEE9B1F000D9;
	Wed, 30 Dec 2026 08:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621026;
	bh=uaJIRqLE8oQevV7EhBT0SAjeYTX+jI1uysNJBsKo4Uw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M0wXvS5KQJAI67G0HthaIkJjBrnYnsraTpWbaAlcLd8JOTS6zvjnQadB5noYdoE4P
	 i6WlFclC02Gu4qmX9aswxHKcGCFj3vgd//IearQvUBXQzlqmQuF0apCq7/T43D5++2
	 I67GeVIuh3ZU/T6Ctm5cU7mIe7h3MY3JK32LabNFaUNDXCRp27z1aVTOc5QjN/zxns
	 bcF1fMwDdBTPxqxGr1+Q4aSTEDzsq0A2VF7tmjymOk5pP8ZwewN+Ak4YJG+JnIIr64
	 STT1FnP/dpfyuva/KJinVB/wnJT3e74s6Bc+mtMuCkcDk7e2ONDSM4FYLpuf7jJ6+s
	 Hcb/aOTW+XvOg==
Message-ID: <sashiko-outbox-292533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] ASoC: mediatek: mt8188-mt6359: add WM8962
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gary Bisson" <bisson.gary@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-mtkaudio-v2-2-ebe7539ac293@gmail.com>
References: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
 <20261230-mtkaudio-v2-2-ebe7539ac293@gmail.com>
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
Date: Wed, 30 Dec 2026 08:57:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: mediatek: ETDM MCLK enabled after WM8962 SYSCLK and
  DSPCLK_DIV probe
- [Low] ASoC: mediatek: mt8188-mt6359: accdet jack targets freed
  Headphone pin
--

commit 3a8c901153700d9cfa5c79052e2386c7f734f072
Author: Gary Bisson <bisson.gary@gmail.com>

ASoC: mediatek: mt8188-mt6359: add WM8962 support

This commit adds support for a "mediatek,mt8188-wm8962" sound card in
the MT8188-MT6359 machine driver, configuring MCLK at 256 * fs for the
WM8962 codec and avoiding a mixer control conflict with the card's
"Headphone Switch".

> diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediat=
ek/mt8188/mt8188-mt6359.c
> index f07aeb6371083..18b58428e8cf8 100644
> --- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
> +++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c

[ ... ]

> @@ -973,6 +987,60 @@ static const struct snd_soc_ops mt8188_es8326_ops =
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

[Severity: Medium]
Is MCLK actually running when WM8962 enables SYSCLK and probes
DSPCLK_DIV?

mtk_dai_etdm_set_sysclk() only records the MCLK rate and defers enabling
hardware MCLK output to mtk_dai_etdm_enable_mclk(), which runs on
SND_SOC_DAPM_PRE_PMU of the ETDM*_MCLK supply widget.

During cold stream startup, dapm_power_widgets() runs
wm8962_set_bias_level() -> wm8962_configure_bclk() before dapm_seq_run()
enables ETDM*_MCLK.  On codec-master links, reading WM8962_DSPCLK_DIV
without MCLK can misprogram BCLK_DIV and AIF_RATE and break clocking.

Additionally, in dapm_seq_run(), WM8962's SYSCLK, Charge Pump, and TOCLK
supplies use default subseq 0 while ETDM*_MCLK uses SUPPLY_SEQ_ETDM_MCLK
(1), so those codec supplies still power up ahead of MCLK.

[ ... ]

> @@ -1289,7 +1357,8 @@ static void mt8188_fixup_controls(struct snd_soc_ca=
rd *card)
>  	struct mtk_platform_card_data *card_data =3D soc_card_data->card_data;
>  	struct snd_kcontrol *kctl;
> =20
> -	if (card_data->flags & (NAU8825_HS_PRESENT | RT5682S_HS_PRESENT | ES832=
6_HS_PRESENT)) {
> +	if (card_data->flags & (NAU8825_HS_PRESENT | RT5682S_HS_PRESENT |
> +				ES8326_HS_PRESENT | WM8962_PRESENT)) {
>  		struct snd_soc_dapm_widget *w, *next_w;
> =20
>  		for_each_card_widgets_safe(card, w, next_w) {
> @@ -1299,6 +1368,9 @@ static void mt8188_fixup_controls(struct snd_soc_ca=
rd *card)
>  			snd_soc_dapm_free_widget(w);
>  		}

[Severity: Low]
Does freeing the "Headphone" widget here leave the MT6359 accdet jack
pointing at a removed pin?

Because mt8188_wm8962_soc_card reuses mt8188_mt6359_dai_links,
mt8188_mt6359_accdet_init() binds the Headset Jack to
mt8188_headset_jack_pins ("Headphone") when mediatek,accdet is set in
DT.

After mt8188_fixup_controls() frees that widget, jack reports hit
__dapm_set_pin() with -EINVAL ("ASoC: DAPM unknown pin Headphone") and
never toggle WM8962's "Headphone Jack" widget.  Selecting
nau8825_jack_pins when WM8962_PRESENT is set would keep them in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mtkaudio-v=
2-0-ebe7539ac293@gmail.com?part=3D2
