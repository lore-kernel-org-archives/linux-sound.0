Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633206;
	b=eSsYN63VnaK35bIUtCvJIkfbRYQ33MAIGyHWBNboaZO2XRzLQZ9nfvcBa5nOD3lgB4IN
	 JsPQkHLqIuB402tASMWfATsOPsSINrmY8Mm6gGjpPeRie6g7JY93gDLymHs9HNLovbNq/
	 Z2MfJ2JPYJ0l6PrAZb3M8GjU2B257DxGqXKVfkzV3QMpYZU9n9rABWSbooiwO4KK1l0Vb
	 eh2dqJOmkR5zbscPaKZjs1CYDFBw8TAFNs8DTAYoqSfW8HWpDFZ7Pr7itZfVh6/G2ZSkU
	 6qfscA0ooBsJI8OC2hfV9unxWVV4dyC1IrgVH709gZ1ZVjg+SrPiirlw9X4zcADUkCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7yRr4cvbWuOewXw+3sa98OZ+VJIokrAz0rzb+P3CO8Y=;
	b=lOxl4BzaTxu4pePbBwp5DuLRn3NmLLYyS1sLBk4XFbGnCriZWso6uBYGeEKeTkN5OCO0
	 7dK3izHa9ewH6KmxEoyn8cpDH3mWnMMvOX5aYL4mYDkriorDxt3R9P+NTOQhYNS0jsPNG
	 GMVMY6HePHGheDBQTGiXqKfRoDdaeEbYFQ0IXu5o6ckrecmq379WXlfuzCIMltXwCW2UI
	 V6II7dJZBA/9nbqSBW8p94ZKNMoA4VJ0sU2iImJ04wK3PIVLdrBgPhqcuBuzPWElS9J8D
	 ZM3fxvoyjvL9qGV8QADtDlLoran3v2yxYNuaA5hC1EcUTI7Rnn0iex+qdmC9sjlOSzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="RBDqP/jq";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70559606A321
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 08:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70559606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RBDqP/jq
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1954987f8f.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 00:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633205; x=1797238005; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7yRr4cvbWuOewXw+3sa98OZ+VJIokrAz0rzb+P3CO8Y=;
        b=RBDqP/jqBS6ZzM933evf08O4Ih1WMhzIbPBTqIOMZ4L1xeK8VyZaAT95yeX952AD2x
         Fm4IBEVULmUl7Ax9I3YO21YQrYxxvJLjVDyFSYYgdYF6SIIv6Dl8S4jTHNB7E3+Fd/Bj
         dbNeTduk4XAchvyNJFPmzTZcO80q4GffQcg2UhMyLS7tvbHAYDK+ivF5dwnY7ktuWJko
         DhMIBEbknV1ClljJ9qSVs9JUOPu1tTzxZS20Wos+AMKsrnKvQPdG5TywPFTLpwXouVQG
         k6DeWPwx04mkBsBTKQRtc4UzhcSLsxyXPOTuYgc0rF36d/YhkrcUKXAxNFHtCCNj08Qc
         idlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633205; x=1797238005;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7yRr4cvbWuOewXw+3sa98OZ+VJIokrAz0rzb+P3CO8Y=;
        b=HSUYRRClSJP7rPZiVKGGLuT5uEUEl5klJ7oJmE8goZAfzk79Jf5O3MuGqAEz3g+ZiD
         7Jm1h0cRNLLHhBZ7yp+liW2O7E0uSkS/Q668GYbpL3y1upIFL3juVv1tifmz4yFxN324
         zblowZCrIU4D9fMMCLG/F05mggcWvl8GVu4Vg8p0NocbHXhyDK14+KxwSIzfviu0LtS8
         zZqg8DzMY0RQ2M4GOEVmbSzWiE0HpTVyrgQr8grP7XDP+NbxayOVaPiDOfCuDAjdLKDo
         ZCQLDDad1zGhtIx+HsR4ITzWTxzZduGz8KwVss4SIK0B8tThFesmRzWX/oDx9/h9bPYY
         e96w==
X-Gm-Message-State: APuU4Z+3bxgQZuOk1hitz/XMgdfsvpWrsWvJEdJdlVxhiX/VQZHcegPc
	cZPcsAHX+S0YYcrLPnbpubEZy/IHHokaFui8I2CfRIjARHyIEBuuRCfi8r1kIrNh7xQ=
X-Gm-Gg: AZFdTZfHO6xkpFgcxwI6mOUsI5tnDGEPxTlaxoHBD+mhZkXtc3fqt2YvNBEq9aYxoQS
	TxTdM2wPb24AtYlXANzAmH1rpkZ42TwOeHfTcghvceMfZZ+6oINW3UTfVCMCEuo/K7BNOYO/1lg
	1hpFEYxOwzbfeo7Oe0KBNL9cO+G3J9WYQkmW4MF3RGjgVTrqFWeoC84CQyNq5eO51TsOIyUpRc9
	gE4ojZxpytxuxzpPyjcRAlZdIe3OY6CgK3mRU1Gixu0AaEoeXY3/n05Omwlj2hgpsj5Oz/yPCJ1
	TyigOptIgKZv3A2WSbczdtVpARL9wN1JPycJ9RINKj12PnYGrH883RmqZUGWUViHMjlgzvqfcUX
	lVtdr0lkygRMcU9OKKSf9wIoRjYV8x5hHA06vyyrmuTvA4crrZeK9LzSMP0+uIqTmE30G56U0gu
	rkygYSZmM5M6kMEnOid2lKOfZk7Ji7Kk7t9JqCrbxfetctlrFGoSsZkQCk/4kbS/t4jznuXFURp
	WdicRcYen/M0muMPUxaBRCA5iNp22uODBgfjPCIBO28MYrsQ7u1NXu6jgOXyacKjB/3EGa8YV9S
	i0Rw0YCoelYVyiRoxLNQQ6Xm2q2CBOoQ4lplM221+aCaYY5xgWp38k2weeYcexBtF+TzSENJw8k
	j+VT2
X-Received: by 2002:a05:600c:a49:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bbeb8cf03fmr186378865e9.5.1796633204690;
        Mon, 07 Dec 2026 00:46:44 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17c68f0sm124391895e9.3.2026.12.07.00.46.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:46:44 -0800 (PST)
Message-ID: <441a371e-9ed6-4684-b9a8-5fa13a6d622d@linaro.org>
Date: Mon, 7 Dec 2026 09:46:43 +0100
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
Subject: Re: [PATCH v3 14/19] ASoC: qcom: lpass: support LPM memory type for
 I2S LPAIFs
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-14-8384ef0ac751@linaro.org>
 <sashiko-outbox-250264@kernel.org>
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
In-Reply-To: <sashiko-outbox-250264@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 18:08, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ASoC: qcom: lpass: duplicate MI2S DAI ID switch in
>    is_lpm_mi2s_port()
> --
> 
> commit 7c76ec9c8122717240b213ce7bf7296a867709a0
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass: support LPM memory type for I2S LPAIFs
> 
> This commit adds an lpm_type field to struct lpaif_mi2s_desc, stores it per
> MI2S port in struct lpass_data during probe, and adds the is_lpm_mi2s_port()
> helper.
> 
>> diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
>> index 70d64bf3f0737..71f1274dfa892 100644
>> --- a/sound/soc/qcom/lpass.h
>> +++ b/sound/soc/qcom/lpass.h
> 
> [ ... ]
> 
>> @@ -261,6 +269,19 @@ struct lpass_data {
>>   	struct lpass_sstream_ctl *sstream_ctl;
>>   };
>>   
>> +static inline bool is_lpm_mi2s_port(struct lpass_data *drvdata, unsigned int dai_id)
>> +{
>> +	unsigned int port_id;
>> +
>> +	switch (dai_id) {
>> +	case MI2S_PRIMARY ... MI2S_QUINARY:
>> +	case MI2S_SENARY ... MI2S_SEPTENARY:
>> +		port_id = mi2s_port_id(dai_id);
>> +		return drvdata->mi2s_lpm[port_id] != LPASS_LPM_NONE;
>> +	}
>> +	return false;
>> +}
> 
> [Severity: Low]
> Can is_lpm_mi2s_port() reuse is_mi2s_port_id(dai_id) instead of duplicating
> the MI2S DAI ID switch cases?
> 
> sound/soc/qcom/lpass.h already defines is_mi2s_port_id(int dai_id) with the
> same MI2S_PRIMARY..MI2S_QUINARY and MI2S_SENARY..MI2S_SEPTENARY ranges, so
> calling it avoids keeping two copies of those ranges in sync.  Taking int
> dai_id would also match is_mi2s_port_id() and mi2s_port_id().
> 

It will make the code harder to read and maintain
