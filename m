Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812372;
	b=4jKguo8axIpLGA7gw2qnpLcDxSpPY/wz+6w2ikz5uoFlKBL31vmzRSli9hBjksyOm5rE
	 1q+4KC02dA1rJwJcWNmVr6lZgGl4aiDbs5kYAQrTKYedJRFHt2Xw8tncTL6LjT8NJUrlr
	 BrrkfWzrMm5zZ6lAYrkz2UIjhhBvFXe3F7R9Uow+w3qvkWTMIPQC5QKXWzXpPoFcj2QCP
	 vLxLqbaOllwyNGVN3mzgx4eIx43X9Fh41jlIIbN6X2ZP+Gm/KHXFD8fr3eKkmK/YSE0Tu
	 M5tM3gwMMGNyLSJopL4+x6yrlnGxROQzWt9iD+DDAIw9OQDyQKFDR9NR3l9d2oRcdOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812372;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3W6XgzpL+cYNk36XXuQgp+szg8HJ4c9twliaAiMPKzg=;
	b=TSj2uATotTR/p0PbA4BQtkkDIGcvWHUZ2mnSmPF1aqjMvuGp+AsjUDRLC8EAyuliAYWK
	 Ug04oXimtz3RNUQiUuVVHi3Nwpox9UI+aupxqf311D+8yu9SueLQmsDC41IxQllS+XLRr
	 EUPbJKPDqesJEpqkRHhxez9ApuH4ciwt0w2mWxmNECUVuECHXbFj6bv5FV0ZbM+MWJbS8
	 CULJWsNWFRxRevAhUxIUc1DNI48P1zv/nn+CdTjeeEEiqJfJQESWhColgRfaUVMA14aaO
	 ARlmhXnaczl1JVKe+R+VhDOC65OpMqOAa+zsQ8+s7tds4Z2Ooj30QjEiMmFtOfU0Jgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6DAD0ez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EC5606A31F;
	Fri,  1 Jan 2027 14:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6DAD0ez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67EE1F000C4;
	Fri,  1 Jan 2027 14:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798812372;
	bh=3W6XgzpL+cYNk36XXuQgp+szg8HJ4c9twliaAiMPKzg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y6DAD0ezwloHtW/aYoDWRA1xszY2d8InxnRctUjk5dkb9qhpicG82lDTi8gn2CTHv
	 A05fCc5mEJMNM3luh0vilW9UAV0bSg9mhfOVrzFQ6Gm5cOycNeCpMIFteQOYf9mk77
	 5ZunYDk250lOrHSz8Je6mX12mDeJ1brJQWMFbRfOfWqB5OZmMxH2Gw9uYHW3Pyov1B
	 FIoK5pPzX8/hqEDt3gq4q525rZOD5iYTKQPmmSVcck5T/WR+aN/+5h/qkrOzGxKvWv
	 uF6AFxQLldWLMGDyif9zo84AgI7OXapxeoMK9KuC5AYSD48kEBW7n6/NvjoU6tJy2S
	 KrMB4s/WAxxxA==
Message-ID: <sashiko-outbox-294757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] ASoC: max98927: add the MAX98937 register layout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miguel Sobral Teixeira" <mest2011mest@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270101134048.59477-4-mest2011mest@gmail.com>
References: <20270101134048.59477-1-mest2011mest@gmail.com>
 <20270101134048.59477-4-mest2011mest@gmail.com>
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
Date: Fri, 01 Jan 2027 14:06:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: max98927: unnamed dual regmaps collide in debugfs on
  MAX98937 probe
- [Low] ASoC: max98927: max98937_raw_regmap debugfs collision and
  unguarded reads
--

commit 3ba066b7974a1c5c558cc407e91984d6f0ebc0f0
Author: Franco Ortiz <franqitto@gmail.com>

ASoC: max98927: add the MAX98937 register layout

This commit adds support for the MAX98937 amplifier by introducing a
translating regmap backed by a raw I2C regmap, along with the corresponding
I2C and OF device ID entries.

> diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
> index e3a841a433ed1..03a7c50034286 100644
> --- a/sound/soc/codecs/max98927.c
> +++ b/sound/soc/codecs/max98927.c
> @@ -811,6 +811,91 @@ static void max98927_slot_config(struct i2c_client *=
i2c,

[ ... ]

> +static const struct regmap_config max98937_raw_regmap =3D {
> +	.reg_bits         =3D 16,
> +	.val_bits         =3D 8,
> +	.max_register     =3D MAX98937_REV_ID_REG,
> +	.cache_type       =3D REGCACHE_NONE,
> +};

[Severity: Low]
Can dumping max98937_raw_regmap via debugfs issue unguarded I2C reads to
unmapped, reserved, or clear-on-read registers?

Because max98937_raw_regmap sets .max_register to 0x0600 with REGCACHE_NONE
and omits .readable_reg and .rd_table, regmap_readable() returns true for
every address in 0x0000..0x0600.  Reading its debugfs registers file issues
raw I2C reads across all 1537 addresses.

Providing a .readable_reg callback or .rd_table would restrict debugfs reads
to valid registers.

> +/* No register defaults: the reset values are read from the chip. */
> +static const struct regmap_config max98937_regmap =3D {
> +	.reg_bits         =3D 16,
> +	.val_bits         =3D 8,
> +	.max_register     =3D MAX98927_R01FF_REV_ID,
> +	.readable_reg	  =3D max98927_readable_register,
> +	.volatile_reg	  =3D max98927_volatile_reg,
> +	.reg_read	  =3D max98937_reg_read,
> +	.reg_write	  =3D max98937_reg_write,
> +	.cache_type       =3D REGCACHE_RBTREE,
> +};

[ ... ]

> @@ -841,8 +926,19 @@ static int max98927_i2c_probe(struct i2c_client *i2c)
>  	}
> =20
>  	/* regmap initialization */
> -	max98927->regmap
> -		=3D devm_regmap_init_i2c(i2c, &max98927_regmap);
> +	if (max98927->type =3D=3D MAX98937) {
> +		max98927->raw_regmap =3D
> +			devm_regmap_init_i2c(i2c, &max98937_raw_regmap);
> +		if (IS_ERR(max98927->raw_regmap))
> +			return dev_err_probe(&i2c->dev,
> +					     PTR_ERR(max98927->raw_regmap),
> +					     "Failed to allocate raw regmap\n");
> +		max98927->regmap =3D devm_regmap_init(&i2c->dev, NULL, max98927,
> +						    &max98937_regmap);
> +	} else {
> +		max98927->regmap
> +			=3D devm_regmap_init_i2c(i2c, &max98927_regmap);
> +	}

[Severity: Low]
Do these two regmap registrations collide in debugfs on MAX98937 probe?

Neither max98937_raw_regmap nor max98937_regmap sets .name, so
regmap_debugfs_init() uses dev_name(&i2c->dev) for both.  The raw regmap
claims the directory first, so registering max98927->regmap fails
debugfs_create_dir() with -EEXIST.

This logs a kernel error on probe and leaves the primary regmap without
debugfs entries.  Setting a distinct .name (for example, "raw") on
max98937_raw_regmap would avoid the collision.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101134048.5947=
7-1-mest2011mest@gmail.com?part=3D3
