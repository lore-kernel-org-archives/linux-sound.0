Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511691;
	b=qxK9ktg2JdtLetyVYvcpxiL2Z3SyGkpC1BxCOiuc4SQ6d09BcDW1saPjsuAR52le/STW
	 i86dEnXukNAeATq5mdo5NHM2a6WQNmQZSuqlzVKNYDi9TNX48PXTr56UMLMZKCTVWwQJV
	 LIZBs68k0IDNL2PInAB5X7UiocKYL1mlz3cMQyh6Bpgf1GLKHDopP2B07cS+kLlEVsciR
	 lVEVXilNvH7ywBskQVop3J3DaSTUR+c7W6Q625EK4AqCsZVV/+RpzzQhTYdtmKUp5SDLm
	 bR585RGmzF6409XjYqVSZKvOzETND+zRUO/c3UfkKGZ/bj1SOlcAfJPKwq8XcuqAqcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511691;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=94s+KPQ2hEIbpShhmL25pn8nJhdvqfS1b8vXDXA4ODw=;
	b=slnwEneJelRSsOWQPHhllVgDdX22Lj/8zq0jkWuONlWaJ1zL/A06UkfOAqX/iTTichso
	 W/WZwtuv272UcuHC+nyoBF3xReW5FlF4St5T73GgjQBfE20qK1QJqQyEYUjpOH3OoVlIe
	 SMrff09qJ2KdlOmHcIoIpc4c22Ug57v777/iWp+uw9zmaOzgAnfw5Jn7ISsJQIdplP/Oo
	 nQa7u5/hg1QichlyhOBT6YLnrDhK0vyJkPBRJv3GPoTqWS80aarX+yRmU0NS6FKWUoJID
	 cA9DmIGZKAoT2QkbboQqe+TCesOe+IR8bjKZxYj3voOhxG3ejV6Hyc0E7+UjA0JR/2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOqexUVm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D009606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 12:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOqexUVm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCF3E1F00936;
	Thu, 17 Dec 2026 12:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511690;
	bh=94s+KPQ2hEIbpShhmL25pn8nJhdvqfS1b8vXDXA4ODw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AOqexUVmrPJ3INjFGAzRtf2x8Ii8kdAPKJeCbI4fb34mTSg39m72VbdY0Rwk4RtoF
	 Gcy/dnj2H2FjVI37S1ZM2klsYGa8ilo2T08GEE5koIgfDL1etEqaGcLhYeERckgN9b
	 zHWeK/6yuqFKLF0H44UYp/Vuqku4FEx/2phuq7OMFl8+l3enQwiCQ89zK8M+bhjAeX
	 oHobkIOu9msFuqY8K8Yad6uTfhwNDCPh5zA4gGqmA0V1y1grWwb9XTuloI6nhYC/xV
	 E6KA5+Xy7eUpWG0yOLFlO/oj9VMqynMY7MXrffAiwSuHBPiMfjqxf5/v/srAPjVpph
	 rsaeLTrxOUt8w==
Message-ID: <sashiko-outbox-275251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] ASoC: tas2781: Add support for TAS8501
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shenghao Ding" <shenghao-ding@ti.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217123233.2036-2-shenghao-ding@ti.com>
References: <20261217123233.2036-1-shenghao-ding@ti.com>
 <20261217123233.2036-2-shenghao-ding@ti.com>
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
Date: Thu, 17 Dec 2026 12:48:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: tas2781: dspbin_type_check() omits TAS8501 for
  fct_param_address
- [Medium] ASoC: tas2781: tasdevice_reset() writes TAS58xx swreset value
  on TAS8501
--

commit 10a41bc24d22e821b56e9faeeaee5069a4b97ddb
Author: Shenghao Ding <shenghao-ding@ti.com>

ASoC: tas2781: Add support for TAS8501

This patch adds TAS8501 support by introducing the TAS8501 chip ID, I2C
and OF match entries, and grouping TAS8501 with TAS2781 across the
firmware library and I2C codec driver.

> diff --git a/include/sound/tas2781.h b/include/sound/tas2781.h
> index 8d2621f9d1971..9aac0ea74d9ab 100644
> --- a/include/sound/tas2781.h
> +++ b/include/sound/tas2781.h
> @@ -140,6 +140,7 @@ enum audio_device {
>  	TAS5828,
>  	TAS5830,
>  	TAS5832,
> +	TAS8501,
>  	TAS_OTHERS,
>  };

[Severity: Medium]
Does placing TAS8501 after TAS5832 cause tasdevice_reset() to write the
wrong software reset mask?

When no reset GPIO is configured, tasdevice_reset() selects the reset
value with an open-ended comparison:

sound/soc/codecs/tas2781-comlib-i2c.c:tasdevice_reset() {
	...
			ret =3D tasdevice_dev_write(tas_dev, i,
				TASDEVICE_REG_SWRESET,
				tas_dev->chip_id >=3D TAS5802 ?
				TAS5825_REG_SWRESET_RESET :
				TASDEVICE_REG_SWRESET_RESET);
	...
}

Because TAS8501 >=3D TAS5802 is true, probe writes TAS5825_REG_SWRESET_RESET
instead of TASDEVICE_REG_SWRESET_RESET.  Since enum audio_device values are
exposed to userspace via the Tasdevice Chip Id control, matching the TAS58xx
chips explicitly in tasdevice_reset() avoids shifting existing chip IDs.

> diff --git a/sound/soc/codecs/tas2781-fmwlib.c b/sound/soc/codecs/tas2781=
-fmwlib.c
> index 81a78581406e7..6f09a36f42bb8 100644
> --- a/sound/soc/codecs/tas2781-fmwlib.c
> +++ b/sound/soc/codecs/tas2781-fmwlib.c
> @@ -2625,7 +2625,7 @@ static void tasdev_load_calibrated_data(struct tasd=
evice_priv *priv, int i)
>  	}
>  	k++;
> =20
> -	if (priv->chip_id =3D=3D TAS2781) {
> +	if (priv->chip_id =3D=3D TAS2781 || priv->chip_id =3D=3D TAS8501) {
>  		rc =3D tas2781_cali_preproc(priv, i);
>  		if (rc < 0)
>  			return;

[Severity: High]
Should dspbin_type_check() in this file also check for TAS8501?

sound/soc/codecs/tas2781-fmwlib.c:dspbin_type_check() {
	...
	if ((tas_priv->dspbin_typ !=3D TASDEV_BASIC) &&
		(ppcver < PPC3_VERSION_TAS5825_BASE ||
		tas_priv->chip_id =3D=3D TAS2781))
		tas_priv->fw_parse_fct_param_address =3D
			fw_parse_fct_param_address;
}

For a TAS8501 Beta DSP firmware with ppcver >=3D PPC3_VERSION_TAS5825_BASE,
tas_priv->dspbin_typ is set to TASDEV_BETA while fw_parse_fct_param_address
remains NULL.  tasdevice_dspfw_ready() then skips parsing the calibration
parameter addresses, leaving fct_par_addr and cali_reg_array zeroed.

Later calibration paths check dspbin_typ !=3D 0 and use those zeroed
addresses, so Calibration Start ends up bulk-writing 4 bytes to register 0
(Book 0 Page 0 registers 0x00..0x03) in sngl_calib_start() and calibration
readbacks read register 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217123233.2036=
-1-shenghao-ding@ti.com?part=3D2
