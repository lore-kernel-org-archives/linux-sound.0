Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395703;
	b=ALYb0rZ6P0hI3BKNa79TH/+pzS+RJg4AMbG0Cqlyhh+bF3Z7gy6g7KfWveq0YFlxHrJo
	 KBCz4lQj8Y76Q+lIGJYuP6scqxcda1+6d3JwFzR4+JfYsNrsZvf9en16vNeOF630uvn/B
	 M1MfjTQQOFkpgXFskmS0c59osbmndLWwwKTzaBBQ/h5Ndp7ZIZ3bChDluAnJtabFCRMmP
	 UeaVGA4hcIAQBXrfJqSN2kSHbwgaXlC8Gvlwj0Be6rhXffWrpZMMmNHSgLtFJXXsLwFVx
	 bz+Lc4OxefBtrre26nvz114xUarRrpygeQHsS9RZI1bt6g90seL6F2kZ6LI9PEdmUWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ySvj1u4lqiE+kq4SKhuqibbcGvUKc86niVv2n+hU4r0=;
	b=H+r8coCsztj3KjL/XK6WE8vZ1zX/TMnzHNLPoDYRia9KBfqw+qYJ5vJ7Uu8Jkf6Q2pX4
	 1bEVeDkRsiu6V+hYAvDLAdWfaBtTLPcqFkugK3Qsoea56v74xSPjX9T5AwJEQzzf726XE
	 eUhG6lFnz6yEq7oRYi1hrK2vGpVrRPabpyAxdcDQ2/2QZhkvyBSwWnSEu8LWty4RmZ3pG
	 OlzINpCZBQ3K1WPFeHoJEqz9a6tOOgbOzWRANRpPX8ory5F9UEaPvfuja6g2gyk5kIG4C
	 li1dCs6p4GN9bIzWufIMrYPiIb49YJ5AzaitMgZz3TOguOEwTYAZundmggsGJilPTSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2YjhQlg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32481606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2YjhQlg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4D131F01562;
	Wed, 16 Dec 2026 04:35:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395702;
	bh=ySvj1u4lqiE+kq4SKhuqibbcGvUKc86niVv2n+hU4r0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S2YjhQlgbRTM30Xc/WCCHR1L9t1ywS4V6luFEHg06H9pr9AIr/m67ncLzzkGPrq3G
	 6qZpiC4HFqoL2I8Q8dlkjjoxKYp/p5YP0JKFIE32sBYrLKZRYVE+lTVf1QJWeJvNla
	 ACf88dAhdvlUYX2GRM0rk4n1FZpXX0ZCBW2J0N9d1UkivK+wjy4m5nWuCn8LAozGvl
	 JLROyyDQfnCGFgVNhiZiDYBrNBUgkiWs7LiyZ58zkw8TnwVkuQeDLwFXP3wsYhuXwu
	 +SUwkg7eg24wry17eYUhMSq8bPe2p767msCJbiMVfTIo1XckkGN8qNpfMacz0c8/o6
	 K+3VebU+D/7EA==
Message-ID: <sashiko-outbox-272080@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/26] ASoC: soc-card: add struct snd_soc_card_alloc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87ecbhzwhw.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87ecbhzwhw.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Wed, 16 Dec 2026 04:35:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] ASoC: soc-card: snd_soc_card_alloc() omits devm_ prefix and
  kernel-doc
- [Low] ASoC: soc-card: commit subject calls snd_soc_card_alloc() a
  struct
- [Low] ASoC: snd_soc_card_alloc() diverges from snd_soc_component_new()
  constructor
--

commit 9cb0f289d93a1f93cf8cecc10353e240ae87685a
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add struct snd_soc_card_alloc()

This commit adds and exports snd_soc_card_alloc() to allocate a
struct snd_soc_card using devm_kzalloc() and initialize its dev pointer.

> ASoC: soc-card: add struct snd_soc_card_alloc()

[Severity: Low]
This commit adds the exported function snd_soc_card_alloc() rather than a
struct.  Should "struct" be dropped from the subject line?

> diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
> index 6cb4317db146f..4f20a0452b4ca 100644
> --- a/include/sound/soc-card.h
> +++ b/include/sound/soc-card.h
> @@ -93,6 +93,7 @@ void snd_soc_card_set_long_name(struct snd_soc_card *ca=
rd, const char *long_name
>  void snd_soc_card_set_components(struct snd_soc_card *card, const char *=
components);
>  void snd_soc_card_set_topology_shortname(struct snd_soc_card *card, cons=
t char *topology_shortname);
> =20
> +struct snd_soc_card *snd_soc_card_alloc(struct device *dev);
>  int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *=
card);

[Severity: Low]
Should snd_soc_card_alloc() carry a devm_ prefix and kernel-doc?

It allocates with devm_kzalloc() and has no matching free helper, while
adjacent device-managed APIs such as devm_snd_soc_register_card() use the
devm_ prefix.  Without the prefix or kernel-doc describing its devres
lifetime, callers could pass the pointer to kfree() and cause a double free.

Renaming it to devm_snd_soc_card_alloc() (or providing a non-devm alloc/free
pair) and adding kernel-doc would make the lifetime contract explicit.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 0d82e176465ac..074ad16f127cd 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1339,6 +1339,20 @@ void snd_soc_card_flush_all_delayed_work(struct sn=
d_soc_card *card)
>  		flush_delayed_work(&rtd->delayed_work);
>  }
> =20
> +struct snd_soc_card *snd_soc_card_alloc(struct device *dev)
> +{
> +	struct snd_soc_card *card;
> +
> +	card =3D devm_kzalloc(dev, sizeof(*card), GFP_KERNEL);
> +	if (!card)
> +		return NULL;
> +
> +	card->dev	=3D dev;
> +
> +	return card;
> +}
> +EXPORT_SYMBOL_GPL(snd_soc_card_alloc);

[Severity: Low]
Should this follow the snd_soc_component_new() constructor pattern instead
of returning a partially initialized card?

snd_soc_card_alloc() leaves card->dapm, the list heads, and the mutexes
uninitialized until snd_soc_register_card() runs, and returns NULL instead
of ERR_PTR(-ENOMEM) on failure.

Commits 0f2bec6921f0 ("ASoC: core: Add component constructor") and
146caaa16f85 ("ASoC: core: Remove unused component-register members")
replaced snd_soc_component_alloc() with snd_soc_component_new() to avoid
that uninitialized window.

Initializing those fields in a constructor such as snd_soc_card_new()
returning ERR_PTR(-ENOMEM) would keep card and component APIs consistent
before machine drivers adopt it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D12
