Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395834;
	b=aRoFzZYKBMrs0NHopehcNTm3yAckaUwpjjrEZD7OepwsJLojo4qJ65BVbjmqFIVVIh24
	 v0n8WpOn5xeWgbyfteDTjJ/R6b9I/xSgoodsLVX1Kb0aK/sZZzrGY67ItxJ8QfsO0O/Pz
	 0elnUDea3fHlLaNSXwRP29q4Fh8R+DmnQHWiY+53rXD8lJtdhH+CpltdTupWBxT5nm2N6
	 MfzfqGZFvcLJAZUcOh6MiUP0egBlJtwjgImeykoyMqK8X2m2COIkc8N/UhLpwof/l2+9p
	 oXbDjJ9jQfU/7xjuReNGz/hmR2Vml9347XEl5iEEFEzJ2COEvNGy62BhRprnlpS5ycA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395834;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tE6NKf9tSNMcmb+dwPQKO4V7RRES7U7HDFFbjsvTy8I=;
	b=styN6Jj48Om+KwxzxTXV7Ka4OH7IgAbK89SUt+g4qxGOB5g8RW7nXyIz8roWZeht+l9e
	 jcceoTzSlCC+hpnhfV9GrWl0JhDJEZNukweiaQB8JOd063w748tbbM/7qOARpVr6lJXsG
	 c/eFquzyULeJPcYphiuN90B8j3IBp1S/jnIL7e8qbXEXLbmrhupHDHjMrPKA/2+/jqmwY
	 8hsAnGitin821rYj5NV70D9w9kRPJO4aUmzUDFXE8mIDJBSuCuWGsUcgk+7SSHwhtuy5B
	 9WLn4sJqZpAmcDC9mY3FNdfy/UTdWNKI6bkHMEpQ5Kkx7xz8gjgGVVIJUdXZlJy+rZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQwfBCiQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AE8606A32F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQwfBCiQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D1F1F0156A;
	Wed, 16 Dec 2026 04:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395833;
	bh=tE6NKf9tSNMcmb+dwPQKO4V7RRES7U7HDFFbjsvTy8I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YQwfBCiQ71ke3KJAd5vCLKnLRyOnELW++/Qioxf8IfwOIeTZX/rYQiLlWLKL9mwJa
	 ZLgYL38MiybjE1mVNrYVX4sZiXqyVqfb3kTmy5KPiTHcqk8skdkaZ7vzb6ucNlYK3C
	 gZZDXITi/nfbG5vQdgU6ieAlr1PX3f+2aAUHqU7q+A2wCfhB4TEzzG0XzOlZwJB9q2
	 i5lBdks33Nn45wKDYt7UV4M8C3xS49+bWxABRMkaSMluVgbFA174/vsxKyUpniQMWz
	 mWDwWtAQ+trNcQ2j7vlKXqRD2MfVSlxaV3PkUTXpu/P21k7Am8ZmlxtPDCCzqDdH/5
	 isxNJG8znKgbg==
Message-ID: <sashiko-outbox-272088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 19/26] ASoC: soc-card: add
 snd_soc_card_driver_of_parse_aux_devs()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <874icdzwfx.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <874icdzwfx.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Wed, 16 Dec 2026 04:37:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: mid-loop of_node leak in
  snd_soc_card_driver_of_parse_aux_devs()
- [Medium] ASoC: unmanaged of_node refs in
  snd_soc_card_driver_of_parse_aux_devs()
- [Low] ASoC: duplicated aux_devs parsing in
  snd_soc_card_driver_of_parse_aux_devs()
--

commit 40d4a49afb4c09057846cc30b4ff438ac1b8e2bd
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_driver_of_parse_aux_devs()

This commit adds snd_soc_card_driver_of_parse_aux_devs() to parse
auxiliary devices from Device Tree into struct snd_soc_card_driver,
preparing for encapsulating struct snd_soc_card.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 92c5d7329007b..a31f5e7934c75 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1889,6 +1889,41 @@ int snd_soc_card_of_parse_audio_routing(struct snd=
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
> +			return -EINVAL;
> +	}

[Severity: Medium]
Does this leak struct device_node references and leave card_driver
partially populated if of_parse_phandle() fails after the first entry?

Returning -EINVAL mid-loop skips of_node_put() on earlier entries and
leaves card_driver->aux_dev and card_driver->num_aux_devs set to an
incomplete array.

Populating the local aux array first, putting earlier references on error,
and assigning card_driver fields only after the loop succeeds would avoid
both issues.

> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_aux_devs);

[Severity: Medium]
What releases the of_parse_phandle() references acquired on
aux->dlc.of_node?

While the aux array is devm-allocated, neither snd_soc_card_aux_unbind()
nor snd_soc_card_unregister() calls of_node_put() on aux->dlc.of_node.  A
caller relying on devm teardown will leak those struct device_node
references on -EPROBE_DEFER, probe failure, or driver unbind.

Registering a devm_add_action_or_reset() callback to put the parsed nodes
would match the devm-managed lifetime of the other
snd_soc_card_driver_of_parse_*() helpers.

> +
> +/* REMOVE ME */
>  int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char=
 *propname)
>  {
>  	struct device_node *node =3D card->dev->of_node;

[Severity: Low]
Can snd_soc_card_driver_of_parse_aux_devs() and
snd_soc_card_of_parse_aux_devs() share a static helper instead of
duplicating the parsing logic?

Both functions coexist while existing callers are migrated, so a shared
helper taking the device, property name, and output pointers would keep
fixes in one place during the transition.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D19
