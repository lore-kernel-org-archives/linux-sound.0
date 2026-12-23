Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068954;
	b=hdmMjh1GA+tf9GZ9q9AZJmsSaQ9q3kgBWqIeyOWHP0WpnLF7oXP4jszCaAit/8qHNNEf
	 /VyzE+P7Y3kvyXFqzKgTgGc7rB2b9AGTl3H/NdS6LNkftxyA0eX4G4dKQgyBG0juysfF9
	 bbEhrBdtCWufmIPzUC40kFZLIT7gzdAP2qNjIiaKvth5bYQloc0AARlQX6gzoVm07Acet
	 12DenJ0oBl3esmWcfAvyyT3/3WSTKHPZHby+i98/+cxlpYlPkS+e7ZGWIjRcg76IcColV
	 3BiM3TLiaY7lbeV4OzVc0lNf6FO9wHywlRSBKSmiijIE5H1xx5oe0fUTYJwnLDTZrqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AI7dTFGZGzqCRITbOF6/lMAt2Oq4xLCIt3yEL0hXjQ0=;
	b=WcK3FvSUhmWjkKnuruVbfM6wdEaWMSMhOyntK4PauIr7XNv8MSw7ST87eAnDJZmk07qS
	 3h4kChKUDoCUcWzTQoMxPawGfo0TUECYdgmAJ4c6DRqMHCQa4+wopc4+9raxfk07VnRpi
	 nij5FgwQpIr4BvHNsJyZpXl/Wb8/kpUPgwIv6VYhmh6unWeWNcxTtFHA2RFrPBqWyAwWe
	 kb4LwSIBbsl93+wc+JxT7CJnUGftdAc8VtmMqP70aMwL1j840yuYQr09LyP3lxTej5xMZ
	 NZk7t7S3viA9eYTfdJQuvlL0vNBGFUu2FjlL49GqqtN6yHuF8qHioLplZ4sgXLJzV7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DystrFbK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BB4606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 23:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DystrFbK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 867591F000D9;
	Wed, 23 Dec 2026 23:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798068953;
	bh=AI7dTFGZGzqCRITbOF6/lMAt2Oq4xLCIt3yEL0hXjQ0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DystrFbK1ACpIG8sfMYd2WtknsEc2ClJobR+cmhcf41Uxpt6hs+Y4sKuOOJcpKbRF
	 tQvbxZsjj+ly2n8IPxmJgYR6Rv1slxbIrAQNsYSSLJAviqCIKoizuZYTGpOa/PIseR
	 9EMwFFPehfMm3CrcJZRIi/HRqdSF8EUGtHMR3cT8dkClzcm6ea7RytFSDEC0XU7pP3
	 +W5VoTgTbtHR3yx/Qhyu1sV0BZMyQJwtkUrp8GHK76hjV9ZBSd1o6nlXh3jtAT+qph
	 zYQD3kGS9xBB4gA4mp6U+Ll1TjLvMdwvTvQL/i/K0MEZ8dplGlxyBtb08RJ/8AFD8U
	 ca4HawRIrd/LA==
Message-ID: <sashiko-outbox-286656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/5] ASoC: ts3a227e: Recover jack state after failed
 register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261223232038.1335323-2-mauriziocasciano7@gmail.com>
References: <20261223232038.1335323-1-mauriziocasciano7@gmail.com>
 <20261223232038.1335323-2-mauriziocasciano7@gmail.com>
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
Date: Wed, 23 Dec 2026 23:35:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: ts3a227e: missing dev_free in ts3a227e_jack_ops leaves
  dangling card
- [Low] ASoC: ts3a227e: ts3a227e_card_ready() probes internal ASoC
  card->mutex
--

commit fd1da9d48719ce7343952fd4d0dac7eccab61ce1
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This commit serializes jack IRQ handling, delayed recovery work, jack
registration, and PM in the ts3a227e driver.  It also adds retry logic for
failed register reads and ALSA device callbacks tied to the card lifetime.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..052e96f402fa8 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> +	struct snd_soc_card *card =3D ts->jack->card;
> +
> +	/*
> +	 * Registration runs inside card bind. Wait for its final DAPM sync.
> +	 * Disconnect can take our lock during teardown, so never block here.
> +	 */
> +	if (!ts->bound) {
> +		if (!mutex_trylock(&card->mutex))
> +			return false;
> +		mutex_unlock(&card->mutex);
> +		ts->bound =3D true;
>  	}
> +
> +	return snd_power_get_state(card->snd_card) =3D=3D SNDRV_CTL_POWER_D0;
>  }

[Severity: Low]
Should ts3a227e_card_ready() use snd_soc_card_is_instantiated() instead of
probing card->mutex directly?

card->mutex is an ASoC-core internal lock managed with lockdep subclasses v=
ia
snd_soc_card_mutex_lock*().

In addition, ts3a227e_restart() resets ts->bound on every resume and rebind,
so active runtime PCM operations holding card->mutex (such as
snd_soc_runtime_calc_hw()) can make ts3a227e_card_ready() spuriously return
false and defer jack reporting into TS3A227E_WAIT_CARD backoff polling.

[ ... ]

> +static const struct snd_device_ops ts3a227e_jack_ops =3D {
> +	.dev_register =3D ts3a227e_register,
> +	.dev_disconnect =3D ts3a227e_disconnect,
> +};
> +
> +static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
> +{
> +	int ret;
> +
> +	guard(mutex)(&ts->lock);
> +	if (jack && ts->card && ts->card !=3D jack->card->snd_card)
> +		return -EINVAL;
> +	if (jack && !ts->card) {
> +		ret =3D snd_device_new(jack->card->snd_card, SNDRV_DEV_JACK, ts,
> +				     &ts3a227e_jack_ops);
> +		if (ret)
> +			return ret;
> +		ts->card =3D jack->card->snd_card;
> +	}

[ ... ]

> @@ -270,7 +593,19 @@ static int ts3a227e_get_jack_type(struct snd_soc_com=
ponent *component)
>  	return SND_JACK_HEADSET;
>  }
> =20
> +static void ts3a227e_component_remove(struct snd_soc_component *componen=
t)
> +{
> +	struct ts3a227e *ts =3D snd_soc_component_get_drvdata(component);
> +
> +	if (ts->card) {
> +		snd_device_free(ts->card, ts);
> +		ts->card =3D NULL;
> +	}
> +	ts3a227e_enable_jack_detect(component, NULL);
> +}

[Severity: High]
Can omitting .dev_free from ts3a227e_jack_ops leave ts->card dangling and
cause a use-after-free in ts3a227e_component_remove()?

In snd_soc_card_bind(), snd_soc_card_probe() runs before
snd_soc_card_link_components_probe() and snd_soc_card_aux_probe().  With
simple-audio-card, simple_soc_probe() -> simple_util_init_aux_jacks() calls
ts3a227e_bind() while component->card is still NULL, caching ts->card.

If snd_soc_card_link_components_probe() then returns -EPROBE_DEFER,
snd_soc_card_cleanup_resources() skips both ts3a227e_disconnect() (state is
SNDRV_DEV_BUILD) and ts3a227e_component_remove() (component->card is NULL),
and snd_card_free() frees struct snd_card with ts->card still set.

On rebind, simple_util_init_aux_jacks() returns early because priv->aux_jac=
ks
is already allocated, so ts->card stays dangling when the component attache=
s.
Later removal calls snd_device_free(ts->card, ts), walking card->devices in
freed memory (and any rebind with a new snd_card fails with -EINVAL).

ts3a227e_component_remove() also reads and clears ts->card without holding
ts->lock.  Adding a .dev_free callback that takes ts->lock, clears ts->card,
ts->jack, and ts->online, and calls ts3a227e_stop() (and locking ts->card in
ts3a227e_component_remove()) would prevent both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223232038.1335=
323-1-mauriziocasciano7@gmail.com?part=3D1
