Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395566;
	b=H4284jyVl5jxbrRtsAMz3NJ3L4OYtI2VGi8g3diHvCpmitU/SDuxHh4iiPBCK558ol/z
	 jYdRkbKboAcTNEBi87+LyawDc3qa0UzTvO4zAs1CDmvptKjBlBN5wCAn5JSYUoCBwiaDx
	 WoCaAMuCBuwgp712GKsgBqmW+dtJkz9L9Rvmf6eaPdL3Jw/qOLFP6v6NgYcChEr8BZdg4
	 IhEgP5Rw0PevEuy6KDwIZHKCASx255fsCoO3QaOuLXR2jSqXqje6LvSw3xdIlmCctN2vB
	 qcSfFw/C60bJhyA7IPLoey/6q59vbxN/Vv+dPvKU3SbuM7e7++3q+J8sPB3p+X1xX8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395566;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=muwx5rnV7L0Okg8yrqZXL5y6d9/Fll5QC05bO+Kb+Ug=;
	b=3HQ/Wh1igvbDJS4qYL95/ZtHJBMdVaxhznUAGLynENFrTaM/85BbDXkLRLOr8eCqN9Zl
	 k3kjYbWH4XTHJzxLWhtBtyHTEkBmogXhNSU3d/AJuDL1QJaC2G89k2i3hWGpH4CG1zKLB
	 Z9tsRPB1Bu4XgDadL7oEKwaxJwIDtRWFfn8NGETPrf0U1gQZYY5XhH4ulNpldB5pm8GF1
	 IbiobqLdZWq12UXockzFRcZ1s70bkdhuyElWhZ37QrXLf0mKfP0hA1tWhYAmcGSJjdv40
	 CgLuGEJOmZl3GBO6EG0KIXe4Va6qz+B4HlAIUqI5zkeJpNp96vucT7z9ufrLNoVi+Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UIwQ/+s+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2660606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UIwQ/+s+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279291F01562;
	Wed, 16 Dec 2026 04:32:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395566;
	bh=muwx5rnV7L0Okg8yrqZXL5y6d9/Fll5QC05bO+Kb+Ug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UIwQ/+s+b1mxGj7Mox4UsMNgdNQZQdX55vhScE5/U3+anrdDni0nP19b5tOM1iCiX
	 9BvTufBvTdYx5Jg5y1Amgzy05j3TPK82zn7Op863AAzEuBwtYET/lubpNhyzDSx08B
	 Euva+6mgOV7W2gl7LP1uzpd5J7kFJcFhA2dWOBcbJ41t63k+qXqfXNXfe2/CRjNrl4
	 AcOCzT2ntsZojCBIrCoeI7MWP/JIiJmQAdLk8YRgXzHx2S88xlfvj9I/eUk/MmOpi0
	 vxcBe8RgYWr61/Fv6Em5l57fPDefVsUCbZxn4fL/T6TgxjUY9WPvjS2KcPSp69sal6
	 Naf70NfTWPwmg==
Message-ID: <sashiko-outbox-272074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/26] ASoC: soc-card: add struct snd_soc_card_driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87fqvxzwhz.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87fqvxzwhz.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Wed, 16 Dec 2026 04:32:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-card: per-instance DT and mutable fields in
  snd_soc_card_driver
--

commit 1a737a8107120938f32c0d0532157838ff68d082
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add struct snd_soc_card_driver

This commit introduces struct snd_soc_card_driver and helper macros in
include/sound/soc-card.h, and marks the corresponding fields in struct
snd_soc_card for later removal.

> diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
> index ab5d2360b8cce..6cb4317db146f 100644
> --- a/include/sound/soc-card.h
> +++ b/include/sound/soc-card.h
> @@ -8,6 +8,77 @@
>  #ifndef __SOC_CARD_H
>  #define __SOC_CARD_H
> =20
> +struct snd_soc_card_driver {

[ ... ]

> +	/* CPU <--> Codec DAI links  */
> +	struct snd_soc_dai_link *dai_link;	/* predefined links only */
> +	int num_links;				/* predefined links only */
> +
> +	/* optional codec specific configuration */
> +	struct snd_soc_codec_conf *codec_conf;
> +	int num_configs;
> +
> +	/*
> +	 * optional auxiliary devices such as amplifiers or codecs with DAI
> +	 * link unused
> +	 */
> +	struct snd_soc_aux_dev *aux_dev;
> +	int num_aux_devs;
> +
> +	const struct snd_kcontrol_new *controls;
> +	int num_controls;
> +
> +	/*
> +	 * Card-specific routes and widgets.
> +	 * Note: of_dapm_xxx for Device Tree; Otherwise for driver build-in.
> +	 */
> +	const struct snd_soc_dapm_widget *dapm_widgets;
> +	int num_dapm_widgets;
> +	const struct snd_soc_dapm_route *dapm_routes;
> +	int num_dapm_routes;
> +	const char **ignore_suspend_widgets;
> +	int num_ignore_suspend_widgets;
> +	const struct snd_soc_dapm_widget *of_dapm_widgets;
> +	int num_of_dapm_widgets;
> +	const struct snd_soc_dapm_route *of_dapm_routes;
> +	int num_of_dapm_routes;
> +	const char **of_ignore_suspend_widgets;
> +	int num_of_ignore_suspend_widgets;

[Severity: Low]
Should per-instance Device Tree and mutable fields such as
of_dapm_widgets, of_dapm_routes, and of_ignore_suspend_widgets live in
struct snd_soc_card_driver?

No machine driver accesses the six of_* fields directly.  They are
core-internal state allocated with devm_* against card->dev in soc-card.c
(e.g. snd_soc_card_of_parse_simple_widgets()), so moving them into the
public driver struct works against encapsulating struct snd_soc_card.

The core also overwrites controls and aux_dev with per-device devm
allocations (e.g. snd_soc_card_of_parse_aux_devs()) and mutates dai_link
entries in place during bind.  Unlike struct snd_soc_component_driver,
this prevents struct snd_soc_card_driver from being const or shared.

Because this lifetime contract is undocumented, a future driver sharing a
static struct snd_soc_card_driver across multiple cards would overwrite
the first card's devm pointers on a second probe and hit a use-after-free
when one card unbinds.

Consider keeping the core-internal of_* fields private to struct
snd_soc_card, and separating or documenting the per-instance lifetime
requirements for struct snd_soc_card_driver and its mutable arrays.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D11
