Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796678151;
	b=GRLjgRUcs1KeniVyFMOvm2lMEDTWqagV/L3uH9c5+cMnU1T57aBPm8onebqhe1tZl8bD
	 ex6fZvGRqUh/sp+8bSAXH4THAgBu0RbOgQL80cCmrZDYhQrQCrLthsMg/uO6sHMEaKwvE
	 SOOKBNziFYuxp4IG+gUNg8kUA1TGhz1CeGkORSfSQIEqOv0kID9q11la6HXYvqiYwX1Aw
	 z2Kih/phegOxzPX4vo+Hxb9zu25Shw5v9nWdMXZTP0NpGR+N6AhTfAQ3dHHswuScuPsNa
	 qIKmxLzcGNJaA9C2MmKJmOw2z/1w5QBahxt80XbGdZPUp4wJVZHPICl8tmclOFogGPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3UUqxXogMT0PzXpMA1WnQ3RnL6T1hKl3DoQVxHLoPL8=;
	b=efgRwqRz9mNZDFITHQUVjxSMNn4fjWUnWJhhLVF5lqIUIohWsv3ySorhivnH+S3lH5Lv
	 P4Vk2CTy2+mHJTqnj1ic1vfX0Ruwc7/oytzS9u2v34FaqRIDRpSMVcC6MH3kY7Ojj/D1B
	 zjU4tqgiMjEGTI3fyeGo1wOhE6h4uy0+1apuxyUNliRkXJqeZMSiq7v8UgaK4ICu79Nuk
	 EfKymU7vdsLwbDrMZcY+5FzWAIYd1gV55L+WUyn6S6RpMuS49PQPR/RpbH6rrvtZjFGPA
	 s+KA+7eU0XKPVUV1IfV00BLN+sTnZt9yM8rEqUJeC1ek9g7mlIRjCz2NY02XsnY4IqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0U+Rrfed;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91612606A330
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 21:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91612606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0U+Rrfed
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso2037152a91.2
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 13:15:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796678151; cv=none;
        d=google.com; s=arc-20260327;
        b=G/eXi+CXjJNdqoR/nGhopZgQf+BphhP7UKKWkwaDg5dTVJgiMDwaWG13yunli2lUB2
         8bcCb62aCyWgGuKJcl6ya/EbvbFWFFxO/rJ05ob1ZWMd++JwdjvcR7OAVUb73mMDQT+H
         MMEMpWWl4Z7xYy4jgV1fSbYF8KPzt8kS5qwjYfjWvJE9lRcLpguo6KOGEn0ToZJP/cxs
         ehuEoWnR/nDTONmt5zhVnY+9fh5KEJvwohZqXVWiOjMRvWnkPthVg1qOY85ijO2axYdu
         HrhjULuf7KkzqJ88myO1k6JDr8IDzUQY0sT6KIHJehzhi9dxm0ZTWJ7dxqvdY/8g08DX
         kmNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3UUqxXogMT0PzXpMA1WnQ3RnL6T1hKl3DoQVxHLoPL8=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=lv6jaOwAwwEmxKo6/vckZF0W7VlBNKO4Nk5QRcw5UdG0O8HhQwN1qwC3VkVLLYOrvR
         NNapuMqqcOp1nYe74rcPvrYxdJzmo7VPnT+fyndTWeQ3y9HpfuFe4Dy0O3bnjizRd8rS
         3U92m7t0crfGbQnwv6OnewQ+0mdFbIJdErMg9azdXoXzPgwoh5eK7r2YulGSPZapRfmE
         /gXZxDLSy3ca/33cdsm0nLQVDyJdsZ2CBG8IjbziTlqgiFew+mT/dLz5vgyhbx6rEps7
         AMF4LeWVDEHNrEc02FOsP71dPsfw3kCvohIvK9mAD/3XizselJjer5tewuIi3Unew8xb
         8jSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678151; x=1797282951; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3UUqxXogMT0PzXpMA1WnQ3RnL6T1hKl3DoQVxHLoPL8=;
        b=0U+Rrfedl3F9xvqB9TvlLrIWNidrYMpdygYAL6s5p70RpwqIwgeqm2l4DzgPGKeIoU
         2sz+Q5rZx2wugIQKST1lyHxycDaKah7raUZw6dc9w70a9gietHomqgGCRE74bAd+Dye6
         +9EfKpEslbSkT2erZf37Km76kXFNyv1undGLkkzFj8tKUm4Lf+Sxg6+Qz64kuJK1vGqh
         vjPBxcTQyTvlYtFcL+UEuBASd2whyGcMcYN5LsdwM1CPsvimm8KM8NdncTQPsrGX2BzZ
         xkz7h/RLv0mA1mBWB7qLqz4s2Hw+NbkuRyAXWzo8CgbJktcKiRAp+VY5bKsnf0aNDDtN
         E3Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678151; x=1797282951;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3UUqxXogMT0PzXpMA1WnQ3RnL6T1hKl3DoQVxHLoPL8=;
        b=u1U82psn67JczJka3S5XbHM93398cRPAAAsQ98zFXSYrYAfo/GeefOQSxho5cphXYt
         sEvaI+tPjo0ggL88vlXyl8LUenuQngxOLvQkAg1wQZ9+sxYcNOBgAcVyV0cNAEFD3pEO
         drQ4jTEYQ2TMiuFftCuPLA+F0WutTnW05ZTAtEkuzd4DMRaC6Ey8axpkY1l2Cl2HLl0H
         5iGgvz+krKnnBRDj5sOXS1CKvZgtdKojpX6uYBzAuxwjjQWZhTToqio9TqAu7cd9Lksw
         fdM/iaF8HVVSvJiFYtQqLosNo77JRKLfU7fcN98AsYd6Em70/jsOHjAZl5gtZh3Va312
         HwJA==
X-Gm-Message-State: AB4q+uECPeNDIGk5LKgZN9mcR+vKDmbKdSB5+9ubFzPPO83l6R3BwK9T
	g2Wk3LmtLhYSED7yZGkCZ7cTRYYBe+wm210qdykQ6PSpd0kF+xmE+mKK/mmrYQzkVKxvXLlU6Jw
	egJ423P+hiDhChLhb8e0jWrObPo4J/biYoJWV
X-Gm-Gg: AZFdTZdQFN9lvOpyZIZg8qDDUqWUH8t2fMLRpshFGy4aCKEZYMVYOoDziDYehC7kazr
	HatsydBR/JIbbPJxhEuIapBf6bFX+VQBH0/C/q32BpJdF1MTZekP9WcNIIACeLNclL3LchLh7Gq
	ieWWsYuDwr/S1xaLdVsEdNYLP4NyRQK3kvZzWnuJqsqLawX4OyAvSaaU2y24QwzJ5b1snG1CuXb
	ff7yPzAezvET8Vc5AGoxlZ7cFth9QcRpf58R+kEZVe9Lyt8jRKBZWh5s+ioxR+IMDOEZuX0CIC/
	mG2ucCO++H17j7bgeXuYpBw8cZWEjhOpBMW9hHecJdpMMfAQtauispxLEBGa/cNqkZFzAHVf6GL
	XiU3nwZRn+su82SSVwtbw0WdqvZMv3oaONGVLX3ipp6Oc7afUPaJKbyJvlIRNt1+7r6GcxoIOm7
	GjkMZ96jKbhYhXKxPOPA4v7AJMVLj3E8kwGKbTj1T+Gv4Y8t2Jx/o=
X-Received: by 2002:a17:90b:4e84:b0:3ac:8897:7ba5 with SMTP id
 98e67ed59e1d1-3b5e06a9134mr10242024a91.59.1796678150663; Mon, 07 Dec 2026
 13:15:50 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114353.491662-1-phucduc.bui@gmail.com>
 <20261207114353.491662-2-phucduc.bui@gmail.com> <sashiko-outbox-253961@kernel.org>
In-Reply-To: <sashiko-outbox-253961@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 8 Dec 2026 04:15:38 +0700
X-Gm-Features: Aa3M54phGtdUv941OwMgamTZFUCBtwAH26AsgMi6fpDCrtr1oBlWP8xUq7TecLs
Message-ID: <CAABR9nGmo-yXTRvE_-oLBV6MefHpow=1zuauNyPRkT2t3WBxBw@mail.gmail.com>
Subject: Re: [PATCH 1/2] ASoC: fsl_mqs: Use dev_err_probe() for clock errors
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Low]
> Will devm_regmap_init_mmio_clk() still log via dev_err() when the core
> clock defers?
>
> Immediately above, devm_regmap_init_mmio_clk() calls
> regmap_mmio_gen_context() -> clk_get(dev, "core") and propagates
> -EPROBE_DEFER directly. Because its error path still uses dev_err(),
> probe logs an error and returns before reaching this dev_err_probe().
>
> In the TYPE_REG_GPR branch, syscon_node_to_regmap() can also return
> -EPROBE_DEFER and still logs with dev_err(). Converting both regmap
> error paths to dev_err_probe() would suppress deferred-probe errors
> there as well.
>

Thanks, agreed. I'll convert both regmap error paths to dev_err_probe() in v2.
