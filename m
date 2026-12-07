Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681095;
	b=bk8Gk3KF58aPHZhfvi3yA63pBMBJlstUXH7VlYp+B6TH9K9WeUhPlAsjRUWZ4Wrty9F9
	 QvYUoSYe8Dl3NMdqMgd4/Odvdzt9WaCtzU3EkAP51Xe/dVVncMhW2n9svV2bAB8Bz/QSX
	 mBLd5nmKLuZVygKhBUsZIRNtUwEfVD8c74HNiRFWRbKWtnCp2squkA5F2VbysNrL6+fjy
	 3BfqRp1yaERkFVZP+xPgsxdJAJyO5zjzygNkpp+rsyDyjO6JsQZdo2h4hqr7HRDp5Ya5y
	 UXXH1JnLkLNqb1q3uayFNeeBVaI5TCskjrtIgkwMy3b90/kj3jqvFjaIwm0TuuuPe6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=7x2PGsMxAL6Fz+AWDeznf3ojrRYhr8fsRyNAnzDeKic=;
	b=OxO3157hsGfTpHDQZFUFWDhmWhmLGfCKXmteFT455BCyFF2MDHHizn1d7d1Tktcqyqut
	 OqsaGIrJwmzRQYEIkSre2OmWV22UylYiFwImcaQylQIPkMrIYK5OaVHdGQJa4ajJmD7Ph
	 dPIg66d7fMVZ9oFAkBFfpfpX+oMtyuSfFNY9l5K8lq+WUEgX6uRPCI5fysquT+yhQ7M1e
	 V53KnlRau/UhVqrFUxA1WogJPpd+H5YE8x8GzrQ2H+QpgKobL43F7DKWv3ldQ8SIjniMG
	 EZmkKqLPP0rcLlqH96ngbRLoh9oX+KNUsKHyDUOYvuWqyEUKyY1EzHENl42g6TyeilQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfFlF3Zm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EFF2606A32D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 22:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EFF2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfFlF3Zm
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso937531b3a.2
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 14:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796681094; cv=none;
        d=google.com; s=arc-20260327;
        b=hVjinuQoCdeoQTbqrbOgZP+3tgwz/nN+a40tyiQsrQyj6gUKJhSnG7z86Viw/l8Dro
         +BJfEjrzeu1x5zNi77dZNzSqmcpOjpgzq9aLuZSStz9UpdlTQCsjUhibFH51cSGJzFZ+
         KxutWSwNoeYBQfxqRi0WprMUJrRvGkgmgREBzmo+Tae54X1bgPourW50aqvDi9+pc/gu
         Z+LEV/UabfWwdn7vFWSqqjEpNaSnF8ZOY+ZccXunRm97LMimMcKmlzo7qvKqGySKDXZK
         Q1P40I7ZyjmQII4MeHDt7BVQzDN2zg/brUM77pTEIJCfrKyN8RHcZkOzIP2nQRTiXsaD
         FlKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7x2PGsMxAL6Fz+AWDeznf3ojrRYhr8fsRyNAnzDeKic=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=X5UYLhauSkfm3bOr33qhF/J1svQKS1X9uXXvGFhJRPVyxuGL4Qts3VdX1EGYOD+nYU
         ThNVqVxhytuxdVmvP2mO6sMiyibM/QKIlraHDdgfu6wfMICRCoR3ef9VyCvAfUtWQM35
         Q7IPWs4olTdcKTdHngWK6NNi0hKzIKrT3+B/g7wtVVpiJWzlNfdIrD9pPvC+QCxO56mo
         qIFkb1FKgKGF0j9yRLlyNXCnOojhHNVvNsX4YuwsGJyaEsj6IoZQe9pn4My5p5anV2/w
         /GrjCALP8Vw8UKbXMkyz6aLjEhedOr/ixvz4LBy5v6JEvpHlh2jKCDz0n5Rq7UFwWdis
         nqgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681094; x=1797285894; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7x2PGsMxAL6Fz+AWDeznf3ojrRYhr8fsRyNAnzDeKic=;
        b=XfFlF3ZmTMEZvloDBgyP3WtpmGRjCPHjhOp6b+xU2mwJkza5Nv2jSIxWX2NuaukOBb
         LsbbdN0/zQ58H8quIled7/rhzRh0Ahi/bo2ZbuW8YS0AQ8n7eM/Qc9kop+4BnclhRueu
         0JeQ5fM+RB4apDa4zgLwWsQ0ClN9vg7f5mAm1oXWdIPrGNQPjkjdccjn5PzK7fdOwMjU
         sJsMEhnGq8MLd8POvDzN8sfyoDLTgXsUWqU7jDA9SnzisxKexGJHBAHTnLWsbcfiXcUb
         D+ISgrm5veCjOLuSsWJ+2wkmLG6Eu01/jToeiC+iz6rLNGMnBkZA4RhIOhdSfXeGc+Ms
         AOfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681094; x=1797285894;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7x2PGsMxAL6Fz+AWDeznf3ojrRYhr8fsRyNAnzDeKic=;
        b=AnglrctEZaE2LatyRK776Iy8Ip8+UW71YyFcU7XV3Nm2SdLxt+lBcf7OxLtHvpyquo
         zAROK/Fvh2AGcOb9c0TIZNn0YzLVvtVrEUWosWK0n1a8Mxrg+bLJYgrAqIwp2Ab0Baun
         Wv96gQ70YMP8LBgy+TJurShFYkFJFIAxOFJ9pbp2Fk3WJEMGq+PMPKisO/YJd6EzkTUG
         bm/lNLBziV0VuNxsdyqfLEQtZKsr4NLqygIaTxsJqzyi/xjr+hPP3dI+TFTCVrDp337c
         IusOXCdCvQ7OLDseWp7RXj5ICvobYCQgKPdy+QkpTcJlHRlobSf9TMsE7jQ/tV9DQOWS
         oSdg==
X-Gm-Message-State: APuU4Z/T2I2nA8de1YX+3AbxJXQ4f/967kMLAG+JusKjRBN+OI6FBkgm
	81x+kTnId00OF90T7lvlvJAquaA+RVgqc57A+G8c5lTut7ypUkLi4wzFLiDMKPDqabdokh/JckF
	nlBUPLhfY+Yz/5zqkeUEoXsMokr9v7T0ngQTo
X-Gm-Gg: AZFdTZf0UnMPv9PeO2nN3a5BsK7i3ALcGUvqB1BY+odlMtEjmW2y6bU4y9v94qHxVK8
	l+GMDPIDGjwtvyagrwp2YGNGF2TH9BHc0KpLNsPD9jst8VmYaKcR/dTY472zRSn2PDLcHn1S5Lr
	YFmisGCoHavGGB2wVcKse4HoY0cRl3ywPH6DartqzLtlXsd6Z9ndMV16d61SxWtwKEX6o+FQ+l4
	SyVGkeOSUStNr4HpSo/3RwMVp3PatjH0xzfly9PnX/LOmb5ahgLhU26lnBT6n9SlsZpkcnw+FED
	cRO1qQWeLy0nLh/hZ0U9Y6kEmj1j+BE3uq7FBG57IDAYC6gk1VCge6lLfAGO90kFlUlHEbssnhX
	3BkKsQjf/8avyiZg5DxsU84ldyaaQCHiSuBq6pZISZzogX9cDea2lcJjwDadIvNJTaosMGs0v0X
	puDdALLHmGRAr6IYGBTYRYkgaEu4wwQOXf+pmWxBPt/JrvveVlxas=
X-Received: by 2002:a05:6a00:6c8b:b0:892:a8f1:c53d with SMTP id
 d2e1a72fcca58-8de2d32d4bamr10255444b3a.22.1796681094360; Mon, 07 Dec 2026
 14:04:54 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
 <20261207114143.491580-7-phucduc.bui@gmail.com> <sashiko-outbox-254164@kernel.org>
In-Reply-To: <sashiko-outbox-254164@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 8 Dec 2026 05:04:42 +0700
X-Gm-Features: Aa3M54r9Zl9QvTExPep7q1FkpEZszeCvKoXGtGzBs_YnAB0f_EUAlaoiuedhjOQ
Message-ID: <CAABR9nH7_mT_0v7nCnG9E0tRYph2cCG9Hr+ivrJ5n4Kr_GREmg@mail.gmail.com>
Subject: Re: [PATCH 6/6] ASoC: fsl_micfil: Check regmap_read() return value in
 IRQ handlers
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> [Severity: Low]
> This looks like a bug fix for the shared IRQ handlers.  Should this
> include:
>
>   Fixes: 47a70e6fc9a8 ("ASoC: Add MICFIL SoC Digital Audio Interface driver.")
>   Fixes: 29dbfeecab85 ("ASoC: fsl_micfil: Add Hardware Voice Activity Detector support")
>

Agreed, I will check and add the appropriate Fixes tags in v2.

> [Severity: Medium]
> Can the remaining volatile regmap_read() calls in micfil_isr() and
> micfil_err_isr() still leave fifo_stat_reg and out_stat_reg
> uninitialized?
>
> CPU0                              CPU1
> micfil_err_isr()
>   regmap_read(..., STAT, ...)
>                                   fsl_micfil_runtime_suspend()
>                                     regcache_cache_only(..., true)
>   regmap_read(..., FIFO_STAT, ...)
>     <-- returns -EBUSY, fifo_stat_reg uninitialized
>   regmap_write_bits(..., fifo_stat_reg, fifo_stat_reg)
>

Currently I only check the first status register read in each
handler. The race you described is indeed possible. I will check
all volatile regmap_read() calls and return IRQ_NONE on failure
in v2.

> [Severity: Medium]
> Should hwvad_err_isr() also check the return value of regmap_read()?
>

Yes, I missed it. Will fix in v2.
