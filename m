Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615664;
	b=fnuSMdP4CkHosXML1rpr3eDVo0YgwUjJQ7W4Z16dvI3TPANCnjQPdLqVzOhtJJM5J455
	 DZEDXIP6AFjmUt2FPu8YDh1aoOoqvcPal0btipalFbAz+nhFaYH0/D3lBP79gFdKhgxWh
	 fp4EB+hsQWlezlFfWFm4+zMr6BMVP0JoRHJ1p2lMWDob9HRoAtb2UWi68kuNOMCyGLDMZ
	 vTvDtbaMLJH6DPYkVjNrVRUpw9AkvJHGn2sMEAmeZLKcbjSY0hSH/XLCEF1Z0vHvmkZtS
	 y1K++nn6U/Gdc53hUSohHbSw7AaLL3+jpafKelCgOm1wRG5LSxkQyZMPyEik/85LIJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615664;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6YnTeHWTPm4u9scdgLl30ho9X8cBjFNx8cRxCnAFlJE=;
	b=U3bqUkLBfssD5GAMTkMoVv99PnwEuTIU5c+RPebq4z5pS8Amg1LVue9y4K0XJyNcCGuU
	 o8ffEGHBBBQckLca7ND6QfMa95dvSgxYRL3iVHiitTcREhReb0OL+CWgLf9QEJBFDiHqN
	 PA7Tbi2MCpSlHY+N92NilwVrynIu4b4PrZ8KulkRs+UiOQpRkF8rQdBwTbxaau1X3efDx
	 x+xFY62POLzw6m+ixqNDTHdf6GwwP15MNsf7YNR3eGMqAO4mkfjpsSZwEcQXocpUMVnAx
	 7Le6dcInl9u5E/S5GsrLlRVyZpVqEERGHQ8TAoasoA8FQplvOE7TPT9HaYN5HT4VIXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzHbJjK4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CCE606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 07:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzHbJjK4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECFEC1F000DB;
	Wed, 30 Dec 2026 07:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798615664;
	bh=6YnTeHWTPm4u9scdgLl30ho9X8cBjFNx8cRxCnAFlJE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PzHbJjK4atQLQlZPW4NQrBpF0ZGoOypuVkwfSPXVuLL486egtj9Et2HHFvy4VScjY
	 XkfwSDHiyiUycKts/FoQwgNcqZPU5uWjVwKmMGNXiU/JhL75bMRwU4R++oczrktXqj
	 igTw3xE9yrw4St93LJp+smUVV8HZZDiRGDD5olP35lGxQDbI7cas7M8lQeUc/m39aT
	 WG8z5iHFAfgWdJjmkZbk7mtdbfRDr7X9BaqM8xqkHuja4XccpkgyMNk1moMUVKOV2a
	 FbZAlV9g3+KBiGlIbEP+b55Z0Phz38JbpficURXG5MgEySkgTYgBkbUetLsL0+ml/J
	 G91mtWRzdbZxA==
Message-ID: <sashiko-outbox-292432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: es9356: Add support for inverted jack-detect
 polarity
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Yi" <zhangyi@everest-semi.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261230071817.4069-1-zhangyi@everest-semi.com>
References: <20261230071817.4069-1-zhangyi@everest-semi.com>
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
Date: Wed, 30 Dec 2026 07:27:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: es9356: jd_inverted missed for software-node properties
  in io_init()
- [Low] ASoC: es9356: duplicated DMI inverted-polarity write in
  es9356_register_init()
--

commit 642bf1056f3e6793cdd58ad69e4b499260a7c01a
Author: Zhang Yi <zhangyi@everest-semi.com>

ASoC: es9356: Add support for inverted jack-detect polarity

This commit adds support for the "everest,jack-detect-inverted" device
property to set ES9356_HP_TYPE_JD_INV in ES9356_HP_TYPE during codec
register initialization.

> diff --git a/sound/soc/codecs/es9356.c b/sound/soc/codecs/es9356.c
> index b2d54ffd5e731..f93717a36d813 100644
> --- a/sound/soc/codecs/es9356.c
> +++ b/sound/soc/codecs/es9356.c

[ ... ]

> @@ -847,7 +849,8 @@ static int es9356_register_init(struct es9356_sdw_pri=
v *es9356)
>  	    dmi_match(DMI_BOARD_NAME, "WUJIE Series-U4GPLNAV"))
>  		regmap_write(es9356->regmap, ES9356_HP_TYPE, 0x08 | BIT(4));
>  	else
> -		regmap_write(es9356->regmap, ES9356_HP_TYPE, 0x08);
> +		regmap_write(es9356->regmap, ES9356_HP_TYPE, 0x08 |
> +		     (es9356->jd_inverted ? ES9356_HP_TYPE_JD_INV : 0));

[Severity: Low]
Can the MECHREVO WUJIE DMI check be folded into es9356->jd_inverted so
this writes ES9356_HP_TYPE in one place using ES9356_HP_TYPE_JD_INV?

Keeping a separate branch with raw BIT(4) duplicates the register write
and leaves es9356->jd_inverted false on that platform if later code
checks it.

[ ... ]

> @@ -880,6 +883,9 @@ static int es9356_sdca_io_init(struct device *dev, st=
ruct sdw_slave *slave)
>  	struct es9356_sdw_priv *es9356 =3D dev_get_drvdata(&slave->dev);
>  	int ret =3D 0;
> =20
> +	es9356->jd_inverted =3D device_property_read_bool(&slave->dev,
> +							"everest,jack-detect-inverted");
> +
>  	if (es9356->hw_init)
>  		return 0;

[Severity: Medium]
Does reading "everest,jack-detect-inverted" in es9356_sdca_io_init() miss
properties attached via a machine-driver software node?

SoundWire attaches the slave and invokes es9356_sdw_update_status() ->
es9356_sdca_io_init() at probe time, running es9356_register_init() once
before asoc_sdw_es9356_init() attaches board properties via
device_add_software_node() ahead of snd_soc_register_card().

Because es9356_register_init() only runs when !es9356->first_hw_init and
neither es9356_sdw_component_probe() nor es9356_set_jack_detect() updates
ES9356_HP_TYPE, the property is silently ignored and later resumes replay
the cached 0x08 value, leaving jack detection inverted.

Parsing the property and updating ES9356_HP_TYPE in
es9356_sdw_component_probe() or es9356_set_jack_detect() would cover
software-node properties as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230071817.4069=
-1-zhangyi@everest-semi.com?part=3D1
