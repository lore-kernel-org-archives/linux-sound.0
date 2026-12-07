Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645043;
	b=yPedSiUiZfHwjKjmr6FkkU3WY8YEnb8UQ2Zlpbl+hisTJUp5nkBN19r/Gtc1eDGP74Tv
	 lPFaX76OwdqCbVlrQl3cqpCWr28H4d4SmUm8WFfH+dvSImj7C0EgXqu+mczdjCaPtOVdq
	 JBar3j8y4uoeKT2wnPveHKu6mz0OACUfZaThoqujD72bZx6E5HbVQat5uZThhxjx9iFbe
	 C2grJvqPpTgvl+r1j0mOplQO/whDeujHV0ND4D4KkqF2sfpKVQHeb2s5UO3/Oyq0fG1hT
	 wQynJ0EO/X2WYXUUUUgxJpkSWnmT5UczES2Sw84S9/E1DX4NS3p1Shqxs4efCw/ZGJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YimRvlzs9jibsH+DCM1loInPQzVCC9+c3R2cMGYeFIU=;
	b=Itf9S9GzJaoXzsa5mX0ZMMrwX/2xK+S0yHmqY/FUjC6fSWcojwMGtyeFzW65N4a1AN8f
	 LoAXb5ADh/j3KhvhEP3Y/UQLUYATrwtKlAmOhccA0trEjtmlaM4XONvJuVJOVL0wyPYkb
	 rBnHbkKu5GuGfznZoxnRBDQva0lF1qS0quBPwvuzX5NK0n6sl5M5EmmmGGj6N4j7jVK8u
	 6vHe6IAiSSo0PaMdIZChhSpWA1LZ3LvYQCRuq7DGEVwB+Elfzq4sYYOj8iSR1wuhdnJpP
	 j1sl5G4HYXNKqrKr4jC3hwhgFlqaj1Gk92X1DMcg7eyjPWF5yuWb74xyi7vs5DFD9Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/BtuAwI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E4B606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/BtuAwI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32611F00936;
	Mon,  7 Dec 2026 12:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645042;
	bh=YimRvlzs9jibsH+DCM1loInPQzVCC9+c3R2cMGYeFIU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q/BtuAwI/wV3WHsupOt6ElwJxTDvUz8beGt9gmm38UPiD1knNWoRwxPWbUa/Edqhs
	 GavpygggLoQWYJsMARvJoGmNsEEycThQ4TcdA8OZZdKxTXwdw002CZ1e0LQ5K0h9Xl
	 OgEOrJBv4rhrcrB2OhN0LvFFeMH63y49yf91AqtV6H9IJApK/HxMITFxM4XAgWFObs
	 SC8sBVHa7E0GKJ3svb3TQQ3eUbKJ8aBDz4hLujeInO35Djvj81fvMOl60N0cSl9wYV
	 vnb28awc3sojCGLx3gbL2l4XN8lWv+kOboYRUv8miyFKT0Q5Crxz7ykDbLOcNPzSHd
	 qbdqGuTKLoPkw==
Message-ID: <sashiko-outbox-253971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] ASoC: fsl_micfil: Fix regmap stuck in cache-only
 mode without runtime PM
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207114143.491580-2-phucduc.bui@gmail.com>
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
 <20261207114143.491580-2-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:04:02 +0000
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
- [Low] ASoC: fsl_micfil: Fixes tag cites b5cf28f7a890 instead of
  367365051b06
--

commit ede9839889c6881de0be004b5f967b17156fb9e9
Author: bui duc phuc <phucduc.bui@gmail.com>

> ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime PM
>
> The probe function explicitly enables regmap cache-only mode after
> pm_runtime_put_sync(), but cache-only mode is only disabled again in
> fsl_micfil_runtime_resume().
>
> With CONFIG_PM=3Dn, fsl_micfil_runtime_resume() is called only once,
> manually in probe, and never again afterwards. The regmap therefore
> stays in cache-only mode and all register writes never reach the
> hardware.
>
> The explicit call is redundant when runtime PM is enabled, as
> fsl_micfil_runtime_suspend() already enables cache-only mode. Remove
> it so that the regmap stays writable with CONFIG_PM=3Dn.
>
> Fixes: b5cf28f7a890 ("ASoC: fsl_micfil: Don't use devm_regmap_init_mmio_c=
lk")
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

[Severity: Low]
Should the Fixes tag cite 367365051b06 ("ASoC: fsl_micfil: Add
fsl_micfil_use_verid function") instead of b5cf28f7a890 ("ASoC: fsl_micfil:
Don't use devm_regmap_init_mmio_clk")?

Commit 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
added the manual fsl_micfil_runtime_resume() call and the runtime PM
get/put cycle in fsl_micfil_probe() that made regcache_cache_only() both
redundant under CONFIG_PM=3Dy and broken under CONFIG_PM=3Dn.

Before that commit, busclk stayed disabled after pm_runtime_enable(), so
regcache_cache_only(micfil->regmap, true) was still needed to prevent
unclocked register writes in fsl_micfil_dai_probe().  Backporting this
deletion onto older stable trees would break them under CONFIG_PM=3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114143.4915=
80-1-phucduc.bui@gmail.com?part=3D1
