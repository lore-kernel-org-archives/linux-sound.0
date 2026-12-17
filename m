Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500910;
	b=LTvHyZyVI6kox8j+e75Bv/fgadmpzrW31VqDIRUs8BlC+attVAIG7jkWTRxhEjlZ3L/Z
	 ytJDIgf1vcYhIeDEiLKunuxwIW3UIWfkM35kzrxv/GdQXevMt8r4FEU2Uh2x19fnotQhH
	 3kTGzvUbGT9QPmq1P/IdmN7QjjRtQ98lGTEev0uMuF9p2qyDs1mzWOD4SMEARmEuK+9Yz
	 65ZX/F6pOU/XhBiAxwbmVSvdQ9giXJMtYSl0mu4gWJqKxTIe7uhlfqloMvrtUQoiniOZO
	 tQficY4FkjksO7lT2jhzXNZIbfC1PT8s32iddSTSWX+BFkS0B0GK/omXGgqFNpiwmIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/vNUw9CwmoBLIw2XSC/5PYWfHCVEgHidrmBSbxZ9zBk=;
	b=2OohsCDTgYvERwq44CwJq/Yg0Ynj5hkxGx4Yhb6M323TrMgd7YXKcaMEXxL1hFcmzCyV
	 oNIt/SB8b7ojcvmK5eIaOYDauASnNFOhK1GVXQt5qcKNziMIXoCzuDSUguaoz35suGHvg
	 wS2Pozes9s+6a3zDf4s71DLeu9ntmycZanRp3lL2WISeIqnU2Ect6x34dRkVweAVtE6OC
	 m2k1OdhPl1yXPBJjjC7NHXUW18JI3zgIo6qKXJjdckzUUTIfkjx3BmIHoeVF9xICfzXYF
	 9Gb5I78PjMJu9bQOSYAtkqSYRGPvnf2UBFGgWRotY7WnM4oJ2Kr87E93TajdUywQWZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfkYGNn0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B2E606A333
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfkYGNn0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DAA71F00936;
	Thu, 17 Dec 2026 09:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500909;
	bh=/vNUw9CwmoBLIw2XSC/5PYWfHCVEgHidrmBSbxZ9zBk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QfkYGNn0v2GT7gtUswnWclum2UumIhTMr+B23Wp4gjFe17un7rPZQYiroYBnviDXs
	 GUdQ/5fj/rAqoO2dL2XGs1T+Lsly64c6p5l3XRhgz76vzaN0KGjDC7IoDx6yapzGbk
	 u4fjf+SGgR544JNsxS1aLQJHC13flHgIDZVd449ZYNCC+tEfWRAG+Ekvt594etPVKH
	 DMm2iLBtdWKIQr+dw0pURr2g0TiCGjek9b53bBy5RVzx+7PSREVxYsxWIgOdVGRi7M
	 FSsHvEOxhHTGh50d/j6q+nxTRLQWq5+nQmayEfmSIK2g8jvDbSnRB1O/zF+vj8XdVj
	 T8kFv+TIqAF1w==
Message-ID: <sashiko-outbox-274924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: tegra: Avoid resetting an active SFC
Reply-To: sashiko-reviews@lists.linux.dev
To: Sheetal <sheetal@nvidia.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217093249.3984303-1-sheetal@nvidia.com>
References: <20261217093249.3984303-1-sheetal@nvidia.com>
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
Date: Thu, 17 Dec 2026 09:48:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: tegra: tegra210_sfc_startup() early return leaves stale
  COEF_RAM_EN
--

commit d25bf82d048c39e0c1530e9af104b95a8076143f
Author: Sheetal <sheetal@nvidia.com>

ASoC: tegra: Avoid resetting an active SFC

This commit skips clearing TEGRA210_SFC_COEF_RAM_EN and soft-resetting the
SFC in tegra210_sfc_startup() when the DAI is already active.

> diff --git a/sound/soc/tegra/tegra210_sfc.c b/sound/soc/tegra/tegra210_sf=
c.c
> index d9e5b5a6fb478..c0e01b3c284db 100644
> --- a/sound/soc/tegra/tegra210_sfc.c
> +++ b/sound/soc/tegra/tegra210_sfc.c
> @@ -3203,6 +3203,13 @@ static int tegra210_sfc_startup(struct snd_pcm_sub=
stream *substream,
>  	struct tegra210_sfc *sfc =3D snd_soc_dai_get_drvdata(dai);
>  	int err;
> =20
> +	/*
> +	 * The SFC may already be active if another stream is running and in
> +	 * this case there is no need to reset it again.
> +	 */
> +	if (snd_soc_dai_active(dai))
> +		return 0;
> +
>  	regmap_update_bits(sfc->regmap, TEGRA210_SFC_COEF_RAM,
>  			   TEGRA210_SFC_COEF_RAM_EN, 0);

[Severity: Medium]
Can this early return leave TEGRA210_SFC_COEF_RAM_EN set for a subsequent
bypass stream?

tegra210_sfc_startup() is the only place that clears TEGRA210_SFC_COEF_RAM_=
EN
and calls tegra210_sfc_soft_reset().  If a second stream opens while a
non-bypass stream is active, it hits this early return.  If the first stream
then closes before the second prepares in bypass mode, neither runs.

On TX power-up, tegra210_sfc_init() -> tegra210_sfc_write_coeff_ram() retur=
ns
early when sfc->srate_in =3D=3D sfc->srate_out without clearing
TEGRA210_SFC_COEF_RAM_EN.  The bypass stream then runs with stale
coefficients and no soft reset between sessions, corrupting audio output.

Clearing TEGRA210_SFC_COEF_RAM_EN on the bypass path in
tegra210_sfc_write_coeff_ram() and resetting the SFC in tegra210_sfc_init()
when powering on would avoid leaving stale state across overlapping streams.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217093249.3984=
303-1-sheetal@nvidia.com?part=3D1
