Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830084;
	b=fBIGFbDTvXyjwHZHlSAq3uxTJrBwcOIoEp/3mFv1dfw+X8ab37wyI7HDt3q1mH4MPwYs
	 SVxFmKJlQT+DTAXlKUjRM9mJaFQo6JxZi4L6krk1LxG2QTDA0+VmvlSjDnw+yTPkn5rsM
	 x5nomBkAwPBQcV1AGjBlNYfo4pPrnVJOJ/r2v2LbiYq96gLE3tJfBg08tdeoU3OAC6vvK
	 m3+q0MGrd9jd0Yim6sYhr3NY4eSZr/cGklrgn3lEYosICsoXzPqqYdjLlU75cC++vI0uP
	 HG1a5PMuIESEYFny+EhL4rneIm2Hgs9FdexBOCD41OsfMC+vJrRFv4Sulqjy6ouhkwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830084;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tJI68iTqFD/GFZzhoTXjOWxvzuTAgwuz3Y2OcPzbg8k=;
	b=zNoLMI781znCTnlu8PhrlgSGXUEojzh2W/hr94YO+hSVxH4YOuZXhr2pmzu/JTkeDJfW
	 LrrSAYpf0KcmCrscw6E06pyvzku3xRTh5SlZG9s7JTaVFvmLYn8IB/YI2Z6KJr1FxAGCj
	 cThL2JkOSkiQDZ6nb89O2A8/2zugJqg071LKL1Fy/K0gI2n78RXSdipkOaUzYd9g2uF7g
	 jZN+k1Ap3mFTj6CzBaHx+kO7qvy1HQvLmxgH4iD60hupEMxnBnzsoPQv9s9wbKSMqPqVj
	 5ror3GFwTM2Hmzfs09bydqxxR+gHV62aiCXkXgpJLDN6Z57b294vXYRmtIMp0L6LCGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4Gjdr6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0C5606A33B;
	Wed,  9 Dec 2026 15:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4Gjdr6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8CC51F00A10;
	Wed,  9 Dec 2026 15:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830084;
	bh=tJI68iTqFD/GFZzhoTXjOWxvzuTAgwuz3Y2OcPzbg8k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=K4Gjdr6FNaUOWiOQkNOl6pk7dLUcjLBGlSOKL4hYbwzfKC/3wbbCCEwfr3ilMfmC6
	 K6C7bF/1KgBHf/hxXQwLIHWMAeqwlTT1hJ3O80Jr17RWNZrrnKtqRqy+kv51iH7G4u
	 tEwmq802BsjtG0fXkIg1dSVnCoLzjE37UMPlE5g3mLJwA8/Fe24vpSIJs61ZkOnM/Q
	 EYwuJY8MdxiCplRQAPtVQrs7AoC9ihEgEDaRCsRQEszdQP9vHuLq3rS9WVICny4at6
	 5HQQfZK24QlvcNX9Wumi+gKSpcHatEr4QMXIpgaj58Zclp2nj0dx4SBNDbMo+zQnl4
	 8JvUYKP8gR4VA==
Message-ID: <2bb6a02b-39a3-4f59-92a1-d6b62141428b@kernel.org>
Date: Wed, 9 Dec 2026 16:28:00 +0100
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
Subject: Re: [PATCH v2 4/5] ASoC: rt5651: Don't disable the IRQ twice when
 disabling jack detection
To: shyckless@gmail.com, lgirdwood@gmail.com, broonie@kernel.org
Cc: liam.r.girdwood@linux.intel.com, yung-chuan.liao@linux.intel.com,
 linux-kernel@vger.kernel.org, cezary.rojewski@intel.com, tiwai@suse.com,
 pierre-louis.bossart@linux.dev, kai.vehmanen@linux.intel.com,
 linux-sound@vger.kernel.org, oder_chiou@realtek.com, perex@perex.cz,
 peter.ujfalusi@linux.intel.com
References: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
 <20261209-intel-jack-exit-v2-4-cb56a8ceec71@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261209-intel-jack-exit-v2-4-cb56a8ceec71@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 9-Dec-26 13:39, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> The rt5651 IRQ is requested with IRQF_NO_AUTOEN and is enabled only by
> rt5651_enable_jack_detect(), once a jack-detect source has been set up.
> rt5651_disable_jack_detect() calls disable_irq() unconditionally, so a
> set_jack(NULL) while jack detection is already off leaves the IRQ with
> an extra disable depth. The next enable_irq() then doesn't enable it and
> jack detection stays dead until the driver is reloaded.
> 
> This happens with bytcr_rt5651 when the card is unbound after a system
> suspend, before the deferred resume work has re-enabled jack detection:
> the suspend_pre callback has already called set_jack(NULL), and the
> exit callback added by the next patch calls it again.
> 
> rt5651->hp_jack is only set when the IRQ gets enabled, so return early
> if it is NULL, like rt5640 and es8316 do.
> 
> Sashiko pointed this out while reviewing the bytcr_rt5651 patch.
> 
> Fixes: 34c906ddacd2 ("ASoC: rt5651: Allow disabling jack-detect by calling set_jack(NULL)")
> Cc: stable@vger.kernel.org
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
>  sound/soc/codecs/rt5651.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/sound/soc/codecs/rt5651.c b/sound/soc/codecs/rt5651.c
> index 1115a1b14d1d..9983d81806cb 100644
> --- a/sound/soc/codecs/rt5651.c
> +++ b/sound/soc/codecs/rt5651.c
> @@ -1971,6 +1971,9 @@ static void rt5651_disable_jack_detect(struct snd_soc_component *component)
>  {
>  	struct rt5651_priv *rt5651 = snd_soc_component_get_drvdata(component);
>  
> +	if (!rt5651->hp_jack)
> +		return;
> +
>  	disable_irq(rt5651->irq);
>  	rt5651_cancel_work(rt5651);
>  
> 

