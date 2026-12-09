Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824951;
	b=ffKFdW++I2QdMm5RE+py5juaz2g0Y+BYu89dTN38EdDn6MOgkR6/wMLHZ/5DrztXXt4v
	 PoKqyF7yPs4z1aW0uvCYYEpAAy4zr2WRPSjlVGL9tzWOm3Q43KF6eltptl7hlv3eGVWnJ
	 vhfAcjh3dlOpSJwQ10UxO2TbGzhASJ9II3SPyqZW00Q32lLHk57SkJX8pq74uvEDa1dc3
	 8uHCmgtX7+nRf5iAlpZDxuYljoDkNEIugsJxGI0Cxqpy9r5RLpQAD0zWWFpJn+Rkeymn0
	 Evf1137lRRoUmQGK+ETCqu4dSSRCJr1KXqZDPiGbnikf5tLHOAQ87hWuBOTPYsDWW+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824951;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yorkQ2d3O9faLah0iwMrLgo2cgmkqRagpUdAQVMyQyk=;
	b=DD9K7ueH7pk/kXPQj/fKf3Jip2R8I/a8dKMPPiEN9TBXXeWp3an//e3qT2zlCVuw3Vm7
	 nqX7IdOicPCDqT67CyNiFKmg/dN9QmjM9Nn0Z7g/72O73MeRQiOA3gFHRue0upw5V1hTT
	 PT+kaK7cBpyNLQtSVaveYLJNV7fdiWzB9a2TvuHzFLQeUFVrEQBh88zMY4NZ2y2w3ZZQR
	 +F16s87Fip/KQHH+f5Gn6Xm0NL2rKTvhCrAVTOl0bFXoGuPU9TmaVY5zp4EG/35AvyerT
	 fjuLXhFoSf5vlla/LNqYLDzz7KpJba65kM5d4bKwrNyYUL8p0PAgq48HAse6VKQXHGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jp0Cl8ug;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F15606A33A
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 14:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jp0Cl8ug
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCD0F1F0092B;
	Wed,  9 Dec 2026 14:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824951;
	bh=yorkQ2d3O9faLah0iwMrLgo2cgmkqRagpUdAQVMyQyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jp0Cl8ug1KllCdJowzWVTCNSt+VBmMwTsZy6WhTOynxdY8lqRS3mTdNu0UXiONJsS
	 3T3GQvt9WWaC9QnR7BajHEEuUANydPO2wQpEd8vZ2FO9apc/CNgN+S4DmwShC6nTQ/
	 GVN1BDP0LAdxs2bOoibEWW6fbDyZD3XLtYKl9TZuFlGoLo3APqBbOpp9KpZyXjCDhO
	 CbrcnDMrxnXgXvqGfce0H/Q9/I8GckTMQVy9lFtoJC29A6X5XSnsdsg5C2417dggVb
	 sRcN1QHlEJhOFkp3f8kBcj+MMG98GkwFfAE55GyVaCWWgOWX14VT5cHYhYVSoypBA4
	 QLtZH5CZwfJsw==
Message-ID: <sashiko-outbox-258871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] ASoC: fsl_micfil: Hold a runtime PM reference in
 IRQ handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209133851.1244-7-phucduc.bui@gmail.com>
References: <20261209133851.1244-1-phucduc.bui@gmail.com>
 <20261209133851.1244-7-phucduc.bui@gmail.com>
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
Date: Wed, 09 Dec 2026 14:02:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: fsl_micfil: IRQ handlers ignore -EINVAL from
  pm_runtime_get_if_active()
--

commit ddf48a678e6387987204a07d391aa62523069e1e
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: fsl_micfil: Hold a runtime PM reference in IRQ handlers

This commit adds pm_runtime_get_if_active() and pm_runtime_put() calls to
the four MICFIL IRQ handlers so they return IRQ_NONE when the device is
runtime suspended instead of accessing a cache-only regmap.

> diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
> index 972ddf3a81a64..653aaa1c3be05 100644
> --- a/sound/soc/fsl/fsl_micfil.c
> +++ b/sound/soc/fsl/fsl_micfil.c
> @@ -1364,6 +1364,11 @@ static irqreturn_t micfil_isr(int irq, void *devid)
>  	u32 ctrl1_reg;
>  	bool dma_enabled;
>  	int i;
> +	int pm_ret;
> +
> +	pm_ret =3D pm_runtime_get_if_active(&pdev->dev);
> +	if (!pm_ret)
> +		return IRQ_NONE;
> =20
>  	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
>  	regmap_read(micfil->regmap, REG_MICFIL_CTRL1, &ctrl1_reg);

[Severity: Medium]
Should micfil_isr() (and micfil_err_isr(), hwvad_isr(), and hwvad_err_isr())
also return IRQ_NONE when pm_runtime_get_if_active() returns -EINVAL under
CONFIG_PM=3Dy?

When runtime PM is disabled, pm_runtime_get_if_active() returns -EINVAL
without taking a reference.  During system sleep, pm_runtime_force_suspend()
disables runtime PM and puts the regmap into cache-only mode before device
IRQs are disabled in dpm_suspend_noirq().

Because -EINVAL is non-zero, a shared IRQ in that window falls through into
unchecked volatile regmap_read() calls that fail with -EBUSY.  The status
variables stay uninitialized on the stack, so micfil_err_isr() writes
uninitialized bits and hwvad_isr() wakes its thread while suspended.

Checking IS_ENABLED(CONFIG_PM) && pm_ret <=3D 0 would still allow CONFIG_PM=
=3Dn
while rejecting both suspended and runtime-PM-disabled states.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209133851.1244=
-1-phucduc.bui@gmail.com?part=3D6
