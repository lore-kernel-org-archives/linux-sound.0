Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501024;
	b=4lystRkIZVAKsmkZSK4d4aGIKyLHwmgGI92QvCxetwr57/57xnaUnDgw+vSd8K7Q6YiM
	 iysQbMa3+ZWEshovPxsY/mz+UoQWKx6VlIFZsfSmtQS1/OhipkLA2LGI8wL880z6FJCJm
	 xVO9Gr9ArR+Avm8AZRmnUOw2nrv0zOJsh8F0FQ4lCzvXue5YXLWU18N8W6ZVHXUiFLUED
	 tkrz+L5Tc9hCEGEQYTNIH2vddBnDwDJI93jKR29/EtyxONeH6kRj/mstEcJlVHZWaVV62
	 GNEnHeW1mHR3FlqBfXXAvb7rJOIqBzKWlgLSxzwKO8MCfIqWea84eqKCyNFWjL7IgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ECuDUoh4Cyal3FTWYtxWWc8kTabUkoZ+Ivojyst+X/4=;
	b=OtUkp1ztRaEibXVeJ6qqZZZOv8pf8tC8UHNF8t5fvyVJDNs7vPhSVhjlkqWgdnegXsfF
	 JkdYBc+OjgnOjP0oWZ+p7MJ1pWV8zSa4P5i82NAqSCckNiIXs8ktt1Ol84BWn/rSPI5l7
	 5LnMZR8d0JXxibvO3LxVQyuYnZtPG4ICbw6ZPOXR5ERrN21kcheGWUSSDRzjHQBtw+T/o
	 1NYVaxxXqsTDJ/l9kE/NRlCODM2JgzYNIdMx33ly/0F3w/cy7L3Jn69NFk2JApwR9HPww
	 cXbajBjVHSk2enJ1m2tEk408rg8TP90XWn+OVckAfzkRTbqHlIBJzVbPrgl0W4270Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IUl6Yk+D;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27D3606A332
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E27D3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IUl6Yk+D
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so4021995e9.2
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 01:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501022; x=1798105822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ECuDUoh4Cyal3FTWYtxWWc8kTabUkoZ+Ivojyst+X/4=;
        b=IUl6Yk+DUX7p288MANyst6Z6Y2ryiTBRzIuEE9Qy6YL45PmdzxqcK7IOifkhMwj+ug
         rF1AIh9lyDDthBO5cfxSeG+sJluq6TCoWFLAiEAuexWIRpyMd2FUA7DjWKvAdQk7G2uT
         EBizHZCzbRnCQrTGZTZW1dmbZJiwaHur2o6ezNSRdC2MDXPRIFSwKkZZzCRw4siyLuzJ
         IilPCID9l0/e8baQZhgd+Wx+DnNA/tDs4X83JMymtBQMP1U6NnUBRCloe5kncCJR+J1t
         NAwu9tAoTwBHTeXYmZdM7qIcMTuSHH8QMZ6t1F8y6lMjn49kSLqDjCXxX6oYUzDPGN1t
         WRmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501022; x=1798105822;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ECuDUoh4Cyal3FTWYtxWWc8kTabUkoZ+Ivojyst+X/4=;
        b=HA2D9QGgOxNyK8J3+B3evK1ioY+7kiJxTtf01KVYqVhAiyct7+kqUhrIU9DzWx+OTl
         xb5kUI95Rp4YGRDfprXdezSJeMD3iCWFj6Zi1hk9ryyZXH1/IlU0wmj6O/SlCieR8Y2F
         rpZry7s8AWjPU/K/gHQRT4a6J5OUk/eQ2yrBF0wegM3YGhHDguU0PSoa46aNVNIvjdtK
         MWzYSBSHoyU1KAvFUvJ9MHYRoUIL+BiTqX9q/CMrnoXsUi8TLlHLDsn9qD0yIngCK7O+
         dc29XQ2qqN921pIgj/bjQJ5IBjRkPB5ndqz1D5OvrAg8uNaa5PdRNoI/JUWaT0qSYS1V
         oZIA==
X-Gm-Message-State: AB4q+uEgTV5csrgEBCaMyZsdGZ77WwmVOdSO+dB2mT+mVqmpICm++oM8
	NNNwBj83wwqzIscM9yDy12inLRkI/hENGT7PAVwSwVsgReXx6CQ4PoCog8SyMKcux7E=
X-Gm-Gg: AZFdTZfL7JqoeR0Sw05vxo9cE58yWZ3rmrDplZXzDcoh7xLKbx8zZpUtX5v8LVhooYm
	juXNpZrjMsnq5tNJTdOo9u1g8+Gx+bTvOQN9ejafWA+J0xE22lliH/3GkINn+3K8uWesj0hefTv
	y5AHLD/Ss1TX4OAhTbCBn3Zj2Lh7yuawwggWI90tfLpxDaytEFyI3/d1S8ksnTODTcM81na+9S7
	3WV7ZGdbjB/Dzu5MihtgCvv918yUX0cJF95nLDR0H0di2T/72xFCL3aVwKVJhAtPkVg2yh3Zran
	5vT6Hd2GeYMzJHAg4jBjJyteJjKvrLxbVUKo6pA5RgsolkbsmcZanxHBtjOIiyW9Sm4YAxl/K/z
	lglH57dg/Vg9AsvlxvN1hr5coHTGGX0UlL6kAsV8ATM2aPiIKJxmuVIWg33mQyLx6mt6z63MGps
	TsScNl8jMT9SSEjuz2O3kJw6oecLIyMIeMU6YHSn7v7/554mA1G+1fX2u/GXtIP2NS/u2jtkEPA
	MUv7RVCXwJk2mUI0qnYshMPCZVxpHzJCg/licXXIv54VGLI+BpYIlMrCXbFq6F9hFUcDFKH+Sbs
	ojP2bij6DjghMQb37KsPAx8kRBHr+uXmE729p+Yn502DsiKIpFcsB9KwagXkoR7jzRwNVplgAED
	Va5YE2sBWpAyk1wH2K334YdiWKvubcpYg5hLQelrC4N9daEGr7KY=
X-Received: by 2002:a05:600c:3107:b0:4bd:971f:b858 with SMTP id 5b1f17b1804b1-4bd9e0dd1a2mr22402205e9.26.1797501022004;
        Thu, 17 Dec 2026 01:50:22 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm188715165e9.5.2026.12.17.01.50.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:50:21 -0800 (PST)
Message-ID: <a0b096f1-255a-46b1-880d-36596b0f6070@linaro.org>
Date: Thu, 17 Dec 2026 10:50:21 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 07/15] ASoC: qcom: lpass: only map the RXTX & VA LPAIFs
 when used
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
 <20261217-topic-sm8650-lpass-cpu-fixes-v2-7-e7923adc2ccc@linaro.org>
 <sashiko-outbox-274896@kernel.org>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <sashiko-outbox-274896@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 10:34, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ASoC: qcom: lpass: missing probe guard for unenabled CDC DMA
>    DAIs
> --
> 
> commit 1396e6037c09538ce159794be3455ef3b987e605
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass: only map the RXTX & VA LPAIFs when used
> 
> This commit adds an rxtx_enable flag and only maps registers, requests
> interrupts, allocates dmactl fields, and reserves LPM buffers for the RXTX
> and VA LPAIFs when one of their DAIs is described in DT.
> 
>> diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
>> index a68ca4d4d63c7..a49ffdbca0b9a 100644
>> --- a/sound/soc/qcom/lpass-cpu.c
>> +++ b/sound/soc/qcom/lpass-cpu.c
> 
> [ ... ]
> 
>> @@ -1342,14 +1344,19 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
>>   	of_lpass_cpu_parse_dai_data(dev, drvdata);
>>   
>>   	if (drvdata->codec_dma_enable) {
>> -		drvdata->rxtx_lpaif =
>> +		if (drvdata->rxtx_enable) {
>> +			drvdata->rxtx_lpaif =
>>   				devm_platform_ioremap_resource_byname(pdev, "lpass-rxtx-lpaif");
>> -		if (IS_ERR(drvdata->rxtx_lpaif))
>> -			return PTR_ERR(drvdata->rxtx_lpaif);
>> +			if (IS_ERR(drvdata->rxtx_lpaif))
>> +				return PTR_ERR(drvdata->rxtx_lpaif);
>> +		}
>>   
>> -		drvdata->va_lpaif = devm_platform_ioremap_resource_byname(pdev, "lpass-va-lpaif");
>> -		if (IS_ERR(drvdata->va_lpaif))
>> -			return PTR_ERR(drvdata->va_lpaif);
>> +		if (drvdata->va_enable) {
>> +			drvdata->va_lpaif =
>> +				devm_platform_ioremap_resource_byname(pdev, "lpass-va-lpaif");
>> +			if (IS_ERR(drvdata->va_lpaif))
>> +				return PTR_ERR(drvdata->va_lpaif);
>> +		}
> 
> [Severity: Medium]
> Does asoc_qcom_lpass_cdc_dma_dai_ops need a .probe callback to reject
> unenabled RXTX, VA, and WSA DAIs?
> 
> asoc_qcom_lpass_cpu_platform_probe() still registers every codec DMA DAI in
> variant->dai_driver, even when rxtx_enable or va_enable is unset and its
> regmap, dmactl fields, and LPM offset are left uninitialized.  Unlike MI2S
> with lpass_cpu_daiops_probe(), CDC DMA has no probe or open guard.
> 
> If a machine driver references a codec DMA DAI omitted from the lpass DT
> child nodes, lpass_platform_prealloc_cdc_dma_buffer() runs memremap() at
> LPM offset 0 (aliasing another LPM user or physical address 0), and PCM
> open succeeds with NULL regmap and dmactl pointers.
> 
> At this commit, lpass_cdc_dma_daiops_hw_params() fails with -EINVAL.  After
> commit "ASoC: qcom: lpass-platform: restore the codec DMA registers on
> resume", the hw_params error path calls lpass_platform_pcmops_hw_free() and
> hits a NULL pointer dereference on dmactl->enable.
> 
> Adding a .probe callback to asoc_qcom_lpass_cdc_dma_dai_ops that checks
> rxtx_enable, va_enable, and wsa_enable would reject unenabled DAIs cleanly.
> 

No, the configuration in DT is supposed to be correct
