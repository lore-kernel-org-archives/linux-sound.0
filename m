Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830145;
	b=1PKWrsYLW0tWRX/KU0p5XyzsLQpsrGmT0+y9zY7/Nv485nEBC76Mxx4pDxgwxDJtwT4A
	 zVweKefkcBISBAlCpU1Df51NYYepggpc5ULv5u6/oqK0OSugCMdA+C/4kf6gOi0hDnQNz
	 BGg/8ePQu+BzrC7EwNRv3vs4muKAaFY7mU+bCEd4xtqndu4Pm3zDwEA4K45MuBIuIEPHy
	 A78Zpm0d8UgA9KrSBoWR+WE+CjpnVCMj4UEpQT9VkoYS3+0Kihsh5gFlhMqXsbCs20IR6
	 jDSDZRlavpW8euPEuvySnFXsR1ZSy3/kB7c0e+S1dykJMaS/W/Ff8NAFJfeo0b3MF2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830145;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wG2ByUGu62x8A6NNdgJe11GQpJ1ryZsA5vNFkCI5KWU=;
	b=Yxvre5cK9l9iZC3pSrBSWrGaT7/PqFi/pxqVyWmyahBq8k5kfidErQLdhk3rWW9QmmF9
	 6vEE0+mR5tcrXpRpf8l2tJRbNwsZDkpQO4XGjZeCdxDgdviduYal+ydw1A+BRvH+9oABy
	 lj/EFwa+KBsA8VsZ7Y9+B9z1xfb2ShFbfGTGDROtbCDZ7eXKjWDjjLEC9MmASA1twvw42
	 ac8qekT91bmAXWxGYqfD0hLgdo+Q+P/VgDut8VxUQvIzQQVkw/VoPm/jB5UWmruiYOBgC
	 R0BxhQliSPW1mDzrOY5a2QOVGOiNKpwM51gyiOyDnpbk7BBIfjGvW06Rpe0vivPBtBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/dLgVI2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC2D606A688;
	Wed,  9 Dec 2026 15:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/dLgVI2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD72A1F0092B;
	Wed,  9 Dec 2026 15:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830145;
	bh=wG2ByUGu62x8A6NNdgJe11GQpJ1ryZsA5vNFkCI5KWU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=R/dLgVI2pxHVunOcFFy+GkfxwIrppW9Is1CKPHMmhtwPE593XVnejB8HqqyNArrrW
	 qdJN2fS0vYC9Svj/VvvrhBkpFs6/F6VOlXL0UiAfY5Em89DtAQCuCtuFfwh8KDPnlI
	 V3YhxUrzIXLD8QuXjwkJO0qfXhmc6HetPYuK6gO4kipGW+cx2B/FoxHrx/fVMjfxg+
	 hGXFif7wzvaz5Ufgh4upguQ21rA4XhfkENWrhpip2HhOwHWWlWS1pI0nP/v12mzoC5
	 9yWW7FcaeUKSOuFLbr9pffDY7UhWQ3r1NQ7jksfN1Df2IRYRKi4jSHZ+2hI1keZUAN
	 6X5FTzDLMXYkQ==
Message-ID: <6e105033-5463-4238-b9cf-52dd5d0335d7@kernel.org>
Date: Wed, 9 Dec 2026 16:29:01 +0100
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
Subject: Re: [PATCH v2 3/5] ASoC: Intel: bytcr_rt5640: Disable jack detection
 on exit
To: shyckless@gmail.com, lgirdwood@gmail.com, broonie@kernel.org
Cc: liam.r.girdwood@linux.intel.com, yung-chuan.liao@linux.intel.com,
 linux-kernel@vger.kernel.org, cezary.rojewski@intel.com, tiwai@suse.com,
 pierre-louis.bossart@linux.dev, kai.vehmanen@linux.intel.com,
 linux-sound@vger.kernel.org, oder_chiou@realtek.com, perex@perex.cz,
 peter.ujfalusi@linux.intel.com
References: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
 <20261209-intel-jack-exit-v2-3-cb56a8ceec71@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261209-intel-jack-exit-v2-3-cb56a8ceec71@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 9-Dec-26 13:39, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> When a jack-detect source is configured, byt_rt5640_init() enables jack
> detection on the codec with snd_soc_component_set_jack(). The driver
> clears the jack again on suspend, but not in its exit callback. The ASoC
> core used to call set_jack(NULL) when removing a component, until
> commit 7db53c21b1c3 ("ASoC: core: Remove invalid
> snd_soc_component_set_jack call"). Since then the machine driver has to
> do it.
> 
> Without it, the rt5640 keeps its jack interrupt and work running and
> reports to priv->jack after the card is unbound, when the snd_jack
> behind it has been freed, and after the machine driver is unbound, when
> priv->jack and priv->jack_data have been freed.
> 
> Clear the jack in the exit callback, under the same condition as in
> byt_rt5640_init(), after freeing the jack GPIOs, in the reverse order
> of init.
> 
> Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
> Cc: stable@vger.kernel.org
> Suggested-by: Hans de Goede <hansg@kernel.org>
> Acked-by: Cezary Rojewski <cezary.rojewski@intel.com>
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
> Compile tested on x86_64 (W=1, no new warnings). I don't have hardware
> with these codecs.
> ---
>  sound/soc/intel/boards/bytcr_rt5640.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/sound/soc/intel/boards/bytcr_rt5640.c b/sound/soc/intel/boards/bytcr_rt5640.c
> index 623d98f382ae..679959bb910b 100644
> --- a/sound/soc/intel/boards/bytcr_rt5640.c
> +++ b/sound/soc/intel/boards/bytcr_rt5640.c
> @@ -1502,6 +1502,7 @@ static int byt_rt5640_init(struct snd_soc_pcm_runtime *runtime)
>  
>  static void byt_rt5640_exit(struct snd_soc_pcm_runtime *runtime)
>  {
> +	struct snd_soc_component *component = snd_soc_rtd_to_codec(runtime, 0)->component;
>  	struct snd_soc_card *card = runtime->card;
>  	struct byt_rt5640_private *priv = snd_soc_card_get_drvdata(card);
>  
> @@ -1509,6 +1510,9 @@ static void byt_rt5640_exit(struct snd_soc_pcm_runtime *runtime)
>  		snd_soc_jack_free_gpios(&priv->jack2, 1, &rt5640_jack2_gpio);
>  		snd_soc_jack_free_gpios(&priv->jack, 1, &rt5640_jack_gpio);
>  	}
> +
> +	if (BYT_RT5640_JDSRC(byt_rt5640_quirk))
> +		snd_soc_component_set_jack(component, NULL, NULL);
>  }
>  
>  static int byt_rt5640_codec_fixup(struct snd_soc_pcm_runtime *rtd,
> 

