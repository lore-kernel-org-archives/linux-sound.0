Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814073;
	b=X8AnQ76i5iABBcympWae8QAeThbGgV5xQhn/lywWIUW6mMoLhxjUYPOZ/N5zJ+5Swzzk
	 9zWzXX1HjFFCFYP5eHwnmGrKPpJAaguLiipiWqM50Ioec7WVWLWxVekEbkbAsi0EEfgnb
	 6mhcMuTLJWMwCznmSB/9SJaH7FQyVl833saVHWHGi/rlX2blpksOIKRD1+kHoeyPJJKHs
	 ol67BlWK3BWgLW8DI1zmqvuZ1GAyVwhNoNY5jA7L7JTW9SzEShEJDh3i28UkteuNuMg56
	 pq68sKUw5G5A7NcPtWnORf0i95dDkXkGF6tzbEh3/yQizP+K0TzHPLSvF0aEuMjSmFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u4V2rmCeG4fmVNwe2THbsDoQdp1Nl1xJLF+eXYOX9EQ=;
	b=VjtMiZ0yqYk1p6FENyAtsMkeh4mv5BxLpPHk4winolk7X3mL2dNgKRW1XSlrxX8/4U2g
	 +UdPWxBc97jWUF7FDI8vGqwpnR3I/eXV184uW/9ZeO7O0BZC+hFjm/ZM/QJwrd5M+aggb
	 2cfEDyMxYRzMNbCGNnWBUDuV5jnv0SUTE+UpIrzqmIa9p6PFcDmyRBn8dyDLa3VbMLoH5
	 lo23bwRef2jHgxPPRjVaRMy/JAtQSqg9iWPVtZO/0QQvaAyDGcwueDSy+IdqI41eX4xlK
	 umw7BxoySEpbAMi8HQ0aeWmwM6Pg6lbJjS3ve8Yo7Z/Jsf77bFbXKWpjbpm4oaNpOiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRcnbbFv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A7A606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRcnbbFv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908091F000D9;
	Mon, 21 Dec 2026 00:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814072;
	bh=u4V2rmCeG4fmVNwe2THbsDoQdp1Nl1xJLF+eXYOX9EQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MRcnbbFvbNrjxV520z6fVYvOt+jBHHzn+6ePdjFohhyn6q887kJ/wDCOxzy6rrTIR
	 yOSYRQAi0RQWYT+sYts3FR0V3oRMNKNMhOJjSuAVyRUj20s9M7XNu04tJy891/0gpO
	 mT2axv6cD1owhZ7PcVIEvqp+rYXcZiAkgZNJcfQaNuy6eN8ZNfYrClRs2/DgqSIrvv
	 S9C1ar96OSMhCqkFEOLWRSOR63I2XIqFUP5tl04UNdYhSzZww+fST5Zr6jY1PHYH66
	 /mCK8bY5inI5Ps9aiVDI0q6uVYvfcn6ePj3CNnCH0VDeBlVuicwUvyOGpIAh1Jyd5V
	 ARf/G/r2MYjWQ==
Message-ID: <sashiko-outbox-280782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 19/26] ASoC: soc-card: add
 snd_soc_card_driver_of_parse_aux_devs()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <878q1jbhdu.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
 <878q1jbhdu.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 21 Dec 2026 00:47:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: snd_soc_card_driver_of_parse_aux_devs() stale roll_back
  state
- [Medium] ASoC: unmanaged of_node refs in
  snd_soc_card_driver_of_parse_aux_devs()
- [Low] ASoC: duplicated aux_devs parsing in soc-card.c
--

commit 8e9f3e2946f8701dec56869887a5d37ce83300df
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_driver_of_parse_aux_devs()

This commit adds snd_soc_card_driver_of_parse_aux_devs() to parse auxiliary
device phandles into struct snd_soc_card_driver as part of encapsulating
struct snd_soc_card.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 4ffdd5e3ec1a9..407b7719a192a 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1925,6 +1925,48 @@ int snd_soc_card_of_parse_audio_routing(struct snd=
_soc_card *card, const char *p
>  }
>  EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_audio_routing);
> =20
> +int snd_soc_card_driver_of_parse_aux_devs(struct device *dev,
> +					  struct snd_soc_card_driver *card_driver,
> +					  const char *propname)
> +{

[ ... ]

> +	aux =3D devm_kzalloc_objs(dev, *aux, num);
> +	if (!aux)
> +		return -ENOMEM;
> +
> +	card_driver->aux_dev		=3D aux;
> +	card_driver->num_aux_devs	=3D num;
> +
> +	for_each_card_driver_pre_auxs(card_driver, i, aux) {
> +		aux->dlc.of_node =3D of_parse_phandle(node, propname, i);
> +		if (!aux->dlc.of_node)
> +			goto roll_back;
> +	}

[Severity: Medium]
Does this leak the device_node references returned by of_parse_phandle()?

The aux array is allocated with devm_kzalloc_objs(), while each
aux->dlc.of_node holds an unmanaged reference that
snd_soc_card_aux_unbind() never puts.  On -EPROBE_DEFER from
snd_soc_card_aux_bind() or driver unbind, callers leak those references.

The new API also does not document whether callers must put the nodes
manually.  Registering a devm_add_action_or_reset() callback to put each
aux->dlc.of_node (or providing a paired release helper) would avoid the
leak.

> +	return 0;
> +
> +roll_back:
> +	for_each_card_driver_pre_auxs(card_driver, i, aux) {
> +		if (aux->dlc.of_node)
> +			of_node_put(aux->dlc.of_node);
> +	}
> +	return -EINVAL;
> +}

[Severity: Medium]
Can the roll_back path leave card_driver->aux_dev,
card_driver->num_aux_devs, and already-put aux->dlc.of_node pointers
populated on error?

If of_parse_phandle() fails after earlier entries succeed, roll_back puts
those nodes without clearing aux->dlc.of_node, resetting card_driver, or
freeing aux.  A caller that cleans up aux_dev on error, like
meson_card_clean_references(), will then double-put those references.

Populating the local aux array first, putting parsed nodes and calling
devm_kfree() on error, and assigning card_driver->aux_dev and
card_driver->num_aux_devs only on success avoids leaving stale state.

> +EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_aux_devs);
> +
> +/* REMOVE ME */
>  int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char=
 *propname)

[Severity: Low]
Could snd_soc_card_driver_of_parse_aux_devs() and
snd_soc_card_of_parse_aux_devs() share a static helper instead of
duplicating the parsing logic?

Both functions coexist while drivers migrate, and their error handling has
already diverged since roll_back was only added to the new copy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zetzbhgf.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D19
