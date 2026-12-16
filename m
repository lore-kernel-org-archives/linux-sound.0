Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395702;
	b=BjdDQAlFv5XJZkNy4YLVS1ZfNr5vyUe36N8EATmjPBrihvi/7pKo4hL9tV7oz2t1Hj3B
	 YP75IyOAA+nqdeUIi2x+ektxmTjYv/KbUSe5BZxbnPnPSh17827i04/1pjldgl23dFJBQ
	 gdYIywK8g6W8fD0wbR9VlRE6TBng6voUudVEgiOfWzx5a0NLM38uf7yJaJ71LTt2ZCe7U
	 ox3x6MytTZGg87YyuwiQrp22B5muO9c1et5pYw9El4LpTvtAI8BuPoj1C6i+5nM8f4T53
	 mCaNuRgqNb447WshIRtvv7O5aNXrfQsqt0aFRYLgVZNHLxXNy7Iw5Kahc8YPdwByIIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395702;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ODAcUBxKzlUIMxS/vlns/1LIvWfaBFZx8aa4r1Kclp8=;
	b=k0uNlf1Im98KkwJA22n1EXBFoRaDzSZvchvnDxmTKHNWpY+Ol1h3Di7St3Gj43A3MQPT
	 0E8FrE6UCui2IPBXZmYlzZAydVS8bKYqyt+Ze2PN/1pdv4yppsvlInRgSnBowzP0ZNBlm
	 hb8779CYMST8qfO3///es0tIIJdPSUgZ3Fh7pAaQm7VJnHS9R81lOxrBvFsA5tzweCGwP
	 OSKgluF24mJ/L4LSqR30muf7liGS1Yg2U4rkC+CA/DW4XZs4dsY3z5vXqgBslpycQ47wU
	 Ey8i4t+PsMRRY26ORLq1bP/9PDddWH+FrTOgfUcqdaxmNrGB/D6g5eaF/mY4sLX19AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2ETvGiN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CBD606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2ETvGiN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BF0F1F01562;
	Wed, 16 Dec 2026 04:35:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395702;
	bh=ODAcUBxKzlUIMxS/vlns/1LIvWfaBFZx8aa4r1Kclp8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O2ETvGiNum4FFIHX/vQKSUfptmVCalNOzigWR4GTMECy3XNYmu2nOE8fdngcI3ZTi
	 m2PAfodGcWUh457Egxz/g68dirRfcRMataMgxs0YnXFY84eZtkMWxc210dnSr4doQy
	 A6BdGqK/ddioA5KrYU1x7gI+Q2iyumpSDESA3jQZUkBoyhsv+FrRoEuylaEXqeI5Tp
	 WmhGfGA/eQESfGa//wTpvm8Ppb+RkUa9ngjls1o/NXqX3JNKCbb835rEfF1LJsNBgC
	 okffOBPuPpNRGhmUnts8SX7gfZ5iu/iEomH5jj4GhKxIycWoF7cyTM7Qp4o5K7MDms
	 GPnTrQ3Fz4Jcw==
Message-ID: <sashiko-outbox-272079@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/26] ASoC: soc-card: add
 snd_soc_card_driver_of_parse_pin_switches()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <877bh9zwg9.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <877bh9zwg9.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Wed, 16 Dec 2026 04:35:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-card: snd_soc_card_driver_of_parse_pin_switches()
  duplicates logic
--

commit c6fecbd37e27efd40ce71a256f65d9a6abe4edd2
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_driver_of_parse_pin_switches()

This commit adds snd_soc_card_driver_of_parse_pin_switches() to populate
controls on struct snd_soc_card_driver instead of struct snd_soc_card,
leaving the existing snd_soc_card_of_parse_pin_switches() helper in place
for now.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 8ebc68304b654..ee3d3464beafc 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1694,6 +1694,56 @@ int snd_soc_card_of_parse_name(struct snd_soc_card=
 *card, const char *propname)
>  }
>  EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_name);
> =20
> +int snd_soc_card_driver_of_parse_pin_switches(struct device *dev,
> +					      struct snd_soc_card_driver *card_driver,
> +					      const char *propname)
> +{
> +	const unsigned int nb_controls_max =3D 16;
> +	const char **strings, *control_name;
> +	struct snd_kcontrol_new *controls;
> +	unsigned int i, nb_controls;
> +	int ret;

[ ... ]

> +	card_driver->controls		=3D controls;
> +	card_driver->num_controls	=3D nb_controls;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_pin_switches);
> +
> +/* REMOVE ME */
>  int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const =
char *prop)
>  {
>  	const unsigned int nb_controls_max =3D 16;

[Severity: Low]
Could snd_soc_card_driver_of_parse_pin_switches() and
snd_soc_card_of_parse_pin_switches() share a static helper instead of
duplicating the OF parsing and kcontrol setup?

Although snd_soc_card_of_parse_pin_switches() is marked for removal, it
remains exported with in-tree callers (sound/soc/qcom/common.c and
include/sound/simple_card_utils.h) through the end of this series, so
keeping two verbatim copies risks fixes diverging between them.

Extracting a static helper taking dev, propname, and output pointers for
controls and num_controls would let both exported functions share one
implementation while keeping the legacy wrapper trivial to delete later.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D17
