Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395324;
	b=zru/bqEPVFG7szs8Rx8LXeAWPzHQ9Nd/qf9f78s2ABbgWaXrWSY+Fmrm9QjMCvGgHvnJ
	 cwNV+NzktLxcThyj7fPcOdsajHbPQPJD7P9jzExoh4K4g1lNxHeTMZwXGVpDj5RYaxVs/
	 tMahE0XLz9eHCKyd6SBl9bxrOiQTo8o6Tj4ViISmDvdED+e8q47Ov6cR2ssKPmzg1L8MN
	 KlykFpARZp5NBuEFHqfNB9a1OV3t2yxHbdaMSiPuF6ZW8KPrmVTK3buOSbht16fdjB7w8
	 JYJ5YY06qsD5mpwih+YckLlapsFXPVyrcistYT5osHUjH4rDs5Er+hHt4Hoa+CK6oww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395324;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N91LnmJd4kre+LYaNk+vPWA81qOhTTBLpaQHg+BQ4hk=;
	b=ZznNN378V+OKAvNpZyD31HPeZzf/8WmkIuQKnbMa3N1lfdzRoVfiGHsLUF/ZSd562mlW
	 c2tnFgioibwynwwbVGg55U5YgG7n4RNwHhkQHUZr8y0V1whCTEU/WORekQuTHcG0yTtbF
	 htABZqBAUil9ut1pIKKRcvZhxnC+foowOeGvtTafJ+NlaphsAMknxtBdv92mUfdoz0QZ1
	 9hIfhJkg206Sgm0bfxfiZUr2WysL0K2omh6Lap4xwPyNxk4h1JgDYGlwi/zCFKz3Za0aI
	 7lCetT6KYYl/jlpFOibZTaBStyLB+CFZTltx6uSFcsQyHitk89CbWpqLOkqmpfEsIZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQKMAtTM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C707F606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQKMAtTM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 470021F01562;
	Wed, 16 Dec 2026 04:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395324;
	bh=N91LnmJd4kre+LYaNk+vPWA81qOhTTBLpaQHg+BQ4hk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MQKMAtTMyUo5Hh2JRiOs4iiMAj6SnB92ND1Wyj77Imh2x00noIefzGAXTuwgoLqm3
	 9dgQa798A0kYLBwoCAB8m4OrtDjTYuYSQv8zEZelJGfbK2NaDhJk34xKFqrXEB8V9y
	 mT4ZuabOxUJ1bFMZsU4B15WYHK+0HLuWho02/cE4YvQolOxcuzGNFQL2Rl2JlrmTGu
	 C6lXdEaCH2rd7ZNl8B8GZqvmJJabC3Ar4k820gh7PhnNykongMd3AExwpSOciKMgB4
	 quYk3KDM8lEojysK3CSTeKHeUu6cYDBSse3mp4fRxGSoZBQzrZElLOsj2kqFPyadIz
	 M6KZ0DMnp4pSQ==
Message-ID: <sashiko-outbox-272065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/26] ASoC: soc-card: add soc_card_to_snd_card()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87ld5pzwig.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87ld5pzwig.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Wed, 16 Dec 2026 04:28:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-card: commit log omits snd_ prefix in
  snd_soc_card_to_snd_card()
--

commit 452e7fd4cfafe41ec47ab4954969344902f31858
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

> ASoC: soc-card: add soc_card_to_snd_card()
>
> struct snd_soc_card will be capsuled soon, its member will not be
> able to access from non soc-card.c.
>
> This patch adds soc_card_to_snd_card() to get card->snd_card.
>
> Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

[Severity: Low]
Both the subject and body name the helper soc_card_to_snd_card(), while
the patch declares and exports snd_soc_card_to_snd_card().  Should the
commit message use the full snd_soc_card_to_snd_card() name so symbol
searches in git log match?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D7
