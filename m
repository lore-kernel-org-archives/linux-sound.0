Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510733;
	b=c6RjiTJE0OCn7HJcfoqRQavvsmrHpYuN7tz1NazQgd3U4uP/iIKQpmmQePcwaOwxEqFt
	 0BBJTPoHr76lS9sHfo9/mTZlEmNwfIJtO1SNOThoJ7wjsZaWgq88ceI9bCiV/2qdhNveU
	 hByggekie+6FxwxSj65wpuaSde8bEGgaI29jkszTgzpm2nViibiXr34+N1ccc64tAw6Yw
	 wbFeA2deNRxkoPUQ1Duv/qW2S78Pj9KBElEJ9i15wuY8skj9TeHA0XOUwUWfmZNwslyTs
	 E+bVlMpfOqBUmJobPOHmeVA5gu9ya1BjCCN1uRVURMlu7Nra0yRG8L31VXZRscNgRxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510733;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2omIOMeSX1L5oBefPizhazRZZrvRtvUSG7hnCKqgH/4=;
	b=0iFdSSxinRxHKJRgvFlqiw5lQXXiXC64Aj7MubBGHf/bNFXDQiHJtM6mmAiewV34Yx62
	 //WNnhf30aP6Wo0nBJRsg7Wx3TxPMsw0YBmboMO00qK3IHqouFvJMjJjedBO1zUmE8G88
	 PyuxQq2pkroVnxMQTOE46U0ziefp4Pl3koqG0ZoEDwWNW6eZw7ZfYPZshjXdfYDfUghf3
	 IR/w5Jw6iaWZ0Cr+jbnapww54WNywYldJ6kNhf+iky3jNfO+kyvbxauYbCdW99bpQ7MtP
	 uTCj18uUlfqZm7yZBWSuSLVUFXhGGZoJxku1clyM0QrDqUPHklHFThQcMhcNQvm+TxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9gLHrJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0761F606A32F
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 12:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9gLHrJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8094A1F00936;
	Thu, 17 Dec 2026 12:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510732;
	bh=2omIOMeSX1L5oBefPizhazRZZrvRtvUSG7hnCKqgH/4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n9gLHrJZZgyap/0ptTDKlawQGz0KI2GLtuQhx6cqe/FQpF8iMM3UqxRhwBofv+cdE
	 zek0rVKZE/BARS9zaCtm+bmK8k/gDT5GH3H7bde4ykRXqsx0j95X2HQhvw0FLs2+GJ
	 ogMRNfBW3XrmKzXaUgpJoylY0h1ZK40s+SHmQhxhTvOlSR99ifffwj0qfW7aT15WNX
	 DdEVIHWDl3Zsxug590AmiPU1eqpJmVsfT6BZxqFI38x2l/7TXSjSxnpP1/P3S/tgI0
	 uWXy0IaCAeHYLSMAGJIKrgYDEIx1Jc0foOX+uN78bPmdO09b3fHs95aYrHkXzAqA1K
	 9L0QE0na9mxfg==
Message-ID: <sashiko-outbox-275227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/2] ASoC: dt-bindings: ti,tas2781: Add TAS8501
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shenghao Ding" <shenghao-ding@ti.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217122644.2009-1-shenghao-ding@ti.com>
References: <20261217122644.2009-1-shenghao-ding@ti.com>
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
Date: Thu, 17 Dec 2026 12:32:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: tas2781: contains on ti,tas2781 breaks sibling
  reg validation
--

commit 1fb1cf7bd6c28d324cda18610c586483a10c658d
Author: Shenghao Ding <shenghao-ding@ti.com>

ASoC: dt-bindings: ti,tas2781: Add TAS8501 compatible

This commit adds the ti,tas8501 compatible to the TAS2781 binding and
updates the TAS2781 allOf conditional to also apply its reg range to
TAS8501.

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
Does using contains with ti,tas2781 here enforce the 0x38-0x3f reg
constraint on every other device in this binding?

Every non-TAS2781 compatible in this schema lists ti,tas2781 as its
fallback string, so contains matches them all and applies the 0x38-0x3f
range alongside their own disjoint reg ranges.

This reverts commit 87dd248876d1 ("ASoC: dt-bindings: Fix TAS2563
address constraints") and breaks dtbs_check on existing boards such as
arch/arm64/boot/dts/mediatek/mt8188-geralt-ciri-sku4.dts, which uses
compatible =3D "ti,tas2563", "ti,tas2781" with reg =3D <0x4f>, <0x4c>.

Matching either exact const: ti,tas2781 or contains: const: ti,tas8501
(for example via oneOf under compatible, or separate if/then blocks)
avoids matching sibling fallbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217122644.2009=
-1-shenghao-ding@ti.com?part=3D1
