Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813833;
	b=cexD8nTr8KddFgs5srEs/J7s1QdzhdMDbPWBp6v++kj75XPfmnF9TJPocAsiCe8BP83O
	 U+5li8XxIrB7r8pEhox6cIDoDPRxOucQkDO1pJIWu3iS5vFGX4hD5RHgEJ64bq+Mte9XI
	 AMTZ+4bHpeIA/ZGjQmluQz4w9EAY9lyyf0Xz4iAGqPdKRZjt8CMG5KST0yrGGzFwMjkCE
	 DBwb3HjIpYZDkaust5lYfFF7v/iirc2V4bNgSv0NttOuT6hHk693stlqPlDcqWLLLtaLQ
	 v6OEYOgcWzBvfid+dKCSyv0s3SZcLqiR+Ml/ZIq/LDUCLUa4qe9Ys6WpV4vUqrwoMZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813833;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NHBWwNROgIfPM6lOu1VTx7YLnFWxVq569Ypc6PJAJvE=;
	b=JvfFdLzWViDcOQCxOvxIcpn2zMC5/V2YWTUqTPmmK7iyQNTkS2wbrTUlbocgC0yeEi7d
	 RUxygLdEKeKy0XPF9ZYt+26AjNto7Wh7ovPADSazcghcY5XmD2mxWUJDZEKXtoiLJCPCs
	 qgvVKMGHSga20Raaypvsl7kIrC3V7LecS4+ez9GwBQ9L5T9dFUjAGUJ27tGZEL0PFn4HG
	 GkVxouk2nAsMnZwYH6gkLkg6luAAq9Yec+WYkbwdx+unqc5W8Xk4O3lYm7oIlA7Q8gJtf
	 2xuStOH2x8/SSN3XJxkuImsbyotACqAm8HEYqyUrmJECZ11tpa87R9BcfVJXDavoW2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvJUJzQI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4A8606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvJUJzQI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35E471F000D9;
	Mon, 21 Dec 2026 00:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813833;
	bh=NHBWwNROgIfPM6lOu1VTx7YLnFWxVq569Ypc6PJAJvE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gvJUJzQIynYD0o1s22zcX4PI3C2Z5KYVCNgIZb2s4JXertTuuOr+LEjvsZl6sBZ9s
	 ymAUkO+fObsL/29NlPQ14mvqt/+0ug7ZdKd+DzbSj6zTBkcRzV58ZSV6cPvFug6YB+
	 XxdOiY570FTq4MRveRlxJU8HsLJBqSvaxCHvI3YUbv/ZeJ6ObI4BYGFSpRtuqyKMBg
	 zCzWHlN6gZ/wzZNS3qC8ms4ND98h89kL/oNEx6WDqOrAi6/ezxaHmWBqX39me94u5T
	 4dMOi8cOTeULmoyrYQkWXTQo170+/G9WKMYLPRA+bo1NczZYocOQ1igJnUtl8GY5Le
	 pWlVssDHTnBJQ==
Message-ID: <sashiko-outbox-280767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/26] ASoC: soc-card: add
 snd_soc_card_driver_of_parse_audio_routing()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87a4lzbhdy.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
 <87a4lzbhdy.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 21 Dec 2026 00:43:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-card: snd_soc_card_driver_of_parse_audio_routing()
  duplicates code
--

commit ae729f1404b7d2125ada8a822a07e00d3446e468
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_driver_of_parse_audio_routing()

This commit adds snd_soc_card_driver_of_parse_audio_routing() to parse
device tree audio routing into struct snd_soc_card_driver, and marks
snd_soc_card_of_parse_audio_routing() for later removal.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index f6e09c29b121a..4ffdd5e3ec1a9 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1828,6 +1828,54 @@ int snd_soc_card_of_parse_pin_switches(struct snd_=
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
Could the parsing and allocation logic here be shared with
snd_soc_card_of_parse_audio_routing() via a static helper?

snd_soc_card_driver_of_parse_audio_routing() duplicates the body of
snd_soc_card_of_parse_audio_routing() verbatim, differing only in taking dev
directly and storing the result in card_driver instead of card.  Since the
old helper stays live for unmigrated drivers, two copies risk drifting apar=
t.

Factoring the shared logic into a static helper taking (struct device *dev,
const char *propname, const struct snd_soc_dapm_route **routes,
int *num_routes) would avoid the duplication while keeping the old wrapper
trivial to delete once callers are migrated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zetzbhgf.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D18
