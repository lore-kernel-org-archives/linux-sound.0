Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024921;
	b=JgjhmlH4KUJ0YUo1/BgS9ynnm0gUeL9KOXmkfoLIRTOIhvE7Q/JPWsXINOAIK3l9QE85
	 jMFbsGiuiF0H6o1ocRyri65mVxU8FrPNDxtsYU6yGCXfE64BfeY2aNB2hUEWpqaHO2nJo
	 emYv18MENw2zc9wLPXdOFLbY44zyGM9A8lUohf+eZDoICshvg++qCSakYOzFsAECa0aLw
	 sIt3fsiy/QxNWfIQtT+C2C/4E6L5Rc+yKb7Hgwt9AruaKoWT2CVk3SmRX943oCrWJVdyP
	 HbQH1q5v9PDHuFjy3u4Enm8oON1DbTEXoEnUXCxulFEE9zugsCRtBXACQFm4JVvrkIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/OD9YD1Ic8xb0Lu1Ylxd7uho/x6/ecTo06h+KLo/GyQ=;
	b=KtPTUacN1u2xk/L+4XlP5Zs5F7ZLsN5tcBMsPcfWYs33vPkefEtnTmrg5E8MeO1WJlVy
	 Hope8X6Ty8JH8TjEayT9J2Gx3kwV5lYSFypIjN/Z9itEHVFq88nQU8lZUZMsPXnyEzTKK
	 ZTZcFhxjm/6h15jqTm3Lbrk3t989ev9n/VHcuuMuk4tMWLdTS8j90T4T6HMx6b8TzUUgz
	 96c+YX74TtXL4Hf7z/x5Rmu8o6q3h9QhkS//3RrPpu3KXkBhM4ieBACXUP8g/9F7XGwWI
	 5z/JJLU6Pek1If/CZiF0N22BQOQrx1v0rDmJfPSqVr/4ZUu+b+sEPL1aAL8XY4y224g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNzQp+yV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63675606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 11:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63675606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNzQp+yV
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e647b688a3so1214739b3a.0
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 03:22:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798024921; cv=none;
        d=google.com; s=arc-20260327;
        b=hVr4m6LHA63IQQJEBMDZIms/jbFr8W/yYa412dKb9mzbVqnVqWHkSA3BLQBAcKAnk4
         ShibsXG0PZGuKRJzruq7HR2xljHTNdEHtBd6igX1p8vwbFHLeiBbEsNwbg/EV5tXr9IA
         +IUdTkxml+rAgXu9OMXviN2CmyNMBpVZRtgaAG6IxvtA7P4a9J0jOkuRQdmB5Abd6xPD
         ajd6jHwRdUTEbGWUHlzCo7HKHbtKdF0O700Ti3qcbVEr+zfHtYjQhSucUG4EEbFEvVfK
         xwoJ8GyjDf5W8LnYZtLdlnrLuCFPPvIjo8hYn6e10cw+nYA9++0vv5UEIs99kVHJhpY/
         ViTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/OD9YD1Ic8xb0Lu1Ylxd7uho/x6/ecTo06h+KLo/GyQ=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=MiET1+en8CX0MDnpvd2OroOyDZFmiAk82RQ1dHJRLIo79W7kBaslXNw0v2qzdssy/P
         90nUkve9sPrgi7Gwt0sks8bowCJlv+cYBe/y7oY6xvnroWIFEdXtir6RqyPyYrPsAWbL
         BcshVntntEu821cvVOjQiJ4VmxPIBitGwMHrZddxMdx0AZ0B9PLjktAHc+ffKqnfDs3n
         IL+sX0VSUOqCeM63unaB7mnpShm/BB/7NNYO7+8q6IZ+4ChWhLXmnFBtSsslS9Z/2E+E
         GD7feB7KZkMEJ31k9j+At/1WShIUtj3cjWIvlIFuBZE4pKjJxD+ivijkz8ZzqZZY5tKX
         1ysw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024921; x=1798629721; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/OD9YD1Ic8xb0Lu1Ylxd7uho/x6/ecTo06h+KLo/GyQ=;
        b=LNzQp+yVULdXuUeCSeIJWeH5+dXhH/E0+vt83HyyekqLyW5pCDFAoOviF/2mxkyRoN
         VIU46x2JgpaGArp2xPHTF8HqnNVgzvQmIdCIdvhRRJXakrkl0aAnEMV9cynsXsmvakCU
         V5mT6KffzBrFbPIFJ9/SFzZvwxwd30oTBVWgdkDqmQPBJsWbkZhFxY6MiMz8a4zemmbZ
         r+MjiaqSLJswuTsA22lWOY03YD0hjKNW7u6xiRNP5vIDSLt4MLUVzB4UvuaTRL+JgNij
         77ul78uNkFdC0rVhjRTFb0aF3KHWdxS80KfUcSZQgwMnVFkgszNnMbb46BuoUnJzyTcM
         5N+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024921; x=1798629721;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/OD9YD1Ic8xb0Lu1Ylxd7uho/x6/ecTo06h+KLo/GyQ=;
        b=Zyhkez5I2/A7LTOglH7CM6j09t4w7qhFdnv+wCg0d4sQu08pxaYyaG7Qw3QciZn9wf
         j9mUXH7uP0jciwdVrNyfi8FnQi/w5KKe71iIWTyrhxSkQqCJeFKKOIcMJe5yo7hYqC9I
         msKbvCc276TRCcoRQjIjUwkFZRdNCsnss9tBhiN+O417ckW9DFVhSAiDnQtDckdkjpLc
         E4VZBggui++yuQBxn0j1ZPqoCiePDNZXsX7pNqGtYBbJRF7+5utAzzxZdArZTr2TD1ov
         oz/E8W2HQV+TgTAyORoQ1gxrVCC4x5S32C5tYB2DkPIYAsyAR4cjPYW8//4NLOeiOL1V
         hHTA==
X-Gm-Message-State: AB4q+uG1UC4q6XYAfduxK5n2fkcVnPwfJCIqG2d70FHnPLMy2/KgdsQn
	PNd3qVX0UsIOiNs2TVIJ26TqJ4XOHVFr328wI9sjexfO+BVSCG/eag80Th+wIgUzGOWiiFb978S
	aNEfuSARVWyHheCVRTqo+1ZyULLGGOkBpyQ==
X-Gm-Gg: AZFdTZfulBiGbeTyW/gUkodvbo6UXPo4m3Q6AzC+1Q9OtZM1q2jYP31YTU2MgYsKC5T
	bHJhnYf8V8fpV1OSd/DujN0BMWOkT0BgFEfcISQIwcMLMtXJ8KJZFd2pK0Wp0q7NG+s6vhbIYSY
	SYSFUMWCBBPnQDyvr7vZetuxYbO7YaEmnnFcDhLX/yIoHN39qSGflZuTaQm/A35ImQ1zr8aDs5p
	iGJiBNczWQCOwdjmX5eZwt2MYdScTAK7BCb4mNEwkPFlsTagc+gk3JlR96PmZ6mHeBM/coZsD+N
	hmule4/ez9d52OVC6tdJrVjrZR9flpDwJ61drm2xTmrLgiacc8VQ7WQqtO+Ft3fmHX4lB0vXk5G
	sTgh/yEEuT2VWumjjFxWK/TO7YpHMTjoJnaPTw5xrJCglh0NDQasQKJo1VKe78qfhq69/E42KdM
	fukijQdOhv7dzsbQtwY3taki9yNuzISxJ40dN+KJWN7sK5GgShD75X6LEjsdjn82WYn/m+yUyyo
	xI=
X-Received: by 2002:a17:902:e74d:b0:2f5:a1a0:2b42 with SMTP id
 d9443c01a7336-2f76588b4a2mr44800095ad.11.1798024920621; Wed, 23 Dec 2026
 03:22:00 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223053905.184995-1-phucduc.bui@gmail.com>
 <20261223053905.184995-4-phucduc.bui@gmail.com> <sashiko-outbox-285594@kernel.org>
In-Reply-To: <sashiko-outbox-285594@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 23 Dec 2026 18:21:48 +0700
X-Gm-Features: Aa3M54odxvX_DGOjr1JokbvyISQdn8tIZBq0YF2fuKZEoXTr_BgB7ry7JPo1RUw
Message-ID: <CAABR9nHx6Nx3ts2Tcs9FMEi9u__WLMJvRtkzK4=ScxmHyFoX4w@mail.gmail.com>
Subject: Re: [PATCH 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Reading /sys/kernel/debug/regmap/<dev>/registers before the first runtime
> PM cycle calls regmap_read_debugfs() -> regmap_read() without a runtime PM
> reference, falling through to MMIO reads on volatile or uncached registers.
> An MMIO read with hclk off can hang the bus or trigger an external abort.
>

This is possible in theory, but hard to hit in practice. As far as I can
tell, the driver itself does not access the registers until the first
runtime resume, so it would need root to read the regmap debugfs file
while the sound card has never been bound. Once the card binds,
set_fmt() normally resumes the device, and the following runtime suspend
puts the regmap in cache-only mode.

> Calling regcache_cache_only(i2s->regmap, true) right after
> devm_regmap_init_mmio() would keep the regmap state aligned with hclk
> until i2s_runtime_resume() enables it.
>

Still, it is easy to avoid, so I will set cache-only mode in probe() in
v2.
