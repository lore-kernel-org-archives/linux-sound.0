Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793717;
	b=mP8Wh5iwOUD058L4kbyd0qerydCAQZaeg9ZzeulpsPeuFgt0dKNl6xT8wNX2fwROgr1R
	 XGEC6GUjC2nIOaVofiV1M/bShTjC6pdtT1zmm33+aj4TtP7GfTlhSsHs6VeGuj1i216Qq
	 1UrF++O2dW1Hg1+CPbzkQtQN8C/OsT7sGrBNIGLglppXxrqJ3Les0tHVJD+sLIE/AgAHC
	 4JrOiBySkE//CClul2cYGhRPAmmLZZoKlAW1odnSZLNX5ugQWjKhTZUQ1E7Ih5U3DEYJ7
	 rUa7CaEqL6E5+aAHDNqLNvkhpui5mbtpqYIF+FQsN3LYOkNLvSa9G03ds/n4pqyeRZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=r9qbxaEhpsmoMbYlmPoGkC617N3CZGWPvSgpDW9lQPE=;
	b=0CAat7VzOmTI7PfDRPNHnK4kNk1yu5TL8p8UkZoklayEz4KTQYzfAsIR4hwlC/CwPuyd
	 p7kXkB+AaXukY+Kr4FEKTgoDkdXhM1C4+0Pn5dgmydldpcmc7EyDdyJT19uWT00B7ahZg
	 IzzzpiD+AAQBRpsOfCXwZPcUhOZMwphRG7UkKILdzk5e1w5vjbfxANCusa7uvJbKLVnBn
	 pzbg1s4NjlGIl+I9enWqj+Mi2IfQm7eSrFZkJHjzpkliAGrS+KH0gOnJ3ioox4rEYRdez
	 gdzpRX91MhMnPOnx88vt4iN4kj20JPItlmvxxj1gnAeb/DQ9kCfronNtZdcVdHFV3OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWkGr6eY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B80F606A320
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 05:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B80F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWkGr6eY
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-89d6bd67045so317273b3a.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 21:21:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796793717; cv=none;
        d=google.com; s=arc-20260327;
        b=HwLMkUk4dD/5v+Aek8hnp3AlyzZ7TLX6nYYYBrEFsoXBm2hx6SfmfQmtWNDBlMqYaD
         4gv6T6/5rrk8KIAh71fTqhsSHr1Ja0pr39xpLCdD8A+Hp0n6AbLNE+Mj2+1JGDYa9Rr/
         TER7fDfxl2JWuLwYAiEDistqLEZ0msfJe82JarBRyT04l7GHdNDD8/dZAmsJ5529A61x
         jOTWR9pG3Su9GmpOT957K+pR4GkMhi8Bn+Km0AR7EiAEpI8Z3uoqnUFqJsDhhmjqcad0
         LmDdz+rLY/U/KpUwo8BYl3PD2uMl6+LPstPeaoEBJZbM0zg0zGB/tenBFAAsspiSlz3D
         RxTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=r9qbxaEhpsmoMbYlmPoGkC617N3CZGWPvSgpDW9lQPE=;
        fh=+rEPP3RHiBGYU9NB3Sq6Up1ZSmacoeX2dwDyMbqUBWE=;
        b=OI71Uck6cMfoGtvcuXc2NU+d2lunIHThLr52/eu3C7894movkJYlzGYroL9yzk5mkS
         UTmZZ/1ctEszK+t6ePhT5xKpLDslyEc2LJTIivjEJKaGTnE61ewlIlKzDyMVX6Xx66tM
         ZPjxa+figK+Cop5ov/vwoGVZSQ9GhX98aAOzCi3m8l0FyGvkOasIdyAXNQVOEbaKsdd/
         sIA+vJbP2Q3CZZMe1rObzUSj1jdXPLzc2MLAVdGJIdSfqDGS18wvvJbeytvIcypLH662
         XFCh0mMZyK/oPMOgwy5YlvUc4CyVqQx0M2AZKTIFYAcKwgVfVlCfDV5UNzOFK+/EwTws
         z/Rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796793717; x=1797398517; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9qbxaEhpsmoMbYlmPoGkC617N3CZGWPvSgpDW9lQPE=;
        b=yWkGr6eY1gbgfc8f0tbY/eY03aAL0+y0tycXkpjWAaoM9lsRrlWTEEM1QU//4GtbnD
         AIF3SDTMl0dXDXcGaPnutF3MgZdbIftbjQgARMSuuV+yjq2WRHudKolg/p6u/pm1YwUc
         hI8Wqw7YEma996I6h8OjpIuLTl8/AvK5T/I/Xm1ZEtDeTutiw2y6dy85iI9F0helWdcE
         iLP2hBU4Dn7v1qz0uVk33hgQk/Rq2Z+scs0NciB2USUSPLa8asS3oaSGzUBEuTH/FY2m
         gIy4vCvOzDGjp3bpLoJ7b+IKnXiQMoIRX9uwChSloTcOZte6xVA7Va5fjhVVkWsjddQV
         eASQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796793717; x=1797398517;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r9qbxaEhpsmoMbYlmPoGkC617N3CZGWPvSgpDW9lQPE=;
        b=y/x2pAubUcPcbKvTi447ucv9jd1xVcQhqXo1UPEApIo2E/83BMvtDpBHWmNjKt6xIX
         3b+DWHqNr21S+W6QHu36xGUymlqmcugN75OdrPMxTKLjBY32BJuIsL+ZmVeDR7fWF+ZY
         6QGixtCvoq+ZPbMeaD9jgoECzJxnoi7Mq4RZFQ/MNJmlOfH/xEmrg37mGgJMy0vbmGtY
         j9wP8xFeMutZcTZ4QvCWkhKH26xhc5YUm9MeN1OX3Fy6Bvr6v+sIDO6H/v04vE78wGRk
         xQEQW4Ao8KtE+y7cpa2bKONDC3mlQhZhEyojMh6gmeI56v6tJ93xM/a0fuExaLbhern/
         hZlA==
X-Forwarded-Encrypted: i=1; AL+hErE44DsnuvrMsnyhzUJzLadWED5dQ8D0Re0n3EMOSGLhDvTsfQoK6aGd97kOQp4SLzdaytLWH522c1nMRg==@vger.kernel.org
X-Gm-Message-State: AB4q+uELR1yVo3/M4nZQF8ifCW5rbyWaLq8lex/kdvHiK4mEPEmm84UM
	tnelXFbbr6OAg1glrbeGN4aEQgOBzABu5uz/PnhpMsYyq+2Xrqi/nZmlz2B6SCF3RwcL0s1eRXO
	eNO/AlrMiLnLA4tkUsz+BwkHtcCSUp0I=
X-Gm-Gg: AZFdTZdstvVcmCyixWM68bxndS0nh2mCbxd+kKzoC/fnYDR/Mu2GvyDX7YW026nF2ws
	WSS8YewXsC9EWssfK1ZI9WXMr43raDzl0PGpuW4Dyc0k8Vrv1YApUc8RAKskVpdcMQka6/cmVaj
	Y3SkyOEyHfqiaxPbh/DTJDt41dLAmR4yA+VDjeR3ciuxzaNAgIjJCKlSDjUGmzwJcgVJnmzUOpa
	WX8G+hlMPWX7Hxbs4b6oSao5R92LcVrZDpE+5KMm91nm/IqZBhtmx7ZXOHTN6+6tvfw8GOGV2C2
	xn4WbGwfEs/F2hTMlB4gFNz63ECjCPidJ9BNATEqvX1Lkg0jiyvd5SZ1OpD/AwE6TnueEsF1H+c
	d9KrGJSAMZQmsyi2CJ/X5dOHx2ihe5OFypyjbUcxYGnOQLUUInoqFlp35o41srPnenhIbo4x/N5
	/iLGSy6zQItaPURAoX0t2LFAAfKxUOicWKvaC2MZFAQ4Dz8K27
X-Received: by 2002:a05:6a00:bc83:b0:8e0:caa1:f44c with SMTP id
 d2e1a72fcca58-8e4f8615a1fmr1477729b3a.0.1796793716568; Tue, 08 Dec 2026
 21:21:56 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208111514.59108-1-phucduc.bui@gmail.com> <20261208111514.59108-2-phucduc.bui@gmail.com>
 <179674396734.6344.16525904046712316523.b4-review@b4>
In-Reply-To: <179674396734.6344.16525904046712316523.b4-review@b4>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 9 Dec 2026 12:21:44 +0700
X-Gm-Features: Aa3M54oGkIhzfAo8pplOm-EOPjs8EhUrhUfhA5z00D_f9wlIi6pZxw6vLY305SI
Message-ID: <CAABR9nH-=bfqbcwpsp=2j4uJ3do9VsEp41gwgfOk+wjf7V69YQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] ASoC: codecs: inno_rk3036: Use devm_clk_get_enabled()
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, linux-sound@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mark,

Thanks for pointing this out.

> > +     priv->pclk = devm_clk_get_enabled(&pdev->dev, "acodec_pclk");
>
> >       dev_set_drvdata(&pdev->dev, priv);
>
> We don't need to store the clock any more, and that's the only thing in
> the driver data so we could get rid of that too.

Agreed. base, regmap and dev are also only assigned in probe and never
read afterwards, so in v2 I'll drop struct rk3036_codec_priv and
dev_set_drvdata() entirely and use local variables in probe instead.

Best regards,
Phuc
