Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962347;
	b=Jk70uLfl/uvey7x5WyNfhMfbW5wEXIz9kn4YMxPtD9niRl8V2swpJH5BQ1JTlL9oPd1+
	 tezdfEkURs9wBeSuq/7Z0sQ0JfzMp8nK1i+w+4znC77HGbLZJ4aQaA475E8upB/FUFuaF
	 Kmbz+sLluqwhDAG/nWB5Oju/+yH7HfN7bBi9rlOVj01Hq/G9gVCqnpqVSApySEzvGS1We
	 xERSnY7Efv1y0xeEPk/t2GEY48oOQhiWQcaV89lHunefUgUpR1D8S/Dvu2/3BhbeqIxJK
	 8FuQa3Jg83fy+7UcQoxXzvda0yns0a4Wz8ODU1e7TNFeClIBNq/egVgxygRxsdhlN1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962347;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hMYVi3x/AnrnXGvR+jMHgBj6tYqR7lm6V5OgfulqEXc=;
	b=pnyDVti8ZZMZHYt3uYdObclTQyJcX+DLgMxXZ1KGYDRJwqqcgpNQgxsiJjXyohB+wKL8
	 ekEulMnQ940ZiCQUCVPKajnDt8mNrs6j8MnNh9UDCQbY+z0r49HTBeYYofeLCpGFzEc7J
	 DCkE4rQ5usY3gkT1RT0HObq5iPcv/G74yK0TTAZAeqdH0NB5aYBAMF+7eiU7Pr5oztRl7
	 7+foFYsmxU6qorPV24BtuNdJFoUMSy6npBlR5EURbQi6Y2WA3KoeHSamth0AZ6hPhorQF
	 ZZ+XtVBBhUbdOouTqShQh/WG9VrfoS3qw36jzLaW12q+qHTgAcs7pQDRahl8tiE1JiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyrYhh1V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EB2606A31A;
	Fri, 11 Dec 2026 04:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyrYhh1V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCDA41F0093B;
	Fri, 11 Dec 2026 04:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962347;
	bh=hMYVi3x/AnrnXGvR+jMHgBj6tYqR7lm6V5OgfulqEXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JyrYhh1VQX3BSQNvUFW94f9kAiWqEsE5whMnq8Opzifw1burIDHlmZbX4V28RXrrz
	 XkB9rozNFNZ3ARqD3WBD28q/ojdmojvAosyJTun/44vl+l6CDJQ3YkAs7AiwTEwAP2
	 zYev21nFV4Jh0vWh3dDusFTQMU6/LDxJGJIj8f2KHN1KYkdGfuAfWhJw3mIdAm9pIG
	 aHZDyO89LZ/Tyx0O5DE7wtQbVnLq2U3PABAoI1lfHHvTwk0eLZUNHVeK6uRb3ySDGO
	 rVwB4zXdWRsy/2jcu8Eb425H3pP74vzmUmya6fwWmmx8/OOt5yMDNLtMV1DunIf6d8
	 dqWUscQMfQCDQ==
Message-ID: <sashiko-outbox-262558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/10] ASoC: codecs: aw88461: fix the I2S enable bit and
 the I2SCTRL1 writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211035836.2233433-3-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261211035836.2233433-3-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Fri, 11 Dec 2026 04:12:26 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: codecs: aw88461: aw88461_apply_seq() leaves
  AW88461_I2SEN set
- [Medium] ASoC: aw88461: aw88461_start() enables I2SEN only after PLL
  lock poll
- [Low] ASoC: codecs: aw88461: missing Fixes trailer for commit
  e316e097ee60
--

commit 4626d35290275c8d6c97bc9c24e0bfc478f7cf20
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

> ASoC: codecs: aw88461: fix the I2S enable bit and the I2SCTRL1 writes
>
> AW88461_I2SEN was defined as BIT(3), but bit 3 of I2SCTRL1 is the top bit
> of I2SSR and 0b1000 is the 48 kHz code of that field, so the write only
> happened to select the right sample rate and the I2S enable bit (bit 6 of
> SYSCTRL, per the datasheet) was never set.  Name the rate code explicitly
> and assert the enable bit in the start/stop sequences instead.
>
> hw_params() and recover() also wrote GENMASK(9, 0) of I2SCTRL1, which
> clobbers I2SMD and overwrites I2SSR.  Restrict those writes to the fields
> the driver computes (I2SSR, I2SBCK, I2SFS) and add a macro per field
> instead of using magic masks.
>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

[Severity: Low]
This fixes register bit and mask bugs introduced when the driver was
added.  Should it include:

  Fixes: e316e097ee60 ("ASoC: codecs: aw88461: add the Awinic AW88461 speak=
er amplifier driver")

> diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
> index 13144a6b2d6f5..45e0e6f83655b 100644
> --- a/sound/soc/codecs/aw88461.c
> +++ b/sound/soc/codecs/aw88461.c

[ ... ]

> @@ -132,6 +137,8 @@ static int aw88461_down(struct aw88461 *amp, int erro=
r)
>  		dev_err(amp->aw_dev.dev, "failed to mute the amplifier\n");
>  	if (regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0))
>  		dev_err(amp->aw_dev.dev, "failed to disable the transmitter\n");
> +	if (regmap_update_bits(map, AW88461_SYSCTRL, AW88461_I2SEN, 0))
> +		dev_err(amp->aw_dev.dev, "failed to disable the I2S interface\n");
>  	/* Write the register directly: aw88461_set_volume() is defined below. =
*/
>  	if (regmap_update_bits(map, AW88461_SYSCTRL2, AW88461_VOLUME, 1023))
>  		dev_err(amp->aw_dev.dev, "failed to reset the volume\n");

[Severity: Medium]
Should aw88461_apply_seq() also clear AW88461_I2SEN when parking
AW88461_SYSCTRL?

sound/soc/codecs/aw88461.c:aw88461_apply_seq() {
    ...
		if (address =3D=3D AW88461_SYSCTRL) {
			amp->profile_txen =3D value & AW88461_TXEN;
			value |=3D AW88461_PWDN | AW88461_AMPPD |
				 AW88461_HMUTE | AW88461_ULS_HMUTE;
			value &=3D ~AW88461_TXEN;
		}
    ...
}

aw88461_load_profile() calls aw88461_apply_seq() at probe without
calling aw88461_down() afterward.  If the ACF profile sets AW88461_I2SEN,
the chip stays parked with I2S enabled and the first aw88461_start()
brings up PWDN, the PLL, and AMPPD with I2S already active.

[ ... ]

> @@ -277,6 +287,10 @@ static int aw88461_start(struct aw88461 *amp)
>  		return aw88461_recover(amp, status);
>  	if ((status & ready) !=3D ready)
>  		return aw88461_stop(amp);
> +	ret =3D regmap_update_bits(map, AW88461_SYSCTRL, AW88461_I2SEN,
> +				 AW88461_I2SEN);
> +	if (ret)
> +		goto down;
>  	ret =3D regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN,
>  				 amp->profile_txen);
>  	if (ret)

[Severity: Medium]
Can the PLL still lock during aw88461_start() when AW88461_I2SEN is
cleared?

aw88461_stop() and aw88461_down() now clear AW88461_I2SEN, so every
playback after the first stop polls for AW88461_PLL_LOCK while
AW88461_I2SEN is 0.  Because aw88461_apply_seq() leaves bit 6 from the
profile intact, a single playback after boot would not hit this path.

AW88461 has no MCLK input and locks its PLL to the I2S clocks, and
sibling Awinic drivers only toggle I2STXEN across stop and start.  If
SYSCTRL bit 6 gates the I2S clock path rather than only audio data,
every playback after the first stop will time out waiting for PLL lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211035836.2233=
433-1-xiaqinghuan@mail.ustc.edu.cn?part=3D2
