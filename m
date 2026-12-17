Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501301;
	b=anYRpVPwBkjlmHkaQSqEzmm0a8/g6ts4zUoBX0aOgNP/6OOehphvD7Gj0FxrD5c3+1e3
	 S0Lx3VGCniMem1p9FcsTIYWrpthDB4r+m59dfu1hDRx4xBFxYNYkasxCq4OOyw03FjbMU
	 840F6WVZSpnFfqMXbb2SWVn3h3DN0kUqza3ZyqJEm2IZdB2n+3+AilWYZ1EWQ5UsttnuY
	 0eZOF06edL35J89fYYyOHGk7eSqJTGMtWvjXyPYLPYuhJrxxvg5lUYcU4+Kfsx86qr6jV
	 Py4R/QG1IZEFKkBSqRL4+URJbphpgV4LhOpm7mYbSpo+wxGdmWaeAJOPQ99oSzJ5fhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ytCJoX8Um+YiI5OndDg+tdixBe5vep6xcZ2w+MZkfQg=;
	b=bOnsPb1hUX8zcVUkAcssNECU4H0tKsnfagRPB9xP5me1Hx8c5VtDP7A/zbCouoVxMEdO
	 Bs940ylMcSovTuZv8p51ge6O39UOmSvSPjGjTrwFJrR6ef+a6fnGMvictH7QyHUe2WGQZ
	 Cp3PKCzA9+hLjBxAptbGJcMP7FQeU1Qb7I3g6icTwylGPb3/amK5sCn9lkJ7l5Si2v+FM
	 y/NbXr9Ui9i7PCyQgAmWKv8IvFL8SuoX4T7p2cCYUs/xk94eqDsByfChDVYSfJImjHtu8
	 2B1j+Yid0QUJNaiAc8FX/UH+wme0hK4x5+FzPi1bMUsbJ3iSPA+uh3gpMF26hd3zvpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMUgC9Nq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC65606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMUgC9Nq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B004B1F01570;
	Thu, 17 Dec 2026 09:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501300;
	bh=ytCJoX8Um+YiI5OndDg+tdixBe5vep6xcZ2w+MZkfQg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HMUgC9Nq22F74UZp6Lj0BT64Dcc4BGtUNaa69eiJvawdSvPKDmzC4pfJMayIzfqdv
	 hgLZX17SYnTaTKGABQ1WoR0Uj9iopC8NwMHU7A4nKJCk4dgUe2SmJLnQqwLTbFuVy3
	 5AYIFWRQElAD2AV3M38d2ZI5MvHwfGeA0YPV5/E2xzuuVhyESr18wwPdBZaW7fTuvU
	 T7JYFQB18BO8dgu0wVkNL217jB3zrVS5zlhdctyCI3cJtvG+RyCgFa0BFWsRokiyrQ
	 D2ZYpr7B/uweOoHuZRJx6GIwIHumEb3pf4SezOKu4W6hBy8+nFnnHcZ/kJ3skX695p
	 S3uJ+KZ0dVjxA==
Message-ID: <sashiko-outbox-274941@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: meson: audin-fifo: use regmap on trigger to
 prevent sleeping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Valerio Setti" <vsetti@baylibre.com>
Cc: linux-sound@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-audin-use-regmap-v1-1-42ea7493f57a@baylibre.com>
References: <20261217-audin-use-regmap-v1-1-42ea7493f57a@baylibre.com>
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
Date: Thu, 17 Dec 2026 09:55:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: meson: false io_mutex claim and Fixes tag for
  audin_fifo_dai_trigger()
--

commit b8f8a591c093259df4824341573de3189231aec4
Author: Valerio Setti <vsetti@baylibre.com>

> ASoC: meson: audin-fifo: use regmap on trigger to prevent sleeping
>
> dai_links in the gx-card are atomic which means that the DAI trigger
> callback is called with the spinlock held. This means that usage of
> potentially sleeping functions (e.g. mutexes) is not allowed here.
>
> Unfortunately 'snd_soc_component_update_bits' takes the component's
> io_mutex on entry. Replace it with 'regmap_update_bits'.
>
> This is conceptually identical to the patch that has recently been
> merged for AIU FIFOs [1].
>
> [1]: https://lore.kernel.org/all/20261113-aiu-fifo-fix-sleep-on-spinlock-=
v2-1-f72015c933bf@baylibre.com/
>
> Fixes: c8874647313b ("ASoC: meson: add AUDIN driver")
> Signed-off-by: Valerio Setti <vsetti@baylibre.com>

[ ... ]

> diff --git a/sound/soc/meson/audin-fifo.c b/sound/soc/meson/audin-fifo.c
> index 5b254c90c7100..0b02fe068c466 100644
> --- a/sound/soc/meson/audin-fifo.c
> +++ b/sound/soc/meson/audin-fifo.c
> @@ -96,14 +96,23 @@ static int audin_fifo_dai_trigger(struct snd_pcm_subs=
tream *substream, int cmd,
>  {
>  	struct audin_fifo_dai_data *data =3D snd_soc_dai_dma_data_get_capture(d=
ai);
>  	struct snd_soc_component *component =3D dai->component;
> +	int ret;
> =20
>  	switch (cmd) {
>  	case SNDRV_PCM_TRIGGER_START:
>  	case SNDRV_PCM_TRIGGER_RESUME:
>  	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
> -		snd_soc_component_update_bits(component, dai->driver->base + AUDIN_FIF=
O_CTRL,
> -					      AUDIN_FIFO_CTRL_EN,
> -					      AUDIN_FIFO_CTRL_EN);
> +		/*
> +		 * Trigger runs in atomic context: use regmap directly since
> +		 * snd_soc_component_update_bits() takes the component io_mutex.
> +		 */
> +		ret =3D regmap_update_bits(component->regmap,
> +					 dai->driver->base + AUDIN_FIFO_CTRL,
> +					 AUDIN_FIFO_CTRL_EN, AUDIN_FIFO_CTRL_EN);
> +		if (ret < 0)
> +			return snd_soc_ret(component->dev, ret,
> +					   "Failed to enable FIFO on trigger\n");

[Severity: Low]
Does snd_soc_component_update_bits() actually acquire component->io_mutex
here?

In sound/soc/soc-component.c, snd_soc_component_update_bits() only takes
io_mutex in the non-regmap fallback snd_soc_component_update_bits_legacy():

sound/soc/soc-component.c:snd_soc_component_update_bits() {
    ...
	if (component->regmap)
		ret =3D regmap_update_bits_check(component->regmap, reg, mask,
					       val, &change);
	else
		ret =3D snd_soc_component_update_bits_legacy(component, reg,
							   mask, val, &change);
    ...
}

Since audin_probe() always initializes an MMIO regmap via
devm_regmap_init_mmio() and audin_component has no .read or .write
callbacks, snd_soc_component_register() always populates component->regmap
(which uses a spinlock via fast_io).

Commit c8874647313b ("ASoC: meson: add AUDIN driver") therefore does not
sleep in atomic context in audin_fifo_dai_trigger(), so both the new inline
comment and the Fixes: tag are inaccurate and could trigger an unnecessary
stable backport.

The only behavioral change here is propagating regmap_update_bits() errors
via snd_soc_ret(), which is not mentioned in the commit message.  If
switching to regmap_update_bits() is still wanted for explicitness or error
checking, the commit message and comment should reflect that and the Fixes:
tag should be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-audin-use-=
regmap-v1-1-42ea7493f57a@baylibre.com?part=3D1
