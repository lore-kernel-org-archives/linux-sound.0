Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813983;
	b=jOx+R9pI15QfhbQK+udVEPrfVfel4z+nDqxpDXJeZK9RmCsMEuBPZ6zwpAkaw9wYY5i3
	 ByJFKhoqybdHgrPLWRDl8eN6Ser7DXHd0pj6HudWpagLPDvSy4bYD5P1PBecfpEnQoaSs
	 ppH6ac+X9N31fi6I+zFU5u9MpPFRBESRepOvTAWer+XbZJLHSHMIu9uMde52zBqV/8MG6
	 5fBGnIVx88PPz/Gd+iI/Z0/SraQLomj438SxeLKdKmD1OhyDPXmyfHUKVEKe4bOaTr35b
	 6ufwdV8oh+0yQJW/Kpruj9EGaQS+fYpzK4FNl3T/akIa5QG6yczs9Hz9O7eBZrsQnMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b9ZUujv7JlKk4idEKQDMtsn+TEH53B4xRJ+yXIDOwzw=;
	b=UDa9jgJJRFLvEs+U7maV66ZX8V/38ttExYe47XSfLaoSt90gQu3eSIYC06vCay2R4RzB
	 Q+cg9vC3AxAJrY6wBNBkQRCDqXWfBPVXYMXrs6h7axxIkwRc0MmhvOon8lRRxO/jjJAKF
	 c2kUr2S43j4hBFQK/NIFXPGPPXQT1zqFhHS09y7gyH89TpQdty76mHPmgqoZsBGtBXIJP
	 6rXq8Eos+VlLUblX7WMVUZvZ7eHtm++vOUXNhWrJlW8x92uuQLkRjxnD1E8I/sIXkbKq/
	 q4M0v8OdfRMo/E+2CVQgqt3npCRPTgVP4gnUHwiC8EV7wqDfH2LOMZPAfP3dF/GYOSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EL73qmSe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF6A606A32F
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EL73qmSe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB47F1F000D9;
	Mon, 21 Dec 2026 00:46:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813983;
	bh=b9ZUujv7JlKk4idEKQDMtsn+TEH53B4xRJ+yXIDOwzw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EL73qmSeFm/sU96le6yJuSrF51Pbp1iyTjQpLj+49xki4gHyr5TnYGdK16ekOABj9
	 g7ZT+byVDg3/UVEkZbWJLQa25qHgS+R+tvgd+JwrE4U5SDHIwHhZF9vPCTxmmRsI0p
	 1EaB/ZFbyDwvuOWc2v1KgG+Y+sgyUOQPBKq6Ar2ZBjR+a+dUkB4drdtbnJgDY1tzhe
	 isGtKaqUrMLkkoRX8C4lZF/0OQG6McFsawN9UK1R36L/aWn9GZ/gg9TUhyuntz2/wd
	 Xvm+0AJK/wQaEVvLiap2KuYQZ5HRuKT+yKg+FCPTg+5ENcHNHu4r6olgJCxqoMhpbx
	 tr/peIQakc8Zw==
Message-ID: <sashiko-outbox-280777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/26] ASoC: soc-card: add
 snd_soc_card_driver_of_parse_simple_widgets()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87cxqvbhe6.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
 <87cxqvbhe6.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 21 Dec 2026 00:46:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: snd_soc_card_driver_of_parse_simple_widgets() duplicates
  parser body
- [Low] ASoC: snd_soc_card_driver_of_parse_simple_widgets() stores devm
  in driver
--

commit 952c89b5f7441929cc1e7acc7a1167e373748d4b
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_driver_of_parse_simple_widgets()

This commit adds snd_soc_card_driver_of_parse_simple_widgets() to parse
simple DAPM widgets from Device Tree into struct snd_soc_card_driver,
and marks the existing snd_soc_card_of_parse_simple_widgets() for later
removal.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index e3d09c62309d4..0d706bdee47bb 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1549,6 +1549,79 @@ static const struct snd_soc_dapm_widget simple_wid=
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
> +	if (!widgets) {
> +		dev_err(dev, "ASoC: Could not allocate memory for widgets\n");
> +		return -ENOMEM;
> +	}

[ ... ]

> +	card_driver->of_dapm_widgets		=3D widgets;
> +	card_driver->num_of_dapm_widgets	=3D num_widgets;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_simple_widgets);

[Severity: Low]
Should this helper store devm-allocated widget memory in
struct snd_soc_card_driver?

Because widgets is allocated with devm_kzalloc_objs() on dev and written
into card_driver->of_dapm_widgets, callers cannot use a const or shared
static snd_soc_card_driver without risking cross-instance overwrites or
dangling pointers after probe failure or removal.

Because this code already lives in soc-card.c, per-device DT widgets
could stay on struct snd_soc_card like snd_soc_card_of_parse_name() does.
If mutating card_driver with devm memory is intentional, kernel-doc
should document the per-instance allocation and lifetime requirements.

> +
> +/* REMOVE ME */
>  int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, cons=
t char *propname)
>  {
>  	struct device_node *np =3D card->dev->of_node;

[Severity: Low]
Can the widget parsing logic be factored into a shared static helper
instead of duplicating it between these two functions?

snd_soc_card_driver_of_parse_simple_widgets() copies the body of
snd_soc_card_of_parse_simple_widgets(), differing only in dev and where
the parsed widgets and count are stored.  Having a thin wrapper call a
shared static helper avoids fixes drifting between the two copies.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zetzbhgf.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D16
