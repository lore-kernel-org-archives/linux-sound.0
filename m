Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919322;
	b=sv35e5ksCrg7mp/WohapUDzAu1ObiQm6J1WZtSohbVOqQN+In13arct+PFT2EPsW5uYP
	 61outVTgWWylPZMcNvzeZKvrXQK0IKPLsl5ljC3B6oAtjI7qIkA9ZYb0PBIOSOqIjazyO
	 kg5+V40EoEl5lrOILIZDEFudpHPnrLLVBWEUQWqaMqMfbPd8pPzlHVmM0mX4+mOTlkra+
	 1+MtFv/UkSuJ+MD7Om873gWzxPtC0Wq7KAqUfFIlM83WzFe1ZyILlpPZrdZTdeYRLmnGj
	 3ixcJxcb3Z54wUfzDSq8A0DwHZ2cbylwKn4ZwEdWpTQe/xv/71V4J3YD/gS3rr7QWiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bVAi7LUKOd0+q+Zah3f2A6QVMrulfhQ5lbvutW9L+pg=;
	b=Nm69xGj/zuG8tsVCU2pGfGqLOp2KqbngBf0HeJTK67zWFEq3KGasRGTJQ7ZcYd0i3evL
	 PJRc5RnC0XLh/UiJjyTH8H3MxIppP36pfnA9cJDxMr1Tsnh6ZVmkZvNzFM/AwYqn+wqrJ
	 GvAyUCXzB5vKJcHrG3Op0sjFbmi7//B8CcBvC00Z6xeVwc0CKbRgJm3vvBB96UNGAI+Ni
	 y4wfp21latmpLsj4+8nl1KMaQ2S9PpuuAKumevITRKqjl8nRCD482Pa2MrE0nFBQeBKO6
	 NxHQ5pJphHava0cx7Nn42yNWWtrUR7Dn06WFh7eYRFlHbMRkBIzaz+jvOHD7q7F596A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rvVjwmtk;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C61606A32E
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 16:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C61606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rvVjwmtk
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so9783875e9.3
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 08:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919321; x=1797524121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVAi7LUKOd0+q+Zah3f2A6QVMrulfhQ5lbvutW9L+pg=;
        b=rvVjwmtkL56GovMIoHgYXf7B6QtXXPLayiEAOqi+Sv3Jr6Wu8hFrnS1z1c1LUsuxiA
         kvv3XNEnD3xc/GyfXORBGMil5MLAEgmu8E6rHZ8UfFhIyJaJ3EBf5LE1sKynh6jVWWfA
         2cwvKUE6YHf8hkt6Kywt7tkI3s2SR+uUAylHl63pVBUyDvPyyovGtARHTkdgtDwC16mg
         hhTJN4EvUKiUiNBvqQjvlykJTTENotKQK8HzB+fO0k4CFcF/gwYaipRgbyMQafN/oDiY
         rd0HKe62yNOzy5Qu1jSRh4s2WEgIlF/6kl2s2J13yUy91ehWqi828QAsCfEQk8OvJIs+
         t0tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919321; x=1797524121;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bVAi7LUKOd0+q+Zah3f2A6QVMrulfhQ5lbvutW9L+pg=;
        b=NL0jZiivN4eg1L3A/Y12Mc7q4hxMFmAJCFwc3zT91buPx/oPJ76R2NDtvpVu93vrDx
         VF1VsguU08hWBZWUH10EryK3kbnDQyxuUShuaIdfgcKa5egYy/rHn4i1hJo17Ek5peW0
         tQvsHITooEYDUtjzVdyy96xJoVLNReJv7EM37SANHdbrkRy6HqJ1a8qTLit9HCCDQpJu
         4GQSit0aatrdaeFOwUoLhvzdeiHC4DQW+aoKNmLn2fzG+Ga7pBrNR6vLahWLXbymqfbd
         QzYkfEprSAgbn0nVMsmmQa6gU6EAzjTdpszsu6DI8RGq+gm1mNeyZVRY9sVO6rwbodjQ
         MDFw==
X-Gm-Message-State: APuU4Z9avidunILP5kdfHw9rRdS+OFaw1voAkxfgopdVnDU/L1jZo+Qv
	7n2pkKcLXWKumkN+5VyWj1PBq0BAm+vsdTu6hwnFrTrMNjih622jxOx0z7G5XLoBEzo=
X-Gm-Gg: AZFdTZdyUAdj5CgAz+8pyOXuYSKCeF3kQlAsi6Q+h9mXislejniPhS9qNjOX7myYL8Q
	tij2eoPC/hAUb3oYcJnQN4LgZRdv2VbOwG3Lp8cAUL8AB37arEUG3JP3+xALaEpbH7PxHvtLfrR
	7dyIDtkvFbUCb2CXlGCHqjKibwz0IYtMMaQf0bIh4mUYE5nChh5VjRmQaAXiFTEFOW4r5pwRHT/
	vm0z1BnPuZKKkaGgKR8dsZTW0YjnmbTPXhMggQHiZ09nAYCLw3HbmYXGLsmKkI/SkJaBy5VNkEj
	zfkWWVvrdaqUyXEYV4X0AQyvOL1JCsLF3vlZ8512pHlXYUgVASKru/GLeHKd+h82iJkA7hRLf46
	v8XlvOITumBrI+mZDkgzYnsv51zgsOchPeRFXYWRoffHD2zfhEAmdawrXeYR1jb6xKUX5TeKYF2
	ET0ElOkMOXldERAP+9Zr/En4GN2+gai5qYaEjD0lLwLWtMDC3bMNkTAncilz9Tasnl5okL1Ia2M
	Kq7i7MgJZ0E6TVGqt0GVzq70RV4ZNSzpCqN3hLzNEPAmudDyeu+mO8cMcQtFa85SEZyewZS4PVX
	OOrM7Utc0e8FawJCRrs/N2kyteYWc84RIJsNqSf26lU9yTcY3dr2FdsSxISDp2LfPqOvp9ng2v5
	FH5qTjc/XbQ==
X-Received: by 2002:a05:600c:83c7:b0:4bc:1ec2:10a3 with SMTP id 5b1f17b1804b1-4bc1ec21176mr34753085e9.14.1796919320568;
        Thu, 10 Dec 2026 08:15:20 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:89c4:c895:3c9d:1268? ([2a01:e0a:106d:1080:89c4:c895:3c9d:1268])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a905444sm41058595e9.0.2026.12.10.08.15.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:15:20 -0800 (PST)
Message-ID: <90f3977a-e7c5-47d4-ae2b-83dd3f169f58@linaro.org>
Date: Thu, 10 Dec 2026 17:15:19 +0100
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
Subject: Re: [PATCH 02/14] ASoC: qcom: sc8280xp: cleanup the WCD headset jack
 on exit
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
 <20261210-topic-sm8650-lpass-cpu-fixes-v1-2-b90ed214e5f3@linaro.org>
 <sashiko-outbox-261385@kernel.org>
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
In-Reply-To: <sashiko-outbox-261385@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 16:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ASoC: qcom: qcom_snd_wcd_jack_cleanup() calls undefined helper
> --
> 
> commit 28278701ae8d0e5e74a20ff8237e6ae2d4766a5f
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: sc8280xp: cleanup the WCD headset jack on exit
> 
> This commit adds qcom_snd_wcd_jack_cleanup() to detach the WCD headset
> jack and reset jack_setup, and calls it from sc8280xp_snd_exit() for
> links using WCD jack setup.
> 
>> diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
>> index 9116297429ec3..5a4c4dd1cb1cc 100644
>> --- a/sound/soc/qcom/common.c
>> +++ b/sound/soc/qcom/common.c
>> @@ -521,6 +521,15 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
>>   }
>>   EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_setup);
>>
>> +void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup)
>> +{
>> +	if (qcom_snd_is_wcd_jack_link(rtd))
>> +		qcom_snd_headset_jack_cleanup(rtd);
>> +
>> +	*jack_setup = false;
>> +}
>> +EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_cleanup);
> 
> [Severity: High]
> Is qcom_snd_is_wcd_jack_link() defined anywhere?
> 
> It is neither declared nor defined in the tree, which breaks the build
> whenever CONFIG_SND_SOC_QCOM_COMMON is enabled.  The link matching logic
> is still open-coded in qcom_snd_wcd_jack_setup() and can be factored out
> into a shared helper.
> 

Exact, a change is missing in the previous patch.

Will fix

Neil
