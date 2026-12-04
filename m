Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355251;
	b=ABixv5g5tCnd4QxFxiWgxcHKtgUP8Pg8NzX/Hgn9Am7BAqxp+WXljFGc4Y0owrN8fxJA
	 usZCrEG4cLA1oW2fGKTRdvsYN/XRQ0piG4TNGyl1+nK59U059AeP4fvdPPpxZ8TReRbwp
	 1st/MO8bX1t6QvDcvwSZuh2btKqhuf1d6DhKe94ANGFD+c0ZTZRulk4WCZXNctKJ5a+Ll
	 LSkU/Ox8ha9Ib1FZ2jQ/8D5yHlZ9D7mR25YkNLldpe8brexg7SeMWNnCslClB7ISXQoPr
	 G8jG/2I1mO5OhcOApvv2lg3zhghjBzLoky8GpYA4AdK0I36d2LeEkmw7ldSHRf8+9fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2GTKt/+MSJ1MhCrOQOKM942Nz8Rpsem921VHnrpBh2I=;
	b=2nHeegG5B65cJTvFN3Uo7RWj6gZG+3k4AdeqCJnbB+96jzfePeZBfdIeE1rZ9s8F0moe
	 221WtCBpqIleSjLyZDLZOfv9sLs8DO/I45A98d4rEDRWAKLwYwt1yPaHsBjzDCFpKsLEH
	 nQQxIkIE/2Q1A9W/kp2+jsOxA4Ui67r8yqrbJ5IPRfC1rrXcA72dP3Fg5b7Uq0A5FD9cE
	 ZO2hzXRsu+2zPE6Zwqe9mBUoHBZcy/Bvbwrb3YkCOXIaY6YWNqzqUZAGNsxWq1JLGPGic
	 MSAoByI4jESep37SbNd0YFNuvmYydaqnadp18+Dw6IJoUMzHWXeHuFzk5YhP2Z7tv1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCkM2SxH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C66606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 03:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C66606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCkM2SxH
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso197496b3a.2
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 19:34:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796355250; cv=none;
        d=google.com; s=arc-20260327;
        b=mGOWeKCioVbPqEGidIhtU1yhJHWVkJXWKwYP5wfeaL1wjbKLNY0QYkIHrVXGhgr4pm
         AfBxmD4ElNLi4bzjAbCuKtwDPTumFEL6I96eEEFossqJwaUwL20mKCbmWWt3+jLm98pK
         h25vmmI8K1xh1Rt75LeINPlO2jxYeN1xS6A2krFQiAUpyj8cW7Z4HdWZXCgOxftVrdP1
         qMz/Gvc0Z71BunqvAQr+9+RIyJKFmwKJOgIccj1Z/YSIHF0Z67aB1+ZKl+f+3QSEGtu0
         vfjzBGtIadW4AJ5CvCqnIH1sIFCAfh9TjHOEBj8aKxWdm7NzKg9W9pNgFFSzku3wyCoA
         EOrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2GTKt/+MSJ1MhCrOQOKM942Nz8Rpsem921VHnrpBh2I=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=m3RzE1rlcZCp0QSfJzDusBIVYBy82CqV9czj/Xe4ZJYZcYI96ZIYBpX5kMcAAfYx5/
         p9CDh/5tNeUNto9Da2Hh3IGEjkxUbvYmzMjx3c8S8ewxjoLPp4dr1+HtZxSbKZE77YZ3
         mstKyG3e4+d+cZhg4lJanMozT8UbVb48ztOgFXfWhiLmONTqbyxUbpMUlip0T1j9+YZI
         J3wUFuN4Rh4FOpjDzoGAYEElY1ZfbSornPrboQ1BbqKgETxTegqqGS4aAIZ17PXbBNb2
         JHoqleJvMWjorvn76Nq58D903O3USweOO7l7ACw91QnPnXS4v5xVh8iLRBGlxmEno5xN
         FCHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355250; x=1796960050; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GTKt/+MSJ1MhCrOQOKM942Nz8Rpsem921VHnrpBh2I=;
        b=DCkM2SxHfM/pdsLP1CyDmzL/PJ/dn//Knpf6GrGJuCUcTlAJPKSkldyVsFD5K5o4YD
         srfj0xvorqdSI87COUHQEU20DsI0YSRBdDPrl4/L+6bV4vVnNaMN/fExkrjoxnKLZpXf
         Dfk/msam/6KUOZmVkAiw9d+kEhmpZeGwjpRAZNXY/zBNNpEGjw4ZaELxS0Z0tMxXDFZR
         8Y70hQrvzwHdAS8txLck2eJxSAkOtBeSJ6fNI+T8VzM+HBxFBm5ynYtwsACD2r638x5I
         0UGSqZp0aSsuwWkFLzSkz6EXLdt/KzMVa/bQkrtjjDQP1Xl+Gi3prK4kfO80kwvVo7mc
         L2Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355250; x=1796960050;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2GTKt/+MSJ1MhCrOQOKM942Nz8Rpsem921VHnrpBh2I=;
        b=02y3SVyqfPLmWvPIh3phyIBmNfafBJQQVLD9kx1G7sh9zTf9CGe5UDAQ09TilycY1w
         +KoArwZngf/ZsyRYju5EppjLrosNcQDzKUZFT/C2Vpi6UINFXgXF1ivLDJVsMlpkGneX
         G+ajRNifPcPzDsaZRphwuAXqFvtIPRVi/01dycZurhe4kRDehIIqh05EwvimSKVboUEY
         x1mCsURE5SqeG87WsPSIdHNmQ8j9aZ6hTBJsy9ZRJgLdjog/oEAz8WiBH4i7Lq0F2FDK
         y59Au25cuKEhE4SqIHYlUEOq1a5VFW6oXEBE8KepmLsfrx7en6gtiO0GOqZIluAcm+0D
         sVaA==
X-Gm-Message-State: APuU4Z93FJzZFTgC/t7Q81n/H4UUO3GOw3wgA18u5s396Oc5CTN04J63
	eonq6tNqBc5aHQ6bzhyB3l6qLQ2mBhRNj7b0/ITSog1XVhEBbtteCbmK5AnLS6DeYqKB+gF9UQk
	QfGVslb1nSUpEJSEX5IpYcFy7toFOAB5w3j8Y
X-Gm-Gg: AZFdTZe+FHKI0oQzCtSaSiwy7+WHgy/ZRCQ2IXp4d2jcur5Gwp38U+9VqM97z2Xf5um
	q/cxlou5QCDQWtbMkLL9scgeYw1cpszj8okmQuTKt2wA+TKR1GwMkY9mmkGdbTUtptfm6Yb7/+M
	EvLY74lTgIjco5AS2gF1F+S0BH7t4Wrv4OAqOeHa/M6DsqULcd9SrI7rcWcnSek6plIx39W8cpz
	j/RKZ55vgitYK19/e4/VuIQQwpkOSFAo6uSEcHHjiA8wYNOa7/dlF3GhhvT5sWrBFHVt9TJ1WZE
	84ntKP+zfBpSg9e1diaTSgqSRGPR8Oo6YD+P5GN5OtMK7QQ/EgmJ+yIW1MRVdsSlqTRj1cHxHy/
	taH3tZ+1Whpikp5qvIP6l69Hqaeif2LIEJdEKh8BLPI6vor9DSfSVCaNAEF556xHsyR/i96x+tJ
	9uBzE4N7FnaFPpm9LuDNuwBg5h1/+lXCiu9NTN5c8/3LXo4MLg
X-Received: by 2002:a05:6a00:3d12:b0:898:e7e7:c0df with SMTP id
 d2e1a72fcca58-8de2e6c8fadmr715122b3a.45.1796355249945; Thu, 03 Dec 2026
 19:34:09 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203094558.26423-1-phucduc.bui@gmail.com> <20261203094558.26423-2-phucduc.bui@gmail.com>
 <sashiko-outbox-247519@kernel.org>
In-Reply-To: <sashiko-outbox-247519@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 4 Dec 2026 10:33:58 +0700
X-Gm-Features: Aa3M54oRArhpqakDQSNfD0JDSk6ntGqTgqXqnWkT0dV7eGFigsl-BcjNKlmt2aU
Message-ID: <CAABR9nG=tg-bFozjAaDPnZZbt_4Dss8P9Q20ZQWeqZbZeCJogA@mail.gmail.com>
Subject: Re: [PATCH 1/5] ASoC: amd: ps: Use devm_pm_runtime_enable()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ASoC: amd: ps: runtime PM suspended before component
>   unregistration

Thanks for the review, you're right.

In v2 I will move the runtime PM setup and devm_pm_runtime_enable()
before devm_snd_soc_register_component() in both acp63_pdm_audio_probe()
and acp63_sdw_platform_probe(), so the component is unregistered before
runtime PM is disabled.

No interrupt restore is needed in probe here: acp63_pdm_suspend() only
clears the PDM mask in ACP_EXTERNAL_INTR_CNTL, which acp63_pdm_dma_open()
sets again.
