Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430461;
	b=5qD36GYNTWEOQFoZDzi9QBk9sXdGnD50MTDbNb5Z3M5bIoTAkE8l87aYf9/eEb2GkQLn
	 n56+bf+1/F8Mm4khmRiTWj8bBeLCMh5ya1bNow5JRLetCMm8S6Vm3AoQhfrYHhrv6T0Y6
	 HkSDKspNZeNfsI6MANjl8K2uH6aFRoNIPkxD17Y2QsGsTdVV5Lqa6wpU10qxDcpF86mKV
	 GbdK6GGubfbNO1mKObtuPjQ+VaIEbz/4HadG1KgImMYMfcHC2XPfs7/BsSh4WC+D9AsnB
	 xjZq2XTnXW1WMWfUCQbmmOCNisVIpt6oOq9mdCOBWYPl0nh/Ey0QONZL0Iegpk13uwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430461;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2v1B+8JRlbm97WpMhSqFQZbkHURjYRfqyJRgEvebuYE=;
	b=X5x7zu8Ptin7INRH/HlPVlXBhYnqVH76ibdoEZrXd0cvyj8bU1guXUihX+G/OHLEioXC
	 cC7FXJdZ4LXT4/ACmpwLPoahVa6rHo4hUfD7ImidpQ1AYZHHZfeetr5JEuew5JvD+hhIc
	 +hGSLvewCzbmglp9g4X+VtVOiSgEt/pfIB4sDoX/YhtxT5oKBURSGCHABiFdWJvaH1FwY
	 JlaRBRg/mhQSdA7dCf84eDvDqAX7CDqnK7aiKlx5FihZ9cc0vksD5kZhX7BkJrv4hzCcK
	 eGF+S3WZCtpxrExspfJm0KpOnDn1GWp6Nei2v3HaIfgN+B323RPO57Umj8VAq6Nk1fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d43dG5Ab;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9CA606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d43dG5Ab
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 785101F01562;
	Wed, 16 Dec 2026 14:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430460;
	bh=2v1B+8JRlbm97WpMhSqFQZbkHURjYRfqyJRgEvebuYE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d43dG5AbKAv/m1DHrh5g/hAYbNkd1u5OmtUEvogaov2x5wRdY6lhGKoHkgJ7UHAFC
	 Uau8dC4nrlZUQzme7RTULG0gYzFSl5kz/ItH2r5FpAcduiZfEm6jzd+5JDXzbQMF+y
	 fXN4HFKO5s1gqmn7r9tAkHG9TF6frKvfhaLGLGYczwBDM0L93IPw4MSmmnFsfFixAn
	 r+W64YA4mn8l6lxwc74+U1NfXOByIhQxuPCr/K48nphQq0JEKt1fuwu0LGOAzRV3EZ
	 9NUJ5qkCtGZlPWttzkPM9uNaqX7ktES3+9YP8cfVhc+swbAdYnyNk1tkTY/vr2kus5
	 SVLIeglYn7y6A==
Message-ID: <sashiko-outbox-273185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: mediatek: mt8173-rt5650-rt5676: Release DAI OF
 nodes after card teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtc291bmRAdmdlci5rZXJuZWwub3Jn?= <linux-sound@vger.kernel.org>
In-Reply-To: <re-opTOhy2SxkvmYtsDJWIlrEflBb4AzfRbfx4g3YiBIfmeZ2UnlK9s0Aeug5Njjr6Vv3OEvJeWhCTpYXOnfxCFKIznPb4EdJC-Pu4In6-M=@proton.me>
References: <re-opTOhy2SxkvmYtsDJWIlrEflBb4AzfRbfx4g3YiBIfmeZ2UnlK9s0Aeug5Njjr6Vv3OEvJeWhCTpYXOnfxCFKIznPb4EdJC-Pu4In6-M=@proton.me>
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
Date: Wed, 16 Dec 2026 14:14:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: mediatek: OOB access on platforms in
  mt8173_rt5676_put_node()
--

commit 1002a70ca7111b92a078ba8ad17f7d7f0765306a
Author: Minwoo Choi <binast.c@proton.me>

ASoC: mediatek: mt8173-rt5650-rt5676: Release DAI OF nodes after card teard=
own

This commit registers devm cleanup actions to release the platform and codec
OF nodes after card teardown and clears their static pointers in the card
structures.

> diff --git a/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5676.c b/sound/soc=
/mediatek/mt8173/mt8173-rt5650-rt5676.c
> index a1ba5df87e1e8..d158589e502b7 100644
> --- a/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5676.c
> +++ b/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5676.c
> @@ -240,11 +240,32 @@ static struct snd_soc_card mt8173_rt5650_rt5676_car=
d =3D {
>  	.num_dapm_routes =3D ARRAY_SIZE(mt8173_rt5650_rt5676_routes),
>  };
> =20
> +static void mt8173_rt5676_put_node(void *data)
> +{
> +	struct snd_soc_dai_link *dai_link;
> +	int i, j;
> +
> +	for_each_card_prelinks(&mt8173_rt5650_rt5676_card, i, dai_link) {
> +		if (dai_link->platforms->of_node =3D=3D data)
> +			dai_link->platforms->of_node =3D NULL;
> +		for (j =3D 0; j < dai_link->num_codecs; j++)
> +			if (dai_link->codecs[j].of_node =3D=3D data)
> +				dai_link->codecs[j].of_node =3D NULL;
> +	}
> +	if (mt8173_rt5650_rt5676_codec_conf[0].dlc.of_node =3D=3D data)
> +		mt8173_rt5650_rt5676_codec_conf[0].dlc.of_node =3D NULL;
> +	of_node_put(data);
> +}

[Severity: High]
Can this read and write out of bounds past intercodec_platforms[]?

DAI_LINK_INTERCODEC defines its platforms with COMP_DUMMY(), which expands
to a zero-element static array with num_platforms =3D=3D 0.  Unlike CPU and
codec arrays, snd_soc_card_fill_dummy_dai() leaves dummy platform arrays
with num_platforms =3D=3D 0.

Because dai_link->platforms->of_node is dereferenced without checking
dai_link->num_platforms, every call on probe failure or device removal
reads past intercodec_platforms[] in .bss, and overwrites adjacent static
data with NULL if it matches data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/re-opTOhy2SxkvmYtsD=
JWIlrEflBb4AzfRbfx4g3YiBIfmeZ2UnlK9s0Aeug5Njjr6Vv3OEvJeWhCTpYXOnfxCFKIznPb4=
EdJC-Pu4In6-M=3D@proton.me?part=3D1
