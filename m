Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154127;
	b=e/2A0Zdfw/RQJpAmW0X+oyYEfSdOj9hcOnWwjC87URV3YjEAI8Pi+ifoKt+TgEfHhbJJ
	 4VSA61UyC87+PvdJcQ+krCyTX3LjoiHJWNhaVNThe8wg5Q0u6x2JjdtvvpYwrp94KfjgC
	 FL59M/KFCNgHSfutoCoMSwJzlfbc8L1IhPJdor2HSO3mA8cEQKvGZwL/y/c185KiFVr3A
	 Apy9E6lIgRZIfY9ZH1SiCxr00I69ocL8dCqMdAKg1YmHuvXvqsfChp/xfdRLLlS6g2zVs
	 Mhuo4mayDxozaadvMMmn20QFpnNk/CWPZc/2ZMhWuyxBY2Yse4CgfypgoDtrpETK4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=veWzglnjnUT0gwD4PGRpAkFHYffNpFp1UEyZTiHEdI8=;
	b=JFpN+WAvGvIn8LEd60PO197gkwEXo6OOGD2efzEHm7V5tU4jauuVvKEN5JQ7DN2f37o2
	 hXwFMJ7xOYlwY7izO2LisBKwUExSbCxDquTjbGbgRLXaNC75jvRyAM8wJGpD86Hwb2qoD
	 Sp6NSxzs7l25zq8ot4EoLy3NJ1F2UoIgOE6KhACkIJdSglHeSEpLdPkZsW/JWOT4hMCO2
	 zRuO/P8wHcslYveAxdScA8vYPiEAuQPwetGsgqPxBvkqrqMsqjmjMZNMxEFHJeztTKa9K
	 ZyBaIk2pPGb0POj5D764EWdQChQxjk5nBpJkeqINnofci2Z3kw6paEuU8wwaxOfMMmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PoTSqxu2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658CA606A31D;
	Sun, 13 Dec 2026 09:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PoTSqxu2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C42D51F00936;
	Sun, 13 Dec 2026 09:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154127;
	bh=veWzglnjnUT0gwD4PGRpAkFHYffNpFp1UEyZTiHEdI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PoTSqxu24TYbAQCH9RKzDx4WjVUbuhvzQRYNEdwP2BxhunkUFaxMKUbA0d9F/UJmC
	 a7hVZTDNSywvBA2ef/34JvFnnqyNwun4YgPW7/F3Vc74KFMkyEyExO2VHVFjP0yIt6
	 wGAaFWH4fzWIo25AQwP3S4eTfSJzbE4m/weLN08PZ+9Vx7kwfXh3p/qBqULfH9IPAY
	 xvwzKmnHpHubcll7wYoj8MOVdDppzSvwNB2gfgA6dZ75DZQWrxmNfqTTIjBMrcRQ3k
	 ZL1c7Zfn/XZ+oYrKOpF3QBjtg31KUu4iSYhyzySPfbaEJ/6yqFOl8rdq9pV0EAKUOJ
	 qp7sRUPTVccxw==
Message-ID: <sashiko-outbox-266558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/11] ASoC: mediatek: mt8192: Add SoC specific data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-audio-v1-5-686258d9d0d8@yahoo.com>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
 <20261213-aries-audio-v1-5-686258d9d0d8@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:28:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: mediatek: mt8192: unchecked NULL from
  device_get_match_data() in probe
--

commit ead160ddca1522af7ce6b366daf384662eb0e691
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: mt8192: Add SoC specific data

This commit introduces struct mt8192_afe_data to hold SoC-specific AFE
parameters and replaces hardcoded MT8192 constants with match data lookups.

> diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/media=
tek/mt8192/mt8192-afe-pcm.c
> index d8d75b0b8bdcf..ca955a02005bd 100644
> --- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c

[ ... ]

> @@ -2180,6 +2191,7 @@ static int mt8192_afe_pcm_dev_probe(struct platform=
_device *pdev)
>  	if (!afe->platform_priv)
>  		return -ENOMEM;
>  	afe_priv =3D afe->platform_priv;
> +	afe_priv->data =3D device_get_match_data(dev);
> =20
>  	afe->dev =3D dev;

[Severity: Medium]
Can device_get_match_data() return NULL here?

If a platform device binds via driver_override without matching
mt8192_afe_pcm_dt_match, afe_priv->data is NULL and mt8192_init_clock()
hits a NULL pointer dereference on afe_priv->data->has_infra_dcm.
Returning -EINVAL when afe_priv->data is NULL avoids the crash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-audi=
o-v1-0-686258d9d0d8@yahoo.com?part=3D5
