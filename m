Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633679;
	b=JUbbHArUdnTGtfowh8Wsgn9o8r3A0qHid59Tky11oj6Rlmq/HGx2+vOW/371YI/XQcFb
	 7fUKwrnH1T8145rboAFVHyjLWI4AqBiAUGqJtMnW4iDwH5wjFIFclAUb+TUDdOXNWFsDK
	 /hKaMkBjbIGwMynL3u6k+o51zXuAt/YP1JkmTI2xd3tQkxQeVGut1PxKurSZsf9MRYstS
	 Dv4h64qr7e+fNDGoIFrmWx5BYzr9HrgoMGshKi6BlZbDFl6PHXzOPJZC2+JzO72zZeMtA
	 lx0avxGMK0j0rIoUMqcXPzDYhW7L6McTjMK9Yxk9LxYaqylYk8Os9LJRRbM+gC9yB6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WYhL2mwTkElu4YZuB6jeAtNvBj3Z+P9gPMOavFbQJl8=;
	b=eneY1p2zzrBXNftK0ZHJKT1imoXYza4U1CX7vj6lzsQkn/89jE0VcFIE48RnePcensld
	 8Tq1oJNw8KzAIBC1mI8YNOjrszAenzTxXBjSeCtXx5hJMywz24IxOqWhy1hQgEtLKyY2n
	 o33FTxEMA5pszSIwVejC8f2NB9g8jgUIHW7ZpghWH8DDBP0JcRz3hfNONYB1H74Lnf8GA
	 pPlfWr+HAkCbOapYaM/b7YKGAQFHJmevSdwOLs93ViflS9tz45DkQZodMbLzJ8x1Sexq0
	 yE96q6SfHJs2Vatx5UqlZ2bJ41dd9DNNeVi1448sKR5OzogwMdLIgivH03YMgKydzqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZamWTVyM;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB4F606A6AF
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 08:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB4F606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZamWTVyM
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so23488895e9.3
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 00:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633677; x=1797238477; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WYhL2mwTkElu4YZuB6jeAtNvBj3Z+P9gPMOavFbQJl8=;
        b=ZamWTVyMgju2Wuvp5Om3atuLIO5eYYDoxXqhh2XIdfWR4uZp+BJcCQjj3qxqVkwcd5
         qA+Acs9dMgLqfZ+9QSK/nqssB9uWOzIGuoU7jwOgthh5J2ZH7Wgip70ZViqbJ6M++t5r
         mdcJMSYdHKOYQEM+aviVEWzMcLTPF7fLGkv5HT+i6Ukxvk0k+qndqkN0J0yqGEOtcZhv
         dgw0n/o5+aSJky7HWendehhbBIF1g9wIHES6C8Vz5p1JOKw+z4MdrqqzgYKBLMY3WMte
         mLLJW6aqu0dAYYXCBTEFkDewkOzIjWCZqQUBMLdB1jN0XcETL0QqG//90wWkOgqkTF+r
         EMDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633677; x=1797238477;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WYhL2mwTkElu4YZuB6jeAtNvBj3Z+P9gPMOavFbQJl8=;
        b=tvy2CeB2nvrORkslOEFtUXKdRGn4ejIfUMvYPO/XbgypkexVHeIjvKD3lEpAV9IZ/S
         3mwBSGx8bvDukerTgsm9gnFfV1XFWBH1wRfDYVhG8ssshATPfMQMxTE8TnDxQTJiU2qe
         sxIIje1pN274Pts4rneXzkxn3ErF+3Ch0LtadXRQ7zgptfR/jZiYNZb6Bg0QewEP4Oqj
         LHUcGCwFK4lnS2Y4+EgqcOKfZsiMVzNpUVgs0mqZYG7fesAMI0FpBzQK2UNAikrL/23y
         wESvvnI7OFcEYXCQr/x8ojgzQvsAjrPCmSTxk0BQXWTeb43LvkJfyqfZPZQfoY5pgm14
         QzZg==
X-Gm-Message-State: APuU4Z+XrcK8lSvFATKqkttBY4OOoz/GSZGcuvssHBtFVQpo77msV/bV
	hfzO3H/5q4SEvysDWCSYUJu/s1B8JehfHIa7LQpugCDB4aUYUc5HSVKR2pSa3tEkT+I=
X-Gm-Gg: AZFdTZduQk9RfqSD3aN5itVOC/Cn+fxGH0SVF9ej/ytgtOxVCaAQ8sh95QDHYbWhanw
	MjSRcfI8Xc3tREqQF3aSBbLvjEPnAgpcG9pcgnSVHQuNzci0iIIDhtzpj8dc4F64zwd84LsUO+c
	aauSr9e9AKUDFornWL7jYj2szyWun/r5sL7oeemLmJP7N0xePmHckI2plbTWHH4YrGPiCQ6iI7Z
	aqX/pruE017URkQzm9qDh9MFqZqGBBVVHaj4vfTEJoSNZDD/I/+tsnEWkZgYWxbw6sWiNcs5hf9
	jhlTZSlfN0KHxus48o/BYXYQBVQ+EW1gd04jLVL+Es3DnsZrG7PfzaPDrNzTlg8ZZYXf2gIy59h
	YDjeZQ+8n48VX2mp6tbB4ZmPvGiqT3yX5L+hjU+mpYCpsCu7zGDQRLIMnk84l/MnXduOQ9Sv3T3
	2OCCUctyxH6ls8Cp820hr8d2gWFOOgraUffW8nTK8/ES1WRgXBUDNGDqNSFVRnm4O9EAe+BJ6i7
	Xtn8t8KOona1JtG3LDKrak+gqNLdF/3hPTdWZHULkS5gZcE2Ejde1ERjUMXAEu7ehnvCJF4BKEg
	wPl1kMVnD54UfKzMFOTMjtWpGt7rCxPrkd97etXcszNby92V2brhHzlwj/ilI+KQgH6f6Bz+/wH
	5XglO
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bbeb8e0e88mr174283865e9.25.1796633677041;
        Mon, 07 Dec 2026 00:54:37 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17db8d5sm84025705e9.4.2026.12.07.00.54.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:54:36 -0800 (PST)
Message-ID: <818676f6-eef9-4ba0-a6dc-56fa1b23a835@linaro.org>
Date: Mon, 7 Dec 2026 09:54:36 +0100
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
Subject: Re: [PATCH v3 18/19] ASoC: qcom: sdw: allow LPASS_CDC_DMA_WSA_RX0 as
 soundwire dai
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-18-8384ef0ac751@linaro.org>
 <sashiko-outbox-250349@kernel.org>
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
In-Reply-To: <sashiko-outbox-250349@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 18:52, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] ASoC: qcom: sdw: qcom_snd_is_dsp_bypass_link() misclassifies
>    QAIF links
> - [High] ASoC: qcom: sleep in atomic trigger context on
>    LPASS_CDC_DMA_WSA_RX0
> --
> 
> commit 901b97812de99037ffb2d847d92ed32893b5f329
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: sdw: allow LPASS_CDC_DMA_WSA_RX0 as soundwire dai
> 
> This commit adds qcom_snd_is_dsp_bypass_link() to identify DSP bypass
> links and restricts LPASS CPU DAI ID matching in qcom_snd_is_sdw_dai() to
> those links, while also adding LPASS_CDC_DMA_WSA_RX0 as a SoundWire DAI.
> 
>> diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
>> index 37b185a4968f3..1af9c32505e61 100644
>> --- a/sound/soc/qcom/common.h
>> +++ b/sound/soc/qcom/common.h
>> @@ -32,5 +32,14 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
>>   int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
>>   			   struct snd_soc_jack *dp_jack, int id);
>>   
>> +/*
>> + * DSP Bypass links (lpass-cpu) are neither DPCM frontends nor backends,
>> + * their cpu dai ids overlap with the DSP dai ids.
>> + */
>> +static inline bool qcom_snd_is_dsp_bypass_link(struct snd_soc_pcm_runtime *rtd)
>> +{
>> +	return !rtd->dai_link->no_pcm && !rtd->dai_link->dynamic;
>> +}
> 
> [Severity: High]
> Can qcom_snd_is_dsp_bypass_link() misclassify non-DSP QAIF links as
> lpass-cpu links?
> 
> qcom_snd_parse_of() leaves both no_pcm and dynamic as 0 for any plain
> CPU-to-codec DT link without a platform node, which includes QAIF links
> such as shikra_qaif_cpu_dai_driver in sound/soc/qcom/qaif-shikra.c.
> Unlike lpass-cpu, QAIF registers its SoundWire DAIs using
> qcom,q6dsp-lpass-ports.h IDs (RX_CODEC_DMA_RX_0, RX_CODEC_DMA_RX_1,
> VA_CODEC_DMA_TX_1), and sc8280xp_add_be_ops() attaches sc8280xp_be_ops to
> those links.
> 
> Because qcom_snd_is_dsp_bypass_link() returns true for QAIF links,
> qcom_snd_is_sdw_dai() returns false in its default branch without reaching
> the second switch.  qcom_snd_sdw_startup() then returns early without
> allocating or setting sruntime, causing a NULL pointer dereference during
> hw_params in qcom_swrm_hw_params() -> qcom_swrm_stream_alloc_ports() (and
> in slave codec hw_params via sdw_stream_add_slave() ->
> sdw_master_rt_find()).
> 
> Identifying the lpass-cpu component/driver directly rather than inferring
> the DAI ID namespace from !no_pcm && !dynamic would avoid breaking QAIF
> links.

Yes this is an issue when I rebased, I need to fix this.

> 
>> diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
>> index e19adb7c750b0..b071d2a797885 100644
>> --- a/sound/soc/qcom/sdw.c
>> +++ b/sound/soc/qcom/sdw.c
>> @@ -6,10 +6,25 @@
>>   #include <dt-bindings/sound/qcom,q6afe.h>
>>   #include <linux/module.h>
>>   #include <sound/soc.h>
>> +#include "common.h"
>>   #include "sdw.h"
>>   
>> -static bool qcom_snd_is_sdw_dai(int id)
>> +static bool qcom_snd_is_sdw_dai(struct snd_soc_pcm_runtime *rtd)
>>   {
>> +	int id = snd_soc_rtd_to_cpu(rtd, 0)->id;
>> +
>> +	/* DSP Bypass usecase, cpu dai ids overlap with DSP dai ids */
>> +	if (qcom_snd_is_dsp_bypass_link(rtd)) {
>> +		switch (id) {
>> +		case LPASS_CDC_DMA_TX3:
>> +		case LPASS_CDC_DMA_RX0:
>> +		case LPASS_CDC_DMA_WSA_RX0:
>> +			return true;
>> +		default:
>> +			return false;
>> +		}
>> +	}
> 
> [Severity: High]
> Does enabling LPASS_CDC_DMA_WSA_RX0 on DSP bypass links trigger sleeping
> in atomic context during PCM trigger?
> 
> qcom_snd_parse_of() only sets link->nonatomic = 1 for DPCM links, so DSP
> bypass links remain atomic and ALSA holds spin_lock_irq across
> soc_pcm_trigger().  lpass_platform_wsaif_irq() can also reach
> soc_pcm_trigger(STOP) in hardirq context on DMA XRUN or error interrupts
> via snd_pcm_stop_xrun() and snd_pcm_stop().
> 
> soc_pcm_trigger() -> snd_soc_pcm_dai_trigger() calls
> snd_soc_dai_digital_mute() for codecs with .mute_unmute_on_trigger = true,
> which both wsa884x and wsa883x set.  Their mute_stream callbacks perform
> SoundWire regmap writes (regmap_update_bits() -> sdw_transfer()), which
> acquire sleeping mutexes (map->mutex and bus->msg_lock) and wait for bus
> transfers while atomic or in hardirq context.
> 

This is a pre-existing issue that need to be fixed in a separate patchset.
