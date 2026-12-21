Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813906;
	b=ImnQUWjo59vcP/8JN2jToZrBfiU8nU167ndQx/PUvMzt4MkXi4x6Isj2J4EsVkBoM+mZ
	 hR6TwnX6ol4rTTTKDH0uCKSf1+CbwHOjauBb+Z5+fCDsE5zF3YJmry+0QXxkbPYFNIfIW
	 YKGaWtbjSvWzDaokAyAUdrft0PdaNL5GJ7zH9JuEGbR1VQrCOxSX3aNkpxAEiXELg6YDI
	 sdTcSUYsgPxYoJw8wJv4i/khNOJ3U8gne/Vok2Dv65Hifd/4Qp95HOGtKgqEP5sxRT0W2
	 ADfqKw0tpRk+/A6Wfn9FEx3VFdtPEcWHH+yTwcbtotQjOYIDFiSNrthGyheNfiG/4Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TdSJj2AG17zHMjjWSq00cFEDy0F3wDGZt5jAe5U/yYk=;
	b=j09Sp45Tc1VF6Utxl+ZFEb9SyeO3ZsOtwWckzbxNIGx3E2W3MEQkcOWi3aSD8cDYJ8/O
	 +EEyC9r2ujQUI9zRVPqpa0NpNrIItiovm+uTSTpIWnt2AaAxaGMYwYigfE8f+mF0WBi0M
	 g5Irq1fFzo40RAXcTtIMS21YB7a3F4b576d4788Hm5it0HI/b5dbluoJCn8TEbXshpTIs
	 DBrZmYS4d/EypA3qqQUWU0cP9VyWigT9tbmIXCTtjhaXh++H4BgLLrP2C2xR9o42LSOeu
	 j0ek9nJa6/18qYf/ubztC+yhbn2WhY9iij7TbpzkpN1L2BNSg6A/uv+JjEkByfqMHaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipJYV3iu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF7A606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipJYV3iu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 126391F000D9;
	Mon, 21 Dec 2026 00:45:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813906;
	bh=TdSJj2AG17zHMjjWSq00cFEDy0F3wDGZt5jAe5U/yYk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ipJYV3iu6F1lOx+lxla1oEqGJxv8cmgPzQulEkipM8dkyM6RWEBsL/iHaPV9G92GW
	 IqUTwlxvKmKvQMmdMpCOdi4VfSjGIqRTq255Mdt7zHJofUp1EyeC4R4bi082kPGkmk
	 /F1SjBVz+G8qS6fhSPvPhYeV1u6XF4XilDq6FTE0zDaSjA+NoYgQpj2c/zpqu9pUT/
	 XPqNNE2Fhf0jvRP2B5u+5e4uOJlVE9cES9uxEJOBP19yxE3X6m33JGWZSGSklBmuG6
	 5pQfV9gxyeAM9zIvH0Xn5FYDf4BCx4ajlJq3YtjhBTXsUXWelptIZ43NVW3nCUsej1
	 Y1/orf3F6sj4A==
Message-ID: <sashiko-outbox-280771@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/26] ASoC: soc-card: add
 snd_soc_card_{set_}{xxx_name}()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87ld5jbhet.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
 <87ld5jbhet.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 21 Dec 2026 00:45:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-card: raw topology_shortname accessors leak internal
  cache
--

commit 4f661d099947d410f2a6a74463a2caf6fce795a5
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_{set_}{xxx_name}()

This commit makes struct snd_soc_card's topology_shortname const and adds
exported getter and setter helpers for name, long_name, components, and
topology_shortname.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 88267ed689a3d..d94dcffa07f0a 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -50,6 +50,31 @@ void *snd_soc_card_to_priv(struct snd_soc_card *card)
>  }
>  EXPORT_SYMBOL_GPL(snd_soc_card_to_priv);
> =20
> +#define SND_SOC_CARD_NAME(name)					\
> +const char *snd_soc_card_##name(struct snd_soc_card *card)	\
> +{								\
> +	return card->name;					\
> +}								\
> +EXPORT_SYMBOL_GPL(snd_soc_card_##name);				\
> +								\
> +void snd_soc_card_set_##name(struct snd_soc_card *card,		\
> +			     const char *name)			\
> +{								\
> +	card->name =3D name;					\
> +}								\
> +EXPORT_SYMBOL_GPL(snd_soc_card_set_##name);
> +
> +/*
> + * snd_soc_card_name(),			snd_soc_card_set_name()
> + * snd_soc_card_long_name(),		snd_soc_card_set_long_name()
> + * snd_soc_card_components(),		snd_soc_card_set_components()
> + * snd_soc_card_topology_shortname(),	snd_soc_card_set_topology_shortnam=
e()
> + */
> +SND_SOC_CARD_NAME(name)
> +SND_SOC_CARD_NAME(long_name)
> +SND_SOC_CARD_NAME(components)
> +SND_SOC_CARD_NAME(topology_shortname)

[Severity: Low]
Should snd_soc_card_topology_shortname() and
snd_soc_card_set_topology_shortname() be exported?

card->topology_shortname is an internal cache allocated with devm_kasprintf=
()
by snd_soc_card_set_topology_name().  Nothing outside sound/soc/soc-card.c
reads it, so the exported getter has no callers.

The only external user in sound/soc/mediatek/common/mtk-soundcard-driver.c
just clears it to NULL to avoid leaving a freed devm pointer on static cards
across failed or deferred probes.

Rather than exposing raw accessors for a lifetime-sensitive cache without
ownership rules, could soc-card.c manage its lifetime inside
snd_soc_card_set_topology_name() or provide a targeted reset helper?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zetzbhgf.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D10
