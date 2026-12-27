Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798375096;
	b=VVisKkptXuIejG60eVWME5fXuQMCWTkScagNrycNlDRgt9qz+191fhrXWTgJXd/LuUKe
	 D1ZFQ5KbXDPwW3aZCJsyoyoGGzC90wsLaVTHqr4oiDfSmdAtQthufGoQ5k+IYw7eLMMCI
	 myBTAlspFUA0du3MiaXyUljYx2XGV9c+9KsvFVxZzzCFJg9iLLir650Y0yOWuSlQ8tMBj
	 piDh+8QvOHddRoSG6V4K0Yvk+nJDv0iti9AVIZDV4QqtLCIcpFCvAEn5PUMTG3ius/51q
	 aveCvSzBmcjNb/BSsfIqWPiuqMsWq8kWv0ZYapUQftDHfdsrwAKUsXDWN2N2EelEIOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798375096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cg3JaumIr12r51ZrBgAJTpGVgVx8aFyiXv62ayjS9L8=;
	b=Ugc1eoYf3qzCjVcnEPWftYLl6PZwaf5g/4vg2AUC1eoNq3ZpPxCZpS8+VISYV0nLhB+0
	 v0HwUoX8KvDvQu1d4gKD51VUGy2qGqmENSb4HeamLSAmTsM7NtcH5m4mHa7cAY3rczgZn
	 0bt34pfnIIfIsekBXeI0fKnnezr9eWuZC69YEd1jSzV80ujJAb3ih55UqJ3lHsr+dRf95
	 GjMjStiF7Fztvj+F/dhn9xeNsSvLlXOS2ureb7i97kKhaFeY4rf5QSIkx9LlrqQGsKc1v
	 BdIdswAeQhPnnlSW1dyfOC9a5rQ6JKEetg7/2CG2qy76+nIRvfjgLtXabY5a0NVZcUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYzukvTC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE31C606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 12:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYzukvTC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46CBD1F000D9;
	Sun, 27 Dec 2026 12:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798375096;
	bh=Cg3JaumIr12r51ZrBgAJTpGVgVx8aFyiXv62ayjS9L8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DYzukvTC477Ef9Ir8tlq+c3sZocLMLbkPgDJhXT5T/lH07rRtRA2aQddgCQEcgTo/
	 hdOSBDleJOpUNA3q1pX+RWOq8fPXfxsbsk9znP6vMP+O1jkaT1SvBuTYEzdN4iTsPM
	 XVQnE+ZH8JDAcdXY33ScWkMf/NenAS47xoFxXos4GkN/gAuH3vW6bzyIsgj2sDG0G1
	 WDw80CE/nRy5lutWHuV/GIN/tj71K59SLDXsacA0MNqxTfIYceCe897co90WAgcewW
	 jn3B4f7HOGpeun6qpVL+apKSU5c3PtYKON9W86SqesjPFaSvctnBIOoEVBGmr7LaOV
	 e8DJz7hwXDydw==
Message-ID: <sashiko-outbox-289577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: soc-dai: check dai->driver->ops in
 snd_soc_dai_{set,get}_stream()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adine Vikash" <hello@adinetech.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227123032.68276-1-hello@adinetech.com>
References: <20261227123032.68276-1-hello@adinetech.com>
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
Date: Sun, 27 Dec 2026 12:38:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-dai: commit message inaccurately cites aw88261 as
  lacking ops
--

commit 4fe4ad70019b772df8a3150a9010f1d523b030c9
Author: Adine Vikash <hello@adinetech.com>

ASoC: soc-dai: check dai->driver->ops in snd_soc_dai_{set,get}_stream()

This commit adds NULL checks for dai->driver->ops in
snd_soc_dai_set_stream() and snd_soc_dai_get_stream() before
dereferencing the set_stream and get_stream callbacks.

> This triggers a NULL pointer dereference when a machine driver (such as
> qcom_snd_sdw_startup()) calls snd_soc_dai_set_stream() on a codec DAI
> that does not define ops (for example aw88261).

[Severity: Low]
Is aw88261 the right example here?

In sound/soc/codecs/aw88261.c, aw88261_dai sets .ops =3D &aw88261_dai_ops,
so snd_soc_dai_set_stream() already returns -ENOTSUPP for it.  A driver
that leaves .ops unset, such as aw88395 (aw88395_dai in
sound/soc/codecs/aw88395/aw88395.c), would be a more accurate example.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227123032.6827=
6-1-hello@adinetech.com?part=3D1
