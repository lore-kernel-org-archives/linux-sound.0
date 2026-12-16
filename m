Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395807;
	b=odKzVUO3CsXWIwE49LTgI1G3UPOZpx8Q8tARPeAl6SvgW85n/l4kuo46rkvL/b70SOBD
	 4yMfpxgTFpzGNc0leiA938DEKE376ZWN3gMenB9I9GKQ0MGaaN7bddVLmzr7mtutCs1RD
	 cIWcSV8hnrqeoOn/eMiFS48FA9os9AgvVrWqWbI0YNIAqXgf+rx61dVJJQmeyk7CahyGx
	 AZJfzv68QwKsdxBWFlMyyoA0st15cXF3FlTK7YAlRNAu7R/FIlwaK6zdFWMpaIQgEyqQz
	 HVmEki8BAzc2h9wuG0lsyXANdg54pSKEFumwp9aMUkiabgUq+x1junDzktLCZsGjK/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395807;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pF5hrs0hk3Oh5N/WVFmDtlD4cHXvCvd1MBjXnr56Tss=;
	b=23xdPR38tn2L+WMTMxm7knj6MihBK+W+d/BicQQwey7X6UovXmmSSGjusV27q4UbVls5
	 XSPAoYrn2rY/K+loLDHfEXiFsbvmGoP2ruLVJ8nv0pd2lWwVHrcYcICJoPr+ROxr/InFA
	 76dR3ysGomf/Yj9kSVJ2g80iQQP6bR4r4oz7k9W/Qeb4vScC1OCFLeLcCHThzXJGiGCoL
	 UdISS8cNI6PaGWHnjuJdSnWxrDOJ1LJYMsViu/KaQLme6+hCkie9zUzHRocojmmGXASVG
	 jD1Z6PZqk6g6lQ2ePF3TN+6l1uQzdHl558AtwnrBxsG0He11MYOHPTvoEAX4MqQ6Seg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9lLj97l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05D7606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9lLj97l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 798BC1F01566;
	Wed, 16 Dec 2026 04:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395807;
	bh=pF5hrs0hk3Oh5N/WVFmDtlD4cHXvCvd1MBjXnr56Tss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a9lLj97lQUHqt9Nh3+871WzuxfJ/2QnAOs91ip9ejdnymUxw+ZXxhGX6YlMbbALYN
	 S+rtip+QrXfP2X933sWx7X9uhBVfHdG1mQvWRZjT0Ip/1QJolartcSA4OIjenw3xYC
	 oKkYjVm6GWSYVAxGwYWtksoxSvtgCmip4l5drwZEoA8f1I4a0PiWD/pgJQhIjNZf+I
	 Pcyqx0QnTXDdIfwmt3PcMYXnb8y6vq4/FA7aPnWPjrsarOD3NMcBlrKPFaTnqh5u4C
	 7PO5rGLmjxLsYlYkAiwBkNkfpJQug+iDIfdJwWqF+Tn85OlgYc7IKHSNXLDT8EwtEi
	 eOxKSvPYOwYIg==
Message-ID: <sashiko-outbox-272085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/26] ASoC: soc-card: add
 devm_snd_soc_card_[un]register()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87bj6lzwhp.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87bj6lzwhp.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Wed, 16 Dec 2026 04:36:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ASoC: soc-card: snd_soc_card_register() drops owner, callbacks,
  widgets
- [Low] ASoC: soc-card: commit message falsely claims unregister
  function added
- [Low] ASoC: soc-card: redundant card name set in
  devm_snd_soc_register_card2()
--

commit 07db404cc4678c82b78cb6ae1c07c12781f0117d
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add devm_snd_soc_card_[un]register()

This commit adds devm_snd_soc_card_register() and
devm_snd_soc_register_card2() for resource-managed card registration using
struct snd_soc_card_driver, and marks the older devm_snd_soc_register_card()
for future removal.

> ASoC: soc-card: add devm_snd_soc_card_[un]register()
[ ... ]
> Component/DAI has driver, but Card doesn't. We uses Card driver
> when register it in new style. Adds new devm_snd_soc_card_[un]register().

[Severity: Low]
The subject and commit message refer to devm_snd_soc_card_[un]register(),
but this patch only adds devm_snd_soc_card_register() and
devm_snd_soc_register_card2().  Since unregistration is handled
automatically via devres, should the "[un]" be dropped from the subject and
body?

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 7160e3b0151a2..8739d026ed67d 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c

[ ... ]

> +int devm_snd_soc_card_register(struct snd_soc_card *card, struct snd_soc=
_card_driver *driver)
> +{
> +	card->devres_dev =3D card->dev;
> +	return snd_soc_card_register(card, driver);
> +}
> +EXPORT_SYMBOL_GPL(devm_snd_soc_card_register);

[Severity: High]
Does snd_soc_card_register() drop driver->owner, the driver callbacks, and
ignore_suspend_widgets for callers of these new devm helpers?

Its compatibility copy block omits driver->owner, ignore_suspend_widgets /
num_ignore_suspend_widgets, and all 12 driver callbacks (probe, late_probe,
fixup_controls, remove, suspend/resume, bias level, and dai_link hooks).
Since core dispatchers still read card->*, those fields are silently ignore=
d.

Leaving card->owner NULL also makes snd_soc_card_bind() -> snd_card_new() ->
snd_card_init() hit WARN_ON(IS_MODULE(CONFIG_SND) && !module) when
CONFIG_SND=3Dm.  card->module then stays NULL, disabling try_module_get()
pinning and reading card->module->name on NULL in /proc/asound/modules.

> +int devm_snd_soc_register_card2(struct device *dev, struct snd_soc_card_=
driver *driver)
> +{
> +	struct snd_soc_card *card;
> +
> +	card =3D snd_soc_card_alloc(dev);
> +	if (!card)
> +		return -ENOMEM;
> +
> +	snd_soc_card_set_name(card, driver->default_name);
> +
> +	return devm_snd_soc_card_register(card, driver);
> +}

[Severity: Low]
Is the snd_soc_card_set_name() call here redundant?  snd_soc_card_alloc()
zeroes card and devm_snd_soc_card_register() -> snd_soc_card_register()
already sets card->name from driver->default_name when card->name is NULL,
matching snd_soc_register_card2().

Also, the "/* RENAME ME */" comment present on the header declaration and on
snd_soc_register_card2() is missing above devm_snd_soc_register_card2().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D14
