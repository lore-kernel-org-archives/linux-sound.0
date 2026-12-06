Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590739;
	b=cE8DTkDBQZ9HWIYmBew5oy2ZERdUXJEfaBCGOqXqgRlPlko6rgnwmLSE7vUyT4BSZp36
	 6rHCGgUxCvJxh8sOPf8u2p9L6UrsvW/wOYHLAkeMwNDiPpkvQuUXRQsNaLhMEnpCt8PV4
	 MyNbVQlTENk2Y2s6FMkBVEj5Zr2G/VRT8j51rWkLWCQjmvFCxlKsMG3j5ISXrTb4Jgu4e
	 ITAaWX9QMiZm3WoQ2gJbIc3ssSOgqosrA8xcrFWIkfBJbwDeJHynFhd79NPw8mYCs7/XE
	 VUZuvnWbMRc+caVk6g7v7D/4ltv/1g4OGO9Uo+53ol5HfHi1Kgj0zwvo295WEPYgn/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sCAODaBmhiEQEjlq+RvlzbCSkpAY3kfi4Mjm4IeRDn8=;
	b=LqwvAcQqeoXq/L2IcnQGMhBxq5zLaEIJqtdwgFVJdyklgvHyLETIk1Tqma0Bc7pthi+A
	 XJc+ONXvQ8zSO6DEIGwi8NGrjn6WKwdgSrT8BDgr7EV46HHDJP3aTXIP2kQsAptTBsi58
	 vwOkOWLWpAjPVsMi0mkpB0M4HsYLHaPxhfu25Q3tKTno8jVBZclK7ctXAqdLK0zwZkat9
	 /KCjnvg1dAMJHDxkwJEDbaKiK0O2Honq88XijefLlX41Gjlxo9TFSIiKdwaPOajRoOEZC
	 bGoGGrLYfU9BKyRV1owxR6dWcUczIKB6k1uRC+2cGk3AuWXGgo5fneTvIrgLxZp8/3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CuYyf+/B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A31606A31F;
	Sun,  6 Dec 2026 20:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuYyf+/B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDF0B1F0092B;
	Sun,  6 Dec 2026 20:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796590739;
	bh=sCAODaBmhiEQEjlq+RvlzbCSkpAY3kfi4Mjm4IeRDn8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CuYyf+/BuqgQHkCOPj3ZFa+scO7W3NcAPcHGvU49DbF7zgo9MFnC0DEJr0ejZIwiG
	 V+eiW1aE99GAEUIvaiRQGspzFpwZ2r1ltLc5hfgOZaPT3TV2fphAZ638dFD2nCIP2Z
	 SPmaAHyurb6AtG81SSTL95E9oyxIiwS7O3Q/kYZgoazPZyTHLqPrj8l93/fZSsGKVv
	 FyOpBOHsPLpuz5AZptFDgwULFYBgOWJ5Xk6jPkQO0Si1hzXpDNpFuQTzxRde5r3fqX
	 NN0YS2CDT1vcqmJIiaMow0cwBK9c84gG2ppzhTRmSZjFkom6aPu45SP9WTd9zqFJVp
	 ggXzFtlJJFo3g==
Message-ID: <sashiko-outbox-252857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] ASoC: qcom: sm8250: Clock a CS47L35 on SLIMbus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206-madera-slimbus-v1-7-0ac48aaacaff@gmail.com>
References: <20261206-madera-slimbus-v1-0-0ac48aaacaff@gmail.com>
 <20261206-madera-slimbus-v1-7-0ac48aaacaff@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 20:58:58 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ASoC: qcom: sm8250: always-on CS47L35 FLL1 blocks runtime PM
  suspend
- [Medium] ASoC: qcom: sm8250: DAPM FLL1 SLIMCLK switch out of order
  with Q6AFE port
- [Low] ASoC: qcom: sm8250: direct codec register write and hardcoded
  SLIMbus gear
--

commit eedda840fa3c8b22675ab06bc5abe3a9f56426e2
Author: Fabricio Akio <fabricioakio@gmail.com>

ASoC: qcom: sm8250: Clock a CS47L35 on SLIMbus

This commit configures FLL1 and SYSCLK for a CS47L35 codec on SLIMbus,
switching FLL1 between MCLK2 and SLIMCLK via a DAPM supply widget routed
to the DSP's SLIMbus AIF widgets.

> diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
> index d01834766ab01..93d5676b92991 100644
> --- a/sound/soc/qcom/sm8250.c
> +++ b/sound/soc/qcom/sm8250.c

[ ... ]

> @@ -31,6 +39,40 @@ struct sm8250_snd_data {
>  	bool jack_setup;
>  };
> =20
> +/*
> + * The codec's FLL runs from the 32 kHz clock on MCLK2, and from the SLI=
Mbus
> + * clock while the DSP's SLIMbus port of one of the codec's links is pow=
ered.
> + */
> +static int sm8250_madera_mclk_event(struct snd_soc_dapm_widget *w,
> +				    struct snd_kcontrol *kcontrol, int event)
> +{
> +	struct snd_soc_card *card =3D snd_soc_dapm_to_card(w->dapm);
> +	struct sm8250_snd_data *data =3D snd_soc_card_get_drvdata(card);
> +
> +	switch (event) {
> +	case SND_SOC_DAPM_PRE_PMU:
> +		return snd_soc_component_set_pll(data->madera,
> +						 MADERA_FLL1_REFCLK,
> +						 MADERA_FLL_SRC_SLIMCLK,
> +						 MADERA_SLIMCLK_RATE,
> +						 MADERA_SYSCLK_RATE);
> +	case SND_SOC_DAPM_POST_PMD:
> +		return snd_soc_component_set_pll(data->madera,
> +						 MADERA_FLL1_REFCLK,
> +						 MADERA_FLL_SRC_MCLK2,
> +						 MADERA_MCLK2_RATE,
> +						 MADERA_SYSCLK_RATE);
> +	default:
> +		return 0;
> +	}
> +}

[Severity: Medium]
Can switching FLL1 in DAPM PRE_PMU and POST_PMD run out of order with
q6afe_port_start() and q6afe_port_stop()?

When an active FE stream is dynamically routed to a SLIMbus BE (e.g. via
msm_routing_put_audio_mixer() -> snd_soc_dapm_mixer_update_power()),
dapm_power_widgets() runs PRE_PMU before snd_soc_dpcm_runtime_update()
starts the BE AFE port.

If SLIMCLK is paused after qcom_slim_ngd_runtime_suspend(),
madera_enable_fll() disables MCLK2, clears MADERA_FLL1_FREERUN, and
stalls ~290 ms until madera_wait_for_fll() times out, leaving FLL1 and
SYSCLK unlocked.

In the other direction, soc_compr_free_fe() and PCM re-prepare in
q6afe_dai_prepare() call q6afe_port_stop() while the SLIMbus AIF widget
and CS47L35 MCLK supply are still powered, stopping SLIMCLK while FLL1
is still clocked from it.

[ ... ]

> +static int sm8250_madera_start_clocks(struct snd_soc_card *card,
> +				      struct snd_soc_component *component)
> +{
> +	struct sm8250_snd_data *data =3D snd_soc_card_get_drvdata(card);
> +	struct snd_soc_dapm_context *dapm =3D snd_soc_card_to_dapm(card);
> +	int ret;
> +
> +	ret =3D snd_soc_component_write(component, MADERA_SLIMBUS_FRAMER_REF_GE=
AR,
> +				      MADERA_SLIMCLK_GEAR);
> +	if (ret)
> +		return ret;

[Severity: Low]
Should this machine driver write the codec-private
MADERA_SLIMBUS_FRAMER_REF_GEAR register directly?

Calling snd_soc_component_write() from a machine driver bypasses ASoC
component encapsulation, and hardcoding MADERA_SLIMCLK_GEAR,
MADERA_SLIMCLK_RATE, and MADERA_MCLK2_RATE globally in sm8250.c breaks
other boards sharing this driver.

Programming the framer reference gear belongs in the Madera codec or
SLIMbus driver.

> +
> +	ret =3D snd_soc_component_set_pll(component, MADERA_FLL1_REFCLK,
> +					MADERA_FLL_SRC_MCLK2,
> +					MADERA_MCLK2_RATE, MADERA_SYSCLK_RATE);
> +	if (ret)
> +		return ret;

[Severity: High]
Does enabling FLL1 unconditionally here prevent the CS47L35 from ever
runtime suspending?

madera_enable_fll() takes pm_runtime_get_sync(madera->dev) when starting
a disabled FLL, and the matching pm_runtime_put_autosuspend() only runs
in madera_disable_fll() when fout is 0.

Since POST_PMD switches FLL1 back to MCLK2 at 98.304 MHz and FLL1 is
only stopped on card teardown in sm8250_madera_stop_clocks(), the
runtime PM usage count stays non-zero for the lifetime of the card.

Because madera_pm_ops relies solely on runtime PM, this keeps DCVDD and
FLL1 continuously powered during audio idle and across system suspend.
Enabling and disabling FLL1 dynamically with DAPM or bias-level state
would let the codec suspend when idle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-madera-sli=
mbus-v1-0-0ac48aaacaff@gmail.com?part=3D7
