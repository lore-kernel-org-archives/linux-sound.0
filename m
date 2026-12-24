Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097177;
	b=NH9KtUUOs1tQydYyrLW+sb15tRfBGemJfK0uKFBYanVC6f8Zdw6O2yjG/Pxvqp/bXQ4Y
	 0voRi4faC0sCI5pS1zNYyBP08iyv5/fbRsAH9Xr2c2bWhgCjM/+ax/ExwYgB+Z/KsiFTU
	 dp2en4RtdRDuX2qiNC28gslV3Oolfru1j4mCckHARlkfAD5oIVKzQIHMGBI0jbDg1UMkX
	 sEwFCs3Um+o4zgcY5dbbAIn0OHAJwOW/J/Ls3jmMNAPrlupRBIykfgb6ThRehaL2pS98u
	 8tnlKli7zyC5+alRsW6fsqBIeCAw8W9ybykynxtvOjiG8BFbgC0XxPbfRcDhncVvgtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097177;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z9++3JtIvwVRCXHejnTrLq9vkKVakT84+e2HTMjIZ/k=;
	b=40pbFuJAMAV9ajgOZISTkIDXkGUyz9eOPrWlPAre7PZO9uH/tLc9JWLygSbjgtJlrd3z
	 ymvksVpOH7l1UqRnR/T3C6TmdN8ikD6SiXQPRtDEZ0oY4WTo0pE91PfvUcVmqnFDvKw1R
	 +7o9cJcqIDabjaki9HzXGwPyBljI5koKtVrXhxjhulH7+KCQLQc3nE4siGl8+na4SFIGy
	 f5PDShXQcfm/PXLsfBiLiwwgMuaAfpn+hOhxj1m2NstQ16iNCcnSw9NsriocGhw4h8cJ7
	 1i8JnesH2OI+VbFwfGgy/tmN3iQjgc8qqwpsJxwFnCQYsWJ7550CnvToJJLF3eNzD8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lo3HAFrV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F60C606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 07:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lo3HAFrV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 969281F000D9;
	Thu, 24 Dec 2026 07:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798097176;
	bh=Z9++3JtIvwVRCXHejnTrLq9vkKVakT84+e2HTMjIZ/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lo3HAFrVJs8S/wv/Y47K/axLuJCpnzws/bNtQzOOdiX7vZq401BLbEAwI2DJQ26+s
	 UGp1Rpj5dBLhqEozzsrIvk+bzXebEeMLRycMggs0/WWr8sPBl/Yxbth+Q7glcQTz1A
	 Woy/AcR+akMmgi+cPaiNiWyTdJzVgFTSuCUR0iQito9NdVyivzQnUlaHxfVnQHpNEN
	 x/dB7htvRBrqeleP6W2OqRV4kk7HY5TZoIi6ZhyXvlULIjeV/hSls0qN6jXc8GpgXv
	 m46+XwlUUimSs2QjgI2Hgsa2tT+CvVViSanJhpmYweBQHIkObP027jmCCDAjQ8a7CW
	 y96kDdz5ifmsg==
Message-ID: <sashiko-outbox-286996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: amd: acp70: add rt721 + 2x tas2783 on link 0 for
 ASUS UX3480KA
Reply-To: sashiko-reviews@lists.linux.dev
To: G.Murdzheff <g.murdzheff@terazid.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261224072049.82958-1-g.murdzheff@terazid.com>
References: <20261224072049.82958-1-g.murdzheff@terazid.com>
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
Date: Thu, 24 Dec 2026 07:26:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: amd: acp70: duplicate rt721+tas2783x2 definitions break
  compilation
--

commit c4de3a5a1fe3bdeda221f7aca0916dacd913f354
Author: G.Murdzheff <g.murdzheff@terazid.com>

ASoC: amd: acp70: add rt721 + 2x tas2783 on link 0 for ASUS UX3480KA

This commit adds an ACP70 SoundWire ACPI match entry for an RT721 codec and
two TAS2783 amplifiers on link 0 for the ASUS Zenbook 14 UX3480KA.

Link: https://github.com/omacom/omarchy/issues/22972

> diff --git a/sound/soc/amd/acp/amd-acp70-acpi-match.c b/sound/soc/amd/acp=
/amd-acp70-acpi-match.c
> index 0fd225765b4aa..6c8f87e9827f0 100644
> --- a/sound/soc/amd/acp/amd-acp70-acpi-match.c
> +++ b/sound/soc/amd/acp/amd-acp70-acpi-match.c
> @@ -796,6 +796,40 @@ static const struct snd_soc_acpi_link_adr acp70_rt72=
1_l0u0_tas2783x2_l0u8b[] =3D {
>  	{}
>  };
> =20
> +static const struct snd_soc_acpi_adr_device rt721_l0u0_tas2783x2_l0u8b_a=
dr[] =3D {
> +	{
> +		.adr =3D 0x000030025D072101ull,
> +		/*
> +		 * On this platform speakers are provided by two TAS2783 amps.
> +		 * Keep rt721 as UAJ + DMIC only.
> +		 */
> +		.num_endpoints =3D ARRAY_SIZE(jack_dmic_endpoints),
> +		.endpoints =3D jack_dmic_endpoints,
> +		.name_prefix =3D "rt721",
> +	},
> +	{
> +		.adr =3D 0x0000380102000001ull,
> +		.num_endpoints =3D 1,
> +		.endpoints =3D &spk_l_endpoint,
> +		.name_prefix =3D "tas2783-1",
> +	},
> +	{
> +		.adr =3D 0x00003B0102000001ull,
> +		.num_endpoints =3D 1,
> +		.endpoints =3D &spk_r_endpoint,
> +		.name_prefix =3D "tas2783-2",
> +	},
> +};
> +
> +static const struct snd_soc_acpi_link_adr acp70_rt721_l0u0_tas2783x2_l0u=
8b[] =3D {
> +	{
> +		.mask =3D BIT(0),
> +		.num_adr =3D ARRAY_SIZE(rt721_l0u0_tas2783x2_l0u8b_adr),
> +		.adr_d =3D rt721_l0u0_tas2783x2_l0u8b_adr,
> +	},
> +	{}
> +};
> +
>  static const struct snd_soc_acpi_adr_device rt712_vb_l1u0_adr[] =3D {
>  	{
>  		.adr =3D 0x000130025D071201ull,
> @@ -1088,6 +1122,11 @@ struct snd_soc_acpi_mach snd_soc_acpi_amd_acp70_sd=
w_machines[] =3D {
>  		.machine_check =3D snd_soc_acpi_amd_sdca_is_device_rt712_vb,
>  		.drv_name =3D "amd_sdw",
>  	},
> +	{
> +		.link_mask =3D BIT(0),
> +		.links =3D acp70_rt721_l0u0_tas2783x2_l0u8b,
> +		.drv_name =3D "amd_sdw",
> +	},
>  	{
>  		.link_mask =3D BIT(1),
>  		.links =3D acp70_rt721_l1u0_tas2783x2_l1u8b,

[Severity: High]
Won't redefining rt721_l0u0_tas2783x2_l0u8b_adr and
acp70_rt721_l0u0_tas2783x2_l0u8b break the build?

Commit 914359942afe ("ASoC: amd: acp: add ACP70 SoundWire machine entry for
ASUS UX3480KA") already defines both arrays with the same names and contents
in this file, along with an identical BIT(0) entry in
snd_soc_acpi_amd_acp70_sdw_machines[].

Adding them again causes a compile-time redefinition error and leaves the
existing table entry unreachable, so this patch can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224072049.8295=
8-1-g.murdzheff@terazid.com?part=3D1
