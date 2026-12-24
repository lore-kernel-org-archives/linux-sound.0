Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117239;
	b=4VEMY0qtjmMGVknrNIPsONpIrj7u/N9GqIXkSS74qznfviDJ2mwLywNjc7SfFDI1QBPf
	 eW4eZM/oXQIBZS6NCOFtbqBB7SJcodo3kbooGQhZInhtxBEi1PrnC+RbFYoOUkryV8S4l
	 86b7q4pU2Kyml2zspwGVZeUZuzUNkYodCRG6BVlOIc4mPX51D1CyjxFfIcBo4uM0gDPMK
	 4DI2zT0So7nZcIMFnh61yNwKOe59I0xVCsvA3nJcCfcg6bnEHLj296lJ3kqBCVxSuzbLh
	 jVz3xjjuhtsff+HcWzAUWbu4BKA5kHrL6EQysL9Lh7XQd2vMD4ec1K2r6aAMdhFQQLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kuGv8R/FqRdOWZo3A09Tm4RwghztzRJ4oK5dboMdfgI=;
	b=u/8803cxWPveAm53twENLgdqBP0eM1m6LYMRLBiSMn2siZSSkXj1sDDF9QRdyr4YAChq
	 rjO13V1/J3V4Ijw0ZPMbC4ZZVaOZSxspL6m1hYio2yRC2id90AG7kRqnXFvfj7nVNMrcV
	 3G9BUXxAMfhUylKqdptCrCEmAG6LiUsmACv0unYndc9GbgBz7jYZZuBVVCOsC2OveI6Wf
	 Wzl3c4Y0E2seE9huRC0OdnAMHH6e4ZXePEJwwAbsB178fEpRLsKOLrhTM2oYRCqvqQAw+
	 NHQ2rCE64UOkety7oq2cMEizBsiRZx2Iir2nkZO7svS03Kr4UHqdQ/5VutJXLktLnXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9kLmHtL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCBE606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 13:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9kLmHtL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37E201F000D9;
	Thu, 24 Dec 2026 13:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117239;
	bh=kuGv8R/FqRdOWZo3A09Tm4RwghztzRJ4oK5dboMdfgI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=b9kLmHtLGdifVQBL4zvKsnzzEaLIG9WPwWGva/Xv1sX/bXD0h80KLDOZTr1iie9Ot
	 i07DXr9dyDToRaIj5T/R089SP9DgjCC1walQmey2GdV7Tr2xVKX8pdU/s56wWo7VmU
	 2N/95uEXyfLykx7Q+8b74YkafkElyQNn/yF5l8rXF+wyYYjJq5ef2cc3v55yW5SrHB
	 +YLEDC8UhLmV4BbXrmrdtVZxygh0iAyjOJXcbcfZ5CVXKduf+bUxzrxMTBmODKDedF
	 ZqylLUtoLb3umta2gazFARMMoMRsvizAIC+SKAx+v8qJ/KqB6uj95LvjITTpJO+f7l
	 MyErnxnvlR1mw==
Message-ID: <sashiko-outbox-287334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] ASoC: tac5xx2-sdw: correct default volume
 registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niranjan H Y" <niranjan.hy@ti.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261224124434.881-3-niranjan.hy@ti.com>
References: <20261224124434.881-1-niranjan.hy@ti.com>
 <20261224124434.881-3-niranjan.hy@ti.com>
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
Date: Thu, 24 Dec 2026 13:00:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: tac5xx2-sdw: 0x9c00 default below TAC_DVC_MIN
  underflows q78_read()
- [Low] ASoC: tac5xx2-sdw: missing Fixes trailer for commit cf82dd2183cb
--

commit df31803cc4492645b9200b6fb89dbdcdd766f137
Author: Niranjan H Y <niranjan.hy@ti.com>

> ASoC: tac5xx2-sdw: correct default volume registers
>
> The volume doesn't get correctly updated when the volume in the mixer
> controls are updated to their default values as the regmap cache will
> not do HW write leading to unexpected behaviour. So correct them with
> the hardware defaults.
>
> Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
> Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>

[Severity: Low]
This fixes the wrong 0x0 UAJ volume defaults and missing SM FU113 volume
defaults introduced earlier.  Should this include:

  Fixes: cf82dd2183cb ("ASoC: tac5xx2-sdw: update default regmap registers")

> diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sd=
w.c
> index 859cdc5fde25e..625ee2dca63ad 100644
> --- a/sound/soc/codecs/tac5xx2-sdw.c
> +++ b/sound/soc/codecs/tac5xx2-sdw.c
> @@ -172,6 +172,8 @@ static const struct reg_default tac_reg_default[] =3D=
 {
>  	{TAC_USAGE_REG(SM, OT113), 0x0},
>  	{TAC_MUTE_REG(SM, FU113, LEFT), 0x1},
>  	{TAC_MUTE_REG(SM, FU113, RIGHT), 0x1},
> +	{TAC_VOLUME_REG(SM, FU113, LEFT), 0x9c00},
> +	{TAC_VOLUME_REG(SM, FU113, RIGHT), 0x9c00},
>  	{TAC_MUTE_REG(SM, FU11,  LEFT), 0x1},
>  	{TAC_MUTE_REG(SM, FU11,  RIGHT), 0x1},
>  	{TAC_XU_BYPASS_REG(SM, XU12), 0x1},
> @@ -184,11 +186,11 @@ static const struct reg_default tac_reg_default[] =
=3D {
>  	{TAC_USAGE_REG(UAJ, OT45), 0x0},
>  	{TAC_MUTE_REG(UAJ, FU41, LEFT), 0x1},
>  	{TAC_MUTE_REG(UAJ, FU41, RIGHT), 0x1},
> -	{TAC_VOLUME_REG(UAJ, FU41, LEFT), 0x0},
> -	{TAC_VOLUME_REG(UAJ, FU41, RIGHT), 0x0},
> +	{TAC_VOLUME_REG(UAJ, FU41, LEFT), 0x9c00},
> +	{TAC_VOLUME_REG(UAJ, FU41, RIGHT), 0x9c00},
>  	{TAC_MUTE_REG(UAJ, FU36, RIGHT), 0x1},
>  	{SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU36,
> -		      TAC_SDCA_CHANNEL_VOLUME, TAC_JACK_MONO_CS), 0x0},
> +		      TAC_SDCA_CHANNEL_VOLUME, TAC_JACK_MONO_CS), 0x9c00},

[Severity: Medium]
Does setting these regmap defaults to 0x9c00 (-100 dB) cause q78_read() to
underflow and return an out-of-range mixer value?

These controls use TAC_DVC_MIN =3D -144 (-72 dB), TAC_DVC_MAX =3D 12 (+6 dB=
),
and TAC_DVC_STEP =3D 128, exposing [0, 156] to userspace.  With 0x9c00 in
the cache, q78_read() computes (-25600 / 128) - (-144) =3D -56 and wraps it
to 65480:

sound/soc/sdca/sdca_asoc.c:q78_read() {
    ...
	val =3D (sign_extend32(reg_val, mc->sign_bit) / (int)mc->shift) - mc->min;

	return val & GENMASK(mc->sign_bit, 0);
}

Any read-modify-write (such as alsactl store/restore or updating one
channel of a stereo control) then fails q78_validate() with -EINVAL.

Later commit "ASoC: tac5xx2-sdw: initialize volume registers to 0 dBFS on
first probe" writes 0 dB on first attach for active functions, but reads
before attach or for DMIC Capture Volume when sm_func_data is NULL still
hit 0x9c00.  Writing 0x0 into the cache at probe time (after entering
cache-only mode, while keeping 0x9c00 in tac_reg_default[]) or clamping
in q78_read() would avoid out-of-range reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224124434.881-=
1-niranjan.hy@ti.com?part=3D3
