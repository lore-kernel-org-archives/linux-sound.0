Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633778;
	b=b+uX2oVNWZpjSUBPqWcR3S5h5m6w7Y+LX1xP9c3+Drs59NwS8PO7wL7wd0CMgx6zDaUZ
	 wiWjbgoEpjBiwpLDUDEkKme6Nw+srhyUcGq0KcNAyilPpy3atzPvk4isEzfxU0x9xCKt/
	 x1qz7bUgCPWwF6h8NfIsThVaXavyaC5woS4KG9WJyPEaHX2jjjJHqxK8fTQaTSavUnZ8Y
	 TknlX++BoJVHjcnuzkXxL+mUwI54Ud5PBVOW+Te27vynOW6pjuykcZSJMUf76ya42A4t6
	 XPMFELMDo0mLqkkTHrFik+a44KhrnOkXGyhc9SJM2IZDd+WhDyXnTqq53nc2gGI/rBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mK6mXGjiAwk/QBQwn53vVoj9B37D3DYp7rfJE0htZl4=;
	b=v7OqQrU/ZBWhNt4VTCfR12jkf2jdBjniXIxoLUvsdQD8my2MQgLpnwRKPsuAsWqtvmZX
	 KxmeUiG0RrjocvaW06dnDQX7pw07BHrxy4QQ0hJnfuBjLtN6/UYltucHHgBNtDsjnuXy1
	 i/l4M+FLDWIBoWvwcjqeEp919Cc2ApVGluV5f5RLkVKRArDfnnMsCFTyL587RWzCU0Zwa
	 5IYpaERosaE9XqvbjTgm5se8vpEv7Q5RYAcezX5GC2PUzf4wIAoIDS+Vjuy1zV27PNAM1
	 T8CDwnNkYwpF5+/Ks9Irqh4FzORN5clI1y11aHU2tb5b5rYu4fYKFL0JFA19qMC7MVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vA3QtbTD;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9509E606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 08:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9509E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vA3QtbTD
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491971ac844so2714303f8f.2
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 00:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633776; x=1797238576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mK6mXGjiAwk/QBQwn53vVoj9B37D3DYp7rfJE0htZl4=;
        b=vA3QtbTDK6619qH2HxsMsPB4iUkdBuAB0yKk2NdQUQr9bLNjJCrHT9f0ccu8rRZLCZ
         B/b8anf5qc5Idm//kFRyrp0sH30aOKDAJZ2i+eu+SWqRHBGUXckW+smBK03dr3noOGCn
         ntEgKN8l0242U8YFWIhSxe56MQOzBZ4kkcWW/mu2GX+tQvjxb8QRM/M+Tl3DTApy++PP
         3AjcES1g14Z+mj+LuZwIPUt6ObPs1s32x33/h6S/HoYSV+7AV3KYuH8SPCntV5CxwJAK
         5Kd4m3+spXeAHW6tA0w5YdXfXmJ62N7/xdId4HEBzTQhLFZL7tYYd3cNcHkIrzyLKIW1
         l2vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633776; x=1797238576;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mK6mXGjiAwk/QBQwn53vVoj9B37D3DYp7rfJE0htZl4=;
        b=YeEYTow7kt+bM6w5WtlcCjnwdgCI+vjdeBTlVJ9DmXMF5UKmVmgM189OtkJsmkp5iL
         MzqasWJ4tOOxnqfaXw7l15v6t+kQ2JYcKauOzl973JRYbZ9TVjXDQxnxlS4euR6Nfrat
         NcVyS/QhgUm3Hejyba6fN31N8uaUxrygX6RYI8ashx3C6MXOqN3QRLIxI7M1MRbK1xZ4
         1LYoKHwwXUDVrzcSIWYmpPlZ6VBtgydTcL3BCA8m7/CzvvkBTmTIiAcrSALOQgaOSLhF
         pcvZA5HZrso4hSIXxti8JBksBpteP+k+XfMpaOm/0lJb4nI5V0hxznF+sExS1mPbnDe3
         sQuA==
X-Gm-Message-State: AB4q+uEDEq88GSNKTxweWJ9F3SqobV34WB4AI83XENl2ETuRyYTftvK5
	7jQbVzK340aw1h3hOYReMESM0ScD5dpqDDy+qOYZ43RP9GZrYkkQiCt4/N4RZd2+HoE=
X-Gm-Gg: AZFdTZfEBg54NASE1gkYTManw6crJltqLeiyWw06ku2D8BpMY9BtvPd6bqPqA9Yb8Fg
	ItYqXTSJWI6LkR9NPcRK3IdaYuB8SRCUSigsiog2US+Z5BgjtrP4ZUkC4QaiiIIZLyELlbQ83cL
	nLezOUhUvTjy3Ijzg0aOWl42ll3qY5oO2cZhbxpxxKtLo4MZjwo4zSxKwfc49miLPgU9Kl3WmJ0
	QE9j9CJMV+iqhfINjfvA42GE/bD8dbb62d1WifQI7XpbJV6LoP7pcmyZx++qvYWa8ESme3n4by3
	io3cqmRz5e4PZbaLUO85DQmk8lu//c+siE/yt8qbzSRrzcS4j0X+qCzS//YFIgSSikRGaz+MuDs
	WhV+Lnw9QNKXc9uKPORd0Om3zu0F71XwCOmym2f3Z9ryk0s1kAURHrQZhzqOWEsBl7GiGYOS6/r
	TVaSD5nfTYGig1ZTJ3vKxagocFTKtge3JZB78+szWZ0rlhlJ1s0Ey64YHEFywz4pHyHzX2koaup
	Bs2t9lJDpqSTjXDTzLTvDK8nMgfNV/FTEVbmlFz2Mi4YEZ/tXNawbhr7GyWtjWJ3FenIEylfMeT
	/JtF9gMxZlyxepdvYtzHXW5D5gNcjaEyqYJELmBz63U8RnFb1Qnlsg5sYg8vuNIkDpehnDXvN/x
	vFjT1
X-Received: by 2002:a05:6000:384:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4d1ead4fa89mr18450692f8f.35.1796633775879;
        Mon, 07 Dec 2026 00:56:15 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm23548079f8f.51.2026.12.07.00.56.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:56:15 -0800 (PST)
Message-ID: <240fd06f-8b27-41b4-a0b9-10f78a5c8700@linaro.org>
Date: Mon, 7 Dec 2026 09:56:15 +0100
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
Subject: Re: [PATCH v3 13/19] ASoC: qcom: lpass: support mapping I2S ports to
 multiple LPAIFs
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-13-8384ef0ac751@linaro.org>
 <sashiko-outbox-250270@kernel.org>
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
In-Reply-To: <sashiko-outbox-250270@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 18:10, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ASoC: qcom: lpass: unconditional RXTX/VA mapping conflicts with
>    MI2S LPAIFs
> --
> 
> commit 1fdcb9a0baa93e845c8500569ac8ec46f6dbb9c0
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass: support mapping I2S ports to multiple LPAIFs
> 
> This commit adds an optional mi2s_desc layout table to struct lpass_variant
> so MI2S ports can be mapped across multiple LPAIF instances, probing only
> the LPAIFs that have a port described in DT.
> 
>> diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
>> index b4620fc99e264..902ad65545108 100644
>> --- a/sound/soc/qcom/lpass-cpu.c
>> +++ b/sound/soc/qcom/lpass-cpu.c
> 
> [ ... ]
> 
>> @@ -1340,11 +1369,25 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
>>   		drvdata->va_cdc_dma_lpm_buf = res->start;
>>   	}
>>   
>> -	drvdata->num_lpaif = 1;
>> +	if (variant->mi2s_desc) {
>> +		if (variant->num_mi2s_desc > LPASS_MAX_LPAIF)
>> +			return -EINVAL;
>> +
>> +		drvdata->num_lpaif = variant->num_mi2s_desc;
>>   
>> -	ret = lpass_cpu_init_lpaif(pdev, 0, "lpass-lpaif");
>> -	if (ret)
>> -		return ret;
>> +		for (i = 0; i < variant->num_mi2s_desc; i++) {
>> +			ret = lpass_cpu_init_lpaif(pdev, i,
>> +						   variant->mi2s_desc[i].reg_name);
>> +			if (ret)
>> +				return ret;
>> +		}
>> +	} else {
> 
> [Severity: High]
> Can lpass_cpu_init_lpaif() fail with -EBUSY when DT combines a Codec DMA
> port on one LPAIF with an MI2S port on another?

This is the whole point, for every LPAIF it's either MI2S _or_ VA/WCD/WSA,
they share the same pins so they are physically exclusive.

> 
> In of_lpass_cpu_parse_dai_data(), any RXTX, VA, or WSA Codec DMA child node
> sets codec_dma_enable, while only WSA has its own enable flag (wsa_enable).
> Earlier in asoc_qcom_lpass_cpu_platform_probe(), codec_dma_enable claims
> both lpass-rxtx-lpaif and lpass-va-lpaif unconditionally.
> 
> If a board uses Codec DMA on one LPAIF (such as RXTX or WSA) alongside an
> MI2S port on lpass-va-lpaif (or lpass-rxtx-lpaif), lpass_cpu_init_lpaif()
> requests the same MMIO region a second time and fails probe with -EBUSY.
> 
> asoc_qcom_lpass_platform_register() hits the same -EBUSY conflict on IRQ
> registration, because the codec_dma_enable block unconditionally requests
> both lpass-irq-rxtxif and lpass-irq-vaif without IRQF_SHARED after
> lpass_platform_init_lpaif() has requested the MI2S LPAIF IRQ.
> 
> Gating RXTX and VA LPAIF MMIO, regmap, IRQ, and dmactl initialization on
> per-interface enable flags like wsa_enable would avoid both conflicts.
> 

