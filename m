Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818064;
	b=Em1nnKJG84Hh+HbHXbgS99gxqS5MceH1CtXO0KxAIU2DImis+IAeTeOc94kSMK9xyTs3
	 n1S+Qse3Z2CmFv36pAOkMxYJFNVfyJhXT0Ul/BI1nfAiY5usYqsKfZYIuJfmm0fh1IyJi
	 lyyb5SlFo1XDPymfPBvRSY9EQM9ekH96lA4AzIZHVL27+LNYprn6rPdM4WaYaxAsmkxIk
	 C1zKv5Pa8Rfb+4ebZzcb+InFN1ua2LN1B6XcgOUHtpNnCJ3lOU3kyDub4MVhRRtXM32fV
	 t2FzQspUZr3SzBOq1PX/j0e/6a89LbiEJiy2rHXcGYyLKlbwnZ2qgQ+CvMsq9bGBGqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818064;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=EANg3EO7Q44KRMW8PUHS6UfgtuZUlxJYiVJ+1kVYsiE=;
	b=FTIY0I9Gqe0zDWkQmLIUzePvLJrLbLlXyDkc59IlSTcgpFuoxAYAXMTdXFXaiZGCKEOK
	 hmtzs1mbelsptvHQx69/UlU3fjnvb+Ixg/A9rHXyFubwFXGXYCwacYzJdU6aVHS97kUtP
	 VpcFw5Gm6hcp0BIfOPG9PKIfOdq1nJ0AAeCE6Emzmom5ZdA4Ufn1/uzGXuHt2D9MJzjm3
	 LmPj154Bbqjtq0Jk+PBMaiq9rPmsiC0tZ3R7IVc3bO76sYsczURhf916PrFN7mj+waw7P
	 QbOqMEU+ydO9bDFPgEeDt16yI/4ffkveGMsyxKebQ2LiBWc+2iW1lFE/JTCfNZBsTCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHEecjY1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B214D606A31D;
	Wed,  9 Dec 2026 12:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHEecjY1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8BA1F0092B;
	Wed,  9 Dec 2026 12:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818064;
	bh=EANg3EO7Q44KRMW8PUHS6UfgtuZUlxJYiVJ+1kVYsiE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AHEecjY1n21cALW84VuYpLydgDPF8F1g4+8dEyFcTOr0BIuA6nohdmofoZbLCEub0
	 j0jlhd15V4RP5+Q7HLH3YwWdx6JJ2HoOPgqoPvEcVfQVkkIBsPiSjsETdZ9eZpYDcK
	 3Jg6qJhQf0nrXYih0vsqlJQ4tYrm3MYRee6nPk2fd9VRWpuVexCHugGxleJ0HYfv/H
	 xAKR+k+HhaXRjyDHLkDLmXnKPDQKfaoXD2Q3e0BI2SYvSc9v2f7CV4qqBUeRFgzhNf
	 ltzOJvFyLCTDS3w2i70xW3PVpxh1oty8hyx1KWIkcR+0y/RERyp74CSKFamY2tvBpU
	 kXeJgfclfxNOw==
Message-ID: <6f2f21dc-375c-49c8-be44-686c7c787d49@kernel.org>
Date: Wed, 9 Dec 2026 13:07:40 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] ASoC: Intel: bytcr_rt5651: Disable jack detection on
 exit
To: Wong Steve <shyckless@gmail.com>, broonie@kernel.org, lgirdwood@gmail.com
Cc: cezary.rojewski@intel.com, liam.r.girdwood@linux.intel.com,
 peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com,
 kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
 perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208111717.1433-1-shyckless@gmail.com>
 <20261208111717.1433-5-shyckless@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261208111717.1433-5-shyckless@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 8-Dec-26 12:17, Wong Steve wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> byt_rt5651_init() enables jack detection on the codec with
> snd_soc_component_set_jack() when a jack-detect source is configured or
> an hp-detect GPIO is present. The driver clears the jack again on
> suspend in the jack-detect source case, but the dai_link has no exit
> callback. The ASoC core used to call set_jack(NULL) when removing a
> component, until commit 7db53c21b1c3 ("ASoC: core: Remove invalid
> snd_soc_component_set_jack call"). Since then the machine driver has to
> do it.
> 
> Without it, the rt5651 keeps its jack interrupt and work running and
> reports to priv->jack after the card is unbound, when the snd_jack
> behind it has been freed, and after the machine driver is unbound, when
> priv->jack and the hp-detect GPIO, which is devm-managed on the machine
> device, have been freed.
> 
> Add an exit callback that clears the jack, under the same condition as
> in byt_rt5651_init(). rt5651_set_jack(NULL) disables the codec IRQ
> unconditionally, so it must not be called if jack detection was never
> enabled.
> 
> Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
>  sound/soc/intel/boards/bytcr_rt5651.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/sound/soc/intel/boards/bytcr_rt5651.c b/sound/soc/intel/boards/bytcr_rt5651.c
> index a307053fcfac..91534febd332 100644
> --- a/sound/soc/intel/boards/bytcr_rt5651.c
> +++ b/sound/soc/intel/boards/bytcr_rt5651.c
> @@ -709,6 +709,15 @@ static int byt_rt5651_init(struct snd_soc_pcm_runtime *runtime)
>  	return 0;
>  }
>  
> +static void byt_rt5651_exit(struct snd_soc_pcm_runtime *runtime)
> +{
> +	struct snd_soc_component *codec = snd_soc_rtd_to_codec(runtime, 0)->component;
> +	struct byt_rt5651_private *priv = snd_soc_card_get_drvdata(runtime->card);
> +
> +	if (BYT_RT5651_JDSRC(byt_rt5651_quirk) || priv->hp_detect)
> +		snd_soc_component_set_jack(codec, NULL, NULL);
> +}
> +
>  static int byt_rt5651_codec_fixup(struct snd_soc_pcm_runtime *rtd,
>  			    struct snd_pcm_hw_params *params)
>  {
> @@ -827,6 +836,7 @@ static struct snd_soc_dai_link byt_rt5651_dais[] = {
>  						| SND_SOC_DAIFMT_CBC_CFC,
>  		.be_hw_params_fixup = byt_rt5651_codec_fixup,
>  		.init = byt_rt5651_init,
> +		.exit = byt_rt5651_exit,
>  		.ops = &byt_rt5651_be_ssp2_ops,
>  		SND_SOC_DAILINK_REG(ssp2_port, ssp2_codec, platform),
>  	},

