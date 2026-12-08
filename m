Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729993;
	b=H6OrRpLLfHsxU0EHEXfq3Lp0ruiX8U/1sY9XBD6VDXfomPz6LWOE6rb3gzof7dp2l8M2
	 OzWtOrp6Q5TKeI6JwHwD2SAGP4+ELwdqkn+Tbp8YhZqwz/Jb8c3jMyGzgykauN50KpVYt
	 Mza88Xlj5slbg47NC9ZTRLFLYl4hYVULEQOpXc2vqB1EjytIFwUv7xsbDTTnodCDJpVLu
	 H6aBtwqPK/RqJbrvETyRSi2BA15tzQfTjXF8gz6aRmDNMl+c+tzFlAoPKff6Zjr8RlKox
	 20ckDJXAFLeFVLK+ldKMAG2imeke+d8O2dpGDypeuGH+ncAyd1knTjvU8feBV+zPYPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729993;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FeWpZ6OR9STC0GJqaLGdkngseHFAit/33bV4/JiP6L0=;
	b=KhlBaG+1Vvo2CXBGpm1Kysa69ptWb4lz1zAWOfvejDSd00NZZMbf2iQPM7RNMxjEUxrr
	 3Qd3M4Ulvxhua9pNlflv1MEZdG6+TNQ+ajS4b6DW8SA0p5C3sVFikJt2KVHVaQZuB87k5
	 mk6sPNlSNHbIMQso2JAA9dCE3dQU/ndpo4bQK6h9fZrA3edh2gqhRL2355zoQHMWWYU4C
	 MoRokbH6RTo3mB7Z9dcW71mPhVA8hJMlctOjg4aYUFX40D86Fs7lN5TYxV2sUXA1zhpBI
	 1NmnmtF3oG0QQlsSag5ORXBz4TW87c/8iC5aCcPRH2kDBQ0BgqpfnYufJ4X7Hh13+FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icSB0DmB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9169606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icSB0DmB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F1A01F0092B;
	Tue,  8 Dec 2026 11:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729992;
	bh=FeWpZ6OR9STC0GJqaLGdkngseHFAit/33bV4/JiP6L0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=icSB0DmBkZv79yo0p/a8gh1FY7uypMF5zjKcDd76LgoeGIml2N5guv1reevYz/MPD
	 pONQW5R4BZRZ6D8vb97Oz13jC+b4IxKxMbpcz5uSSwxWqFjB/eWMcRKbW5pMT6maqa
	 XVSSuJ9sOJAlsgjAJgZ8uMpQ1PUwM/ScQAATAPa640rIFk/66uf/jZOA4+L60H/tbn
	 N1SShq4wB5KXf0ElZuRBd/hC1KdmSVnSxIHmd1ix8HabVhCMwHsGRyuV+lX6MdmcZu
	 pVvlw65WPHcQrSzVjXnHevIgOd00dn19plavv42eqsAdPX1lglvWz//LAuNYSvU3xM
	 qB3CsZ02l8NEg==
Message-ID: <sashiko-outbox-256306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] ASoC: fsl_micfil: Check regmap_read() return
 value in IRQ handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208111208.58926-7-phucduc.bui@gmail.com>
References: <20261208111208.58926-1-phucduc.bui@gmail.com>
 <20261208111208.58926-7-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:39:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: fsl_micfil: Fixes trailer omits earlier introducing
  commits
- [Low] ASoC: fsl_micfil: micfil_err_isr() returns IRQ_NONE after
  clearing flags
--

commit dc876bc3acfd2822c6c7162f2c4826c6ced91ad5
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
> Fixes: 29dbfeecab85 ("ASoC: fsl_micfil: Add Hardware Voice Activity Detec=
tor support")
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

[Severity: Low]
Commit 29dbfeecab85 ("ASoC: fsl_micfil: Add Hardware Voice Activity Detector
support") only added hwvad_isr() and hwvad_err_isr().  The unchecked
REG_MICFIL_STAT reads in micfil_isr() and micfil_err_isr() originated in
47a70e6fc9a8 ("ASoC: Add MICFIL SoC Digital Audio Interface driver."), and
the REG_MICFIL_FIFO_STAT and REG_MICFIL_OUT_STAT reads in micfil_err_isr()
were added in cc3ae21f360b ("ASoC: fsl_micfil: Enable micfil error
interrupt").  Should this also include:

  Fixes: 47a70e6fc9a8 ("ASoC: Add MICFIL SoC Digital Audio Interface driver=
.")
  Fixes: cc3ae21f360b ("ASoC: fsl_micfil: Enable micfil error interrupt")

> diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
> index 972ddf3a81a64..6fc3e537e3611 100644
> --- a/sound/soc/fsl/fsl_micfil.c
> +++ b/sound/soc/fsl/fsl_micfil.c

[ ... ]

> @@ -1423,11 +1426,13 @@ static irqreturn_t micfil_err_isr(int irq, void *=
devid)
>  				  MICFIL_STAT_LOWFREQF, MICFIL_STAT_LOWFREQF);
>  	}
> =20
> -	regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg);
> +	if (regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg))
> +		return IRQ_NONE;
>  	regmap_write_bits(micfil->regmap, REG_MICFIL_FIFO_STAT,
>  			  fifo_stat_reg, fifo_stat_reg);
> =20
> -	regmap_read(micfil->regmap, REG_MICFIL_OUT_STAT, &out_stat_reg);
> +	if (regmap_read(micfil->regmap, REG_MICFIL_OUT_STAT, &out_stat_reg))
> +		return IRQ_NONE;
>  	regmap_write_bits(micfil->regmap, REG_MICFIL_OUT_STAT,
>  			  out_stat_reg, out_stat_reg);

[Severity: Low]
Can micfil_err_isr() return IRQ_NONE after already clearing an error status
flag?

fsl_micfil_runtime_suspend() enters regmap cache-only mode without
synchronizing in-flight IRQs, so a concurrent suspend can make a later
regmap_read() fail mid-handler after an earlier write-1-to-clear succeeded:

CPU0                              CPU1
micfil_err_isr()
  regmap_read(..., STAT)
  regmap_write_bits(..., STAT)
                                  fsl_micfil_runtime_suspend()
                                    regcache_cache_only(..., true)
  regmap_read(..., FIFO_STAT)
  return IRQ_NONE  <-- already cleared a status flag

If no other shared handler claims the interrupt, the IRQ core counts a
serviced interrupt as unhandled.  Reading all three status registers before
clearing any flags, or tracking whether a flag was cleared, avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208111208.5892=
6-1-phucduc.bui@gmail.com?part=3D6
