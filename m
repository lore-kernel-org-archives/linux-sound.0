Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457184;
	b=HVKSDjeVqtWmy2mBC2eoas7Zh+3WjM6kjjJwNUWnD/A020WSlPJZhPaEjKhY/guMTHmW
	 wPDRhX6K01E0IqV3kTmBVx/qUO6UXD3jjM1/5hvA4yibcxgkA0cSe6FB7+K3hAzndJzke
	 0gZOAcCosjoBUZn3KpnszO3WPVPWZxENfDQHcJBT+V7wZXgrUjQYGTFVltkGzo12dXAJj
	 cROszddA50R53KntTNIVPuat6N1x53klspaxCjD4J9DSvJcTKV3kocuuNBeITyLw0rtTu
	 gcmoZilSTEpqjFrDUziVME5IpcCQeKvZgvi2iMsS76uSFUKl3/cpUGTxqg81ugZwqtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3TBBXYKq3gTfKSB+4KHSvHVZ/KfsspgCjqvXDdI0RR0=;
	b=GnRHM7sxkyt4tVsPIOEHEhvMPcPpH7rGRKpahj8iQy8HmOG0Jd9gIdieZMjjONHDaotg
	 MS8GhdtVmz7K3IZRK+J3jSYgfdYL/yh/yvh45fOZQnlUk+J+3CgJEU8RpCa1Wf5GF3TRd
	 MpKHT2LKCtWM/OK2YvH1LbZ8LBjtNa6Al+bg2YsEAtHCQeZxQ89hT96O1pxR+ustocq/G
	 6F8UpG2qhdNiD6H80WPGvokeK5kC+dL8qSQYFTU3cpFcrz2fjZZB1S/JI7dlpZuezq+S3
	 GgKiQG4nTBITXbdsey/TCYb/KskOBRb+brVRePDJVdLYfYP2GwLWG0B0MJU7a7DpvwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j02UwEt8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3D8606A697
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 11:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j02UwEt8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37B601F000DA;
	Mon, 28 Dec 2026 11:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457184;
	bh=3TBBXYKq3gTfKSB+4KHSvHVZ/KfsspgCjqvXDdI0RR0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j02UwEt8pRN/M1uqNaCuQd1onJI2kZUUy4qXfS6+xycONRmKtZljb/I/kB59ISCeT
	 bCxBHGffqclif2N8daarGuPnpZMoezMk1afrytTnn+JJeRVDSSSi9/kguIGDIP86V+
	 /OROvhlPSbtlXkt7GU9eQ835xcXdbLTxTsew9GCIaWYX8w/biwod1xrZ1dgA0ofLvu
	 95j0a/UPwHd5GBiRxwldDRkVz3H25XMcExt8Cl0VncTrr6ReXrykWX2wsMFDMOEdoM
	 d/8X18J6+bSwMwYc240kPI+F4k6g/28EF7GVPQYXHjB/FtSx1nrhemLwdP3bpSRjof
	 wPjgP+YCjuoSQ==
Message-ID: <sashiko-outbox-290305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM
 control hclk
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261228111426.153806-4-phucduc.bui@gmail.com>
References: <20261228111426.153806-1-phucduc.bui@gmail.com>
 <20261228111426.153806-4-phucduc.bui@gmail.com>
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
Date: Mon, 28 Dec 2026 11:26:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: rockchip: unclocked regmap debugfs window in
  rockchip_i2s_probe()
--

commit 4a3dfa391b55b393c22f760e35b74f7d1b9eb4d1
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk

This commit switches i2s_hclk from devm_clk_get_enabled() to devm_clk_get()
and moves its enable and disable into the runtime PM callbacks.  It also
puts the regmap into cache-only mode during probe until the first runtime
resume.

> diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockc=
hip_i2s.c
> index 0791045bb7904..424b7c81361b9 100644
> --- a/sound/soc/rockchip/rockchip_i2s.c
> +++ b/sound/soc/rockchip/rockchip_i2s.c

[ ... ]

> @@ -783,7 +792,7 @@ static int rockchip_i2s_probe(struct platform_device =
*pdev)
>  	}
> =20
>  	/* try to prepare related clocks */
> -	i2s->hclk =3D devm_clk_get_enabled(&pdev->dev, "i2s_hclk");
> +	i2s->hclk =3D devm_clk_get(&pdev->dev, "i2s_hclk");
>  	if (IS_ERR(i2s->hclk))
>  		return dev_err_probe(&pdev->dev, PTR_ERR(i2s->hclk),
>  				     "Can't retrieve i2s bus clock\n");
> @@ -805,6 +814,9 @@ static int rockchip_i2s_probe(struct platform_device =
*pdev)
>  		return PTR_ERR(i2s->regmap);
>  	}
> =20
> +	/* hclk is off until the first runtime resume */
> +	regcache_cache_only(i2s->regmap, true);
> +
>  	i2s->bclk_ratio =3D 64;
>  	i2s->pinctrl =3D devm_pinctrl_get(&pdev->dev);
>  	if (IS_ERR(i2s->pinctrl)) {

[Severity: Medium]
Can a concurrent debugfs read hit unclocked MMIO between
devm_regmap_init_mmio() and regcache_cache_only()?

With i2s->hclk left disabled during probe, devm_regmap_init_mmio() still
exposes /sys/kernel/debug/regmap/<dev>/registers with map->cache_only set
to false:

CPU0                                CPU1
rockchip_i2s_probe()
  devm_regmap_init_mmio()
    regmap_attach_dev()
      regmap_debugfs_init()
                                    read /sys/kernel/debug/regmap/...
                                      regmap_read_debugfs()
                                        _regmap_read()
                                          regmap_mmio_read() <-- hclk off
  regcache_cache_only(..., true)

For readable volatile registers such as I2S_FIFOLR, _regmap_read() misses
the cache and performs a direct MMIO read while hclk is gated, which can
stall the bus or trigger an SError.

Using devm_regmap_init_mmio_clk() with i2s_hclk, or keeping hclk enabled
until after regcache_cache_only(), would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228111426.1538=
06-1-phucduc.bui@gmail.com?part=3D3
