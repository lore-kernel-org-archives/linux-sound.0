Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945584;
	b=FHM9cHWcWlvLGNqNFHMyhWtSsBY+WBoTytO/+fCgomVib1cmIePo27VgOq/HVjLM1jQl
	 8KSgbw07WP28nVfh6L85wtDflFK2FCs3qbyt8NNCyAEzB5xAHW7VoXkNkJTKAqxVKLV/0
	 ITkcRcPU9k8jXlCvNqOUjHlbMEpLQgYYH2CHD6eW+m3Ab7iN1ajntVlu8lHdHp3nnbP1P
	 Y165In8F10pk+ldDmQ+4Q1NdTX5By7gc3PbUf/LHYAUO7zfEmuZ0DX68q5QXjwV3cBUXl
	 /tCUCNPMBGlviTuDgEgc9On0taOAHcDLpr0zP+RwEQ2uiWTWWPzFlscBzu3PDAKKyCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945584;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9FvFRqURZkc3APOnPYA2E4TsAXfTf0UsF4AfgZItlvU=;
	b=cg90Bm74oaL8OQEobZHRzYRoKjhGmnLlHIp0xBp2M3PhJZ0qbmqSjJWmh1VuwN3U2N8b
	 rGBDqD7L/KkA2Rc7dLvoRuKa7wcfeteQuIEi4WrbXeAyiy+Xoq3D884JQQL3tv6jzUWjB
	 j4qKdog+abRj+rMnZ/5gHgXEGdi2V9ylOnErSEPUGpXPY9270AV7kyJycFDbfNIixjN2n
	 HM9cAE01i4BTtk4GpC9bV2b+d3B7fIXJ+2AtPWRb3X9ClZAEf0xefjU/G+nfbpnSqzNuD
	 qH8DFIzLjdYkBN0gnmPWRbiodoLlcANDJnLu4P+plO1o8ipa/8y06M+n633IYfWdLCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Irvcse6x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB26D606A31A
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 13:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Irvcse6x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B502B1F000D9;
	Tue, 22 Dec 2026 13:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945583;
	bh=9FvFRqURZkc3APOnPYA2E4TsAXfTf0UsF4AfgZItlvU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Irvcse6xJHVGFevTW7nwqEax/SnWLAJ6T4mAWlvwdk6kcWqPsbhv+CIxvGlWGqlVy
	 ViOGUJ3T27DdBFAUABNxeS8LzyidfikklJQj2DijkxNBhlxK9QKC4G060/VvNaQzuu
	 QO0YjXuMO8MkrZdOkXqY59ts0DKau1PpWAhPp6P96wgk24f851warrsctYFrHhOavz
	 EwvjqHxbO1ywKMPKOsoRd8Vr0KXb1Cgy/693DRtPP0pDWY0dYGO0848MpZyb/M8uI0
	 5d52x55nd9SK5gddTpGnPsyEXgXkdG+fU9vUg4vqItSPvSmaYvVCBWy5A3qo5zbYLs
	 jPftpSesBkj0Q==
Message-ID: <sashiko-outbox-284377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: rt5670: Clear the jack GPIO descriptor after
 freeing it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yige Jiang" <yigejiang86@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <rc-900-20261201-vc-375-a6da6f765537@gmail.com>
References: <rc-900-20261201-vc-375-a6da6f765537@gmail.com>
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
Date: Tue, 22 Dec 2026 13:19:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: clear and guard desc in jack_free_gpios() instead of
  rt5670_remove()
--

commit afa6b80e2eae209d776fe642e9c3b61eb848f92e
Author: Yige Jiang <yigejiang86@gmail.com>

ASoC: rt5670: Clear the jack GPIO descriptor after freeing it

This commit clears rt5670->hp_gpio.desc in rt5670_remove() after calling
snd_soc_jack_free_gpios() so the freed GPIO descriptor is not reused or
put again on card rebind or devres teardown.

> diff --git a/sound/soc/codecs/rt5670.c b/sound/soc/codecs/rt5670.c
> index c34e7c590c859..17484b4f0fdff 100644
> --- a/sound/soc/codecs/rt5670.c
> +++ b/sound/soc/codecs/rt5670.c
> @@ -2761,6 +2761,7 @@ static void rt5670_remove(struct snd_soc_component =
*component)
> =20
>  	regmap_write(rt5670->regmap, RT5670_RESET, 0);
>  	snd_soc_jack_free_gpios(rt5670->jack, 1, &rt5670->hp_gpio);
> +	rt5670->hp_gpio.desc =3D NULL;
>  }
> =20
>  #ifdef CONFIG_PM

[Severity: Low]
Should this guard and clear gpios[i].desc in jack_free_gpios() instead of
clearing hp_gpio.desc here?

When cht-bsw-rt5672 is unbound, devres_release_all() runs rt5670_remove()
before jack_devres_free_gpios().  Because jack_free_gpios() does not check
for !gpios[i].desc, that second pass calls gpiod_unexport(NULL), emitting
a new "gpiod_unexport: invalid GPIO" warning under CONFIG_GPIO_SYSFS=3Dy.

It also runs redundant teardown calls such as
free_irq((unsigned int)-EINVAL, ...).  In addition, desc is a private
field of struct snd_soc_jack_gpio, and clearing it only here leaves other
persistent-struct callers such as byt_rt5640_exit() unfixed.

Skipping !gpios[i].desc and clearing gpios[i].desc =3D NULL after
gpiod_put() in jack_free_gpios() would avoid the warning and fix all
callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/rc-900-20261201-vc-=
375-a6da6f765537@gmail.com?part=3D1
