Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385849;
	b=W2r6wCLdQdRe57xgft2OKsqnsQuGLhfHaHszR/9/JWicAXSvjspZDBB7YkzGBM3UUkWM
	 QaNRCUKN77dKbvuova90o9ZInHKf0aA7T+alp9b4fDNAEPYPUc/t9E97dau8lKdsIKKdb
	 eRovzduKifXb0NtYuz0ROgEvyUjBbeP+cMiah34f4au59vpVUzFekbVo4pMrc5ctU76ax
	 lenOmQ93q7FSMSCgE2XdcOSv71hDcgvADtZAUVGX/MmRDmdmL8gxsqONkWX0Z2sr2GoU8
	 NSrXNx6MKhu9lA/yXKipqn5GpVbVRUrpPYY6gXk5pBICpo+RmVcmf4XrD0SnSxo/tFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385849;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QbeW1W/ZfLtn1SeKOhcrRmzduPs0OH7Y4x9x8yAEe8Q=;
	b=IvJ3iuD3vefYedkXJlTfqetSwt9CgHAynD5DLKeLDmEZ9hXXvaV0AxAXTUfNXaLRxPnf
	 wp5cpFHrHyj8AdcgJXYc0HdgiP26tal/kF0gyAUfwVohnZtYKlNJX33A/VqTuEZrke9YL
	 1K2Opwlcuu2JoZbX4EhxVjxosHvSIGWfuTjrAsdZhIFqA0u2N0ZVscJaKlKd6OZCGzrXi
	 6V2kAQ7z+aLPWjLf1Sn7jrnlL2el1AITYXnxewXV/ULcGqjKi8Zjg33ys62zb9V8rGKOm
	 Nrud6CXHXspIqWaHh6G2saDyKYy+mYKFjX+JHwZvvXRuPUdngya6OsC3cY6LQU/doUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SCS/saeD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBFA606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 15:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCS/saeD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6381F000D9;
	Sun, 27 Dec 2026 15:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798385848;
	bh=QbeW1W/ZfLtn1SeKOhcrRmzduPs0OH7Y4x9x8yAEe8Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SCS/saeDtYuxTxpUq44mBbFkzuRgM7zqE8DT5R5LTVgUiQPfw/RTtS9yAkugt9TDg
	 BtAY+dQe04d5tVYLzeefyMSAXw8o490xkHsRKRDjVto2fCKsEl+dViLq9aQA0n49H2
	 w/ZHl2FPMplqrUBS4nSmE7HuIWJTT6Ho8CS9PabIvAEe7+eP297y6Afu9NV+mlSYYN
	 puenPAdHkKalgM+o5nlhZ5PBWBh2KjP6acrQbg19N78OWzXxr7hzNaYPqh85UlsK1j
	 OCGX0ZLf2KCB2erHxo62VRy8Z/DHFqMhbC3dKoYavtdhq4QZylQjfJ6dIHiRrl0B//
	 +fYWrgpd6ebWA==
Message-ID: <sashiko-outbox-289652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ASoC: codecs: ES8389: release the supplies on
 removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Grec" <alex092lap@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227152631.2812750-3-alex092lap@gmail.com>
References: <20261227152631.2812750-1-alex092lap@gmail.com>
 <20261227152631.2812750-3-alex092lap@gmail.com>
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
Date: Sun, 27 Dec 2026 15:37:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: es8389: stale regcache on rebind after
  es8389_power_off()
- [Medium] ASoC: es8389: unsynchronized es8389_power_off() and powered
  flag
--

commit 928cab44e139994d39af8284b02a235927c2067e
Author: Alexander Grec <alex092lap@gmail.com>

ASoC: codecs: ES8389: release the supplies on removal

This commit introduces a shared es8389_power_off() helper guarded by a
powered flag so both es8389_remove() and es8389_i2c_shutdown() disable
the core supplies only when they were enabled.

> diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
> index 9b24c7fc609c5..d5ade43bcaadc 100644
> --- a/sound/soc/codecs/es8389.c
> +++ b/sound/soc/codecs/es8389.c

[ ... ]

> @@ -1081,6 +1082,7 @@ static int es8389_probe(struct snd_soc_component *c=
omponent)
>  		return ret;
>  	}
> =20
> +	es8389->powered =3D true;
>  	es8389->hpf_freq =3D ES8389_HPF_DEFAULT;
>  	es8389_init(component);
>  	es8389_standby(component);
> @@ -1088,9 +1090,10 @@ static int es8389_probe(struct snd_soc_component *=
component)
>  	return 0;
>  }
> =20
> -static void es8389_remove(struct snd_soc_component *component)
> +static void es8389_power_off(struct es8389_private *es8389)
>  {
> -	struct es8389_private *es8389 =3D snd_soc_component_get_drvdata(compone=
nt);
> +	if (!es8389->powered)
> +		return;
> =20
>  	regmap_write(es8389->regmap, ES8389_MASTER_MODE, 0x28);
>  	regmap_write(es8389->regmap, ES8389_HPSW, 0x00);
> @@ -1101,6 +1104,14 @@ static void es8389_remove(struct snd_soc_component=
 *component)
>  	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
>  	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
>  	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
> +
> +	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_s=
upply);
> +	es8389->powered =3D false;
> +}
> +
> +static void es8389_remove(struct snd_soc_component *component)
> +{
> +	es8389_power_off(snd_soc_component_get_drvdata(component));
>  }

[Severity: Medium]
Does disabling core_supply in es8389_power_off() leave the regmap cache
stale across a sound card rebind?

es8389->regmap is created once in es8389_i2c_probe() with REGCACHE_MAPLE
and survives component removal, while disabling the core supplies resets
the codec registers to power-on defaults.

On the next es8389_probe(), regmap_update_bits() on cached registers such
as ES8389_MIC1_GAIN and ES8389_MIC2_GAIN in es8389_init() sees matching
bits in the stale cache and skips the I2C write, leaving hardware and
ALSA controls out of sync.

Dropping or reinitializing the cache on power-off or rebind would keep it
aligned with the reset hardware.

[ ... ]

> @@ -1132,21 +1143,7 @@ static const struct regmap_config es8389_regmap =
=3D {
> =20
>  static void es8389_i2c_shutdown(struct i2c_client *i2c)
>  {
> -	struct es8389_private *es8389;
> -
> -	es8389 =3D i2c_get_clientdata(i2c);
> -
> -	regmap_write(es8389->regmap, ES8389_MASTER_MODE, 0x28);
> -	regmap_write(es8389->regmap, ES8389_HPSW, 0x00);
> -	regmap_write(es8389->regmap, ES8389_VMID, 0x00);
> -	regmap_write(es8389->regmap, ES8389_RESET, 0x00);
> -	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0xCC);
> -	usleep_range(500000, 550000);//500MS
> -	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
> -	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
> -	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
> -
> -	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_s=
upply);
> +	es8389_power_off(i2c_get_clientdata(i2c));
>  }

[Severity: Medium]
Can es8389_i2c_shutdown() race with es8389_remove() on es8389->powered
and es8389_power_off()?

The two paths hold disjoint locks: device_shutdown() holds
device_lock(&i2c->dev) without ASoC client_mutex, while card or sibling
unbind holds client_mutex without device_lock(&i2c->dev).  Because
es8389_power_off() sleeps for 500-550 ms before clearing es8389->powered:

CPU0                              CPU1
device_shutdown()
  device_lock(&i2c->dev)
  es8389_i2c_shutdown()
    es8389_power_off()
      if (!es8389->powered)
      usleep_range(500000, ...)
                                  snd_soc_unregister_card()
                                    mutex_lock(&client_mutex)
                                    ...
                                      es8389_remove()
                                        es8389_power_off()
                                          if (!es8389->powered)
                                          usleep_range(500000, ...)
      regulator_bulk_disable(...)
      es8389->powered =3D false
                                          regulator_bulk_disable(...)
                                            <-- unbalanced disable

Both paths can interleave I2C register writes (including after supplies
are disabled) and both call regulator_bulk_disable(), triggering
unbalanced-disable warnings from the regulator core.

Serializing es8389->powered and the power-on/power-off paths with a
mutex in struct es8389_private would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227152631.2812=
750-1-alex092lap@gmail.com?part=3D2
