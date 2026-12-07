Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677651;
	b=UMnxA4BsSoulAgGQLC28arZJLhCcv5RQ0qZaRs7RPkHGPotfkgIDP4Ee222QrNN2Hivq
	 O6awiqAyjzSWqSf+Uekln0DrWlb+kP9uBzSKFpn6w2YLqZM3EI5hNTelmcqcRBV8PAVhs
	 rio3IbIQhRsHo+rlELqTSv/yMokiFotbrgnTHtIniLUMr79pSjAtXaMqhI7YnBToUR2lc
	 sEd+I1FDoz9WB7m+zqeWg4wcR9TPuLKe08IPZmH++Uml+v7zfYZQRfTFDdJb2ne8zxpYU
	 0GYXGsyRg/eeTDozcqpnLMIcwirF73ron84gEmGLcczbOpeInZnyXp8cjoCGrlH9ZgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=13b2A6r1Pt3VPy3vSqXI/WBSQFERuZzkPfSZZm+lx9M=;
	b=l/hSKYj0DNGsR12J7TN5MnPRv2OQxYkSAqMvxZcPqu/bIrksYBu21/+4D07Jqlzc92Y/
	 Vb9Xjw5OJQiF1keJT/yNRD+j3YsnBGX64EObny33by9leQJUvLQX+lNK4aYHCWGNnIgj8
	 RTReatrRR46+5WsUoYQgrAG3IhVutvQ2Dx+Q9JNlzjOU9KfGLzsmqYDG7H/UJ9A0HyROO
	 6OwlMUfSsaZullrUT2pYNj3f0XZk9PNL0RgMQb1maAvA9MWe8BiNQT4UsaeT9PzHdfo89
	 h/ynR/2zf1uYomChSUFJBB/aVPlSWwsMVN895uo057Mqbs2UG0dCJPVXIbLYn+cvb6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnUMC0XJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69144606A68A
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 21:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69144606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnUMC0XJ
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so606346a12.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 13:07:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796677651; cv=none;
        d=google.com; s=arc-20260327;
        b=EwUgViatF2mXEGttOdGaMapr1u5J2t7DNLcSS0MFM9qungz4weTpL/6+xUy8wr1BCU
         sn2rdksLBn8s2Wji35pPNTM6onwL2qBGGZbgNZVFBbjv0wbPZRXfuiScapVocNgdPeam
         hjV+gQkY5eerFEluV1c65vlEGMVsbCrSWyEyE7gQRfVDWXyrNg7sDU7Zh0j9W+K9ubD6
         HZP3BI1kbkeou6pCjcp3K8abOrlJKFNyXzEwek+1RGBro9BZDjBPXZnjo8mzs60Gt6xI
         QdMYkWeqCIc8EdXWMVm//f9Y3ku0nu5E0k9rKrBpFHPQJVq10CaHk+XP1PkH2jCXOjNY
         +rCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=13b2A6r1Pt3VPy3vSqXI/WBSQFERuZzkPfSZZm+lx9M=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=GtLuNeXPdSmOKCDhB2FcLrollQN/DcyQuiibmmzNodz7zFnDacII5x+C0M7y9MA8sv
         BsiAOaxmIGky7EgkyWghiFZ3+tNj1z7Eaggagf6T8AHG1YSi3xl1SIU4tgg3E0ooy98c
         xzeVstrHASVYSWYYmKCP1EpBf1K1SS2Gq5bBSifzjYa5b7CPTxcELeYS+LEG4C8WFSNF
         3racPIHSgn+b0F43rkzdJimz0m+LLRmr/8RQCplciWmSSSwoTZjqOblkuWTswsJ0MpPN
         8xyrefUgusOeoLqMn4Dt+7fi3qgNk6QrIvECS47gmKFewPO/H+Vz5Gzzq+5xHmjwhHQ5
         mOzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677651; x=1797282451; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=13b2A6r1Pt3VPy3vSqXI/WBSQFERuZzkPfSZZm+lx9M=;
        b=lnUMC0XJ0obPgwCJnRIs61Qyenpl92ouOedE+5+pxxvxxXV9lLHVpuGuyG92GYuVmf
         IYcSQf72KhrizBTwDZu56r52kJnXyJqhQIz+CAqATAgWdSnSr1ZihT/UIdMseOdi6cHe
         7gJq95UiZsZszmM5FTy4Ya1mHFKugiUwGobfWAegL0OuYGUsZMxgOtd83x4ulk3XRren
         +ld0zjhtI2bckCTvMom31m4waEEdNdA5LVWooH1qydaeW8fSS6MHHbeBdfT0eiQxP6CL
         WjzlruJf+GhsUhzN7wsZ01D0hLzwUWpkZ/dzFK+J+LRtvBqPf+fSTSkZq+ZYLMWl1xXa
         uRnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677651; x=1797282451;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=13b2A6r1Pt3VPy3vSqXI/WBSQFERuZzkPfSZZm+lx9M=;
        b=F3QcV9JJoiTgTN053Z01LQ0LELWhH07afO2Don8iS+fXaZf0yoJ0rw3jrTRnFliLyT
         0QLNeBJW4xaYYRGF7jmOR1f3vEeG7WGk7X6Co2RFrj0tjiKDQyTekqij0fODqAt3Ao2H
         mXynaKTSsMkoY7abqGbktys8Ek9xOEDmmtCSOM35EmL8MGelBMu9w+tU0Z+tacwCCetM
         smTP5GIT+gig9aH5bQL709wsQHL6lBYd21bBIW5GVyC/4y9QWixSKA7ZK3UFLg4hUlZJ
         hGRSn20zFNJWLBsNmERX4ZxVScGQSclAqATZvkYaIYbADnOr2yoTD/mNLlZl9W3DrNNu
         Lgng==
X-Gm-Message-State: APuU4Z9GooGD3cI2StUjI4PHwc2ZqppXH4UIQFClGnB4YXclVt3mhgcb
	8w5D6c0WkLJ3JjK2iYISIx3QoWRRLRGmrh+NdVxlWT0ws1EAhldDi8If12wxLNlRTQ0wiOQD04E
	vSLl54ZHZhnzl4WcqMu7MVlvk/2eKY7VpqtCy
X-Gm-Gg: AZFdTZchPL7icp/FVn1KVQiluW4LfPl7YDa6IPoPy5ovsZtL2+1vQp+LM4C8ECfYucv
	huB2F+DfUI5vEsaGV5VyH6B4sx6mzFJSHiGW6JsB+9TBX9JZGmJZfp6jb+pe67sjwRC7KmuQo5y
	0XCOXtEHWu4tVXBTlTuCwHUm60aGLiyr+3SXta3qWbqrJcVVGL4GXMLOiJI/EoIEU+4J/EdTl/F
	QZUsG8jJpP2vtD2qrvFlf7YE1feXYk2CdfxIw/lqsUGmHKaXPecuMt7s4wKNzziVlbLOt0NS8md
	GgS6zZuP6VaPB6I+ZJBBfrsiRXgdSNJzMEUM0kq14R82RTesqBfVh2whoJoR13ZHTucSLWJkxQB
	v576WmC9aHIiWVt00h3I5kDrp2304EsfQAoQ0VEFcjZYdC/KNhRWTU89bduhW68jyN504bS27bM
	umiY+kH8xTP4ZydE5Jd9mtG9+JpkzjKVRONAsJACcJWDMmRXr1DjNfQAH7mDHy/iTSc15mFNQrE
	F12zAZ7T+U=
X-Received: by 2002:a05:6300:2289:b0:3fa:3e8f:4b3e with SMTP id
 adf61e73a8af0-41561e2fa35mr12241887637.44.1796677649767; Mon, 07 Dec 2026
 13:07:29 -0800 (PST)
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
 <20261207114143.491580-2-phucduc.bui@gmail.com> <sashiko-outbox-253971@kernel.org>
In-Reply-To: <sashiko-outbox-253971@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 8 Dec 2026 04:07:17 +0700
X-Gm-Features: Aa3M54pGPnczi3Wi2tPbQruFURZydUNGvK_lH1QS0kjny8y-1Pr1qdG0O5adecA
Message-ID: <CAABR9nGmZx58ZK0ZRDEkg5aZLDgbq_Fi+=rrasss=tYryyUSEA@mail.gmail.com>
Subject: Re: [PATCH 1/6] ASoC: fsl_micfil: Fix regmap stuck in cache-only mode
 without runtime PM
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Should the Fixes tag cite 367365051b06 ("ASoC: fsl_micfil: Add
> fsl_micfil_use_verid function") instead of b5cf28f7a890 ("ASoC: fsl_micfil:
> Don't use devm_regmap_init_mmio_clk")?
>
> Commit 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
> added the manual fsl_micfil_runtime_resume() call and the runtime PM
> get/put cycle in fsl_micfil_probe() that made regcache_cache_only() both
> redundant under CONFIG_PM=y and broken under CONFIG_PM=n.

You're right. I'll correct the Fixes tag in v2.
