Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212674;
	b=N2Z5UUljO5GhboKNQomrF1ozrTbgAe9Sbu2HcwHWn1oFOzw5jcmLWPRk5NlZyYK1i0gX
	 yRKj9p0Ze+SgAgm48AAYkwutEP9iRegbU65t1p3qVIqxkCO561Wst4y+cfp55RVMRSudu
	 4FAQRG9i4GqNeppZvB4tljDCMfUjHHsxpD2K8NJFA5qQlCylLGGu89fEpqCMdT6NPM+19
	 XqffDnGp/XTEUhD0S9cvEm4KBcQgLyKAq57Ri/8AkILQ3zhl60UVzDWe1+h9xNgGEzxmm
	 VWGTtXu/aRfP3qBAdvCyoo3/GgrGf+GMfpKuU0u2Tcz0gZDlxamy9xcZaMZ/d6j4Xuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uisYL6qg6TjgH3MVe1vrYB4RhIZX8jm22pm6OxGO7Wg=;
	b=2hHKzasxfSQjT5bEd3r+nqodIc700PLyTfOz4qn8LGn9ZvCCMb0I0q2BysKnoD5g6daJ
	 A53CG6Po/dbEE76iLwxtd9+pJGH2qRhueB9X6uwmXbBct6SNkA1SKZYdtpmHPy2riZxwf
	 0i4D61wXcIeHN+bTaogBhA2pSyJuUuX7vokf3zJA0QHAf9KC68xCQ0xJou8ON3mw1kaXS
	 vUqMIXMbSeyhwS7bYtj+bGmclMIe1r9QBRhv0kJIaubDyc3sLAkTNWa+b57lR4havjOzZ
	 jttHXAYX4DJAWW1WN63lqzCLI4gzcYTtyZRQVqmvONOfQ2GOhqZJVqfS2Op5qhtxnVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqiU7Hxv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857DF606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqiU7Hxv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF3481F00936;
	Mon, 14 Dec 2026 01:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212674;
	bh=uisYL6qg6TjgH3MVe1vrYB4RhIZX8jm22pm6OxGO7Wg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nqiU7Hxv2iFFM4CynG3+PxgS92wEoxCTfca1Kzad9/tNNonEKUhz+/i726f+BK9U0
	 ViyRpFdY6UenUdxg9+wNZuYNnGgMESpHzNoH3vfxUeBNAPA6YX40IEBUpYtjDi+Cqm
	 J5RLD/LsD8toswyu6skvlaF2nKymORlyDKXeel2cax6VIkpgicho9XOlerLac0gug/
	 3bWiqfTJGQprnbeXunBxAGeVI2oZP+TPDg9UvUt/sZ0IY8i1LwG+ezSH6jTjZADxsS
	 pf7MHrZKE+RP9kQW5YrU8iyWc8dqK3kgyGhtZ/AgVskvjJvha+7qdyrWe/kH+/KO9x
	 Ve826+ZqW2gnQ==
Message-ID: <sashiko-outbox-267612@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/23] ASoC: soc-card: move
 snd_soc_[un]register_card() to soc-card.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87fqw0bq7a.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
 <87fqw0bq7a.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 14 Dec 2026 01:44:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: moving card registration drops kernel-doc API entries
- [Low] ASoC: snd_soc_card_bind_call() left non-static with unused
  prototype
--

commit 88908d4ee41fc3110ecaaa411e3c6b1af0d35783
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: move snd_soc_[un]register_card() to soc-card.c

This commit moves snd_soc_register_card() and snd_soc_unregister_card() from
sound/soc/soc-core.c to sound/soc/soc-card.c and relocates their declaratio=
ns
in include/sound/soc.h.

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
Does moving snd_soc_register_card() and snd_soc_unregister_card() out of
sound/soc/soc-core.c drop both functions from the generated ALSA driver API
documentation?

Documentation/sound/kernel-api/alsa-driver-api.rst pulls kernel-doc from
sound/soc/soc-core.c, but has no kernel-doc directive for
sound/soc/soc-card.c.

[ ... ]

> +	guard(mutex)(&client_mutex);
> +
> +	return snd_soc_card_bind_call(card);
> +}

[Severity: Low]
Can snd_soc_card_bind_call() now be made static in sound/soc/soc-card.c,
with its prototype removed from sound/soc/soc-internal.h?  With
snd_soc_register_card() moved here, its only callers are
snd_soc_card_rebind() and snd_soc_register_card() in this file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zeu8bqc0.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D14
