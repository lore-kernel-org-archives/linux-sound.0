Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182857;
	b=pS2KvJo3kSVOafjYVHWPdXR7MdXybn2YqzMXWs8zhB7S6cX5fdD7eudu3oXoA57Tk5Na
	 8VaFaXxVgiEEUPPwmPFHj9BHv3VVJybPUdFP31kBE3QzAtXcpknAntz2UVwESnxEOJVdn
	 ySogiZ5ZtZqgmEgSF2xl3dgHBvd8+Hh1Y473/ZLJg2Y8dpa0+rtf4zmJtjyKdO1wdkuhs
	 Yvu8S5KzQbQj0CKbfYTn3fwFMQubwr0S/lOX1kjCTnSdalExMewYFc9SyLOZYaumnCiQ0
	 uJJbgIwlPRqgZKgZeYV05QA8rnFSDYw4GkNyffufkkaKFalPLNgQ/PLsCphDddlzZlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wvswuYO9iRXVfVbzBZiYAcLgPvU3pUzeTbktePtP0d8=;
	b=sTCSKQINFn0x45GLgozD0xvvdR2s91ryqm5UDX5IAh8H/JHjJCK9+0TqO7LrMgFPGDgD
	 goK8xiWrj4Sxs2/E+0GiF+F7AV3CtrgHQiodE4YjU+9UV8TKvaSmhIKGUbCG7xZzqWNFU
	 roKNSSKPjiM6iUUWKkRpwk6f2flw5guUHFNrql3WzmtDfm48RGqBw9uhbJ9ykTKvJ6T4e
	 9i9/F4Lflsge02kS24T1A05uexBJOlmSXk9uPjhSfIf4xY/botSfDyQH6y6XJOYM0tMhI
	 vKJtUkqip30PwDrHjloZv6x+SWwO5y+jHhsa5nOjO2Svm+flSxGJZ/evRVnVFMvI3oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRKKTd0t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DA6606A327
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 17:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRKKTd0t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDA7D1F01562;
	Sun, 13 Dec 2026 17:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182857;
	bh=wvswuYO9iRXVfVbzBZiYAcLgPvU3pUzeTbktePtP0d8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GRKKTd0tz3MB1rOMhckjLBAE97NrN49ogiRXk2Y+OiMevzlxeWUaLSryEJFH3lphv
	 bzkYDghU+b4v49EKPJMBYjlzXulspXQFqXIN2Z5iLPZ8ahXP7bmpIeoVhFhSzroFJZ
	 wkAVuY6yX5U2M6NokH64+C12AZzeQ7QRj49cZI0ZLEtsJVyODGfrZzDJXKonCsz07l
	 enyMNFQSrWYQx+vsunRvDF1pPbz7GweQcpRo4oBDoNIxU5nMzTQ8bkJe91L5WIiEPQ
	 VvvMEZtdLs383riadI4b/SOVYYUXEFqQCUSU0Z3i/yS/8g2O2SDcVwotj5BOweBrB/
	 XiCNPHZiHY6/w==
Message-ID: <sashiko-outbox-267082@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: codecs: wcd938x: handle impedance failures
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213171755.27030-1-zy349931@163.com>
References: <20261213171755.27030-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 17:27:36 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ASoC: wcd938x: floating impedance on ramp failure misclassifies
  headphones
- [Medium] ASoC: wcd938x: unchecked wcd938x_mbhc_zdet_ramp() returns
  misclassify mono
- [Medium] ASoC: wcd938x: ramp failure goto zdet_complete skips surge
  re-enable
- [Low] ASoC: wcd938x: ramp failure emits two warnings contradicting
  commit message
- [Low] ASoC: wcd938x: bug-fix commit is missing a Fixes trailer
--

commit 0bb1ea5fc75fffb4b7fa029cf20f3e043a47b8bc
Author: Yong Zhang <zy349931@163.com>

> ASoC: codecs: wcd938x: handle impedance failures
>
> When the impedance ramp does not complete, c1 or x1 is zero and the
> measurement helper leaves zdet at 0.  calc_impedance() then treats that
> as a valid, very low impedance and can report a mono headphone even
> though nothing is plugged.
>
> Make the measurement helper report whether a valid impedance was
> obtained and abort the classification on failure, leaving the plug type
> unchanged.  Keep one warning for the failure instead of one error per
> ramp.
>
> Tested on the Xiaomi Pad 6S Pro (sm8550), which has no 3.5mm jack and
> therefore hits this path on every boot: four errors become one warning
> and the jack is no longer classified as mono.  Injected 32 ohm values
> still classify as stereo, and injected floating values are reported as
> an invalid or extension cable.
>
> This change was developed with AI assistance: the analysis, initial patch
> text and the device testing were done with an AI coding assistant, and the
> submitter reviewed the result and takes responsibility for it.
>
> Signed-off-by: Yong Zhang <zy349931@163.com>

[Severity: Low]
This fixes a bug in the impedance measurement code introduced when MBHC
support was added.  Should it include:

  Fixes: bcee7ed09b8e ("ASoC: codecs: wcd938x: add Multi Button Headset Con=
trol support")

> diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
> index 1c4833584b5ef..6086caccfcf9e 100644
> --- a/sound/soc/codecs/wcd938x.c
> +++ b/sound/soc/codecs/wcd938x.c

[ ... ]

> @@ -2091,16 +2092,19 @@ static void wcd938x_mbhc_get_result_params(struct=
 snd_soc_component *component,
>  		usleep_range(5000, 5050);
> =20
>  	if (!c1 || !x1) {
> -		dev_err(component->dev, "Impedance detect ramp error, c1=3D%d, x1=3D0x=
%x\n",
> -			c1, x1);
> +		dev_warn(component->dev, "Impedance ramp failed, c1=3D%d, x1=3D0x%x\n",
> +			 c1, x1);
>  		goto ramp_down;
>  	}

[Severity: Low]
Does a failed ramp now emit two warnings instead of the single warning
described in the commit message?  When c1 or x1 is zero,
wcd938x_mbhc_get_result_params() logs this warning and
wcd938x_wcd_mbhc_calc_impedance() immediately logs a second dev_warn()
on the false return.

[ ... ]

> @@ -2243,7 +2254,13 @@ static void wcd938x_wcd_mbhc_calc_impedance(struct=
 snd_soc_component *component,
>  	/* First get impedance on Left */
>  	d1 =3D d1_a[1];
>  	zdet_param_ptr =3D &zdet_param[1];
> -	wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, &z1L, NULL, d1);
> +	if (!wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, &z1L, NULL, d1))=
 {
> +		dev_warn(component->dev,
> +			 "impedance measurement failed, leaving plug type unchanged\n");
> +		*zl =3D WCD938X_ZDET_FLOATING_IMPEDANCE;
> +		*zr =3D WCD938X_ZDET_FLOATING_IMPEDANCE;
> +		goto zdet_complete;
> +	}

[Severity: High]
Does writing WCD938X_ZDET_FLOATING_IMPEDANCE into *zl and *zr here (and
on the right-channel failure path below) cause
wcd_mbhc_report_plug_insertion() to misclassify a headphone as a lineout?

sound/soc/codecs/wcd-mbhc-v2.c:wcd_mbhc_report_plug_insertion() {
...
	wcd_mbhc_compute_impedance(mbhc);
	if ((mbhc->zl > mbhc->cfg->linein_th) &&
	    (mbhc->zr > mbhc->cfg->linein_th) &&
	    (jack_type =3D=3D SND_JACK_HEADPHONE)) {
		jack_type =3D SND_JACK_LINEOUT;
		mbhc->force_linein =3D true;
		mbhc->current_plug =3D MBHC_PLUG_TYPE_HIGH_HPH;
...
}

Because WCD938X_ZDET_FLOATING_IMPEDANCE (0x0FFFFFFE) exceeds
cfg->linein_th (5000), a ramp failure rewrites SND_JACK_HEADPHONE to
SND_JACK_LINEOUT and latches mbhc->force_linein until plug removal.  It
also breaks wcd_mbhc_get_impedance(), which uses 0 to return -EINVAL for
failed measurements and instead reports 268435454 ohms as valid.
Setting *zl and *zr to 0 on failure preserves both contracts.

[ ... ]

> @@ -2276,7 +2293,13 @@ static void wcd938x_wcd_mbhc_calc_impedance(struct=
 snd_soc_component *component,
>  		__func__, *zl);
> =20
>  	/* Start of right impedance ramp and calculation */
> -	wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, NULL, &z1R, d1);
> +	if (!wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, NULL, &z1R, d1))=
 {
> +		dev_warn(component->dev,
> +			 "impedance measurement failed, leaving plug type unchanged\n");
> +		*zl =3D WCD938X_ZDET_FLOATING_IMPEDANCE;
> +		*zr =3D WCD938X_ZDET_FLOATING_IMPEDANCE;
> +		goto zdet_complete;
> +	}

[Severity: Medium]
Do these new goto zdet_complete exits leave HPHL/HPHR surge protection
disabled?  wcd938x_wcd_mbhc_calc_impedance() clears bits 0xC0 in
WCD938X_HPH_SURGE_HPHLR_SURGE_EN before the ramps, while the re-enable
sits just above the zdet_complete label, so any early ramp failure skips
it until a future full measurement completes.  Moving the re-enable
below zdet_complete would restore it on all exit paths.

[ ... ]

> @@ -2330,9 +2353,11 @@ static void wcd938x_wcd_mbhc_calc_impedance(struct=
 snd_soc_component *component,
>  	snd_soc_component_write_field(component, WCD938X_HPH_PA_CTL2,
>  				      WCD938X_HPHPA_GND_R_MASK, 1);
>  	if (*zl < (WCD938X_ZDET_VAL_32/1000))
> -		wcd938x_mbhc_zdet_ramp(component, &zdet_param[0], &z1Ls, NULL, d1);
> +		(void)wcd938x_mbhc_zdet_ramp(component, &zdet_param[0], &z1Ls,
> +					     NULL, d1);
>  	else
> -		wcd938x_mbhc_zdet_ramp(component, &zdet_param[1], &z1Ls, NULL, d1);
> +		(void)wcd938x_mbhc_zdet_ramp(component, &zdet_param[1], &z1Ls,
> +					     NULL, d1);
>  	snd_soc_component_write_field(component, WCD938X_HPH_PA_CTL2,
>  				      WCD938X_HPHPA_GND_R_MASK, 0);
>  	snd_soc_component_write_field(component, WCD938X_HPH_R_ATEST,

[Severity: Medium]
Can ignoring the return value of wcd938x_mbhc_zdet_ramp() here still
misclassify a stereo headset as mono?  wcd938x_mbhc_zdet_ramp()
unconditionally writes zdet (initialized to 0) to *zl, so on failure
z1Ls becomes 0 and the mono/stereo check evaluates
(zMono * *zl) > (*zl * zMono), which is always false and sets
WCD_MBHC_HPH_MONO.  The second left and right range ramps earlier in
wcd938x_wcd_mbhc_calc_impedance() also ignore the return value and can
similarly overwrite z1L or z1R with 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213171755.2703=
0-1-zy349931@163.com?part=3D1
