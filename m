Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453542;
	b=Y4NweWLLOhbfdGdUylQYOv7zmwSq+/Q0iyasBQ9FdZ+LeopGAppU2awql+HEK/50QtgX
	 xUTo3sOt1//RHcfBtWeTlAsts3GRJhvK99Vnl81ds5y0P8ruf4XtDErZk6ePkVuHme4pi
	 C5UMdg1u+FixmlGGVWoBZ5yDeq6Vn+19M1Tf3ZdLglLzVbJGqZq9yTHXLd9WmSbgw9x+m
	 suRRAefVglGO5hePMdUHiziCXfXl7YUWQ43jOVEPiSo9cynyI/09gDedkuJW7857knWj4
	 aQM0jlXVy1D8CNKl/FeztmK2FYf5VFv7hMa/GaYOeC+ZJrhFlSFKPceHM4C9xdx2hqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=V8qriyb974IImTi/7ZppaWSXsJyXaLf5ljQVra4KOGI=;
	b=ab6BRH35ZAmQ682bwjjVZrTLNo9Czh/VFZAVhn8FX6mqXTC3XodMZ5W+Sm8qWHuSOzfr
	 keIhVos3eEpWlGuVco3n0v0zsJditeP6Vi+nxeGxY3EoTDNH7VNvanYOUADKAAL8RFdzR
	 LWf2bFmNP1HlR5Clf5dZwOercq8X1otLICYIj/idn/mvIuV87nGaRc0/hI8ClNTLnIj7r
	 H9KrCE7FA0mHMPRTim/s5CteWmAY1EiGtY6rEQN4MVNXkIsbg+G21zFW2tg1E+bBw7kKa
	 u4I1TPHyq3qjL85l/j1JOR9p3E4onUwO0ls5kil/cMDIvXzvstD4tXjRFJi+AlKZNOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p4Gbhd5Y;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C66606A683
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 10:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C66606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p4Gbhd5Y
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso40603415e9.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 02:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453539; x=1799058339; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V8qriyb974IImTi/7ZppaWSXsJyXaLf5ljQVra4KOGI=;
        b=p4Gbhd5Yg9Fzj+vmMLNrlXjFWglBdRo71Qop0RJ38BttWXKmQHtsGeFekQGBj/DlCn
         qhL+Ja+H5xYzwDNYtrthoBSOxMlllGFF6J4Xmkd22YrVZ78MYW4uy3hz/M88qgPi79Jv
         rwtEUHpOpTXIvFWtfPSD6+NcgPZI3cpg9DKpixZxzvUfYld9/ap8smSDRqzy5IIlgHPQ
         PlwKV4oP0DBlgXjN5mb5ztqxPvMuETAx2wJqu7/EZOxMGvSDYKwhtkLFxTnRPt4Pss+x
         vXZ3UZFhRrhoM0pqYv4zBW7OZnwR74P/+dl3yVeQALpYx8Dz7I5l1NgvPoLo2FeTxrPn
         fWzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453539; x=1799058339;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V8qriyb974IImTi/7ZppaWSXsJyXaLf5ljQVra4KOGI=;
        b=bXGOgJvl1pFMRnll2vOKsa5oo3N2olidjdROhfHicUgmOasFMFvzYFeEhGLvMd9EdC
         qqzT6UOrjnkwnWiWq2Xg4as8x5z3sTgT6rRBjGRblo7RCDqB9eiHrtNVRiuiNJyaDdKd
         tsdXuw+Zr6kce5ZnrQ/TQAFCIm8/6DRYvLSGq99gz4CS6zT6NvGAZ6w/jBJdX4iiDDIE
         e1FeSJA2hDnRtj9Urlm5wWktE+yUFVlVW2qmaND8SZm9QWiWZy1x7RnTXYgAXncjc3N9
         0p7WO1kAwc4IaBdRqXQ3gTiDJY7u/D53yWOs4+E0pcdJDUvWLJiC1prKu3iPgDdZ9iLV
         ICLw==
X-Gm-Message-State: AB4q+uGMSmQS59EfvTw+qqRA1zoZH6M5J/fthfymWcPbZJrnRHQCGXIq
	t0MBURXNBnmh447ayZaoqWUuhQ68j3MWUYsvdQHqP6NqcBKxMr933cyXthY6C3F4ito=
X-Gm-Gg: AZFdTZfMof7QUD0NhtZZh9q1IZ6q103WP3tLEt/yXw3zR1TujHY96DAKPZxNEQZEcZp
	Y5O7WjiJHaerxHiH0B3p3NTknyS1DkQpulKm834IDZ5OhWbayyitR7NH9wT9NaWpgGYqtG1x7ZH
	18EB4yTT/IHlhssc4LBi4q+TSPo76dkX1GrBCTZf1rYQBkBjczBIWCHqxOVJGJgKKSFnR2DoyUa
	r5wJZoA0cDOlw5j5yzFU2CoOUEd2MemBQSEfaYw0NFMqOY2hzmJf1KzWiIR0TRUlscx/DiHlzgc
	uAAW/+jzdYipXQTHgs6nWkNXLIuCk2XjRfJQeZQ8k+zlXxt9cQSs+64xjgBkZH63DEFRvEj/HPA
	bPEIrXxNgRZqlxzUlm6sat429X/ryramzyLaI1hDNc7P5avKPsiDfkus94uplZOVYypon4gdM8y
	QZbOucOeMufCOhr64w1Y5KHTd3iHRLnWcrakEAgpf3/+zQJ6y3IZmVZzWaBa3gjM5eu3Ggoylq9
	2lB2n88G0zoeNtuowBmkAbMUe8sArn3KVygHnnNseMUkjJDDEUBFQKvxnDn9l5FrBGXAa5UKHjW
	cP0I8iyJLBBe5Cmwt4ZcE4CpJQsxYZxR4rMxaIIyo6jV5RNSqoYHFe5B0aM=
X-Received: by 2002:a05:600c:1d97:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdcf8d69edmr298846265e9.20.1798453539591;
        Mon, 28 Dec 2026 02:25:39 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm747763445e9.13.2026.12.28.02.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:25:39 -0800 (PST)
Date: Mon, 28 Dec 2026 11:25:29 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] ASoC: qcom: qdsp6: q6afe: Pass TDM data-out, invert-sync
 and data-delay to DSP
Message-ID: <azI5GdhbLDFlruaU@linaro.org>
References: <20261222-qdsp6-tdm-data-delay-v1-1-afa0e6c9617b@linaro.org>
 <sashiko-outbox-284176@kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-284176@kernel.org>

On Tue, Dec 22, 2026 at 11:04:49AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ASoC: qcom: struct q6afe_dai_data growth causes order-4
>   allocation in probe
> --
> 
> commit 6fb332d8645a9903d70725f1addb49aad44c6314
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> ASoC: qcom: qdsp6: q6afe: Pass TDM data-out, invert-sync and data-delay to DSP
> 
> This commit adds data_out_enable, invert_sync, and data_delay fields to
> struct q6afe_tdm_cfg and propagates the parsed DT values from
> q6tdm_hw_params() through q6afe_tdm_port_prepare() to the DSP.
> 
> > diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
> > index 1ac70eb628574..079fe28d10f34 100644
> > --- a/sound/soc/qcom/qdsp6/q6afe.h
> > +++ b/sound/soc/qcom/qdsp6/q6afe.h
> > @@ -190,6 +190,9 @@ struct q6afe_tdm_cfg {
> >  	u16	sync_mode;
> >  	u16	sync_src;
> >  	u16	nslots_per_frame;
> > +	u16	data_out_enable;
> > +	u16	invert_sync;
> > +	u16	data_delay;
> >  	u16	slot_width;
> >  	u16	slot_mask;
> >  	u32	data_align_type;
> 
> [Severity: Medium]
> Does growing struct q6afe_tdm_cfg push q6afe_dai_dev_probe() into an order-4
> allocation?
> 
> Adding these three u16 fields adds 4 net bytes to struct q6afe_tdm_cfg.
> Because struct q6afe_port_config embeds all six port config structs by value
> and struct q6afe_dai_data holds port_config[AFE_PORT_MAX] (205 entries),
> struct q6afe_dai_data grows from 32192 to 33008 bytes on 64-bit kernels.
> 
> q6afe_dai_dev_probe() allocates dai_data via devm_kzalloc_obj(), so on
> 64-bit 4 KiB-page kernels this crosses 32 KiB into an order-4 (64 KiB)
> allocation, exceeding PAGE_ALLOC_COSTLY_ORDER.  That wastes ~32 KiB per
> probe and increases -ENOMEM risk under fragmentation during ADSP restart.
> 
> Converting struct q6afe_port_config to a union (matching union
> afe_port_config in q6afe.c) would avoid the order-4 allocation.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261222-qdsp6-tdm-data-delay-v1-1-afa0e6c9617b@linaro.org?part=1

For reference: This is valid AFAICT, but really unrelated to the fix
I submitted. I sent a separate patch changing the struct to union:

https://lore.kernel.org/r/20261228-b4-q6afe-port-config-union-v1-1-08e126e4103b@linaro.org/

Thanks,
Stephan
