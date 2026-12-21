Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814049;
	b=EIxQ4A2wOFSE5nyY9v0OGE25VQs1sY6LNMNzz9SYew4BTLp5Pjy2x4qjQQdt/Es4Ccqs
	 ydbLmMXPp5DaOnZFKU8JbAC7Eoc2RKSMsGHkT3LgEhEZTw2SzI3ss3ETbL7OZkLRLG3lY
	 kjQreCqEhIybwXX6aWd938lOfu6JXFJAHAz3ckwIa9wsetdn6eaMLE6h1M2uI5R58UdZN
	 XD4F6uiVX1a537UM8bxquVR+cYpdutmd9s85CcFDR0SSkXXZC4ebV8nF/lxgHBNGAtFI0
	 Q/V59aVG20e43jhHs3preq7X0oao6453DSa0PULykgfMSZCDmanm6aMgNbgj5uEGk2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AFNr07nnhaSTL2a7fageKvCWl40YLH5uYreKW4SOnjc=;
	b=I2C2S9r3VtGHpAcWEiHzXfiO5DeraT9RHl/XUnRPLhfgseqgF2cQtQTYAvqLuwIaZuVS
	 F11aa1hWJZyge4fFxuZAPKbCNwWbr8F+zKcVz6Z2NhFjGho7bzgt3CdHr8htot/+lnFmh
	 RloQj+t8noqGzbH5Wouwe9P0j4mZOwa8dfyJwRgpV3ZSkUAJNvV79gXLKi3o3whDZZgPx
	 gCYp9KAX3BS6jcZJkG7OeIM2yAkK0rW8aEFlMz9fE6xEBONWRCoaLVHOScrMStkVJqN+p
	 U1E0TlGYSw1yFM25olf8hUEV6TzUuW3PevkkvoZ5TURkSiaKhymoxd9BoIiLWjp6WNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8FT+jmL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADD6606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8FT+jmL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9BCB1F000D9;
	Mon, 21 Dec 2026 00:47:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814049;
	bh=AFNr07nnhaSTL2a7fageKvCWl40YLH5uYreKW4SOnjc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N8FT+jmLApliahwURaHEBbAQfc83pPRlOnTnm+vZNepjTi9lwI6anG7RWWqzcrtfr
	 F/cs/6uJcv5qXUO1pwICh8j9Cmb6gPQYII9bmwvTW6fQHwm3l9MnezGJuZ9Ke8Sxo9
	 QNnRHJ0c+WjevWGNNrKZKBr5rQ2rKEKFZjwibmeAmCZ62QURi/oiKC+i2aqo/6Qt6o
	 E03F63L9DiDNcUrDwjjRRLrpC9Lsd0faWckojLWX4VKsX38RqLJtRsgb8UnkRoEU/r
	 g41FD0XRqh+0rQ7+orE8qUsV9Nauzi62H3AVBEyLQekzyqGA0YihffX7RwOeQ4c5Tt
	 sVBWMEwdM2kTw==
Message-ID: <sashiko-outbox-280780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/26] ASoC: soc-card: add snd_soc_card_alloc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87ik0nbhem.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
 <87ik0nbhem.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 21 Dec 2026 00:47:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: snd_soc_card_alloc() unexpectedly overwrites
  dev->driver_data
- [Low] ASoC: snd_soc_card_alloc() lacks devm_ prefix, kernel-doc, and
  sibling API consistency
--

commit 5a8b92d9f3fefe973687ea95978531fba3d91db2
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_alloc()

This commit adds and exports snd_soc_card_alloc() to allocate and initialize
a struct snd_soc_card in preparation for encapsulating it.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index d94dcffa07f0a..84c374831c81a 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1339,6 +1339,39 @@ void snd_soc_card_flush_all_delayed_work(struct sn=
d_soc_card *card)
>  		flush_delayed_work(&rtd->delayed_work);
>  }
> =20
> +struct snd_soc_card *snd_soc_card_alloc(struct device *dev)
> +{
> +	struct snd_soc_card *card;
> +	struct snd_soc_dapm_context *dapm;
> +
> +	card =3D devm_kzalloc(dev, sizeof(*card), GFP_KERNEL);
> +	dapm =3D snd_soc_dapm_alloc(dev);
> +	if (!card || !dapm)
> +		return NULL;

[Severity: Low]
Should snd_soc_card_alloc() carry a devm_ prefix and kernel-doc describing
its device-managed lifetime?

Both card and card->dapm are allocated via devm_* with no matching free
helper.  Without a devm_ prefix or kernel-doc, callers may pass the returned
card to kfree() and trigger a double free on devres teardown.

It also diverges from sibling snd_soc_component_new() in
sound/soc/soc-component.c, which uses devm_kzalloc_obj() and returns
ERR_PTR(-ENOMEM) instead of devm_kzalloc() and NULL.

> +
> +	card->dev		=3D dev;
> +	card->instantiated	=3D 0;
> +	card->dapm		=3D dapm;
> +
> +	dev_set_drvdata(card->dev, card);

[Severity: Low]
Should dev_set_drvdata(card->dev, card) happen at card registration rather
than during allocation?

Calling dev_set_drvdata() here silently overwrites any driver-private data
already attached to dev, even if setup fails before registration.  Machine
drivers that set drvdata earlier in probe and read dev_get_drvdata() during
setup or error unwind would get the wrong pointer.

ASoC PM callbacks (snd_soc_suspend(), snd_soc_resume(), snd_soc_poweroff())
return early while !snd_soc_card_is_instantiated(card), and sibling
snd_soc_component_new() leaves dev->driver_data untouched.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zetzbhgf.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D12
