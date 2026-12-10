Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881242;
	b=KC8e5OEY5cEkSpMnLv0ISjm8DHEn2zD0iFX5Iqt7KXn7L40uVTGzaFiIN2XupFon6FBZ
	 6GPyALb5nFnPLrhN6rXB7A6GuemgwBlZUx35mHEx8MEAjHsqhExYkVbmU5Jhg0HgeAG5p
	 /ks/oebHYmQmn9TeZvSciCdxw7z4O8Vw2oz+ZvRp47nVo8CXAqrRbwYqu/nVnZ/U2RS6M
	 n6E5DV5V/ayiJ9P0nDlzNEqqKztorQge66HdcdnlWEAUhDAUJ8U9ndGZaC+aynOrcIoFv
	 Ac109vktjXG1BZaLlJ+Wz/qocmgWMcy2iiHmUUHz5+Wc1h3b38nF18YojzrQSJfsUMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0XaLwpwxXjZoA6sNbWIdpwlpueBf3A1l++6/ADl1MKQ=;
	b=rMHchbyI0jQZCUUk8kQN1ZynPzEOxOVuSlnTkuRV6U7gpTVfw/VGf9mednRaDqrsHdXd
	 7U9DRy3fKewBWDvPb0WHfp5U+ymIL5sO6g9Ey7OAHJWPnCpjbZ9Js+BKTlt4TuX5XMbPo
	 dqax5f5sRQFcD0PQyuxXAk5JxNb9zvrYdjhwbvzUO10ZMcK5UO3OMqL528475yud6Q+pc
	 EimNNtXu3wYg7Xkc9dSIVypqJMGSuDdqjliAGKIg3TFnS7g/npGcVe1fjoReRCL7e/z0v
	 Uw5jSUKW4HYRABRpS78ywr1XmdBsiR7dzr17xnP2fAyyOygLP96YCEa9j0aQ/5y4vdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5nr0yz5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5492606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5nr0yz5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 614981F0092B;
	Thu, 10 Dec 2026 05:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796881242;
	bh=0XaLwpwxXjZoA6sNbWIdpwlpueBf3A1l++6/ADl1MKQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W5nr0yz5YZmsv90n0aSP4+Bd2XKbbmEsTQT2zKnukFhbwF4UcJex2o9MVGPf2pHl0
	 8Lx98usmhSqlsXaCFBUTBKe4psjssTbhQC/ZPud2U6q3dIX3VJUcm+Dw3T0B23Vg0K
	 x+gykDb0YT7dxMTc8lFCXZlmqStyNvgDVndBP2IwUcdbycWqC7tjUsfeIwMTct0I/q
	 AmHlWoUCQm0wL94JUc0NgySVVeI0/M6m2Nzc3WtnqhzeBpAuGL71kKGKAl9Z6qZXo7
	 8+4qePeCgotCCPNTLwXRqJcBMOpF31WTVRihvvAaWKHpCz83BfOKkRHGQ9t9/yo8NJ
	 QaRHvNeRLvzxg==
Message-ID: <sashiko-outbox-260261@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/23] ASoC: soc-card: move snd_soc_of_parse_card_name()
 to soc-card.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87bj6t4s4v.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
 <87bj6t4s4v.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Thu, 10 Dec 2026 05:40:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: comment in snd_soc_card_of_parse_name() cites nonexistent
  function
--

commit 60b77f8b9cd01df6ac5e80b6e1f4f5c05fbbb641
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: move snd_soc_of_parse_card_name() to soc-card.c

This commit moves snd_soc_of_parse_card_name() from soc-core.c to soc-card.c
as snd_soc_card_of_parse_name() and adds a compatibility macro under the old
name in soc.h.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index d87285655dad5..5da74e65b6851 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1410,3 +1410,33 @@ int snd_soc_card_of_parse_simple_widgets(struct sn=
d_soc_card *card, const char *
[ ... ]
> +/* Retrieve a card's name from device tree */
> +int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *pr=
opname)
> +{
[ ... ]
> +	ret =3D of_property_read_string_index(np, propname, 0, &card->name);
> +	/*
> +	 * EINVAL means the property does not exist. This is fine providing
> +	 * card->name was previously set, which is checked later in
> +	 * snd_soc_card_register().
> +	 */

[Severity: Low]
Should this comment still refer to snd_soc_register_card()?  There is no
snd_soc_card_register() function in the tree; card->name is validated in
snd_soc_register_card() in soc-card.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87wlph4s6p.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D15
