Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203085;
	b=AmF6b+psfv56P17JShkqx7gZSXr1c0EUq367CUg5mYXx8bQTcqVmDxBU5Y2Dqqw6fjOZ
	 XiWbSn+b+Mp5kU7+WTMNh8is6g0Rtu93J+GkSXHi2FVvuYA/viU924bzY3R9VRV7IKeqe
	 bpt/H1k2fHiu11HlTandrjo8geXaPupLianLUxBh/1dvz95hu7U6bUrZRNbx4kUt9TJNe
	 vQZaOco/XwuzA589/UPdhbWUCGGYCZVxpxgBc8X3nmjwuV+NZ3d7A7Auy+PILu/Z1QkTe
	 6zgCgz+Zzp/+JnhEDq9WPPiNUq/FUDTqpWSE+BrguP8bHfAjbnW1MGXnOwnmRdIVbOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203085;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=urr9+5aQArU3et9v2F1aVYGMawYeOLjoEMdOx7VZkik=;
	b=jNrs9rfOoL45F6i3zrzvR42jIoc80/I5qWSOES9OjVPxO8XWeRqGEz224036plC/k889
	 voKQhO4H0Lm5f1Dv+a3bewHx6f4PQNXkr1ngA3v2AOI+RSXteH6k9u6QW0Mfo+T6f6Yqg
	 TZkQjAMnl73F3eyIPXAp6cgHJkSXc1EvZt9KIuo+0+ZzUE3Db+ZkD7TZRm7PvR3gaeu/y
	 fJbsqkP2NDWFdG3MEM7LtiigdSGQagVA5skj6+lPq0UtwdtM0jAZX1t7mD6ORJkep5fqR
	 p6n7Tj6i5uzZR3Y50HtIEDSw0W6IyWwnCAG2zumaKYPxmEzF3WKzhaMKbDw/tLRUh2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyVQ65Dp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DBC606A31A;
	Wed,  2 Dec 2026 09:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyVQ65Dp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5431F000C1;
	Wed,  2 Dec 2026 09:18:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203084;
	bh=urr9+5aQArU3et9v2F1aVYGMawYeOLjoEMdOx7VZkik=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JyVQ65DpYY28dVaqVA0YtSNkRTglwfs3+MEXDSLC9edNRYf8K6XtNtUiZS7dmsiF8
	 3CHjoooGDUg+uaajUCQX1wyJAlED6Tg+lmWXHVr+LJBB/lWD9wEyZAFVYaPOWAzcRk
	 7MFyTdtjHiq+hpQkWCLfBPtKGo/btrxAyO36Y+WMGEksEH4sPuP9zKEHTv0iCqYvlh
	 njtAxUAF251rJK8DhW8a+mwmbTvgk7NIayd1hsEEC+UItMXzvMdm5iHJjei/fTWqcB
	 aCUuEZWMQAQGy//yDFKoPc59uhcXgf3cfux6DsZ2YRZj0Cu8e4N5LMjRkqQpwYNpNe
	 oXlJBOe8mq9NA==
Message-ID: <1cf7aad4-0ef1-4f48-b438-641032f7c9ac@kernel.org>
Date: Wed, 2 Dec 2026 09:18:00 +0000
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
Subject: Re: [PATCH 6/6] ASoC: codecs: wsa881x: Disable runtime PM on unbind
To: arina.kharlamova@mbzuai.ac.ae, David Rhodes <david.rhodes@cirrus.com>,
 Richard Fitzgerald <rf@opensource.cirrus.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Charles Keepax <ckeepax@opensource.cirrus.com>,
 Zhang Yi <zhangyi@everest-semi.com>, Oder Chiou <oder_chiou@realtek.com>,
 ChiYuan Huang <cy_huang@richtek.com>, Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
 linux-arm-msm@vger.kernel.org
References: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
 <20261201-s2p-asoc-rpm-v1-6-477189293ad4@mbzuai.ac.ae>
From: Srinivas Kandagatla <srini@kernel.org>
Content-Language: en-US
In-Reply-To: <20261201-s2p-asoc-rpm-v1-6-477189293ad4@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/1/26 7:07 PM, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> wsa881x_probe() enables runtime PM, but the driver has no remove
> callback and nothing disables it on unbind or when
> devm_snd_soc_register_component() fails. Runtime PM stays enabled on
> the SoundWire device and the next probe prints "Unbalanced
> pm_runtime_enable!".
> 
> Use devm_pm_runtime_enable(), as wsa883x and wsa884x do. Runtime PM is
> then disabled after the component is unregistered and before the
> regmap and the powerdown GPIO used by wsa881x_runtime_suspend() are
> released.
> 
> Fixes: 8dd552458361 ("ASoC: codecs: wsa881x: add runtime pm support")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
Reviewed-by: Srinivas Kandagatla<srinivas.kandagatla@oss.qualcomm.com>

--Srini
>  sound/soc/codecs/wsa881x.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/sound/soc/codecs/wsa881x.c b/sound/soc/codecs/wsa881x.c
> index f6cba55288e0..d2599b142199 100644
> --- a/sound/soc/codecs/wsa881x.c
> +++ b/sound/soc/codecs/wsa881x.c
> @@ -1110,6 +1110,7 @@ static int wsa881x_probe(struct sdw_slave *pdev,
>  {
>  	struct wsa881x_priv *wsa881x;
>  	struct device *dev = &pdev->dev;
> +	int ret;
>  
>  	wsa881x = devm_kzalloc_obj(dev, *wsa881x);
>  	if (!wsa881x)
> @@ -1149,7 +1150,9 @@ static int wsa881x_probe(struct sdw_slave *pdev,
>  	pm_runtime_use_autosuspend(dev);
>  	pm_runtime_mark_last_busy(dev);
>  	pm_runtime_set_active(dev);
> -	pm_runtime_enable(dev);
> +	ret = devm_pm_runtime_enable(dev);
> +	if (ret)
> +		return ret;
>  
>  	return devm_snd_soc_register_component(dev,
>  					       &wsa881x_component_drv,
> 

