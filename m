Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633715;
	b=IHK+yNJdLrWAVcp99aCWsdOWYydylSxc5UNO9Xjy2Egeb/F437pf7Yixv8JxoM/p3Fdw
	 Z1dJiyC1PNvGg5aR9A7lHkDIp/5jFlZ64PkLAywLlRWFaZ75JsuA3ibH6GCyfN54tC9ux
	 C3EzSVGzLpSpHlGGMMxrns+YthOVAc/F27eHZ1Nu5rg400cBsrLhfsySI5q72exC6IGGe
	 gzp1fCCKi609FTTyNUTqwfFvWcyR/Cjia+NPEs5XhMtld2UGQiSvSamYiqv7y8qGWadDH
	 v3SOyrqjtmfnnft9bH0HLHM0CVEtZ6MWwVbZxM+6GyyaxRwiDDkgy0palsjyY6Dwszw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZwxigZyRln6aN+iwQPWROCqCZlelU3rFAJMTBbFF/OY=;
	b=b2XlLP0aWI3cSbpJUTyXYbt6DPfUy8EFTxZv1tcIYzHbaAotC/le9XwkK1YRECxKxtJZ
	 Ogjxd0bGJ4RuRgTaGnqJRqYN06g6UnMo7fG7WEkZMDlSvmdvRVDFpVEIFhx9EekPCpe6N
	 U2XWJ2yqZ1J8Tcr+u5CZUGN7sdwViWqzx2r01FkMrz/xmSFtlayEc3HAN/rcI4RiGSyIm
	 6Bti6jF/hg67sVEXagTecl91lNTXRAHjqUfeXSptjvLO7fg60uV3YYF4K97S59y7gQhFa
	 R3o8YkTNXvQF16pS6O8HVnbjBL9kWnSCXoCBlGEMRuu8dTXdABIYN+Ai666z1ouUQig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ta1DFDHK;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DF4606A324
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 08:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19DF4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ta1DFDHK
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491846221ffso2692071f8f.3
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 00:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633712; x=1797238512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZwxigZyRln6aN+iwQPWROCqCZlelU3rFAJMTBbFF/OY=;
        b=ta1DFDHKtHoYz+BzPwLhd2rm6AKz0DpbGZCzw9EepIvknvK5XTFv1jVdRfBh4m1Cma
         U2s2JIEQChnrQeykQKSTIn7wLW5XhQrZiPOvEtekCOXiusIFTQzYfAqfyqaXKBWZZQAA
         XCwf2i0iA2w8LB5A7q2izXhoUTZZ9bpUbpXRMO+Am9eLeZIjAMj4jWevs1Ex/RH3JLfw
         xnwmqjDZvUmf85wHhWysH8rbPwmzujBehIyGPct+77HudOO6yRLW+xQT8V7f0seWKmk7
         aIiso5K5PLq+nHN6Rqw5+nvn3G+UVBzfbluhF0U8DKiYW23Za2C3gi1ZuxekA9T+FcPU
         Y/Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633712; x=1797238512;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZwxigZyRln6aN+iwQPWROCqCZlelU3rFAJMTBbFF/OY=;
        b=kXlaPx8BHzxHhebyxGiQB6chRPxxQlq6pjxO1JgI0Ibysm4YlSo08pH2QXbwnt+s7a
         k4I4XiDSBMVDwJACkmoyAWCH4aFD2+cRnq0NgYUtHKRUIWIxMuA5vEYhgFuLkRfecL1J
         nPRdVYsdtBQZmwfE1EBD6RjSdL/BOcKajDRnE8luTrnS2c2FthhS94FdcU9MOZ5Rjx4V
         J6Qm2EpPE3PgitSw/Q1igkCyN7rsizPLpuc9xnrqELlIu487ARE4X8cfm/FFCjxYRRhy
         pzAWZNjA2TGtS0DA75OZ9Iu7l1KY/ZyC36eUvHl7TlxN+besDbPBMP901tYFiqjTLP1k
         m29w==
X-Gm-Message-State: AB4q+uE/lbO6iJZIAs2Yi6+ROaaBNyIGU9I6nyUqBK9U6Q6AxWoqupLQ
	Nfa3CA3uuHIPmqFxx7cBeeadvHjW409QOe0DHIXEByh5UIZHKKt4xtIWslYjL1xTZH4=
X-Gm-Gg: AZFdTZfwD4MdcqDMzIp57kDAHk3xnOy7j5rhmi0rf+MI3DVROuPN7h+IzdZQ7fydjDF
	PtHwX6pM5Ufnoj2MOds1ZC9reRqSYZJA6yB6Zn4M3Ovr4h4c64GSrYumHxJGl+IP+65NDCa5c8f
	evcCyyW9qq9z++h1H3LHS08B6DTVxO3QCTet4aANhKIsN8qrCRKedrehcKzJc/2LIcaZryvuaOa
	uoen38upPwuZumqc7sT4AXWZio/yVgYxnWQ6RjvvIe1wWrTT/pvtk5tEWjnqJ5qER84v3wehmuD
	d8ee+zsd78Pcih5CQWln/EbMWYaS/A+sy5UogcMkx3qoXCol85N81UyPmTKrA1BxIfGWz1SxUeM
	xC2nyMDp88oJR9k7ddEmvuhpefugR8f3TMVrTnBlM0T/i90L30aUPh9QlIyiz0TQ6MaV+9gw6ZA
	4FiRwdva4TSoK8H6XiSl56pc7u6Xluw/NflVC51llawcpGga6NG0l6Wh5MACpnXkf70T3Rfb5YB
	Es/xfHv1ie24Ju8tbDOJKl2cgTAI8OT2mJ8vw41v+5bwnK7iLhHiWedCxYzHjpXQPr4tF+J4woL
	lPYOWyk/7YqDc3h4Z2Ou+BQQVHOjr3XfE00Vt4Gd204X385YtzmxzTiXDzQNSwAiVThfwKWhfpf
	es7+NZga2qaG9F6X2EzurPFQn9LM=
X-Received: by 2002:a05:6000:288e:b0:4ab:f5b0:a7f9 with SMTP id ffacd0b85a97d-4d1e263e8f0mr20456860f8f.4.1796633712285;
        Mon, 07 Dec 2026 00:55:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm22630267f8f.43.2026.12.07.00.55.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:55:11 -0800 (PST)
Message-ID: <3424ccbb-6d8f-47b0-b1a8-1919dbcf0c37@linaro.org>
Date: Mon, 7 Dec 2026 09:55:11 +0100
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
Subject: Re: [PATCH v3 19/19] ASoC: qcom: sc8280xp: allow using the sc8280xp
 card with lpass-cpu
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-19-8384ef0ac751@linaro.org>
 <sashiko-outbox-250356@kernel.org>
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
In-Reply-To: <sashiko-outbox-250356@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 18:54, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] ASoC: qcom: sc8280xp: unreachable DSP bypass branch in
>    sc8280xp_add_be_ops()
> - [High] ASoC: qcom: common: qcom_snd_wcd_jack_setup() breaks Shikra
>    QAIF WCD jack
> - [Medium] ASoC: qcom: sc8280xp: missing WCD jack cleanup on DSP Bypass
>    link exit
> --
> 
> commit dace9fcff95da852db0ba7dfceee710b6ccfd008
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu
> 
> This commit adds LPASS CPU DAI init and ops callbacks to the sc8280xp
> machine driver for non-DPCM DSP bypass links, and extends
> qcom_snd_wcd_jack_setup() to attach the WCD headset jack on LPASS TX
> codec DMA DAIs.
> 
>> diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
>> index 77845d43c2194..4b7cda8070b30 100644
>> --- a/sound/soc/qcom/common.c
>> +++ b/sound/soc/qcom/common.c
> 
> [ ... ]
> 
>> @@ -420,26 +421,36 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
>>   	if (rval)
>>   		return rval;
>>   
>> -	switch (cpu_dai->id) {
>> -	case LPI_MI2S_RX_0:
>> -	case TX_CODEC_DMA_TX_0:
>> -	case TX_CODEC_DMA_TX_1:
>> -	case TX_CODEC_DMA_TX_2:
>> -	case TX_CODEC_DMA_TX_3:
>> -	case VA_CODEC_DMA_TX_1:
>> -		for_each_rtd_codec_dais(rtd, i, codec_dai) {
>> -			rval = snd_soc_component_set_jack(codec_dai->component,
>> -							  jack, NULL);
>> -			if (rval != 0 && rval != -ENOTSUPP) {
>> -				dev_warn(card->dev, "Failed to set jack: %d\n", rval);
>> -				return rval;
>> -			}
>> +	if (qcom_snd_is_dsp_bypass_link(rtd)) {
>> +		switch (cpu_dai->id) {
>> +		case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX3:
>> +			break;
>> +		default:
>> +			return 0;
>> +		}
>> +	} else {
>> +		switch (cpu_dai->id) {
>> +		case LPI_MI2S_RX_0:
>> +		case TX_CODEC_DMA_TX_0:
>> +		case TX_CODEC_DMA_TX_1:
>> +		case TX_CODEC_DMA_TX_2:
>> +		case TX_CODEC_DMA_TX_3:
>> +		case VA_CODEC_DMA_TX_1:
>> +			break;
>> +		default:
>> +			return 0;
>>   		}
>> +	}
>>   
>> -		break;
>> -	default:
>> -		break;
>> +	for_each_rtd_codec_dais(rtd, i, codec_dai) {
>> +		rval = snd_soc_component_set_jack(codec_dai->component,
>> +						  jack, NULL);
>> +		if (rval != 0 && rval != -ENOTSUPP) {
>> +			dev_warn(card->dev, "Failed to set jack: %d\n", rval);
>> +			return rval;
>> +		}
>>   	}
>> +
>>   	return 0;
>>   }
> 
> [Severity: High]
> Does splitting on qcom_snd_is_dsp_bypass_link() regress WCD headset jack
> setup on Shikra QAIF cards?
> 
> qcom_snd_is_dsp_bypass_link() returns true whenever neither no_pcm nor
> dynamic is set.  Shikra cards (qcom,shikra-cqm-sndcard and
> qcom,shikra-cqs-sndcard) also use plain CPU-to-codec links with no
> platform node, so both flags are zero, yet qaif-shikra.c uses Q6DSP DAI
> IDs including VA_CODEC_DMA_TX_1 from commit 6d2524f0d360 ("ASoC: qcom:
> sc8280xp: add backend handling for Shikra sound cards").  With this
> change, VA_CODEC_DMA_TX_1 takes the bypass branch, misses
> LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX3, and returns without calling
> snd_soc_component_set_jack(), leaving the headset jack detached.

Yes I missed the Shrika changeset and I need to fix it.

> 
>> diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
>> index f655b3ae1d5bf..89f14d4350059 100644
>> --- a/sound/soc/qcom/sc8280xp.c
>> +++ b/sound/soc/qcom/sc8280xp.c
> 
> [ ... ]
> 
>> @@ -570,6 +654,10 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
>>   			link->exit = sc8280xp_snd_exit;
>>   			link->be_hw_params_fixup = sc8280xp_be_hw_params_fixup;
>>   			link->ops = &sc8280xp_be_ops;
>> +		} else if (!link->dynamic) {
>> +			/* DSP Bypass link, neither a DPCM frontend nor a backend */
>> +			link->init = sc8280xp_lpass_snd_init;
>> +			link->ops = &sc8280xp_lpass_ops;
>>   		}
>>   	}
>>   }
> 
> [Severity: High]
> Is this new else if (!link->dynamic) branch unreachable dead code?
> 
> The preceding condition in sc8280xp_add_be_ops() already matches every
> link where !link->dynamic is true:
> 
> sound/soc/qcom/sc8280xp.c:sc8280xp_add_be_ops() {
> 	...
> 		if (link->no_pcm == 1 || !link->dynamic) {
> 			link->init = sc8280xp_snd_init;
> 			link->exit = sc8280xp_snd_exit;
> 			link->be_hw_params_fixup = sc8280xp_be_hw_params_fixup;
> 			link->ops = &sc8280xp_be_ops;
> 		} else if (!link->dynamic) {
> 	...
> }
> 
> Because sc8280xp_lpass_snd_init() and sc8280xp_lpass_ops are never
> attached, lpass-cpu links keep using sc8280xp_snd_init() and
> sc8280xp_be_ops.  Due to overlapping DAI IDs, LPASS_CDC_DMA_TX0..TX3
> collide with PRIMARY_MI2S_RX ... QUATERNARY_MI2S_TX in
> sc8280xp_snd_hw_params() and fail hw_params with -ENOTSUPP when
> mi2s_mclk_enable or mi2s_bclk_enable is set (lpass-cdc-dma DAIs have no
> set_sysclk), while LPASS_CDC_DMA_WSA_RX0..1 skip the speaker volume
> limits and LPASS_DP_RX skips DP jack setup.
> 
> Simply dropping || !link->dynamic from the first if would regress Shikra
> QAIF cards from commit 6d2524f0d360 ("ASoC: qcom: sc8280xp: add backend
> handling for Shikra sound cards"), which also have !no_pcm && !dynamic
> links using Q6DSP DAI IDs, so lpass-cpu links need to be distinguished
> from qaif-cpu links explicitly.
> 
> [Severity: Medium]
> Can omitting link->exit for DSP bypass links cause a use-after-free on
> data->jack.jack after card unbind and rebind?
> 
> sc8280xp_snd_data is devm-allocated on the card platform device, so
> data->jack and data->jack_setup survive snd_soc_card_unbind() and
> snd_soc_card_rebind() (for example on component unregister/re-register or
> bind rollback).  During unbind, snd_card_free() frees data->jack.jack
> through snd_jack_dev_free(), while data->jack_setup stays true because no
> link->exit callback resets it (and sc8280xp_snd_exit() only clears it for
> SC8280XP_JACK_SETUP_CODEC).
> 
> When the card rebinds, sc8280xp_lpass_snd_init() ->
> qcom_snd_wcd_jack_setup() -> qcom_snd_headset_jack_init() skips
> recreating data->jack.jack because data->jack_setup is still true, and
> re-attaches the dangling &data->jack to the WCD codec.  The next headset
> jack event in snd_soc_jack_report() -> snd_jack_report() then
> dereferences the freed struct snd_jack.
> 

Yes I missed the Shrika changeset and I need to fix it.
