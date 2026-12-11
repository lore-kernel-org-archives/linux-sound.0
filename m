Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990013;
	b=NeNW66LqhBi3IzRXTMiyH4P89ewBCEhYV01B9R7zEqEa6Df+DgIrawSJFPb86jwS3D3I
	 9vvc5JwXlS6/B8Sxm9ZzMWtnL6ofuMTlKmBHyo5feBIwWbwV/dMm2BwiMpGvIJkQuTmZe
	 Lfrr61dyb1yR7c6ppgldWI7ui1r9963UnB75nzYaqRdG3PhzkRwdYX7CGb59DFZcI4/2H
	 wCsFP7NQ/y3L/ZLz2ElYZQjPJcuU6GeDRzi9hAo1p3WeXYltdVSG7gXLfkkTRvRQ4B1FM
	 2HlDoqoZCYhTwWwLLnYz8P7S/+Yaq/OF3Oy+EyNTm2GGjehl8hOfN1cpkOwPM7c33dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ftH5GM2BtzY3niPdPQAPUSjYMBlKn0ZWtEVXoQTrvhQ=;
	b=R5vGufGT4m3V694DqaWEHmjdpq5avO5tfWxhe1ZX3nt+S/RQClHg8nktLca7YyvUjYnO
	 boOWG+U+zGgB3x4NLBGSPxd97awtBSXB1oXQ5dHLEnIN/D0+6jQ3QIvgyNZA9Cd8uSley
	 yzjY6HfqWGgdbBqMKf2F+G6nMeODbMtM2XaDKuMTzNeDIkeWMd/jbzQRo645Ai7Zw4h+B
	 5KipsR7H+GNTJ91YzULA1cJPskChSwkqLoXyfN2MNJzy+fLCrvUmN7wZVDFkuIkwrncBc
	 AAzFg90XEb3PPk5IcDmKnFt+mWEab4cU+DTZD/HlZOxfeoK+e36MiNxyNy17jUlw04A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVpFyPWy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CC4606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVpFyPWy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8767C1F0092B;
	Fri, 11 Dec 2026 11:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990012;
	bh=ftH5GM2BtzY3niPdPQAPUSjYMBlKn0ZWtEVXoQTrvhQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oVpFyPWyrhnL+50AIZpQC7qiXz8ol3TZUsWKDpQf22RP42julqYX6oT87vwxGA3gm
	 c4zHRXlaDaz57vhxBS69A2xSfInxiBMQl5qaLZlqYAHUVmiV9m8ddjhf573/C+xhCo
	 /PG0Sq8NXu1QVAvFMEsAhqpBVYz9vw02o0cl/rHM8lmofUK+yB5wypswubiaZyznQv
	 /qJ5s6bqhNIa7VlDTrzoYYCp2uUE5NVfK7YyTYkpJuafoN3B9e13dHWFUn4Tu8E0bh
	 VcC0w+CvKICQWfTFmG5mZFCaWhjme/B3XG3y+uuV39e9PqVT7GIj0nxX0jEFqHelE2
	 q/2iMnjzVebtw==
Message-ID: <sashiko-outbox-263310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/15] ASoC: mediatek: mt8901: add mixer controls, DAPM
 widgets and routes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211100320.55882-10-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
 <20261211100320.55882-10-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 11:53:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: mediatek: mt8901: race on priv->domain in
  mt8901_memif_domain_sel_put()
--

commit 4af8590c3aba0f2ed41f969a3a8c71272b815ee5
Author: Trevor Wu <trevor.wu@mediatek.com>

ASoC: mediatek: mt8901: add mixer controls, DAPM widgets and routes

This commit adds the interconnection mixer controls, per-memif clock
domain selection controls, and DAPM widgets and routes for the MT8901
memory interfaces.

> diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c b/sound/soc/media=
tek/mt8901/mt8901-afe-pcm.c
> index 854cf14abc4c8..bdbeb714b7e33 100644
> --- a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c

[ ... ]

> +static int mt8901_memif_domain_sel_put(struct snd_kcontrol *kcontrol,
> +				       struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct mtk_dai_memif_priv *priv =3D
> +		mt8901_memif_domain_sel_priv(kcontrol);
> +	unsigned long idx =3D ucontrol->value.enumerated.item[0];
> +	unsigned int reg_val;
> +
> +	if (idx >=3D ARRAY_SIZE(mt8901_afe_domain_sel_values))
> +		return -EINVAL;
> +	reg_val =3D mt8901_afe_domain_sel_values[idx];
> +	if (reg_val =3D=3D priv->domain)
> +		return 0;
> +	priv->domain =3D reg_val;
> +	return 1;
> +}

[Severity: Medium]
Can updating priv->domain here race with an active PCM stream and split
the memif and IRQ clock domains?

CPU0                                CPU1
mt8901_afe_fe_hw_params()
  domain =3D memif_priv->domain
  mt8901_afe_config_cm(..., domain)
  mt8901_memif_set_domain(..., domain)
                                    mt8901_memif_domain_sel_put()
                                      priv->domain =3D reg_val
mt8901_afe_fe_trigger()
  mt8901_afe_irq_configure(..., memif_priv->domain, ...)  <-- new domain

mt8901_memif_domain_sel_put() runs under card->controls_rwsem, while
mt8901_afe_fe_hw_params() holds pcm_mutex and mt8901_afe_fe_trigger()
holds the PCM substream lock.  Because nothing serializes these paths,
concurrent updates to priv->domain are a data race.

If userspace changes a *_Domain_Sel control between hw_params() and
trigger(START), or before XRUN recovery or resume, the memif and channel
merge stay on the old clock domain while mt8901_afe_fe_trigger() programs
the IRQ generator into the new one.  That mismatch can cause period timing
drift, XRUNs, or stalled PCM interrupts.

Rejecting domain changes with -EBUSY while the memif is active, or
latching the domain in hw_params() and synchronizing priv->domain across
the control and PCM callbacks, would keep the hardware state consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211100320.5588=
2-1-trevor.wu@mediatek.com?part=3D9
