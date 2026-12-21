Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813865;
	b=McXb4LmQI1QDSa4u4ciB4y5AyqSVJ0iufyM4rv0rTTVfmFNw5SSgRIx4oufx8oufwZl5
	 M+TaY+7IPDmdaoZ0gKxClH2ywkAKS8NXfyjhyYOVugTmQqTLX3lH2g1SO+q5fxEkOoytw
	 pNWvh8FTp5e+q54RmmCXR5K1WUg0QlvHnHlBpHWb+W/Bn14MgHXHH3mkD3BA8No6C2AXr
	 MKjHYOFTdcBEV3Jly9kjsvWAqZatr9tMKUSmBrFu79x8OX3wn62byde5bZovrUBzHboNM
	 RbSUQEz3PHdQIcrRdDUbIE7w7rAK7GbzsxtukPyLCncoILX1I5Xoehf6oW6Hu0of9TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KOjoaA4sNgsLoP/yMd+XDkJ6KMNp3oir3NpOx2qQd9Q=;
	b=2/D78yAqkbppOPy63RIyZfh6smdc9SaAAOZxobx84tLpx4HFxt3914t4MuI5RPun+Nej
	 qjUE9wLt2lzO9vjKg6/LrsDdi04BWcFt5UCgec8rt/5KmwIQIK+XTBXgqrbTE4B8Aeodh
	 J+p29XqPoh1UZPLvF5cFLJ9MyFh4A49vKn1jTv5OG8+HYSKnbJb139cax0HnOJanTtnZU
	 /l03xANOzfC3f9epp6q9riT/gb4LSAIPPXIj/Ot7AbC2hKITGsZUSCYce5aTK28I89GhL
	 /kopXixBi/K3bhGjr9PO6mbB8PG63ti1V9Ss5kNfPLpCtNpkCO676yoRN7bJO7hqltA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B64dTTBw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F87606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B64dTTBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D7981F000E4;
	Mon, 21 Dec 2026 00:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813865;
	bh=KOjoaA4sNgsLoP/yMd+XDkJ6KMNp3oir3NpOx2qQd9Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B64dTTBwd28TwulZaeWbUiJVP3QSCxqoi/IqnyXaQL687jg5EGAjxqAfUA6GcPqRn
	 KVMrqomBu6Sw8vUHu95rFPvqo39fLAFeuinNwi1WwMR5NSTJPUptxHh+I8+7lN4IjV
	 6tuYEXCUNgb8uKvCX+9BiYiReyhrEjBkVCG/K0RAHa/g6bTK/aeYQABsQ1xB2TW9as
	 A3wr6lBiiw0mLOZgOejTj4IGX+nXAQREDhrLAA9ZN0KOIxIGyd0I7Ej+prJvzYy5S9
	 hpPZ/QPJy9VRXNymPo1m2qqnHH5VQv6Www1mEwtZp6pEV0O5WuFlmpkWcyEu7LtI3s
	 UDkklE7CSXaPw==
Message-ID: <sashiko-outbox-280770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/26] ASoC: soc-card: add
 snd_soc_card_to_dapm_stats()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87mrpzbhex.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
 <87mrpzbhex.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 21 Dec 2026 00:44:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-card: unexported snd_soc_card_to_dapm_stats() in
  public header
--

commit 0037ea1f532c6db534f5afed5acd98e11e6e7ae1
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_to_dapm_stats()

This commit adds the snd_soc_card_to_dapm_stats() accessor to retrieve
card->dapm_stats in preparation for encapsulating struct snd_soc_card.

> diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
> index 8b564bb9d75fb..e2033a36b597b 100644
> --- a/include/sound/soc-card.h
> +++ b/include/sound/soc-card.h
> @@ -96,6 +96,7 @@ struct snd_card *snd_soc_card_to_snd_card(struct snd_so=
c_card *card);
> =20
>  int snd_soc_card_is_instantiated(struct snd_soc_card *card);
>  struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *c=
ard);
> +struct snd_soc_dapm_stats *snd_soc_card_to_dapm_stats(struct snd_soc_car=
d *card);
>  void *snd_soc_card_to_priv(struct snd_soc_card *card);
>  void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
>  struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *car=
d,
> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 247d21ab53d31..88267ed689a3d 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -33,6 +33,11 @@ struct snd_soc_dapm_context *snd_soc_card_to_dapm(stru=
ct snd_soc_card *card)
>  }
>  EXPORT_SYMBOL_GPL(snd_soc_card_to_dapm);
> =20
> +struct snd_soc_dapm_stats *snd_soc_card_to_dapm_stats(struct snd_soc_car=
d *card)
> +{
> +	return &card->dapm_stats;
> +}
> +
>  void snd_soc_card_set_priv(struct snd_soc_card *card, void *data)
>  {
>  	card->priv =3D data;

[Severity: Low]
Should snd_soc_card_to_dapm_stats() be exported with EXPORT_SYMBOL_GPL(),
or declared in sound/soc/soc-internal.h instead?

Because it is exposed in include/sound/soc-card.h without an export, any
modular caller outside snd-soc-core with CONFIG_SND_SOC=3Dm fails at modpost
with an undefined symbol.  If it is core-internal only, its prototype
belongs in sound/soc/soc-internal.h like snd_soc_card_to_debugfs_root().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zetzbhgf.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D9
