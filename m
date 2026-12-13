Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155342;
	b=ZjXH8PyHoMEyIawbeX3cuGFqpB1IhdeN2hfTiZ4ewTuAH98U4k2fiPfmvOiYgeTMheWu
	 /eDwOKQUY8BHMTpZsuGhOOq21Kf1GDG7yAXXjb87VbishCtx4C0/nj06gR/+HZhXUItzX
	 jQu8ONNilMrpsD4F/OR8r0mqPovTCIEfmjluDaqdNCLU0PV8dKj/whviDlRzD8eRqik14
	 ytmh/kdNB6NIDSCirKcL0sHVjAjzkhbSFXQKx4hRlyXWibEcMybeQaOYkFE/EJ218VobN
	 z+dFKr7RxqOIz58C9ty9jyfBvjUnXaeRJ9kJb6rxOAp9/1PD6wqJsX/0KBTGMlA6eYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155342;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8//5fc3EIYyBca0ap1b3vS6jtpGk9uEBQOXVY9V+p1Q=;
	b=EmerTPiDmm2W4ZGcCQfvTFhaCRy64T81ucO0Z+c2etP3iSXGP0N5vX4PERQxkR4d5C+j
	 /e8C3YXHyME/a4jLsyzT8xgPDigimi2giK4iKNTgvl5mkei3uGs2VRDAAxsluOy+oU7bH
	 VOUPmYkFgYtVpah7nDu3BJVSv6luborrh6MwpkHZnmJ83jz+wp0ODigkKEMd3XU6J3eNK
	 cHbsFtDlfAG5Jew54D8WZAMOGOo9XEDExyfh81EU4QkiC8fKlZl1eYCAraJDpBRVV7qHI
	 iXAosnpOzZpa96H0g21u3fcGgU0sPRKuHRwpwCUvuf/eDj3mxtbIXKPfl78uBaX+aSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8N3xnCZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04793606A31D;
	Sun, 13 Dec 2026 09:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8N3xnCZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597971F00936;
	Sun, 13 Dec 2026 09:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797155341;
	bh=8//5fc3EIYyBca0ap1b3vS6jtpGk9uEBQOXVY9V+p1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F8N3xnCZFr3lqT627apOdseVKLhr0RcB+ud88Z2aNnh8WyBF+moPbl1X6ZpMutQij
	 0lWhsU1jBi0Jx9Eszt9W9EgFE/CzIuhuUN8lUoOIk+/YgBKZcypLwM4AFtNaSqNlqP
	 1kZPr9GmPPuI1uo4shcQ8irQnDziHwQo+3/llE8GHYAQ/Ymc0IRhJhHvonsT15AbDE
	 97aJqA6/gLUKPA+wiLODhsYqBfeQyA3nEe1mobEh4Qe1Gc71bPt4GElZRMtItzP1e2
	 r0ky0902XXcueI5pX0L7k9RbX3V3w2XljgOVDCc8frORan8DkAGb+Ve4ejlGttEyyp
	 rHFPFXXFH33ww==
Message-ID: <sashiko-outbox-266584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/11] ASoC: mediatek: mt8192: Add the enhanced TDM
 output
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-audio-v1-7-686258d9d0d8@yahoo.com>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
 <20261213-aries-audio-v1-7-686258d9d0d8@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:49:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: mt8192: ETDMOUT omits set_fmt() and hardcodes DSP_A
  master mode
- [Medium] ASoC: mt8192: unlocked etdm_priv->rate race and DPCM
  ETDM_OUT_EN ordering
- [Low] ASoC: mt8192: MTK_ETDM_RATES advertises unhandled 64000 Hz
  sample rate
--

commit 5a31e4c7ab27018a216a0069ebef658b4eae60f9
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: mt8192: Add the enhanced TDM output

This commit adds the ETDMOUT DAI, its DAPM mixers and routes, and the
MT6983 ETDM register definitions to the MT8192 AFE driver, registering
it on SoCs with has_etdm set.

> diff --git a/sound/soc/mediatek/mt8192/mt8192-dai-etdm.c b/sound/soc/medi=
atek/mt8192/mt8192-dai-etdm.c
> new file mode 100644
> index 0000000000000..a3d13b712f31f
> --- /dev/null
> +++ b/sound/soc/mediatek/mt8192/mt8192-dai-etdm.c
> @@ -0,0 +1,281 @@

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
> +	return mt8192_get_apll_by_rate(afe, etdm_priv->rate) =3D=3D cur_apll;
> +}

[Severity: Medium]
Can etdm_priv->rate race between mtk_afe_etdm_apll_connect() and
mtk_dai_etdm_hw_params()?

__soc_pcm_hw_params() calls mtk_dai_etdm_hw_params() under
card->pcm_mutex alone, while DAPM mixer updates and debugfs reads call
mtk_afe_etdm_apll_connect() under card->dapm_mutex alone:

CPU0                              CPU1
__soc_pcm_hw_params()             snd_soc_dapm_put_volsw()
  lock(&card->pcm_mutex)            lock(&card->dapm_mutex)
  mtk_dai_etdm_hw_params()          dapm_supply_check_power()
    etdm_priv->rate =3D rate;           mtk_afe_etdm_apll_connect()
                                        reads etdm_priv->rate
                                          <-- data race

Without shared locking or READ_ONCE()/WRITE_ONCE(), concurrent PCM
configuration and DAPM updates on APLL1/APLL2 consumers cause a data
race on etdm_priv->rate.

Separately, during DPCM dynamic routing on an active front-end,
snd_soc_dapm_put_volsw() runs dapm_mixer_update_power() before
snd_soc_dpcm_runtime_update(), asserting ETDM_OUT_EN and evaluating
mtk_afe_etdm_apll_connect() while etdm_priv->rate is still 0 or stale.

mtk_dai_etdm_hw_params() then updates ETDM_OUT1_CON0/CON1/CON4 while
ETDM_OUT_EN is already set, and dapm_power_one_widget() returns early
on the follow-up SND_SOC_DAPM_STREAM_NOP because ETDM Playback is
already powered, leaving the wrong APLL active for 44.1 kHz-family rates.

[ ... ]

> +	regmap_update_bits(map, ETDM_OUT1_CON0, ETDM_FMT_MASK_SFT,
> +			   ETDM_FMT_DSP_A << ETDM_FMT_SFT);

[ ... ]

> +static const struct snd_soc_dai_ops mtk_dai_etdm_ops =3D {
> +	.hw_params =3D mtk_dai_etdm_hw_params,
> +};

[Severity: Medium]
Should mtk_dai_etdm_ops implement .set_fmt instead of hardcoding
ETDM_FMT_DSP_A and CPU-master mode?

Because .set_fmt is omitted, snd_soc_dai_set_fmt() returns -ENOTSUPP,
which snd_soc_runtime_set_dai_fmt() silently ignores after configuring
the codec DAI.  Meanwhile, mediatek,mt6983-sound.yaml allows five
dai-format values and both cpu and codec clock providers on ETDM_OUT_BE.

A board DT selecting another format or a codec clock provider will
program the codec accordingly while ETDMOUT stays in DSP_A master mode,
corrupting framing or causing BCLK/LRCK bus contention.

Implementing .set_fmt to apply supported formats and reject unsupported
formats or clock roles with -EINVAL would prevent this mismatch.

[ ... ]

> +#define MTK_ETDM_RATES (SNDRV_PCM_RATE_8000_192000)

[Severity: Low]
Does MTK_ETDM_RATES unintentionally advertise 64000 Hz?

SNDRV_PCM_RATE_8000_192000 includes SNDRV_PCM_RATE_64000, but neither
etdm_fs_timing() nor etdm_interconn_rate() handles 64000 Hz; both fall
through to their 48000 Hz defaults and mtk_dai_etdm_hw_params() returns
0 with the wrong timing programmed into ETDM_OUT1_CON4.

Other mt8192 DAIs exclude 64000 Hz by listing SNDRV_PCM_RATE_8000_48000
along with 88200, 96000, 176400, and 192000 explicitly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-audi=
o-v1-0-686258d9d0d8@yahoo.com?part=3D7
