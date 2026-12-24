Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079644;
	b=WwdwrPjF47O9qY+EQKDjsD+yNr6TSdwJql0Qus/LsKR0Vv2NsT6phwgFa9SRzp1vkoBt
	 YYGerWH1DVrY5AUS8ngzE1HG7zDaqEeked5AvGqS3dBvwI62nd647LCsMWq5bIqFc3/2f
	 a3q8KY1m0TCwJaOXe2MG+R7M5Hwhh9EfGzv+lkhjULfiR2Vpn3AYOD4k8XBPeO4hw+9Dq
	 Ggt+0xD76Kd3qzo+1yjIJxjo/ScHGQwMXVhqenybjvqT17zoyTF0KPpd0tpeNypUA8e/j
	 Pe313dfnxZBePsK6miQYCHRxQjk7QnZWEN62FVFPYFKq8wE/w1NbaJNIrydMz1BGkYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZUIQwzvZYDqMc0ps6DPNbH0nPVckFDLxXX6syTtMpaM=;
	b=MkZvFz1Fgjlt84ruz8oAqZcCY0s9mjhkbrBrQp/eZMTM54W+BLoISL0p/AXBXU5EiZM7
	 pWBrlgHlymFQd1wA7+6+KX5j58bovVvWtv1gKyK8LuAl7q3dbITkNZLxFyJ65v7X7vsMi
	 CKRDvhHPeb30Sk/yMrMnzACQ9UML4752R0+7kRAmExxPnuqBDxrjCXXCkTfnxokm+L/1q
	 etP7n0U8zVEsJKOId9PB0k4MKSjCMvfYCpN6XmwwQCipVbTCo/ADJ+EXKOnvWYYUscI9Q
	 TWS5xSgZe8v2mojD3+XAR5I6Pf4BDzO7zLiQCDBQLE0C+ArpVWYurSnv7Uy5GBuNyZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USnK8LMz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D3E606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USnK8LMz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69B9A1F00AEA;
	Thu, 24 Dec 2026 02:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079644;
	bh=ZUIQwzvZYDqMc0ps6DPNbH0nPVckFDLxXX6syTtMpaM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=USnK8LMzFjhpct+dfjhYxcvYCUSyME1TVVusLJ9wDqS2ysZjUBOwxh49LcQynTPW0
	 +B2c3noQMJOsBUNFrIE9rn39sUhP/u1IfAcqKClCJCK2B92FeZ3WkOzrH33tHm86MB
	 ORM/U7g4H2o/ina/PbmmU05RrlfEwUDoIDKLP14VYAna/aevgZwRPRVtNNv1Ynqgp/
	 adJpoapwP1n+wiGBWSLuC0w+GFS+Ep4hJUR5fkhWhXVJcJRJ4IRnkt/5d7S6GX+KX8
	 fHmBv5zjOcBDzbluCjnbcCwoBTt1gcjlSFKGAxbYRWTnUI/MZZpDrJ9gx1pdGjC2Vk
	 gr9hATzyiIehg==
Message-ID: <sashiko-outbox-286765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/6] ASoC: Intel: cht_rt5677: Resolve board GPIOs
 without codec reprobe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261224022004.1746487-7-mauriziocasciano7@gmail.com>
References: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
 <20261224022004.1746487-7-mauriziocasciano7@gmail.com>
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
Date: Thu, 24 Dec 2026 02:34:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: Intel: cht_rt5677: unsynchronized codec driver_gpios
  read in probe
- [Low] ASoC: Intel: cht_rt5677: missing Fixes trailer for commit
  5a0c90cb911c
--

commit 83ea5ffe58c74530d263514d06dd57e2720c14f6
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

> ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe
>
> The codec and machine driver replace each other's ACPI mappings.
> Let the codec own one mapping table on the Yoga Book, including
> the external amplifier. Keep other boards' mappings unchanged.
>
> Use a private software node referencing the codec firmware node
> for the two remaining outputs. Look up the provider first so
> probe defers until its GPIO chip is available. Drop the temporary
> properties after acquiring the descriptors. This avoids changing
> a live secondary node or rebinding a GPIO provider in use.
>
> Sashiko identified lifetime and ordering hazards in the proposed
> platform quirk. OpenAI Codex assisted with the code and tests.
>
> Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google=
.com/
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>

[Severity: Low]
This fixes the conflicting ACPI GPIO mappings introduced when the
machine driver was added.  Should this include:

  Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver=
")

[ ... ]

> diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards=
/cht_rt5677.c
> index 46e1248528777..16f51eff91ff0 100644
> --- a/sound/soc/intel/boards/cht_rt5677.c
> +++ b/sound/soc/intel/boards/cht_rt5677.c

[ ... ]

> +	ctx->gpio_spk_en2 =3D devm_fwnode_gpiod_get(dev, node, "speaker-enable2=
",
> +						  GPIOD_OUT_LOW, "speaker-enable2");
> +	if (!IS_ERR(ctx->gpio_spk_en2))
> +		ctx->gpio_hp_en =3D devm_fwnode_gpiod_get(dev, node, "headphone-enable=
",
> +							GPIOD_OUT_LOW, "headphone-enable");
> +	fwnode_remove_software_node(node);
> +	if (IS_ERR(ctx->gpio_spk_en2))
> +		return PTR_ERR(ctx->gpio_spk_en2);
> +	if (IS_ERR(ctx->gpio_hp_en))
> +		return PTR_ERR(ctx->gpio_hp_en);
> +
> +	/* The codec installed its ACPI mappings before adding the chip. */
> +	ctx->gpio_spk_en1 =3D devm_fwnode_gpiod_get(dev, codec, "speaker-enable=
",
> +						  GPIOD_OUT_LOW, "speaker-enable");
> +	return PTR_ERR_OR_ZERO(ctx->gpio_spk_en1);

[Severity: Medium]
Can this lookup of speaker-enable race with rt5677 unbind clearing
adev->driver_gpios?

cht_rt5677_get_gpios() runs without holding device_lock(codec_dev).
Holding gpio_spk_en2 and gpio_hp_en does not block codec unbind, because
gpiochip_remove() completes even when lines are requested and lets
devres_release_all(codec_dev) clear adev->driver_gpios:

CPU0                              CPU1
cht_rt5677_get_gpios()
  devm_fwnode_gpiod_get(...)
    /* speaker-enable2, hp_en */
                                  device_release_driver(codec_dev)
                                    devres_release_all(codec_dev)
                                      gpiochip_remove()
  devm_fwnode_gpiod_get(...)
    /* speaker-enable */
    acpi_get_driver_gpio_data()
      if (!adev->driver_gpios)
                                      acpi_dev_remove_driver_gpios()
                                        adev->driver_gpios =3D NULL
      gm =3D adev->driver_gpios
      gm->name  <-- data race / NULL deref

acpi_get_driver_gpio_data() reads adev->driver_gpios twice without
READ_ONCE(), so a reload across the store can cause a NULL pointer
dereference, or cause snd_cht_rt5677_probe() to fail permanently with
-ENOENT instead of deferring.

Serializing the lookup under device_lock(codec_dev) while checking that
codec_dev is still bound, or deferring GPIO acquisition to codec_init,
would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224022004.1746=
487-1-mauriziocasciano7@gmail.com?part=3D6
