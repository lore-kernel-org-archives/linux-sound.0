Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633151;
	b=iFf5zFHGj8Wqz0mvhC58Ymm8Qyv/3a4nOBudzCi9h/ggTIp+m4SRgNFDxGkrz1sbjpRI
	 NMW+i1BDtpKbm6/XK6nC7CvzDO2nyxZ88yYzgJMDK6AM3zPuHrFjF5RQmYUqIZjshMyzg
	 7MK9LyWPmaPwESQkZNsEotvO5JIJk+Jkq2IJYyVYSscRmrloJHdfqC3eSjYSZ5PkweydW
	 e2KcFPNPMVNPDul7Z7X0hYLd1jqPQgOO9Wg0AYACRtQyWJD5m2ernmkOqaB/WTFJ68w0/
	 8JQ2nsWJTTpcb9IfUcQXvaGlhhi+Z2DCDxysmw/CSKFLytdlduApZm7wvUbcuVUXtXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xOoz/21fg1C7pLJfHDeIR+lmqZkiaz6UY/ANh4x20kE=;
	b=tGpebQQnb7ZiWQ7zetz3aQawNpUeJ9ux9Qgr17tV+LIA/LpQ8TYgbuFGVMR/wVNnlRZg
	 KI0CH+FiHIDajnqKe8gUrgv1BE+sf6gRJqNYaKPwHjaRzwI+tqvRlMHwWcuTNKjN0Pg3X
	 ZT2EF+IL1vXS08o+OTXzgOuWao4VhZPmmuoZpIh3/6dnZUSth5vae+qCjDEdg6GQBF7Uk
	 nIdqmJGnHcl8MMdtkuo/0w3ij0+jGBzHtSF4WRO46aBUo4I26/FBkJdL2Nv7vBuKO0TWm
	 b9zkEOryoS2gXj4VooRenJq0vogYKf4vAcT7ZvY7LReIhuDoD2uYQEVInefkh3/Es7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X2tJLnSQ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE86606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 08:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X2tJLnSQ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so25114995e9.2
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 00:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633150; x=1797237950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOoz/21fg1C7pLJfHDeIR+lmqZkiaz6UY/ANh4x20kE=;
        b=X2tJLnSQg3ogs8Gc6D6hOE1zlnwEs/RuquLCH+pWhGtD+AP+1OO6y5qdgrdH5DSmkm
         IB9mmGm+uisz4gpk4A+iOXJFkAqhyZpE5vzk+Qgmv1TMpfSsHlaPvYW+z09xm1aPASEs
         W/2mtNF9x07PZYjH0aXy9MuNi9UD85yx1lqqDNALgGj2J4DXy586+yqIi3rYYoHKE3F1
         6mK2gvagJsBZDVy68z0W+lTksSTEG/WAEGg050Mwr9/uHo5F2O6WNH93+oflURCQc+0g
         zTKYIeCEWmmfrrWyf+ziXm9Aa/Q5eIixu5qQ7rf/YLcRg0dM5drYXOzwOqTofzO+awlO
         1leg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633150; x=1797237950;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xOoz/21fg1C7pLJfHDeIR+lmqZkiaz6UY/ANh4x20kE=;
        b=DpeW1JN5+JQQvU61eOIMQSCg0Vz31k3tIqGxNpOiDk7+RMf75wPLlUesjpcCEPd30X
         JqYFweXT9bvuOPAyuEwDeF7s9l2mlo2bnZFEzh2b822bx8qd1Y5s9QREihxG85L7C2lM
         QOFJAC1PvamRETS1W0AqfnjlIkKKJsVk2eihODT5a9kQ//3ifTV5O7RNXLlsd7PAk3r9
         +AyFid+1bWmpNmweZLKQ+9uiQLfsFw4uyN9pqOL2fuVYxJcQ7V8Ow+sThqSby5p4gR4Z
         XD8HGAWnd9k0BeBJY/O2d4GoD20BuzjkFUdmJBSxgUfqSL+COhrrRNFBG6vRlRPuZpez
         RUYg==
X-Gm-Message-State: APuU4Z/ZY6Th/V1fB34Yx4CgIK1zsVBhTstovSrsvMfJRKT1FIwBeB2h
	9QMaJoMn3Xb960SsjYJoJ+KjXz5j8lQAMva+5Fcx5H4vGsJsf8KXN4azz7tI1pgJdow=
X-Gm-Gg: AZFdTZczWW2l3ey1eicUyrusF/dSPkKwx6Y4GB9qJRM2+jwQzT2cdLeFMcRkGRl8ukt
	NryijnXS9kUwGVy9flYuxttJ2WtLSs0zwnNqRu5rmO1Vinv2ECmX4IyZXTVcDCXKzEHBrKHXJy6
	gPGCUTpC777EItcGiJhhVHgtZW8FQMyfOazhwLUQ5ijwHyCeJwL2r62glTFr3HRq+eGTfErQITt
	7PmTxUlkdBxQQjNYwcGKrYXvWKnGwPpnOp/VA53Qudi4j54YWo8Kqoz9A/XXI5zXGn/tBpLwCcJ
	ktR1Qex2wnvkp8mHBaVM75rZiPy4ilZF+BNokwCvANexC8o4J0fGUxS1jGuHMUtK6YBAVyYnVHQ
	zx7AYWVbidXHwa6xFX8I156Kt+zoovEboyDEWHNtHSoW4rYKzHgVibYp0JOn26Lgme+a9nej6lS
	DEEOe40RCwxCnsVbkkUSgwMsLshumh7Iio+9B61HtxiVTy9X4zW58lcezSSPTnmsDyVU774X9Jv
	XlLQOQGqMFnWxdrlkzyrLZuXdFz63VAkfnj21QV9njIMb4e+E11MtExAkTbbAgh9OMlzoxnHNzC
	gUNzWvV2eD4a8GTiiG35T6x4icvBoa7IoOT36RElpTP5CFEyVAhaka4h2U+7Aq/np66POX2PD/r
	+BZknNPW53yA22SWtp9/wZrzL1ks=
X-Received: by 2002:a05:600c:3488:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bbeb8f992emr186072945e9.34.1796633149527;
        Mon, 07 Dec 2026 00:45:49 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm262574075e9.3.2026.12.07.00.45.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:45:49 -0800 (PST)
Message-ID: <48c8a9bc-3fbf-415b-8187-cc94a515c448@linaro.org>
Date: Mon, 7 Dec 2026 09:45:48 +0100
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
Subject: Re: [PATCH v3 10/19] ASoC: qcom: lpass-cdc-dma: add support for WSA
 codec DMA
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-10-8384ef0ac751@linaro.org>
 <sashiko-outbox-250218@kernel.org>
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
In-Reply-To: <sashiko-outbox-250218@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 17:47, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ASoC: qcom: unchecked clk_prepare_enable() in
>    lpass_cdc_dma_daiops_startup()
> --
> 
> commit ff90ba0facc4134cb0b60ca59d61de202064760a
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass-cdc-dma: add support for WSA codec DMA
> 
> This commit adds WSA RX and TX codec DMA DAI cases to the LPASS codec DMA
> driver, wiring up their DMA control handles, interface mappings, and
> codec_mem1 clock handling.
> 
>> diff --git a/sound/soc/qcom/lpass-cdc-dma.c b/sound/soc/qcom/lpass-cdc-dma.c
>> index 2dc8c75c4bf08..d7f85a4f9d999 100644
>> --- a/sound/soc/qcom/lpass-cdc-dma.c
>> +++ b/sound/soc/qcom/lpass-cdc-dma.c
> 
> [ ... ]
> 
>> @@ -184,6 +211,11 @@ static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
>>   		clk_set_rate(drvdata->va_mem0, CODEC_MEM_HZ_NORMAL);
>>   		clk_prepare_enable(drvdata->va_mem0);
>>   		break;
>> +	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
>> +	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
>> +		clk_set_rate(drvdata->codec_mem1, CODEC_MEM_HZ_NORMAL);
>> +		clk_prepare_enable(drvdata->codec_mem1);
>> +		break;
>>   	default:
>>   		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
>>   		break;
> 
> [Severity: Medium]
> Should the return values of clk_set_rate() and clk_prepare_enable() on
> drvdata->codec_mem1 be checked and propagated here?
> 
> Because lpass_cdc_dma_daiops_startup() always returns 0,
> snd_soc_dai_startup() marks the DAI as started even if enabling the
> clock fails.  On close or open-path unwind,
> lpass_cdc_dma_daiops_shutdown() still calls clk_disable_unprepare().
> 
> That unmatched disable triggers clock refcount underflow warnings or
> prematurely gates drvdata->codec_mem1 while another WSA stream is
> active.
> 

This is global issue, this will be fixed in a separate patchset.
