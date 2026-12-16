Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457290;
	b=DkO2dHqOMmXHaI5dhZldbuWWcO2YFXtU2hEtr48UpL3xugbF3BNBSb18yL0FpnU6JKfV
	 tmOk/GLhtWm+5PX7I2+X/Awe7vGRo1saPT7o4vvUdDTPy2NFEKYqEASJuis6v/lkl5LpI
	 OdxihcxoaSY9QhTvOevvwKdin57Mf8YCR9dPwcyzVty8cBr6tffttFYetl9rP/uGANRdG
	 GtvmvgyrQThdTCLf8xGfe3okxcitqLs2ytLFUrn8+N2En/+tR4avi24E3NBb1Is2BxQvr
	 +aBoucAPVsuziFeoQGbYpbefV2oZSQzc0o3K7SfWgaxXpbHFsYCqR9hibI5QBCDLScw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F1vmxAN6wFyfO3EH/j2EhUv84+oiAOQAPWoo32RTRrM=;
	b=pgNg54ckzazem/zkpLZqxgKepwNKIiw5rA0QH/A1IrN2IikoIjRUakkFfBrmKZxJu4lI
	 rSB1rNUtvQSNIBcdjInOlNCGIQ20DSzN3rDAWpUsJRxexXHpjckeqDzTWCzis3tw6blSJ
	 I6U57HxD+xT/tyke36xRiTNlrntT78qPNUFoRuV5Hh7V3u2W5cjIM6g96+tyVLxMowcIv
	 /NDDPdE+ESnAeiCTvT06QLWiiL0f/mR8iMv5lQG6jbg1BHB73cs9TEpeyPQU0wjVReiNL
	 wI9fvFgNHLufAizvm1BoX5G/7cDoEEaI4t37alRY52NBhjc/EtHOjFZs6jPaR1/hE+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4dGTzbX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA20606A685;
	Wed, 16 Dec 2026 21:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4dGTzbX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B0021F00936;
	Wed, 16 Dec 2026 21:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457289;
	bh=F1vmxAN6wFyfO3EH/j2EhUv84+oiAOQAPWoo32RTRrM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C4dGTzbXNXPtkheTGQY89SmbAmiFnVWDGHypJZDjwxC4WLPG6N86tS9aFPrEXLmGb
	 3Xt1va5KC9NcaoOxChyRjZ/XmY9O/tyR8+Qdhm4aAWqliZ5sWTrKwARoAwTfGLhkNs
	 Kwp/LlRuxKSoQYMQOeR5Cu7SJFWCIW5bStNB7NvY4hFM/rBmF71+r3i2Rndnc//0Rf
	 KrOkTlFlVFb/GyvM6TzxBS77nDOcf99YG3Wvo10um3lTMc7TN9USpaa+aEBAseGo4R
	 vufDs2gE3rIyJs/bX1mfOpgFzvk3Jcurg5trZwXn3sJyniXx6zFwgXXdqaZVTLAaZq
	 t8FUQMhCvkl2A==
Message-ID: <sashiko-outbox-273982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 16/16] ASoC: mediatek: Add MT6983 sound card
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-aries-audio-v3-16-d756b6ec56c3@yahoo.com>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-16-d756b6ec56c3@yahoo.com>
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
Date: Wed, 16 Dec 2026 21:41:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: mediatek: mt6983: static card and dai_link singletons
  cause UAF
--

commit a24a88868bffeb78d85c48117a6d415b8c763656
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: Add MT6983 sound card

This commit adds an ASoC machine driver for MediaTek MT6983 boards with
speaker amplifiers on ETDM and optional analog microphone capture over
ADDA_IN_BE.

> diff --git a/sound/soc/mediatek/mt8192/mt6983-sound.c b/sound/soc/mediate=
k/mt8192/mt6983-sound.c
> new file mode 100644
> index 0000000000000..6a5bf818e5bae
> --- /dev/null
> +++ b/sound/soc/mediatek/mt8192/mt6983-sound.c
> @@ -0,0 +1,229 @@

[ ... ]

> +static struct snd_soc_card mt6983_card =3D {
> +	.driver_name =3D "mt6983",
> +	.owner =3D THIS_MODULE,
> +	.dai_link =3D mt6983_dai_links,
> +	.num_links =3D ARRAY_SIZE(mt6983_dai_links),
> +	.dapm_widgets =3D mt6983_widgets,
> +	.num_dapm_widgets =3D ARRAY_SIZE(mt6983_widgets),
> +	.controls =3D mt6983_controls,
> +	.num_controls =3D ARRAY_SIZE(mt6983_controls),
> +};
> +
> +static struct mtk_platform_card_data mt6983_card_data =3D {
> +	.card =3D &mt6983_card,
> +};
> +
> +static const struct mtk_soundcard_pdata mt6983_pdata =3D {
> +	.card_name =3D "mt6983-sound",
> +	.card_data =3D &mt6983_card_data,
> +};

[ ... ]

> +static int mt6983_sound_probe(struct platform_device *pdev)
> +{
> +	bool capture =3D mt6983_has_link(pdev->dev.of_node, "ADDA_IN_BE");
> +
> +	mt6983_card.num_links =3D capture ? ARRAY_SIZE(mt6983_dai_links) : MT69=
83_CAPTURE1;
> +	/* The microphone widget and its switch come last */
> +	mt6983_card.num_dapm_widgets =3D capture ? ARRAY_SIZE(mt6983_widgets) :=
 1;
> +	mt6983_card.num_controls =3D capture ? ARRAY_SIZE(mt6983_controls) : 1;
> +	return mtk_soundcard_common_probe(pdev);
> +}

[Severity: Medium]
Can sharing the static mt6983_card and mt6983_dai_links across probes
cause a use-after-free on dai_link->codecs?

During mtk_soundcard_common_probe(), parse_dai_link_info() ->
snd_soc_of_get_dai_link_codecs() allocates dai_link->codecs with devm and
stores the pointer and num_codecs in static mt6983_dai_links[].

When probe fails after an earlier link succeeds (for example, ETDM_OUT_BE
succeeds and ADDA_IN_BE returns -EPROBE_DEFER), clean_card_reference() ->
snd_soc_of_put_dai_link_codecs() only clears component->of_node without
resetting dai_link->codecs or num_codecs before devres frees the buffer.

A later probe of a node omitting that child dai-link leaves the entry
untouched, so soc_dai_link_sanity_check() reads the freed codecs array and
clean_card_reference() writes into it.

In addition, dai_link->platforms->of_node and dai_link->dai_fmt remain
stale across probes because mtk_soundcard_common_probe() only populates
platforms->of_node when NULL and set_dailink_daifmt() mutates dai_fmt in
place.

If two mediatek,mt6983-sound devices bind concurrently, the second
mt6983_sound_probe() mutates the live mt6983_card and re-runs
snd_soc_register_card() on it, corrupting active card state and causing a
use-after-free when either device unbinds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aries-audi=
o-v3-0-d756b6ec56c3@yahoo.com?part=3D16
