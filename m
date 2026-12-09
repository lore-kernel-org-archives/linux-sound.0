Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824552;
	b=kJcvWl9vcvqKv0DeQMWmu4UkR5YCAwZKY5jwrlT401B/8CS4OVXUZOnNdgo01/3OIKV0
	 Z5NiaKaWZCRJgYdAL0kjurW1x3YESIIH566McrvidIcwOUgbStczVUGqilXNF/xa828un
	 9B9TGmiw+j2wii4EZ8xVP+KlFhO+4Te5GRDqRizw3iK+AKaXP26pWAjoue1CSQGR10C/g
	 LWbOjFu4v1MPjD4sdzcxagCE/hul7w17iDH3Qfz5firGGYFaQxfoSpZswePcZLTEvJGih
	 8MVv0jbLA2NZ2BSuXpGKU+YSWi6adAgt/MlVxFSaVveN51/kCRUDPXRbwRnTi1UoQAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rWDF+LLQu3dF7v4Z3mt+3fXvGLGNzFXuyzUtVBub0MI=;
	b=OiowdEO9Jn2CclMWdDUhh8JLjmT886vX9U/ZIqUbmUWjkO/9CIZLdp0X+EX3AgSS/Lgk
	 9eQevVcMjv/23Ca5P991oFYQOPDAYCCN65SFWGfD/ke2a65VOm22MulFgPpeJhjWWbqR5
	 FKmhDRP+kRQoLkT7InlXrITR0vUvMd6dIcHldFRnJ07erCwvJVTWL+mkDJxGrobu0ICom
	 HE1zo7XW30+f09I1jHpuRXhpYHArs5c2JczDAlD286151wrt+rkXD9iohaYUO7/SIlr2F
	 arPvzmMwfaMKdYwGHbSUEaVTXBGUuRbUIEageXYHKYURgWuvlUJpcN4PAh8p4bc+kbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmHaqix7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C003606A338
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmHaqix7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B6A81F00A04;
	Wed,  9 Dec 2026 13:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824551;
	bh=rWDF+LLQu3dF7v4Z3mt+3fXvGLGNzFXuyzUtVBub0MI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jmHaqix70J4iJLkWujzdCY0tQG4gneebGnEKrx3SPTuvaQkmc1JfdcHY8U9KAZE2N
	 w4JgGYNT6aNAsmNVfaSgd57cy/nk1osmKpG+mYGJ1QMGFFir6Tw5nj/UVUeArDY6H/
	 drAc95xoqcilvsh9ZT8LsdIKQzy+bS6V0fXnG0ee1GQmYO7Os7QnjXBQn86LU4mp6K
	 DexO4Le2HZHgtEbzhVNL5ArL5qujbFANEpJpwUTLyq0GtytbMMrQqklpJilhpGlrt0
	 pyzahs91dKYDFl63JeK4hipyFatCy/W/wjri4cyScPxSeS2faS6VJUEUU3irxPMyf4
	 U20KHYVMP1IyA==
Message-ID: <sashiko-outbox-258856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/6] ASoC: fsl_micfil: Fix clock leak on remove with
 CONFIG_PM=n
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209133851.1244-4-phucduc.bui@gmail.com>
References: <20261209133851.1244-1-phucduc.bui@gmail.com>
 <20261209133851.1244-4-phucduc.bui@gmail.com>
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
Date: Wed, 09 Dec 2026 13:55:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: fsl_micfil: fsl_micfil_remove() suspends before devres
  teardown
--

commit 21fb0b8ec5e8fdd5a35dfff88321dea623ac4382
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=3Dn

This commit calls fsl_micfil_runtime_suspend() in fsl_micfil_remove()
when the device is not already runtime suspended, so clocks enabled in
probe are disabled on remove when CONFIG_PM is disabled.

> diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
> index 976cac4ba3833..e5eec68d0d911 100644
> --- a/sound/soc/fsl/fsl_micfil.c
> +++ b/sound/soc/fsl/fsl_micfil.c
> @@ -1692,6 +1692,8 @@ static int fsl_micfil_probe(struct platform_device =
*pdev)
>  static void fsl_micfil_remove(struct platform_device *pdev)
>  {
>  	pm_runtime_disable(&pdev->dev);
> +	if (!pm_runtime_status_suspended(&pdev->dev))
> +		fsl_micfil_runtime_suspend(&pdev->dev);
>  }
> =20
>  static int fsl_micfil_runtime_suspend(struct device *dev)

[Severity: Medium]
Can calling fsl_micfil_runtime_suspend() here double disable micfil->mclk
and gate clocks while the ASoC component and shared IRQs are still active?

__device_release_driver() runs fsl_micfil_remove() before
devres_release_all(), so the devm-registered ASoC component, PCM
dmaengine, and four IRQF_SHARED handlers are still live.

If the device is unbound while a capture stream has run
fsl_micfil_hw_params(), fsl_micfil_runtime_suspend() puts the regmap into
cache-only mode, disables micfil->busclk, and calls
clk_disable_unprepare(micfil->mclk) without clearing micfil->mclk_flag.

When devres_release_all() later tears down the component, closing the
disconnected stream calls snd_pcm_release_substream() -> do_hw_free() ->
fsl_micfil_hw_free(), which sees micfil->mclk_flag still true and
disables micfil->mclk a second time, underflowing the clock count.

fsl_micfil_trigger(SNDRV_PCM_TRIGGER_STOP) writes also only hit the
regmap cache, micfil->mclk_flag races without locking, and kcontrols or
shared IRQs can still access the clock-gated cache-only regmap.

Commit "ASoC: fsl_micfil: Use devm_pm_runtime_enable()" later fixes the
component and PCM teardown order, though this patch still breaks
bisection and standalone backports.

Even after commit "ASoC: fsl_micfil: Hold a runtime PM reference in IRQ
handlers", the four IRQs are still requested before runtime PM setup in
probe, so devres teardown still suspends the device before free_irq().

A shared IRQ firing in that window gets -EINVAL from
pm_runtime_get_if_active(), bypassing the !pm_ret check, and acts on
uninitialized stack values after volatile regmap_read() calls return
-EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209133851.1244=
-1-phucduc.bui@gmail.com?part=3D3
