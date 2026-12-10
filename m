Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881584;
	b=kgSRQG6ZOZ3Wsli063q5FElFZiTyam2VCOcMWUmsJPlfatgxLK2QdJE1Fmvq5uORTuks
	 R/aQ3x9qbloJZM2u7enWBZqEnYxvpDbv7+FA1WQhunMCckg/kZ0zFNoOY3sDEeDByyoYN
	 GXYLJZnbc5I8H5+vfeonN86sI3lUMNqbV5vrC61qAkN/sxIfufzCLHwJrnZKr4VT6P2st
	 Rem0/eih21MM9neHHL95YeMsJV+QyKpa4e10vR3zswnBm3Fe0hDu3xpofwTiE8q5wlEA1
	 3ICrBPiIAPtS5IIQwtg+ptHM+QIPPI2MgGKnYCzM9FMV+AxeKfY4JFlQoqv8xgSupMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881584;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u2M0+TcoVVS/jsIhmv5D1iXDLfI2bLVQmZWrnWOVubw=;
	b=Me0PAcynkerUhUlktOsjoVXca4ROAYzYaGHcCUgCdp/HJZkPzufYTGw9qYpVBiBS/fnN
	 1hUjxenN3oeGoUoQ0AZKpHSKumUS1RyEfEjcHkM7MdypLId80NkMAB2WBtAzvGIe6fooa
	 Vncb+X/k0MDu35AxoCYrFaRj80SO2j2CsIJTLHZraf9tFQMQDhwZNOpfJb1S9Rs1GFHGW
	 CydRLxkJiLGLNM4a7/9h/kZvGp9V9A6VNUwQnO/Jyrr+z6X0eK8DaWYTkvyTVCFK4iS/M
	 QMti0k2475sb8Kp0Qt5mTUHzwMRTM1Y8RGN48A153E+erU4HI/gbwPdlKEuTTRsF8SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xau2ORwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DC4606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xau2ORwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ED9B1F00936;
	Thu, 10 Dec 2026 05:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796881584;
	bh=u2M0+TcoVVS/jsIhmv5D1iXDLfI2bLVQmZWrnWOVubw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xau2ORwvC+XPsAdl9+BEmW6GfgnRsZGkcU+KVJb0GjV4UfPsn2zjYKaCSzrZfCHjS
	 dcxfge3/1MPrz4OCKskK2X/7XRSuRyaG/0EeOAKMeEaVO/YbFTVojQ2sYM9NQ83uuD
	 FnPNRRBnJ2IpWBfp0M2DeOnxuJtZ+hZ/5qBjKl/LPF6z215m6HbESIGM9+2bI6TEkj
	 VpUy3axcUmdzaPc9LOvoanAfELpDID/einawai2329WxGg4yrxpDG9YHiB/vDDxuHg
	 PadRL5AZbthzge59OA8Q80gu9aAiq0qhgJtgdLxInxJbcNIelPrW/+vtc2MzvCNDk+
	 MRqPKcNUlQFiw==
Message-ID: <sashiko-outbox-260274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/23] ASoC: soc-card: move
 snd_soc_card_{set/get}_drvdata() to soc-card.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87ld5x4s5k.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
 <87ld5x4s5k.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Thu, 10 Dec 2026 05:46:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: commit message misnames snd_soc_card_set_priv() as
  attach_priv
--

commit 4f54c2983e451c92406de65063ac248303d8e39e
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: move snd_soc_card_{set/get}_drvdata() to soc-card.c

This commit renames struct snd_soc_card's drvdata member to priv, moves the
accessors into sound/soc/soc-card.c as snd_soc_card_set_priv() and
snd_soc_card_to_priv() with compatibility macros for the old names, and
updates direct drvdata users across ASoC machine drivers.

> It renames function name
>         - snd_soc_card_{set/get}_drvdata()
>         + snd_soc_card_{to/attach}_priv()

[Severity: Low]
Should this say snd_soc_card_{set/to}_priv()?  The patch actually defines
and exports snd_soc_card_set_priv() and snd_soc_card_to_priv() in
sound/soc/soc-card.c and include/sound/soc-card.h, with no
snd_soc_card_attach_priv() helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87wlph4s6p.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D8
