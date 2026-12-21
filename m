Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814073;
	b=IritE5syY9ODSFhRhuZn3iWjgFaA5D+kUOCSlMnn4kANMFlWAF9BVa/5c79J7Gpj9R9w
	 +n2QyY3VzAXWRdRthiC8LRRh2UZ+0S+2UcZEilJxN58OQUdvZqp9aGZ5uDYqMD546hvHX
	 p7SjI04K2L4FrMzKExS1jrgTuPUAVLmCNIKH01HLki9h972qIahrKJpNwkdLwGCXd5gRg
	 dCvTZOkWL+x6yAx6F3ibh7Va0+s5sbr+4uGK1hwpYDRNuebYQjJtKYA/xDucmUJ+vw1YM
	 Vc9UnDIPYw0C6Q+xmWkbW9i3wHwzFp6bq84+j9kiUAcEbRDWBes7wafrqxlOiabZ7Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ks/YpSP+i7/wc33adC6pM46evvPP1PHOEI1n9TpXOCw=;
	b=mp/JNtDac8yUqX4TPSaikhRks3FHI1dxxf6CLFDqY6GPnT3+VcW6UJ7cPEXT3svp+qLG
	 CyBAzoCgBiS9i65rRWEegFt6aPflUO5sa+idjEaYzEdFm4ozmPgfCtRfMPWFNADrHGJ0c
	 vxJIIHKg69cclWArXEyIZMLmWwTmMPKLedacJMFBRtGaV8ag90GELhl86ZtotvPCOvMhx
	 rP9evtz7hgFf+99THMahHq/6iyNct9Vb2PL/82gtEBahNbh0i6QycmrWSJzvE8l4kATo6
	 yidGICpjUkqlFWM+rPGLPEwWDJQhAZqGTVNTWUvH/JFdBtVyq1bCcYir2c7/zmh9VKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDZmoMWG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9DC606A333
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDZmoMWG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1C71F000DA;
	Mon, 21 Dec 2026 00:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814073;
	bh=ks/YpSP+i7/wc33adC6pM46evvPP1PHOEI1n9TpXOCw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fDZmoMWGtJUw+plaSoGwYBPn9lpcGaZKr6Q9WlBXuJcAoyl1TApTpx9/mfUM6kE5N
	 7crjYHrYpKDg4ukVt9bO9jheh198+VxAFKB0Z9SF/rAn9FU/05wWYmu9KGcC6UqYZl
	 OC5Ctxw8+RbEKAqpchLisBaAcbBQ9ijZN6T/dgueYEHbHpmkBiZlXOSXeqAdPYj/Fp
	 5JdYn42KpDySH1WbMRPvBO4Ixwu4ELDLFAyX1WVUGXhuJFZzJ/YTFIpJxmBQ7QCa+E
	 40Mdtc0YoWJNybB7pjvPXuiuaK4mJkW5KsgiJQ1w6rgGI2Jw5mg8QYsT/CSXsmDSQw
	 0SfmEx3YLHaEg==
Message-ID: <sashiko-outbox-280783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/26] ASoC: soc-card: add
 snd_soc_card_[un]register()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87h5g7bhei.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
 <87h5g7bhei.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 21 Dec 2026 00:47:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: snd_soc_card_register() omits card name and dev NULL
  checks
- [Low] ASoC: snd_soc_register_card2() lacks unregister handle and
  kernel-doc
--

commit 2b4e20e816b8fecb83f078bfcc9d17be4407f123
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_[un]register()

This commit adds snd_soc_card_register(), snd_soc_register_card2(), and
snd_soc_card_unregister() to register and unregister cards using
struct snd_soc_card_driver.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 84c374831c81a..94f78a6c8bc31 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c

[ ... ]

> @@ -1409,13 +1410,88 @@ int snd_soc_register_card(struct snd_soc_card *ca=
rd)
>  }
>  EXPORT_SYMBOL_GPL(snd_soc_register_card);
> =20
> +int snd_soc_card_register(struct snd_soc_card *card, struct snd_soc_card=
_driver *driver)
> +{
> +	if (!card->name)
> +		snd_soc_card_set_name(card, driver->default_name);
> +	if (!card->long_name)
> +		snd_soc_card_set_long_name(card, driver->default_long_name);
> +	if (!card->components)
> +		snd_soc_card_set_components(card, driver->default_components);
> +
> +	card->driver	=3D driver;

[ ... ]

> +	guard(mutex)(&client_mutex);
> +
> +	return snd_soc_card_bind_call(card);
> +}
> +EXPORT_SYMBOL_GPL(snd_soc_card_register);

[Severity: Medium]
Should snd_soc_card_register() check card->name and card->dev for NULL
before calling snd_soc_card_bind_call()?

Legacy snd_soc_register_card() returns -EINVAL when either is NULL, and
this patch updates the comment in snd_soc_card_of_parse_name() to say a
missing DT name property is checked later in snd_soc_card_register().

If a DT machine driver has no card name property and leaves
driver->default_name NULL, snd_soc_card_bind() ->
snd_soc_card_debugfs_init() passes NULL to debugfs_create_dir(), causing
a NULL pointer dereference in strlen().

> +
> +/* RENAME ME */
> +int snd_soc_register_card2(struct device *dev, struct snd_soc_card_drive=
r *driver)
> +{
> +	struct snd_soc_card *card;
> +
> +	card =3D snd_soc_card_alloc(dev);
> +	if (!card)
> +		return -ENOMEM;
> +
> +	return snd_soc_card_register(card, driver);
> +}
> +EXPORT_SYMBOL_GPL(snd_soc_register_card2);
> +
>  /**
> - * snd_soc_unregister_card - Unregister a card with the ASoC core
> + * snd_soc_card_unregister - Unregister a card with the ASoC core
>   *
>   * @card: Card to unregister
>   *
>   */
> -void snd_soc_unregister_card(struct snd_soc_card *card)
> +void snd_soc_card_unregister(struct snd_soc_card *card)

[Severity: Low]
How is a caller of snd_soc_register_card2() expected to unregister the
card?

snd_soc_register_card2() allocates card and card->dapm via devm in
snd_soc_card_alloc(dev) (which also calls dev_set_drvdata(dev, card)),
registers it with non-devm snd_soc_card_register(), and discards the
struct snd_soc_card pointer.

Because snd_soc_card_unregister() takes a struct snd_soc_card * rather
than struct device *, callers must rely on the undocumented
dev_set_drvdata() side effect to unregister the card before devres frees
it, or risk a use-after-free on device detach.

Neither snd_soc_card_register() nor snd_soc_register_card2() has
kernel-doc for the snd_soc_card_alloc() prerequisite, drvdata overwrite,
or unregistration and locking rules.

Commit "ASoC: soc-card: add devm_snd_soc_card_register()" adds devm
helpers later in this series, but leaves the non-devm API asymmetry and
missing documentation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zetzbhgf.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D13
