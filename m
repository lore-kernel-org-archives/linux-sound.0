Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796466520;
	b=MCIbi4Tx21jHI6bFL3C2EDUjnETAXFQmBiHp92ceNlD4Qm9oVQtuj8m/KyKkaesaFidw
	 y9Uc7bNlPe+WYvwUfTcB9eqIPrg1HfLZUjhUXl5ItVpTKMLDMjKlIfvyKlmlFteixTrDZ
	 7UyfScy9dCsGHmwVNq9/gYQdDyGtcXq9nTjfsT34hG9LopzPE8XvNzaP+YUhKAZJFsLFX
	 jP1QB6iA/2yE1BYHwTFj57QpDsTgnIfCh1OGnul01Wfpg9n9oYXnyup651Q9wcWxKCaWO
	 qef6x9saMCHlcc7cbO79qi2quBGjyab4V1n3QZwDhFY/4Xgbs/Dl/GM2JoDTXVVgH/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CCjqqtQdZDq/1AwQ9Ukl/6kM1Zt202ILlCgkjEiq77w=;
	b=qQqPWNIFWVWi8AnlJcX50lerLjjskLX1f22rjuTjKni9B2L2LFCJfzTRjVDf7zT59B0b
	 QrC4P+Z4Q2C7Zb8xU7WsM2pAQBV10oQIg70ZgVPIjHRX7JcsFDpadg7y793NDRwChNK9o
	 N6AbgDgB7cEK+3KYpA4mS1mMtSuVkjMZq5d9e314LVGoFCmk6g189IOATDLevPL98meeW
	 SaC/C3YgLZiJX+KQ9wb2AfaXggJEhePA7LIRZpcBOO2ilin76MCLCWLIMtJiFBuGR16PQ
	 1g5ri3nAPLqwyVyEGOtZrn7BrQRuf03Kk72f3lhIbIXo08EkjzDHm0hGKwRg8rpBZ1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KvLK1OO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4A2606A33D
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 10:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB4A2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KvLK1OO
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8d1aec63541so820126b3a.3
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 02:28:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796466519; cv=none;
        d=google.com; s=arc-20260327;
        b=aAMGj58wXIRt+Z7ZtrP6pArqO+GriJGFeYQAjp/FNqQIn27KUizsL0biS0ORenJOKX
         t05NCyi6gkvoNvjLVovv12cBLfZJyvywnsAquN1Gwr43TTM89Xir+mfZrCyYLDJ7b22W
         4GSJrHx+iiaKeg5CHE+yC1HDiYHSZRy/bj3IC8a7Kyv+XXz5mhEbquiaK5C+Etvp2I01
         2OeJvhii3LnljxeKDPFQKJNFEMNmeHcZzl8UKcIY33mzIYq0RsLSXlnGVKySFS5VMeGo
         366QLJj9cMavO/A3nRvMkg7EEu/Tgte4xccOpKAhkG+VGDxb2urh+Xz7jt/I09ti4cRB
         faxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CCjqqtQdZDq/1AwQ9Ukl/6kM1Zt202ILlCgkjEiq77w=;
        fh=9yS/KzW/xsDQD+Ms2GHgiOveF9jH7nqEtT6vx4bvOSA=;
        b=ZcOfqYvay3EhK1ZYW1bWbkQDWwggLMGq8TtERbFoQCOQvrik9EDJnAyQql/+fwsskJ
         iQ1C63luslbCAsSNb0sACsc3VWz9Kje5mRTto/1KM4QkEMjoVycOtggPbkHz02ZdX44E
         JEd7IgLowxk6lLKQdSlXZ11aThBrXHnCnuM80zm4VhxnexuPMH5IWVJIXAAkYguW60FM
         W3PkMgst8olUP+NkcNEPzbbSnZWOgKgBxNsohWk/VaepOqlyqJqVvkKk0F5+0peGcoIm
         QooH9VR/LQLJVL3gZdAQY2JwEjSsXEYr22ZecYjEk6VLcDxrP2i0KN5RHF1R4kyQ1+yI
         0F8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796466519; x=1797071319; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CCjqqtQdZDq/1AwQ9Ukl/6kM1Zt202ILlCgkjEiq77w=;
        b=0KvLK1OOzI2vXQC9K4gFGXhl/aA+T2SGf+fL1cFJLWQJqXxAdyfk0FTZA0L8CrcbT5
         rxTVDAIiI4lIUB4KzLL1uidFCifcB8zf+zVYKYTH713gH2R8UGSORRKSxypMewcyAVXn
         oyqHYrUYzruIf34RBgnPUwpft5Eam706epWW5FUg1s1Ke9RjS2hKQbwv5a1L10fScuwp
         lH4m9wPzastOhkZzS6aMf9gGvbIT9emaCBFU9y5hXrJfnAjIL6TM0bR1Zd2SnwaL6l0/
         hJpb34D+ougqUI/HAxpsiwNCeNazlHWGRrD6f+goeqZNnOu6kYzTzd+vAVKeJIESBBkn
         rPOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796466519; x=1797071319;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CCjqqtQdZDq/1AwQ9Ukl/6kM1Zt202ILlCgkjEiq77w=;
        b=BUc8EVdj73Go+uyrD1aV5NROfMh+qSJnja3V/ju4GPOL8VQmU/xcXTlt/L2YFQ6pki
         OyIDWGhQsi3MEvTjWBCAwaGFd6GaAu2/Bzv+aUH6uQ1dFNbj8Z5iJzmomrwdDRfbFD8c
         pq+vHlnA+HRydyj1lOPFyJDA5rUel9rJ8xt5TvYrkB1HXRclirZ8UzR6CqqdcFgxzKIa
         tGk3CV02/F0Lo0vCd9QxR5bEoAI4JZZxjxGnzU7/GSYqGdYHvfCT6it1icIffRyZdqO4
         Yx9Tq8A3Y7WBJLah6nvp43Yb1l7PLVfwe2DWFblJNt6EPlexpOY26qq5txI8uXfDeWcg
         SfFw==
X-Forwarded-Encrypted: i=1; AL+hErFlpcaiOM+kbbAscW3bk1jiR7ergZfrv0PBDTNOFFEL3ctBSpohcCFiqD+AaP8JK0Qy6bXGyrcD3FBj7Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+L3DTstDWdzbevpMSrXwIjO86qVwgeMjV+DbIBc3kdd9UdibV4
	s0SIGybxHU3j9JOT16JP5cSn3h5lIZ3sPTOXbNw/xMZn3c/2fT0WgaddWBOfK7XqTBk1PFFj5bG
	U7FvyqRdbkRLFivov7lPeuI21J4h/z2c=
X-Gm-Gg: AZFdTZeOlXCIl7lhBcjwYEfsQnkOQVTdqxdVmLm4RwMU5LDWpebezaYX/9VWqqCZY5s
	GOP7VC8wY8jMFIv4ZUoAtmY6VUxPqvh4simm4zOyPWvtJfjmYk0i2HR7cQOoYPlEuJ75kd+l9o4
	90DdCAUbnfSzzz2oVj6iClW4M46AkFTabeSE1JK+m1/oHrLP8ysDeRtPrgjDs/GZJ5RKA65CyGi
	D24CPHPudZD1DmzHWrnfaUshy/wDlMyKB7RrarF40qlJ535Lm5OgIcnlSoKyfy/mJtvYwtoty5v
	hZv3c2dqZYoeoYSlbD9dRa7LsjG/frfWzBbgm6LnyB0SXini3OkKBUizZGozkpaX9uOpXudhy96
	CrgCd9SImScDA7J04EQyDCOXgCenAk3c1es0MgMK1mm+Lvq2hQHeO7zhlsW+MT995WaSEAN+PDn
	/q93+aBrd6zu7wOSDmKZtU03mdMWeYst2ce4loAWeUB3NxKyWWoeU=
X-Received: by 2002:aa7:888e:0:b0:87c:e6aa:30ec with SMTP id
 d2e1a72fcca58-8de2e2e72a7mr4303901b3a.49.1796466519072; Sat, 05 Dec 2026
 02:28:39 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204111644.63432-1-phucduc.bui@gmail.com> <20261204111644.63432-4-phucduc.bui@gmail.com>
 <475a1771-c5ca-4e20-8344-a60df3ff39e3@amd.com>
In-Reply-To: <475a1771-c5ca-4e20-8344-a60df3ff39e3@amd.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Sat, 5 Dec 2026 17:28:27 +0700
X-Gm-Features: Aa3M54rCrJq7eqsZjNP_iUIIC-urCidFCfogwF41pSbgEd0-4E1t1xNUcuFQlkw
Message-ID: <CAABR9nF6Aft=faoog0nh8mFagpj7EvFf7=XaOhmUY3BcGKq3iw@mail.gmail.com>
Subject: Re: [PATCH v2 3/9] ASoC: amd: raven: Use devm_pm_runtime_enable()
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
Cc: Mark Brown <broonie@kernel.org>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Syed Saba Kareem <syed.sabakareem@amd.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, wangdicheng <wangdicheng@kylinos.cn>, 
	Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mukunda,

Thank you for your review.

> > Changes in v2:
> >   - Enable runtime PM before registering IRQs and components.
> >   - Restore mmACP_EXTERNAL_INTR_ENB in probe functions.
> The kernel patch convention is "Changes since v2:" not "Changes in v2:".
> See Documentation/process/submitting-patches.rst.

I will fix the changelog format in v3.

> > +
> > +     rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
> The parent PCI driver's acp_init() already writes this register and
> re-enabling it in probe is redundant. Drop this change.

Thanks for pointing this out.

As far as I can see, acp3x_init() only runs on parent probe/resume, not
when just the DMA child is re-bound while the parent stays active. With
devm, unbind can clear ACP_EXTERNAL_INTR_ENB via the runtime suspend
callback, so the interrupt could stay disabled after re-bind.

I don't have the hardware to verify this, though. If you still think
it's not needed, I'll drop it in v3.

> > +     status = devm_snd_soc_register_component(&pdev->dev,
> > +                                              &acp3x_i2s_component,
> > +                                              NULL, 0);
> > +     if (status) {
> > +             dev_err(&pdev->dev, "Fail to register acp i2s component\n");
> > +             return -ENODEV;
> This is a pre-existing bug but since this patch touches both error
> paths, please fix it here: return status instead of -ENODEV.
> Returning a hardcoded -ENODEV throws away the real error from
> devm_request_irq() / devm_snd_soc_register_component() and makes
> failures harder to diagnose.

I have addressed this pre-existing issue in a separate patch immediately
following this one in the series:

[PATCH v2 4/9] ASoC: amd: raven: Preserve probe error codes

Best regards,
Phuc
