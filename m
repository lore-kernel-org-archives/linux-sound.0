Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644757;
	b=PAKr5QU4oZe4/HgeZwBxQfl82zk0Yz3TpzAaF9w/hE+OzBgxsFOMzfUbXtmi8xnSLOID
	 1CZewbBIhhvP9Jf/fiHBi1IFM/jUixzCG2zVifNLnBzQYYsRi0JHF3CWsj+yb2pEErRaA
	 I0Etr/uZ2FUL1SB7fNxXB/vSMRMzWeHiuHwQD+QwmNJo4QcIN/bHgUOKNxQuTumbCrxUH
	 r4hqVmTppnOF5IrUB4V+UDDKCxynW9okr/BUSemuHa8udA4dUzN/yBQMrk1WQZqvsgaU5
	 wblNnMJF9v/runvbhQknmcVZi00Pz/T4QbshKz5YeJxfcA+95AtA/HUJqt6/VXQZeRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=T4lh15Z74pEW5khvFP0+vkSSFV8omo8N/Yt0gv9RLPE=;
	b=y1VuvyS6p32bH/e8YjVa4weAdr1PQKGElzVXinECZlGzLnANlL+QSDB13oGCFbLGC1fD
	 ZaPMznhE31TLidjHTca4S4IfdCsi1oGgVMDRusDZYPXQc1bTGXlE/rtVeRpo5pAfy+qo2
	 21iPbt1s0wky7PyqKTTi82wejSTj/WYG4uLYa+pUGmVXkj64T8nAQy7abCawqnv/6Oei2
	 QrugT1Aq0HeOMkCSlNlU7Ugv0rUB2O6KwuqDGEHcMkdM5+MEfRKsAg65SUK7ePgR5QGGA
	 ieiggBwUD+ko8NHq0Ij1wpGkY8W4U8c/mEe2fLXiLxVowfiZ7tHce0C60HaDiFD0Iyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhF+dKaU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1982A606AF38
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhF+dKaU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5A51F00A13;
	Mon,  7 Dec 2026 11:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644756;
	bh=T4lh15Z74pEW5khvFP0+vkSSFV8omo8N/Yt0gv9RLPE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LhF+dKaUn/M9EAq8WY8FMjR9YZ416Khw2upK7SKO3DelPR/VeaMZKAc5Bt7Bbn+Xs
	 CziCdKL3FRgPlyAs/yk6SalCy5cIqjEoHtaSYQaGiR1XFilR/xv5IJ83nTyCKkEOkX
	 TnVONWGQ0cN2thVKHuj2nORvPHdX64PRvyjqX9enm666IZjZ9CzPpX5TgCyH44Uf6c
	 0gu4SUwZp3KGVpX6n20Kk2M2WS0MRFAR4sSXvH1COU7ElGcqck9hiDjBCv5kH21WC5
	 6Ma2ySA8jPpQyC7v8Fos0GBCdzzEgGPoBOs32bkqZs4aRYALQQgKSXHFKGnncIS9ym
	 xsUo2qxsvkwdQ==
Message-ID: <sashiko-outbox-253961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ASoC: fsl_mqs: Use dev_err_probe() for clock errors
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207114353.491662-2-phucduc.bui@gmail.com>
References: <20261207114353.491662-1-phucduc.bui@gmail.com>
 <20261207114353.491662-2-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:59:15 +0000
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
- [Low] ASoC: fsl_mqs: core clock defer still hits dev_err() in
  fsl_mqs_probe()
--

commit dc1c12f3484c1ccd3b01327bf145d14fe4c72f29
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: fsl_mqs: Use dev_err_probe() for clock errors

This commit replaces dev_err() with dev_err_probe() when fetching the
core and mclk clocks in fsl_mqs_probe() to suppress error messages on
-EPROBE_DEFER.

> diff --git a/sound/soc/fsl/fsl_mqs.c b/sound/soc/fsl/fsl_mqs.c
> index b171120952aad..d916abfa246ab 100644
> --- a/sound/soc/fsl/fsl_mqs.c
> +++ b/sound/soc/fsl/fsl_mqs.c
> @@ -292,19 +292,15 @@ static int fsl_mqs_probe(struct platform_device *pd=
ev)
>  		}
> =20
>  		mqs_priv->ipg =3D devm_clk_get(&pdev->dev, "core");
> -		if (IS_ERR(mqs_priv->ipg)) {
> -			dev_err(&pdev->dev, "failed to get the clock: %ld\n",
> -				PTR_ERR(mqs_priv->ipg));
> -			return PTR_ERR(mqs_priv->ipg);
> -		}
> +		if (IS_ERR(mqs_priv->ipg))
> +			return dev_err_probe(&pdev->dev, PTR_ERR(mqs_priv->ipg),
> +					     "failed to get the core clock\n");
>  	}

[Severity: Low]
Will devm_regmap_init_mmio_clk() still log via dev_err() when the core
clock defers?

Immediately above, devm_regmap_init_mmio_clk() calls
regmap_mmio_gen_context() -> clk_get(dev, "core") and propagates
-EPROBE_DEFER directly. Because its error path still uses dev_err(),
probe logs an error and returns before reaching this dev_err_probe().

In the TYPE_REG_GPR branch, syscon_node_to_regmap() can also return
-EPROBE_DEFER and still logs with dev_err(). Converting both regmap
error paths to dev_err_probe() would suppress deferred-probe errors
there as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114353.4916=
62-1-phucduc.bui@gmail.com?part=3D1
