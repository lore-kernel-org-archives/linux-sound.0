Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730725;
	b=27qLj9SDR2t0b3K7yeDjl2eAxngyONOUhhCf1l6HQfMdAPJ8MSEsG0x5RC2bK/QMofXe
	 ODwAIUHBalvAn34ND701pTdpVySAASRRUGgbHyvNRqSOacHDXheY8p8IoexXuyrCEBHLy
	 UHDzxU5obV3u9C9YTQuNmDV1Yr+lCiw394vx5lUSL5OZzX1sg+c9bDJGrP9+LhyFDonSX
	 zhji80Ue2VlGN3fi54BZX1tf8wzcnYezf7epdndV0vD84AleauhJqPY8lPWp25dfQsG0n
	 EQnxHuvhahSki7i6AoQh7y5PVKAU6oEvXBbD6DbAfap+zez9V3YbGpURtYUvempNJbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P6RWgGyaMbPNQMs8xae8rz+6WTEETC0nH/YJEyz3ois=;
	b=WZn7N4ZDS/r36rWr0nBbVTlCdJMqQ1/wLg4E1f5ISR/GqsvPCVibgb39zkSIiytYItie
	 jkFfz8OhZPhyIuJjI4wvhkzY1IHO0M42lydXc89t5BBAzw0G8ZgMljKsoIKPWGEovh7An
	 jLRG5pw0+5/Owg6t+3uJjfrPdXVs2VQs+z5/vOMggyXb24pj+FftKuX7dXTH55kkEYlvO
	 BIMKazDMoLDzo7jk4l0eBq3ODt1voDjZqJ4u5c7TZrh65Y9w1yH1kt82dWj6RTmA3/f/p
	 kiqzR8jRJ/AIQAnRELf3ORjvExsunQlish3Q2tu6LGRKhnT82Hu6saoxo9eb/d+TTgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHNfDOZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B55606A32F
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHNfDOZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA96C1F00936;
	Tue,  8 Dec 2026 11:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730724;
	bh=P6RWgGyaMbPNQMs8xae8rz+6WTEETC0nH/YJEyz3ois=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QHNfDOZ5cN52riumuk9duYNgzyQjcr3KW7W+doNpPXn9r4Gn1j6Yv3BPDFJggf1IS
	 aCVhL1rTbVrndJQ6isKo0bhoVU5v4t5oRghi6+D8IfuJssMn2kROXvOZ6Wqfih7z9M
	 QeHYNrPgWfp5dPn23/kxeH+vaXxYH9zxmb9ol8s6bTEA0LQ0NWT9nentPoWSI6hE7z
	 mmmXwrJQ9EmmMBJcWHS1ohC5O+pILw/QxHEoQrchW2/lyHRbwayYv2bIbWjWT2YC9v
	 0Xl7zwh6WSkelsoQCuYvjTUNzLQW5GTrQAfxAJhURY0rqqBQMqsnPpAuzfZxkN3EZi
	 Dnks9fV2QtnyA==
Message-ID: <sashiko-outbox-256349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/10] ASoC: amd: raven: Use devm_pm_runtime_enable()
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208111409.59054-4-phucduc.bui@gmail.com>
References: <20261208111409.59054-1-phucduc.bui@gmail.com>
 <20261208111409.59054-4-phucduc.bui@gmail.com>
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
Date: Tue, 08 Dec 2026 11:52:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: amd: raven: PM enabled before INTR_ENB restore in
  acp3x_audio_probe()
--

commit f6d7807631a0b0d45920852875c6dee78d17e776
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: amd: raven: Use devm_pm_runtime_enable()

This commit moves runtime PM setup before component registration in
acp3x_audio_probe(), switches to devm_pm_runtime_enable() so
acp3x_audio_remove() can be removed, and restores mmACP_EXTERNAL_INTR_ENB at
the end of probe.

> diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/ac=
p3x-pcm-dma.c
> index 700c0ca20e181..b397559143bc9 100644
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
> @@ -422,17 +431,9 @@ static int acp3x_audio_probe(struct platform_device =
*pdev)
>  		return -ENODEV;
>  	}
> =20
> -	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
> -	pm_runtime_use_autosuspend(&pdev->dev);
> -	pm_runtime_mark_last_busy(&pdev->dev);
> -	pm_runtime_set_active(&pdev->dev);
> -	pm_runtime_enable(&pdev->dev);
> -	return 0;
> -}
> +	rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
> =20
> -static void acp3x_audio_remove(struct platform_device *pdev)
> -{
> -	pm_runtime_disable(&pdev->dev);
> +	return 0;
>  }

[Severity: Medium]
Can enabling runtime PM before restoring mmACP_EXTERNAL_INTR_ENB leave
hardware interrupt state out of sync with runtime PM?

On re-probe after devres teardown ran acp3x_pcm_runtime_suspend(),
mmACP_EXTERNAL_INTR_ENB is 0 while the parent PCI device may stay active.
Marking the device active and enabling runtime PM before
devm_snd_soc_register_component() lets snd_soc_card_rebind() expose the PCM
device before the trailing rv_writel() restores interrupts:

CPU0                                 CPU1
acp3x_audio_probe()
  pm_runtime_set_active()
  devm_pm_runtime_enable()
  devm_snd_soc_register_component()
    snd_soc_card_rebind()
                                     PCM open
                                       pm_runtime_get_sync()
                                       (already active, skips resume)
                                       <-- mmACP_EXTERNAL_INTR_ENB =3D=3D 0
  devm_request_irq()
  rv_writel(1, ...INTR_ENB)

Because acp3x_audio_probe() holds no runtime PM usage reference, a stream
that opens and closes after component registration can also trigger
acp3x_pcm_runtime_suspend() once the autosuspend delay elapses, after which
the trailing rv_writel() writes 1 to mmACP_EXTERNAL_INTR_ENB while runtime
PM considers the device suspended.

Restoring mmACP_EXTERNAL_INTR_ENB before pm_runtime_set_active() and
devm_pm_runtime_enable(), or holding a runtime PM reference across probe
initialization, avoids both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208111409.5905=
4-1-phucduc.bui@gmail.com?part=3D3
