Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881479;
	b=3AS07rjSjaPlLUdHasqZxBkrFi60fVnYGsYS/QQDUB9qURjuo4155bwG8ZoiCcc8ANxs
	 S3eDB+Iu02RM1+jisesO3nVqRmVeBLcg4REAzsl8SLeeGWy5k3Nwckh0fqkOqnHNmthOa
	 Qgp4ZUzM2HbD1KFd6xLz3YUEG6+sTID1yMGoWQthm/0EUc/CZ5iR+Fxu7QGREJQfQfrSQ
	 cAxrnzSNic0bUBO/8Yja8cc4k/pS38kERfWZH7oKhjnECbD/F7TzucMqiPzqyHR0UA/k1
	 PGUCE1ajXWwyS1dH4RZfe/h66Lf1BHroMOaBA+Uoi6x5ELQTqVP9HE58FGveOOWFkBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881479;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9d+lu0durQh+FfgYO27OCdJDAUs1bc4wNTqnEmlqg4A=;
	b=kdAWkmju+iDnRlNWTQr3Vp59LGUfj3C2QsejZOjXXd+ETeXHgbl+iscwU2IvyZmNC5e3
	 ImshkT80FpRsgTUbgwGTmtBPj27fWYT/328L4O7PSHzRhzhatM3eFEHtL87EENBSE67yE
	 ihQ3NtetgkKdN/bN+4P7enBDT78UW3e8lKassMwg0jbzr6G5YwfY3HdkfZURfPWckZFLX
	 IPKCnY6qLkxqndgOGWiHjAcIMe3vhb2gXVcE8VVNYnoAiLhs4cQCzMcynluIT9d2uwynn
	 zzWkyL8xlltSSu3Q5KkVIhxUHtzV1R55ZObILZEJAtVmEWIuxeesF8nn5s3TIbNFJyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhI6SKYv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3D9606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhI6SKYv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D17021F0092B;
	Thu, 10 Dec 2026 05:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796881478;
	bh=9d+lu0durQh+FfgYO27OCdJDAUs1bc4wNTqnEmlqg4A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jhI6SKYvXRK9EZ1a/FPOdhjmvyhW5WiaO6Z8xP/m/1ECB6YjqEr7z1zaeBKamGEXY
	 z4uSnFSMepWBpy99Ck5twwNIxOCvz0aBJL0qdJbJk5KG8N6nQFN6sLX9F4hVom9Alc
	 paQK2+vKerZBQBYGb5VzYARqB+TrQC5d5i4vZ2HAC+gzIVcBpVfdNqJzuq1JG75rwF
	 tsBYjhzZXYnwkxseqCBMFpKN031LDTAUAx3tFGlBeW7gg6Xc7jB4Tf8O7DH93ASDp6
	 F7a6+Q0UGJAieYRDpntRtoE5UO9zEIdaTncLOdDDOR0hamCJEr+4cLVUZ72W9Br3SI
	 E5h1gKAPk41Dw==
Message-ID: <sashiko-outbox-260272@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 23/23] ASoC: soc-card: move guard() for
 snd_soc_card_bind_call()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87zeud3djo.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
 <87zeud3djo.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Thu, 10 Dec 2026 05:44:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: recursive client_mutex deadlock in
  snd_soc_card_bind_call()
--

commit 3590a352459d0554faeb7e0c6ad20755b50bc481
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: move guard() for snd_soc_card_bind_call()

This commit moves guard(mutex)(&client_mutex) from
snd_soc_register_card() into snd_soc_card_bind_call().

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index dc696b0eb0016..437177a831bc1 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1160,6 +1160,8 @@ static int devm_snd_soc_card_bind(struct device *de=
v, struct snd_soc_card *card)
> =20
>  int snd_soc_card_bind_call(struct snd_soc_card *card)
>  {
> +	guard(mutex)(&client_mutex);
> +
>  	if (card->devres_dev)
>  		return devm_snd_soc_card_bind(card->devres_dev, card);
>  	return snd_soc_card_bind(card);

[Severity: High]
Can this self-deadlock on client_mutex?

snd_soc_component_register() already holds client_mutex when it calls
snd_soc_card_rebind() -> snd_soc_card_bind_call().  Whenever a card is on
unbound_list_head (for example after -EPROBE_DEFER in snd_soc_card_bind()),
registering a component hangs trying to lock client_mutex recursively.

Keeping the lock in snd_soc_register_card(), such as with
scoped_guard(mutex, &client_mutex) around snd_soc_card_bind_call(),
avoids this while leaving client_mutex held in snd_soc_card_rebind().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87wlph4s6p.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D23
