Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797397730;
	b=lUS4e3nWxms9uiAIm1sS8iPIbXe77A/mKNQC0tMS6NWBR5+wR0qTVFf8X97ndh7vR9p9
	 viMT9/G0wEzEz4KDY+vn+ay8CIKQfOfqLfRgZaWzIErTA1ZRBWQ2ZJsSJJns4ywYYZiBO
	 dobay+go/F5Oh9dK7uMkffOPS5/wb97cdFb9ZQiXjBpVnjh8pR6qwnce8XSPjEdvhJutC
	 nT63KlhS19V/PwKK4Sv80kWYWklEYL/6/UvBr7H+GuKDC34rObAbor2UDvnl2HXqniNjo
	 7SAHuIQ6n6TWwTYHrOG5xZg7wp4Nu3YM7NEgTuOiRmjGPI3lUHR7MGxBo40hEQMpdug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HZ2n8ha5d1F0VUxK29h4IREGy62uR4MfqhuSccD8T8Y=;
	b=q0tEMnMdJjofurmEMg2m/ZvdPzAHWVAnzSrZ2/DI6ff3CrsclQVvuVxD6AKpv1kOotDA
	 68Qf+9tMCKMlbdKiTzLN2GW+NQJ4+nUCj5OY8Crt7WLOB337o/o/GCFwUk/Rzq/dXJaHs
	 q0lI1iC0L7fh3DV5aQ8rogPv9jBRLNkNflKzcAlUm+aXJ01Vf0/mPv/WYCDPTgjI+3aHj
	 b2Lx89ItHLRu/LGq/PbOwNk4Yy5l+B0XO5cuowfpmo2g4l4hKQ8/F20UsbnjSF4yCU3IR
	 190Lmzo9hBzs+KffxDbnkTOAnhKw46ufcmjhqmGXp/1PqeYwQuYbDEQkC2559Wkf+ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EIa71hz/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F43606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 05:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F43606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIa71hz/
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0464dd6b6so7664355ad.1
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 21:08:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797397729; cv=none;
        d=google.com; s=arc-20260327;
        b=qYOh+jm0JKn6WLGHbpZiJzf3bOMGC+jBOpJ/hJTjbV80wAo1DLnavWa6oH2UMlrgQm
         Vu3MP9A5r8HkI7U4VOUPAjWdoeTwprKjyLP8m9zsSoAELHCgH7q6x3nG4SBeQOwaps5t
         Z3AyT381w0e1btjtve4TXY5GiqGFhGUD5qU2wk0vzG5YTqGmwyIend0d/EH9Nf0BbHbh
         MOfhevmtYZGqIK8SK8Lgy/infzcMJrQPQiQCJxCrU76tFNiEL4PvNU5pA69xYKpfDXMj
         myUMeTEliE11MFpzmX2C1bB8ULGEn7zm78a/cCWF5lD1/XVu6OUizr/6nCNOwQfth08h
         /hjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HZ2n8ha5d1F0VUxK29h4IREGy62uR4MfqhuSccD8T8Y=;
        fh=3kw1EKhxRBM3G4vEDG+nY4aZZIzSdW8G2WSjEHx4Rb8=;
        b=OZPd9lXieihxh73kI6qEhLuWyINCFaiH5XP8Xd6KgXkJkF28G56pCxSyP48lGa4JTf
         KNoZ6QW9X6qflvUrKBzIA46wiA7kh8zCSptwLREc8hkZ9AFBDrCADG51+lor7H5I/qpD
         O3U3h3tqe5taZ/y9M5EG+uAUyGrEh9KB+/H7WbWJ1XNVnTp/0+3F90gSZvrkRJLdS2O4
         q9z0rkS/ZUzdKgnP72BztytrBBxrlPyudhEGh2pUg+PF+b7KRwNSlkO31mC+XtF9FWca
         QpX16UhumEFYX5ybEDZrqvNZ5w0ifiY8jQn1d/SlYcFsHw6MKFaFD+oMXuppVLVmIO68
         565Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397729; x=1798002529; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HZ2n8ha5d1F0VUxK29h4IREGy62uR4MfqhuSccD8T8Y=;
        b=EIa71hz/rXsLO/uXvkX3Uo+GO2elfwG17sX8ecTxyTUKzP6HLEzUEhVCa6tJmQpVHU
         R9jekk9h1E6QSDOL9f4ANtX/lDrwv57e/+3gVvUdSeWZcP9ykS96gDpgYCAMrQ2Yj+g9
         E/KcC5kXzSzZKE5pEdo2PYG5cTsgx1/vUDSc65J563rjrFQGaC0Uakul+toJXVAIe6A6
         EmVIxgTSuLiT8qkIzIUUNiBpoWwpll3+AJMH/JIXjuhHmRfx/YqFYWKCfjRH5z20QpJd
         T5++DsenizRBT5M7wQcH4c016J81v6u70u0IQZodqvkkj6bna2kSVz2U22vvZHgWUp4Q
         /Nkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397729; x=1798002529;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HZ2n8ha5d1F0VUxK29h4IREGy62uR4MfqhuSccD8T8Y=;
        b=t64ImW0gyn1DoWNBfBTibAEH16rtccTsCI2wlQFdY8MV22P5GMRlOAcRwrTkdiKhSw
         cRnrlkSgDB3yL9fbcobMZxWI4qYEjtNiwv8PDurH5EzOPSkX8rtHfer8tLb/Jxn/PYtD
         TQeU5dxWr0i+HzFV6JDYqvuCipmjkRgh9nEhkvlQcEQuRUCoC863cJT3tYBes2XDGoup
         rw9dBGVazEvZLv/2WklekWc9UqpxAHqhC3b7ks94fbT/RXh8opoZFKAb7JaNRGA74gVG
         VEd0Wkrtj6sWy2+U9Cbxu4RNob1/dw/av6Llb/a5n8pwwTTB1muQO6DVPYfTNfpvNI0c
         fI8Q==
X-Forwarded-Encrypted: i=1; AL+hErEeSP/2X7yIZW5NPHK/g0LnCNCnJJ8aFZYoJSWjERBiySRKt6qcsmoSKTMl/WN3Vlm2f8zDrPgV2ONsdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGG0cIEB6uqzKWISPJLK+f83rYwl4tPY0mNZa4sY3o+dRD9pQP/
	N/nDCBEOCCYnDunHegsCE8RiPXlsIDjbgXnuD7+mTt3BdREdgY7wy6VgCm2bwTts9cr9Usr0BzY
	0KlbD1zLgomhhiFI9dqOH+a6CYdwMXFk=
X-Gm-Gg: AZFdTZclofh7Fyv0Ja53c9ZVf6bdeGhh4gtZqQWavyaxJ24754b/huk0obXi9FaAEex
	laDDIFvnHO4dIVvPOCLZ8zf9aUuFZvAQ7i8lYijtr/W/qVoU9sjwnmMKkn2i5/dKOZp1UrNiUyh
	Fp/b//QKK5OI/bEJzoZnSnvm4wJiKiCJY0/SyxkSmioVxqFlT/4WOHldiMZ4YYPhdHizxndQE8Z
	uLN2yo3uoIrO1XOaGCn5LzmJO5fNDppjj9+9K9xvb4Sva9/h8jiahiK5V0OoWIaXr1pWiiza6Cs
	taLpvmphQWC13wtEVrJP7oZCZhDm/JoCoXR438bvpYuXsKzY7Ly6hpLwusQ9g9OdwC+TOq/eIPH
	f17wbyBtEuttIT2pm71ZOsmr9gugpnaW/xKCHiJ1wYxpL2Hve7DRbq6ixvxKaZG6nVbGBVjLlY+
	UGBWNC68ENdyqENn3XaH+wzFOXwQUW5EJvOb0UyS6xlEeuc1Xr/AXEC0piP41hzmHWrBpYseU=
X-Received: by 2002:a17:902:e944:b0:2ef:d9b8:463 with SMTP id
 d9443c01a7336-2f5212cc007mr10524525ad.35.1797397729060; Tue, 15 Dec 2026
 21:08:49 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211114602.787526-1-phucduc.bui@gmail.com>
 <20261211114602.787526-6-phucduc.bui@gmail.com> <179733766259.5619.9751930454492429859.b4-review@b4>
In-Reply-To: <179733766259.5619.9751930454492429859.b4-review@b4>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 16 Dec 2026 12:08:37 +0700
X-Gm-Features: Aa3M54pQAhRWPB0r3ANzBBti-9ULSnpFqF8auFg-UcQOt8MiDC5tVVaQbJyFFBI
Message-ID: <CAABR9nFcS3RhnKdZMSGJXk14j4MyiG-oBNwTk9ONDiBhBCwPbA@mail.gmail.com>
Subject: Re: [PATCH v4 5/5] ASoC: fsl_micfil: Hold a runtime PM reference in
 IRQ handlers
To: Mark Brown <broonie@kernel.org>
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Shengjiu Wang <shengjiu.wang@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
	Nicolin Chen <nicoleotsuka@gmail.com>, Viorel Suman <viorel.suman@nxp.com>, 
	Chancel Liu <chancel.liu@nxp.com>, linux-sound@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"

Hi Mark,

Thank you for your review.

> > +
> > +     pm_ret = pm_runtime_get_if_active(&pdev->dev);
>
> You need to sync with the interrupts in system suspend - it calls
> pm_runtime_force_suspend() and marks the regmap as cache only.  If you
> force suspend then sync before marking the regmap as cache only that
> should do the trick I think.
>

Before sending v5, there is something I should have checked
earlier: the MICFIL interrupts don't seem to be actually shared. On all
supported SoCs (i.MX8MM/8MN/8MP/91/93/943/94/95/952), each of the four MICFIL
lines is only used by the MICFIL node in the DT; the driver just
requests them with IRQF_SHARED. I don't have an i.MX board, so I
couldn't confirm this with /proc/interrupts.

I found the same with the Rockchip SAI driver, where I confirmed it on
hardware and dropped the equivalent patch :

https://lore.kernel.org/all/CAABR9nHzttXqmpZ==-Fe1DqehQs350ms1=fgYRmzgC1hjWkZNg@mail.gmail.com/

Would you prefer that I drop this patch, or keep it as a safeguard and
add synchronize_irq() in fsl_micfil_runtime_suspend() before
regcache_cache_only() for v5?

The other patches in the series don't depend on this one, so they can
go in either way.

Best regards,
Phuc
