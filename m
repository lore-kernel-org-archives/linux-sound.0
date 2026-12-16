Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438471;
	b=dhXo4EZEYJWLPN1wwZfH0O2F/RM6QtoNdPkB21vUywo2Q8n9JNjcFmiha16+JIFLk0Pu
	 Ejwaj7U6un+Oqm43qScEmw1yxbRJL2eb7oNEQ4HMQvDA/NcILUFqWQ1y01inDrPCcg4LI
	 Yx+1hhhFUblzPAkaDg4ZDiY2pfDZUlwCZ2MH/IhaDZQoEiNr9Vr3jXXzOeM568SoVJC/g
	 Hy5OMzd0zLrWqWbLC6zBKkzuu3iTWdwk2qAr333Sv64mSpl9A7gb/Hi4qfCaxaZWq2gZm
	 gPObew+cUPp7EHXmsnRPUkbgKycsSNVVcfekz6oW+iboUP7inMN/Ezg4T1P4na0m+Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438471;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=862VqvYQhKnnKFR2erMny6tJVmDoym5aC4tL1XBcNv4=;
	b=BijeSEQD7gCJfBtUdLJPlbqVc1I0w3TdwOO2Ka8eEnX36/GYhGrmWzhiIKTiTdNnVMCI
	 BhFy92UeEsAx2n+gRBWP8ukVjBEvWN/XRl00jYmx2v3K/fVV1aUEAOTQvex4SmkD/JSIQ
	 MX9CLukhpf+kDJNuPicpxSJk8r519aevI0DH2Iz57tpxfaQeiKz+/ZY+akeaOxQCalFfm
	 rXls4cW0Ar7qEUPwgyM0UNXCGViGPZpSj4aEpgIgNrVC+QadfUIN8m8hiLMVLrFJK8faV
	 9g+OaSrASxihKlfwoBVzyTBqS/tFlMp0jK2V+ME4HdrzQhJhQE+1DcLEMLIl1WI0dEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVvh2GVK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7745B606A320;
	Wed, 16 Dec 2026 16:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVvh2GVK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 016481F00936;
	Wed, 16 Dec 2026 16:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438471;
	bh=862VqvYQhKnnKFR2erMny6tJVmDoym5aC4tL1XBcNv4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XVvh2GVKi0MGKfD1oIi2Hs77oyTe2F4walviuH/o5NME73AQgbTvH1KSipxBO/pQH
	 Fr+9kEjlYWfjGzwg8gPMDIvQdd413q3e26IBCsk8K7t/8Ey5o00TM8DJEnr8VXZAzu
	 iNzA/KIFFVJTe/tuST3T2dpcnZzNgn+0emnsfainRyGbQDwu0db1o4pM7uA0tMBWkF
	 gfLns5VJGTEfyj+Rg4ydrYPw2uvpU9zjLubFT4bnZo+SmBPAdu4Dye3yH++mZZPTGI
	 LSFgVYuX4qqm1ZtMQa25aSn0LSG2kPT0abX6FzgZFEaf36i7S7RM8XxWUYYMN8/l/l
	 sGMhsI2tOVljQ==
Message-ID: <sashiko-outbox-273472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/14] ASoC: mediatek: mt8192: Add the enhanced TDM
 output
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-aries-audio-v2-9-1bfa21fab238@yahoo.com>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
 <20261216-aries-audio-v2-9-1bfa21fab238@yahoo.com>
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
Date: Wed, 16 Dec 2026 16:27:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: mt8192: stale APLL selection and live ETDM_OUT_EN in
  ETDM DAI
- [Medium] ASoC: mt8192: split-view race on etdm_priv->rate across APLL
  checks
- [Medium] ASoC: mt8192: ETDM channels 3-4 (O64/O65) omit 24-bit output
  setup
--

commit 069de5fa8cc4cdcf55ea16ad57c7bb96ea2595a7
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: mt8192: Add the enhanced TDM output

This commit adds an ETDM output DAI driver (ETDMOUT) and its interconnect
controls for MT8192-compatible AFEs such as MT6983, registering it when
has_etdm is set.

> diff --git a/sound/soc/mediatek/mt8192/mt8192-dai-etdm.c b/sound/soc/medi=
atek/mt8192/mt8192-dai-etdm.c
> new file mode 100644
> index 0000000000000..db6a2cbe1f346
> --- /dev/null
> +++ b/sound/soc/mediatek/mt8192/mt8192-dai-etdm.c

[ ... ]

> +static const struct snd_kcontrol_new mtk_etdm_out_ch3_mix[] =3D {
> +	SOC_DAPM_SINGLE_AUTODISABLE("DL1_CH1", AFE_CONN64, I_DL1_CH1, 1, 0),
> +	SOC_DAPM_SINGLE_AUTODISABLE("DL2_CH1", AFE_CONN64, I_DL2_CH1, 1, 0),
> +	SOC_DAPM_SINGLE_AUTODISABLE("DL12_CH1", AFE_CONN64, I_DL12_CH1, 1, 0),
> +};
> +
> +static const struct snd_kcontrol_new mtk_etdm_out_ch4_mix[] =3D {
> +	SOC_DAPM_SINGLE_AUTODISABLE("DL1_CH2", AFE_CONN65, I_DL1_CH2, 1, 0),
> +	SOC_DAPM_SINGLE_AUTODISABLE("DL2_CH2", AFE_CONN65, I_DL2_CH2, 1, 0),
> +	SOC_DAPM_SINGLE_AUTODISABLE("DL12_CH2", AFE_CONN65, I_DL12_CH2, 1, 0),
> +};

[Severity: Medium]
Do output ports O64 and O65 (AFE_CONN64 and AFE_CONN65) need 24-bit
interconnect configuration on MT6983?

mt8192_afe_runtime_resume() only writes AFE_CONN_24BIT and
AFE_CONN_24BIT_1, which cover output ports O0 through O63.  Since ETDMOUT
advertises S24_LE and S32_LE with up to four channels, if MT6983 has an
AFE_CONN_24BIT_2 register that resets to 16-bit mode, channels 3 and 4
will be truncated while channels 1 and 2 run in 24-bit mode.

[ ... ]

> +static int mtk_afe_etdm_apll_connect(struct snd_soc_dapm_widget *source,
> +				     struct snd_soc_dapm_widget *sink)
> +{
> +	struct snd_soc_component *cmpnt =3D snd_soc_dapm_to_component(sink->dap=
m);
> +	struct mtk_base_afe *afe =3D snd_soc_component_get_drvdata(cmpnt);
> +	struct mt8192_afe_private *afe_priv =3D afe->platform_priv;
> +	struct mtk_afe_etdm_priv *etdm_priv =3D
> +		afe_priv->dai_priv[MT8192_DAI_ETDM_OUT];
> +	int cur_apll =3D mt8192_get_apll_by_name(afe, source->name);
> +
> +	return mt8192_get_apll_by_rate(afe, READ_ONCE(etdm_priv->rate)) =3D=3D =
cur_apll;
> +}

[ ... ]

> +	SND_SOC_DAPM_SUPPLY_S("ETDM_OUT_EN", SUPPLY_SEQ_ETDM_EN,
> +			      ETDM_OUT1_CON0, ETDM_OUT_EN_SFT, 0, NULL, 0),
> +};

[ ... ]

> +	{"ETDM Playback", NULL, "aud_tdm_clk"},
> +	{"ETDM Playback", NULL, "ETDM_OUT_EN"},
> +	{"ETDM Playback", NULL, APLL1_W_NAME, mtk_afe_etdm_apll_connect},
> +	{"ETDM Playback", NULL, APLL2_W_NAME, mtk_afe_etdm_apll_connect},
> +};

[Severity: Medium]
Can ETDM_OUT_EN be asserted before mtk_dai_etdm_hw_params() configures the
ETDM registers, and can the APLL selection go stale?

When an active front-end such as DL1 is already running and userspace
enables an ETDM_OUT_CH1..4 mixer switch via snd_soc_dapm_put_volsw(),
dapm_mixer_update_power() powers up ETDM Playback before
snd_soc_dpcm_runtime_update() calls mtk_dai_etdm_hw_params().  That sets
ETDM_OUT_EN before ETDM_OUT1_CON0/CON1/CON4 and ETDM_0_3_COWORK_CON0/1 are
programmed, and calls mtk_afe_etdm_apll_connect() while etdm_priv->rate is
still 0 (selecting APLL2) or stale.

Once ETDM Playback is already powered (such as after dynamic routing,
re-calling hw_params without hw_free, or reopening within pmdown_time),
dapm_power_one_widget() returns early because w->power is unchanged and
dapm_widget_invalidate_paths() skips supply paths.  As a result,
mtk_afe_etdm_apll_connect() is not re-evaluated after
mtk_dai_etdm_hw_params() updates etdm_priv->rate, leaving 44.1 kHz-family
playback running without its required APLL clock.

[ ... ]

> +static int mtk_dai_etdm_hw_params(struct snd_pcm_substream *substream,
> +				  struct snd_pcm_hw_params *params,
> +				  struct snd_soc_dai *dai)
> +{
> +	struct mtk_base_afe *afe =3D snd_soc_dai_get_drvdata(dai);
> +	struct mt8192_afe_private *afe_priv =3D afe->platform_priv;
> +	struct mtk_afe_etdm_priv *etdm_priv =3D afe_priv->dai_priv[dai->id];
> +	unsigned int rate =3D params_rate(params);
> +	unsigned int channels =3D params_channels(params);
> +	unsigned int width =3D params_physical_width(params);
> +	struct regmap *map =3D afe->regmap;
> +
> +	WRITE_ONCE(etdm_priv->rate, rate);

[Severity: Medium]
Can a concurrent mtk_dai_etdm_hw_params() and DAPM power update leave both
APLLs disabled or both enabled?

mtk_dai_etdm_hw_params() writes etdm_priv->rate under card->pcm_mutex,
while dapm_power_widgets() (for example via snd_soc_dapm_put_volsw())
holds only card->dapm_mutex and evaluates APLL1_W_NAME and APLL2_W_NAME in
separate loop iterations.  READ_ONCE()/WRITE_ONCE() does not make the pair
of checks atomic when switching rate families while ETDM Playback is
active, such as during pmdown_time after hw_free:

CPU0 (pcm_mutex)                  CPU1 (dapm_mutex)
                                  dapm_power_widgets()
                                    APLL1: mtk_afe_etdm_apll_connect()
                                      reads 48000 -> returns 0 (stays off)
mtk_dai_etdm_hw_params()
  WRITE_ONCE(etdm_priv->rate,
             44100)
                                    APLL2: mtk_afe_etdm_apll_connect()
                                      reads 44100 -> returns 0
                                      mt8192_apll2_disable()
                                        <-- both APLLs off

In the reverse 44.1 kHz to 48 kHz transition, both APLLs end up enabled at
the same time.  Updating etdm_priv->rate under
snd_soc_dapm_mutex_lock(dai->component->card) would serialize it against
DAPM evaluation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-aries-audi=
o-v2-0-1bfa21fab238@yahoo.com?part=3D9
