Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355036;
	b=X5ajmfEI/X5d5aESND+H7qv5Q/MtNhSaI1owB0UKjkNmoxdKF1+kBmWiZS8VEcdOQUqT
	 6Ok++7yRN+YOb9R/Y63bIUUEWKu4h2SpSgjxxzmVJcynunUiJjw9kGaHwg04X5uoBLtNc
	 2UCEH9LYsBGpf/bm9FWoSE3f5DmVAW9DzT96f05z2oDL3YyDAedxQHO5loP5TNWovU9zZ
	 +A8VdE2aERt3c6+hor8WmMuN8Ka1/D8q7OH43wShol2HpbCeLAFxTXYQTOL3uC+PcwWYE
	 0TIh2wWPPmw/bMab8mgEUojNYbPNeiqAuMmBDdmK4mFVdrHwQLPmTwEWqCTxo5rMbuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=pjbBJYrz9siopqLMuPDmT958sUnTYt7RGThCL91geMc=;
	b=EqCHcLRFYMLSw5n8uX6SzvfIk4QEHzRev6ws0dn+AFKbQVP445h1nAJ4g7df6LABgvxf
	 WMEBtvqi6ZV2VtpGy5gHMNrxCDQile1p6Z8Sef+TxTxgouW2CT+9xpBwD8SYwXtfy7yI5
	 JC0Ru253STfOizq/c4g86dckVbazC/Nca1zXwdWY/eEToaiFoD/uC7gQiz1EOivmmVCvo
	 jhKw3udmD2WZkrUsUVpAZfhaBb10oKXpRg/9Pz6R8KIwCRtfnAO142U0oRbxMsf908X6K
	 LimFIjSVfmRPi4IiqR9MetMgLOAtywfv8tp3ZWozb4hp5mN/X/aTjl53NEzpHR8Qe4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dj1/IEw2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCA5606A322
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 03:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCA5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dj1/IEw2
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f05bc71e01so3605195ad.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 19:30:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796355035; cv=none;
        d=google.com; s=arc-20260327;
        b=KXvzsYLP+WtDHB3uRelRVDky0fyecjzs4F+61/T/06jcX4FS5ac/KqpOHQFamx3Vgh
         IxqQZ10EmUydF5bPDP8kQlSWkwU9jzddIF3nwHcF24UKgPH0bMBMy9mIOeUaZvWMC9PZ
         xtIk042uFU2J1NPbDrDf8VSG/P6JDAN4HMmJWZJ36pdDaK/G+I3Oa1Yb9ZkUZOJwxnVC
         z5pDIMqU8fxiEQGw6zjR5aHlWN+WNRw/8yF/Hm3km7Ggq7ERNIb4Q12b9IRkieyGX2+E
         ow6iLHR0XVGlGAino6Iy/JNItOkCKNG9lpfMfoXQAXII4lFAiVxEtAef0WQqi5sLKvCg
         AyPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pjbBJYrz9siopqLMuPDmT958sUnTYt7RGThCL91geMc=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=ZzXTZMDmW0zdU8D5hcwDq5Hem+v81NGmGCGIQC9fG3ZKIamneFjmOVW6m0ozWm8BjE
         wjPZIM6Q8LsmIgfwC/tYn4azaV6AEDV+YKZLameofvEOqxFBzs+hLhj8ffYx01UKjtla
         E5D+yb3WlzUUB6x5r2ietIv+GbAVkSXgjE2JvWCbet/aOrzLj9MmmoK0+m981pS8ASTE
         xPqe8d7cgcYezhXM0oSae3i5ttTVpAPEI4Jq3vVLOzIiammx+4/FRyp3MJct+eUw4BUi
         tMZHvYTgFtQ9ujjUUH9AVd2LC1pHehxCfbQHy1HzPjMEvYI1SaRJU882hcn0zbOR5y9J
         JGZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355035; x=1796959835; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pjbBJYrz9siopqLMuPDmT958sUnTYt7RGThCL91geMc=;
        b=dj1/IEw21jbWQtqv2nsJuaBuBFrLseaHEjRK3Gkb1lK5APWeYBDZAk7/uGNj7CDNPb
         HCWyPX+KDXxeHWEzWCpGIjXlq1YtEk2Adl159kav42WoAaZVm72A5mdCU9ezMtrOZtiI
         NnviFhWUHAYFl1yyhqCyvm3ZTkvacUEypHtiwHpg3W+yrKBTEjz2/MUHGpQJ4FeSJXyD
         IcJ80WRYwF7UEtGlh/lEdpUAEp423CZMEdopSC3ti56OrqOzpVdIxZiSsZD8sfqp1GvH
         SZMfrVYqf96Y0oe3oGn/TqRwoQzoNBUkgfXt2ZBbJ7ixPvtpdJUInpdzQjurXH9kGRJU
         7Mig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355035; x=1796959835;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pjbBJYrz9siopqLMuPDmT958sUnTYt7RGThCL91geMc=;
        b=qVxk6oC4NoGdUk7VyfLQQNLvujEXTbX7CNoPcAPchs8lz+xzNnNRYsGhORVy83R66M
         ceBd9SvTf8V1o2xX9lppzsOqJZ4uTnrB5o5uREdYSNHAYwgJCiDGt4nlxOIFfk493Z1v
         RCFYmg2ZCZ49QKcv6FHEYH5ylSYkcZ+D2GSWcNGSiEZW71tN1Qgu2yj+s0Y/6ELGoj/N
         D8mm4Cr6AIpa3bOVrpkStzDRAFB9e2DvcWXinVj0GoTHWIfQvTwvsxHVRyrbMSSq33EN
         18XY//qtgG0mFJoOODHX7kAOO+dra7PjsmKQvpsC5iZBQcKRuAdz6GpV9ZZ5XCXLif/c
         PEEQ==
X-Gm-Message-State: APuU4Z+TqBGBk+xCeXGMB9M2WxSKSd5St5cwW4+s6rLDp8hLa+PZX+KI
	A1Af3D3C7FnA2G62a2in1JT7U5W60MQyk9kdzzFUGDzXVE7upsu1mTUkjGGwu+lVLh5F/6nzclo
	Cf7NvuReR70IxPeOlxVr9xYKE3NNUgXg=
X-Gm-Gg: AZFdTZeDG+h+uGyB7bDh2VMSc9cAxRKjo5in3TMLmd2K0ie2IiyYJrdiK5bCKtv/8xH
	ulCRYoEbOHRmH5p1AbueckgtIqTlCtSb/+2u367AdPDIu+Inkoinzb8XMu2cHJq67OCgfb4eJ8W
	2RNKn4/6Y3T0ndr3BhusCI0b+L6oMIwK5AZ3LtBB3LqztPqI+j3EAOdhy67sPvIspPwJp6tTdK7
	6/deroFnqAsaCqHoY0qI+HOtn3/kvpTMVhBAkwPAFdzDmwhTLRlFxAZSCCEd2nphxO1739VVUFs
	v/9OfEn5BGVRDdto8UuK+/inGwIf0GLi+GqS24jBX/E9G6zW1bFW3std2wm6TEKVTICbXm+wwDS
	3Z9whb3VeM/PB6kP6MmaT4JJanQFQgN46A7SvJK6gfq2o8BJ6rMnTNVOsRtDYeycj4mbQ58tu7I
	2c7FABavBSPQtV18LaG/AwZaYFssXaAuvImLbGuh2nhXEqg4j+k+ivD+yuZrwEAzOdyKOSbQ==
X-Received: by 2002:a17:902:e946:b0:2ef:ea94:e04c with SMTP id
 d9443c01a7336-2f1b9ffe9ebmr6239305ad.3.1796355035114; Thu, 03 Dec 2026
 19:30:35 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203094558.26423-1-phucduc.bui@gmail.com> <20261203094558.26423-5-phucduc.bui@gmail.com>
 <sashiko-outbox-247526@kernel.org>
In-Reply-To: <sashiko-outbox-247526@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 4 Dec 2026 10:30:23 +0700
X-Gm-Features: Aa3M54qyqoNU-EnjSY9L9go64mCFQmeFWRFXMos_HF2wLEGZWJ88J6ho1DAQj0o
Message-ID: <CAABR9nFbrdMCi_LRUuDkgeXnYwipN_GETAG5yPHfeQVmfnZzLA@mail.gmail.com>
Subject: Re: [PATCH 4/5] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can switching to devm_pm_runtime_enable() leave ACP_EXTERNAL_INTR_ENB
> disabled while runtime PM reports RPM_ACTIVE on re-probe?
>
> Unlike acp5x_audio_remove(), devm_pm_runtime_enable() registers
> pm_runtime_disable_action(), which calls pm_runtime_dont_use_autosuspend()
> before pm_runtime_disable().
>
> On unbind or re-probe under CONFIG_DEBUG_TEST_DRIVER_REMOVE=y while the
> device is RPM_ACTIVE with usage_count == 0, disabling autosuspend
> synchronously runs acp5x_pcm_suspend() and writes 0 to
> ACP_EXTERNAL_INTR_ENB.
>
> If the driver re-probes while the parent pci-acp5x stays active,
> acp5x_audio_probe() marks the device RPM_ACTIVE without re-enabling
> ACP_EXTERNAL_INTR_ENB.  A PCM stream opened before autosuspend runs (or
> with power/control=on) then skips resume and stalls with no DMA IRQs.


Thanks for the review, you're right.

In v2 I will:
- enable ACP_EXTERNAL_INTR_ENB in probe before pm_runtime_set_active();
- enable runtime PM before requesting the IRQ and registering the
  component.

The raven patch has the same issue and will be fixed the same way.
