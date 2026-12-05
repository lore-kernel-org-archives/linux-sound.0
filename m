Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796462236;
	b=V041iuR+oPVyvC9xmUHTiLUrpTRWou1SDXcLBoIZiOnIbZh9WeqVhVKXnc/zFHE43o0n
	 V7cXOjSwuS2bLLBz37PsALAiT1ab9LRXmmQJtDNJ0us9XaLadPNqth29uVjZOGOZAZ8vt
	 BEvphnF0YPf5h0VsGJrg0/RobmAEU8IFy1Y0acROMKvrKYt7r8gl7PxiguxzV+ypxFnNg
	 qGxNEgChdZ97XGw+rBM1fDrku9DqtWJFbumO10m7O8SrAzxrFS7rh79aBrhkt1DG2RnHf
	 HIud6gdXrzZD20b9a5zPc4tyurfEW1hRdIW2ljbvrdooiAKRBuSXectiJoZ0LVV/aMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=WT9rTrIp7A5FegvYILv7u6I6NFPV7lNxB2qeUBu2DOg=;
	b=O//bkttIUVTiqhC1NnpUPfPrHsEXv1CJlF9FOw8K7vSZn7bdd+UuFj4DvP2bjBHQ50RA
	 HackUguM9RYopAXOVLYx8oZRDlt5wr0K9LWutlZUVLSfHrVr/OXzFm6lwn5ssVEYlYAbv
	 HzCaZuyYmSPaBhD07FXy5JuBqhnU+Q324PjoNzyX1H7xJvAY87GCgV/+JYEHGycTvjMUz
	 21VfCHAomcWvVAdDLPzjJkz9cnS/aXwnvGAbZGYdYzjvd0A43JnBuvtDL92y9zpUmuSxk
	 CNGRj9ick4bOHdMjTgk7eMaN+dxROKUevhd2R/NlQLscmNO+oUzw/tmn4N2sGuVPyYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rF2SxJte;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF737606A330
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 09:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF737606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rF2SxJte
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so906349b3a.3
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 01:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796462235; cv=none;
        d=google.com; s=arc-20260327;
        b=DvC17zZkkkCryjaI8eVrghIEiMPBqj6P5mfkAsgkuhvvFJBLVBwSFCEVI1HXEXOhLT
         fTG9xn3XTM9cC1x6MkQ2mcjKpm4CWBBYW7r0YhjL2MBdYACuRMQx5DmAxzuwkc8cN70I
         2W2RI/2gMlNvmWFNzuOqXoRHdzolIyZ5DUxgx7e5hfs0cH59FYgjJRp3nfhHCUxAYapC
         gRXC8aNx8tLO1SnhWjD5RqGLL6EcC9CctGPAcfEFLZnJW/rniz+cNm0fuVyIGloNFhxg
         /NeFv4eodCS29FWthAUR/7kMu07ZsezD7Vsii1XCBLZ3XVBP25cvxgmi85XdAI9iIykA
         bXiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WT9rTrIp7A5FegvYILv7u6I6NFPV7lNxB2qeUBu2DOg=;
        fh=I7wcC7vG4OGVXLQzk39/FiiLmTKvpXkWTBgYrLI8Hl8=;
        b=kjb0jPGzEKyhHJF4doD34qHbN8TaXdmBgcrHOd08V7G3Xj+MqiT2c/UmFZWtZk85jp
         EQDfo4XqAlJcEU83KtHWtih/JBEkWHP5md0fAmYoOh3aBLmdpPqYh0UncxuzCviObPzr
         kcGM8IaBsyz1d92vVS3LhwD9OSTESYmSZNNEVTED8lYxPMT0/gfuN3PDuiAJnEtfWYh7
         RZTSJLgPZaRYPpr2SrDFcOKpfDwOgVKTiPA7hTd9YN/7qOol+Ba/HrzbF8wIk8hsKv1z
         hCL0m6RU4IBQIp8rnec99Ukkekecqp94BLLHv0sS1Ml5MszdmsTnhTV78sYlztPHpTyE
         8V3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462235; x=1797067035; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WT9rTrIp7A5FegvYILv7u6I6NFPV7lNxB2qeUBu2DOg=;
        b=rF2SxJte3jyyh8VpKmZYmjtOzTEO1W8VX11hKBjWPHbYl23OSBUEqP04BPbezAzcQY
         or1MoKpieolS80PS2aTm3qqclKU0+oeVHuh507qUU5IKKEWLmmGM2djiX2Dheq2r5cno
         l7k8cnH+axMQtQbt4jFp7lwaxmxuQJ2TIJhQTdmFYjxYgcWLNTpNBXH+a68VvVBpVOQl
         ofk709BYYbfWvufsX8aw2gKavOokZ5g5XSLT0MTocu0+9VNvjhxSVAibVR9NcKG6N+K+
         i9of+ivUJ5xh3ZhyDvUR89YXIP4Bs/aNGKfjPn+fUhUep8KQ5pD8cRUNbscwUcJv2UOo
         ltqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462235; x=1797067035;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WT9rTrIp7A5FegvYILv7u6I6NFPV7lNxB2qeUBu2DOg=;
        b=X7qrbZsam63COXequqUKL2vHeOXBrT+JkOgiFzVUltb7Rgg/he9pW8AG54I0KRAD49
         klJH59tDlZ3RDvVccMb6RCGz7HUakG0UToj5XscgcJuBMWKDaYn/xt7uXSRdt/djn4Yz
         3DKLfM90rE1Rr76rHxHs+CAhd2lCjyMYSS4hAzr3VDbTxAtcMxkg4TT8EW7zle6ZT5Y+
         xkzBtAZQVC1TAHLQ6z5r+4Os+pnus7CPxPX4ZOYhBTSbHMHZEf4QcbK2SmxfoVXyRkyS
         o+qowLjtZK9GdTCNgkTN5sEzh4rBviEshFG2kAC5Xs7dNzir81OZT1I0c59ky/DerTT3
         wW2Q==
X-Forwarded-Encrypted: i=1; AL+hErFEhGR3ts0VRe6wPtBLDr1cM4ZZQa7WrNXYZ0ZMv9mltkrsjx3c4AhnzuLulH3Z523qkn3gpupr0JZtGw==@vger.kernel.org
X-Gm-Message-State: APuU4Z87JIZWSBVvjd6hiOAufxhRSrUrEJTBwpuTlpy0ZM3aaH/N2ENu
	95q/ID38PebVwuBRRxeq2iG9sT/PtlW726fJ6M6XRDr3WP5FfLgiDqyZxLUa46x13ToI2i9VNFJ
	+urVwgbMG/g+NUQKtNY+HgH6q4r+f9O3O9BJa
X-Gm-Gg: AZFdTZf9aN57rsEGIXdm+sgGUHhmz5RaKXw4+AnmDULfhnn/OpT//Xvg/o2xf1/MZho
	Ym29SlEkJjnYu2y4cJX3z+fRkHaQoay/PX7oy581AeO1KdGcfmx2UhFkd6+IlrcmjAFaxPN3FiF
	9dN0QqkstBsqh/kLdsadhtdjZvRDyVNtBiAQK2Gb3Aw7sQT+eg4EofqfHJRgp5VpmnnOaM/7FA4
	RB+ePw44KY+Auw1iCa0lFI3w3ahabvupV6vR3A1ZklXnsBOr63ckpm849YGAfzKJbkCdz4YEIlM
	Y3mKZrq94IXc962rxjFCJTBqVpVr27Gj5Pij4AOcNErEZq8ONehXSatYfRNAxBfy4U2QkZAY1Iq
	9k7N1oBAg17JVM4Mc0eAPkLnLrgHaCzc46weHERcrPZB2nRUE5ACQc7BSwLuL1aUjfuGxmB2WRp
	RztqEuBowYD1pKaNvryxkgTEgbp6sSysAqVC7BOTC2Q4/2HiGzkJI=
X-Received: by 2002:a05:6a00:2392:b0:89f:c441:580a with SMTP id
 d2e1a72fcca58-8de2e3dfaa4mr3564141b3a.36.1796462235195; Sat, 05 Dec 2026
 01:17:15 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204112220.63695-1-phucduc.bui@gmail.com> <20261204112220.63695-2-phucduc.bui@gmail.com>
 <axKwzFUq_OFmx7L8@orome>
In-Reply-To: <axKwzFUq_OFmx7L8@orome>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Sat, 5 Dec 2026 16:17:04 +0700
X-Gm-Features: Aa3M54qCO2oZSHK9riKGCW3OmMt7_RXw9SoCkUcZ5S0yGDHyOIJCKO8gANNqbTA
Message-ID: <CAABR9nE+OwRaRgq7-jyR4ecfFR+1z35OQfm0yfBQb3X4u2-Y9w@mail.gmail.com>
Subject: Re: [PATCH 01/11] ASoC: tegra: asrc: Use devm_pm_runtime_enable()
To: Thierry Reding <thierry.reding@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Sheetal <sheetal@nvidia.com>, Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
	Takashi Sakamoto <o-takashi@sakamocchi.jp>, Kees Cook <kees+treewide@kernel.org>, 
	u.kleine-koenig@baylibre.com, Danilo Krummrich <dakr@kernel.org>, 
	Rosen Penev <rosenp@gmail.com>, Piyush Patle <piyushpatle228@gmail.com>, 
	Chen Ni <nichen@iscas.ac.cn>, HyeongJun An <sammiee5311@gmail.com>, 
	Anupama Kunkulagunta <akunkulagunt@nvidia.com>, Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-tegra@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Thierry,

Thank you for your review.

>
> Is there a specific reason why devm_pm_runtime_enable() was moved before
> the devm_snd_soc_register_component(). It doesn't sound like it makes
> much of a difference, and it may actually be better this way because it
> avoids registering the component and having to unregister it if
> devm_pm_runtime_enable() failed, but it'd be better to document that
> change.
>

Yes, it was intentional, sorry for not documenting it.
The ordering varies between drivers, but enabling runtime PM before
registering the component is the pattern I've seen most commonly, and as
you pointed out, it also avoids registering the component only to
unregister it again if devm_pm_runtime_enable() fails.

> Other than that, this series honestly could've been a single patch. None
> of the above are really worth a new revision, though.
>

Noted on the single patch, thanks!

Best regards,
Phuc
