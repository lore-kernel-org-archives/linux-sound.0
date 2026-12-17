Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506294;
	b=bn4abhn7PQohGY6JU7KnVIhaBAsWXiQX9wFH0XutsTlmmFCSqJuDAstoqre0uB/20kR3
	 r3yvGusWsKVsCCjB29zVUHNSuRymiYnG+D5jzNRpRzEDqq5BH6kLJQfCzMAY9qLdn4CNR
	 SuPfW1AeiAHmRVHMXXL73Cj5S541guRfp6T1EVD6n9soJIkSVt6f1h8nWkm+fEcWwdj5E
	 YX349+qCbFBQDhNFW2xNRutfPRM1PEvccNWidxDu3e9ZPMxN7d31LXAR0oAA1xNVoraZv
	 sX/iBLXUHn0kiU30EZd4SKP7vLlvpShE9g64rXcpk+scElBbG6YEDAbTpajTUJz+29g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506294;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/GGhjorwzJyxisnKDbrw8JcAZiMSwAGA+SwpXXFT3Tg=;
	b=rLTKxwLfCt6IaiBqEMOGFif0dJMH0gbffWIvSbi3684pK0NcqEuzLMKT2SCHJyAafNlq
	 wn0LJO5+VghN3He3GhZJpPcIoIFWH8SpdqNV9YvPIVd4+dWxXA4qv249sCwjbPWJ71D+O
	 d0tyMcHa0f/4qIYotN8r7Vt1glPJr3Vhxn3mL92luOASWdEkMiuAjSUS907x2//r41UZP
	 e03wuEtkY6HPTg+0j1KN13ItI875tDlwwAdSZcuZMk0+bGDSWM3wxwgy1oKkG44TSBsli
	 5RBB0kzPy3xC4LivO7Yag0muvzuYh5jU/OhGIqoAVyzqcHLQWBJprPJpg/2fJjdzRyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWvTgs6D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6044606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWvTgs6D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F3CA1F01565;
	Thu, 17 Dec 2026 11:18:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506294;
	bh=/GGhjorwzJyxisnKDbrw8JcAZiMSwAGA+SwpXXFT3Tg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZWvTgs6DuPTzQ2DudOzvYJKq8SNwlCbgZPZD1ULXZCHXirDSulLnawKygiXWO/Xrx
	 c1Lhf3AwX3q/U14XBPWlQ2nZkcWh3kd0vySwEf+5OB/2NKTAo9zjnONvH+A6QkFzxS
	 feDdiyFzQUzEAaLsTezkNaRbfEFwsX5jC3U0e6jB3FNyn4l7PcCQ2qQBBSoE6SYF9C
	 UfLeo7hDTiIE37AQUFryLWnTe51ACFMtX7UcbEXsbaGzteJi/ItW1FAljdJY1FyhPK
	 4kdErKiZGpTihk16BNlUbwdRRZePyKzm5zmbnpz0nL2Ki36DfddbDuFNf4V+a13msq
	 CShxX/1bNUaNw==
Message-ID: <sashiko-outbox-275118@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 16/23] soundwire: amd: fix *sdw_ctx leak when
 sdw_amd_startup() fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-17-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-17-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:18:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soundwire: amd: live IRQ UAF in sdw_amd_probe() error cleanup
--

commit 54b177d49daa38043a4316b726c246ab70359565
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: amd: fix *sdw_ctx leak when sdw_amd_startup() fails

This commit updates sdw_amd_probe() to clear *sdw_ctx and call sdw_amd_exit=
()
when sdw_amd_startup() returns an error.

> diff --git a/drivers/soundwire/amd_init.c b/drivers/soundwire/amd_init.c
> index 8019a4faeae5b..50e487e409a9b 100644
> --- a/drivers/soundwire/amd_init.c
> +++ b/drivers/soundwire/amd_init.c
> @@ -182,11 +182,21 @@ static int sdw_amd_startup(struct sdw_amd_ctx *ctx)
> =20
>  int sdw_amd_probe(struct sdw_amd_res *res, struct sdw_amd_ctx **sdw_ctx)
>  {
> -	*sdw_ctx =3D sdw_amd_probe_controller(res);
> -	if (!*sdw_ctx)
> +	struct sdw_amd_ctx *ctx;
> +	int ret;
> +
> +	ctx =3D sdw_amd_probe_controller(res);
> +	if (!ctx)
>  		return -ENODEV;
> =20
> -	return sdw_amd_startup(*sdw_ctx);
> +	*sdw_ctx =3D ctx;
> +	ret =3D sdw_amd_startup(ctx);
> +	if (ret) {
> +		*sdw_ctx =3D NULL;
> +		sdw_amd_exit(ctx);
> +		return ret;
> +	}

[Severity: Medium]
Can calling sdw_amd_exit() here cause a use-after-free on ctx and amd_manag=
er
while the parent PCI IRQ handler is still active?

Both amd_sof_acp_probe() and snd_acp63_probe() register their IRQF_SHARED
hardirq handlers before calling sdw_amd_probe().  In sdw_amd_startup(),
amd_sdw_manager_start() unmasks SoundWire interrupts before
amd_enable_sdw_manager() or a later link can fail:

CPU0                                 CPU1
sdw_amd_probe()
  *sdw_ctx =3D ctx
  sdw_amd_startup()
    amd_enable_sdw_interrupts()
                                     acp_irq_handler()
                                       if (adata->sdw) /* true */
  *sdw_ctx =3D NULL
  sdw_amd_exit(ctx)
    amd_sdw_manager_remove()
      cancel_work_sync(...)
    devres frees amd_manager
    kfree(ctx)
                                       dev_get_drvdata(&adata->sdw->...)
                                       schedule_work(&amd_manager->...)
                                         <-- use-after-free

amd_disable_sdw_interrupts() only masks future interrupts and does not wait
for an in-flight hardirq handler.  An already-entered handler can access
freed ctx or amd_manager and queue amd_sdw_irq_thread after
cancel_work_sync() returns, corrupting slab or workqueue state.

Because adata->sdw is read without READ_ONCE(), a compiler reload between t=
he
NULL check and dereference can also cause a NULL pointer dereference in
hardirq context.

This regresses sound/soc/sof/amd/acp.c, where amd_sof_acp_probe() freed the
IRQ before calling amd_sof_sdw_exit(), matching snd_acp63_probe().  Leaving
sdw_amd_exit() to the callers after they free the IRQ avoids the race.

The commit message is also inaccurate in claiming that callers leak the
context on startup failure (SOF already cleaned it up) and that callers only
observe *sdw_ctx as NULL or fully started, since it is still published befo=
re
sdw_amd_startup() runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D16
