Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411398;
	b=03+kq2ystofVE+mOt9JJLiVZVZdfVRzX5c6eH080tvCnh0SDjL4wwG5slO6K0qv34vwi
	 MDVJlL5LpZ4EUYs4pR8TxtJ33zu9/cZZOrUFoV9PXBItIo7RjF1z9JwtUuxGpyFt1pkMn
	 xxhfmoL3Za78Q86FkI/3nQRl8azTsjWuAFuF4brlfFlSd/dLN1cQwobhc18NpH/TA9fmu
	 VfRStps799ZV5n3Iqr4RcvwtvloGyulT1UBcv8aykIB+j84XzZffJ0XGz9KHP0gw4f1BB
	 4pUMQbw6yjSArkPCQVleW8Lc02u6XuCTLvbebGtg++BvY3STbA7MGaWsY7RrrBrkX0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411398;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nPu++8iyaI0PnPNLffTABXmzzRJ0GGBrVv/32S0C1nE=;
	b=U5jzyh46P0q0NwFNW66PfQQ3n+Kk+pnpgmRqpSaDoW0mSnYwlw0Qb8pXABfWDSD7W72J
	 2lN4rpAlJPup3tKvvc0lSGTzHayS1Epq8AMegI6NhJwsrEvkvSKRyiK9uaF+LmDOtnWHf
	 cbg/DQffpq2HtUSBzA3tKVPBXybTPWMwmrQmG3hibCRQEj3Zuz6IzD4CNJhyTyUHv1WiE
	 oGNZS9rXluyMSgBJajfMqxoqm2HGajPuk1smWJ4YQGS14feD8yyYhuQ5LfGdYJE8CvsVe
	 Uwa5AtaKz/4+UPAwn2ziSAysY4+i84vXA1PONE3x9015QvZjdbhAyuw1jh6ium0E1Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7J+PVZH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290F4606A31F
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 22:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7J+PVZH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A92CA1F000D9;
	Sun, 27 Dec 2026 22:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798411397;
	bh=nPu++8iyaI0PnPNLffTABXmzzRJ0GGBrVv/32S0C1nE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g7J+PVZHKzx6iqGaOq+cMhLTA4FWm2LMKqnQywRkoeBrEmEdm/xP8U1FdLRV6SeCC
	 8ObPNUgaNz+FT6KBfYzfP/NS29yybcAu8ayz7pUP3BjU6zom+5NEGaWTrh/24oiHje
	 tikV0H9/aXtWvsY/UOdkSQN8VC3fMJENA6wmX3LNwjbfqHihr2khjy4qoy+kHhdlS5
	 qzomm2GdT/eceyMSBNd5WTFd7vSAk+ltsuE+Hxn2fJFjf9b7HTRrRhLhNIBYynWG9g
	 L341wz8TTvUMmZWfrJG/tGHFuYcmxXrPb19hDD75X4sDpz+7dgKoScjJ+XKMnQJLJg
	 GXCX8G9tcr6tA==
Message-ID: <sashiko-outbox-289834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] ASoC: codecs: ES8389: write one register at a
 time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Grec" <alex092lap@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227223450.3282818-4-alex092lap@gmail.com>
References: <20261227223450.3282818-1-alex092lap@gmail.com>
 <20261227223450.3282818-4-alex092lap@gmail.com>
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
Date: Sun, 27 Dec 2026 22:43:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: es8389: es8389_regmap omits use_single_read despite no
  auto-increment
--

commit b857dcfb2bb79f8d36adce7c5d525326c120e61b
Author: Alexander Grec <alex092lap@gmail.com>

ASoC: codecs: ES8389: write one register at a time

This commit sets use_single_write in es8389_regmap so regmap splits bulk
writes into single-register I2C transfers during cache sync on resume.

> diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
> index 8e1b5f4cfb1b5..84b7a4846a242 100644
> --- a/sound/soc/codecs/es8389.c
> +++ b/sound/soc/codecs/es8389.c
> @@ -1144,6 +1144,9 @@ static const struct regmap_config es8389_regmap =3D=
 {
>  	.reg_bits =3D 8,
>  	.val_bits =3D 8,
> =20
> +	/* No address auto-increment: a second data byte is not acknowledged. */
> +	.use_single_write =3D true,

[Severity: Low]
Should es8389_regmap also set use_single_read =3D true?

Because the I2C regmap bus provides bus->read, map->use_single_read stays
false unless set here.  Without it, regmap_raw_read() and
regmap_bulk_read() on volatile or cache-bypassed registers still issue
multi-byte I2C reads instead of single-register transfers.

Setting use_single_read =3D true alongside use_single_write =3D true matches
the other Everest codec drivers (such as es8375, es8316, and es8326) and
keeps the regmap configuration consistent with the lack of address
auto-increment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227223450.3282=
818-1-alex092lap@gmail.com?part=3D3
