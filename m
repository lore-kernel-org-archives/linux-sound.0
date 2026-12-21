Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813935;
	b=YYYSl8xqbYkHEL8+55VsEYfnvmBWZ9FRkq6broCcpeW6JkyhQqvITUpILUA4Pk2dskTO
	 3VyZHMEi+HkldzRnVt3sW8qB0c0QPWhW4inESMyqM3nvKOId9gTQc9LVymIsoyKBMhQm4
	 ancgG00gT0Yev0X6zBYN+Lwwq14uVLwnzd7xeW0N+QCtY4jU8lm8g/uWe6NaRAszOumSX
	 pZVfKPgvyyOD4wryxBqDrK6baEkVqOlx2TSYaLh2zb6AF737UrZkYS+6b7lTwh+c+D3pR
	 a3dwnMWCo2G3kvbmDcXD/6b6OpC/YdO0/vkAAK1DZa6ZrOHdMok1dQ/E4bk6+6oMT5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y4KilbheNeDAx9r5FlLiCM34G163wpPnjEgpq/jEeMQ=;
	b=fCly4CCkUULdnCo2KCRB3MC9THihQXULIL4gM5FUzCQqIcXXiqvn9k9osvcdLdxyXuJm
	 pvQOfqq0iPoTNVfBG0U5uYaoSYFkTVutud2a4kDfRWH+30jdgf/2cvzBvbNo6U3Qu+mBa
	 EYF8lrdAl1oxLnGDv5LaczfWNjylF6eUTEei2MqK9r72qdNTUwOp5II7v9OmYV9aL559d
	 phoOSI2FDKu0gl+K7SNxxUtWxBN/2bFW4mjhvOQQB+QvrsWifJFjFqH69Z8B+ROI15Kv5
	 lr+HTlzPgbnDZfZhOOG3cauJSav2K88KXC2mVslBPgwZM9TVJgCu/hEjDVAFMhDo49Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tyf43GO4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51881606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tyf43GO4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C1C91F000D9;
	Mon, 21 Dec 2026 00:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813935;
	bh=Y4KilbheNeDAx9r5FlLiCM34G163wpPnjEgpq/jEeMQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tyf43GO4zPCWUtThJoOjUJPMfZp+QaCWaIApgVSfmsrFUnOE6EYajn5NIGoRt8CIx
	 9yp1oY5GTPCF/eqLLnRKPO8PgYeDF1a/pNr9lyxZkZNy/D+AZYW7oaUuONp7NhVl8D
	 NpcLrzEobGGy2cffHsYYbePAvy3GsNkYMs7NH3k23zcWFhglgU9KR6Y1FbFWtTjXSI
	 0H+5GH7t9eeBieNBcZJuCSq57ojGxkPIrSuhCUyny3mFKWid1PuNErITZdcZc4zrWv
	 DATGnqytf0f+4srs6E2JC0IOLiRu6+JNHVb7RxeTAnsA2JYL14gi8OesftF2Dd5PKe
	 EWVWBpb82Jm1g==
Message-ID: <sashiko-outbox-280772@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 17/26] ASoC: soc-card: add
 snd_soc_card_driver_of_parse_pin_switches()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87bj6fbhe3.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
 <87bj6fbhe3.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 21 Dec 2026 00:45:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: soc-card: snd_soc_card_driver_of_parse_pin_switches()
  duplicates logic
- [Low] ASoC: soc-card: temporary strings array retained in devres after
  parse
--

commit 41c61a87fa28f5a58bedc35664d5cc4f39644580
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_driver_of_parse_pin_switches()

This commit adds snd_soc_card_driver_of_parse_pin_switches() to parse pin
switches from device tree into struct snd_soc_card_driver, alongside the
existing snd_soc_card_of_parse_pin_switches() helper.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 0d706bdee47bb..f6e09c29b121a 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1730,6 +1730,56 @@ int snd_soc_card_of_parse_name(struct snd_soc_card=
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
> +
> +	if (!of_property_present(dev->of_node, propname))
> +		return 0;
> +
> +	strings =3D devm_kzalloc_objs(dev, *strings, nb_controls_max);
> +	if (!strings)
> +		return -ENOMEM;
> +
> +	ret =3D of_property_read_string_array(dev->of_node, propname,
> +					    strings, nb_controls_max);
> +	if (ret < 0)
> +		return ret;
> +
> +	nb_controls =3D (unsigned int)ret;
> +
> +	controls =3D devm_kzalloc_objs(dev, *controls, nb_controls);
> +	if (!controls)
> +		return -ENOMEM;
> +
> +	for (i =3D 0; i < nb_controls; i++) {
> +		control_name =3D devm_kasprintf(dev, GFP_KERNEL,
> +					      "%s Switch", strings[i]);
> +		if (!control_name)
> +			return -ENOMEM;
> +
> +		controls[i].iface =3D SNDRV_CTL_ELEM_IFACE_MIXER;
> +		controls[i].name =3D control_name;
> +		controls[i].info =3D snd_soc_dapm_info_pin_switch;
> +		controls[i].get =3D snd_soc_dapm_get_pin_switch;
> +		controls[i].put =3D snd_soc_dapm_put_pin_switch;
> +		controls[i].private_value =3D (unsigned long)strings[i];
> +	}

[Severity: Low]
Does strings need to be allocated with devm_kzalloc_objs()?  The pointers
in strings[i] come from the device-tree property and are copied by value
into controls[i].private_value, so the strings array itself is never used
after this loop returns yet remains pinned in devres until device detach.

A small stack array or a temporary allocation freed before returning
would avoid retaining it.

> +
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
Could the shared parsing and kcontrol setup be factored into a static
helper instead of duplicating snd_soc_card_of_parse_pin_switches()?  The
two functions differ only in taking dev directly instead of card->dev and
storing the result in card_driver instead of card.

While the legacy function is marked for removal, it still has in-tree
callers and keeping two copies risks bug-fix divergence until they are
migrated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zetzbhgf.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D17
