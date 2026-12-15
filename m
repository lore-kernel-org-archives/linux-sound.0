Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344867;
	b=GUCbeCrooVEh9hn+NsFutWdF2mVZ4dtpb7AIsXeCcxGtcVN3WpMZiZBVoTD6VpaEWqOw
	 IGmVC1E6FDS63ycrJjOhNLYKuaseXdPJsfk5aGq9QQRj1G/4pGCr11BAaq4ZE9YR22/j5
	 9P73INjog0iM+993B9BZYLUP1ovDV5VdcRPZgjxrYeMTmod7eAaFGgLg0kcFQ91gtMQUP
	 OmHGSzhMkbttPHU/wkdrtYf/yjEGJS9j8TWmVg+wnkGhKTLnBHsHkxjmWGp5GmeVwn04+
	 1iX3xqBNu9nTIXzTCcZZwQkHgVQBn5z0HXpf2uC3SORSl9g3jl6sCl1XrYpNF0aGnmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rrUDWWlYcrLMeMqhbWU/wRrSQd5NjkKbm0oKPm81Wlw=;
	b=VmmMZLKEXcUhrLf+oXa7qraHbomkQj98+Vg+55ALuTJ9sUEfrnzjVQ2XjOE7A/sL3/Ps
	 jlaaGMRO0mY2n/xWthEGmM5gC8VYY3zUaMMan1Jue+jYNK3ig5cUeMT5P5+Cv2UBHVO5D
	 tq3m6sWYyCS9c+KLs3cqqihWp2oLTQsjlWqebaD6pEQ+pNzoRiMe2lWWf3mZMrnmifb40
	 DB14d9PJFy/FEPwJ0yhWQ683V9vVeybtVn02yJ29u/hevYhPqX4RAr3mxvJfmdwk2BXkB
	 dmnxj7PMBIQ5OTRcAqt4+BKs/a/vmDe/+jCKHxcfQ/HA0qKuzGQ6u0CbhIkBjz4ynhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxWbqZwX;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE61C606A31F
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 14:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE61C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxWbqZwX
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492690dd5daso677373f8f.1
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 06:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344865; x=1797949665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rrUDWWlYcrLMeMqhbWU/wRrSQd5NjkKbm0oKPm81Wlw=;
        b=zxWbqZwX7FO7jycDN+oWAarHOGvHOVWdpjFXwANlBPymkWcfDwORK8fWyI5YNU7w5V
         GKgxCsLaEV0E9FTfGzQH6e+dUiL6JcFSKTcg4TjPxMMW+fapuosn+l+ktt5EVCjoqgyt
         v3tGthKuQjkpa63+4u4rFEmFKf6XcL8CuhAlyt73KA+1ydvS/Ccsq6HV72IDKuZeRxp7
         Uah2qHE+1I5npTf6B4QuY3EQXBaEhyyPG047f0gaRYUene1uO60Y909c1EaM6pZSsT7k
         rqZ07a69C4XDDP3YcSTkXH+H0LwBpfSGpr4xQf7ckpBZ0nUu12raDtBkWAwlGtQp4wOH
         V47Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344865; x=1797949665;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrUDWWlYcrLMeMqhbWU/wRrSQd5NjkKbm0oKPm81Wlw=;
        b=2y94KrMSUsZJKC5xNGw+vcTMt5AnvAur5rGrhm1Gbh4RsP3B2jfAB+/hxRWq7WAZW6
         FbnVHYJeepmyc9yQjj7o8mTqcJB9us0qa10N/YwubL0kR4uCZ+MdbOKNAwj+AFdxlJz5
         NJgeN/Sr0tnc/42FAGlxNMZwMuSYLTge2IzHglojvx6IbTDDOECujPcxBGmxNK3CLU+l
         fXwFsuu2N56s7xdg+YbP9jKoaXPFrVA65e2KNHZ9Kdtmg9bEthKChQhXzEGRDQE3qFpu
         6ag/PUucyoa2pIolXJzL1pNN6VRAG4lklbeIKvtaewxlbvxurQdC37TjeedRdAzDNkvc
         RgyQ==
X-Forwarded-Encrypted: i=1; AL+hErEYvYDzQahdySFitCqP54u3CBhe37ygiw3HVO7XZS3aCeniukk+l41+RyzOLfbgqoRXKn66jQz0aixxLg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGUW8ZiPfOwuwbM8+rtVQjfbE3C/UCK1sR69SZZ5ODzgqEKZ+Jm
	rKo7H3i7mmWY3f0teN+IrYf5LUwj8sLsa+pOjB9cW7/Y7lGidTnE2E+S
X-Gm-Gg: AZFdTZfbwrcHjqJ1M78YSPJm5ZrYscSWFaapm4X6KC0zYJPpuHeEj/f+i5nMY3uNEyy
	rJFQirFiAj+6T3LxG1NQr7RF15PDK7ZVI2D09wd2pQpZLT9fiCKXr+ldELRHppc6zX7/NHv5/Jb
	y5tFKpkv+u9Ur320wiF7ks01PeZkgmqa3DQLvDIk00HYdiBNIYrZx0oCJtvwgT+2mb2NOqSRMlp
	JWBmalzJgpaYDZod7KBI13V39HHENnPiDr/1XzLs6dTSIu9HWVvTAkdwyHQvAYS8tRnTTMdxoxw
	7475kSmHbtdODoDb9KJ6sVADvCSlxewG0dcVQn+vXiIhWiJ2pLxSABQFxEME42QJ4dlgKyiUBUh
	VdfWz4QNG+oW6CbTCGyX7jYifkFg4yYens8z7kLbIMrdZA8oL8DAJ8/yYlxf828PCUKUHRUxh3u
	+lxu4ndNQ3F/2oLvdU/GrKaWut5p+X4squEeGsEAlTQu6trA+OEKoL6bW16tfmA2MH9cQlWlTIH
	EDrSmXiI/lF1RUgK/05LgOrSuy4Wr51BNTGdRY285EE1R/ckp9P3H5ut0P1c8dpAh94aAoV+mhz
	Emn87WiF58ln38rWtJIm5HZ2VmvufKi6hk1YZn1t1XUiC1Y=
X-Received: by 2002:a05:6000:230f:b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4e55532f2acmr17317376f8f.4.1797344864751;
        Tue, 15 Dec 2026 06:27:44 -0800 (PST)
Received: from [10.25.209.85] ([128.77.115.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc69e9sm3975259f8f.35.2026.12.15.06.27.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:27:44 -0800 (PST)
Message-ID: <9136d0fc-5863-457d-b440-0189e9a3ca5c@gmail.com>
Date: Tue, 15 Dec 2026 16:27:41 +0200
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
Subject: Re: [PATCH 2/2] ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Shengjiu Wang <shengjiu.wang@gmail.com>,
 Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>,
 Nicolin Chen <nicoleotsuka@gmail.com>, linux-sound@vger.kernel.org,
 devicetree@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
 <20261215105811.704-3-laurentiumihalcea111@gmail.com>
 <179734231025.5619.2118020483690926953.b4-review@b4>
Content-Language: en-US
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
In-Reply-To: <179734231025.5619.2118020483690926953.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/15/2026 3:45 PM, Mark Brown wrote:
>> As opposed to other NXP WM8962-based boards, the WM8962 codec on the
>> MR-NAVQ95 board has an external XTAL tied to the XTI/MCLK pin. As such,
>> the PLL ID should be that of the XTAL and not the MCLK.
> 
>> +static const struct fsl_asoc_card_pdata fsl_asoc_navq95_wm8962_pdata = {
>> +	.codec_dai_name      = "wm8962",
>> +	.dai_fmt             = DAI_FMT_BASE | SND_SOC_DAIFMT_CBP_CFP,
>> +	.codec_mclk_id       = WM8962_SYSCLK_MCLK,
>> +	.has_pll             = true,
>> +	.codec_fll_id        = WM8962_SYSCLK_FLL,
>> +	.codec_pll_id        = WM8962_FLL_OSC,
> 
> The sashiko reports suggest a probably accurate bug in WM8962_FLL_OSC
> over system suspend, that should be fixed in the wm8962 driver though.
> 

ACK - are you OK to have this fixed as a follow-up?

This seems to be an already existing issue with the codec driver.

I need to send some follow-ups for the GPIO patches you've picked
up yesterday anyways so I can try to fix this one too. Will need some
time to reproduce the issue.

