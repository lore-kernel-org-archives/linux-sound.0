Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798436926;
	b=Fd3KH7HYcWAX2nHREBD9jYcBTskpKsGVuEmzyIX5/Lmru/nvLkMmLNAaQPbR81wZoOhP
	 Wmxjvv3v0gu+LIbCzMI7mPMAAvl3pcozw6u2xbUi7HNcuX95rX6uFxi3J1DIKdNg8O+f7
	 1nz0XVuGajHYdgKaJqHrrOyLtrLKcPfnR3OSwef1OQVPd0ayG+PxzdcDEDl8pgFr33xzr
	 sAVjl9pzVTP/Rrmc8W78fMad/TkwuWJE+wpCSCJ8IiEck8Q6C/T2W/bmjv4EU5Sg480Ld
	 CgGAffKv5VIkqazk1rlDkp7c/4BmInruKfPeuhI9ms5+WMOHA9EK8PK9488GqOieO4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qnaYJ2/WVzd8uE9V7pkaiB4PZrgFM++x5SGkOiWx0+8=;
	b=uxFe8C5ABL5e3dASXugIYMI4Lm2TipAckWg2aspmM2unT9KfTCB0hnHp4Vk09JAAkqK1
	 imciY0wKFDRoDyksCbzz1nXg/LiK7naj6GUXy+ORkJiLD8SP41dMGtkcSMYGWPc1TSR7G
	 d/Geq3rXc2wMn20NUMSwj+tmd19E8jJ2lvUybfPsWzrWCIO4IknSSOBONGuTYQN2Y/Ht7
	 46+CRrosPrC77ynW4s1jL+4GB+h5N89+pDlGnFfDn3IvdDnC1hJxpzE1MRNoVomgze62E
	 TK0FQqwPpWa1ot62gS2xAmOyKf14Lsh9Pz9kwdWEid0FNMTCiS53F7sw6DlsySfKdtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KrtPiSe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968D1606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 05:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 968D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KrtPiSe
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc751eddf25so3536137a12.3
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 21:48:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798436925; cv=none;
        d=google.com; s=arc-20260327;
        b=OkHGXlmqUWJbwF/NWU2kBcEicthHTFUxJFw9FdszzQeNai8uKGIgjrNNGVr3LeTzP9
         diO6DT4q9irXwytH170cdvZAatsD8DyzMK3EpwtqZZx8JcKv9kscR5RuHbuVlmJ9ipjE
         1rqARsbZ1T1pP0yonTSnnzrPhp8cuUZ5qccsPtwJ56Ynh8ngs4gOW+xoJdhjQN/mboK1
         dvza2V5UvIlyWNPNgKUk7m8blEA1qUcSTXXBbgh0lheBZzq9dXHLCJ2b5HFqz7xcIhPJ
         AOFEpecKta9HktqwpfuP8Ueadll9MSSdlBsPDqWc/rVkhmN6WqJ5xuEENxHAIq7G4pgo
         dYLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qnaYJ2/WVzd8uE9V7pkaiB4PZrgFM++x5SGkOiWx0+8=;
        fh=PWBlXSkK7RAKsmZKWHblp2hNpSlZBLXcvTteoFt/mjE=;
        b=sxmzszy1qFlI4C18yfO4OVJpJFpHlEsFoE0kby/4Mn/J41xi7VIYeO2yzXtbFvO31n
         yPI6uPO34f2xnpcFeuoEQR8eld/3vWIkbE1QgUF/vhZDKbAU58IiCoiXK3CsBQ5I5Nk2
         TUPxMea96q0U0pDZDBvnySIQFQBH4MdBV56tKbqgHWqKp3FFa2krgB3Qwt2wsbXz6LNT
         XxjW2jbCaZTfZ6maXv2vvK4b0bqOnXemx9lME16D/zSapyg6rCqJ0yatIWIcZHL/u+QW
         4OdQOul4rqIR69hQUYh0OR8IYNE+w3rNy5LSGwpI54fgPLWOFz3yvTc4Nx5aomqEXP59
         3/fA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798436925; x=1799041725; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnaYJ2/WVzd8uE9V7pkaiB4PZrgFM++x5SGkOiWx0+8=;
        b=0KrtPiSeKwJH5934vbgFJU682gjairyTsMtP8oCRsdooskyqemyyAauAI3M/MnYxg7
         tATpRN7O2moEpsSofSCu5cM9cF8YwBbYcvK+R9TSNwS9rIyidE0Kv/X7WPLsS/5mjXPb
         8fUeu0P2BxCEajUzNsZSG8mdOAD4IK2Y1w9OMs/Jxnd9QxGN+SfuKuSsqG63M1nWWG+G
         RAA2r/FhvW8RmFQQlGDSt9rJNX/P78BpWa84RSIWVZvLd5Yy73N6wFj15NqVgyrqVWNd
         HK6H/o/Qc4AF/bqIQgLyxJdz1RO6xBgg5iwuzRajwsc+Le/a0XMCUvj+AEMJn0z2OB1s
         uWRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436925; x=1799041725;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qnaYJ2/WVzd8uE9V7pkaiB4PZrgFM++x5SGkOiWx0+8=;
        b=CV/8RZQio7TuPxMtX4YQOf1Wox6FiOKcI1ykzr4KVd5xW40dtt5RPcEUwq70vThXDp
         5x1SC2V5NzWYsR4PX1uINxunyj6lKBcjr9z3gEB0UC1BHLD1BbY48Taml/w3tHkeoX3l
         ezGY/4Rl8gVNpl0WyeuFUSStNQ99w2qWa9BRx+LQvP8nkjE/b8tjrr16Dos7Fm8ugm7i
         1MH3q9eb52ZCSgglmDXHrpskGrRUBUFQvuh+nyyfIW04X/wWXx++KXbLiGh20pWoKZIh
         V9GMmmb1f72oadiLcRNiiMnWJIoDc0a4LRBfSKtXc18Yo2XYqgucLkRYHJBkV54MBPKq
         Y+2Q==
X-Forwarded-Encrypted: i=1; AL+hErHvLDMpOo5KayPTToOCczjYdJ1+fP4wgrNm6tTFhSfuc79bIpWPJFVGyKooY66IfHahICEnd+JBCGUnPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGn9p9oUvwh1pX/lAi65ECDw94hoeLHNdyJoIrZ5+JMdw79aMvu
	tw9oGWJ5KM3TjrMYNVT0giOvskuDx6lo6+NTAiI6cOIxwrf6bNbsS2QbloDqLkwtAdmJ0xqxjCU
	D1nrcgkrlL8tFJ/s1TaOs6oXUoLn/EBQ=
X-Gm-Gg: AZFdTZcWxMaXEXL/IGtCmYYGGQhgdQOebmioYNC9kILje35zl7q3YT74dZ1fYmCaOb1
	CdAohULvl1y9l+aNf2FABf/q6KTC+hDTOHIpLZwLDbnyXzeXeOoNBqtNwEdpsHdBYGiTxUFOyvy
	uJ/F/KV96tPD3gw/Puxg+MkatfKOFb3FCib1DgQo/B2howxG9Bitw4Q2gDzkmCvnDT27ld+JTb6
	IxgYoDE3uUSPbfjUKjecfXSCWWhsLsysDGPR2SrD0xLoFC0Bu0YKKDRGeMPquIkTmanm63jwtie
	gf6buVfknYsoN/iwg1lxAtOYhQfq9MEukj+iZ7jYVsvGwdTds9JQl9cZi9fJq3g3qUCIfjGBuIo
	tZiGr9cJr6v3fZugXZePHW+ru3Er9R+yA5ja9qZpIecSeSJI7wYhoSlAjGlMO1qkVkC2z2dfB6Z
	hIv4BK7DyDkl2hlA3vUKSzYzi2gzknk3lj4U2pqWkL6jNfTPKLHgWwrFJ21NCi29RtLtOopQ==
X-Received: by 2002:a05:6a21:8b07:b0:414:98ed:1100 with SMTP id
 adf61e73a8af0-430e02b1723mr17648466637.57.1798436924817; Sun, 27 Dec 2026
 21:48:44 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223125105.4862-1-phucduc.bui@gmail.com> <20261223125105.4862-4-phucduc.bui@gmail.com>
 <ugA7Qp3ZSuC6Bf6l732XkA@sntech.de>
In-Reply-To: <ugA7Qp3ZSuC6Bf6l732XkA@sntech.de>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Mon, 28 Dec 2026 12:48:32 +0700
X-Gm-Features: Aa3M54o6-fHuoNrsVXbCukiuFeNl3R2damnSxpaYbVwUXflbbu3Zh4zCBLrjR-Q
Message-ID: <CAABR9nF902E8e=8JhiAHPNKW94P5TG0ZH2_NnXEULpPFUXj0qw@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM
 control hclk
To: Heiko Stuebner <heiko@sntech.de>
Cc: Mark Brown <broonie@kernel.org>, linux-rockchip@lists.infradead.org, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Sugar Zhang <sugar.zhang@rock-chips.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, cassiogabrielcontato@gmail.com, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Heiko,

Thank you for your review.

>
> I assume this was tested to hardware, just to make sure there is no
> behaviour change?
>

As noted in the cover letter, this is only compile-tested so far. I only have
an rk3576 board, so I haven't been able to test it on hardware yet.
If anyone with a board supported by this driver (e.g. px30, rk3036, rk3288
, rk3399, rk3588, rv1126) could test this, that would be great.

> > +     ret = clk_prepare_enable(i2s->hclk);
> > +     if (ret) {
> > +             dev_err(i2s->dev, "hclk enable failed %d\n", ret);
> > +             return ret;
> > +     }
>
> please add a blank line between the clk_prepare_enable calls

Thanks, I'll add the blank line between the clk_prepare_enable() calls.

Best regards,
Phuc
