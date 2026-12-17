Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526216;
	b=IWEU9ujIvkvMpsXI5VSUO7WXwIZFud+9oeyXXkNOvXNjs1fpHqjJ5ug/4k/NIDVKR6aF
	 MDePRZ8G1BatwE7suK/FQZWQk2UtLDTA9VyyVdemjvtoALJ1F/7M1gKUd6ZQfgRDTBFmG
	 3LVYihIzSTmHmiXBI03K9UEo1CPsUJ19sDpjWM1RdPe+atCLyiMIaTNeSsknbGXZcWzky
	 PRNMtImnfHafah07eUiNl+G9fUzvwDJsDsjFzxIws5FWV5X2oPqzCNGCAg7OnXdTpxVaj
	 EfHfSXmr46MdUDFvnfBO6nruE3CzeB+7t9AQ3nNVHcZLtaLoEX0/F56cvnl4nJBFgqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=leYljRqlgiHGhgRx0gPNhm1DhbuJVqSRQvgGEuq4gx0=;
	b=412ZywRvpjNbc6ZjKqYJ3udNzsGp2XhuiX0TGjssr5FJgcKJue5nPOs2jqq7iw8tP5Y2
	 6d+jLDhIcMRKQZspnKD37q9VwgW5nlcS4q3R3AWZWAUiIgakCrSMOU4Nf9Wr8OHxXpeEX
	 GRIKCbYKgWCA6tjG58C1lXCR/mRlnNJ0Q1ysAvZGpdOZ7nxgU2ltYfazATMBnpQwy4/tu
	 qg7f9hwVLJraYWYR9+FzXXgLgFxkg/gW3j5WC7dZbzUEreaPgQMoOOufVdcfeKth12rYl
	 RgSRwsMs1wRC5RwkAEt/jU+QyB772GPnrrvCKHQBcYzhpnQCz1e+/2ydOJUhaUK1quw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Bq/HHlaV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4752F606A331
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 16:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bq/HHlaV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4E6E1F000D9;
	Thu, 17 Dec 2026 16:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526215;
	bh=leYljRqlgiHGhgRx0gPNhm1DhbuJVqSRQvgGEuq4gx0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bq/HHlaVvA1ov3LxrnjCKeV7koezNB2HMaM8NrHNnCLm9P0b1flZDnoeOqNQOrcOK
	 ARmghQfuaammDqrZeYSy8mQ6+1RAXD6x3R5H6DClMqIRVLQ49VuhgWge6lFxJ5Mi7b
	 zyKM1E4tGYNcP5zzzLVARU7hQm4CnGvvuf8ZG2eWHpEeEtgwZEZgMkVamYJ5E5qJTI
	 fx9iMlj+kU4INiNNg9HKyzYpeRfxrjy8BKm/UqpO401RWwLm5hriqpEJWJTc6jSDxM
	 skGzgcSvK3t2uUCZMw1IOX+l+V2MerEJiPdFqa4fwSIByJvDSq17Qw9S6tnh8suWhU
	 J9ipqmmtawOag==
Message-ID: <sashiko-outbox-275697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: simple-card-utils: Fix use-after-free of
 c2c_params on re-bind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Fitzgerald" <rf@opensource.cirrus.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217163525.2581664-1-rf@opensource.cirrus.com>
References: <20261217163525.2581664-1-rf@opensource.cirrus.com>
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
Date: Thu, 17 Dec 2026 16:50:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: simple-card-utils: devm alloc on card_dev races with
  unbind teardown
--

commit 0e558903f10364f5287b88b3cb2b67911d5e3fc1
Author: Richard Fitzgerald <rf@opensource.cirrus.com>

ASoC: simple-card-utils: Fix use-after-free of c2c_params on re-bind

This commit changes simple_init_for_codec2codec() to allocate c2c_params
with devm_kzalloc_obj() against the card device instead of rtd->dev so that
the memory is not freed while dai_link->c2c_params still references it acro=
ss
a card unbind and rebind.

> diff --git a/sound/soc/generic/simple-card-utils.c b/sound/soc/generic/si=
mple-card-utils.c
> index 2316ab3e79f18..17ef467039a72 100644
> --- a/sound/soc/generic/simple-card-utils.c
> +++ b/sound/soc/generic/simple-card-utils.c
> @@ -642,6 +642,7 @@ static int simple_init_for_codec2codec(struct simple_=
util_priv *priv,
>  				       struct simple_dai_props *dai_props)
>  {
>  	struct snd_soc_dai_link *dai_link =3D rtd->dai_link;
> +	struct device *card_dev =3D simple_priv_to_dev(priv);
>  	struct snd_soc_component *component;
>  	struct snd_soc_pcm_stream *c2c_params;
>  	struct snd_pcm_hardware hw;
> @@ -673,8 +674,15 @@ static int simple_init_for_codec2codec(struct simple=
_util_priv *priv,
>  		goto end;
>  	}
> =20
> +	/*
> +	 * The dai_link is devm allocated against card_dev: see simple_util_ini=
t_priv().
> +	 * Memory it points to must also be allocated against card_dev so it
> +	 * isn't freed while the dai_link is still pointing at it.
> +	 * During a card rebind rtd->dev can be removed but the card and
> +	 * dai_link memory is preserved.
> +	 */
>  	ret =3D -ENOMEM;
> -	c2c_params =3D devm_kzalloc_obj(rtd->dev, *c2c_params);
> +	c2c_params =3D devm_kzalloc_obj(card_dev, *c2c_params);
>  	if (!c2c_params)
>  		goto end;

[Severity: Low]
Can allocating c2c_params on card_dev race with driver unbind and leak the
devres entry?

If the initial probe defers in snd_soc_card_bind(), the card is placed on
unbound_list_head with dai_link->c2c_params still NULL and
devm_snd_soc_card_bind_release() registered on card_dev.  Unbinding card_dev
concurrently with snd_soc_component_register() can then interleave as:

CPU0                                CPU1
snd_soc_component_register()        __device_release_driver()
  mutex_lock(&client_mutex)           simple_util_remove()
                                      devres_release_all(card_dev)
                                        remove_nodes() /* drains list */
                                        release_nodes()
                                          snd_soc_unregister_card()
                                            mutex_lock(&client_mutex)
  snd_soc_card_rebind()
    ...
      simple_init_for_codec2codec()
        devm_kzalloc_obj(card_dev, ...)  <-- added after drain
  mutex_unlock(&client_mutex)
                                            /* returns; node leaked */

Because simple_util_remove() does not unregister the card or synchronize wi=
th
client_mutex, devres_release_all() drains card_dev->devres_head once before
blocking on client_mutex inside snd_soc_unregister_card().  When CPU0 drops
client_mutex, devres_release_all() does not re-drain card_dev->devres_head,
leaving c2c_params stranded on the unbound device until card_dev is destroy=
ed
or bound and unbound again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217163525.2581=
664-1-rf@opensource.cirrus.com?part=3D1
