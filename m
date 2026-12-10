Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881657;
	b=hu99S4CPInRqwIDBsnAvdlzI5xyMyp5bT/9E7CAD+vflvBlzGxsnb6T+49pj4nk8cX/k
	 s8UJ1i5bbhbD6mJPCuyMmk5MrM/bNv5qw0Mbty8p/d8Lo6oen1Ftw9H+4VMTJfwn0kA+M
	 DzHLImJ+H1PJMbgV4vshceBvwsTUWaXCRmLyv3OhX3PtRMsYWzD0rtahHtWKKRuspddOh
	 gyHlJ3nygZWrx3JV00xq4ZgypJZ1JHB4QleZJn3B3de6bDG5g6CnJa2k7+iWvgfzMYZPX
	 YJMhAkt3H8BSQ+CoN8kejlxM4XlGLnyPQMIhrIGwu0MWLVEmxe1ssbLnSkZK/6D2TnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881657;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5E6KEEVEIi+NnLs70N16mCUC7lI1OI36M2Z0wIJB86k=;
	b=gSDBYhJfB70OItN+RNZCduU2ENR1mIuWhptQ5oPjine4V5ZuRHctlUmRZEp/EFVQ6hhj
	 4LgEo5XXjfofOfT1zFC4yhCdsKgxtiHU/GFsedgQhwLpsn56WI/UeORIIVdM0SKjagAFk
	 H9yJG2OG4DR804M7g16cDLmKeO8d0UniqZA710np8hIr9N8gwPPGaPpXnJSHDbQQM9kwW
	 GPRlxu89iUMqKDziIi+cEsccuqzWW0ftloyHSBlkhvDEbiylxd+M8XfmjTg1WyWi7bo+U
	 tbMAX/wAIXGxtrM9Iz3rtx7zo+RhSE2vzoqkvEzarBfbePNJlRT/z54C4Y3ZRJUQoGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKVo0HZN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03443606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKVo0HZN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8145B1F0092B;
	Thu, 10 Dec 2026 05:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796881656;
	bh=5E6KEEVEIi+NnLs70N16mCUC7lI1OI36M2Z0wIJB86k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dKVo0HZNfH20AEU03ULFGOElgP33YtgNI9XwK1M1NY/miVzXmDEukFLc53V5xOPqb
	 xqyvA/6B3KHGeB64LVdiT+ynjPi7SJyWQryzLouiPfUmDzgUhbekBAeXUe4VDO6HKm
	 hmNJMVxAZGWiQAMx5g6M58W8mDpE/tDxIHyZcZQJcEYXgg8nLeLmAzcloxQTEmVmfH
	 ujT7hzxK7fqiPuk5paWJKtDw7xGzrJJ16I9FQlbeaqLzFBGpmj0FCpVjIq2pktcxpL
	 cSK8dPiNvcnvBCxy/i+W9v0rcEbCWEI1IRUFh2U2rZhC6QysUha0JnKwgApK/BFkoi
	 fHYWEBAnA5Ohg==
Message-ID: <sashiko-outbox-260276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 22/23] ASoC: soc-card: move devm_snd_soc_register_card()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <871p7p4s47.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
 <871p7p4s47.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Thu, 10 Dec 2026 05:47:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: dangling kernel-doc reference to deleted
  sound/soc/soc-devres.c
--

commit d8e89abaa37bd2895953bf578a36072ab3fcd48a
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: move devm_snd_soc_register_card()

This commit moves devm_snd_soc_register_card() from sound/soc/soc-devres.c
to sound/soc/soc-card.c, moves its declaration to include/sound/soc-card.h,
and removes sound/soc/soc-devres.c.

> diff --git a/sound/soc/soc-devres.c b/sound/soc/soc-devres.c
> deleted file mode 100644
> index 431bb366468ac..0000000000000
> --- a/sound/soc/soc-devres.c
> +++ /dev/null
> @@ -1,25 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0+
> -//
> -// soc-devres.c  --  ALSA SoC Audio Layer devres functions
> -//
> -// Copyright (C) 2013 Linaro Ltd
> -
> -#include <linux/module.h>
> -#include <linux/moduleparam.h>
> -#include <sound/soc.h>
> -#include <sound/dmaengine_pcm.h>
> -
> -/**
> - * devm_snd_soc_register_card - resource managed card registration
> - * @dev: Device used to manage card
> - * @card: Card to register
> - *
> - * Register a card with automatic unregistration when the device is
> - * unregistered.
> - */
> -int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *=
card)
> -{
> -	card->devres_dev =3D dev;
> -	return snd_soc_register_card(card);
> -}
> -EXPORT_SYMBOL_GPL(devm_snd_soc_register_card);

[Severity: Low]
Does deleting sound/soc/soc-devres.c break kernel-doc builds?

Documentation/sound/kernel-api/alsa-driver-api.rst still references
sound/soc/soc-devres.c under ASoC Core API, so make htmldocs will report
a missing file and omit devm_snd_soc_register_card() from the generated
API docs.  Replacing that entry with sound/soc/soc-card.c fixes both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87wlph4s6p.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D22
