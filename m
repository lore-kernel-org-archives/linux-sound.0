Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336767;
	b=hOpJLCwSLUHTZSjddUkCKDDbNXSiZ9eQs40XzAldocP00oE1QCjxSsNCs+V0MfpBdDZ+
	 z0InxMRG8imi8UxBQZsn2Kv7gVN4RcVk00O2kD6P0+HEPJIWeF2v2PA/YJgvWIUqAozWk
	 Sjo+LyGS65HaQhEAoZjNtNhfJ242WX3AqTZJkNL/coP9uinroqOLTOCf/eKK9aXjJh9Nd
	 JgE7D14akPPGPxfZlwP+mM3QHk2ZoUkbUXJC1o3t0NNHgiiDpi3mSaot858YOYwGUBThY
	 U0xHsFOyVQ7fN/gfJPbpca5Yf5HVwc1KxEmOjb7wL/b+06vfnplm6b7siQhYU5OSzbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tm+Cuzz+CNl6rTleXF52Mp8lZPmu1GC/IYjkxnM24J4=;
	b=0sAUYOD66p27wFRREtRN28GhEaUZOuAsJdwRZwlpnP7EXOejrin0BtQiIHRXm8YI4FnG
	 ZEEFFAdcTK0tvdIyhGX/GpiDW1EFbkbANORcxcBZYmLWt8veWjzw0yOUhe7djSbrAGGbZ
	 hb5CroHS2CIAVUPbhCDgPh3/Vf+cmRHJb1joKSwEoHekGgDNDHJ0TPqeTC3/jp4ImqIcq
	 N586y/4Wl9l8emdcxna07aguJlm/2MjP9MY2GfP3oRU0Hj/OAKLCdvD528jYCqx7snTDy
	 t9v/GjiqhiEa6mcQVSaFKXiTsMAmZaRxFrFtUtPUGxzJZy/iVCjDCx7CFtd9NxWZNCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGgVW2c5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E5C606A31F
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGgVW2c5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D23041F00936;
	Tue, 15 Dec 2026 12:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336766;
	bh=tm+Cuzz+CNl6rTleXF52Mp8lZPmu1GC/IYjkxnM24J4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DGgVW2c5sdP+hmObeFoVXKb6eCZIdLiEq4TXHw1uXXTyqp92luCtRP78mz2ycm3pY
	 bi5T2MzKZA2/Nr92wNJAZaVTHMGrIL7z1AD99nBNZyfsV9+kq2+fD8f8iVcaHdNOeQ
	 nSM9SBVmKJlBv5ejMp7mjYzTh7XUFbIWl7PSjk0mprPAy3w7pf8gloC0WCQnh+28nS
	 mISx9J63ntsXUkgb41y9FfilD3PZfTMWdxnzH+ocOdj3HuIe53abli8CqNLph5+uPy
	 F/hsPLCSWz6CZe7b4KJ4+r2JeZrCmGixqHpLopqLtmWuLsxkIF9l/fDO5GO9/YQv29
	 9swyT5pjurcEw==
Message-ID: <sashiko-outbox-270562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] ASoC: rockchip: rockchip_sai: Hold a runtime PM
 reference in IRQ handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261215115945.207942-2-phucduc.bui@gmail.com>
References: <20261215115945.207942-1-phucduc.bui@gmail.com>
 <20261215115945.207942-2-phucduc.bui@gmail.com>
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
Date: Tue, 15 Dec 2026 12:12:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: rockchip_sai: pm_runtime_force_suspend() races with
  rockchip_sai_isr()
--

commit 482cf2cc8c6e4f4d5252338c10d47cf1acdc576c
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: rockchip: rockchip_sai: Hold a runtime PM reference in IRQ handlers

This commit guards rockchip_sai_isr() with pm_runtime_get_if_active() and
disarms fsync lost/error detection in rockchip_sai_shutdown() once no
stream remains open.

> diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockc=
hip_sai.c
> index 866b68cc706c1..5ed6eabdb0703 100644
> --- a/sound/soc/rockchip/rockchip_sai.c
> +++ b/sound/soc/rockchip/rockchip_sai.c

[ ... ]

> @@ -1353,6 +1361,11 @@ static irqreturn_t rockchip_sai_isr(int irq, void =
*devid)
>  	struct rk_sai_dev *sai =3D (struct rk_sai_dev *)devid;
>  	struct snd_pcm_substream *substream;
>  	u32 val;
> +	int pm_ret;
> +
> +	pm_ret =3D pm_runtime_get_if_active(sai->dev);
> +	if (IS_ENABLED(CONFIG_PM) && pm_ret <=3D 0)
> +		return IRQ_NONE;
> =20
>  	regmap_read(sai->regmap, SAI_INTSR, &val);

[Severity: Medium]
Can pm_runtime_force_suspend() still race with rockchip_sai_isr() during
system suspend?

rockchip_sai_pm_ops uses pm_runtime_force_suspend(), which runs with
device IRQs still enabled.  If a prepared stream is open across suspend,
SNDRV_PCM_TRIGGER_SUSPEND calls rockchip_sai_stop(), leaving fsync
detection armed until rockchip_sai_runtime_suspend() runs:

CPU0                              CPU1 (<hardirq>)
pm_runtime_force_suspend()
  pm_runtime_disable(dev)
                                  rockchip_sai_isr()
                                    pm_runtime_get_if_active() -> -EINVAL
                                    return IRQ_NONE;  <-- stays asserted
  rockchip_sai_runtime_suspend()

Because the SAI interrupt is level-triggered, an fsync interrupt arriving
in this window on SAI >=3D 2311 in slave mode is never cleared or masked,
causing an IRQ storm that can stall suspend or disable the shared line.

Separately, pm_runtime_force_suspend() does not wait for usage_count to
reach zero or synchronize in-flight IRQs.  An ISR holding a reference
can race with rockchip_sai_runtime_suspend() setting regcache_cache_only()
and gating clocks, leaving val uninitialized if regmap_read() fails.

Disarming fsync detection on SNDRV_PCM_TRIGGER_SUSPEND and synchronizing
or disabling the IRQ before suspending would close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215115945.2079=
42-1-phucduc.bui@gmail.com?part=3D1
