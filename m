Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511179;
	b=BkgW0erzp0NowEi3NBnI0hPgD6IqKQiD3BLDW+eL+lje5Wk8iGpzB2wadCrfZdMM0Ks5
	 T7R+xiQudld9SM9/DL3rB08Ud7SS5FMLKHcVdIskyuSXnalC9JH7l5cr3C1seE1JSIT0y
	 6ymYLLjYyM8SvWU8MO54rQfRv51MxKX12m3AVKTVXy4Gq9pmyA0PK+Lv8PAVHuJVLSzki
	 wWCKie6tcOmoSRyJELNAn+UNnWXOK1alfhOrleEyXmWB7BcjJCesLphWpiUq0OXcn2K37
	 bXGOQVe83eAY2eK+LsNIUxPhvVyvu3vhXZnZFQ624lXs8ODut/XXugiDM6atTAy0JYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1xxdtX0Jx7wrcCiBzn7nt689Z0c4JRmQhiBb9inZ33s=;
	b=LJtQXhKD/04TFN+PXkRBVi55r5SAjoJ+2+PhLmrIwVqaQv4xdqFg7LMeJilO8SnozRVj
	 Aeg3ksYsQIrZUuskLUfW/gHuO6woDRM4iq/pl6UV2mufFbtXj1qS7zvAt/9wlurhoZnEs
	 tAZG1rQEMVMNYowNAPAOiXxNM3BILdTV0q+pEUmqL5iFcKO5JuA+f4XVZ5EsF+aAZ1iBz
	 d2GgG3caUxoA1UX86nxshkcjiFC69QnNlHD55jn1TmekFfqd1xDYg15ITQu89nPYN0arP
	 Id/BLR9NABfgUhmUexvnfO4ntSozu80vosusPK/yqU247gagmZ5g0kEtV9mMal4jUjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbctRpGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FE1606A32F
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 12:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbctRpGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719941F01565;
	Thu, 17 Dec 2026 12:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511179;
	bh=1xxdtX0Jx7wrcCiBzn7nt689Z0c4JRmQhiBb9inZ33s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MbctRpGEg206PXjKR1O/IDQsUwlm+sOxuBkNORPv86y6i0Vu6r2ualneN4VeD/Mrn
	 z9lMFRNEFpu49+po+PO8x8K6um/HnFfHR1hJvVUqoNSkLYzMFdSrFOkTxOgAJn5sr8
	 CnqHpJAYbNVt3YKQDGfu1lIPYGONWGeWj0xp28ElsIegr9xgAf0c/Pj5bnrAI28F1h
	 eCmV+77oc10uzAUGc9HmEBo/Y2X/1z68qtdKKpelTdYO13z4lQfcKMXzPSRAJKwGEc
	 3Nbcpd8Nbk/HbyjiBDlg7AP8sRgC1SeDCxfEgAmBsWVFAlHX43r6LNLKjQE4ewD2Tg
	 Wmz5BddQYI9rw==
Message-ID: <sashiko-outbox-275240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] ASoC: tas2781: Add support for TAS8501
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shenghao Ding" <shenghao-ding@ti.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217122644.2009-2-shenghao-ding@ti.com>
References: <20261217122644.2009-1-shenghao-ding@ti.com>
 <20261217122644.2009-2-shenghao-ding@ti.com>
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
Date: Thu, 17 Dec 2026 12:39:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: tas2781: missing TAS8501 check in dspbin_type_check()
- [Medium] ASoC: tas2781: tasdevice_reset() uses TAS58xx reset value for
  TAS8501
--

commit 218e5904bc03460ca39f4c5df7aa31b414e8e72c
Author: Shenghao Ding <shenghao-ding@ti.com>

ASoC: tas2781: Add support for TAS8501

This patch adds TAS8501 support to the TAS2781 driver by registering its
device ID and OF compatible string and grouping it with TAS2781 in the
firmware library and I2C driver checks.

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
Does appending TAS8501 after TAS5832 cause tasdevice_reset() to send the
TAS58xx software reset value to TAS8501?

When a TAS8501 board has no reset GPIO, tasdevice_reset() uses an
open-ended chip_id check:

sound/soc/codecs/tas2781-comlib-i2c.c:tasdevice_reset() {
    ...
			ret =3D tasdevice_dev_write(tas_dev, i,
				TASDEVICE_REG_SWRESET,
				tas_dev->chip_id >=3D TAS5802 ?
				TAS5825_REG_SWRESET_RESET :
				TASDEVICE_REG_SWRESET_RESET);
    ...
}

Because TAS8501 is greater than TAS5802, this writes
TAS5825_REG_SWRESET_RESET (BIT(0) | BIT(4)) instead of
TASDEVICE_REG_SWRESET_RESET (BIT(0)), setting an unintended bit on reset.

Since enum audio_device values are exposed to userspace via the Tasdevice
Chip Id control, tasdevice_reset() should match only the TAS58xx range or
use a switch statement instead.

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
Should dspbin_type_check() also check for TAS8501 alongside TAS2781?

sound/soc/codecs/tas2781-fmwlib.c:dspbin_type_check() {
    ...
	if ((tas_priv->dspbin_typ !=3D TASDEV_BASIC) &&
		(ppcver < PPC3_VERSION_TAS5825_BASE ||
		tas_priv->chip_id =3D=3D TAS2781))
		tas_priv->fw_parse_fct_param_address =3D
			fw_parse_fct_param_address;
}

When TAS8501 loads DSP firmware with ppcver >=3D PPC3_VERSION_TAS5825_BASE,
dspbin_type_check() sets dspbin_typ to TASDEV_BETA while leaving
fw_parse_fct_param_address NULL, so tasdevice_dspfw_ready() leaves
fct_par_addr and cali_reg_array zeroed.

Because dspbin_typ is non-zero, tasdev_load_calibrated_data() and
sngl_calib_start() assume those addresses were parsed and bulk-write
4-byte calibration values to register 0 (Book 0 Page 0 Reg 0x00..0x03),
overwriting page select, SWRESET, and amplifier control registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217122644.2009=
-1-shenghao-ding@ti.com?part=3D2
