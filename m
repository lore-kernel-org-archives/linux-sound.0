Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904008;
	b=SCeDWjIOLrXsw8dJGTZZvmwSRqdwnSv9TZgwg78PdFu7fJsQ7nsLmxI0fjJuI68w8qjh
	 f2yQ3Ek87YzvkzqLw+GJp4dJRWMoC1YdfltrsLAFxw7Tibw2JIxbdSCTktLvTYAeYe212
	 VCcxzbg8jJyRDYHbBrcZWMXjtE775fRXP/KpKp5vOl91sxkjPFsKmAmqlOFgy9AqM4ebG
	 vE4GUgjBcNigIM5P0OgPBqGvbQdXEBbx1op5EeUwEtiSGoxpYA++9GazBd04BMh4lFmPR
	 zj9ldA720TakXIECtJxjbwKBdBiC4Drpxx7SbS/dnI9OSE//lpbooEzAmzniHbixokA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904008;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bOYrbmoU3oZh2JatRnHvrPYtG1sNRp0ZLvKVEKvtnEE=;
	b=cjfDV0hpuE/VBFlwRwSCl8gteFYmGbaXwsZvRU7QrtaaDebYAqgCai1XHLOQOPmQj5xS
	 JGusraoDzhO0vxm1Qg6It//5Uc2XrqfwnYhwaAHTNFRs22GMVQ9MB26dlE3qyYyuF/16c
	 Z1lVVzitGKWbEIFFWlYfR3yG5u2bEVXNbNWy5l39HblQfmevlJspxl2GqNo33ScpGsT4A
	 JHLaRSE2cUbNtnBpIGFcTQUycLzqY/vXKb7KlGm3X1vnpBpGIYXTrnkBKnbpaIhoEMCG2
	 00I5mQYWenFQfSKudNCX+bTjqKjvJpXSepYvccFOILcdjK0phev/bWr80QJycj/grhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUDZaz7j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD64606A32F
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 12:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUDZaz7j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5047C1F0092B;
	Thu, 10 Dec 2026 12:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904008;
	bh=bOYrbmoU3oZh2JatRnHvrPYtG1sNRp0ZLvKVEKvtnEE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XUDZaz7jd9gHw5mXkD0xI2f3tCa67j+xKLC/drCcPt93Qv6+LU0F33zUTyxUaoftc
	 nyeHSjdIGIR1NmCycyqgXk1QEZ6jWJQLIssWWIPcAOsmmeRO+UnB3/1AuWYh5ETvP9
	 VpLzOVTnc68nnrFT8dxia2NupVhoHdfXxIkbdLfhbOWAXV6OaUuQpmtydUSUzGThXr
	 WNWs2yrzlsN7Ryaz82k5C8B+rA7Q0TaSwp7wkOkrXgmdhvsHG5glBF+d7QDtjKPhar
	 JGfJ8iTcrmpokJojiU44nWf6VQE3yRsBthcS663GBA6fQEy88LwVW8qpbyqga2zoaD
	 rbr1XrFSrwA9Q==
Message-ID: <sashiko-outbox-260966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 03/10] ASoC: amd: raven: Use devm_pm_runtime_enable()
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210114805.355101-4-phucduc.bui@gmail.com>
References: <20261210114805.355101-1-phucduc.bui@gmail.com>
 <20261210114805.355101-4-phucduc.bui@gmail.com>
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
Date: Thu, 10 Dec 2026 12:00:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: amd: raven: devm runtime PM teardown clears interrupt
  enable
--

commit d2c6d9c1e15f2446664fea490fb7326025723153
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: amd: raven: Use devm_pm_runtime_enable()

This commit moves runtime PM setup before component registration in
acp3x_audio_probe(), switches to devm_pm_runtime_enable(), and drops
acp3x_audio_remove().

> diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/ac=
p3x-pcm-dma.c
> index 700c0ca20e181..879c7b456fa9b 100644
> --- a/sound/soc/amd/raven/acp3x-pcm-dma.c
> +++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
> @@ -408,6 +408,15 @@ static int acp3x_audio_probe(struct platform_device =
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
> +
>  	status =3D devm_snd_soc_register_component(&pdev->dev,
>  						 &acp3x_i2s_component,
>  						 NULL, 0);

[Severity: Medium]
Can devm_pm_runtime_enable() leave mmACP_EXTERNAL_INTR_ENB disabled across
a re-probe?

Unlike the old pm_runtime_disable(), devm_pm_runtime_enable() registers
pm_runtime_disable_action(), which calls pm_runtime_dont_use_autosuspend()
before disabling runtime PM.  That synchronously runs
acp3x_pcm_runtime_suspend(), clearing mmACP_EXTERNAL_INTR_ENB to 0.

Under CONFIG_DEBUG_TEST_DRIVER_REMOVE, __driver_probe_device() holds the
parent PCI device active across remove and re-probe, so pci-acp3x never
re-runs acp3x_enable_interrupts().

acp3x_audio_probe() then marks the device RPM_ACTIVE without restoring
mmACP_EXTERNAL_INTR_ENB, so snd_soc_pcm_component_pm_runtime_get() skips
acp3x_pcm_runtime_resume() and PCM streams stall without DMA interrupts
until a full runtime suspend/resume cycle occurs.

Writing 1 to mmACP_EXTERNAL_INTR_ENB before pm_runtime_set_active() (or
leaving the device suspended until runtime resume enables interrupts)
would keep the hardware state in sync with runtime PM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210114805.3551=
01-1-phucduc.bui@gmail.com?part=3D3
