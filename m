Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439447;
	b=Ci4u3U86yL7NkzsQHWH5Q52ZTKRRtRRuKYlJJ6CAA+0jkVIRni7FBM6L+01v18mawjKH
	 A2Td9t0PGLAeY9/fCc61OLrP9g66QuCNHTW1+FYrgwqZitPGTCBRQfvTD7m5429JXM2cc
	 hIgIFDLaRUC2y7WYnK/O0IMuw1JZM2S6gKnToLe4UlTJnTGFpQ/k/gnD74CXv30fadTUG
	 OQ9+SFnIJExJF3yXBXh5wiu6kQAoF5XDatzDIXKbgzfc5ZlnwAXLIedSRR5PJIBQ8lXhr
	 13CnFOtCT5fSnaOelC7J2jLUg4cm++wiCyvy4t5cV3em/CtulspnxJADsetibp7D3wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3kpuGL6Do+Og6h/kscvweGT0GcyYhTd2dhXhWTpXhEw=;
	b=MoksTWmArkXlspg7jLQC9mvJYEPi/1dZG+3htQO+QywA8ABOx0mo4t24SJmTM2+A/ggQ
	 g8zF5Wq0QVVlXqFeli/wVzFpnZspp/PtIp+ediC5dWkQey9x3KsR73+g3zVYn7JBoI/Fr
	 O0bzcLHnnDRR+broPsZomIS+/BMH3Mu0i+qknlZF9UCz+KZhMY1DNPByvDg9hFKyh84tH
	 2ujy4SwDXwR0pflJgJAdMlFySC85HspBkGuTbFI2741VPapgkShEzn4scHuKU0c3mC1d2
	 Waw6sggmpB/ZLAQ+RfCq8CCTtqVPasdzooQ/fdWfCOjLMejz1r3QF/M+a+wKVq4vU/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VudS94/y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413EA606A31D;
	Wed, 16 Dec 2026 16:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VudS94/y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35A61F00936;
	Wed, 16 Dec 2026 16:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439447;
	bh=3kpuGL6Do+Og6h/kscvweGT0GcyYhTd2dhXhWTpXhEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VudS94/yxg4TDHEezVpu+dkKcTuKiAPqt0qsFC6Uxgj1BKF5Z76cJLBPj5K2aor1Q
	 vjP30fJBJTDCex9CuH+2ZI2QN9gWtDzuLbJZ2ggRB5Sog1CPNo5Z1ulZqx0K/Q/3k1
	 JFrYuPVba5tU3fTs1zedcLoFLw9AY00MsndnHQ7LWGOnzqjBxS6FupIheicQgh8vkm
	 OqQsIOIrDheVUTHhUsS2ZF/eRee/G3TlVxU3SDqLpyS4oAcwETfIYijupqoantAK5F
	 sYDy8AhX5qOHgkxQs+nGne8iBS9jtn8yBNMLaWmWLZ/KdTtLn8Uh6eipTqVT4xz66m
	 hAlhgP+eELaKg==
Message-ID: <sashiko-outbox-273509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 4/4] ASoC: audio-iio-aux: Support gain-ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <c766b1a7d76514a075efb4a95a8c15c802459703.1797436020.git.chleroy@kernel.org>
References: <cover.1797436020.git.chleroy@kernel.org>
 <c766b1a7d76514a075efb4a95a8c15c802459703.1797436020.git.chleroy@kernel.org>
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
Date: Wed, 16 Dec 2026 16:44:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: audio-iio-aux: OF-only gain-ranges parsing breaks
  fwnode/!OF probe
- [Medium] ASoC: audio-iio-aux: INT_MIN..INT_MAX gain-ranges overflows
  32-bit counts
- [Medium] ASoC: audio-iio-aux: signed int overflow in
  audio_iio_aux_get_volsw()
--

commit 381f8b767029ca074a4c75f2126b6cc19b81b0d2
Author: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

ASoC: audio-iio-aux: Support gain-ranges

This commit adds support for the optional gain-ranges property to
audio-iio-aux using the shared gain range helpers, exposing controls
ordered by increasing gain with dB TLV metadata.

> diff --git a/sound/soc/codecs/audio-iio-aux.c b/sound/soc/codecs/audio-ii=
o-aux.c
> index 82dbba56ec610..08339c44f52f2 100644
> --- a/sound/soc/codecs/audio-iio-aux.c
> +++ b/sound/soc/codecs/audio-iio-aux.c

[ ... ]

> @@ -57,6 +72,27 @@ static int audio_iio_aux_get_volsw(struct snd_kcontrol=
 *kcontrol,
>  	if (ret < 0)
>  		return ret;
> =20
> +	if (chan->gain_ranges) {
> +		const struct snd_soc_gain_ranges *ranges =3D &chan->gain_ranges->table;
> +		unsigned int index =3D 0;
> +		unsigned int i;
> +
> +		for (i =3D 0; i < ranges->nb_ranges; i++) {
> +			const struct snd_soc_gain_range *range =3D &ranges->tab_ranges[i];
> +
> +			if (val >=3D min(range->min.io_val, range->max.io_val) &&
> +			    val <=3D max(range->min.io_val, range->max.io_val)) {
> +				ucontrol->value.integer.value[0] =3D index +
> +					(range->min.io_val <=3D range->max.io_val ?
> +					 val - range->min.io_val :
> +					 range->min.io_val - val);
> +				return 0;
> +			}
> +			index +=3D range->nb_points;
> +		}
> +		return -ERANGE;
> +	}

[Severity: Medium]
Can the subtraction here overflow signed int when a gain range spans more
than INT_MAX?

audio_iio_aux_parse_gain_ranges() allows endpoints across INT_MIN..INT_MAX,
while val and range->min.io_val are signed 32-bit ints.  Unlike
snd_soc_gain_ranges_to_value(), which widens to s64, subtracting them
directly triggers signed integer overflow.

On 32-bit kernels, assigning the unsigned int result to signed long
ucontrol->value.integer.value[0] also yields a negative value whenever the
index exceeds LONG_MAX.

[ ... ]

> +static int audio_iio_aux_parse_gain_ranges(struct device *dev,
> +					   struct audio_iio_aux_ranges *ranges)
> +{
> +	unsigned int initial;
> +	int ret;
> +
> +	ret =3D snd_soc_gain_ranges_parse(dev, &ranges->table, "gain-ranges",
> +					INT_MIN, INT_MAX, &ranges->max, &initial);
> +	if (ret)
> +		return ret;
> +	ranges->initial_raw =3D snd_soc_gain_ranges_to_value(&ranges->table, in=
itial);
> +	return 0;
> +}

[Severity: Medium]
Does passing INT_MIN and INT_MAX to snd_soc_gain_ranges_parse() overflow
the 32-bit point counts in gain-ranges.h?

sound/soc/codecs/gain-ranges.h:snd_soc_gain_ranges_parse() {
    ...
		range->nb_points =3D abs_diff(range->min.io_val, range->max.io_val) + 1;
		*kctrl_max +=3D range->nb_points;
	}
	*kctrl_max -=3D 1;
    ...
}

abs_diff() preserves signed int, so a span of INT_MAX or more overflows
signed 32-bit arithmetic.  For INT_MIN..INT_MAX, nb_points wraps to 0 and
*kctrl_max underflows to UINT_MAX, making snd_soc_gain_ranges_to_value()
hit WARN(1) during probe (with wrong initial_raw) and on every write.

Multiple ranges can also wrap *kctrl_max and corrupt the TLV bounds.  Even
without 32-bit wraparound, a ranges->max above LONG_MAX overflows
uinfo->value.integer.max to a negative long on 32-bit kernels and makes
audio_iio_aux_put_volsw() reject indices above LONG_MAX.

[ ... ]

> @@ -274,10 +376,23 @@ static int audio_iio_aux_probe(struct platform_devi=
ce *pdev)
>  			return dev_err_probe(dev, ret, "failed to read snd-control-invert-ran=
ge\n");
>  	}
> =20
> +	if (device_property_present(dev, "gain-ranges")) {
> +		ret =3D audio_iio_aux_parse_gain_ranges(dev, &iio_aux->gain_ranges);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "failed to parse gain-ranges\n");
> +	}

[Severity: Medium]
Will this break probe on non-OF platforms or builds without CONFIG_OF?

audio_iio_aux_probe() uses device_property_present() and
SND_SOC_AUDIO_IIO_AUX has no OF dependency, but snd_soc_gain_ranges_parse()
reads dev->of_node with of_property_* helpers.  On a software_node or ACPI
device (or with CONFIG_OF=3Dn), probe fails with -EINVAL or -ENOSYS.

Converting snd_soc_gain_ranges_parse() to device_property_* helpers would
keep the driver firmware-agnostic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797436020.gi=
t.chleroy@kernel.org?part=3D4
