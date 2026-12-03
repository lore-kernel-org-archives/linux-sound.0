Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796267085;
	b=Wbi0NJkUQlHgX54Bs12K6xmprvHdKjSRLqnS7dzKZhps2mPPCixV0Dl3X4haDSlUabNI
	 rMfdzcBWAvdCEcAipEs2yl7H2wdo4IWg6qlour+JsEfZSkj8+lFt5GvYwWs4KYrTsOWIl
	 WGxuZumM/UUhu+G1En5IrqwgiVvb6jporKap2WN8CxPYj3I5PHUSySU3I+RsKgwRUMSrB
	 1AaBc3iC2y3kgzycT4VPUldt9DF44/naMGM8JKSSMhLud+7PjdKGSrEFpWeye485235A6
	 mt6X5+oW1B8Q8Ew3blQXf80SWQMlSpEflhe5kgcDWw6X78UYfnrJdvKZ50lEi6IFKFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AvHtlxKvbgUBNqn9fd9RXXuRyyANBsX4ZSzUxApe04w=;
	b=3nNiCu5sFwcpB7QsvWIRuVDjzqoPbZBUkocBWQVyusY7jp1uH5I7YIQGmP1GdhNmN/O1
	 kj9yi5OSwocqHkxhTo+fY7vGRI485lqKt6xQnxhuiEdbSPLEervKo7RzOnB3kq2gdrg6P
	 KipeaQ1p7ZMTvCk3uQ9+95TCvUjMsQUJG+r5xe3jszjpjoy/rRMeCWpDxXScdVnSIZ7Og
	 G/FQiopDwOfM3hmrGTC3/LsGbVHLooKiGHwSJmJjmfM00y8ZLk3MFXGJERVDnbjuvCBQT
	 W67MqbjybLtRx/wfcXElmhJe+fiwkjOkQFVeFhvqTyqsQFaRdT4ZszPbT5TnoZzqhDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0axMUKF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E3A606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 03:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E3A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0axMUKF
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f03f3631b2so68911635ad.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 19:04:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796267084; cv=none;
        d=google.com; s=arc-20260327;
        b=kpds9SAh0LgEho4SyhuwQzjs0pAKYTAr0FUYJGaEpEMmj59UhZxKfQZvjSkeEMAKv4
         8f7f2FwCDwFt2HWZiCnpUQ2J5LQ9tbkJ0GR6AB8TtuyOWY472L3r7O+HmRAYar31J4Q1
         NSHVxfsdLRuIzimmXrM9tZe/RsRj/sIBoIG68392vAAVlrai+NUrJArlWLaNgwbFF23a
         rlY3+biIJO4APwaSJayqLF/HWmyZ+efg0Bvs7uCdmS7zbnf/LU2Yy/QH9xN8BRWGR51X
         b+BaonqEmxSIqY6S4EJYEqWJu2sROLY4tRWzmDZ+aPYZWHPX7pt+0VKrEecyHxjrEFYz
         pjyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AvHtlxKvbgUBNqn9fd9RXXuRyyANBsX4ZSzUxApe04w=;
        fh=ybD1Kn4svUV7pCe5kkGzEXglfQJAbkQptHgBSb5nnjA=;
        b=ZggDJTciAQALrTa9qc6EzXYeaVhJl84EIhrXtH7G0DQzBatk0+8j9HzREBhJ+7WFQH
         e01hLIUSWHFugMgbU3p+/9QfiP0d3Jlc9A+FkuPrIlDpTBrsDR6ewSsOwHxhCnkoD2uo
         mvM1EHXZt+WufaUjGKvMYCeUwVi06Vw++MbCpkiUx1JR1hVt9hhjDBh8CPPUMdB1j6W2
         j8veKVKs5LnkqibqHO5ukbc4Ff3ldMbqicEQ1+k1NBXALLTVG+I2gxa1ruiHvaj3kFRj
         j/3CRFhDm/7/hacgbCXd9gBZwnzAW5fbSx2/0wLw2KSSxLzSz4UjHdRh4q3psiQawPGF
         flFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796267084; x=1796871884; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AvHtlxKvbgUBNqn9fd9RXXuRyyANBsX4ZSzUxApe04w=;
        b=k0axMUKFyUFP+nTSndaocUTwKj20G9ELRZgnosEoX1aTqc13Dt3ElyZ0yDjY5dFZ/z
         zPic7MeqkUiaGTwtiNFKVEKtB1KFoYpkNAc0pPQZpd9MBAfQw+ry3zQ57SflH4+kUKUP
         a2Wn3N9vG7d3IGgvVuJ9I+jvcf0r7qxzpFLsmrF5HWe7cXnwlth7tBQvXHzHzLbsN6Q9
         0Xrbp8AoFSDtJ1fiMp15rvr8Gj1oOJRK8JW7f9wRJDm3wlV+jUyB2w9HF/UnvaNJXUoK
         YrFPLbSnIScefDaJPL1NwSicBuN2FLqNeWWXsXndB+NXsk0XRZRGrWgsHKMh3m7q9Fzi
         kY/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267084; x=1796871884;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AvHtlxKvbgUBNqn9fd9RXXuRyyANBsX4ZSzUxApe04w=;
        b=cof3WPNTvl/riOIHOKp6CAIgZTFdecfxaGTb+gTdpM39Pij2q+/r4wd567rt7vCgAj
         4JrfomHbOSuR3YjFvcliFD5FR6trXOQ26pW4mWXbGhmB7yyZmSVCDdavupz0cIj4NHep
         paPdHJl6ZmCTqBa2FPaChy4hMFYs9hRLncHWL3P74DecVXiNGhigqmA5FIcfYyhjlMoa
         A3UyiAYXSmK+bD/ahBZ81P6QTXZUqNI9q5LFTPSRWiIwNpHwtYeJZOeyhFy6zGpw6vVV
         lywztA+Kzj0v68q0Z1cXrHEufOdn4wiQRkM0VCsQ3g5FQOtENmydgTWicxAcrMO9DK0H
         xvZw==
X-Forwarded-Encrypted: i=1; AL+hErH2qRgq7Bg7VKzJ1Q77YapLLYnBPXz5cA6WFBPHAnvSnw8i+orD9BZ9rWt9qjRzCUjfZuf18P9Zsz0gMg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9oN4UcMQRU2fZuXG0Ot5FXyGdcv7fYy4gNdnKK/YTqCN9jP120
	Hs+MJnVnEhw6dHSwcMpFbIXZRwKG+HihY50DCiabv0kRqKWdccq2u2VUDrUHLOehUcyqVz1pEbt
	IjyJWeSYwkb30TBpAzrlJcceOOv7mf1tXYbp1
X-Gm-Gg: AZFdTZcWacC4Trp89pRj7XTTZbYd/mRy1iu9tlUf74R1VKdlMrjCCZPuW3uCQ83m3a8
	WYVedcz2qxQA23vJM+GF+r0BXXL05tYUFsWzoKlokRMMwIcsMWXc5cPJxOZfOh1Vk3F50GNPqd4
	7n9VVlZWlXZHr+zODLx80+ksHqtBuytVNu8b4Y6FFZ+6oPijVOuT6xsUPyR1PXEViJmPcrTMRua
	uftJmJvyYaR86T9fM7PDqustYEY9sWra4WJgvFyIxz/6Qx/b+kbrEZS11Rlox5nQRcEEc6/CqfE
	79kTLe85LzIa6iY1XCW7v6ZzsRAzH772ZaTMtnU5JKwU5/fMevV/wHcBNNx6TcRRrFi+As4HdBX
	ROey78eooAsKY9dWeDeaPV5sW6ErZ4omxKzbu
X-Received: by 2002:a17:902:e847:b0:2ed:294c:2b9c with SMTP id
 d9443c01a7336-2f03f242559mr370488905ad.51.1796267083686; Wed, 02 Dec 2026
 19:04:43 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201143357.2034973-1-sammiee5311@gmail.com>
In-Reply-To: <20261201143357.2034973-1-sammiee5311@gmail.com>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Thu, 3 Dec 2026 11:04:21 +0800
X-Gm-Features: Aa3M54pRVVMINyjjlDzzqtJv65bLnS80K3TSmIoKCKFjTK7f7PUpbsZVXSibTEE
Message-ID: <CAA+D8APW5qY6z3tNw35xxJasrYnsOH8LJfWoUmTBT54_M2HinQ@mail.gmail.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: Set firmware_loaded only after a
 successful resume
To: HyeongJun An <sammiee5311@gmail.com>
Cc: broonie@kernel.org, Xiubo.Lee@gmail.com, festevam@gmail.com, 
	nicoleotsuka@gmail.com, lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
	linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:34=E2=80=AFPM HyeongJun An <sammiee5311@gmail.com=
> wrote:
>
> The fsl_easrc_runtime_resume() sets firmware_loaded before it requests
> the firmware, and leaves it set when the request fails. The next resume
> then returns early without the firmware, and a down-sampling hw_params
> reads the NULL firmware_hdr.
>
> A failed resume is retried since commit eef1d74bf88f ("PM: runtime:
> Only set runtime_error on suspend callback failures"), so this now
> happens on an i.MX8MP board without the firmware file. The KernelCI
> kselftest-alsa runs on imx8mp-evk hit it in pcm-test:
>
>   Internal error: Oops: 0000000096000004 [#1]  SMP
>   pc : fsl_easrc_config_context+0x6ac/0xa70 [snd_soc_fsl_easrc]
>   Call trace:
>    fsl_easrc_config_context+0x6ac/0xa70 [snd_soc_fsl_easrc] (P)
>    fsl_easrc_hw_params+0xdc/0x1e0 [snd_soc_fsl_easrc]
>
> Set the flag only once the firmware is loaded and the coefficients are
> written, so a failed resume is tried again in full.
>
> Fixes: 955ac624058f ("ASoC: fsl_easrc: Add EASRC ASoC CPU DAI drivers")
> Signed-off-by: HyeongJun An <sammiee5311@gmail.com>

Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>

Best regards
Shengjiu Wang
> ---
> The crash shows in four kselftest-alsa runs on imx8mp-evk in the LAVA
> lab, for example https://lava.sirena.org.uk/scheduler/job/300907
> Each time one open of the EASRC PCM fails with -ENOENT and the next
> one crashes in hw_params. With this patch every open fails instead.
>
> Built for arm64. Not tested on hardware.
>
> Prepared with Claude Code (Claude Opus 5.5).
>
>  sound/soc/fsl/fsl_easrc.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
> index b7a429170794f..1765e46ba5a47 100644
> --- a/sound/soc/fsl/fsl_easrc.c
> +++ b/sound/soc/fsl/fsl_easrc.c
> @@ -2386,7 +2386,6 @@ static int fsl_easrc_runtime_resume(struct device *=
dev)
>         scoped_guard(spinlock_irqsave, &easrc->lock) {
>                 if (easrc_priv->firmware_loaded)
>                         return 0;
> -               easrc_priv->firmware_loaded =3D 1;
>         }
>
>         ret =3D fsl_easrc_get_firmware(easrc);
> @@ -2435,6 +2434,9 @@ static int fsl_easrc_runtime_resume(struct device *=
dev)
>                         goto disable_mem_clk;
>         }
>
> +       scoped_guard(spinlock_irqsave, &easrc->lock)
> +               easrc_priv->firmware_loaded =3D 1;
> +
>         return 0;
>  disable_mem_clk:
>         clk_disable_unprepare(easrc->mem_clk);
> --
> 2.43.0
>
