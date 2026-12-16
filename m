Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395765;
	b=rIR6mhQzYN4tPoh0F4jw4WFAnyuc9UIEfZMfGWzezaI4ulQyNd55LTzSOD7IImMK2Pxa
	 uiXAhEhkI2SpLVrO5JdyQ+FGQxKpA1d88ROOjT5bpGrxQFIJ21WQuzwDR7mqJ/ni9XfRy
	 0qYOaBtBR1C7+rRHBWd+e46sOHJgnCxz+GxebGwAQ1LEJH2uaf1GgN2oUhxNL5ED2DjhV
	 uiehVbS727l32GjNi5DIZfuGrz1YPAf69MGgKKtssLSH4hfPhcORdNDCO/tj1NSqEpyzO
	 NIi2K/zLH2sl1rPCcvC+TaNkYnbQybInM90N3Ej05xiMXAgjUskY+wx7gPjivXbxoOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f/TvHbsQe4SClFtQSTeDyhatJjQoItRj0Th9KxIF5lw=;
	b=DKu0YGx9KEVM71g57qTk4+MRFuyqX0PehFOO6iEt4gjMjFNo2IWay45XpkA5s81wW3Yp
	 8GLamOKyLOX39umAD/rrjuFjpvZ1y48uEzT/xwQqkTicM2UGyeCk4pB+Bn2zHMG4WBz6Z
	 nXvA7O/dAY5vJx32GwrMrAbCKENJBK+6Wv0Gv3+PClO36Wxh22W5Hh6FrOnCr4lOVRYKD
	 msZgFgphdnaYK0zoR1tA3EhF5DB8g2bnODqP9EO8JIjyPmIRRjNXlRYqtvWzqNhy7RVx3
	 0rsvpz6gHbtFCm/F0kvcCQ1RCfnwBf704eEDpu17MTNhgP2SqJ2xzs/1OLHp0PfkVNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0Y69Nv+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D0F606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0Y69Nv+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F7C31F00936;
	Wed, 16 Dec 2026 04:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395765;
	bh=f/TvHbsQe4SClFtQSTeDyhatJjQoItRj0Th9KxIF5lw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U0Y69Nv+vf04bdTENiAeD7s6owdpo54P0UCG4wFXnwvBB9DoeiI01S1mOnhGFva4C
	 JezXcFdcIzLhRmvFkWbY07uv/6/wIinlaK54jMUYFzx09Ihs8sH+fr/5M9ZbgkUmuA
	 KA1VdQoTnnCFH/qPez6NF5t1/ankm68ysmmE3HmIXL5Y/I77Xrs6Nr4T+kcKOCOfC5
	 16WDCmlQY0lUriWHcvras+6DWP/5GAwGi0YyLjjz5VjHNUWiC7+ic69s7dbgCUBg6z
	 j484YvAxN/DvQFcCajYiwPeMeOCU9EomEPXecAYsPEZeIt7PtPstUXVQYuDCHg/RYu
	 scCVXknPxr9SQ==
Message-ID: <sashiko-outbox-272084@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/26] ASoC: soc-card: add
 snd_soc_card_driver_of_parse_simple_widgets()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <878q1pzwgj.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <878q1pzwgj.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Wed, 16 Dec 2026 04:36:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: snd_soc_card_driver_of_parse_simple_widgets() stores devm
  in driver
- [Low] ASoC: snd_soc_card_driver_of_parse_simple_widgets() duplicates
  parser body
--

commit e8e8ff16938cfa9192c4114d657f1f980d9a1cbf
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_driver_of_parse_simple_widgets()

This commit adds snd_soc_card_driver_of_parse_simple_widgets() to parse
simple DAPM widgets from Device Tree into struct snd_soc_card_driver as
part of encapsulating struct snd_soc_card.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 452813b388e02..8ebc68304b654 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1513,6 +1513,79 @@ static const struct snd_soc_dapm_widget simple_wid=
gets[] =3D {
>  	SND_SOC_DAPM_SPK("Speaker", NULL),
>  };
> =20
> +int snd_soc_card_driver_of_parse_simple_widgets(struct device *dev,
> +						struct snd_soc_card_driver *card_driver,
> +						const char *propname)
> +{

[ ... ]

> +	widgets =3D devm_kzalloc_objs(dev, *widgets, num_widgets);

[ ... ]

> +	card_driver->of_dapm_widgets		=3D widgets;
> +	card_driver->num_of_dapm_widgets	=3D num_widgets;
> +
> +	return 0;
> +}

[Severity: Low]
Should per-device devm-allocated widgets be stored in
struct snd_soc_card_driver rather than struct snd_soc_card?

Mutating card_driver with dev-scoped allocations prevents static or const
card_driver descriptors (unlike const struct snd_soc_component_driver in
devm_snd_soc_register_component()) and risks dangling pointers if a caller
shares a static card_driver across probes.

Because snd_soc_card_of_parse_simple_widgets() already lives in soc-card.c,
DT-parsed widgets can stay on struct snd_soc_card even after encapsulation,
as snd_soc_card_of_parse_name() does for card->name.

If card_driver is intentionally mutable per device here, this exported
helper needs kernel-doc stating that callers must allocate card_driver per
device and keep its lifetime within dev's devres scope.

> +EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_simple_widgets);
> +
> +/* REMOVE ME */
>  int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, cons=
t char *propname)
>  {
>  	struct device_node *np =3D card->dev->of_node;

[Severity: Low]
Can the widget parsing logic be shared in a static helper instead of
duplicating the entire body of snd_soc_card_of_parse_simple_widgets()?

The two functions differ only in dev versus card->dev and where the parsed
widgets and count are stored.  While both stay exported during migration,
two copies risk fixes drifting between them; a static helper leaves the old
function as a trivial wrapper to remove later.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D16
