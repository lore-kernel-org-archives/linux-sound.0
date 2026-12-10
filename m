Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881443;
	b=VLVjgow+7tDuE07D3I+q8V3m7MC86CF7OC6cLk38DFW3PzgxVGj5Uwkzz6MP06iNMnuG
	 OlBSprR0eLMcRbFzYMPj6+43vYu6tnJFfgY7s5b3iqxPU8ZR0PGT7K9WX4Ita2kZIYRVy
	 D3qx9yQHgEn7Awoo2shTGKUT5bjvPEsbGzYX/IhFsrMVaFSD522NLXKOkfYn6IiEG1pNX
	 j5oUcKbuDseEqRH514cmzs6qVVmTIviwGvUZ7PDVVB9uJwQ+39H0J3u4irp0Q5f0Cs+RZ
	 BaYxNo3kk24R8VyorobjocJPg65ElfBYjiSiI7EfpVmu6OsYWqtDTiMvXtMNmnIPdnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mMxANkJ2kPyDLNbNsqJKo0q2VyUpyQwf4QBsScQAGsE=;
	b=Lq29cky2HLNvKngtc7M6fSzMDHShnKlXTu+Zs0vG66cuOHoxPqY+WGKyJlSKwLzB1qok
	 fTSjzs/ec88nMbkiJpLISJiBbqkUmZTg+PC7c/hUUMFLm+MtZJKTS3myOaak/rkTQsGqj
	 yQeSKO5TD5gI7io1+aT2SBS9BPAFCmQR0xzXWP4pVpPwFC3/GrCLfxUipM9drmLqPgtW2
	 jqQaeSkQoUBrAz2yO3pjK8j5LWjt3tv18lJRqV0IIWjXkSKIf7+1eiiLi2wRQhfpzVxAy
	 HxGFTgb4N4KFPlKsIndWk0XDdGlrxa0+l8RKaYzJv0eURJ7TfdF2OgmBt6pQDSDpw9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nyu6K50F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A61F606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nyu6K50F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6D141F0092B;
	Thu, 10 Dec 2026 05:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796881442;
	bh=mMxANkJ2kPyDLNbNsqJKo0q2VyUpyQwf4QBsScQAGsE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nyu6K50FwfA+VV5qwK1sLMiJwUTMItEc95JQvWaORhE90PGTa3QMmQV8YEmJGV686
	 qJ+DSh4uLpqprMtESgFK2ivsRa1KqLFVn5uUryJAsJzy868stwUmpbH76hrHGg/Cay
	 B+Pbc9kwMb6cV1HPme/Y5x/Hoatah4YtKpCZsnYi+zteUYTAtVMwA+z5mejqDyDykd
	 dFlgsFC/bNqdSQbO0FY97o2izw+mB/zUs69Y9pegiol9mcg5Q95gXYdL7TAhQ0kQwl
	 3eFquZGw4Lf3cvPqTozdvj084v2cJrEfqDtt/XEpvPBFCzfu9uH1lPj590Wh4lGS/C
	 CTmE4IEwl9yhQ==
Message-ID: <sashiko-outbox-260271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/23] ASoC: soc-card: move snd_soc_[un]register_card()
 to soc-card.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87ecbp4s52.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
 <87ecbp4s52.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Thu, 10 Dec 2026 05:44:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: moving card registration drops kernel-doc API entries
- [Low] ASoC: snd_soc_card_bind_call() left non-static with unused
  prototype
--

commit de1f5fb6a2d36bd2bd9883e8bdc6a39cb3cbc5bf
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: move snd_soc_[un]register_card() to soc-card.c

This commit moves snd_soc_register_card() and snd_soc_unregister_card() from
sound/soc/soc-core.c to sound/soc/soc-card.c and repositions their
declarations in include/sound/soc.h.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 30d457c770584..365393d3e6386 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1272,3 +1272,56 @@ void snd_soc_card_flush_all_delayed_work(struct sn=
d_soc_card *card)
>  	for_each_card_rtds(card, rtd)
>  		flush_delayed_work(&rtd->delayed_work);
>  }
> +
> +/**
> + * snd_soc_register_card - Register a card with the ASoC core
> + *
> + * @card: Card to register
> + *
> + */
> +int snd_soc_register_card(struct snd_soc_card *card)

[Severity: Low]
Does moving snd_soc_register_card() and snd_soc_unregister_card() to
soc-card.c drop them from the generated ALSA Driver API documentation?

Documentation/sound/kernel-api/alsa-driver-api.rst extracts kernel-doc from
sound/soc/soc-core.c and other soc-*.c files, but omits sound/soc/soc-card.=
c.
Both exported APIs will disappear from the docs unless a kernel-doc directi=
ve
for sound/soc/soc-card.c is added there.

[ ... ]

> +	return snd_soc_card_bind_call(card);
> +}

[Severity: Low]
Now that snd_soc_register_card() lives in soc-card.c, can
snd_soc_card_bind_call() be made static and its declaration removed from
sound/soc/soc-internal.h?  Its only callers are now snd_soc_card_rebind()
and snd_soc_register_card(), both in sound/soc/soc-card.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87wlph4s6p.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D13
