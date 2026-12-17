Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511115;
	b=djREwjsk9yzUvHkg/FhvuJUFxAnnMkJeZTcJNgcsFGqGHp9h9Cybyle3IgGBVxPhQSZF
	 VRyRQg3cR40smYbJNjm9qO/kXT+10lMvm/D3hP+lRMch2VSNCAS0/vVUhcjcTJ+U7tiqK
	 1I+hofL/Sb1iR1WBJMv6F+PSgQQGpOaT3k9smI46ZzQ1XPuPzIpw99CFUTh2U6TEvkNj6
	 2oPAHqWYbovzfT4IQz4dHK9xKeTmXbx6wRpG602Nxx7deFt22q/oCNKqzVk1tkA0GXDvu
	 VXxRoXHLFVt1w+nGW6v2bntTqfcBWu4qr22nHXWFt3lFwlbEiUOuF8Qf99Whr3VfbIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YFX6eZIKW5JSXP/NyzcgLbKSGf63SQLULsS/2ousQqo=;
	b=iWV8ApdORTk8S5EZT4khQbawc8VTa+md0HcYsh183j/jJeEnjaUNPjTC8KZ/XAguv+Qt
	 1u6eEl80TOGcQyqMDziccFH/y/Cd3VcqEO18ap783lfipPCI6tmFK84WUSZwEWxUOPRU7
	 zXOJWXZnr39nzm3hP/YxJ97qkggX54DayEPMx9+Yxn4PqH3AoibtZgIdumNQKf2MPQY1s
	 kbf6oT6Nw2RHShDPIK+1UmVtiYWwVxfk4vEzq0tlfBT3CVvbbNhKdpY8uXRpo0JykiLom
	 UlrISlNpMUbfK5WEhfn78+qC6fCvsfDhQluB8Bnf4cCgTz0ffq+N1H7atol3xHwFuNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kx9V6JZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D51EE606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 12:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kx9V6JZR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50B8C1F00936;
	Thu, 17 Dec 2026 12:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511115;
	bh=YFX6eZIKW5JSXP/NyzcgLbKSGf63SQLULsS/2ousQqo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kx9V6JZR9XPpp405qDZ+nn5UjHuM+LrUcM4R6TPwxpy+Yh2uIE/RYmgUJXHiXwW+q
	 BNCF1BU2W/iUygNStk46GfirHCpXNx86eZLiWIZW4UQcFnBYXwQSC3NDm65WDTpnvt
	 x1jq044iMUTt8MXAEzkubDwgYsJsSbN3MPh+rGoeVYF3Dw8XoF+yJ0012dESpbJZh6
	 0Ds4pYYThW85TWia9FJBSvwGmZmYvma3UlP/aPqAPyVR3cBomiFJCCvG2piweQ4Qb7
	 m7SgEYX/K9Y66qsYxw3QnQdxYPT1v/cJ9g/J+Mgt2WFJ2eV0RTtrl9OLLuLFv7wdbf
	 FIs/EYYd6R6pg==
Message-ID: <sashiko-outbox-275239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/2] ASoC: dt-bindings: ti,tas2781: Add TAS8501
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shenghao Ding" <shenghao-ding@ti.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217123233.2036-1-shenghao-ding@ti.com>
References: <20261217123233.2036-1-shenghao-ding@ti.com>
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
Date: Thu, 17 Dec 2026 12:38:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: sound: ti,tas2781: contains rule breaks fallback
  reg constraints
--

commit ce6270a203609fbe173bbc4e1d96c82a1f22fd65
Author: Shenghao Ding <shenghao-ding@ti.com>

ASoC: dt-bindings: ti,tas2781: Add TAS8501 compatible

This commit adds the ti,tas8501 compatible string to the ti,tas2781
binding and updates the TAS2781 reg address constraint to also match
ti,tas8501.

> diff --git a/Documentation/devicetree/bindings/sound/ti,tas2781.yaml b/Do=
cumentation/devicetree/bindings/sound/ti,tas2781.yaml
> index 50c7792b24f81..00282d7c493bd 100644
> --- a/Documentation/devicetree/bindings/sound/ti,tas2781.yaml
> +++ b/Documentation/devicetree/bindings/sound/ti,tas2781.yaml

[ ... ]

> @@ -219,7 +223,10 @@ allOf:
>    - if:
>        properties:
>          compatible:
> -          const: ti,tas2781
> +          contains:
> +            enum:
> +              - ti,tas2781
> +              - ti,tas8501
>      then:
>        properties:
>          reg:

[Severity: Medium]
Does switching this condition to contains/enum break reg validation for
all other compatibles in this binding?

Every other variant in this schema requires ti,tas2781 as its fallback
compatible, so contains now applies the 0x38-0x3f reg range to all of
them.  This conflicts with their own disjoint ranges and reverts
87dd248876d1 ("ASoC: dt-bindings: Fix TAS2563 address constraints").

For example, arch/arm64/boot/dts/mediatek/mt8188-geralt-ciri-sku4.dts uses
compatible =3D "ti,tas2563", "ti,tas2781" with reg =3D <0x4f>, <0x4c>, which
now fails dtbs_check.

Matching ti,tas2781 with const and ti,tas8501 with contains under oneOf
(or splitting ti,tas8501 into its own if/then block) would avoid matching
other fallback-compatible variants.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217123233.2036=
-1-shenghao-ding@ti.com?part=3D1
