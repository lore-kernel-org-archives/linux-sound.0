Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514640;
	b=Dfkp4ib6XlRf1UnZ9oY5fsGa5f2IEcMfo/tpRfFy2v9IJeZ8HSURwHe3eRJDyMTVHvm6
	 zoJRLJoEuizo4mLgoq6J4HzNoJFbhDLrsGj8dh4lnk2kXLDFRnbpaMGkYFx0M9hkF8Zug
	 cKjxAHtshRxcI8kzWQkT2uNUo/R/Zhg8F+CMcm0i4NF7f9j+O2O4zNbVwGqixTfZUwGAB
	 lqxDd97mxv0XGnRMQhKmbx+ZWN4NcvOdUus+tIwkHi2GS2I8bTTCpW177sthFPYBW3kW5
	 fZCHZO+hQU5Jbnfkp9XFCFXFoaTm2yRr2aGBw2LKNskUMboEhVtAQopBS+EKmGFKz+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=puLofQCM2v/b+FCw337rimhkUID24lD+LWZm7H0YGew=;
	b=Q+zLggDWEZQbQb/J0YtsouFJ7sf9wsLNfToxgX4Gfp+DRllYbQrXtVCGwiCuT9ELKoyu
	 cBocu60RBtRT8HX9Ml3kaIXA1F1eQVNxlnGSgIcQOguVXvtQ/cA7vSgUUa2fHi0dHv0Lh
	 N02u0SGGynlZq7xjFAJMjY6QaoVeNp5cVWxWdRLvkgA2RIx+cCVmtYlmr47Ud9g3rC7UZ
	 vc09BgcC6OALZZbJddEQfMO/IGbvD2WAM7i+1Vqwiw9vjBMQaktTluNXUpIW4X12g6xdA
	 RTPBfZMt8B63e0+riYMEbU6vg6CwQ/9eUIt7OwPA3AGVv1A/v5s0iDZ1DcvTIPdgEYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eRNyzdfr;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BB0606A323
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 13:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14BB0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eRNyzdfr
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a9be758734so455959f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 05:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797514637; x=1798119437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puLofQCM2v/b+FCw337rimhkUID24lD+LWZm7H0YGew=;
        b=eRNyzdfrmBscqqYjjUEihErkRckjSrq220Hq190XU4XCOs4e+nODJOuNkmjiOiefU6
         1g4XAUlKj2D4ee88WuFh0wo0t3R42t82X/nxdPy9nPk3IMkWVulXb8ADBzOLnWFo7JPm
         W7LqBcvJUccBNH21aiTfT7Pw03+9/Ouvs1LyPW9CroL8mb9+Si1Wdq8U42BWEJpI+9Id
         4ewK3bYore0P+be7QgbWhBk5LBjKiMqYPqKKbK0ynbkyagWQQ+PHiKe2breAL7JRDpL3
         ST7Kj/refRIsEFSUXRCE/h3oIoAroVQXyGKzWb/ixm1TzScnEWTzPHmbA07QSLbAtO6v
         97Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514637; x=1798119437;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=puLofQCM2v/b+FCw337rimhkUID24lD+LWZm7H0YGew=;
        b=0C2a0q2CQ+WBUuB/zsDtaXj3QeHWJufsy3OAcV6jXvzDbQvo86IN343rykTzyUUQsf
         quApbHJ7r+55NP6gXwYcqmKq+MdwYBCHVBqRd/yN5SFO5Mg4boiDe9V5xyNKWul5jP9V
         TErn3+toBVnEkv6YGc37T5hDOzxfhUQxA+WCOOOWk0kc8gr9FG/oc7hcQBOEstqLGqfe
         4VJP/snYBbGnTgffiFxaK3/YAyLMJ/J0X/5IZQIUvoKXwea+WSiVIqEFVHJEDGK/H6SK
         FW3JG3mKvBOrD6811Pe3pe4UrCSU2AbkEcPj+q3J6XES6iQR4nlX4ccX6ObMfXLuNTh7
         dqhA==
X-Gm-Message-State: AB4q+uGXi+KeXIwpwJgmDP2EBUKfkyJ0bFoFKscEL3GUvTsMryIRPmCC
	3ihThMJYOO3KS8m5DZIXGQqDh86Jr3jJInjLN9Ya9/6ZFlj1XLaPgoaBDXhlkaD5AyY=
X-Gm-Gg: AZFdTZcjN4zHcFjk+gzxODsF8OY6pAWOOWn2YOYU+PEMhRa1ZlNE75UQDDvHF/zB39d
	KY+Hu5lG2G6VtISDgbhhyY6u0TZ17AhwLV0CijUV20GZdTwVst13PQD/6nfO0YsErE8FEuxGeBB
	dncVddJ2e3VTwk5Y/9eDRFKmlhkicvxYWa9DvYqRIiifC4M3owjtDcdC+gCT3WXBpVrAq1kyIs+
	AtWyP4CJFaeBiifUAtJQzzz22k3tl8ZxHPkKJM/gCPiVUJNGyt64dhV1OOxm1BlrfKeZozPVh1W
	pAOeOmyYagBYncEEq/JMwX9/g5Y9R/PtKL6bJJKQTXfBq9omQMc10m1SXMx2+JT74LJbqvHYzfa
	mkaKWNIjmZw3MH9+VZBrOIAiX8zQTyUB3oGTiWgCCIbJTEmmGE7IhsuiDExvyYnjYMa+5AUZQPD
	89638YWuH0nWFLzo26uh83Cd9r8K18/MbamsCPlYD0fspw7pYEGmlIBN+WZY0ok2WY0vGtjrfCi
	FXP5wlivHS8Cozwxfhokl8IYTFzWlwjP6ZdZu4XzN1LrbUQD+uuj8i3fnLS2v+WgwSogK9A8b2j
	svyOXgDv30YBLOOs2A6OoSt22A/YE8sJhHK1f61G8qVZ/ytcBjfa
X-Received: by 2002:a5d:6f0d:0:b0:4ec:4dad:e43a with SMTP id ffacd0b85a97d-4ec4dade5ebmr2820883f8f.49.1797514636523;
        Thu, 17 Dec 2026 05:37:16 -0800 (PST)
Received: from [192.168.3.100] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm13584455f8f.7.2026.12.17.05.37.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:37:16 -0800 (PST)
Message-ID: <29601a3a-487c-4239-bc2b-9cc707a7c9ab@baylibre.com>
Date: Thu, 17 Dec 2026 14:37:15 +0100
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
Subject: Re: [PATCH] ASoC: meson: audin-fifo: use regmap on trigger to prevent
 sleeping
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
References: <20261217-audin-use-regmap-v1-1-42ea7493f57a@baylibre.com>
 <sashiko-outbox-274941@kernel.org>
Content-Language: en-US
From: Valerio Setti <vsetti@baylibre.com>
In-Reply-To: <sashiko-outbox-274941@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 10:55 AM, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does snd_soc_component_update_bits() actually acquire component->io_mutex
> here?
> 
> In sound/soc/soc-component.c, snd_soc_component_update_bits() only takes
> io_mutex in the non-regmap fallback snd_soc_component_update_bits_legacy():
> 
> sound/soc/soc-component.c:snd_soc_component_update_bits() {
>      ...
> 	if (component->regmap)
> 		ret = regmap_update_bits_check(component->regmap, reg, mask,
> 					       val, &change);
> 	else
> 		ret = snd_soc_component_update_bits_legacy(component, reg,
> 							   mask, val, &change);
>      ...
> }
> 
> Since audin_probe() always initializes an MMIO regmap via
> devm_regmap_init_mmio() and audin_component has no .read or .write
> callbacks, snd_soc_component_register() always populates component->regmap
> (which uses a spinlock via fast_io).

That's a valid point indeed. However, as far as I can tell, there is 
currently an asymmetry in how 'snd_soc_component_' functions manage the 
'io_mutex': 'read()'/'write()' take the 'io_mutex' also when calling 
regmap APIs, whereas 'update_bits()' only take the mutex on the legacy 
path.
There are likely good reasons for this that I ignore, but since we don't 
know if in the future 'update_bits()' will be aligned to 
'read()'/'write()' or viceversa, isn't it safer to keep the proposed fix 
anyway?

> 
> Commit c8874647313b ("ASoC: meson: add AUDIN driver") therefore does not
> sleep in atomic context in audin_fifo_dai_trigger(), so both the new inline
> comment and the Fixes: tag are inaccurate and could trigger an unnecessary
> stable backport.
As far as I can tell this shouldn't cause unnecessary backports because 
the AUDIN driver has never reached an official release. So far it's only 
in the 'for-7.5' branch.

> 
> The only behavioral change here is propagating regmap_update_bits() errors
> via snd_soc_ret(), which is not mentioned in the commit message.  If
> switching to regmap_update_bits() is still wanted for explicitness or error
> checking, the commit message and comment should reflect that and the Fixes:
> tag should be dropped.
> 

-- 
Valerio

