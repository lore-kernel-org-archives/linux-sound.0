Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813628;
	b=zd+Mg6PmmXkJ+ZCp3El3vHumUGFGYVx4KiJkPGJHzPpG+Jy1enyCMkUNGVpAC0GnsY1A
	 9SJ+rGMyNR68qoKZ+FECYfnNfP+eJ9WHOYWUU2uD0Vq/RrkKMKDo2rJgoyO9IZLe87+3E
	 H8fEyURL8ON4n51ypDsH+VA26cGj2XlGWaKSjD8+MPgTacx51iAYmM6wTeOphhT/eg8r9
	 N+hL5S43eSXCw1btx5Wv3Fq19hV7EMcaLJajZ+XOmsRrt7wwmRwn/3bO2+c2c2vJpsAs8
	 BsU8J3lseW4W8GnUSzls/Igjeo3GmtRmT9yNFx9eHzZl7d+gCuNlVW53OGvI4se7TMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cBCl35UJPw9+qe3suyPxzjG2QdVjanQQY2ciu154/Is=;
	b=UdIumMhkcOQygbfwy5O8sPs7aMwyHwSn585pPSQirIINGNj4kuw8JF2C6DwgKljkzuL/
	 UjJIxACqbJDydwyb0DxGldJrYJuoVK751VpeJKtjdLt22ouF90PQoXPQ7xtlzcPS2GjS9
	 7J4KHKIW9CloZ6Mblv3P41gohBXLON00v4cLhKcPEbJ5Y5IbJrHAyuJkJDFoDJYd0xzmg
	 yuR6v8UHH2UoJJYddgJSMoWiEYpdlaXalVRUe1xYlE2K9uzE6GvjH/4nU/VNUPUyadX1G
	 W37SsLMWejBLQ+ffo4SzUWdqMfovZB8h5sHrhj7GRdBM9kBEXwelkXcPzKub+QRjWBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=El5HJro2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0733A606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=El5HJro2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57B71F000D9;
	Mon, 21 Dec 2026 00:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813627;
	bh=cBCl35UJPw9+qe3suyPxzjG2QdVjanQQY2ciu154/Is=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=El5HJro2PnTNogSy5K9yuAVGPbZqmrgBO3XWT0sEhnnA05SYVWdR9px9S/HNTRyVf
	 LJoDhItJtdH2xmGAN97TczvsiAzetk5OESVdNXRPssdm6wbteZfUPXw9cH4sX0GxkU
	 b8KvUBtVM4FjaCGezY7L4CacRdAmYSspc98UbdQ9p1lBJU3BIdN4ghGylcMFHs1aHB
	 FxhW/oJ98ekk+1pKpRTCwBiEx0eFnR0vBWWATBKcanrDmTPeVAJcTKYUE1TfbSn/F0
	 WzWuIIK9aF2TT9uz/76/hc+YdnVoFrqGayjNuNTEFs0bFibtdSVtnHNOdMHIPssNjY
	 9uvkxurzFtbDw==
Message-ID: <sashiko-outbox-280753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/26] ASoC: soc-card: add soc_card_to_driver()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87ecbbbhea.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
 <87ecbbbhea.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 21 Dec 2026 00:40:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-card: commit message misnames snd_soc_card_to_driver()
--

commit b05f532624357721ecfdd328d7834a0abeddb0f4
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

> ASoC: soc-card: add soc_card_to_driver()
>
> struct snd_soc_card will be capsuled soon, its member will not be
> able to access from non soc-card.c.
>
> Adds soc_card_to_driver()
>
> Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

[Severity: Low]
Should the subject and commit body say snd_soc_card_to_driver() instead of
soc_card_to_driver()?  The function declared in include/sound/soc-card.h
and exported in sound/soc/soc-card.c is snd_soc_card_to_driver(), matching
the naming in earlier commits in this series.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zetzbhgf.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D15
