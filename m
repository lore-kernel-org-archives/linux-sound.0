Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733325;
	b=aivXo5LjlJmaMRkHDPDdfvMZixpkTWJ7+eUufPwexJda48TBLfxektySgj1b60rc9C+3
	 dFnc86/FfTJFls3tYt61P6rtwJTzEwAE9aM2mhwzHWDHJomKeNpE/Yno+89ENZk9mtRGo
	 mhjOZEq5p3/518jlppySA3/gkpXxlQKh4hcoKl8hsfO33o0XFveWFlgjmY3Lho8PMCjkF
	 LNP5AEguQxJbPa3MO7hwW/HVUiZawJ1Aq70GROxiqZShfj+Xg4XiTCStaX5/qdV7hTXsS
	 YAMn0QFiIWlXSCjIJUOpz+3JqPwcA0xDN3PaGMDjHGWiHhuMpYbRuxzKxvQY3zkKUYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Caxf4bpjJHI/X8835ROCCzjXPx6a8ul8dG7Tdzty4SI=;
	b=Sk9sGWPZhJoI978SNS+d+hCpxGKg3s/rAYOw1AtDZ9b/lNg520+0QPODNYtoJjs6xgkz
	 4DjatKYoZ0e1hS8N8tg+2E+rD0YG2eDAs2S9hmbqGb1/B4Q4bSzF9Im75k+Fclec5k2ts
	 PFJ31acQmkNF4ixlUuCYl5QJo0GmkWBAHGGF7R1VVZjJOn+lT7wWR7+VjTYgJqPRP+sdK
	 F7DQ7RJrzLglTXfWKvzAomQ/LAW464n2q08Byy2MZwqPCYhsBGG1Qgtune9IxNyRJHR4/
	 9Wo7jF5xG0Unmjt7AXoeEO1wGyfoNV4U0mE93T5v9cGN9TuCZD/BYww6W42EiPIxFOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/y7vm5Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5A8606A336
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 12:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/y7vm5Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6EDF1F00936;
	Tue,  8 Dec 2026 12:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733324;
	bh=Caxf4bpjJHI/X8835ROCCzjXPx6a8ul8dG7Tdzty4SI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A/y7vm5Qdn3MLMYa34DdfbIg+CYAUMds7MZcRm9iE1ukAn4SzOcdK2aEW2xM57s+f
	 Mglm3HLU6LopiJHPjdqh4iqZDajRnD5DCp/GD5aWJIvDaZNLke5WZkmaYQaHxHHZBP
	 jba+p3YCGEAKp5D3fuumr9pYd2qxnO13xhBy//VmFC7HWBuHz6u7WmI4QvdL3xNsA5
	 duz463O7MftBLLEmhYrQwLIG6dE/ekgjqoNZf2G1BwFwbfstJTQLlq/Tr4Xkq6nBdX
	 P3+onVoIcNSB/rsFceJtnYMaqjuwLB9ISII7pRaXgfsaYsrtl64fRnlgzjyHOE/TvJ
	 hCesAwvprsMbA==
Message-ID: <sashiko-outbox-256474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/10] ASoC: amd: vangogh: Use
 devm_pm_runtime_enable()
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208111409.59054-8-phucduc.bui@gmail.com>
References: <20261208111409.59054-1-phucduc.bui@gmail.com>
 <20261208111409.59054-8-phucduc.bui@gmail.com>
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
Date: Tue, 08 Dec 2026 12:35:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: amd: vangogh: acp5x_audio_probe() restores IRQ enable
  after PM enable
--

commit 783839e5bff6b68ef0e432c98e75848eabda4b8f
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: amd: vangogh: Use devm_pm_runtime_enable()

This commit moves runtime PM setup ahead of component registration,
converts it to devm_pm_runtime_enable() to drop acp5x_audio_remove(),
and re-enables ACP_EXTERNAL_INTR_ENB at the end of acp5x_audio_probe().

> diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangog=
h/acp5x-pcm-dma.c
> index 8b09e66610b52..01c1e8c8c18df 100644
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
> +
>  	status =3D devm_snd_soc_register_component(&pdev->dev,
>  						 &acp5x_i2s_component,
>  						 NULL, 0);
> @@ -413,17 +422,10 @@ static int acp5x_audio_probe(struct platform_device=
 *pdev)
>  		dev_err(&pdev->dev, "ACP5x I2S IRQ request failed\n");
>  		return status;
>  	}
> -	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
> -	pm_runtime_use_autosuspend(&pdev->dev);
> -	pm_runtime_mark_last_busy(&pdev->dev);
> -	pm_runtime_set_active(&pdev->dev);
> -	pm_runtime_enable(&pdev->dev);
> -	return 0;
> -}
> =20
> -static void acp5x_audio_remove(struct platform_device *pdev)
> -{
> -	pm_runtime_disable(&pdev->dev);
> +	acp_writel(1, adata->acp5x_base + ACP_EXTERNAL_INTR_ENB);
> +
> +	return 0;
>  }

[Severity: Medium]
Can enabling runtime PM before restoring ACP_EXTERNAL_INTR_ENB expose
the device to PCM users while interrupts are still masked, or race with
runtime suspend?

On re-probe after driver unbind, devres teardown runs
pm_runtime_dont_use_autosuspend() -> acp5x_pcm_suspend() and clears
ACP_EXTERNAL_INTR_ENB while pci-acp5x stays active.  acp5x_audio_probe()
then marks pdev->dev RPM_ACTIVE before restoring the register:

CPU0                                 CPU1
acp5x_audio_probe()
  pm_runtime_set_active()
  devm_pm_runtime_enable()
  devm_snd_soc_register_component()
    snd_soc_card_rebind()
      snd_card_register()
                                     soc_pcm_open()
                                       pm_runtime_get_sync() -> RPM_ACTIVE
                                       <-- ACP_EXTERNAL_INTR_ENB is still 0
  devm_request_irq()
  acp_writel(1, ...INTR_ENB)

Because pdev->dev is already marked RPM_ACTIVE, pm_runtime_get_sync()
skips acp5x_pcm_runtime_resume() and PCM interrupts remain masked during
this window.

In addition, acp5x_audio_probe() holds no runtime PM reference on
pdev->dev, so a concurrent PCM close calling pm_runtime_put_autosuspend()
can allow pm_runtime_work() to run acp5x_pcm_suspend() before the final
acp_writel(), leaving ACP_EXTERNAL_INTR_ENB set while RPM_SUSPENDED.

Restoring ACP_EXTERNAL_INTR_ENB before pm_runtime_set_active() and
devm_pm_runtime_enable() matches initial boot behavior and avoids both
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208111409.5905=
4-1-phucduc.bui@gmail.com?part=3D7
