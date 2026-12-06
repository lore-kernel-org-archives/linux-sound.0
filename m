Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796561242;
	b=3WyP8AwPWVF555JsU6J3/2UJCvOSOpLJk+inknQUDe9htArNUCPVw9GPn7VqIObkYXZF
	 YKfFgi3Xk4/ynKogju1/c3/wsWNdOujwCthSezBksteFGs69EE6cPADdWOdZkXKMZNy8B
	 RTStHpbt0SdP8ugsgU15lR41MA+IWWe69zyQnC7d+5Q1Jl2mLqu1tXTGNz34yBGB6VvAD
	 x/9XvHJuRF5AHIVDysbhCocORFT1uroW4+GQpjWKwVeZjIKfmr8ngLL/8pSlq5GlqYnlO
	 /vL6ox5vYEt7+XXTdWyl4glFSwiwrfEYCjDBxVWLwkwrRngEwzby3AnL0PYYQbsZYhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796561242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=arU4/SOOvo/XkjuGWXAYdTjjRo1oaJRSImjnz0SPIyI=;
	b=ss4ItetefLv0WFA2uLqD+PNNv0T8aEtG+FWBtDijxxLosk06Fw32ynxlwlwedLZq99KG
	 QyEdl92VXZ4k1IjXjWik3mcEsIkZj5E4A5g7E2MS5YiVExuv4ptL5ZaTdL3DkUooOpCoE
	 +lys4Jjg/q041upnx4VR2pRkc+fUjmXtq+Qkq0qOa38ADowZxu322Uo7QPWvcbQOgIT/P
	 WqQOQkfowKCYLssMza1Uech0JqR2iacic0dwmIWyZ9Tf2Dy5HBD2VzZN26nP/V3CVGx9k
	 IkBmHG15fQg/qsiCI0BDA41AtasNTQEDwIswDwCm0ED4iH7c6Wcnbjzw6Zcyp5kBkpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lziakkna;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AEA606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 12:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lziakkna
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A4261F0092B;
	Sun,  6 Dec 2026 12:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796561242;
	bh=arU4/SOOvo/XkjuGWXAYdTjjRo1oaJRSImjnz0SPIyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LziakknakZMiwqja1v/epgP3JsozEDArmw6C3C3664oZC33zK1hQQPS3SAbTRlQYa
	 6WwQMnf3hFWhBl8k52zy9+yNBZrGqCnRj4qTnyBHVyJSDuk/tO2C0RZVzaFKzyemAG
	 xxjn5ydIYfzjjOLf1LhMI3PTPC1ThJ/38maUj7VMfct5pn4KVHTO106EKOWz+6QuDZ
	 HqMVf0OcZIvyOZuW4xDCYOav5IvVqdXdNVyC51cHuup/JM0XivAr5fTMANWBbkeE8U
	 odQVDuDNDovh3Xlgiok1jk5ZDhAoyu6UE3h2rw31Wbmu77myvm4BQL1jy/UGO6HqpD
	 GtPSYwAB50jdg==
Message-ID: <sashiko-outbox-252421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] regmap: mask values to val_bits on write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Raffaele Tranfaglia" <raffaele.tranfaglia@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261206-regmap-kunit-val-bits-v4-2-b8b9bac69d9a@gmail.com>
References: <20261206-regmap-kunit-val-bits-v4-0-b8b9bac69d9a@gmail.com>
 <20261206-regmap-kunit-val-bits-v4-2-b8b9bac69d9a@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 12:47:21 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] regmap: _regmap_update_bits() leaves mask and val unmasked by
  val_mask
--

commit cdc9ed6c37d4f632d744c5e5bffbfcb6ab62ec17
Author: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

regmap: mask values to val_bits on write

This commit computes a val_mask from config->val_bits in __regmap_init()
and masks written values with it before updating the cache and writing to
the device in _regmap_write() and _regmap_multi_reg_write().

> diff --git a/drivers/base/regmap/regmap.c b/drivers/base/regmap/regmap.c
> index 46527d9c28271..cf03e70e1308b 100644
> --- a/drivers/base/regmap/regmap.c
> +++ b/drivers/base/regmap/regmap.c

[ ... ]

> @@ -2001,6 +2007,9 @@ int _regmap_write(struct regmap *map, unsigned int =
reg,
>  	if (!regmap_writeable(map, reg))
>  		return -EIO;
> =20
> +	/* Make sure that the cache and the device see the same value */
> +	val &=3D map->format.val_mask;
> +
>  	if (!map->cache_bypass && !map->defer_caching) {
>  		ret =3D regcache_write(map, reg, val);
>  		if (ret !=3D 0)

[Severity: Medium]
Should _regmap_update_bits() also mask mask and val with
map->format.val_mask?

In _regmap_update_bits(), tmp is computed as (orig & ~mask) | (val & mask)
and compared against orig before calling _regmap_write().  Because
_regmap_write() now masks val before regcache_write(), orig read back from
the cache has its upper bits cleared.

When a caller passes mask and val with bits set above val_bits, tmp keeps
those upper bits so tmp !=3D orig is always true.  This causes redundant
hardware writes and false *change =3D true results.

For example, mlxreg_wdt_stop() passes ~reg_data->mask and
~BIT(reg_data->bit) on the 8-bit REGCACHE_FLAT regmap in mlx-platform.c.
Repeated calls used to match the cached value and skip the write, but now
write to hardware every time.

In the volatile branch of _regmap_update_bits(), mask and val are also
forwarded unmasked to map->reg_update_bits().  Masking both with
map->format.val_mask at the start of _regmap_update_bits() would handle
both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-regmap-kun=
it-val-bits-v4-0-b8b9bac69d9a@gmail.com?part=3D2
