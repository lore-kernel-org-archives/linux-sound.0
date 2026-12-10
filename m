Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914036;
	b=tUgyeOvxMEMHE7HXujatuBecTTU7aVwnPz4qSZ6x/gNHQsj0gD7D9g1RCgbTSAmFA3CO
	 D+Nv3K1EoQk+uXANmdzU9DE6d8ATo1xbXIW6ApXIn/UdhuZ/eqQitZR6C9TfemfPUdzRN
	 3y9baoVpg2sA59kgQgiZoEAH7ZsZCl8t8hTrlDn/RvNyqaxvRp4ClCBpMYlufGrkH/ABd
	 0EklHdyTzCH+gXa1z0yc5frpgZmefPomrEpr5Ms9ByJsVwATM3IcAMVCLA2WF11nB0W7A
	 Wyl3v0koh7rpinjzby97GU8gblok685IjLL4Y/vgZI3Z11zpULfXp9c30aWTh5ODdqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zve8C7zGkMkcDiUT/mk3gG9nbfKWmjxU6eChsRb21xM=;
	b=wvTAoHYPO/6ZHrlptDgvu8vdqbxte5sSRVjcMiGUQ6GewBCWj8y/59lRR/sweZGmFKMA
	 IzHH/s5S56A3o4sQuAqV4BCA9pryGD4qWIw2WyC/6o8voPrDyAgVCu+RrAMQBC1Qzj9Km
	 qRPoVYym/tnRwACSaZhm6v73zKHd/Pf5mekziw4P0i31GfW/qUZu3tgMIpmZnHzPrUOcu
	 VQHVLX8/nuZUvTXQ8IIYtIMCoR7LZvGEDkfJnDVbB51iJFT4RejOz6P3EYz/4yOm5AaZQ
	 KMt5yHxdDGLKhJyL67294nG67xSL4BsQpV0Hp/IrHWNyfUt9pPW+5BTS49nB3mi0beQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DUdURS/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E0A606A31D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUdURS/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB4C81F00A04;
	Thu, 10 Dec 2026 14:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914035;
	bh=zve8C7zGkMkcDiUT/mk3gG9nbfKWmjxU6eChsRb21xM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DUdURS/rqOvwYdVt8NMtwP+NAFCvH1VhhZjBDbXr9vJMZfg1IdD6YQl91jndDdHgK
	 pGdjkavnWXkxwR4XrCZoGeqzqmOBNP1Pg1Mp8IfWQO+J7yfqw3wlNpWbUeeQfsErnm
	 B0Jw9nII1cyfWKZtqRb6JbtVi0GzAZ66GNUL4Dut9f2QtqwoaAt8SbLuO68Rbz8BGR
	 IcPpqWTDB/WtwZ6BIqEtNzYQP9ZyxMK3FXguN0Qzi0T/IUX1ssP8UakMOATIkT6wf4
	 KK/yCiKpzgUi7GctlWFvZylG21VG7OHk5ORUlFI+KVETnoBQ0oLwXVRFi2b33E3p3z
	 L+eycggfiyKig==
Message-ID: <sashiko-outbox-261345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND 3/6] ASoC: aw88166: fix error checks in
 aw_dev_fw_crc_check()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marco Giunta" <marco_giunta@outlook.it>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <SN6PR19MB23030601B3705BB654636CFBFC542@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <SN6PR19MB2303B5BC9B588D646E568507FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
 <SN6PR19MB23030601B3705BB654636CFBFC542@SN6PR19MB2303.namprd19.prod.outlook.com>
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
Date: Thu, 10 Dec 2026 14:47:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: aw88166: aw_dev_fw_crc_check() leaves CRC_CODE_EN set on
  read error
--

commit 3a5fe7f0df74a01912adaabd2bd0d113bf676b51
Author: Marco Giunta <marco_giunta@outlook.it>

ASoC: aw88166: fix error checks in aw_dev_fw_crc_check()

This commit checks the return value of regmap_update_bits() before sleeping
and stores the return value of regmap_read() in aw_dev_fw_crc_check().

> diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
> index b3d11e1b5d679..5e891bf99bffe 100644
> --- a/sound/soc/codecs/aw88166.c
> +++ b/sound/soc/codecs/aw88166.c
> @@ -461,11 +461,13 @@ static int aw_dev_fw_crc_check(struct aw_device *aw=
_dev)
>  	/* enable fw crc check */
>  	ret =3D regmap_update_bits(aw_dev->regmap, AW88166_CRCCTRL_REG,
>  		~AW88166_CRC_CODE_EN_MASK, AW88166_CRC_CODE_EN_ENABLE_VALUE);
> +	if (ret)
> +		return ret;
> =20
>  	usleep_range(AW88166_2000_US, AW88166_2000_US + 10);
> =20
>  	/* read crc check result */
> -	regmap_read(aw_dev->regmap, AW88166_HAGCST_REG, &reg_val);
> +	ret =3D regmap_read(aw_dev->regmap, AW88166_HAGCST_REG, &reg_val);
>  	if (ret)
>  		return ret;

[Severity: Low]
Does this early return leave AW88166_CRC_CODE_EN enabled in
AW88166_CRCCTRL_REG when regmap_read() fails?

Previously a failed read left ret at 0 and fell through to the disable
write.  Returning here skips that write, and the crc_check_failed path in
aw_dev_hw_crc_check() restores AW88166_I2SCFG1_REG without restoring
AW88166_CRCCTRL_REG.

If aw88166_start_pa() retries after a failed aw88166_dev_fw_update(),
AW88166_CRC_CODE_EN is still 1, so the next regmap_update_bits() to enable
it sees no change and skips the write.

Disabling AW88166_CRC_CODE_EN before returning on a read error avoids
leaving it enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SN6PR19MB2303B5BC9B=
588D646E568507FC542@SN6PR19MB2303.namprd19.prod.outlook.com?part=3D3
