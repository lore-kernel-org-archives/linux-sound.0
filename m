Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813982;
	b=Itwnyum0qIoyP34DrBFV7vb0nXxjEK2HxmxCdOBAcR950sbuLGBqBORfZu0R6Wobv9vZ
	 bFQBqzeqeWTHCkXsMR+zQ98b16yS6CC45KKiR407XLyAhKxTZRItcjcbqfES3cx4A70Em
	 buRfexzn59KPpKw6GfGajAMuWjwpqTUiQ+O4OLyZ3rReRlqm3NTDCgAy7IGdXjKKcYQgt
	 xNeKK73PHxy+tDv3zFGcaEFTzVCQK7IYPHoEGZELccE2cs6Fq70MZiNXYc1NH3jdNvCMQ
	 JgyJLBMOEVmWvs7gnNLLPxy6Xct4EAZ1O1YscptHhm3a2gkgJpTPm52nfeoyyfi+01Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813982;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M2toEhXmQ/4JrwiNJ3wM8ioCbmIPpYEwuVjP4M9XG9c=;
	b=UZacc5QsgOLcbSOnahzhAMe7i8YV+pZu0kokjDGTufh636B/SBZJAm9F7YH0+7M3Pqcq
	 Mk3q7gwqfpDTekEe37GWJyRUunv4MbR0OkJpYTtKDtzyk4t363RTdG7v5zVuF0zpaHJF8
	 27JZS2cx2oPnklbuD09aCWxT04Ojtj8lVlmVWzDHczZD1skcar5u8f1ZD4+8gLm/I9+Dv
	 b0JM2DbXU50jo+pjR89gARrzzJObgga9h6U0ldgdVhLI2/vThesSIKQXQEL/gVLQv43la
	 mRcT1vx6u1EygzDQh30HajjFvhNOO6TqPdJXI+xZisNlH+W7h0xBwrURaaVEkrSi3lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwPkE+ZJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6A6606A32F
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwPkE+ZJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6998A1F000DA;
	Mon, 21 Dec 2026 00:46:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813982;
	bh=M2toEhXmQ/4JrwiNJ3wM8ioCbmIPpYEwuVjP4M9XG9c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EwPkE+ZJ1ksLqPZScXbVYG7P8Q3vNPnMIjduiYEizawPRDH4mAnv3Rj45BRhZJX8s
	 dJX8VcdtmrL61EZ+ys0xmpoZ0e7KfZx2pnR1nMRCCo+9NFeAxRt4cMv7XuL6LCFpqW
	 TZrhOikYMAulr57Er5i+hFJ9r8sh9e1xWoFeP96GNgOofErgATQDUSHXStbD/V9AN2
	 0JaodsWqTibMg1nF4tKPuoHoz2lx6bode89dSx4MbUT+jEEE4PLmvo+hYZBYmrVsZn
	 E2JIST8HsDB/Gw8xcaG/BdMp111FJMiRJMXaQmG5/mkf7u0+Tw+4jyhRCv5+qcAuia
	 r94uq8NIg9bOw==
Message-ID: <sashiko-outbox-280776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/26] ASoC: soc-card: add struct snd_soc_card_driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87jyl3bhep.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
 <87jyl3bhep.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 21 Dec 2026 00:46:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-card: per-instance DT and mutable fields in
  snd_soc_card_driver
--

commit 71fef8b8eeb3e634a5fc3a5bdf73115d9aa50621
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add struct snd_soc_card_driver

This commit introduces struct snd_soc_card_driver along with prelink and
pre-aux iteration macros, and marks the corresponding fields in struct
snd_soc_card for future removal.

> diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
> index 2452ff9dc194f..4366781a97c9a 100644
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
As reported by Alvin =C5=A0ipraga on v1 [1], should the six of_* fields stay
private to struct snd_soc_card instead of moving into struct
snd_soc_card_driver?

No machine driver accesses of_dapm_widgets, of_dapm_routes, or
of_ignore_suspend_widgets; they are devm-allocated per device inside
soc-card.c and read only by core code.  Moving them forces later patches to
duplicate the DT parsers and copy all six fields back to struct snd_soc_car=
d.

Similarly, dai_link, aux_dev, and controls take per-device devm allocations
or in-place mutations, so unlike struct snd_soc_component_driver, this stru=
ct
cannot be const or shared.  Without documenting that contract, a multi-card
driver sharing a static descriptor risks use-after-free on unbind.

Keeping the six of_* fields in struct snd_soc_card and documenting (or
separating) the per-instance lifetime contract for struct snd_soc_card_driv=
er
would avoid both issues.

[1] https://lore.kernel.org/r/ayJ5DxLQRka3Joxq@analog.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zetzbhgf.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D11
