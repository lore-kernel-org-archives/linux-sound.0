Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818245;
	b=b3uS5FjWtkJn+qXHNOshLS1T0XzUoh1c8MypuKSbhx0oU1A2rQxuL3yHV3V7OUt6mBH8
	 aU3osZX/Ej9B2m1/3QCRYbkFlU3ZBRCaiRQMP+QqaBRz1fAl79jamDJj/m+n6Y0+YoDDF
	 Eyy9FZGu/I3pVQLxyixslgen01m4fnK21EXuaY9DsFKzezotd95ihf04EW6B5au0GyonB
	 BzsEHKkcYlJ9Tdb+RlK/n5KgDTBBPeXV2DtsKcXBluUxiI7SyyYn1qU3G4vSQ71dg5KJh
	 75ldtXuJKI3gaWNFSUeWRfpUH2bfihkLKUXiGfbFXI+rKT+Ve3XcM3TCF1OUQRF1PMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818245;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=br5u+38B4MzlNTuveWAD4JsmKeL8482XDFlXFf80MN4=;
	b=BA+0BGsWjzjlQ51NA5QTdK6CHlpzvFyMIqnyv9Eb4STHNWizIUw+6hmC3cq9ESFu+79E
	 qTfYl+ZnfN/lG/9nM1sp6GdtTxp6kNniqG6Pwu9Qu02VpjCAtfaXtNCR/2hc7SguSSIeW
	 zoCs7ivf9YxtbUK9DvsuESrmg9WNPPgrbT6Zkxzyl8cq94ZGdLv6RcNNHvUGrb+IOXM4g
	 RsGpAEiJd+mW669iBoBu+8yT6jLRtYwiOUkP8d6HwRzGN1GfwMej7EVursakh5TlX5IMo
	 qxbGUJXdD/orZhdJZSQwX890Ef5+oBZ7mc3RoRl9CJK8bx0m+zwdOTVtat56UFI7udQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FH8N29Z6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8038606A32F;
	Wed,  9 Dec 2026 12:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FH8N29Z6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 946DD1F00936;
	Wed,  9 Dec 2026 12:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818245;
	bh=br5u+38B4MzlNTuveWAD4JsmKeL8482XDFlXFf80MN4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FH8N29Z6h+QoD7ZA0wOv5Qht3bZfnBUAUlvybGHbdBJdywn1NjQXTra39nsJZz+0S
	 F/TlzUUG7oxIXSijGCXa2a2U1E7VUxVyN7T9Bg8MpeQbp5UWrb6jRF9a02p4RTaGH0
	 yEw0OrAOKByBI7YwAcskA7np0TKkMOw1WnqFrDVCjHSePS6E5FIJFlnzUV9Hr3cmwW
	 AogBCn4t8mQN79gqjM/GfSQq9y6QMa5S+qInY33z8VyuKjGdNUa9/RJPqED3V8O10B
	 TgTxLTWOqdDNfsXwObN1nCvQZG/wFgXEKGYs19Jh2vW4urWTsZGcrQslgxSLeXTr47
	 TG6d3Nb0xvPRA==
Message-ID: <b1b6f284-3b9e-4750-bb14-c53e7c8476a1@kernel.org>
Date: Wed, 9 Dec 2026 13:10:41 +0100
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
Subject: Re: [PATCH v3 1/5] ASoC: arizona-jack: Finish HPDET and reset state
 when disabling jack detection
To: Wong Steve <shyckless@gmail.com>, broonie@kernel.org, lgirdwood@gmail.com
Cc: ckeepax@opensource.cirrus.com, patches@opensource.cirrus.com,
 perex@perex.cz, tiwai@suse.com, cezary.rojewski@intel.com,
 liam.r.girdwood@linux.intel.com, peter.ujfalusi@linux.intel.com,
 yung-chuan.liao@linux.intel.com, kai.vehmanen@linux.intel.com,
 pierre-louis.bossart@linux.dev, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208111622.1453-1-shyckless@gmail.com>
 <20261208111622.1453-2-shyckless@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261208111622.1453-2-shyckless@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 8-Dec-26 12:16, Wong Steve wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> arizona_jack_disable_jack_detect() frees the jack interrupts and cancels
> the detection works, but leaves two things behind.
> 
> If a headphone measurement is running, arizona_hpdet_irq() would end it:
> it clears the HP clamp and drops the runtime PM reference taken by
> arizona_identify_headphone(). With the HPDET interrupt freed, neither
> happens, so the clamp stays set and the PM reference is leaked.
> 
> The detection state is also kept. If jack detection is enabled again,
> for example when the card is bound again, last_jackdet still holds the
> old jack state, so arizona_jackdet() suppresses the first event as a
> duplicate and an inserted jack is not reported. hpdet_done is still set,
> so headphone detection is skipped.
> 
> Free the HPDET interrupt last, after the other interrupts are freed and
> the works are cancelled, so that no new measurement can start. Then wait
> for a running measurement and undo its setup, as the jack removal path
> in arizona_jackdet() also waits for it. The measurement completes while
> the interrupt is masked, so also clear the HPDET status bit, otherwise
> it can fire as soon as the interrupt is requested again. Finally reset the
> detection state to what arizona_jack_codec_dev_probe() sets up.
> 
> Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Older trees still have hpdet_id_gpio, which a516c1f40ea4 ("ASoC: arizona:
> drop unused HPDET accessory ID support") removed. A backport there
> should also clear it after the measurement, as arizona_hpdet_irq() does:
> 
> 	if (info->hpdet_id_gpio)
> 		gpiod_set_value_cansleep(info->hpdet_id_gpio, 0);
> 

Heh, I missed that gpio is gone in newer trees.

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



>  sound/soc/codecs/arizona-jack.c | 28 +++++++++++++++++++++++++++-
>  1 file changed, 27 insertions(+), 1 deletion(-)
> 
> diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
> index 6f2286eb7cbe..e549d2eb2897 100644
> --- a/sound/soc/codecs/arizona-jack.c
> +++ b/sound/soc/codecs/arizona-jack.c
> @@ -1409,13 +1409,32 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
>  
>  	arizona_set_irq_wake(arizona, jack_irq_rise, 0);
>  	arizona_set_irq_wake(arizona, jack_irq_fall, 0);
> -	arizona_free_irq(arizona, ARIZONA_IRQ_HPDET, info);
>  	arizona_free_irq(arizona, ARIZONA_IRQ_MICDET, info);
>  	arizona_free_irq(arizona, jack_irq_rise, info);
>  	arizona_free_irq(arizona, jack_irq_fall, info);
>  	cancel_delayed_work_sync(&info->micd_detect_work);
>  	cancel_delayed_work_sync(&info->micd_timeout_work);
>  
> +	/*
> +	 * Nothing can start a headphone measurement any more, so the HPDET
> +	 * IRQ goes last. A measurement that is still running can't be
> +	 * aborted and nothing will finish it now, so wait for it and undo
> +	 * its setup here.
> +	 */
> +	arizona_free_irq(arizona, ARIZONA_IRQ_HPDET, info);
> +	if (info->hpdet_active) {
> +		arizona_hpdet_wait(info);
> +		/* The IRQ is masked, clear the status bit it latched */
> +		regmap_write(arizona->regmap, ARIZONA_INTERRUPT_STATUS_3,
> +			     ARIZONA_HPDET_EINT1);
> +		regmap_update_bits(arizona->regmap, ARIZONA_HEADPHONE_DETECT_1,
> +				   ARIZONA_HP_IMPEDANCE_RANGE_MASK |
> +				   ARIZONA_HP_POLL, 0);
> +		arizona_extcon_hp_clamp(info, false);
> +		pm_runtime_put_autosuspend(arizona->dev);
> +		info->hpdet_active = false;
> +	}
> +
>  	ret = regmap_update_bits_check(arizona->regmap, ARIZONA_MIC_DETECT_1,
>  				       ARIZONA_MICD_ENA, 0,
>  				       &change);
> @@ -1434,6 +1453,13 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
>  	arizona_clk32k_disable(arizona);
>  	info->jack = NULL;
>  
> +	/* Start from scratch if jack detection is enabled again */
> +	info->last_jackdet = ~(ARIZONA_MICD_CLAMP_STS | ARIZONA_JD1_STS);
> +	info->detecting = false;
> +	info->mic = false;
> +	info->jack_flips = 0;
> +	info->hpdet_done = false;
> +
>  	return 0;
>  }
>  

