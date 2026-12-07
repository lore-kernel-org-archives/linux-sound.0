Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603236;
	b=N+58lZnY4o1U28Kr5jwE8XqIMfDsS8GALZQ3ktn6RM2UB5P2OGLWrazfw4IhEvVXVNHO
	 yj2lVuy9so9dpxi5/UwyTRHvElY8AoU4jN6yVVfiZyodGQrpLOA1pNgIxYp7A5UDp5eOK
	 Wewbg6dbrNO5RKwIDVUOIccYTgnRC7xFqmUtcW/0lbZxbRjlBIFkjE8Ka5YhRYRo561WZ
	 +doKYhqgJY6rhGPJ2NSQUJk8PamHUg2iRuQUjsdwFcxrqhZ0cTBEpIGNMstXQLx7kqW65
	 bq8MGof+fazxLzhSXWMyzYAHSdmucnMizVQyqQv/cZpmDS9LNv4mpLvq9vG8n9rNx7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WNrtPY7gyqimHNaRHehqlMaWm5gzqWGj6QopplS5REc=;
	b=YLAO9lMdgCUx5cQseJx+EJ2mAiS24MPyKISzdl4j78C4t0tzPplZbm1d8gxzb572F/fy
	 rMMrcRV96CRk5aTyBXJV6seP3wLSKR7rn+YbHCTG504WOMj8CFaQr3va8sHSZIzzWbidY
	 O8TdZLvRze8SrDhQzCMkyA4OJeUU6yHTIk76Ge7BtNGFcxlOJYAGgEDw4b9JRusxHVzY2
	 mkYGMBypSs5Glqhe/MF+3jgz9YLy6Uow5XCWmRf67lz6SAU/sr6lW6WWOnQ7VbQsUiviu
	 1QgRUY3ACQLhB25rlQ25Z8vNDx/3dSOtvNjJyxK9x7QCCS1MOfkm7XHODekG108dT/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbUj6Fc2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8E4606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 00:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbUj6Fc2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B821E1F00936;
	Mon,  7 Dec 2026 00:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796603235;
	bh=WNrtPY7gyqimHNaRHehqlMaWm5gzqWGj6QopplS5REc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XbUj6Fc2ws1Raq1IrwzNsPzGLL7mlk9CEy1uNNC9o1STi/P9rnm42+go050WdqalG
	 GwQ3gHN1ZTaLYrXTGJUv0Wm5Lc1Iatl8aXJjaPYu273HAkZHA9olW5cimEkMnmjJF2
	 yRBPSqKwcok16o1N7Z21s9e4DzX2mQHPGdIE38ajl46BLbC+IWjZihb8YbAaw0hb5o
	 Zv36he1z5bNfQXZiQd7pFyagprKdboKKRTsCMdtA10YwRVICrDBBnaL8dDoT+Zxrx4
	 MhbE+EVFam1Iine8JjtadHPp6ukVpAYJ2pTbamSl6TeaRqh3KcUoQ/lqgZjFEV6AfC
	 Dn9PlWQk7/yRw==
Message-ID: <sashiko-outbox-253068@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ASoC: cs35l41: Skip PLL setup when PLL already runs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF3aWQgV3LDs2JlbA==?= <me@dawidwrobel.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207-work-cs35l41-pll-v2-v1-3-0ac348a53886@dawidwrobel.com>
References: <20261207-work-cs35l41-pll-v2-v1-0-0ac348a53886@dawidwrobel.com>
 <20261207-work-cs35l41-pll-v2-v1-3-0ac348a53886@dawidwrobel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 00:27:15 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: cs35l41: unchecked regmap_read() reads uninit val in
  cs35l41_set_pll()
--

commit a7b41d81d71c188b64b77f25c3290e74c471e5f1
Author: Dawid Wr=C3=B3bel <me@dawidwrobel.com>

ASoC: cs35l41: Skip PLL setup when PLL already runs

This commit makes cs35l41_set_pll() read CS35L41_PLL_CLK_CTRL and return
early if the PLL is already enabled in closed loop with the requested
clock source and frequency.

> diff --git a/sound/soc/codecs/cs35l41.c b/sound/soc/codecs/cs35l41.c
> index 54700b225b364..669fa7ec2a8c0 100644
> --- a/sound/soc/codecs/cs35l41.c
> +++ b/sound/soc/codecs/cs35l41.c
> @@ -811,6 +811,7 @@ static int cs35l41_get_clk_config(int freq)
>  static int cs35l41_set_pll(struct cs35l41_private *cs35l41, int clk_id,
>  			   unsigned int freq)
>  {
> +	unsigned int val, pll_mask, pll_val;
>  	int extclk_cfg, clksrc;
> =20
>  	switch (clk_id) {
> @@ -836,6 +837,14 @@ static int cs35l41_set_pll(struct cs35l41_private *c=
s35l41, int clk_id,
>  		return -EINVAL;
>  	}
> =20
> +	pll_mask =3D CS35L41_PLL_OPENLOOP_MASK | CS35L41_REFCLK_FREQ_MASK |
> +		   CS35L41_PLL_CLK_EN_MASK | CS35L41_PLL_CLK_SEL_MASK;
> +	pll_val =3D (extclk_cfg << CS35L41_REFCLK_FREQ_SHIFT) |
> +		  CS35L41_PLL_CLK_EN_MASK | clksrc;
> +	regmap_read(cs35l41->regmap, CS35L41_PLL_CLK_CTRL, &val);
> +	if ((val & pll_mask) =3D=3D pll_val)
> +		return 0;

[Severity: Medium]
Can this compare uninitialized stack data in val if regmap_read() fails?

CS35L41_PLL_CLK_CTRL is not in cs35l41_reg[], so the first read misses the
regcache and hits the bus.  If that I2C/SPI read fails, _regmap_read()
returns an error without writing val, so (val & pll_mask) =3D=3D pll_val re=
ads
uninitialized memory and can return 0 without configuring the PLL.

Checking the return value of regmap_read() and returning on error would
avoid both the uninitialized read and swallowing the bus error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-cs35l=
41-pll-v2-v1-1-0ac348a53886@dawidwrobel.com?part=3D3
