Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437722;
	b=nZt1n3mG4x+K18YiBC4YGrQneQ/FeIr+SxAiyJSTIEEtI7TNZL2XXkD6K04lq7kQv40I
	 w1hckHSONJYVGJf/YJUjUDBMQSYAGIICOmtXVpQ5MQm7469/qwpfB/JzRF9FwpNAy0bT+
	 d5JLrK3Z6ATpmhUYjgXzwHjZ6QHbFAYIn9+BZhTYuF4uaiMCwDcSnCkn0jTpciDuTMrQT
	 sfqVrBa9s8kvO4wlpIPdBe1TE+cLkgk5avZOoMe/V8HyFeqfauPBbHmdM72dF/z2ivKJO
	 x2sMocpA22jTFTe5D9rCFN/tGweEHa+bV4jVMTcL+NVnMTvOp4885ue5Kux/wydpYRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437722;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EkrgcoYDcNuTRl/bleglR0VaQSbifjJoXVB4dV4PbEc=;
	b=KD6LW02P4JYL9n6SlZuHFSRidV8Ch1WpZz3RcjYazbVxvI9r/v7c4GBGBwz3b4aVe4th
	 mHetbYRvaUgI7xt3PpgMFeWOGrFz0Ia7g4xcM3ETkTClgVx6wHsZd4ty7ZnJxg5eQsDxS
	 8UbgCH/8MFS9tr09fjWRDRpyLHOBgzIH/brzCjpnCKVG0qROX2UZimI5yrObZBj/gc9XL
	 uBg7X29MtkB/sbh6kX6YTGbY3+9NDDpNu9TnTfXKtrvQbpTJhVZjbx8nD95Kc0UUe5+v7
	 A7BC3svjuBaCVRE6hH8cdWDAmcVJCopC418f7OkNHFmTv8esa8YTLtxuLzD3OXntegQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOdbYrZx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D17606A320;
	Wed, 16 Dec 2026 16:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOdbYrZx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 306271F00936;
	Wed, 16 Dec 2026 16:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437722;
	bh=EkrgcoYDcNuTRl/bleglR0VaQSbifjJoXVB4dV4PbEc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oOdbYrZxXTQyDW8GBnpzs48CVo7f6RI2e41nMB1eNox9GTDnLxIj3Q0R0aotymHul
	 iAJsBOQ2Jc79hQQc263m5PZLOx9IBBcHYFtQ06a6XbX7wdM9nrkm4AzAZ2ui4qJtF1
	 Vgxi0qQuY+qA3SZJ1rO/6u0GvH7JxogwdatBtNeuJoZ0bFEORGUco4G8Olis+uOkaf
	 Qa4OE1J/YRDaZqrZ6j22dW7arTduE4K536nxaPSBCSINrhGuuhVdKvXwaMf/70MoX1
	 hOa763ye4NoXk4Ey1JLxQM3mGUH6g0lN9OlJxAW2zGhg6A4KKjSMlKcmf3zIixfxdH
	 UPQo/FLbF5Tmg==
Message-ID: <sashiko-outbox-273437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/14] ASoC: codecs: tfa9865: Get the chip data from
 the match table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-aries-audio-v2-12-1bfa21fab238@yahoo.com>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
 <20261216-aries-audio-v2-12-1bfa21fab238@yahoo.com>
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
Date: Wed, 16 Dec 2026 16:15:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: tfa9865: missing i2c_device_id table breaks non-OF
  probing
--

commit c128c2af3ba0f701439069fe8b0f25b20f7b4402
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: codecs: tfa9865: Get the chip data from the match table

This commit moves TFA9865 chip identification and initialization into a
callback and retrieves chip-specific data via i2c_get_match_data() from
the OF match table.

> diff --git a/sound/soc/codecs/tfa9865.c b/sound/soc/codecs/tfa9865.c
> index ca1a458e6f651..37d51769a9a6a 100644
> --- a/sound/soc/codecs/tfa9865.c
> +++ b/sound/soc/codecs/tfa9865.c

[ ... ]

>  static int tfa9865_i2c_probe(struct i2c_client *i2c)
>  {
>  	struct device *dev =3D &i2c->dev;
> +	const struct tfa9865_data *data;
>  	struct tfa9865 *tfa9865;
> -	unsigned int val, devrev;
>  	int ret;
> =20
> +	data =3D i2c_get_match_data(i2c);
> +	if (!data)
> +		return -ENODEV;

[Severity: Medium]
Does this break probing for non-OF I2C clients, such as devices
instantiated via I2C sysfs new_device?

Previously, i2c_of_match_device() matched these clients by name via
i2c_of_match_device_sysfs() and probe succeeded using the hardcoded
driver data.  Now i2c_get_match_data() returns NULL because there is no
fwnode and tfa9865_i2c_driver has no id_table, failing probe with -ENODEV.

Adding a const struct i2c_device_id table using named initializers (with
driver_data pointing to tfa9865_data) and setting
tfa9865_i2c_driver.id_table would preserve non-OF probing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-aries-audi=
o-v2-0-1bfa21fab238@yahoo.com?part=3D12
