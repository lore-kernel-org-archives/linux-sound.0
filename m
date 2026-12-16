Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395577;
	b=bnEXgPGW72c4Zd/bxMYhPYYoYfqWyxIFpyr0eFu24CplkS+YIjNkG3r0Jw7dNqyKoAIz
	 PBT1zrF7UjNfGHgxyEZQhcLECUCGiEzSg5cFvps1mZ5bXUXTlApcEm86M1kyNBsXa53v0
	 9+Ydl4ztrB8wxPHhAQsq1G775eUIeoi27Au8ub8hnwyXwMdkdbr1WQ+8n/7mP3VUsNTUj
	 D5OyhZf9nrYOFX8+Jzp5E1WQ46RtKDLPP4/uV3uoQy45YXjsuFpPhPhCPWgskIywYKrIJ
	 ykPm3FKAXCbc4TpfhwVlcwZG0Ib+4PpRLBOB5F7xjEqkMXtIapZweAytTg8K9HVHI9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395577;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j9UKasXQq+Wy5wpFaYZKIkbDiJac8Y+iBsqHQ0GJP5A=;
	b=CAHTGP88tVdsUJNzZkPs5tUFY2/E693xufK1P89PsmH/4vFqTWmrq8T6Ek7EJQse+4MM
	 eupGXKtsIUQfS1LTdv2iwJyge4Fa1WjQtPPOKrfnlhvFkGVqb9YEH8z5e5YsEpN17gU8u
	 i8l6I/g+GMznR3Zcd0BTUjZhgUO7WJsjn5bV4ipOzSnoKmZN2XpId2EsiuVUrZ8Y5nVBK
	 QxM9ilfbqcW7AjfaNic3COe+Nn46gHgvdFYomUpt7uMJqbcylqagsr1HQCVtdWj3eotsC
	 PfDFd/cWCUIY9Ehke/ZZ0JNPPYtv1yjC9fV0zgAue4DY9CjSmAP62FZeZeGlAhN2KDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JyZ/iITV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2912C606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyZ/iITV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3AAA1F01562;
	Wed, 16 Dec 2026 04:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395576;
	bh=j9UKasXQq+Wy5wpFaYZKIkbDiJac8Y+iBsqHQ0GJP5A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JyZ/iITVyGgx51pSricyHTrFQ5btOl0Uj2dh576wuv+f7g6HLuJ89XGSxImUkSC0S
	 Ia+t/HS2ZS83BIAVqSnegud/keiwG7w9lFOTJl/d0stiT3KDko55k6gOOssYgOmTrR
	 jytowKfhU9TrupRWgWemnozgK94sbn11zm9sCFdvJbe9jS78E/PgI5UsUnc9SGTEUV
	 xLTAxVKnpuOmv+oyTe9TUYToAYofJYSjXKdkziuj+CF+FAedpW11DV9+1spdK79ky9
	 iZUWMAk6x4qQW8oWkt0JrhEHzrWe910cfm+ZJkvEEgYwYq0wv70qZW0RJMI47PW0Lu
	 KnouKjFMcy40w==
Message-ID: <sashiko-outbox-272075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/26] ASoC: soc-card: add
 snd_soc_card_driver_of_parse_audio_routing()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <875wwtzwg3.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <875wwtzwg3.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Wed, 16 Dec 2026 04:32:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-card: snd_soc_card_driver_of_parse_audio_routing()
  duplicates code
--

commit e339f3f887a2d54131f1faf8445e602964ff5a28
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_driver_of_parse_audio_routing()

This commit adds snd_soc_card_driver_of_parse_audio_routing() to parse
audio routing from Device Tree into struct snd_soc_card_driver instead of
struct snd_soc_card, and marks snd_soc_card_of_parse_audio_routing() for
future removal.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index ee3d3464beafc..92c5d7329007b 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1792,6 +1792,54 @@ int snd_soc_card_of_parse_pin_switches(struct snd_=
soc_card *card, const char *pr
>  }
>  EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_pin_switches);
> =20
> +int snd_soc_card_driver_of_parse_audio_routing(struct device *dev,
> +					       struct snd_soc_card_driver *card_driver,
> +					       const char *propname)
> +{
> +	struct device_node *np =3D dev->of_node;
> +	int num_routes;
> +	struct snd_soc_dapm_route *routes;
> +	int i;
> +
> +	num_routes =3D of_property_count_strings(np, propname);
> +	if (num_routes < 0 || num_routes & 1) {
> +		dev_err(dev, "ASoC: Property '%s' does not exist or its length is not =
even\n",
> +			propname);
> +		return -EINVAL;
> +	}
> +	num_routes /=3D 2;
> +
> +	routes =3D devm_kzalloc_objs(dev, *routes, num_routes);
> +	if (!routes) {
> +		dev_err(dev, "ASoC: Could not allocate DAPM route table\n");
> +		return -ENOMEM;
> +	}
> +
> +	for (i =3D 0; i < num_routes; i++) {
> +		int ret =3D of_property_read_string_index(np, propname,
> +							2 * i, &routes[i].sink);
> +		if (ret) {
> +			dev_err(dev, "ASoC: Property '%s' index %d could not be read: %d\n",
> +				propname, 2 * i, ret);
> +			return -EINVAL;
> +		}
> +		ret =3D of_property_read_string_index(np, propname,
> +						    (2 * i) + 1, &routes[i].source);
> +		if (ret) {
> +			dev_err(dev, "ASoC: Property '%s' index %d could not be read: %d\n",
> +				propname, (2 * i) + 1, ret);
> +			return -EINVAL;
> +		}
> +	}
> +
> +	card_driver->of_dapm_routes	=3D routes;
> +	card_driver->num_of_dapm_routes	=3D num_routes;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_audio_routing);
> +
> +/* REMOVE ME */
>  int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const=
 char *propname)
>  {
>  	struct device_node *np =3D card->dev->of_node;

[Severity: Low]
Can snd_soc_card_driver_of_parse_audio_routing() and
snd_soc_card_of_parse_audio_routing() share a common static helper instead
of duplicating the parsing logic?

The two functions are identical apart from taking dev instead of card->dev
and storing the result in card_driver rather than card.  Although
snd_soc_card_of_parse_audio_routing() is marked for removal, it remains in
use by unmigrated callers, so keeping two copies risks future fixes
diverging between them.

A static helper taking dev, propname, and output pointers for routes and
num_routes would let both functions share one implementation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D18
