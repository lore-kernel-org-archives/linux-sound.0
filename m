Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506716;
	b=mCRLLjtBtIWXv1GuwCBxpMIx9B/q0YR8EERv4qOQCIP21U8nVkhQRgWPsHUcKr0oeflZ
	 7K+MxtCVNYtXzuAdkKY7MV29HuZarFdIuQCfNGdlDS6ilSrRPeg0q81WlGFrRfTdGx2lx
	 fJEfpp4qcWK7SjZcuDCE6aG8EJtsBYVaz8572SHVTALZxTalp8uAZTEuKuCdzJOG0nQAw
	 w0AmqwPRtLLtD7ty7fTSssXnuyHSLoN0OEVPZhM2jA2BIfUyAkImjO5Tuug722eaTGa5f
	 9FdUKikydJMT/B2OwgAum8n2mxS6nPzSSOvDfV5HyoLKdEdmRyrWzO+L3dsSFXz6hmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nElGiec8U0UqqZu+vMl5YZise+u9U93gjf4cIEQ8QuU=;
	b=Qk9hqeLZh3FGQHfYCvXnMi81CpTWGCedeMtzA44bzOMUOfIxRh6JMeQR5uNssnkAYoXS
	 kwrjniLAPTPeDNFT9fufjWYwI4n2nXexW5L9ysn62v4M3OmQUUGYvm8Gzyt7jkRglH+Ms
	 6Y2ioDUVEuYpUKOBGE3MOpRV5qmJBede3pZxN1YCKhQqt1f7BXmBbnPmIbSTGrxGzwXcs
	 jSxKB0GgS/I0ZVcR3/YlRCtmPJZzgDCO4UZbGwkAvFtb1bEZ0zH9GoOW4WAskUEzt3WnH
	 KG2YZQM68xPEiMoF0nKRi/Y/o25dDl4zHFXxiSzKLy+Y4Fd36A395A6pkn6sgDb+3nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsET4SXJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BEE606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsET4SXJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A0AC1F00936;
	Thu, 17 Dec 2026 11:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506716;
	bh=nElGiec8U0UqqZu+vMl5YZise+u9U93gjf4cIEQ8QuU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TsET4SXJ4/Tk4nmxRqT6QjwNEryfYAeUACBnzoMr8Yofu/KEihLBJpD972xDPWIBb
	 sFkEnhs8T54RYcDJqh/PxefiLqs6dlxns13Q1LcJKsJNNW8bYR6ibSuXwuI7G4UeGJ
	 9zp+OeCzRbi96Vytar5vL4pvKke5cdPAfHnYm0/B0zQD2F0aS3OccUPkfOwuackx0w
	 TMXKqTrS0KhyppdguSwrJxJB++z4MdqB/fCn+kmxyPb/lBH2EJVStfCVR/634JxqtL
	 8/lmHu1urZrgqOgrf5uqWVdesN6CXs9avbfjBDnjCDOgfp4BpyoqFRkjOpSHub/k/a
	 WFodaXXHNE+hQ==
Message-ID: <sashiko-outbox-275133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 21/23] soundwire: amd: check for NULL manager
 drvdata in sdw_amd_startup()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-22-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-22-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:25:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soundwire: amd: UAF in sdw_amd_probe() unwind while parent
  PCI IRQ is active
--

commit 669048ddbbf0824f615e45ecd551c0806a079538
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: amd: check for NULL manager drvdata in sdw_amd_startup()

This commit adds a NULL check on the dev_get_drvdata() return value in
sdw_amd_startup(), logging an error and returning -ENODEV instead of
passing NULL to amd_sdw_manager_start().

> diff --git a/drivers/soundwire/amd_init.c b/drivers/soundwire/amd_init.c
> index 50e487e409a9b..4f1c2eaee70fd 100644
> --- a/drivers/soundwire/amd_init.c
> +++ b/drivers/soundwire/amd_init.c
> @@ -172,6 +172,10 @@ static int sdw_amd_startup(struct sdw_amd_ctx *ctx)
>  		if (!(ctx->link_mask & BIT(i)))
>  			continue;
>  		amd_manager =3D dev_get_drvdata(&ctx->pdev[i]->dev);
> +		if (!amd_manager) {
> +			dev_err(&ctx->pdev[i]->dev, "SoundWire manager not probed\n");
> +			return -ENODEV;
> +		}
>  		ret =3D amd_sdw_manager_start(amd_manager);
>  		if (ret)
>  			return ret;

[Severity: Medium]
Can returning -ENODEV here trigger a use-after-free of ctx, pdev[i], or
amd_manager in the parent PCI interrupt handler?

Both snd_acp63_probe() and the SOF ACP probe paths register their shared
PCI IRQ handler before calling sdw_amd_probe().

After commit "soundwire: amd: fix *sdw_ctx leak when sdw_amd_startup()
fails", sdw_amd_probe() publishes *sdw_ctx before sdw_amd_startup(), and
on error clears *sdw_ctx and calls sdw_amd_exit() without synchronizing
the parent IRQ.

If link 0 starts and enables its interrupts before link 1 hits this
-ENODEV path, a concurrent hardirq can race with teardown:

CPU0                            CPU1 (<hardirq>)
sdw_amd_probe()
  *sdw_ctx =3D ctx
  sdw_amd_startup(ctx)
    link 0: start + enable IRQs
    link 1: !amd_manager
                                acp63_irq_handler()
                                  if (adata->sdw)
  *sdw_ctx =3D NULL
  sdw_amd_exit(ctx)
    platform_device_unregister()
      amd_sdw_manager_remove()
        cancel_work_sync(...)
      free amd_manager, pdev[0]
    kfree(ctx)
                                    adata->sdw->pdev[0]  <-- use-after-free

The same race affects acp_irq_handler() and acp7x_irq_handler(), and can
queue amd_manager->amd_sdw_irq_thread after cancel_work_sync().  On ACP7x,
sof_acp7x_handle_sdw_manager_irq() reloads adata->sdw without rechecking,
causing a NULL pointer dereference if *sdw_ctx is cleared in between.

Having the caller free or synchronize the parent IRQ before calling
sdw_amd_exit(), matching the normal remove path, would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D21
