Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591952;
	b=YHwzoRyBdLI4VYKvX6wR2MeET3u0JjTHAaFbiX7GBIOc/FwWzuFI5b2laK7QctjLAYII
	 +EGui9ykYTCn++oBt1AwZGXsEcTsK037r2eooPv7rJNk/5puNC2nFb6Yjge/iw9LrXkgb
	 RYgtRX9PZGIC4XhDk2TdJRvHM7zh31AaMZ33llrqn4zz399rM8PEDnWR/+UW7i+Osqc1k
	 Pd7aLcOzFOP6epvIr1N5jq3dcG+7g5jlyrA3VzvG9dnj4hFiQJ3Wowcuxe8sRkML4VcnS
	 saPzPFt2XqphXPxUFZRe4yNXQvQ/Q0P6JRwlS5s0AvOxcbEmZwslL7UWWBWJCrzZHpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
	b=J/2z6Wdx6f0MYECRD1E9kVosPuj1yPFKBqdkLtkaH7Q11slqmxymFC/kYWSzpKcdu+Mo
	 B2bmxAccUUwDGOJMx1rL0tn2TSLY8Sh5HRA4NG/tArVFTTb0cH3vgDqZOS3aytF28SGPz
	 1lmNJuXOxEBC1fwNvxwrf9PC7M2EV65QVgrQqUs1HPU0onU/mNs1me4eBNiMF2DBaQnwI
	 mDXXvHaWgtcIMD8BuJFAIr0neg5pa5CpulOYo5b9bfuSuuLAjb0zn+NPcXfJf5SkWjfp9
	 nS5ozgGKLuDhpvjstYWkJD0rrpBL9YMoyu9HRAZqZu9PnrPKAE1SUvo94W1FV63mMTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8VO7jKi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD6E606A331
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 11:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BD6E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8VO7jKi
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f53bb01f69so10545355ad.0
        for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 03:05:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797591951; cv=none;
        d=google.com; s=arc-20260327;
        b=gupFxA4o/+Qms3TEYvtCQoBQyVloc4SYe+pG5K14eYDnJwloplusc7T1NhLkfizlLo
         AoPC2zaGhX8zdR32m84Ki0tC5/pNr90euHTuVjnquE7OAwhfnEfZAIBOIgHVMj29fMNX
         Gp+MyP6iS+sBmAlcTi+Cko7T5rczi3Y437qeWwXKZbabWjz1nblOUnWrtVJt3rVsAnSt
         4qNfoNpii/r7xqqG9wWAnfub2ZWI0yh5G8BgXSO2acLb/dz/bQ4M21eLbDwcO5P8AGX3
         XJfqLbQLeSFeQBuCThauTNkpnHiddDGMRuF5AUaRWyULUbBfavvoVvHPInGUpaqdxfeH
         G1nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        fh=4PJLUQk4ck7h86AlEoCsKy+cOOClSRB0CgqJWStusuQ=;
        b=SrbYlMconaC6Ad98xc4CPzY4/UCEQ0zeVpdX2G6InSPWH89+zIjHbOgiwAK+aHd2Ti
         x/OQd+FLArBo39H/XvcM+MTd6C4QmlSO92SR6nNEVKHeKcXBBzPOTHNdruj3qYWETU8n
         eK+UIkxC8hh9RoDhDs+GAE0TFwyh/rhX1USjRyMDCU2sLT70wp5jzSJyXg6uxN4u2kXR
         TC9WK1z0JvioO5zQfsb7s7tLzGtCWva4l3KE3psMKgDjsGarCI/zTd2+x9nsY2Ok5JT0
         D3RK50m8dlBgYD/ZwlGWh9zwJJucm3Es9p4BxYNWaUc7x1wf6EkXxs1NZLj/53IqmF5Y
         qNYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591951; x=1798196751; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        b=U8VO7jKiSvGMdndP5wmPbo4YXev9AdJFKkjFmsLThMa4fvDOGkARvCh0gtzKnpC9CB
         CV9wibZEVJlZIdn7WvoGvEvss48L6cMgyW69Qq997dsUosYInGSzl7Kjk/ZDnSP6LM4Z
         lhdnrVTgPW087shx7tBnxPlGzfK8yKL7GPD0Yb6g00TM2Mt9SQdIN1os1niPuBMwkD0e
         Ks6r1nhFSVshC0jg1j14gYFcUsU+odtNGfl+NxJERqNP1ia/eGVyztA0XIcx/dlEj/Uo
         2GEG+R063ivQl+7/N9+v+S+HHXM0T6i/TV447k7wcKHk1rMceyBXBEDK2VJu+6GvWlvD
         jOmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591951; x=1798196751;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        b=st1ZOeBUBe2hkrWzdg0m5LA1JmPNJA1DYH50bXXF0Aq7/QqqrnfysZglnDHedSTct6
         29PFVzukWIkCzMI5qVuBulZlzFHiEkETitd//zc2B4RcfpdiMWaXTHUtCmP5JSxX7s3P
         s6lg75aTtlfn5XhvP9kFgt2SmXrLYyDJucVmEhq/buBPob3PkRZuNwkg3AfTIg5oXfqt
         ucL2as3BgYOnag8GtxmYHvXjhMqBQ3wqtvBjbLuo2p29On5gF5KCVZm1FOwe/3Qjsz3I
         si+z0XVP2BCc9+QvZRRMBsqzgVI7Vmzvxi/DHHjnBCWv21A4Me74eDYxzPLtq1SL4hhC
         /j6A==
X-Forwarded-Encrypted: i=1; AL+hErF7pUNZFKFYZ+MBtop8tQEw6afEbjOaANjf4RNbiVJ2zOcn8zQk1jPYBAlD0/T9/5qE8VjsgFQSJve7Dw==@vger.kernel.org
X-Gm-Message-State: AB4q+uELyGDOZxOKA0PLSp5UXPEuIrb02QQzc8UP7BP47eVPOreZ+f5I
	gA8XwFM/hS3ESg0WFDenrevXn+YvOtU+DgpvtKuFLuoyBGIByakv2VFladhQOK1kIcqE9YeYusm
	XHmxiTOUxDhq7QipAOOadotZ6eypOwuIZpA==
X-Gm-Gg: AZFdTZePk8G6f6cCk+uTPNi/5+jizIXWQcZm+Poipqg88wQOhfkQmR3hYAi6KOxPbWL
	wFup4koaOsgo3k0SJXe0rPlEPDZckUMTClgPglDjtvTIl0nY6fz9Am1fHz70TIoWoKjsjn4Tm+6
	GAg0EBasLJ+RM0csSvs0CXkLvbDd+Xx6jPu7V2sc8ctZ9L0Duv6X3W9CmBrhKGXJG3j0JvQo2Wx
	IreeBbHOw61bW2G2N1MZmARkiTygk41jb7g8cl/38r8ASv6jwMHtovVjBg7/SzdJlnuOJsZwFjx
	c9gcTtPOH0S9772gaZ4lrIgph65odJs1lUi266R4Ap3wbKyqTEnOMwtR7rxhNhhOACuQ5tKGOGQ
	Y9SBdHpiz1OED2h7gYqmSH9JlS7GixCXs8u50uR2OMBOVFg233J8qk7a9sngIeXS1s4ZzGw8IFj
	J4AofsVa+r0EsY0MFIWxdpnUoFfnfIQn4STnm8G2ydc+5Y0RJmbe4JOC1zhGwyUlkYVckVKA==
X-Received: by 2002:a17:903:32c8:b0:2df:35f1:8771 with SMTP id
 d9443c01a7336-2f548ca3877mr48277615ad.54.1797591951296; Fri, 18 Dec 2026
 03:05:51 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com> <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com>
In-Reply-To: <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 18 Dec 2026 18:05:39 +0700
X-Gm-Features: Aa3M54o7XNjPBuHEhdoKJgNFPA3g5lLHpMvht0EfvdoMRlBdxLqDq0PM_Xwlwdw
Message-ID: <CAABR9nEAuzR=4fW8y_Z9PGHgq_JuEyFecj6B4YVT0dDLg9vCQg@mail.gmail.com>
Subject: Re: [PATCH v3 01/16] ASoC: mediatek: mt8192: Skip audio pin states a
 board doesn't define
To: venkat.yadlapati@yahoo.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"

> @@ -111,10 +111,14 @@ static int mt8192_afe_gpio_select(struct device *dev,
>                 return -EINVAL;
>         }
>
> +       /*
> +        * Boards that set the audio pins up once, with a default pinctrl
> +        * state, have no per-function states: nothing to switch then.
> +        */
>         if (!aud_gpios[type].gpio_prepare) {
> -               dev_warn(dev, "%s(), error, gpio type %d not prepared\n",
> -                        __func__, type);
> -               return -EIO;
> +               dev_dbg(dev, "%s(), gpio type %d not defined, skipped\n",
> +                       __func__, type);
> +               return 0;
>         }
>

Thanks for the fix, skipping undefined states makes sense to me.

One small question: gpio_prepare is also false when a pin state is
misspelled in the DT, since the lookup failure is only logged with
dev_dbg(). I wonder if returning 0 here could hide such a mistake?

Best regards,
Phuc
