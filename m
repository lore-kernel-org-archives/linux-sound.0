Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831592;
	b=zADljDQKdwiYZ7bqtvtL8+7TvyWpk6FNHcejcMcpWbywcTPgbFSPjRkZLQX4Zz40ryde
	 mkZD8UQcUBa6Q/NerxYgRsjHVflKIBpmQUnBsASnKpEYlTSAAscmC5EBcGEmeDTSjTi+x
	 VyE3qWGpW2GUIlWZ7uy34zhAKESHk/FGHyKMsC6hgd+xLhT7h62ph/pyb7thr9agnxso3
	 31ncU1aw3WonWqX5BqNUZY6dxYOIg+2nKhgr8XGWXaZ51iECPrJROS6hUrrTrAeh1gGw5
	 ovVu+s788qH8v5k8nw2wib17ijRTi0feLH3C+nMNRoy12CfIH2vOvIF6WZBZOBAp8Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831592;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=EEhVdo/8jHdPy3t29GZkpD9iTl7Z3gUea4+6ij5BQE0=;
	b=HSgbotLP+q2KFDDwFyUAeA7r9UNNipmUvnn8KvgqVz50xSuTQUm6yT/I/JbNgjG4OAQv
	 oUr8kQaD1TCHQJFn1jDCqnXqMBBYyXO0CoAvzIHgt4wrILzVRxyoawXUiq400XXSjoSI3
	 8uvtAEDnr3ezE80a26fYZhmdaFrC2n81sAwb4wwGjBMt0avj+RmTD21wsj25rGZOIHNcZ
	 T7OqA5qV0K3ysd9VHg8okoZ9VQEL/MHXozs9O1IczLBychrpYZSD8/a/cMmt8ZpTAXuw1
	 /TqoRPdAlsRy52msZjcsGVd4RSqWWxysxHPZfL/dyTlKsHkA3y1wB9LMLV2YJ5Dgp+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dotNIqEl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD55606A32F;
	Wed,  9 Dec 2026 15:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dotNIqEl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A4F61F0092B;
	Wed,  9 Dec 2026 15:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831592;
	bh=EEhVdo/8jHdPy3t29GZkpD9iTl7Z3gUea4+6ij5BQE0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dotNIqEl2CHxk1Y4411UiKcp8xNz4nXX9qVy+ravmkSez7QtMxiBBeQthpUWdgZHp
	 MzQ9gEcZVf4+aO9w0OQvKzl172QfOxd6DWrIp1zdJ/3Pp3YqLQfhSJ+hMGhoHkEqf1
	 y4CX4eMoLzUjzP1MtWfwvSO7yosT8aGR/Yo8cK1dKn6Q69uEkvf1u5EXL2cSNGdDVU
	 yRmrtHWC+SN5Mp0AWka8AIKS962U6rJ/ejkZMvP9QtjIvH5dGeexeWHFiP5AAxNBbj
	 MQXMrczkhzVSEV1fkW1pbC6rk9hpavQ2tKaePqWe70bV6ja0xfVmOLrI6quq2008ca
	 FlKX39aNQ18iA==
Message-ID: <54e913e5-eba5-4542-98ee-d4c4a75efe6b@kernel.org>
Date: Wed, 9 Dec 2026 16:53:08 +0100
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
Subject: Re: [PATCH v4 3/5] ASoC: arizona-jack: Use arizona_stop_mic() when
 disabling jack detection
To: shyckless@gmail.com, broonie@kernel.org, lgirdwood@gmail.com
Cc: linux-kernel@vger.kernel.org, perex@perex.cz,
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
 peter.ujfalusi@linux.intel.com, tiwai@suse.com,
 kai.vehmanen@linux.intel.com, yung-chuan.liao@linux.intel.com,
 pierre-louis.bossart@linux.dev, ckeepax@opensource.cirrus.com,
 cezary.rojewski@intel.com
References: <20261209-arizona-jack-remove-v4-0-a4873503303d@gmail.com>
 <20261209-arizona-jack-remove-v4-3-a4873503303d@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261209-arizona-jack-remove-v4-3-a4873503303d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 9-Dec-26 13:36, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> When jack detection is disabled while MICD is running, for example with
> a headset plugged in, arizona_jack_disable_jack_detect() clears
> ARIZONA_MICD_ENA and drops the MICVDD and runtime PM references itself.
> That is only part of what arizona_stop_mic() does. It leaves 0x294 at
> 0x0 on wm5102 rev A, leaves MICVDD out of bypass, and leaves the MICBIAS
> pin enabled if micd-force-micbias is set.
> 
> Call arizona_stop_mic() instead. If MICD is already off, all it does is
> restore the bypass and the rev A register, which is harmless.
> 
> The open-coded version came from commit 00053de52231 ("extcon: arizona:
> Disable mic detect if running when driver is removed") in the old
> extcon driver and was moved here unchanged.
> 
> Charles suggested not duplicating the rev A sequence, and Sashiko pointed
> out the rest while reviewing v2 and v3.

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans

> 
> Fixes: 00053de52231 ("extcon: arizona: Disable mic detect if running when driver is removed")
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
>  sound/soc/codecs/arizona-jack.c | 12 +-----------
>  1 file changed, 1 insertion(+), 11 deletions(-)
> 
> diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
> index 5e888c40c6e4..ef235edc4d20 100644
> --- a/sound/soc/codecs/arizona-jack.c
> +++ b/sound/soc/codecs/arizona-jack.c
> @@ -1393,8 +1393,6 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
>  {
>  	struct arizona *arizona = info->arizona;
>  	int jack_irq_rise, jack_irq_fall;
> -	bool change;
> -	int ret;
>  
>  	if (!info->jack)
>  		return 0;
> @@ -1438,15 +1436,7 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
>  		info->hpdet_active = false;
>  	}
>  
> -	ret = regmap_update_bits_check(arizona->regmap, ARIZONA_MIC_DETECT_1,
> -				       ARIZONA_MICD_ENA, 0,
> -				       &change);
> -	if (ret < 0) {
> -		dev_err(arizona->dev, "Failed to disable micd on remove: %d\n", ret);
> -	} else if (change) {
> -		regulator_disable(info->micvdd);
> -		pm_runtime_put(arizona->dev);
> -	}
> +	arizona_stop_mic(info);
>  
>  	regmap_update_bits(arizona->regmap,
>  			   ARIZONA_MICD_CLAMP_CONTROL,
> 

