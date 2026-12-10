Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881698;
	b=xi+9sWB/+XhL/eEAUCcnIzPYzZKXtmXGDAR3wWg4s4H7kqvpppjMHlzUqIULWtLLy0bu
	 w4IxkKQOg/sa4BmnzvkQPrcxV6ls67L5K6tcrYKlZOqScIkSeaJy/IWeoZw+ZGqp059TH
	 OSN9ADzTaE9ozU3j6tkizilN0CMq5iA/CrgyLDEOjaf/458mgkN3GlahS1cV9utuwNxFk
	 6oOGlaSDfajKJ1pBIbyCQ1jXhCxdIIQnkJz2Pd6i1acSgm6XTz+6gmjXpbYT4x8t5WagG
	 vJZoPsuS17iIuqIqlk8VgoMKurSXTVRNBkZvCmORv4/CluAQ3xDEMeKEIO6dFHA0j6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w1qE+M07uxtuvKbAysvE7L2OtzKYSF0+gF7BSbddb74=;
	b=fK22oOYv7onWROMrKAsi94J2WF9iaKjXnb4D+XsQ3V8oZ4aXqwG6w9tmd2PojwWUs/Wy
	 c5VYSZ2VevWAvH2PYdbuKjLH70WIxFsyppMNAqWkO1Hig6tdv5z3MBd3O5Q7pG4yfFj9O
	 u+OHNpfsx5Us8iBsyE+QOT0K8Y77nFYJlmFYIQhk8Oej5wq+j10wK83LYQMrzvcyrpyul
	 alJ5Bhd4x8FJU18WTA5ZGH1b3X7Cdb0J1jPHAMwNhmhE5KRwCBexyOUD8PC3HTu6u/WsP
	 mP1HzCUcMLABdto2A3ghBm12GYd9QICDDvcniIkByhrD1IVZu6aqBzZbtO1UWK0eObQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWDLlCCg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0E4606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWDLlCCg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 337FE1F0092B;
	Thu, 10 Dec 2026 05:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796881698;
	bh=w1qE+M07uxtuvKbAysvE7L2OtzKYSF0+gF7BSbddb74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZWDLlCCgzhtKucbm+rMfRcEFpgiQgQeT+h8sRfirUVZXRYCsiI9uDuC90Y6IhkYmH
	 bGoSeGuia+I+RI0Tbl0OGJWpsvpguKrCAhxNcy+HpoEFsd1hl5d2dGKz91n7MnlQAP
	 MRNcpaeD1YXodnign+bmuvS26O9NsVNHc9VtYkKI2QZYSiGtgCJmWWWZ1JxMYj819e
	 3F3TLVEg/rrrWSyDw9NgezeESo88rPkpleW922svwRg6ft9UQmThzE7KRvYvZK3Njq
	 DN5koUfgClczz7AUoCj25wE7ognfKED6G3Jt6rb3i0Yu77BSzwwl+kPOyzyz2jYANW
	 MT64OQiz5Z66g==
Message-ID: <sashiko-outbox-260277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/23] ASoC: soc-card: move soc_flush_all_delayed_work()
 to soc-card.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87fqw54s56.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
 <87fqw54s56.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Thu, 10 Dec 2026 05:48:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: stale declaration of snd_soc_flush_all_delayed_work() in
  soc-internal.h
--

commit e46315354849e41da4d2ca5f0cfbcc26a37b9e5f
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: move soc_flush_all_delayed_work() to soc-card.c

This commit moves snd_soc_flush_all_delayed_work() from soc-core.c to
soc-card.c, renames it to snd_soc_card_flush_all_delayed_work(), and updates
its callers.

> diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
> index 86a107c1af4f5..21308bb322681 100644
> --- a/sound/soc/soc-internal.h
> +++ b/sound/soc/soc-internal.h
> @@ -43,6 +43,7 @@ void snd_soc_card_mutex_unlock(struct snd_soc_card *car=
d);
>  void snd_soc_card_dpcm_mutex_lock(struct snd_soc_card *card);
>  void snd_soc_card_dpcm_mutex_unlock(struct snd_soc_card *card);
>  void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card);
> +void snd_soc_card_flush_all_delayed_work(struct snd_soc_card *card);

[Severity: Low]
Should the old declaration of snd_soc_flush_all_delayed_work() under the
"In soc-core" section of sound/soc/soc-internal.h also be removed?  The
function definition was removed from sound/soc/soc-core.c, leaving a
dangling declaration for a nonexistent symbol.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87wlph4s6p.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D12
