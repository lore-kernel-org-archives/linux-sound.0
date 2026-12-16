Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395840;
	b=hQFZkqYPj1dUS9IKMXL/3aNGKxCwqrHWnlpMu6BfS7+h0WX5Ubp0OQeuL7mmsHqwP+Wn
	 O9Ka4CTXIbMNWBmqXH+mkVFGShVtIKPk9z+GpOVAGckUkKaFr9PLgBoqqYMVYIDZ3PU0w
	 vZIPlvfpZmH7z89DVp4YXHUBqJ8F2gY/8alnLTT8BiEGmOcl2TaVF4JQikiwhCHkhEE/e
	 tGTwAQ+h1jXf40V22hQBeTMRTXoO0vecz6fO2HQpJ/VJhq4oAa90xoV5pteSvhq7Zkp92
	 mGLgmZsM7zJ8Y/MIP0JiCQ0zvqH7oAqxrHH+0uclvHrRUyNwjjB2BY99zdPGwCKXfdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395840;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yD9sBwOteeqpGidMr4x1S63uAlO86mLTy5kcscuw5fU=;
	b=Ycf02Q6NGyaRsm+G2b+wtxQ+SduMZRapjeEw3BDVSC9ZBYsW1HGVZK4cRGX/8bztvgp5
	 NZKCTO8QumQ73Rt4OXkf/TCUe6kDv3hlqoF6Qg7fL4fzlJ7f014aK+YbyxsvrBDTGzRQq
	 srlQzbP2Kx/oI4OQpEUTP5aWHzIBugDvZ/ihrzMgY4HYXCrHrk3lyTdQloB9XCYvuBqT1
	 rOo9N/Dod3bGWvUo3a8mcnXrO990E3Q1j6SUzzksEdPWkcm7BmJpV2Nk4FhZ8bFdxT+yZ
	 M1/5DoSXTInBebeiIo/BGGNMWfOr16w7aKnbhSz/u6VnR/ZZyDMBc7oywHbsSoRFw1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iK0+IMhe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A985606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iK0+IMhe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E87D01F0156D;
	Wed, 16 Dec 2026 04:37:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395840;
	bh=yD9sBwOteeqpGidMr4x1S63uAlO86mLTy5kcscuw5fU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iK0+IMhevHUEfeoSSbw7YrDSwHvCrfpGWhYqUqkLkAU3nhizRHFpRCgMDBPEREtp2
	 yooYz6p1u0+NPXaz5O+2Hu9iOT1Drb7OEDzhVITvt5rEohgvTa7eWhNuVxSX782sGd
	 ooe3SK43GTvbzGQ+rSd7w320lJMsvdb2dCjqhJ4hFIfHapofyMtO8Dyb1xLmq8l91x
	 D3PFX/h44HsABtTOvY2a9yRgNUOQkrGUhjMz9EhCZqEJTk1yg81S6V+yQ9xvFBSBfO
	 s0kUAkkbq901BwSJmFYkjzSnIutT/axyosSYhd2x8uqm3WsKTWEETOH28DjuIU80E5
	 bfxY9AEioAjzA==
Message-ID: <sashiko-outbox-272089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/26] ASoC: soc-card: add snd_soc_card_[un]register()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87cxr1zwhs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87cxr1zwhs.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Wed, 16 Dec 2026 04:37:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: soc-card: snd_soc_card_register() omits copying 15
  driver fields
--

commit 885d54c3d59ba8457742e4bf5c7957afc651ed2b
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_[un]register()

This commit adds snd_soc_card_register(), snd_soc_register_card2(), and
snd_soc_card_unregister() to register and unregister ASoC cards using
struct snd_soc_card_driver, bridging to snd_soc_register_card() while
drivers are transitioned.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 074ad16f127cd..7160e3b0151a2 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c

[ ... ]

> @@ -1390,13 +1391,69 @@ int snd_soc_register_card(struct snd_soc_card *ca=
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
> +
> +	/*
> +	 * REMOVE ME
> +	 *
> +	 * To keep compatible, use driver settings as-is for now.
> +	 */
> +	card->driver_name			=3D driver->driver_name;
> +
> +	card->dai_link				=3D driver->dai_link;
> +	card->num_links				=3D driver->num_links;
> +	card->codec_conf			=3D driver->codec_conf;
> +	card->num_configs			=3D driver->num_configs;
> +	card->aux_dev				=3D driver->aux_dev;
> +	card->num_aux_devs			=3D driver->num_aux_devs;
> +	card->controls				=3D driver->controls;
> +	card->num_controls			=3D driver->num_controls;
> +	card->dapm_widgets			=3D driver->dapm_widgets;
> +	card->num_dapm_widgets			=3D driver->num_dapm_widgets;
> +	card->dapm_routes			=3D driver->dapm_routes;
> +	card->num_dapm_routes			=3D driver->num_dapm_routes;
> +	card->of_dapm_widgets			=3D driver->of_dapm_widgets;
> +	card->num_of_dapm_widgets		=3D driver->num_of_dapm_widgets;
> +	card->of_dapm_routes			=3D driver->of_dapm_routes;
> +	card->num_of_dapm_routes		=3D driver->num_of_dapm_routes;
> +	card->of_ignore_suspend_widgets		=3D driver->of_ignore_suspend_widgets;
> +	card->num_of_ignore_suspend_widgets	=3D driver->num_of_ignore_suspend_w=
idgets;
> +	card->fully_routed			=3D driver->fully_routed;
> +	card->component_chaining		=3D driver->component_chaining;
> +
> +	return snd_soc_register_card(card);
> +}

[Severity: Medium]
Should snd_soc_card_register() also copy owner, the 12 card callbacks, and
ignore_suspend_widgets / num_ignore_suspend_widgets from driver to card?

Without card->owner, snd_soc_card_bind() passes NULL to snd_card_new(),
firing WARN_ON(IS_MODULE(CONFIG_SND) && !module) in snd_card_init() and
leaving card->snd_card->module NULL so ALSA opens bypass module
refcounting.

The callback wrappers in soc-card.c (such as snd_soc_card_probe()) still
dispatch through card rather than card->driver, so probe, late_probe,
fixup_controls, remove, PM, bias-level, and DAI-link callbacks set on
driver are silently skipped.

Similarly, snd_soc_dapm_ignore_suspend_widgets() reads
card->ignore_suspend_widgets and card->num_ignore_suspend_widgets, so
built-in ignore-suspend widgets set on driver are silently ignored.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D13
