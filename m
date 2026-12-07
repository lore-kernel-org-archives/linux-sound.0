Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651033;
	b=5EQ2RySH7xZWdxYNxoltA6ssqG3wQUHcbzwbIwvrP1B2E04gRO7UoFXAcfn7XnJVk6wS
	 oWWNv90D0HA2ixJEHqXhZNJt2bvC5jsQ/FRaJYXd0vaEpc6pxeYiXTx0qYI4SqI53NDZ9
	 dhnDkmtCTXK6UOb78tAGO2h2JxwjBivmS7hXtq7XhEiqTuLisMndkY9sf23TWr4cDGx/7
	 j9GnI/4HBQ3/Ex8tkJQq2yRMauPxASp0UMpwUbhIK5LRz403lAbcuHizT7SQ9Fj6eEnAf
	 HzZHJ48Eb28FmRFOwJ5xOg0Pa1CaTt/iNzWWLvWg0QEUANREHp8o0Ukote9Z9M1NYIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=l2hAPtMURGYxAFtOZBkO0fzWhtYJVjDarBkRHChlKpA=;
	b=SrmpjxWxbW19dezrpD2PIv2MRathHNI/1a/aXh3polGDdV1T08hq4fnRM7bWUt6zzVL2
	 vMzzL/Q8Cw2K+etYQ5XwOpfee/JrgK6djdn1Wd19Kypdo4mY5QjSdFi0bWqRgk0+sdjCH
	 BbvxtxDGA5c+tQFBHAQ6HxC80nnExJEZDzK9QDdHCNbzJKxXHgUZ4nCWzVh0Af8rfCWjE
	 Bdtme1+Exb/GKsN/KszemC9d4HR30N02FlAGQSatmPMR6LkOXgV++PCVTJXtNuNlML7Me
	 Yz8HlVTLcW5cc/ec6S4OtHFH2GbHADNBqs9s3DTB/7fNnUmuRN7yIvi+mvc145lEe+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6dof605;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906D7606A33D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 13:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6dof605
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484D31F00A11;
	Mon,  7 Dec 2026 13:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651033;
	bh=l2hAPtMURGYxAFtOZBkO0fzWhtYJVjDarBkRHChlKpA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G6dof605mInliHZjpnkeqngnm7fZKk6+BkM+o4cEof0qkGrDctLexRtC2RmkCPhdr
	 cIZggz6vjcaLhhmTm3A4ZPVgK6/k9tqypKUzbgWLtKgVeJTt55VTCEKdP42EpOq8kH
	 zoGl1vPKCNDxGF33gsMbCu/nPPIMmIaR3zpUE/2L8VbKHtE1MP4QrSU//HXaVt2C/X
	 tCPk7vS0awkvdyw6tjel3Z/ozdW8cpOuFCQk7HGoatQ2Es3vIQlgAOce8D13CgeJpb
	 /6qSEhO8NMA7MSjfWR6YQGmrIkmUtabBO4uxwAw4GAj11vLIc2qNOoGVejoudSCGVO
	 K+10VqC95ErvA==
Message-ID: <sashiko-outbox-254164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] ASoC: fsl_micfil: Check regmap_read() return value
 in IRQ handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207114143.491580-7-phucduc.bui@gmail.com>
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
 <20261207114143.491580-7-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:43:52 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: fsl_micfil: unchecked regmap_read() in hwvad_err_isr()
- [Medium] ASoC: fsl_micfil: unchecked reads in micfil_isr() and
  micfil_err_isr()
- [Low] ASoC: fsl_micfil: missing Fixes trailers in bug-fix commit
--

commit 88ed7f997409e30762cac33aa40c1e9f940435ac
Author: bui duc phuc <phucduc.bui@gmail.com>

> ASoC: fsl_micfil: Check regmap_read() return value in IRQ handlers
>
> The IRQs are shared, so the MICFIL interrupt handlers may run
> while the device is runtime suspended. The regmap is then in
> cache-only mode, so regmap_read() may fail and the status
> register values are used uninitialized.
>
> Check the return value of regmap_read() and return IRQ_NONE
> on failure.
>
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

[Severity: Low]
This looks like a bug fix for the shared IRQ handlers.  Should this
include:

  Fixes: 47a70e6fc9a8 ("ASoC: Add MICFIL SoC Digital Audio Interface driver=
.")
  Fixes: 29dbfeecab85 ("ASoC: fsl_micfil: Add Hardware Voice Activity Detec=
tor support")

> diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
> index 972ddf3a81a64..d1e7906df882a 100644
> --- a/sound/soc/fsl/fsl_micfil.c
> +++ b/sound/soc/fsl/fsl_micfil.c
> @@ -1365,7 +1365,8 @@ static irqreturn_t micfil_isr(int irq, void *devid)
>  	bool dma_enabled;
>  	int i;
> =20
> -	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
> +	if (regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg))
> +		return IRQ_NONE;
>  	regmap_read(micfil->regmap, REG_MICFIL_CTRL1, &ctrl1_reg);
>  	regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg);
> =20
> @@ -1409,7 +1410,8 @@ static irqreturn_t micfil_err_isr(int irq, void *de=
vid)
>  	u32 out_stat_reg;
>  	u32 stat_reg;
> =20
> -	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
> +	if (regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg))
> +		return IRQ_NONE;
> =20
>  	if (stat_reg & MICFIL_STAT_BSY_FIL)
>  		dev_dbg(&pdev->dev, "isr: Decimation Filter is running\n");

[Severity: Medium]
Can the remaining volatile regmap_read() calls in micfil_isr() and
micfil_err_isr() still leave fifo_stat_reg and out_stat_reg
uninitialized?

Each regmap_read() only holds the regmap lock for a single register
access, and fsl_micfil_runtime_suspend() enables cache-only mode without
synchronizing with running IRQ handlers:

CPU0                              CPU1
micfil_err_isr()
  regmap_read(..., STAT, ...)
                                  fsl_micfil_runtime_suspend()
                                    regcache_cache_only(..., true)
  regmap_read(..., FIFO_STAT, ...)
    <-- returns -EBUSY, fifo_stat_reg uninitialized
  regmap_write_bits(..., fifo_stat_reg, fifo_stat_reg)

REG_MICFIL_FIFO_STAT and REG_MICFIL_OUT_STAT are volatile, so a
concurrent runtime suspend makes those reads fail with -EBUSY without
writing the output variables.

micfil_isr() then branches on uninitialized fifo_stat_reg, and
micfil_err_isr() passes uninitialized fifo_stat_reg and out_stat_reg
into regmap_write_bits() on write-1-to-clear status registers.

> @@ -1461,7 +1463,8 @@ static irqreturn_t hwvad_isr(int irq, void *devid)
>  	u32 vad0_reg;
>  	int ret;
> =20
> -	regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg);
> +	if (regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg))
> +		return IRQ_NONE;
> =20
>  	/*
>  	 * The only difference between MICFIL_VAD0_STAT_EF and

[Severity: Medium]
Should hwvad_err_isr() also check the return value of regmap_read()?

fsl_micfil_probe() registers hwvad_err_isr() with IRQF_SHARED alongside
the three handlers updated here, and REG_MICFIL_VAD0_STAT is volatile:

sound/soc/fsl/fsl_micfil.c:hwvad_err_isr() {
    ...
	regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg);

	if (vad0_reg & MICFIL_VAD0_STAT_INSATF)
		dev_dbg(dev, "voice activity input overflow/underflow detected\n");

	return IRQ_HANDLED;
}

When a shared interrupt fires while MICFIL is runtime suspended in
cache-only mode, regmap_read() returns -EBUSY without initializing
vad0_reg, so hwvad_err_isr() reads uninitialized stack memory and
erroneously returns IRQ_HANDLED instead of IRQ_NONE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114143.4915=
80-1-phucduc.bui@gmail.com?part=3D6
