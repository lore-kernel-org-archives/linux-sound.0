Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884400;
	b=D4eOOGjlIRDP+gtUjuVV8+Q7+0NY/yP6kVBVyovSw+g4ZGx6MxFbD5u9X6ITBkfiFps8
	 h7zMQMnnCvA8MJ7WZhR3mCzitJjyjjRGod0dC52TELaG7HzKIMnupyCQt+oSgPIj48k4R
	 sICHIB8lJCxTvGKMJtkWj3Um8kEMfdCxbwN5QPAG0kt9Jwuef7PBOjxdqPF3caumOYe87
	 zpqKwMXgRiMgJnUYbutRCsh+RHj5Ym3f9rBcNpBxwVKFM92xzIP3B3XXgd6XKj603gMkW
	 I5PiGtGeZfRUU4QowA5G2FgHNu0zABPf5S+DDg7iijyNQeBjmLO3RJH250AAGMjoo5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=29xtbRbrXSjBv3rSjWgnjmPqDyLONhTsPuAQ+WdNM2Y=;
	b=vN1+4UP24zGcU04sdf5878bLZ5VovU/FlIlg6qV75T0R+/ELlxfNhP/PaP8Yu3Twfk5T
	 WwrpfWRJ/AO/Jdod+e7jO91l0Iqmm/n+gjbcYZbcUKWHOJXhawg/d5juHeUf9538bvm1w
	 X1fMKBImiejVqGlpTzihhi89Qh7+SqA7u/dEqtSGFVOE1cjQtVfRFCX1ZKgkZ9R26RJ/q
	 57rZ2fLTmK7rH7kazA3UtgJUOHOKscw22NcTARgugixvYo7NmPnuEVllCwuj+LQm6vQAe
	 gv5FdlqHdiw3DFtfbDNwnz16T88zFUvJ3vvl/OalkLUSDwjORpj1qLt0/WqUjJNnwtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcM+BLDy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1462C606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 20:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcM+BLDy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC51B1F000D9;
	Mon, 21 Dec 2026 20:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884399;
	bh=29xtbRbrXSjBv3rSjWgnjmPqDyLONhTsPuAQ+WdNM2Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EcM+BLDy0rRiV6rZzJ9gS+BQpcKrfXNdnK5JEFX1iOG8i4QEAc3RTXWhAbeqgc6nk
	 BOnMeNOWS9m6pepXyS2Zl9To0cvrIarCMtMd75GjxmhDI+RYsd8ExNhaw27Q7NY/vc
	 HkHvHEH8LRF71zsncd46pbR5MD/QXQGO6sIokWBnaqWEEaTeMt0Uc5wljO8Mz+p5RE
	 MNZfP/FfRGfl9Bc++TpVEbHckcSsu6J4liUIjSCLRtU4t/33oDqseuEz+9hhdYze5O
	 W1jaqCr5jAGB7/m6cuwQz5zrXCxPkznOHS2GidszCy8S5z4hHuavKJzXGuAjwKCTJA
	 JvrcK2Ui+ZyaQ==
Message-ID: <sashiko-outbox-283225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] ASoC: Drop __maybe_unused for various *_device_id
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
Cc: linux-sound@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <c9b9478eb6e1fe82cfb701b7030f07214d1f2435.1797875522.git.u.kleine-koenig@baylibre.com>
References: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
 <c9b9478eb6e1fe82cfb701b7030f07214d1f2435.1797875522.git.u.kleine-koenig@baylibre.com>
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
Date: Mon, 21 Dec 2026 20:19:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: gtm601: NULL dereference in gtm601_platform_probe() on
  ACPI PRP0001
- [Medium] ASoC: ak5558: AK5552 misidentified as AK5558 in
  ak5558_i2c_probe() via ACPI
--

commit 046c0b831c8259826fe3d4779b7e0f519d8031d1
Author: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

ASoC: Drop __maybe_unused for various *_device_id

This commit removes __maybe_unused from of_device_id and acpi_device_id
tables across 29 ASoC drivers and drops the corresponding of_match_ptr()
and ACPI_PTR() wrappers from their driver structs.

> diff --git a/sound/soc/codecs/ak5558.c b/sound/soc/codecs/ak5558.c
> index 9cebcaf8b74c5..8e800ae1d34ad 100644
> --- a/sound/soc/codecs/ak5558.c
> +++ b/sound/soc/codecs/ak5558.c

[ ... ]

> @@ -504,7 +504,7 @@ MODULE_DEVICE_TABLE(of, ak5558_i2c_dt_ids);
>  static struct i2c_driver ak5558_i2c_driver =3D {
>  	.driver =3D {
>  		.name =3D "ak5558",
> -		.of_match_table =3D of_match_ptr(ak5558_i2c_dt_ids),
> +		.of_match_table =3D ak5558_i2c_dt_ids,
>  		.pm =3D pm_ptr(&ak5558_pm),
>  	},
>  	.probe =3D ak5558_i2c_probe,

[Severity: Medium]
Can removing of_match_ptr() cause an AK5552 to be misidentified as an
AK5558 on CONFIG_OF=3Dn, CONFIG_ACPI=3Dy builds?

With of_match_table unconditionally set, an ACPI PRP0001 device with
compatible "asahi-kasei,ak5552" can now probe this driver.  However,
ak5558_i2c_probe() still calls of_device_get_match_data(&i2c->dev), which
returns NULL under CONFIG_OF=3Dn.

Because AK5558 is 0 in enum ak555x_type, casting NULL to dev_id silently
hits case AK5558 and registers the 8-channel AK5558 component and DAI
instead of AK5552.  Using device_get_match_data() or i2c_get_match_data()
in ak5558_i2c_probe() would handle ACPI PRP0001 match data properly.

[ ... ]

> diff --git a/sound/soc/codecs/gtm601.c b/sound/soc/codecs/gtm601.c
> index 1f165e46701f6..19272fccf1e8d 100644
> --- a/sound/soc/codecs/gtm601.c
> +++ b/sound/soc/codecs/gtm601.c

[ ... ]

> @@ -96,7 +96,7 @@ MODULE_DEVICE_TABLE(of, gtm601_codec_of_match);
>  static struct platform_driver gtm601_codec_driver =3D {
>  	.driver =3D {
>  		.name =3D "gtm601",
> -		.of_match_table =3D of_match_ptr(gtm601_codec_of_match),
> +		.of_match_table =3D gtm601_codec_of_match,
>  	},
>  	.probe =3D gtm601_platform_probe,
>  };

[Severity: Medium]
Does dropping of_match_ptr() introduce a NULL pointer dereference in
gtm601_platform_probe() when probing an ACPI PRP0001 device?

On CONFIG_OF=3Dn, CONFIG_ACPI=3Dy builds, an ACPI PRP0001 device matching
"option,gtm601" can now bind.  gtm601_platform_probe() then gets NULL from
of_device_get_match_data() and passes it with num_dai =3D 1 to
devm_snd_soc_register_component().

Because soc_component_dev_gtm601 sets endianness =3D 1,
snd_soc_component_register() passes &dai_drv[0].playback to
convert_endianness_formats() and dereferences NULL.  Using
device_get_match_data() and checking for NULL would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797875522.gi=
t.u.kleine-koenig@baylibre.com?part=3D3
