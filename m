Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454547;
	b=q/LeTbWKxuUyTFb5sjPJ5ATilrN6R1D9CphabDjgsokY+QD3Bxqp3j0zaF90ivCOKddB
	 Nk7cSlcHeLPSBBM6SZrgE1rFfYBCJpcL2QK3EIlFAsJXPifv8U9O+5Ctmy0k+BHb/8eNr
	 e9yATHwpWf42Q4qVwxLJ+SzbLuGP2plYLe95zTENuvgm5mBsnhsjdGR0n0EuuXabyq6KP
	 +udWe70dGC9wGrBLIV7cVO5QhmWj9k2KRtm6CXyPwklEdB3QKpREVZX0ifoJB5aYWGHJu
	 LrNpbLqKsotBUFocxX036OJ1O80c//Xk4Vcf6KsUPWKf2FD3RKgjn2I6eF+oisgCkdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WSiCCT9raVANr0TxUSl5zvC5Z2cQxxKzryCeSV2GOOk=;
	b=B4YjQXvDcMUIKmbaFFLng7hSvu6f/dohXAPMYRLI+gX2uCsHCbQM1O+MX+6jhyWCjos4
	 DSTqh2hqfLWZIGnsirzofu8kekmx0LFok98B62fTZ9WyqC6Uh8+p9i5eDsiyuZg8FaeMz
	 EfRETawLyg36ra9OSQFLRVtXKWEiQ17mXf1KaScAUgZQI6OEWXV7DyThXjZY+eYnpnZ6g
	 suRpJq+DETTAtspXy9ZVzK1FHHtb6atAOhNEHlV958xVeLH0i8g9oFlRHzuo+YU4EFUos
	 2NqldNLrellTYVBfvA6RXKwbLHyldXb1cr7/iz9VKJriJRWjJ46ktCGH6hd1Ab7EFJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UIVeUBwQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D8A606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 10:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UIVeUBwQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AD051F000DA;
	Mon, 28 Dec 2026 10:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454547;
	bh=WSiCCT9raVANr0TxUSl5zvC5Z2cQxxKzryCeSV2GOOk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UIVeUBwQ9e6zRE56Gn9vW8lwpIn5r2eTEQbyK4PtRdRxpiIjJRwFqLcxprWplYh0y
	 fSyIHbL7pzvwqpJTktP2cYk3kGuY5gWAOw/Ekyi884dy+TWI+9yq+s4tHXHpydD9lr
	 qne+AAK7EE65+qlrGTz4G+XSpIcw191u5pCz6pRAdkrLSon7fSETDKmDTSzG1QSYzK
	 WWoeDTdcoehTwjsnk1DbR5PH0v5couKBgzgeS07HkvBEyAuiiYV/pZVlU2WBzytBMJ
	 a3loE1TrKWvUm5uJevqitqaaUwpknNdwuEhCYeX4oX4ThcrSttFcU+7rKsD8q3fund
	 lm1gH66Bi4c0w==
Message-ID: <sashiko-outbox-290239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] ASoC: codecs: ES8389: release the supplies on
 removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Grec" <alex092lap@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261228102503.3804047-3-alex092lap@gmail.com>
References: <20261228102503.3804047-1-alex092lap@gmail.com>
 <20261228102503.3804047-3-alex092lap@gmail.com>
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
Date: Mon, 28 Dec 2026 10:42:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: es8389: mclk left enabled when es8389_power_off() cuts
  supplies
- [Low] ASoC: es8389: es8389_power_off() leaves regmap live after
  cutting power
--

commit f81245cdb4c1b829511e6fa527847599093058af
Author: Alexander Grec <alex092lap@gmail.com>

ASoC: codecs: ES8389: release the supplies on removal

This commit moves the power-down sequence and regulator_bulk_disable()
into a shared es8389_power_off() helper called from both es8389_remove()
and es8389_i2c_shutdown(), guarded by a power_lock mutex and a powered
flag, and drops the regmap cache when powering off.

> diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
> index c52aa111bfb4d..13c749c6ab10e 100644
> --- a/sound/soc/codecs/es8389.c
> +++ b/sound/soc/codecs/es8389.c

[ ... ]

> @@ -1088,9 +1094,12 @@ static int es8389_probe(struct snd_soc_component *=
component)
>  	return 0;
>  }
> =20
> -static void es8389_remove(struct snd_soc_component *component)
> +static void es8389_power_off(struct es8389_private *es8389)
>  {
> -	struct es8389_private *es8389 =3D snd_soc_component_get_drvdata(compone=
nt);
> +	guard(mutex)(&es8389->power_lock);
> +
> +	if (!es8389->powered)
> +		return;

[ ... ]

> @@ -1103,6 +1112,16 @@ static void es8389_remove(struct snd_soc_component=
 *component)
>  	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
>  	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x10);
> =20
> +	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_s=
upply);
> +	es8389->powered =3D false;

[Severity: Medium]
Can es8389_power_off() cut the core supplies while es8389->mclk is still
enabled?

es8389_probe() enables mclk and leaves it on until snd_soc_dapm_sync()
runs at the end of snd_soc_card_bind().  If card bind fails or returns
-EPROBE_DEFER before then, es8389_remove() cuts power without disabling
mclk, leaking the clock enable count and driving an unpowered codec.

> +
> +	/* The chip forgets its registers, so the cache must too */
> +	regcache_drop_region(es8389->regmap, 0, ES8389_MAX_REGISTER);
> +}

[Severity: Low]
Should es8389_power_off() also put es8389->regmap into cache-only mode?

Because es8389->regmap belongs to the I2C device and outlives sound card
removal, reading regmap debugfs while the card is unbound misses the
empty cache and issues live I2C reads to the unpowered chip, causing I2C
errors while vddd is off.

Calling regcache_cache_only(es8389->regmap, true) here and clearing it in
es8389_probe() after enabling the supplies would prevent that bus
traffic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228102503.3804=
047-1-alex092lap@gmail.com?part=3D2
