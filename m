Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212605;
	b=dcXuWK226WvICV/wr4w5A8qmrl3uHgkZJMp8JkzuhX6Bqecasxli3HZOZDWi1YSgURyj
	 hT+KVN+cNUe/btoPJo/EKIaSFFQcTmr/hD98Dgqq3MFvTRvwbEY0/C+vlmKilaOhuj0Kt
	 5RhIxXT0DFisWli8x8RMHUR8hDrB46/EtcPkyuQ99N5ISDjgXWzPwwuCvf36cubqjXFG+
	 YS5c3WLyHjjCep/CMi15JGdQYz7hcdTWyT8mz6l1IuheT14mIfKhA+7LgLJSRKTF8HIHR
	 Sn1JSPpCOZhOAsdQq7SZOUgKlaYJ2TGeTH8H+/jlefbJKPCL4SxmV7dK6EtPltsFk/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212605;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BfyxvUsGMmxdaJ8AZRkmx9/tpPIeZXfF6WVsBhdjcDk=;
	b=FhI1Gz/DiwkrrpYkn/z27da0nLA73R1KVtoxOGlNehPXu8FQhu4T+HiWKybMwqFH1mU6
	 XLPvbAwwG6nbTiKsNerbv6aYvO8PHfFIGrFDIyeUpPl/GFmbHnMhcRxCMApSodU//E/te
	 RGzFHCxJz5qfdnIbAGv8z+b/oIqtQtplNkgzWiDRI5G4TMCzq6Wj+cLme5qgYPw3YkPvH
	 SJ110AKYo+DTjJtpoA/V1CgRo/V4d7t38nBeZ18lhyV9Mt1fPC9M3pkSfuhPcG2vtzqEt
	 kuCR4kHn2stTa8wciQSJmvUvB6jjholwWxqJ4Q/o4LYDxCqvEVLq7Hz8kVDA3G2F9zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCVfJFui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D30F606A327
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCVfJFui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB28D1F01563;
	Mon, 14 Dec 2026 01:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212605;
	bh=BfyxvUsGMmxdaJ8AZRkmx9/tpPIeZXfF6WVsBhdjcDk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gCVfJFuiiquPhu9Ft/KoHJEqanQTdQDQQwnWxJK7Zhm4zAwfj19PBclzOJZ7e0E50
	 HwGLk9N/gw3LiT3XxdaJuu0C8j3c4KQ/Pdgw/lR/F4RAku6zjfUqAhGEFyaGQxLVm5
	 VIBEeQ7jjA13a3Dn8qYS+C2dDJgA33xE1+dEsToiU2oAo+D9XczMJRtBNoR+PDAvn9
	 N9xQ8SQ05yKr65G39Dip79fu6AlaJTQ7V2qy6XF7wafJvVpNGdLsKA9464tdRRYmdX
	 O2RvW8UdE3AG5BejbGWagBWR8uEOybi5QkUoyrhwMGKfSbc4+vXZJ+kUM4SGk4AVUx
	 3RVENbF5yMBkg==
Message-ID: <sashiko-outbox-267608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/23] ASoC: soc-card: move snd_soc_card_mutex_xxx()
 to soc-card.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87tskgbq9t.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
 <87tskgbq9t.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 14 Dec 2026 01:43:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: enum snd_soc_card_subclass left exposed in public
  soc-card.h
- [Low] ASoC: snd_soc_card_mutex_lock_root() exposed despite single
  local caller
--

commit 63f50d9218221ea7402d1acb1f60843acc12ad5e
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: move snd_soc_card_mutex_xxx() to soc-card.c

This commit moves snd_soc_card_mutex_lock_root(), snd_soc_card_mutex_lock(),
and snd_soc_card_mutex_unlock() from inline helpers in
include/sound/soc-card.h to sound/soc/soc-card.c, declaring them in
sound/soc/soc-internal.h.

> diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
> index ce2b8653f67d3..8dd1abcca8016 100644
> --- a/include/sound/soc-card.h
> +++ b/include/sound/soc-card.h
> @@ -13,21 +13,6 @@ enum snd_soc_card_subclass {
>  	SND_SOC_CARD_CLASS_RUNTIME	=3D 1,
>  };
> =20
> -static inline void snd_soc_card_mutex_lock_root(struct snd_soc_card *car=
d)
> -{
> -	mutex_lock_nested(&card->mutex, SND_SOC_CARD_CLASS_ROOT);
> -}
> -
> -static inline void snd_soc_card_mutex_lock(struct snd_soc_card *card)
> -{
> -	mutex_lock_nested(&card->mutex, SND_SOC_CARD_CLASS_RUNTIME);
> -}

[Severity: Low]
Can enum snd_soc_card_subclass also be moved into sound/soc/soc-card.c?
With the inline mutex helpers moved out of this header,
SND_SOC_CARD_CLASS_ROOT and SND_SOC_CARD_CLASS_RUNTIME have no remaining
users outside sound/soc/soc-card.c.

[ ... ]

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index e858e91aee404..80e70823383cf 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1131,3 +1131,18 @@ int snd_soc_card_bind_call(struct snd_soc_card *ca=
rd)
>  		return devm_snd_soc_card_bind(card->devres_dev, card);
>  	return snd_soc_card_bind(card);
>  }
> +
> +void snd_soc_card_mutex_lock_root(struct snd_soc_card *card)
> +{
> +	mutex_lock_nested(&card->mutex, SND_SOC_CARD_CLASS_ROOT);
> +}

[Severity: Low]
Can snd_soc_card_mutex_lock_root() be made static in sound/soc/soc-card.c
and dropped from sound/soc/soc-internal.h?  Its only caller in the tree is
snd_soc_card_bind() in this file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zeu8bqc0.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D4
