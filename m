Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355420;
	b=A4trq0zYH9FIAakw97VnLu7l7aztZtYzjBW+ejOkOtYmSoXq2RW3Vnbs5aLJU4cV/nMA
	 JJqlQ+Vk9Rfu9vaEYU0lr39MnKp3znqusLsbVYJemJ53hfbicTSQ16B7MXoxuuOQ6TkeS
	 kKCkKEjA4zGRE4VJ2F1AV+chG4/1BuahqQcDJB24NXlsTwWC8K67vF+PFXEv4xm6PSqnf
	 mISCY7t7AqxXxY1dWBhyA+cQFDemfqPAqsQbuLLZKz07KSs6yZ59+7K0wha2XqOOTy+tA
	 b1zW8UUFuumZGiFpEllr17iEVdG72Xkn1s18v5SnUz5d/MT/35nHMB8A2Aq00Ahly1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bU3ijTlzQKaYNNAf9Zt0Zahw//KbRtaM8I/p8ELdm3s=;
	b=OjoicOFtwI3MCIlG8r+iT5i6n4igUwi7zIcgaRapvhtIcm1yVEziukfLXiywRKBVenm/
	 wp9alrwDi/DIIkwPgaCZIpKdO0d2YMxkmxq7GjKzCtVxrhM8YRMPCzrnglEwG/gORlSZz
	 Pjr6zeEiY3GsFCVkNV0p4K7kAaUDzVKGNnVTBJbkwDtUY0ekUbZFezJDKZkCWyyrX3Sfz
	 A45E44VwqXRC+l7cVBvdbB3DWSWTNlH4C5YVoP98FBiYoiqUklc0mxKM+xvLs6U5KLVE9
	 g/tziof5aJNPFOza5TSdRJg0CioIrwlaOx2IX0s7VqFZpMgBzW1is5zsjqMSCCT97WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqxmOs9F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD36606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 03:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD36606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqxmOs9F
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f045b921caso3735405ad.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 19:37:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796355420; cv=none;
        d=google.com; s=arc-20260327;
        b=MxcE6FGeB6P6IH+jf2cgUdqmqw3C8JMfFxh5bzm6Qu5z+AB4oCRf59f7iqM/FY1Vli
         DrtlXlNHiTvSKVmA27InrztlhQknXCjyNf0e0vqYxbTZZR4YJJbqQHftgpfThZIC2FXF
         BbnDsoVTNNgvYbnv4sR9Xgf2ZWfw2S7XXaPOx2e4I/ipHJr6fx5ukKFk5UcWRiERb4M/
         eoD+Zr2lDPYwgGLlvyUwcyjxS4wpbkNY6hbfHScaX3Uz1uBeBzW2D9lmEM6ZJocKuIDu
         R/meSJbLrF1hhefWAhVZU258x7W+w/3Lr36QecszHyw/vbfNBDPdea0aWBupFitVxdaF
         228w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bU3ijTlzQKaYNNAf9Zt0Zahw//KbRtaM8I/p8ELdm3s=;
        fh=0mZFL4JC/i4y2GrwO1BLBIqH4s9PoNjjV7NHXebW1xE=;
        b=NS6kBaBRxqgyGN/3DZczg+2CXwIrbSzk/U5FmmsMjTVPEAZolwV/zlSXoEE1EF0pR7
         Dp8ijFVl1e2bYZQZQgtgZAhDaInev/a2RS081XF4svOT9QS7x8/AtCwEUp7LarEA+k7x
         TSkeKYZCr/hAbpHKKtezzRrY3463VLjdrl8pIYLzZOI9BqCwOSGbBTIeyHaEHhxxV3Ng
         AOWgO8ShMFL3gk9Hl87OHhryUrlqpp6+yO2W0JzggV6WZPxhVj4AwT/bpiIS8+P0YDLT
         t7WuudtZOcJSgWe7KDIYhMTRnrWv4aDRkPz9Gu2eb3WPkx1PfG7FHwHfdehp+IJTXfWq
         Irzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355420; x=1796960220; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bU3ijTlzQKaYNNAf9Zt0Zahw//KbRtaM8I/p8ELdm3s=;
        b=HqxmOs9FJ8cuq+phGMW45Ct56Mm4d9QZsctkYXMI726ZAF761KjyRHbQElkxRrbQjv
         /yQ3THuhoRb0IxVMI+SgRb/QCi3ds2rrpD3y5ndPaL/HBGOOt/x651idDvVh6mVV0C/S
         nPmIAK5WBo8/9M8wfj3qsXACrWjiEQadNutbyG9DUosx/rjMdrwuyVhveIRVULNY/KTL
         /0xGwAIGC3A1TD5AFf47R5e53jTsgXvC/9B9wELyZ8tgSi0+3goTsDq3PMXc7sKKkUm3
         PloM5PCkIRfSFH0AHvEzEP6ocI68yXufC9O4Y+7CYHlasERGVO4YFzTDxjCaIvf9qUi1
         631A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355420; x=1796960220;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bU3ijTlzQKaYNNAf9Zt0Zahw//KbRtaM8I/p8ELdm3s=;
        b=YmOqDY/+OGQ007QVQj2AH6ieNyhZ9UXR/Rh7Rs62HfRLhLIolLdIQ77+pb16nt1E1S
         yH2bPft01t4wHtzefro273Cc6wM04G8dw7RMdXtcnossw5/MEAeElUCxUxj/C91bAi+N
         WMnxuVijYwtREtUMH+wjmbYPek+Bc+XhaBU6vq+5ZwzEjSPCBmW1rBO44U9+sses39+L
         +R874KlppT/BHWPW+AT6/oTP5VumbrBgyNwTMZfXwAa0ZpaejRphFWCi3PhXngOXwDtY
         9CK0uRNEJH+ugcH3Bx43HPg85GiWUWePPZJob7QvZL80hEeRLgbN3Ayo4UfCgn3qI1Is
         K2+w==
X-Forwarded-Encrypted: i=1; AL+hErHkOVq2yiG5u6CrBptRcvp2tR98aPX6pJ5H/V/cSB66g9FncmL2oIlx6qN1XSXj/Q/G63FKvzaWB787ag==@vger.kernel.org
X-Gm-Message-State: APuU4Z9e6gpu7nDttMADOEA3I6L69uT8sZtnw+PHqIwjGJLrjfEbEdXW
	K41pA28FIahJVdnbi5kn7w9JII4VwGMDAvubDjlLrtdYAVmNnoBDBHdtL7uPD8aSaVkRkI0GVkH
	ebSaxsBsti+Ee4AGaN6Nc1vn4J4jpItk=
X-Gm-Gg: AZFdTZclXdHx0daN+aFArdfx4OM1u4Ro6yVQn3F87wKTJpbJQLsfm/bmYMAnpxX7UPz
	hNlyw/wvsO3G40sgbsDyj7CDpxm66JwtGMDvMekfS5RMKeDR94qfcVfnm58vRV4UsH9z3Kzmbo/
	m8Xr1ZsyxpdqOajjPJZWCaQFFXWk04bqq3r226lUq8R+B0QSHPDrWp+B5LUWKMS8d5/Ng67c+LV
	9KsYjIS/0sQVxq3sx0GM3jSCdVq/tKTjRpUpJ67cFIW1X3/NDMcBZoKUqWY5KO2b5F5WFOZHNaI
	nh5f6EWp288amMizuo2Hzg0T+xWKHznbsbc+2CIwkAXOQ7GaeA93R82qaCiSXKYTXOW3lMyhnPk
	KlSJE8hIzeqy4PS6TWGBF7PtvItR7v3Bs9agd0oZkIylIo9vYo79ZIs/p1GLM6SKLYf/f1HJSdc
	/2sUUAiUiggebVrD02RA6PfOAXPA3i1vVQL1bZT7iAOkivcXfq
X-Received: by 2002:a17:902:ea06:b0:2ef:dff3:47e7 with SMTP id
 d9443c01a7336-2f1ba18571bmr6708835ad.33.1796355419897; Thu, 03 Dec 2026
 19:36:59 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203094558.26423-1-phucduc.bui@gmail.com> <917be214-573d-4166-9f6a-ab52d932b59d@amd.com>
In-Reply-To: <917be214-573d-4166-9f6a-ab52d932b59d@amd.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 4 Dec 2026 10:36:47 +0700
X-Gm-Features: Aa3M54ooSKJE5DhsAvvcnWCe2JEajvXojKQJqhQFSnYfy2c4KJWg_LfnTGe5_ic
Message-ID: <CAABR9nEtxzKfPEfD_ayUf5m8yMY67SEyH4fytz06UE4W1AZD2w@mail.gmail.com>
Subject: Re: [PATCH 0/5] ASoC: amd: Use devm_pm_runtime_enable()
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
Cc: Mark Brown <broonie@kernel.org>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Syed Saba Kareem <syed.sabakareem@amd.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, wangdicheng <wangdicheng@kylinos.cn>, 
	Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > This series converts AMD DMA drivers to use devm_pm_runtime_enable()
> > instead of pm_runtime_enable(), allowing the explicit remove callbacks
> > to be removed.
> >
> > Compile-tested only.
> Use devm_pm_runtime_enable() in AMD DMA drivers to
> automatically disable runtime PM when the devices are removed.
>
> This allows removing their remove callbacks.

Thanks, I'll use this wording for the cover letter in v2.

v2 will also address the Sashiko review comments: runtime PM is now
enabled before the IRQ and component are registered, and the raven and
vangogh drivers restore ACP_EXTERNAL_INTR_ENB in probe.
