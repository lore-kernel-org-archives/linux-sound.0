Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654002;
	b=vAvClc8rbvoEqxxxF7v3+UL1UNQdRmeqNC4Phd0UOLnfrboeIyb++qCrjH1q3m6une4u
	 GoA83fdyFVrwUHU/wVwM73kUkUVgrQl/CewHgF4MOVJatIEL+fcUHUhgSO6PahDGoxElx
	 Q3ansQnTppHa+shMeZVbnbeeEN/EJZGRZP/SmhajpfTWGEcWd+h2XQBulAXUcCE3AypHb
	 Qvx42w3+j1jmqEcja5mAP2ZpmcvFGx6WQhf90GxYjcbQE5B+7Vw2WxDPQuWHgJFWcDUMZ
	 4aHo/BDMH+u34wzIeKsKRX02xsAbtg3cI+IG21RHDUSEQgO+1E14jSPQouLMS3hBt5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654002;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=bSQzzG0wHjaUvCngi85dIXQS2cxSNGg3/amTsZwhHvs=;
	b=F/0fAP+ZYOpz+w8XZYgIblKmbwg4krFl4L8HSUbNNcKdhrloQQ0zGzHGWUEHfIW/HVSP
	 OI4beE7B63vVH9/ku1QnnlnQbCkYJuiN9VoJmqFSIwRZP13v8MhgI9WUt517LBT6zcdIP
	 ZiJiRsW6EpIRAdQkJRxCNvBLNZlCL9skZcySDMDzAkGNA5OcH6fUKdiwPFnPOyTiQCzTb
	 Qbw0IZ6t7NvInzY7p98yGXMygdy8kriMqtoAl5XPEYBCM7rhmdVNRJhPpfrVx/5H8eHdD
	 m0B9iXb7SL02CXcdreNPBKLzl8yUnO6BgPoXDefraE8u+uiW/nZnlJ8hJeU+I/QQQfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNUbD8nL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9466606A336;
	Mon,  7 Dec 2026 14:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNUbD8nL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24A5F1F00A11;
	Mon,  7 Dec 2026 14:33:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654002;
	bh=bSQzzG0wHjaUvCngi85dIXQS2cxSNGg3/amTsZwhHvs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=CNUbD8nLe959BmTUtWcfn0tVGPGmUYOcA17dqdc9MSsGSTiVIPKsTg6n21CxvNtqF
	 yF2A+xkhR4ftP86M+P8YrQU9pwDsJmB4jo+9lTY5rodq6/KAXVvTUK/oyPA2AKXkjJ
	 GzvrKpsiPhxQ2ebsiUhXhssK0/rD+AiOk1F9071Spx08sn9NDG7sE0cRrQi0eJB0rP
	 IuXuE2vBNAWA2wMsh+zDiSPLdhji9HxhXcKXxuYjtRUNuYDBD2PsBDq/h+TM/o0SNy
	 h+QJNQPCKvlNxIHJKC5RWpcVX2iG9OREYPJlhSt9waiSlFbzs9xFRzNwz7mU6nDw+T
	 Eiho5V+SkABOw==
Message-ID: <e7614690-ad4d-4f13-bb54-f947ac6e0d71@kernel.org>
Date: Mon, 7 Dec 2026 15:33:18 +0100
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
Subject: Re: [PATCH v2 1/2] ASoC: arizona-jack: Finish HPDET and reset state
 when disabling jack detection
To: shyckless@gmail.com, lgirdwood@gmail.com, broonie@kernel.org
Cc: ckeepax@opensource.cirrus.com, perex@perex.cz,
 patches@opensource.cirrus.com, linux-kernel@vger.kernel.org,
 linux-sound@vger.kernel.org, tiwai@suse.com
References: <20261207-arizona-jack-remove-v2-0-1b6e02205b07@gmail.com>
 <20261207-arizona-jack-remove-v2-1-1b6e02205b07@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261207-arizona-jack-remove-v2-1-1b6e02205b07@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 7-Dec-26 14:54, Suyuan Wang via B4 Relay wrote:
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
> Wait for a running measurement and undo its setup, as the jack removal
> path in arizona_jackdet() also waits for it, and reset the detection
> state to what arizona_jack_codec_dev_probe() sets up.
> 
> Sashiko pointed these out while reviewing v1 of the next patch.
> 
> Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested on x86_64 (W=1, no new warnings). I don't have hardware
> with these codecs.
> ---
>  sound/soc/codecs/arizona-jack.c | 21 +++++++++++++++++++++
>  1 file changed, 21 insertions(+)
> 
> diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
> index 6f2286eb7cbe..b06202a413a5 100644
> --- a/sound/soc/codecs/arizona-jack.c
> +++ b/sound/soc/codecs/arizona-jack.c
> @@ -1416,6 +1416,20 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
>  	cancel_delayed_work_sync(&info->micd_detect_work);
>  	cancel_delayed_work_sync(&info->micd_timeout_work);
>  
> +	/*
> +	 * A headphone measurement can't be aborted, and the HPDET IRQ that
> +	 * would finish it is gone now. Wait for it and undo its setup here.
> +	 */
> +	if (info->hpdet_active) {
> +		arizona_hpdet_wait(info);
> +		regmap_update_bits(arizona->regmap, ARIZONA_HEADPHONE_DETECT_1,
> +				   ARIZONA_HP_IMPEDANCE_RANGE_MASK |
> +				   ARIZONA_HP_POLL, 0);
> +		arizona_extcon_hp_clamp(info, false);

I think you are missing a:

        if (info->hpdet_id_gpio)
                gpiod_set_value_cansleep(info->hpdet_id_gpio, 0);

here ?


> +		pm_runtime_put_autosuspend(arizona->dev);
> +		info->hpdet_active = false;
> +	}
> +
>  	ret = regmap_update_bits_check(arizona->regmap, ARIZONA_MIC_DETECT_1,
>  				       ARIZONA_MICD_ENA, 0,
>  				       &change);
> @@ -1434,6 +1448,13 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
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
> 

Regards,

Hans


