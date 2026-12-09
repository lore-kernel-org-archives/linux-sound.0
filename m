Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818047;
	b=OgrgLQm+1WuyHvWCJNl0OYemjGFfCzHSJbIm2LejyQx9iSF7/AREKB1B+i5UCwWowWhB
	 fl5cdf/FBn+BjuKQOcnxdq9555hcaHpedG3T/wdPUTZxI3tCg38xX8PFPePQXiQuWvuw3
	 N1mWylGGu9vKeK/BCY6s5tAoKKnJqir5fMsWpjvJAD+3xKet99tlW82eklUJS3j2TM2Kl
	 WrJ84ZdWzjTgbv43zR0NKhw+c2S0LvdWFdrA0+XhxqSB8g+Y813GHLbzJ38ZGsw346+vl
	 N3ifJO0FIj/+9kDYeTBvgU/mCH1Usxs9PV5XBeqnrDvrhejDfz2T5c+glVXZW5OzN/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818047;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZEVZt5ZZn35FyaLgHOvd0neJDqhgxG9gcX1Gz0KvfgI=;
	b=pEpHr7y5+RWojbskTVSWYEUfx1/e/bQ2ce6JuEBZ3avy69/sqYrBKfVBTryj0dXrQGLY
	 3nfL9tpTkyWhNuhbBEJ1GDGNbULmnue3OCOPDMibjgZvX2E2mIRhsJkZy5BQwbuG/B0zY
	 YrDlyWRDAhvFVXsMgCnSCFdd7lgmHb/++pKixSlTGaPDlwnk+ZgYvgvQ8e9I4YHgWlYNi
	 B6p3WRNNmM4/y2NPjjCOML/N/FZd4k+2jeO9JJNibLB25Vdt2BkR2FabkYjKUC4Gf+A4R
	 MXk5eOce4bYYlIRAIW2+WAG4MUssuMH+zP13X9ce4ccUStZN4krbz2m/RSG/cDjD3KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jB+yQpkQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5470E606A31D;
	Wed,  9 Dec 2026 12:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jB+yQpkQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870881F0092B;
	Wed,  9 Dec 2026 12:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818047;
	bh=ZEVZt5ZZn35FyaLgHOvd0neJDqhgxG9gcX1Gz0KvfgI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jB+yQpkQqdXlFCgLj71/YQDoNHn3rLDyFgAY1Gwo5CKz6z1zRJw7IsyWRl8aMzs4z
	 C5+zM0HYQ1iVo7iaYL3yFXXp0GiP6DVapy3ad6Ue1Ux3Rb8xP+fUnWyl6cRYzZRApX
	 mTc8rmTe0KN6tiBD4u6EO4TDYUlC4c5f2yBgpIq/+7fAFnzZr4vzTFC9A17T2Sxj/u
	 UzOoUFdHJIer4gSotb+9jA6F/NNVwzpOkGsRvE5mtJLNQXkA+D4koHYRTSG6YIaV/U
	 U8Fum7yN7SIHuKesXW7peJUmm2PVKNYAUdOf3azOd8jsB0GITNJPhY6D8pO8P67tSL
	 BimdhmvfAlA2A==
Message-ID: <c764a0ad-459c-462d-b477-5d436a2af803@kernel.org>
Date: Wed, 9 Dec 2026 13:07:23 +0100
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
Subject: Re: [PATCH 2/4] ASoC: Intel: bytcht_es8316: Disable jack detection on
 exit
To: Wong Steve <shyckless@gmail.com>, broonie@kernel.org, lgirdwood@gmail.com
Cc: cezary.rojewski@intel.com, liam.r.girdwood@linux.intel.com,
 peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com,
 kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
 perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208111717.1433-1-shyckless@gmail.com>
 <20261208111717.1433-3-shyckless@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261208111717.1433-3-shyckless@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 8-Dec-26 12:17, Wong Steve wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> byt_cht_es8316_init() enables jack detection on the codec with
> snd_soc_component_set_jack(). The driver clears the jack again on
> suspend, but not in its exit callback. The ASoC core used to call
> set_jack(NULL) when removing a component, until commit 7db53c21b1c3
> ("ASoC: core: Remove invalid snd_soc_component_set_jack call"). Since
> then the machine driver has to do it.
> 
> Without it, the es8316 keeps its jack interrupt enabled and reports to
> priv->jack after the card is unbound, when the snd_jack behind it has
> been freed, and after the machine driver is unbound, when priv->jack
> itself has been freed.
> 
> Clear the jack in the exit callback, before MCLK is disabled.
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
>  sound/soc/intel/boards/bytcht_es8316.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/sound/soc/intel/boards/bytcht_es8316.c b/sound/soc/intel/boards/bytcht_es8316.c
> index dff8c25e5c14..9759af0b03e1 100644
> --- a/sound/soc/intel/boards/bytcht_es8316.c
> +++ b/sound/soc/intel/boards/bytcht_es8316.c
> @@ -268,9 +268,11 @@ err_disable_mclk:
>  
>  static void byt_cht_es8316_exit(struct snd_soc_pcm_runtime *runtime)
>  {
> +	struct snd_soc_component *codec = snd_soc_rtd_to_codec(runtime, 0)->component;
>  	struct snd_soc_card *card = runtime->card;
>  	struct byt_cht_es8316_private *priv = snd_soc_card_get_drvdata(card);
>  
> +	snd_soc_component_set_jack(codec, NULL, NULL);
>  	byt_cht_es8316_disable_mclk(priv);
>  }
>  

