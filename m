Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845915;
	b=UPWgTcRb2dWSBXFYEUOIzNDflg8IBn/f3wWYaUMryFMTlBAtLYzi56YE2bhdQBLASWso
	 5vftfT4CN8Z/bpAyX44FfCTQlR9ie5E05JZkuJb44K+LB7byqGIZExVVdmdK3tD8dqp01
	 nTt7jTTyuZG62CBFDBQcsSJFAtPUbYSNSB5DByroy/3SVrvSXZ/xD8CugXmef9wjXhKvM
	 RGTtJAr6OIRVR4Xo6rkRiZ5TidHvpsNif3x40zz6Mw367CKvAd9m/xhdxSzY+kpcjj90K
	 A5/3Z9DYVlkgpqMF9mV8X3dsWMPd4SaSEO+M1NFX9XgvVqa9l+SYQI/gaqrVFjVtMIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845915;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bdxm1XZmuncuQj0xbks1ZdLn72yX5Imq0xUd4zXEDE4=;
	b=kHrBVKoBq6qPvrb9RZqsaHar39AfzhJRxgu9sX81smhqLRuN4QRbrE9+lhMtIDFzy7q6
	 fZHZ6ZPlMaBsyQJxBDKM1QAzWjLfOkK2UtqvtebEn1huIgkRx1SlYX91ypYsSe1Eg+ect
	 PBOa2tcduQzBDckbqIzXBmYZdsmMsocTrH88yKgtKpbzFH2TpdGuS2PLew6SBBlIR6mpe
	 VhXwNoLKAaM0eBZ9pZeRRmkAJcVRAOwwT4yPle0Y4xv8ZCzVQYVrgS7qgdAN+bsV4oLSg
	 hYCnSo1vKrV1vCtxjUYOMxiUtxf+7mpHM7nS9H937kreMtRoxUFCvfNGZWDi61i9+EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHffaTDg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A31C606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 09:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHffaTDg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 215F51F000D9;
	Mon, 21 Dec 2026 09:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845915;
	bh=bdxm1XZmuncuQj0xbks1ZdLn72yX5Imq0xUd4zXEDE4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SHffaTDgN4ITnSUJDxg2aJccx1/FrhkF0q9bSJPruHa96laKPXGxibJM4CP4KIp3f
	 oZKVwausyoFu8uKFZJpAjW0OfN+MU2g1EV8JO9K/TFdXwMnb97Kb8iONps+YhRU6LI
	 m8PD1YH42TldZ4n8j4VBpKXuottvUkLDPMn50hvZTpmfF+LmMjWx+v0exGPqZoVHmm
	 sG+vriDwO3meNyYgvmqlc4HADKxlcnk3yqDkXd5CVwZvBSae4j2rIn38TMp4OV3dV/
	 dqtfCFb0Rbtbqf1JLT4dcZnXE/GcmSYRk/C2Qv1Reoh/RQGzTh88mTmtsZqXZFWbKP
	 kDOpv1da93LAQ==
Message-ID: <sashiko-outbox-281351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: ak4613/ak4619/ak4642: use the saved regmap in
 system suspend/resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Quan Sun" <m202672221@hust.edu.cn>, linux-sound@vger.kernel.org
In-Reply-To: <20261221092433.3016793-1-m202672221@hust.edu.cn>
References: <20261221092433.3016793-1-m202672221@hust.edu.cn>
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
Date: Mon, 21 Dec 2026 09:38:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: incomplete suspend/resume unbind race fix leaves UAF
  and NULL deref
- [Low] ASoC: ak4613/ak4642: inaccurate Fixes trailers for devm unbind
  race
--

commit 6d0d9f00e557110f1605664a889a0e72d06d894d
Author: Quan Sun <m202672221@hust.edu.cn>

> ASoC: ak4613/ak4619/ak4642: use the saved regmap in system suspend/resume
>
> The ASoC component suspend/resume callbacks look the regmap up through
> dev_get_regmap(), which is a devres lookup.  The component is unregistered
> from a devres release callback, after remove_nodes() has detached every
> devres node from the device.  Since these callbacks are invoked from the
> card device's PM ops (snd_soc_suspend() -> snd_soc_component_suspend()),
> not from the codec device's own PM entry point, device_lock() does not
> exclude them from an in-progress unbind.  A system suspend/resume racing
> a codec unbind can therefore pass a NULL regmap to regcache_cache_only().
>
> ak4619 already keeps the regmap in its private data, so just use it.
> ak4613 and ak4642 only kept it in a local probe variable; store it in the
> private data there as well.
>
> Fixes: f9ae17ba97e0 ("ASoC: ak4613: Implement suspend callback")
> Fixes: d5212d2d50f3 ("ASoC: ak4619: Add suspend and resume callbacks")
> Fixes: a2ebd58627e9 ("ASoC: ak4642: Implement suspend callback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Quan Sun <m202672221@hust.edu.cn>

[Severity: Low]
Are the Fixes tags for ak4613 and ak4642 pointing to the right commits?

At f9ae17ba97e0 ("ASoC: ak4613: Implement suspend callback") and
a2ebd58627e9 ("ASoC: ak4642: Implement suspend callback"), both drivers
still unregistered synchronously via snd_soc_unregister_codec() in
.remove(), before devres_release_all() ran.  Component unregistration moved
into a devres release callback later, so those two tags should be:

  Fixes: 9123ea9ff5bc ("ASoC: ak4613: replace codec to component")
  Fixes: 43c5d0f05ec5 ("ASoC: ak4642: replace codec to component")

> diff --git a/sound/soc/codecs/ak4613.c b/sound/soc/codecs/ak4613.c
> index ea0d8880e01ad..5d2471f589eaa 100644
> --- a/sound/soc/codecs/ak4613.c
> +++ b/sound/soc/codecs/ak4613.c

[ ... ]

> @@ -792,19 +793,19 @@ static struct snd_soc_dai_driver ak4613_dai =3D {
> =20
>  static int ak4613_suspend(struct snd_soc_component *component)
>  {
> -	struct regmap *regmap =3D dev_get_regmap(component->dev, NULL);
> +	struct ak4613_priv *priv =3D snd_soc_component_get_drvdata(component);
> =20
> -	regcache_cache_only(regmap, true);
> -	regcache_mark_dirty(regmap);
> +	regcache_cache_only(priv->regmap, true);
> +	regcache_mark_dirty(priv->regmap);
>  	return 0;
>  }
> =20
>  static int ak4613_resume(struct snd_soc_component *component)
>  {
> -	struct regmap *regmap =3D dev_get_regmap(component->dev, NULL);
> +	struct ak4613_priv *priv =3D snd_soc_component_get_drvdata(component);
> =20
> -	regcache_cache_only(regmap, false);
> -	return regcache_sync(regmap);
> +	regcache_cache_only(priv->regmap, false);
> +	return regcache_sync(priv->regmap);
>  }

[Severity: Medium]
Does switching to priv->regmap still leave a use-after-free on priv and
priv->regmap when codec unbind races with suspend or resume?

Using priv->regmap only avoids dev_get_regmap() returning NULL during the
window between remove_nodes() and devm_component_release() returning.
Nothing in the ASoC core synchronizes snd_soc_suspend() or the asynchronous
card->deferred_resume_work (which runs after userspace thaws) with
snd_soc_card_unbind():

CPU0 (codec unbind)               kworker (deferred resume)
device_unbind_cleanup()
  devres_release_all()
    devm_component_release()
      snd_soc_card_unbind()
                                  snd_soc_card_resume_deferred()
                                    snd_soc_component_resume()
                                      ak4613_resume()
                                        priv =3D ...get_drvdata()
    devm_regmap_release()
      regmap_exit()
    kfree(priv)
                                        regcache_cache_only(priv->regmap,
                                                            false)
                                          <-- use-after-free

Once devm_component_release() returns, release_nodes() destroys and frees
the regmap and priv, so ak4613_resume() locks a destroyed mutex and writes
into freed memory.  If dev_set_drvdata(dev, NULL) runs before
snd_soc_component_get_drvdata(), priv is NULL instead.  The same race
applies to ak4613_suspend() and to the suspend and resume callbacks in
ak4619 and ak4642.

Fixing the race requires synchronizing snd_soc_suspend() and cancelling
card->deferred_resume_work during snd_soc_card_unbind() in the ASoC core.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221092433.3016=
793-1-m202672221@hust.edu.cn?part=3D1
