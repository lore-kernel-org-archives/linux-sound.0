Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457258;
	b=nGdJJ499+v4UYfxLoo+Ty3FnAXUcqc+c+p8LENykXOogEz7r2iqlizQul86NltZeTLby
	 9ANbxcvEVBgonetw/j3EWazEMmaKb19nloutIO/ll95OGqVEOn72RP9eOBOKQfZJeCxQ7
	 /wNIxHl5SE9eN3kZhbTC9va0PUhzfD594jlLEUsWQlwL8JGJAbuuLnZ9CurgtPrmxRQhL
	 N/ClIt2LLUNiodNZpKCAW0NOBqNPI2/72CsmeneiipxMy1rMzMKAd8GhIubtWoB6m/BV7
	 uyh0BmgKOUBnQQ33WDtc59tBpiEK/L5933vXJZiYA5ixsESm9Sc8VFdeI5HIvAQ3G8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ChajowNTOWiJ//eezQpfcKyTlWN7nLi5mzMddeuSP5Q=;
	b=ckHWEU4bVbmIZWh04nN/UuKn+oZoXhgZy9G7FRYPPrh6812oNoU7RfF5a4buZhYWJFKp
	 rrwRUNYZW99SUb9s7891t/l46+VXDhtb6NpqKJxwJFoMyDEbd/AZf2PoRo9qVOxA+p6Ud
	 tk67BzdVlEKQUeYBHADvuWNBNES49V+oJasGL/5TF7br9IQURjNmxT+epmkEX6db6MlgW
	 1BFL1zz4rSXUlmWOLHFG8lXyApl84/GRD274+1hC2FWBJ42ck61QptOqm2DTNm959ZvSv
	 YY9S86Ul5MUUpyVmLzUPOgo0pjFQw/1tO79gvCLzCj5ATPdq8652aIawVA0SRkEatsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaJKxNZj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F9F606A685;
	Wed, 16 Dec 2026 21:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaJKxNZj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8793F1F01562;
	Wed, 16 Dec 2026 21:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457257;
	bh=ChajowNTOWiJ//eezQpfcKyTlWN7nLi5mzMddeuSP5Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WaJKxNZjjLkwK8I3w/TehnDDwmhGbR/o4JkpXGqSIVm28NrKRbj/31+9g5j5OEzmq
	 LuWsBhCpjvUeUEeyoXF+khcNzgtEqcxUUV5YHFg+TajcNSkjiUO8QvdG82sAFP+Xiv
	 wuj26I87jHXISSpiZtC1LQjbmqTQV4iO30CxVIMEi62UpGW+DDFiP7dwrmu4185Kzd
	 DZo7pBCbWXPfuHui+r3mJvMs9a6S7HmrjW2ZZCobxBrjBRCIaLv+YbtKau/17mvF92
	 MPA1PFQIKdIGuFcYb6gRAS0XszYNnr3UspjtsR9kb4PDGOaiPxCgZ+k3PekHgSL2mA
	 dbw9jcxYTFCXQ==
Message-ID: <sashiko-outbox-273979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/16] ASoC: mediatek: mt8192: Add the enhanced TDM
 output
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-aries-audio-v3-11-d756b6ec56c3@yahoo.com>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-11-d756b6ec56c3@yahoo.com>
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
Date: Wed, 16 Dec 2026 21:40:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: mt8192: regmap_set_bits() on AFE_CONN_24BIT_2 can skip
  write on resume
- [Medium] ASoC: mt8192: stale APLL1/APLL2 selection in
  mtk_dai_etdm_hw_params()
--

commit 90ba79cdcada3300c6f0f5b2a95cdc4c1254dbc5
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: mt8192: Add the enhanced TDM output

This commit adds an ETDM output DAI driver for the MT6983 AFE, along with
its interconnect mixer controls, DAPM routes, and 24-bit output
configuration.

[ ... ]

> diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/media=
tek/mt8192/mt8192-afe-pcm.c
> index 46afaf29c5e25..89b6403311a6a 100644
> --- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> @@ -2124,6 +2124,9 @@ static int mt8192_afe_runtime_resume(struct device =
*dev)
>  	/* set all output port to 24bit */
>  	regmap_write(afe->regmap, AFE_CONN_24BIT, 0xffffffff);
>  	regmap_write(afe->regmap, AFE_CONN_24BIT_1, 0xffffffff);
> +	if (afe_priv->data->has_etdm)
> +		regmap_set_bits(afe->regmap, AFE_CONN_24BIT_2,
> +				AFE_CONN_24BIT_O64 | AFE_CONN_24BIT_O65);
> =20
>  	/* enable AFE */
>  	regmap_update_bits(afe->regmap, AFE_DAC_CON0, AFE_ON_MASK_SFT, 0x1);

[Severity: Medium]
Can regmap_set_bits() skip writing AFE_CONN_24BIT_2 to hardware on resume?

If O64 or O65 is already set in hardware at probe time (for example across
an unbind/rebind when has_audiosys_reset is false), regmap captures those
bits in reg_defaults[].  After a suspend that powers off the audio domain
and resets AFE_CONN_24BIT_2 to 0, regcache_sync() skips registers whose
cached value matches reg_defaults[], and regmap_set_bits() then skips the
write because the cached bits already match.

That leaves O64 and O65 in 16-bit mode instead of 24-bit mode, corrupting
24-bit and 32-bit ETDM playback on channels 3 and 4.  Using
regmap_write_bits() would force the write on every resume.

[ ... ]

> diff --git a/sound/soc/mediatek/mt8192/mt8192-dai-etdm.c b/sound/soc/medi=
atek/mt8192/mt8192-dai-etdm.c
> new file mode 100644
> index 0000000000000..2f03bd84be45a
> --- /dev/null
> +++ b/sound/soc/mediatek/mt8192/mt8192-dai-etdm.c
> @@ -0,0 +1,339 @@

[ ... ]

> +static int mtk_dai_etdm_hw_params(struct snd_pcm_substream *substream,
> +				  struct snd_pcm_hw_params *params,
> +				  struct snd_soc_dai *dai)
> +{
> +	struct mtk_base_afe *afe =3D snd_soc_dai_get_drvdata(dai);
> +	struct mt8192_afe_private *afe_priv =3D afe->platform_priv;
> +	struct mtk_afe_etdm_priv *etdm_priv =3D afe_priv->dai_priv[dai->id];
> +	struct snd_soc_dapm_context *dapm =3D snd_soc_component_to_dapm(dai->co=
mponent);
> +	unsigned int rate =3D params_rate(params);
> +	unsigned int channels =3D params_channels(params);
> +	unsigned int width =3D params_physical_width(params);
> +	struct regmap *map =3D afe->regmap;
> +
> +	/* The APLL routes are checked when the stream is powered up */
> +	snd_soc_dapm_mutex_lock(dapm);
> +	etdm_priv->rate =3D rate;
> +	snd_soc_dapm_mutex_unlock(dapm);

[Severity: Medium]
Does updating etdm_priv->rate here leave the wrong APLL powered when ETDM
Playback is already active?

When playback switches between the 48 kHz (APLL2) and 44.1 kHz (APLL1)
families within pmdown_time, __soc_pcm_prepare() cancels the pending
power-down work while ETDM Playback is still powered on.  Because the
widget's power state does not change, dapm_power_one_widget() returns
early without re-evaluating the APLL1_W_NAME and APLL2_W_NAME supply
routes via mtk_afe_etdm_apll_connect().

This leaves the previously active APLL enabled and the newly required APLL
disabled, breaking ETDM clocking and playback on the new rate family.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aries-audi=
o-v3-0-d756b6ec56c3@yahoo.com?part=3D11
