Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470432;
	b=xb+8ulrUKjEKBI6fyid8y5zAIMRew0pMClIgMlo1VSmGVYZJAU4ltI1scVT2Fq6frmhm
	 2sejAUDwHqS7LmcO/PugMSZGmc+KjCCocEDVWqAjRUGuAsMqfKOskCXOTG4BsOZcDNA7c
	 H4b0CfCEY2ZbtFJbTJRZ8fI532Ih6G+Pw+rchfaOJM344fHnbpDkuA+yHcRWH4WskfguD
	 S/5oNFvaicLuBKUGq+4AjnnvszEVvV2dmxib0xCNsmkYLcGLskk1EziUdgN86f0dpF0Tm
	 eWCcSRla43IUfacz2ItlgDakr8AecPerrjZ0mHQVomguTUXl5eziE2PDfHZVo2/y0gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470432;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XRvN338xsXmruRX3UOy8ZdB2JNZoUGhAh5L0f5a8jgg=;
	b=SWuehp5oEmzrRjbjw/zy59znLC3wVU432HfoiQubMFgXI63os7VPMem+56OTWF3f2n8S
	 X1+2+5bigRVSLhR9tylPxu8UHVUJ2xD8X6zqSKwbuIDLH2a5dux3Ibv5yX2rI2ecIem4O
	 9L84I6cRWu74XemKnfK/lQtp5H14A3mu1nMZZPjfEanl6ved0NvnXoFUNrdc+b41Y3tIo
	 Sq1X8hBtZfBnVC8RtkMCLRzqoGJ6t9O/XPngg9i4gcz8h8swQralEnr02lxC7IDaa4S9u
	 h4dwHjYnCDLWxfJYwogRYA84Zz83Tgcb5wWTi4QQMb2R37FCvztk4wv0eXtMrahcFZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuGsRs+N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC48606A31F;
	Mon, 28 Dec 2026 15:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuGsRs+N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C12411F000DA;
	Mon, 28 Dec 2026 15:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470432;
	bh=XRvN338xsXmruRX3UOy8ZdB2JNZoUGhAh5L0f5a8jgg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JuGsRs+NMZ6x7pBHxdEE35jAiXI1VMl0F4fehyKOAwIBtMysZWmV1gpMMdRBFlOHZ
	 d1P3d+qppwpYEkanvZ8BZXD13SdZKluOvTN+m98Z+5wJe7Ats9jBDOq58Hq7sy7BnY
	 tF/q5k6FA+uxqSm2NhwlL84RAwboUCvp9e3Lji4XKCSWlrrVp8dQX88Z5Ka8O4tU8t
	 then5REOksMxV8i97LH4XIbE4MQKmHW7JK8ME6/SaMFL8c5vz+DPUKuSzbO6q3WttX
	 0lu4Omdln297NBDRAFHZCOzljSvZSYEPZbB4klQtLU9XAEYP6Ev7RSDCTZe7xIhBJF
	 I9iLZckmigmYA==
Message-ID: <sashiko-outbox-290570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] ASoC: qcom: Add MDM9607 machine driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephan Gerhold" <stephan.gerhold@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-qdsp6-pcm-v1-7-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
 <20261228-qdsp6-pcm-v1-7-27884c52e380@linaro.org>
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
Date: Mon, 28 Dec 2026 15:07:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: qcom: mdm9607: unbounded channels in
  mdm9607_be_hw_params_fixup()
- [Medium] ASoC: qcom: mdm9607: skipped IOMUX programming on card rebind
--

commit 47d00769f0e3a0a98048a0ef4851f50b23ea46c4
Author: Stephan Gerhold <stephan.gerhold@linaro.org>

ASoC: qcom: Add MDM9607 machine driver

This commit adds an ASoC machine driver for Qualcomm MDM9607 boards using
QDSP6 and the primary PCM interface, configuring TDM slots from DT, routing
the I/O mux, and deriving the shared bit clock for playback and capture.

> diff --git a/sound/soc/qcom/mdm9607.c b/sound/soc/qcom/mdm9607.c
> new file mode 100644
> index 0000000000000..a73ebe8be3720
> --- /dev/null
> +++ b/sound/soc/qcom/mdm9607.c

[ ... ]

> +static int mdm9607_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
> +				      struct snd_pcm_hw_params *params)
> +{
> +	struct snd_interval *channels =3D hw_param_interval(params, SNDRV_PCM_H=
W_PARAM_CHANNELS);
> +	struct snd_interval *rate =3D hw_param_interval(params, SNDRV_PCM_HW_PA=
RAM_RATE);
> +	struct snd_mask *fmt =3D hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMA=
T);
> +	struct snd_soc_dai *cpu_dai =3D snd_soc_rtd_to_cpu(rtd, 0);
> +	unsigned int num_channels;
> +
> +	switch (cpu_dai->id) {
> +	case PRIMARY_PCM_RX:
> +		num_channels =3D mdm9607_dai_tdm_num_slots(cpu_dai, SNDRV_PCM_STREAM_P=
LAYBACK);
> +		break;
> +	case PRIMARY_PCM_TX:
> +		num_channels =3D mdm9607_dai_tdm_num_slots(cpu_dai, SNDRV_PCM_STREAM_C=
APTURE);
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	rate->min =3D rate->max =3D MDM9607_PCM_RATE;
> +	channels->min =3D channels->max =3D num_channels;

[Severity: Medium]
Can this force an unsupported channel count onto the backend when a board DT
omits explicit TDM slot masks?

When neither dai-tdm-slot-tx-mask nor dai-tdm-slot-rx-mask is set in DT,
snd_soc_xlate_tdm_slot_mask() sets all bits up to slots (8 or 16).  Setting
channels->min and channels->max to hweight32() of that mask then causes
q6pcm_hw_params() to fail with -EINVAL because q6afe_pcm_cfg.slot_mapping
only supports up to 4 channels.

Similarly, if DT specifies only the opposite direction's mask,
snd_soc_xlate_tdm_slot_mask() leaves the active stream mask at 0, which sets
channels to 0 and passes it into codec hw_params() before q6pcm_hw_params()
rejects it.

[ ... ]

> +static int mdm9607_pcm_init(struct snd_soc_pcm_runtime *rtd)
> +{
> +	struct mdm9607_data *data =3D snd_soc_card_get_drvdata(rtd->card);
> +	struct qcom_snd_tdm_slot_cfg cpu_cfg, codec_cfg;
> +	struct snd_soc_dai *codec_dai;
> +	unsigned int bclk;
> +	int i, ret;

[ ... ]

> +	bclk =3D MDM9607_PCM_RATE * cpu_cfg.slots * cpu_cfg.slot_width;
> +	if (!data->bclk) {
> +		data->bclk =3D bclk;
> +		/* Route the primary interface to PCM and the TLMM pins */
> +		writel(MODE_MUXSEL_PCM, data->iomux + LPAIF_PRI_MODE_MUXSEL);
> +		writel(SPKR_CTL_TLMM_SCLK_EN, data->iomux + LPAIF_SPKR_CTL);
> +	} else if (bclk !=3D data->bclk) {
> +		return dev_err_probe(rtd->dev, -EINVAL, "Inconsistent PCM bit clock ra=
tes\n");
> +	}

[Severity: Medium]
Will gating the IOMUX writes on !data->bclk skip restoring PCM routing when
the card rebinds?

When a bound component unregisters, such as during a QDSP6 subsystem restar=
t,
snd_soc_component_unregister_unlocked() calls snd_soc_card_unbind(card, tru=
e)
without reprobing the mdm9607 platform device, leaving data->bclk non-zero.
On snd_soc_card_rebind() -> mdm9607_pcm_init(), both writel() calls are
skipped, leaving primary PCM routing unconfigured if the LPASS registers we=
re
reset.  Writing these idempotent IOMUX registers unconditionally (as
apq8016_dai_init() does) or clearing data->bclk on card unbind would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qdsp6-pcm-=
v1-0-27884c52e380@linaro.org?part=3D7
