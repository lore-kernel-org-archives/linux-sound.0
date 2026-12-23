Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004883;
	b=Kfc9LJuuC19afV3ZOOQaa8XDCzVWxOk3XVuS2TeuU8AL/ncckSCqTR1x/Ts6dV0ryHCj
	 TVjbA1jYrVv9BVDVaqkHuIQdpcDFWCoTUUnnZqcDjda1HO2xDSvB0pDX34Codn0lEm5Vc
	 O9ADkMMzuHR8q2N/okTsGPPDIy2knI2kmPjaWMSD+t28XOQTeK/aQr+y59imfptvG/w8i
	 74qkBBl02yCsf2KNvDSu0tGRoDoaqGGlTKwMMYuT0/+CzcEn8rYrftpd5iwHGIErVwW8n
	 +haT7ebu65G/Cbfql3war63X1tr661C6mLrQofnW6hXOI65z+gLLa3YLVxcn/hMm1fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004883;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KYep3IHC7ZGxwl2S07UdaSte07tUDaDZ8BfJNgl2H8A=;
	b=hBSrZ4CZQBYX4pX47qhkX0Bpoj08NbhawnU6IoDAkjf1omw0U87gm7MxrWVQkNciSklQ
	 RwM9MkAazPeEMpPV76g8bj+nRFCwaGDhuxHsoTWWdJd60KeKDJXbq1XUh36UeEXmfOOOR
	 zuZF4iw4Fv/qNosvoVshbnxygbheCWX6QChHEIipm72fYq+p9GpKkgJ+xxtsJDIbn3dL1
	 CQbAtzenOu36LvxpO9Es2t+crGo3EoMu8FtkJ65UAZeGPUjpg6PLmzPVcJhUMV3pDa8nJ
	 LB5EUNuk6+4GlpOJCmX6/qzELBObBP8DR0UX85pDErKyoTh2GA7EDCl/s4E6ac3u/6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMrsvUDs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF8E606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 05:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMrsvUDs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0ED11F000D9;
	Wed, 23 Dec 2026 05:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798004883;
	bh=KYep3IHC7ZGxwl2S07UdaSte07tUDaDZ8BfJNgl2H8A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jMrsvUDsDck6y84eoOfW2U09srsmqCW/Oo3XB7/MooTP5I/LkSP/xsVnqxr7hfY+X
	 F09rGsh6pPGLo+y3pMPf9QW8P5+LCh0IPMNvntDc13buyfBQ8oOzLi3ofqwyBkNfpr
	 5SbK5jYS1qVsE2td5XSOB+jHoQRZ2LGTQnwTsHMoH+t20sXtoxZxCD7AfgvVTlILjQ
	 Zszh2PVzh+ci9gljdeMBg5l8uP574VsKGZ2oEtHrnbpAdx7yHLLS3n7CSqr4VVazUO
	 QVcjIryBpOH9PGcl+8PKPWVUGCcX0sx+DNnH0TCyUb665uf+o6tqMvGH6zVk8214qQ
	 S89fCqJIhH6Xg==
Message-ID: <sashiko-outbox-285594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM
 control hclk
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261223053905.184995-4-phucduc.bui@gmail.com>
References: <20261223053905.184995-1-phucduc.bui@gmail.com>
 <20261223053905.184995-4-phucduc.bui@gmail.com>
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
Date: Wed, 23 Dec 2026 05:48:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: rockchip: rockchip_i2s_probe() allows unclocked MMIO
  regmap reads
--

commit 3fff8a8cb7e74f44d638ae10e497568604822d84
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk

This commit switches i2s_hclk from devm_clk_get_enabled() to
devm_clk_get() in rockchip_i2s_probe() and enables and disables it in
i2s_runtime_resume() and i2s_runtime_suspend().

> diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockc=
hip_i2s.c
> index 0791045bb7904..e9992544f369b 100644
> --- a/sound/soc/rockchip/rockchip_i2s.c
> +++ b/sound/soc/rockchip/rockchip_i2s.c

[ ... ]

> @@ -783,7 +791,7 @@ static int rockchip_i2s_probe(struct platform_device =
*pdev)
>  	}
> =20
>  	/* try to prepare related clocks */
> -	i2s->hclk =3D devm_clk_get_enabled(&pdev->dev, "i2s_hclk");
> +	i2s->hclk =3D devm_clk_get(&pdev->dev, "i2s_hclk");
>  	if (IS_ERR(i2s->hclk))
>  		return dev_err_probe(&pdev->dev, PTR_ERR(i2s->hclk),
>  				     "Can't retrieve i2s bus clock\n");

[Severity: Medium]
Can this leave i2s->regmap open to unclocked MMIO reads after probe?

rockchip_i2s_probe() creates i2s->regmap with devm_regmap_init_mmio() and
never calls regcache_cache_only(i2s->regmap, true) before
devm_pm_runtime_enable().  With CONFIG_PM=3Dy, the device starts suspended
without running i2s_runtime_suspend(), leaving hclk off and cache_only fals=
e.

Reading /sys/kernel/debug/regmap/<dev>/registers before the first runtime
PM cycle calls regmap_read_debugfs() -> regmap_read() without a runtime PM
reference, falling through to MMIO reads on volatile or uncached registers.
An MMIO read with hclk off can hang the bus or trigger an external abort.

Calling regcache_cache_only(i2s->regmap, true) right after
devm_regmap_init_mmio() would keep the regmap state aligned with hclk
until i2s_runtime_resume() enables it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223053905.1849=
95-1-phucduc.bui@gmail.com?part=3D3
