Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057898;
	b=ldJ8u+trUDE0gPDWi4vsvrIuMKMT6qIr78rADBQ5HCSxDKpJ+JwtjtjP9+NpTQ89LeRb
	 dJ/EQo6adA6sarxMlHcEuzCyOxvXEIcYr2B1h8SanOT4AmvDor0TxPtiYPxush0nEXNhC
	 dmqBbXJx58txFwUwLeIP3pvo2B//fnNlARSOMlr3iYKpkl3R2lU9ke1zVoEgmAQNXK/uh
	 f/K4twNwKUiespsY8A3W9vaGhhaHmeLz3CxZjgWJGSWEFptQT4glwc2KfQuSdWi9t6jqM
	 jSBWyjxjwEqfdIz/1kHVqtU5OFq1sx7CB34TrpGDqFo9mQUJjKBRV40hdn/9txTwzfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057898;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hgkgksR/jjY6aq+mgtvji+LhpGXDxringnWiGFqIIC4=;
	b=kSnMraXUpFBa5WUrbx7gZkJMdP9njTGAYcFSMcEXpK1SgSD5/J1cuvikhkmMS9dJgntX
	 tUh125wKQ7vWCBpV3saxtb4Ms/wGRosUUEZOcrWq4v6Cr6KEoAWVQV6z1Kp7K96tDZKB9
	 gnlx/PJxjmpAShpLot6Q3mFHiucAktyNxDzl2/7I/OYbagfwTvnR40tH1mGMqYL278iCV
	 dgm6aTN0PZCFZlGxXUnGf7eKTYrL24pGbEwLZpWwKcYqJdxZxBQJJRURR/TTpSpK4yDKM
	 dbN5bsmVqB26k3XGY0fZc2oteashpcOw4Pk75fNgGEdLMa+zimnSOF/ZCjzu8XBEC2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3EkxmIk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA88606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3EkxmIk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED3471F00898;
	Mon, 30 Nov 2026 16:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057898;
	bh=hgkgksR/jjY6aq+mgtvji+LhpGXDxringnWiGFqIIC4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C3EkxmIkBzE7HoWpt/qkTTmEkf4bBm18PolgwX7u7HtZd+8+6eAHdxu5vj8NWv+rO
	 ZG6Exh+66g3FuVn9uQMi7tCoeKu6qF3SHsRJkCFeJhBG06usBvC2pRGXBki8V8h6DZ
	 SJTvnNhraFWrUGV/fSdWTR0zzUyxQ1k2INh3Sb8Xo8ODILmXv2dsZ2yTVHfqlEj1f+
	 0HN1JKQtr+95tc+qeNLRAchUkhLwNH/Te0Ctj70UNZzSkluIpYvex8/D5ncOsRTNYI
	 QHfElch0O6zdaeLeWcaxmULIwG7hBZ8Jp5fsnS0OrcZc5omLR+pcvrIq6Usdd56Col
	 JZbQqNpuF/5jA==
Message-ID: <sashiko-outbox-241647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 20/21] ALSA: mixer_audient: Unify
 snd_audient_*_set/get functions for different types
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261130164428.2930348-21-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
 <20261130164428.2930348-21-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 16:58:17 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: mixer_audient: uninitialized val in snd_ctl_audient_set()
  switch
--

commit 4abc782de52043b060d1618152c45283edf3064d
Author: Christian Ruppert <arc@gmx.li>

ALSA: mixer_audient: Unify snd_audient_*_set/get functions for different ty=
pes

This commit merges the type-specific boolean, integer, and enumerated
kcontrol get/set callbacks into unified snd_ctl_audient_get() and
snd_ctl_audient_set() functions.

> diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
> index 62f87283485d0..cc33ccf83c1c2 100644
> --- a/sound/usb/mixer_audient.c
> +++ b/sound/usb/mixer_audient.c

[ ... ]

> @@ -957,11 +843,25 @@ static int snd_ctl_audient_enum_set(struct snd_kcon=
trol *kctl,
>  	guard(mutex)(&mixer->lock);
> =20
>  	for (i =3D 0; i < hwchan; i++) {
> -		const unsigned int item =3D ctl_val->value.enumerated.item[i];
> +		u32 val;
>  		int ret;
> =20
> -		ret =3D snd_audient_raw_set_one(elem, ctype, base + i,
> -					      e->values[item], false);
> +		switch (ctype->type) {
> +		case SNDRV_CTL_ELEM_TYPE_BOOLEAN:
> +			val =3D v->integer.value[i] ? ctype->max.integer
> +						  : ctype->min.integer;
> +			break;
> +		case SNDRV_CTL_ELEM_TYPE_INTEGER:
> +			val =3D snd_audient_int_from_ctl(ctype,
> +						       v->integer.value[i]);
> +			break;
> +		case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
> +			val =3D e->values[v->enumerated.item[i]];
> +			break;
> +		}
> +
> +		ret =3D snd_audient_raw_set_one(elem, ctype, base + i, val,
> +					      false);

[Severity: Low]
Can val be passed uninitialized to snd_audient_raw_set_one() here?

Because ctype->type is snd_ctl_elem_type_t (typedef int) and this switch
has no default branch, the compiler cannot tell that the three cases cover
all entries in snd_audient_ctypes[], which triggers a
-Wmaybe-uninitialized warning (and fails the build under CONFIG_WERROR=3Dy).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130164428.2930=
348-1-mrwillporter@gmail.com?part=3D20
