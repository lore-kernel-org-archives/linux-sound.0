Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430591;
	b=17jYmsoTlBg3+rtkZejt72NyUALA6Qh1bdgjO0ODopzHd2XKT1oDlmG4l8COShoz/OTt
	 9fu7s++TMHxO1gI/zxaHO/eloYCj9ymOLUA6p/Py+GS9KVRg8O0A7InHXuZlwB9xA1Wh8
	 vo2DCo2KtG2IDEzrL8pYWEU40RN/PFUNwV1PRRGJxFwQxN9RPGU/MANwsi+es5+3VRrGp
	 j1pF624eChrxgjW83ITcJEtNX2UvScb5dFEC2nHSQlKuI9rvb3K0bVkXtn2XW2xSHF/67
	 VP6t4zGgUl1UaTWVfSnhYCTW1q9ChTt2EGPl/mDQHy6apGTKjQ/vQ1tF+4Rkyrx//qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430591;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wrtq+93YxUilgaZ73kTuzgs76jvoO6tt22YhxjGOX0M=;
	b=mFu6F8aLHhURYyHz8bUY8ndeD8wR59Mp2RyWlTZGmQB+OA8I1zB3C8S/OjLIsgU4qvfZ
	 8WDaBFXDd+J7Fc5QfN8Rx625Ea0sUuUweiQwVcB9B+tqIxcJdUtIFFxfAsufWGhQONxy7
	 ysiC2bRqYqmiSUdFlwHxMKiWmFRVqEE7m9tT0phH+itUd7BBkpsvgimeqYFwitvI5DE1n
	 tIdHiBMauC3ofAtyHtG5w0bz43P9/6OfgPFzw3z7TbUqbqnq795Aj7qMvadxLYuZILbmF
	 wOLnP4Ub53BMV9m6/qmLvV3w6X8hwJV6Q0RTbwBIQsYVpRK4bskeK5EHEFokp1sdCnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUkcM1TW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A11C606A321
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUkcM1TW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C20E41F0156A;
	Wed, 16 Dec 2026 14:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430590;
	bh=Wrtq+93YxUilgaZ73kTuzgs76jvoO6tt22YhxjGOX0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XUkcM1TWc3BcBFT26g4HZ4aOailUWHfKdcljKUpdgBD/NXVE4g3OVzSeXOWC+9WR8
	 qbEgBha2d0zYNB0+6YCGoQYwcK3g8F9LUaWoF1/HynxAtxkQxfur0mJ06GbWHtVUAx
	 grlioOhZmeAznK5vny1rIm9I7TvRvGA1zZksApPUwnngAoXLn6zWe+ifgQSekTINJd
	 7TYF++1rqCZxaXVB3d4XmCFt1FnN3oXmvkiJ1ck++uPRrfa3xOHLFQUSh5uqquJbLw
	 sdJY1FrJUSexXT+mhmgCwtRaYkASq2LYn1fXyMSbtJtckD4LBVQPyswLyTWAjgpU7a
	 bR42vB0tVp6ig==
Message-ID: <sashiko-outbox-273191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: pxa-ssp: Disable clocks when DMA data allocation
 fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtc291bmRAdmdlci5rZXJuZWwub3Jn?= <linux-sound@vger.kernel.org>
In-Reply-To: <-tP-mx594ZzL8JiNBcrqXPnKSoj1edywGcDPuhfqhl5sHYv2ZOzjHfcy5UcqY11X0Y5LVJhKCoiEv4EIwKHB0GOywwyeZRo297u1yQ8TC5w=@proton.me>
References: <-tP-mx594ZzL8JiNBcrqXPnKSoj1edywGcDPuhfqhl5sHYv2ZOzjHfcy5UcqY11X0Y5LVJhKCoiEv4EIwKHB0GOywwyeZRo297u1yQ8TC5w=@proton.me>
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
Date: Wed, 16 Dec 2026 14:16:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: pxa-ssp: Fixes trailer cites wrong commit for ssp->clk
  leak
- [Low] ASoC: pxa-ssp: allocate DMA data before enabling clocks in
  pxa_ssp_startup()
--

commit 82f8b3bb12b61a21d58dd7b496f8b70dacd5206f
Author: Minwoo Choi <binast.c@proton.me>

> ASoC: pxa-ssp: Disable clocks when DMA data allocation fails
>
> PXA SSP startup enables the external clock and may enable the SSP clock
> before allocating DMA data. If the allocation fails, both clock enables
> can remain held.
>
> Disable the external clock on failure, and disable the SSP clock only when
> this startup enabled it. A QEMU KUnit test checks both counts.
>
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
>
> Fixes: 6d3efa40790a ("ASoC: pxa: prepare/unprepare clocks in pxa-ssp")
> Fixes: cfe9ee5f2b78 ("ASoC: pxa-ssp: enable and disable extclk if given")
>
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

[Severity: Low]
Should the first Fixes tag point to d93ca1ae61ad ("ASoC: pxa: allocate the
SSP DMA parameters in startup") instead?

Commit 6d3efa40790a ("ASoC: pxa: prepare/unprepare clocks in pxa-ssp") only
converted the existing clk_enable()/clk_disable() calls to
clk_prepare_enable()/clk_disable_unprepare(), whereas the early -ENOMEM
return after enabling ssp->clk was introduced by that earlier commit.

> diff --git a/sound/soc/pxa/pxa-ssp.c b/sound/soc/pxa/pxa-ssp.c
> index 53682c9f2ccc7..d777b91ac8314 100644
> --- a/sound/soc/pxa/pxa-ssp.c
> +++ b/sound/soc/pxa/pxa-ssp.c
> @@ -87,13 +87,19 @@ static int pxa_ssp_startup(struct snd_pcm_substream *=
substream,
>
>  	dma =3D kzalloc_obj(struct snd_dmaengine_dai_dma_data);
>  	if (!dma)
> -		return -ENOMEM;
> +		goto err_disable_clocks;
>  	dma->chan_name =3D substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK ?
>  		"tx" : "rx";
>
>  	snd_soc_dai_set_dma_data(cpu_dai, substream, dma);
>
>  	return ret;
> +
> +err_disable_clocks:
> +	clk_disable_unprepare(priv->extclk);
> +	if (!snd_soc_dai_active(cpu_dai))
> +		clk_disable_unprepare(ssp->clk);
> +	return -ENOMEM;
>  }

[Severity: Low]
Could kzalloc_obj() be moved before enabling ssp->clk and priv->extclk in
pxa_ssp_startup()?

The dma allocation has no dependency on either clock or pxa_ssp_disable().
Allocating it first avoids needlessly enabling and disabling both clocks,
writing SSCR0 in pxa_ssp_disable() on -ENOMEM, and duplicating the
!snd_soc_dai_active(cpu_dai) check in an err_disable_clocks rollback block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/-tP-mx594ZzL8JiNBcr=
qXPnKSoj1edywGcDPuhfqhl5sHYv2ZOzjHfcy5UcqY11X0Y5LVJhKCoiEv4EIwKHB0GOywwyeZR=
o297u1yQ8TC5w=3D@proton.me?part=3D1
