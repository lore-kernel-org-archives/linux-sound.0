Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818265;
	b=Nb5uR9riuRHg1tc3fx/Rp6rHOiKATFEYmtGgKUpEKp4YjZ5DzCin8PzMPv4nuLuNpUMS
	 2fmYfWm9pmzd0/hw8CQPybN49yggfxl5fEA22L5R0uiWhEpDvAHAn5codMUf2GqBTn5dB
	 +zQN2L8LF/yYN0ajGOIhN+uue+qeR5ZdoqEaerETcaDLgfp6mrT42HGkevsfHdO2aFyln
	 2ynOineOJ4u38zcZDujaCkyYnNk4QxTKn7/8N7zKJEHiVlpTKPyLDWsb6WjOP2fEGMGEy
	 h0xBH1DTf1dFuBBxwd5t2aSjp8fhbmmlCCI7iKJP25RvO3GLySaK/HbXLaXBk2Nqdbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818265;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VCBPlZu/b8byCaHkYOxj9uyKGRMacUs8HtSj2/YFmBg=;
	b=EfuIryVB+X+wCDM6BbYqpkVCG0EwWf2BayVeQIPKOQn1Trxc+H0ebTXOdsqATfRk0AIO
	 IwYXv+tLozlKy4ODhxfEE4ca4oFIiEYfr4xZJad5NHHUIPkfxVYJUXL19kSVmmaYkeJK2
	 plL99bsU0qxGkvEYzO+78+5WoJsB6WVaJq4uotW33J5MorF1b9wFOpFj+Ty+kV8+V3jSk
	 jIjY2vmGGR/NZ3NKlZVc/Pqs7iLI2GbvHYfJkTId/nPbi/LBb5tO9XJbA7FdPxmJYYVfo
	 nyg9WZjOgHf0qzPnzvpqAnzpZqoPtMSYjMX7OPEtlcLiOxlb3Lb1y+mMY97FLwm6MXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ac72jqKw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9329606A31D;
	Wed,  9 Dec 2026 12:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ac72jqKw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77E741F00A04;
	Wed,  9 Dec 2026 12:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818265;
	bh=VCBPlZu/b8byCaHkYOxj9uyKGRMacUs8HtSj2/YFmBg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Ac72jqKww3vznDBHdNE7ZeL+XRiR9AKUINlcYf5LMzwFIG0Ssj9a7GOENSVAeBKLI
	 AIJ0dNxKV+XmO5+PY7MVFI7I3Y+bGhxz9Cc9zS/qyOnWtgutmmK+srzmx2ykelpxv1
	 ACPgJPOb11CnO9hnwNhPHdQxSz1w8SswlLyGLvzglj7CqE9FV70jSy6Q4eg/cEO7gU
	 SXYa6BZxUhleWQ/BFGXXQvpBr4WtYCc/FM5nxUUEqJvZ0nKtxuwtPm3wb3WL9iavF9
	 ASQVr6QoYlE27tQMs/5SFlGlUsjDjJ0Vx51vYiglHP/tc3M12H+6bAuLRSnezieRPM
	 pMIcgHfhn1aig==
Message-ID: <13e8d5f1-ec83-47ff-85b2-30dcc4461b14@kernel.org>
Date: Wed, 9 Dec 2026 13:11:00 +0100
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
Subject: Re: [PATCH v3 2/5] ASoC: arizona-jack: Keep the device resumed while
 disabling jack detection
To: Wong Steve <shyckless@gmail.com>, broonie@kernel.org, lgirdwood@gmail.com
Cc: ckeepax@opensource.cirrus.com, patches@opensource.cirrus.com,
 perex@perex.cz, tiwai@suse.com, cezary.rojewski@intel.com,
 liam.r.girdwood@linux.intel.com, peter.ujfalusi@linux.intel.com,
 yung-chuan.liao@linux.intel.com, kai.vehmanen@linux.intel.com,
 pierre-louis.bossart@linux.dev, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208111622.1453-1-shyckless@gmail.com>
 <20261208111622.1453-3-shyckless@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261208111622.1453-3-shyckless@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 8-Dec-26 12:16, Wong Steve wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> arizona_jack_enable_jack_detect() holds a runtime PM reference on
> arizona->dev while it sets up jack detection, but
> arizona_jack_disable_jack_detect() takes none. When jack detection is
> disabled while the chip is idle, arizona->dev is runtime suspended and
> its regmap is cache-only, so clearing the IRQ wakes, masking the freed
> interrupts and clearing ARIZONA_JD1_ENA and the MICD clamp only update
> the register cache. Jack detection and the AoD wake-ups stay enabled in
> the hardware, and the MICD reference is also dropped before the last
> writes.
> 
> Take a runtime PM reference for the whole function, as the enable path
> does. If runtime PM is already disabled because the MFD is going away,
> pm_runtime_get_sync() fails without resuming and the reference is still
> balanced by pm_runtime_put(). arizona_dev_exit() powers the chip down in
> that case anyway.
> 
> Sashiko pointed this out while reviewing v2.
> 
> Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans


> ---
>  sound/soc/codecs/arizona-jack.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
> index e549d2eb2897..5e888c40c6e4 100644
> --- a/sound/soc/codecs/arizona-jack.c
> +++ b/sound/soc/codecs/arizona-jack.c
> @@ -1407,6 +1407,9 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
>  		jack_irq_fall = ARIZONA_IRQ_JD_FALL;
>  	}
>  
> +	/* Make sure the writes below reach the hardware, not just the cache */
> +	pm_runtime_get_sync(arizona->dev);
> +
>  	arizona_set_irq_wake(arizona, jack_irq_rise, 0);
>  	arizona_set_irq_wake(arizona, jack_irq_fall, 0);
>  	arizona_free_irq(arizona, ARIZONA_IRQ_MICDET, info);
> @@ -1451,6 +1454,9 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
>  	regmap_update_bits(arizona->regmap, ARIZONA_JACK_DETECT_ANALOGUE,
>  			   ARIZONA_JD1_ENA, 0);
>  	arizona_clk32k_disable(arizona);
> +
> +	pm_runtime_put(arizona->dev);
> +
>  	info->jack = NULL;
>  
>  	/* Start from scratch if jack detection is enabled again */

