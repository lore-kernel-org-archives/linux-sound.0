Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904242;
	b=fCCskg55jDBK0ijjyP9O/BnPpnw+uRobG7KISQcCKAnVUjj0sVg6SktkhQ1SLDe8oGM4
	 5JfhNdSVmeDKOdVdCRmlZeILxfOPHx3Jj0pPKc5MtXkpR5FzEVJuM2bcCbg0gWP8EY2Q9
	 0aar+q1WXs7vPMSWENkuL0DnlsCPZ1X0QfJDBEHdNwk7m9Axsn8Hp4vlMldezXWUIbttj
	 bgeDpV1t253v6qJK4Ee5QU8CNRP0OxAiQhhEsw8vHqBBoAB4eM8E45FVjCTQrq7f9FPTA
	 DfvLUBSO56xApZhExzT51OewZr2YoC7aO06FOWy/OPTjnbqlnzdXlL+5r9DQfpkAVVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZzSambjLxICmxGnmfkTe1aKKSJI5OB051EyqYI0xUa0=;
	b=xqNIFoIZ/MLYg9Ob3mG9Ulj2t1QE/DVvgfxFWgatEq76p5Crr6wDTIVRZb50IdtgpKVu
	 dchYDvhEbcIOJpuuqRbtrXhMb+Ya61ayBECAqoeqENr2rNP56mF71bMM2p8ksf26LsM4x
	 rYubBUT6fEBDNQL0Hu9h9CpXJGOV0GeKNd/7vdf6haxo8z2Lc6XjG+2Bg3XVhSXPlM9pM
	 Bh+QtiFxI6101iiULKGy9GcwdxVppIKPVz8tV3D4Xm5G65RytRZx6slNaqmLCC/pWJm7x
	 wG1tYMPyBxio8F2k36GQ7QL/4kx5lXj6JA7bgB4C+jhGHGEloA6/Bvn8CGIJZvO46mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdvbUnW6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 750C6606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 12:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdvbUnW6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F95F1F0092B;
	Thu, 10 Dec 2026 12:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904242;
	bh=ZzSambjLxICmxGnmfkTe1aKKSJI5OB051EyqYI0xUa0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FdvbUnW6NkffyHQWkPGWRZNLS4+SBq1CyZi4RnVAoOJvy50MaS+N9RW/2AWkt3rjI
	 EZnlEKf+YQ/r2XJS/MHGqFOe3m4oamvXo7hqNcVaEUZSrzOkgpPI1HyJx1Y/+cBr41
	 xDdxFQs+aI7gq1c/UHyEoWNEdWWtMDfkdhvB2OlSBllNby6YmwEnEeFWf6jYzd6BMp
	 LtVzEU+bGOu6ufnNceMXVfZZVYngHojo34U0JjtjjA1OUjwi0UO4u07gl7mMFQWtOp
	 SIJrJxyQsFs7lge1+j+LbHptfaTBlQBDswKAR78Jvl6FAXF0Kjz0a57o5FAf6hVHGZ
	 cdXX5kf3Xz/hw==
Message-ID: <sashiko-outbox-260978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 07/10] ASoC: amd: vangogh: Use
 devm_pm_runtime_enable()
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210114805.355101-8-phucduc.bui@gmail.com>
References: <20261210114805.355101-1-phucduc.bui@gmail.com>
 <20261210114805.355101-8-phucduc.bui@gmail.com>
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
Date: Thu, 10 Dec 2026 12:04:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: amd: vangogh: devm_pm_runtime_enable() masks IRQs on
  re-probe
--

commit 610457d5daa0a70f6dc990d484e9087f7bbe4480
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: amd: vangogh: Use devm_pm_runtime_enable()

This commit moves runtime PM setup ahead of component registration in
acp5x_audio_probe() and switches to devm_pm_runtime_enable(), dropping
acp5x_audio_remove().

> diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangog=
h/acp5x-pcm-dma.c
> index 8b09e66610b52..f9b67fa9259a8 100644
> --- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
> +++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
> @@ -400,6 +400,15 @@ static int acp5x_audio_probe(struct platform_device =
*pdev)
>  	adata->i2s_irq =3D status;
> =20
>  	dev_set_drvdata(&pdev->dev, adata);
> +
> +	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
> +	pm_runtime_use_autosuspend(&pdev->dev);
> +	pm_runtime_mark_last_busy(&pdev->dev);
> +	pm_runtime_set_active(&pdev->dev);
> +	status =3D devm_pm_runtime_enable(&pdev->dev);
> +	if (status)
> +		return status;

[Severity: Medium]
Can switching to devm_pm_runtime_enable() leave ACP_EXTERNAL_INTR_ENB
cleared on re-probe while the device is marked RPM_ACTIVE?

devm_pm_runtime_enable() registers pm_runtime_disable_action(), which
calls pm_runtime_dont_use_autosuspend() before pm_runtime_disable().
Under CONFIG_DEBUG_TEST_DRIVER_REMOVE, unbind synchronously runs
rpm_idle() -> rpm_suspend() -> acp5x_pcm_suspend(), clearing the register.

When acp5x_audio_probe() runs again while parent pci-acp5x stays active,
acp5x_enable_interrupts() does not re-run.  Because probe marks the
device RPM_ACTIVE, a PCM open before autosuspend expires skips
acp5x_pcm_runtime_resume() and stalls without DMA interrupts.

Restoring ACP_EXTERNAL_INTR_ENB before pm_runtime_set_active() (or
leaving the device suspended on probe so the first runtime resume
enables it) would keep hardware and runtime PM state in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210114805.3551=
01-1-phucduc.bui@gmail.com?part=3D7
