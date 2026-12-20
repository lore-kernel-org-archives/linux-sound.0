Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779260;
	b=ezDoUPcXOd/Z/X33CbJ+BhDLp+6gK6KU0sTP0Z58VJG1wt3igAYoYaTNPKuJ1N/qAjSu
	 PvIupzNE9L3B1N68bCCFRRQxYLtiA1Mq4ZWOal4cdBp51r5ZyCLP3FeGvOFVfVH/I5mm4
	 cAzJtS1kPhLVI/y5c9BYuXAY9ZzJKqp5peEVYBVtjg4P5o/43zt1O14dUXxL32BLgB7X1
	 ISFutebd6bQaEzq5U1G5sRNxeUogTIrJb0IFj9lLnmPeqU2dywZSYl0cVwG5w2JgIijz8
	 r0BdUFVJr6NnvyWMtuekdjQTX/xxOwvYH/719kBeeu6Gf1sv1YP62sb//K5mr3jnUhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u/DiGQ+lB78J9l5TTvQ57X6XyOqUu+JzLpJ0SPoh76k=;
	b=LKZUqCTRc/DbXxLhea/IENCVdQjH8IX8vcWBW2fkYzydGUKRuX+i2WShm0Jh/iAyFOSA
	 jPUiHnmG8Eu/pZG74r7fSE3Ogatqn8yE5XVI5OttxfsuuMMLBUxhYBrwfoIfgX7fg1PEJ
	 NRmn72+wqsBQk+XqiI1lqKxr8SuRf3I8PanrzDopOcxOoSNQilNrF7i9z1Aw72OuFDMOW
	 qbqbGca4YtHWXWsvhn1VTYANSoTdy1EioP2TkhQQGJ5NQrovhEXKyRJ0Ynslf5uS1v5SN
	 SUK24lNfjhe4v8KxV9FsVZZq1PdSo69ZJEVbe5a0vu+BBwrvvVnBECZZQ3qPj8a6QCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELGoV2Na;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440E5606A31A;
	Sun, 20 Dec 2026 15:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELGoV2Na
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 994881F000D9;
	Sun, 20 Dec 2026 15:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779259;
	bh=u/DiGQ+lB78J9l5TTvQ57X6XyOqUu+JzLpJ0SPoh76k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ELGoV2Na9XP8LEHAoz57SkUPlcSiD82dBhJumzEvgEpr+zW0AImoV6Oka91X2Jil0
	 ACgUIointCEayeZDzjHsrL8RHws0q8X+OGgKq9+xfT9yGjNzbmidwkcFUaeS9LjtVE
	 JD2PNoghLN8V5BKY2wXZ37cESNfU4oUZxgg7VjzRHwJvlx9EU4TXztWyIaIa9YtBQU
	 c47rMsbpOrOACFK+uL2EoboPTvU/pqP34IoxpHkKZKfFIrKmOpF+nW6wWF58P92ueD
	 jFApMdmrVkJF6oLG1xREK835rPllBGJRmEO0BS/zfl8fIVU1Y4k6pKCOIOL/g0uTs9
	 LCWmezYLjIDKw==
Message-ID: <sashiko-outbox-280479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ASoC: codecs: Add Maxim MAX98505 speaker
 amplifier support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-asoc-max98505-v2-2-a411258c5f93@gmail.com>
References: <20261220-asoc-max98505-v2-0-a411258c5f93@gmail.com>
 <20261220-asoc-max98505-v2-2-a411258c5f93@gmail.com>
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
Date: Sun, 20 Dec 2026 15:07:39 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: max98505: hardcoded BCLK source breaks external MCLK
  selection
- [Medium] ASoC: max98505: DT power supplies ignored in
  max98505_i2c_probe()
- [Medium] ASoC: max98505: optional DT MCLK clock ignored in
  max98505_i2c_probe()
- [Medium] ASoC: max98505: register state lost on suspend/resume without
  regcache
--

commit b54046ade423693134aed0401ce9ba6cdc23fc4d
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

ASoC: codecs: Add Maxim MAX98505 speaker amplifier support

This commit adds an ASoC codec driver for the Maxim MAX98505 mono Class-D
speaker amplifier over I2C, supporting I2S playback, clock divider
configuration, volume control, and DAPM power management.

> diff --git a/sound/soc/codecs/max98505.c b/sound/soc/codecs/max98505.c
> new file mode 100644
> index 0000000000000..4999fbf96cfa4
> --- /dev/null
> +++ b/sound/soc/codecs/max98505.c
> @@ -0,0 +1,598 @@

[ ... ]

> +static const struct regmap_config max98505_regmap =3D {
> +	.reg_bits	=3D 8,
> +	.val_bits	=3D 8,
> +	.max_register	=3D MAX98505_R0FF_VERSION,
> +	.volatile_reg	=3D max98505_volatile_reg,
> +	.readable_reg	=3D max98505_readable_reg,
> +	.cache_type	=3D REGCACHE_NONE,
> +};

[Severity: Medium]
Can register state be lost across system suspend/resume when cache_type is
REGCACHE_NONE and neither max98505_component_driver nor max98505_i2c_driver
implements PM callbacks?

max98505_component_probe() programs non-default settings such as R020_FORMAT
(DAI_DLY_MASK), R021_TDM_SLOT_SELECT, R02D_GAIN (DAC_IN_SEL), filters, ALC,
and boost limiter once at probe, while max98505_dai_set_fmt() sets clock
inversion only at card setup.

If the rails are power-gated during suspend, snd_soc_suspend() calls
regcache_mark_dirty() (a no-op under REGCACHE_NONE), so those registers stay
at reset defaults after resume and leave playback silent or corrupted.

Enabling a regmap cache and calling regcache_sync() on resume would restore
this state.  Also, max98505_i2c_driver has no shutdown callback to mute and
disable an active amplifier on reboot or poweroff if DAPM shutdown does not
run.

[ ... ]

> +static int max98505_dai_set_fmt(struct snd_soc_dai *dai, unsigned int fm=
t)
> +{

[ ... ]

> +	ret =3D regmap_update_bits(max98505->regmap, MAX98505_R01A_DAI_CLK_MODE=
1,
> +				 MAX98505_DAI_CLK_SOURCE_MASK,
> +				 MAX98505_DAI_CLK_SOURCE_MASK);

[Severity: Medium]
Does unconditionally setting MAX98505_DAI_CLK_SOURCE_MASK here and in
max98505_component_probe() prevent selecting an external MCLK?

In the sibling max98925 driver, register 0x1A bit 6 selects MCLK when 0
(clk_id 0) and BCLK when 1 (clk_id 1).  Here, nothing ever clears bit 6,
while max98505_dai_set_sysclk() only accepts clk_id 0 with MCLK frequencies
without updating R01A and rejects clk_id 1 with -EINVAL.

As a result, boards using the external MCLK input documented in
Documentation/devicetree/bindings/sound/maxim,max98505.yaml stay locked to
BCLK despite MCLK divider programming, breaking audio playback, and machine
drivers passing clk_id 1 for BCLK fail with -EINVAL.

[ ... ]

> +static int max98505_i2c_probe(struct i2c_client *client)
> +{

[ ... ]

> +	mutex_init(&max98505->lock);
> +	max98505->dev =3D dev;
> +	max98505->sysclk =3D 12288000;
> +	max98505->volume =3D 0x14;

[Severity: Medium]
Should max98505_i2c_probe() acquire, enable, and query the optional DT cloc=
ks
property instead of hardcoding sysclk to 12288000?

The maxim,max98505 binding documents an optional clocks property on the cod=
ec
node for external MCLK.  simple-audio-card's simple_util_parse_clk() only
reads clk_get_rate() for a clock on the codec node and does not store or
enable it.

Without handling the clock in the codec driver, a gated external MCLK is
never enabled (or gets disabled by clk_disable_unused() at late_initcall),
probe deferral on an unready clock provider is missed, and non-12.288 MHz
rates are not picked up unless a machine driver calls set_sysclk().

> +
> +	max98505->regmap =3D devm_regmap_init_i2c(client, &max98505_regmap);
> +	if (IS_ERR(max98505->regmap))
> +		return dev_err_probe(dev, PTR_ERR(max98505->regmap),
> +				     "failed to allocate regmap\n");
> +
> +	ret =3D regmap_read(max98505->regmap, MAX98505_R0FF_VERSION, &rev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to read version\n");

[Severity: Medium]
Can this version read fail or lose power later on boards that wire
vbat-supply, dvdd-supply, pvdd-supply, or vioc-supply to switchable
regulators?

The binding declares all four supplies, yet max98505_i2c_probe() never gets
or enables them.  If a rail is off or unready, the version read fails inste=
ad
of deferring; if left on by the bootloader, regulator_late_cleanup() disabl=
es
unconsumed rails at late_initcall, breaking later I2C access and playback.

Requesting and enabling these supplies with devm_regulator_bulk_get_enable()
before the first register access would handle both switchable and omitted
supplies.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-asoc-max98=
505-v2-1-a411258c5f93@gmail.com?part=3D2
