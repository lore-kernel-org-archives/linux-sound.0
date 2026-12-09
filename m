Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818035;
	b=OMRMPVl9sZf4bU3etOYxw+M5B8CdWWcVGXTFK5QmpXkYMRMf1Yerm5Rkp1l4bIhGt/zp
	 wwAvyvdzKZORuL76rbkxDpSYWMsh2pjQ5aeVHpaP+wkudry3rrBMKTlymsY4ZMJ65Xf+8
	 5AUHrlh5SOHj2ZdmJKoLlGtfdhfsytX01bJ3VsG3l7cu9GBro77Julh2Bu3uhy4baCOGI
	 IBUKzoNGthtAh+iA2cdZ6N/oCTUjlK7IqHfSfyXcc8/ZB8YJ5DYQkUe2dPzSxRguttzUv
	 gW9KWjeqHacZo5nymz+3H4Or5AYU4KUlOyGk7HIYIqwI1Eygl8kfi9bfLvu3sBiothA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818035;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=erWTvG3ARDjspTX+5+68/CSYpggTzuuV1Yuk+yPNpeU=;
	b=fy7B94PHs0IyOiMZHpDctIMih98Et7dUeQiwGn95niFPHCw+j4sNrhidkNEfFZusCrh9
	 uLbrzIjAHipE9nO3RQvQjLVLw4+ZljYQfB4qP8Xy5kKhIAEIZA+hu3UQGx5iITVdyDY7n
	 20Re+HG/AsFcYfzoK4DVRJyYlcClUWgIjQBrZ4NenkZOxNjsQBPMjozWms7u1L2qUePgR
	 1ojvLSywZfDO72MHGtQL/Cq7Nunv52aWVw2VjAPOVz7TaBOA0ufO0+V4mTCbsy5A+U6xO
	 58qmLNelHN8U0e3fBJWMewIVsDDN98UQ0CmbRfNIv3GScDLt3klJx8eSNJAi2v02/KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UT+wO8oY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED9C6606A31D;
	Wed,  9 Dec 2026 12:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UT+wO8oY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2821F00936;
	Wed,  9 Dec 2026 12:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818034;
	bh=erWTvG3ARDjspTX+5+68/CSYpggTzuuV1Yuk+yPNpeU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UT+wO8oYnC6bTqEUZxR5Zc2E1b3/9+UqvPuIvjaBkWR1IjRFUx4+7tBeEHeDywJuc
	 Kw6ywIu0FqM3BCxxDWJxuUmGUeHJJqts0CdTme/Bx0Z9G59C3C1rR1vLbNiP9CMgUL
	 fRWBS6obrTOedKRD3GeXXWTOj1AsCrVfXQnodm3+FTpruJI6Be6GJx5A6SGHVVYjOW
	 sK3Pb6doezrOdROsLJfH7wPpWjsY9PY5/Vz024KgO/V/Frj+Dzckty7ZTdweIgUQCt
	 mm4UW7UgKe7Xn2Kj5mGx+6/cL2E8gNkCqJ0uqz0ZskLfqp/SB/xgE1yVJ62WNpt+DB
	 QMKrmxMswJqMg==
Message-ID: <fda36e08-a807-4eae-9324-0d731efa7c54@kernel.org>
Date: Wed, 9 Dec 2026 13:07:11 +0100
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
Subject: Re: [PATCH 1/4] ASoC: Intel: bytcht_cx2072x: Disable jack detection
 on exit
To: Wong Steve <shyckless@gmail.com>, broonie@kernel.org, lgirdwood@gmail.com
Cc: cezary.rojewski@intel.com, liam.r.girdwood@linux.intel.com,
 peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com,
 kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
 perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208111717.1433-1-shyckless@gmail.com>
 <20261208111717.1433-2-shyckless@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261208111717.1433-2-shyckless@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 8-Dec-26 12:17, Wong Steve wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> byt_cht_cx2072x_init() enables jack detection on the codec with
> snd_soc_component_set_jack(), but nothing disables it again. The ASoC
> core used to call set_jack(NULL) when removing a component, until
> commit 7db53c21b1c3 ("ASoC: core: Remove invalid
> snd_soc_component_set_jack call"). Since then the machine driver has to
> do it.
> 
> The snd_jack behind byt_cht_cx2072x_headset is freed when the card is
> unbound, but the codec keeps raising jack interrupts, and the jack GPIO
> that cx2072x_set_jack() added keeps reporting them to the jack.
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
>  sound/soc/intel/boards/bytcht_cx2072x.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/sound/soc/intel/boards/bytcht_cx2072x.c b/sound/soc/intel/boards/bytcht_cx2072x.c
> index 0a7e6d2e37cb..ca7442fa5cfe 100644
> --- a/sound/soc/intel/boards/bytcht_cx2072x.c
> +++ b/sound/soc/intel/boards/bytcht_cx2072x.c
> @@ -103,6 +103,13 @@ static int byt_cht_cx2072x_init(struct snd_soc_pcm_runtime *rtd)
>  	return 0;
>  }
>  
> +static void byt_cht_cx2072x_exit(struct snd_soc_pcm_runtime *rtd)
> +{
> +	struct snd_soc_component *codec = snd_soc_rtd_to_codec(rtd, 0)->component;
> +
> +	snd_soc_component_set_jack(codec, NULL, NULL);
> +}
> +
>  static int byt_cht_cx2072x_fixup(struct snd_soc_pcm_runtime *rtd,
>  				 struct snd_pcm_hw_params *params)
>  {
> @@ -196,6 +203,7 @@ static struct snd_soc_dai_link byt_cht_cx2072x_dais[] = {
>  		.dai_fmt = SND_SOC_DAIFMT_I2S | SND_SOC_DAIFMT_NB_NF
>  					      | SND_SOC_DAIFMT_CBC_CFC,
>  		.init = byt_cht_cx2072x_init,
> +		.exit = byt_cht_cx2072x_exit,
>  		.be_hw_params_fixup = byt_cht_cx2072x_fixup,
>  		SND_SOC_DAILINK_REG(ssp2, cx2072x, platform),
>  	},

