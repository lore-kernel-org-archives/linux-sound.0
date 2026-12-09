Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824708;
	b=a0papnSJgpZYGpoEH3Svy9xBrg+p8DELippf7VSydWZV+VVrYnpU4LcV0uzTPoMEsDbA
	 lq2HuuXeFHXLiNo4Y+5bhTLtysZQsSoAwu5BM46PyVqZcWbrfw0/x5aNsKfDVgIiIDtll
	 J7WQ/KEUWLPvcZedQ3mTcflytOuTMuyP+9cUm1wMNh86SPGT9wX8MR630d9G36S8KPSSV
	 maGnCHvDvnB0VnVDvlZIhYqjwJmhSr3WljBbvcbB65XeIWGZazhYdPZpXlXK+LJpBv0s9
	 PB5QYyaI8xRc2TM23ky363jDnKt5c4krSi7GqJchznwYuNUxlt6ymiaEf5i7s3iV7qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824708;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uEjKFco+ue1q1wRR9/i1Rjol8X5AXs4Wn1+1VNFUICU=;
	b=Xj4ERSzCUv0v0V+t1taQc8eO6j3lYfEV02MgTZo6aSHkhXTHhlGZYQoYB3nDIwK+Hk0Z
	 Ro7T9fohdQRq8AgCEkz7SI8SBmFP/U3OYhO2TvyIfysQ+fcKXSrWWI8K6BMz6+MLF0YlC
	 rZkd66QfokJpCZnBG2Q2bLTP9s/2VL+2v5Uhae/sDBOqlOnWRLUwfAYra2t2dtKbZhYm1
	 CQGTpcfFAsjwZJBpBaz0Rh9MKw1wyjhqrg6/vZyrXnNwpQkdxV6SsR6DeOFX3g0HVsm4U
	 Mh7ek2QoR96fgRNSoLjpPCHlm0CFiuozkVxNugbiyzO1QShtxxhPgqVnw0Y4NjTHpyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N67eSdAz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0C5606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N67eSdAz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 148E51F0092B;
	Wed,  9 Dec 2026 13:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824708;
	bh=uEjKFco+ue1q1wRR9/i1Rjol8X5AXs4Wn1+1VNFUICU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N67eSdAzmPkfnEf/EdS3eAORn1gVaGkXnW0aYcHbgRFFuX/w/YisfZDow1HogH7wH
	 8+k8M0hdQBDaXcCEDc7X//QhXpVg4acDcWg5rmgV3kDwhleGSb16htz0qsmV0iGM98
	 9TzkCijaZnrl6bpdoSvxC4JBuAGDbGRuErvICAhJVrWlsyG5G41nxkJAdRwInWowX/
	 jDUxpD+rznKl0vntUG29foKY/DRU/mEDH1IB9eUGDeBeGwKXQt/0ZffMfRYDfMQsWf
	 F+rAMslVAgA8j/GQ81YPSYVjfGa1DNed7xmWKmLMFcV03mrTWsCokvAcu0+a7a07cg
	 tTGSArYK70rfA==
Message-ID: <sashiko-outbox-258864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] ASoC: fsl_micfil: Use devm_pm_runtime_enable()
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209133851.1244-6-phucduc.bui@gmail.com>
References: <20261209133851.1244-1-phucduc.bui@gmail.com>
 <20261209133851.1244-6-phucduc.bui@gmail.com>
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
Date: Wed, 09 Dec 2026 13:58:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: fsl_micfil: runtime suspend action registered after
  shared IRQs
--

commit a2f1695cdf90c8990c729c01f4cedf0fa89c55ca
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: fsl_micfil: Use devm_pm_runtime_enable()

This commit converts fsl_micfil_probe() to devm_pm_runtime_enable() with a
devm action to runtime-suspend the device on teardown, removing
fsl_micfil_remove().

> diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
> index 206a587a0df37..972ddf3a81a64 100644
> --- a/sound/soc/fsl/fsl_micfil.c
> +++ b/sound/soc/fsl/fsl_micfil.c

[ ... ]

> @@ -1622,16 +1630,27 @@ static int fsl_micfil_probe(struct platform_devic=
e *pdev)
> =20
>  	platform_set_drvdata(pdev, micfil);
> =20
> -	pm_runtime_enable(&pdev->dev);
> +	ret =3D devm_add_action(&pdev->dev, fsl_micfil_runtime_suspend_action,
> +			      &pdev->dev);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_pm_runtime_enable(&pdev->dev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does registering fsl_micfil_runtime_suspend_action() and
devm_pm_runtime_enable() after the four devm_request_irq() calls gate the
clocks while the shared IRQs are still registered?

Because devres runs in reverse order on unbind or probe failure,
pm_runtime_disable() and fsl_micfil_runtime_suspend_action() execute before
devm_irq_release() frees and synchronizes the IRQs.  That allows a running
ISR to race with clk_disable_unprepare(micfil->busclk).

Under CONFIG_DEBUG_SHIRQ (or if a shared IRQ fires in that window),
__free_irq() invokes the IRQF_SHARED handlers after
fsl_micfil_runtime_suspend() has set regcache_cache_only(micfil->regmap,
true).  The four ISRs ignore the -EBUSY return from regmap_read() on
volatile registers and pass uninitialized stack variables (such as
fifo_stat_reg in micfil_err_isr()) to regmap_write_bits().

Moving platform_set_drvdata(), fsl_micfil_runtime_suspend_action(), and
devm_pm_runtime_enable() before the devm_request_irq() calls would ensure
the IRQs are freed before the device is runtime-suspended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209133851.1244=
-1-phucduc.bui@gmail.com?part=3D5
