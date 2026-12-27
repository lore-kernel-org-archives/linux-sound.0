Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798386490;
	b=ucf1bpqKsGYAK4qxebRC++s4OQyQNbDm7357YiIgn06Z+/CwjP1dVc0ur6JWWa6Ed18w
	 S6yAGl1qZxOg4ACGg27t9PNWGxy7bhvXpTWxvX5jWXMbJtOYWRlqqUjd5SNQ6jMxINyHA
	 Z12GWKRMEDfY2YwlYVXoA86NGvpL/gDOD9yzYHLJWX2G2sk2cF0e+5ozI38rIEDxOym2+
	 wVETzl5hahGORy0+mqL0LfF4DGSTsS2qpzyVa+5LUHm8LzMAm2bJwtpxm2Xlloi4lxjXJ
	 WWIsImf/MDCHFbJMmUZLBvw3VYCw45fnOPzJME8gKPP0c1jlUVAYGvvidXg7br6SUSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798386490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T0VYGqr9UMzmrFDc+GpK1vVhmvKrSaIkkC1z0psn4sA=;
	b=BqURZvPBw1i7CZb61pOBa7U9lkWuMmw73ouwh1Z0XVm2tY5uF4DRtpnjTq0LbqI9PX88
	 ow5S0z1vcXkROW9q1mEVv5IMvZGoLF9lNjijIy6433Mqb1/vnnQHb7VgDmIXfSlN+e0G1
	 dwgiLPvxUlCXfaZAxP75bPPmZJj5rBmrqDhMWbQtdmY2gltAusN8I2itdPQzpeqd5V41B
	 2+KI3uDP1r+3jlZgJ4QhnF4IrpKI6+SdnSUFSA2v8ilvF6NoPh7FfX77M3AGiB8KBohs4
	 Oo6a/7UAXB6NdO9zOMmFnAKW81ajiWtMiKJ34YC8+kPvU1mWkdmncGMvBQ9vUIvtrmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dl+SMcD3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7239606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 15:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dl+SMcD3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F5CF1F000D9;
	Sun, 27 Dec 2026 15:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798386490;
	bh=T0VYGqr9UMzmrFDc+GpK1vVhmvKrSaIkkC1z0psn4sA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dl+SMcD36HFHgeyoH4WSaFKjztLlp6eBRGNwPiyBE5LGaLw7IB3bUEGeNo2XYOWli
	 cEa2Kvgb7RNQrGaN2P+B6f7GJ0LAVyMtdHwd/mF9ay8FTp+FTUhyJIdbke1B6EXJO1
	 RYvsxD0viAR5dbza59LO3km2VfKbLavOdsgIv7TYsZYTLNLIoaak9LNOnUB2CMJzL9
	 Fa/HSPM8CknAN6oLWEmMlPORz4RVK06QzzHaFvlpN+MzI7xgq2/p7OobYN8CSIzm+U
	 mRm6F/j35y4VXe54kAn4pSNlNAnJedMDkOVZ4BolwtpYwomv/cl8f7kWcOHkXMl5QH
	 1ert9uhgQq5nQ==
Message-ID: <sashiko-outbox-289656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Raunak Singh" <raunak1234singh827@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227154114.170962-1-raunak1234singh827@gmail.com>
References: <20261227154114.170962-1-raunak1234singh827@gmail.com>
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
Date: Sun, 27 Dec 2026 15:48:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: amd: yc: extra leading tab on opening brace in
  yc_acp_quirk_table
--

commit 7f35f4068663110139e540a0408dd6632ceb94e3
Author: Raunak Singh <raunak1234singh827@gmail.com>

ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx

This commit adds a DMI quirk entry for the HP Laptop 15-fc1xxx to
yc_acp_quirk_table[] in sound/soc/amd/yc/acp6x-mach.c to enable its
internal microphone.

> diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
> index 26a1e481121f7..4deda6ee29495 100644
> --- a/sound/soc/amd/yc/acp6x-mach.c
> +++ b/sound/soc/amd/yc/acp6x-mach.c
> @@ -79,6 +79,13 @@ static const struct dmi_system_id yc_acp_quirk_table[]=
 =3D {
>  			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
>  			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc0xxx"),
>  		}
> +	},
> +		{
> +		.driver_data =3D &acp6x_card,
> +		.matches =3D {
> +			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc1xxx"),
> +		}
>  	},

[Severity: Low]
This opening brace has an extra leading tab compared to its closing brace
and the surrounding entries in yc_acp_quirk_table[].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227154114.1709=
62-1-raunak1234singh827@gmail.com?part=3D1
