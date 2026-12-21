Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814020;
	b=2Mb5bZAPERTgQf6vERmdYEB3INbhacqr7Zv/x1ah7qWfOhNYUYrK9LC/hPXnYGHEgcfJ
	 GRnxg/026+lB+Ga8Razbw0i69E8OQYV8eAQJv8aOeCnbL/SW6IEmsAX913schn61MhOsQ
	 TLjoJTHObA+jLNMWsarDcMpc6+ijzJBqKQMkan6Z0XwSFmN7IeNN4PH+68qjWslFWA4De
	 X8W2hMZ/DyQkf1D+1bjkfh/Vis8BpJdw5QdPuhDb90EhZFAHBIIkpBktFMgKuY/nImByE
	 BvkeoiDxOUxUZ0Q/Dx8J7W0IFEUGUdmn9MIXGjLRr827thFocSdNb4OL8RXCyzk7QrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v2cEWvyofisjyPFxlSVCJLhcLGQZd8QxtIMpTlrIViE=;
	b=NyYEh4swKUtGOdj8oVbZ7wTqfpLpn4CllBMPUXJ3DaUBakrsjxNkZr9XNOCeGCp6QV7G
	 3LYu9VfUGVNdqYVH4Ogq+yHepgsj52IS7tnMD1j0ESKtYwh9wV6mlYRita1KNH863Y42y
	 zgt6GVM3gEeyf9qIJtKB79vt1ynzl+bjw28eOWQOHxrfU4FtmPgxGnxy9rNP5ByEjIqU3
	 hZxcY3MB9fbsJuHsk5wF80ZgmAZQorJA4FCE62EXy4DnxKkLn08UbFRfmuFNl+4s9gdKF
	 S6IjkEXRELcYiSR1RUdEoGyidTai7V4KLUNoIvTaBhPLlfowGXmGTXMltdjUL+greyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T95GcpJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953E5606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T95GcpJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF5F61F000D9;
	Mon, 21 Dec 2026 00:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814020;
	bh=v2cEWvyofisjyPFxlSVCJLhcLGQZd8QxtIMpTlrIViE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T95GcpJL+URWjF+d+vi026UHw97SK5OUlgZ/LLIwhcucGHx9lYI3eAHLlHPEbCvAn
	 ZtIDYt0ZhrqJwPDpDzKqvRooERATdNcFZmwaYgSPMY547ZOLXnntUgc8V7zizLNVf7
	 Wztso7sRL/jYFL13aFyAcPQTUvl8bVbRkE5Fc7STlaVHVvhK4szxo9cU+qQM/qAy58
	 cBm0iVpVtI2IzFD73nDdJXBTnWTzkDY05xL18KFshMWaSSEIExWh0vHy5Ap35tamoR
	 CVZkCOm88kegbV1bPIgXMD8q/8dIoCttq6Mfh1PdnvqV7hWN5eCoHybOgZlKUQDvH2
	 BjJ0XHDT52zqw==
Message-ID: <sashiko-outbox-280779@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/26] ASoC: soc-card: add
 devm_snd_soc_card_register()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87fqvrbhee.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
 <87fqvrbhee.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 21 Dec 2026 00:46:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: soc-card: missing card->name/dev check in
  snd_soc_card_register()
- [Low] ASoC: soc-card: commit message falsely claims unregister
  function is added
--

commit be5b151ebd35eda2f3d7066618eae224e987c326
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add devm_snd_soc_card_register()

This commit adds devm_snd_soc_card_register() and
devm_snd_soc_register_card2() for resource-managed registration of ASoC
cards using struct snd_soc_card_driver.

> Component/DAI has driver, but Card doesn't. We uses Card driver
> when register it in new style. Adds new devm_snd_soc_card_[un]register().

[Severity: Low]
The commit message mentions devm_snd_soc_card_[un]register(), but this
patch only adds devm_snd_soc_card_register() and
devm_snd_soc_register_card2() without an unregister variant.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 94f78a6c8bc31..cd4c640f82476 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c

[ ... ]

> @@ -1516,6 +1517,25 @@ int devm_snd_soc_register_card(struct device *dev,=
 struct snd_soc_card *card)
>  }
>  EXPORT_SYMBOL_GPL(devm_snd_soc_register_card);
> =20
> +int devm_snd_soc_card_register(struct snd_soc_card *card, struct snd_soc=
_card_driver *driver)
> +{
> +	card->devres_dev =3D card->dev;
> +	return snd_soc_card_register(card, driver);
> +}
> +EXPORT_SYMBOL_GPL(devm_snd_soc_card_register);
> +
> +int devm_snd_soc_register_card2(struct device *dev, struct snd_soc_card_=
driver *driver)
> +{
> +	struct snd_soc_card *card;
> +
> +	card =3D snd_soc_card_alloc(dev);
> +	if (!card)
> +		return -ENOMEM;
> +
> +	return devm_snd_soc_card_register(card, driver);
> +}
> +EXPORT_SYMBOL_GPL(devm_snd_soc_register_card2);

[Severity: Medium]
Can registering a card through devm_snd_soc_card_register() or
devm_snd_soc_register_card2() trigger a NULL pointer dereference when
card->name is unset?

Unlike snd_soc_register_card(), snd_soc_card_register() does not validate
card->name or card->dev after applying driver->default_name.  Calling
devm_snd_soc_register_card2() with a NULL driver->default_name leaves
card->name NULL when entering snd_soc_card_bind().

There, snd_soc_card_debugfs_init() passes NULL card->name to
debugfs_create_dir(), crashing in strlen() (and with CONFIG_DEBUG_FS
disabled, __soc_card_setup_name() hits the same NULL dereference when
driver->driver_name is also NULL).

Similarly, if card->dev is NULL in devm_snd_soc_card_register(),
card->devres_dev is silently left NULL before snd_soc_card_bind()
dereferences card->dev.  Returning -EINVAL when !card->name || !card->dev
in snd_soc_card_register() would match snd_soc_register_card().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zetzbhgf.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D14
