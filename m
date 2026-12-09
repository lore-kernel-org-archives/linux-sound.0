Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818297;
	b=mYSYSNmQPqYEFwcbxWqbZMMtt+HcjGUeK51aJdfp55zoVc//RK+lEpiEi7z20YXY0uSG
	 c9P9Czdu8VZqf4JKkeLX/fRWLcueXcs6Tec6trnXwUMZxVYx7L6jNOI5xdZDnglClJmi1
	 ssvmUMK029oRSSanU84TeoGvndFwYpZFWAA+lKYnTY+FxYsODUzc11d17qF1tcBN7RL+k
	 pWoigyTeitOw5tnEGPCdZocgEVYyw9Jt1eqQmJjkbVK+6gPXdegm5W+hw6fdIrEHfQe+i
	 sLB8K0MP24Q/ULGGogv7EjOdXxZHuVOXKdocYx8tip2nEgoIjlKLKjj6oWS+Dgghweg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818297;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cIi0/xCpFmarbDa7mh+3DNtcAGJ0mm7rKIohtgBuyX0=;
	b=hGGy/jbJEiEIb/450vgUgZ/VML+G/V2M7bwmK0DLVIQxpVd0aLNPimTIsub5WOcjr/C7
	 1cjoq9uM6528DHO3yBwgnt9S3tyyEkUPNhrdiLxY0drsc0RMY1Ba3B9n9nfH30Ud7ecOV
	 ssqSEFtGRQFC+XRJ69+M7TD39fhAndqQDJWxi43SEGuTbCl0cEAOIHeAjB7WLqpONcsqw
	 0tr0vAhY2RZBG3CDSSqlFnyw755Nu1LodwF7d+78HfUTp2tWs/9D1KZmZnxlqw0SNnakQ
	 R1+gR14E+MmAW7+4fDQbfA4sDzxjob/4m3qRwHm1IXflfhaEfMNZg4KmqQtv1imemzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mECaLAoV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247B4606A31D;
	Wed,  9 Dec 2026 12:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mECaLAoV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 658C81F00A10;
	Wed,  9 Dec 2026 12:11:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818297;
	bh=cIi0/xCpFmarbDa7mh+3DNtcAGJ0mm7rKIohtgBuyX0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mECaLAoVa3YWKXeXgbsw1nbO4n5CZ1TOAQpizlfU4bSQqHYj/MzGMOXh2PXCj1jeA
	 VQoqMXKpIRsmF7IPhp253GPwv6fCmMD3ObFpskzGBX7m5iTUT8LPYGKFURzn31y/2a
	 mjnB2eA5Q/FYfjpy1wF93Y4kKqxMpt7hhM8iXFyw5g8Pwu0o3n3uF9eKl/bwHcBtwR
	 ztlCF89uQFBEaNSZipEOdIWFn7aa950d7+VE8XCHOuIN78p5eMcMQH4qBOWqrBzkYa
	 6fdM33gjwBtoH7aa42uV93vmwkpSak4S95oxpJ7MtxJ59+kw9UpJ5Nhq79vdqtyC9l
	 Dae84S158CaYg==
Message-ID: <5a5d2bed-26fc-4bc4-9053-2c3f6b5eb36b@kernel.org>
Date: Wed, 9 Dec 2026 13:11:33 +0100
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
Subject: Re: [PATCH v3 5/5] ASoC: Intel: bytcr_wm5102: Disable jack detection
 on exit
To: Wong Steve <shyckless@gmail.com>, broonie@kernel.org, lgirdwood@gmail.com
Cc: ckeepax@opensource.cirrus.com, patches@opensource.cirrus.com,
 perex@perex.cz, tiwai@suse.com, cezary.rojewski@intel.com,
 liam.r.girdwood@linux.intel.com, peter.ujfalusi@linux.intel.com,
 yung-chuan.liao@linux.intel.com, kai.vehmanen@linux.intel.com,
 pierre-louis.bossart@linux.dev, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208111622.1453-1-shyckless@gmail.com>
 <20261208111622.1453-6-shyckless@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261208111622.1453-6-shyckless@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 8-Dec-26 12:16, Wong Steve wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> byt_wm5102_init() enables jack detection on the codec with
> snd_soc_component_set_jack(), but nothing disables it again. The ASoC
> core used to call set_jack(NULL) when removing a component, until
> commit 7db53c21b1c3 ("ASoC: core: Remove invalid
> snd_soc_component_set_jack call"). Since then the machine driver has to
> do it.
> 
> For the arizona codecs, jack detection keeps the jack, MICDET and HPDET
> interrupts of the MFD requested and reports events to priv->jack. When
> the card is unbound, the snd_jack behind priv->jack is freed with it,
> and when the machine driver is unbound, priv->jack itself is freed too.
> A later plug or unplug event can then report to freed memory.
> 
> Add an exit callback to the dai_link that clears the jack again, like
> the init callback sets it.
> 
> Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
> Cc: stable@vger.kernel.org
> Suggested-by: Hans de Goede <hansg@kernel.org>
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
>  sound/soc/intel/boards/bytcr_wm5102.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/sound/soc/intel/boards/bytcr_wm5102.c b/sound/soc/intel/boards/bytcr_wm5102.c
> index 9bccaccd6a7b..8a93282d2ed7 100644
> --- a/sound/soc/intel/boards/bytcr_wm5102.c
> +++ b/sound/soc/intel/boards/bytcr_wm5102.c
> @@ -375,6 +375,13 @@ static int byt_wm5102_init(struct snd_soc_pcm_runtime *runtime)
>  	return 0;
>  }
>  
> +static void byt_wm5102_exit(struct snd_soc_pcm_runtime *runtime)
> +{
> +	struct snd_soc_component *component = snd_soc_rtd_to_codec(runtime, 0)->component;
> +
> +	snd_soc_component_set_jack(component, NULL, NULL);
> +}
> +
>  static int byt_wm5102_codec_fixup(struct snd_soc_pcm_runtime *rtd,
>  				  struct snd_pcm_hw_params *params)
>  {
> @@ -490,6 +497,7 @@ static struct snd_soc_dai_link byt_wm5102_dais[] = {
>  						| SND_SOC_DAIFMT_CBC_CFC,
>  		.be_hw_params_fixup = byt_wm5102_codec_fixup,
>  		.init = byt_wm5102_init,
> +		.exit = byt_wm5102_exit,
>  		SND_SOC_DAILINK_REG(ssp0_port, ssp0_codec, platform),
>  	},
>  };

