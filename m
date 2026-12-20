Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797736567;
	b=EbIX2RAqTiLSeaB4rS4eoJhLCZVK0hwqXN0E+9vIi3Fwr1d08c8NNAb7SGpXOXG1NARN
	 j+q8SVDqQh20GhZsq/Oy9ls0+2/w15wHogvS3l+G/zIH3gKNrbbeeBlMAVRG2BXeCT4L6
	 GjILABX+HGepPtTRlvspujD+DBfhUC/KfHl/pU5+hhrHSyVTflDFTyX1FK2j5e+lqy8uE
	 ymbuuydzxE46HtnbCDXWrp7yDgcQ5je9tkiFLrobMG/TSRjQc4KJVLotak29+AW6HlHrP
	 9tyiDdgVdtA6POY/5IuPwS8NPRyl34yhkPsvNyh8fhb2fjYyCAUKI4OigCyGDKQOFBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797736567;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G0OdDjD8xGGDxlbueYJUgrS0fdIU5cCDHfMOmzC42fI=;
	b=mEmfKdsrxnF/yXUtV8qGeqUSRsUeFVNyz29+I4wbLB4hA3YEs29ACBWB+y5z1iBPuiNr
	 ETVR12Us8Ljgs9uHNyUD4XuZuzt5F32nv3FPdBYufKghfNEL/3ks4SP4mXli9goXjyfRI
	 e/J6dv4ow5GiOhM8UMcN69QZQMOsmGRDdpCQhij7Hs0Tm7gxBujyD6ZGxjhl9uXCg20mh
	 tAriWdS91OpGJWLNNmSHMwar/bPwjcwyWklg8MGjZpQ7xvTF76PJYElZBKu74JVJyoP1o
	 ns4LXDAUKwhoc6n0qMy6FqeW+Fquw07dkjub/7jV98fQs+UDYtQt8Dw6QnuO59H8WQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h510jKYR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FC0606A31A;
	Sun, 20 Dec 2026 03:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h510jKYR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6670F1F000D9;
	Sun, 20 Dec 2026 03:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797736567;
	bh=G0OdDjD8xGGDxlbueYJUgrS0fdIU5cCDHfMOmzC42fI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h510jKYRgMquCUv7RdWJRebi+SFQWYF0Jry8NoTOZA2LcwfoCfy1kdD3sd3ZAorYP
	 +RLCaWp4SZYaGwaHHB4IDVY3NTY0IZXYNAITpMYSQZdZVjzqKJDZP6b4n8QDdLoPdt
	 8LohZxx+MvB2qZae0pbsPO6fi2B1sYG3u7jWAdflv5pkfeg030sMx4egwd3VLe5bD1
	 /YTEGOnT+GjFBQ7l4V50il6GvPAO4mawpWWqKgdQTqUMvPWXBsPORfO+GZ+JEVOAkH
	 6zsgtUBAUYly/7CA0yOBZwEpw7nvBSaLKdQrmIj7ZxGkOppQCjNFHuv8k3q8/ravdw
	 NJNDItg5TgOZA==
Message-ID: <sashiko-outbox-280078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/11] ASoC: codecs: aw88461: support boards without
 an RSTN line
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220030550.1032198-4-xiaqinghuan@mail.ustc.edu.cn>
References: <20261220030550.1032198-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261220030550.1032198-4-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Sun, 20 Dec 2026 03:16:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: aw88461: aw88461_recover() skips soft reset when reset
  GPIO is absent
- [Low] ASoC: aw88461: aw88461_probe() sleeps and registers reset action
  without GPIO
--

commit e9f6310e25550498743abdc934a6031e65256b24
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

ASoC: codecs: aw88461: support boards without an RSTN line

This commit makes the reset GPIO optional in the AW88461 driver for boards
where RSTN is tied high, parking the amplifier on faults and running the
stop sequence on shutdown when no reset line is present.

> diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
> index c1a8cf14157e8..be685616ece3a 100644
> --- a/sound/soc/codecs/aw88461.c
> +++ b/sound/soc/codecs/aw88461.c
> @@ -147,13 +147,16 @@ static int aw88461_down(struct aw88461 *amp, int er=
ror)
>  }
> =20
>  /*
> - * The fault bits of SYSST are sticky in the chip, so a hardware fault n=
eeds a
> - * reset; the ACF register sequence and the I2S format computed in hw_pa=
rams()
> - * are replayed afterwards because the reset also drops them.
> + * The fault bits of SYSST are sticky in the chip and only a reset clear=
s them.
> + * Without RSTN there is no way to recover, so park the amplifier instea=
d.  After
> + * a reset the ACF register sequence and the I2S format computed in hw_p=
arams()
> + * are replayed because the reset also drops them.
>   */
>  static int aw88461_recover(struct aw88461 *amp, unsigned int status)
>  {
>  	dev_err(amp->aw_dev.dev, "amplifier fault, status %#x\n", status);
> +	if (!amp->reset)
> +		return aw88461_down(amp, -EIO);
>  	aw88461_reset(amp);
>  	usleep_range(1000, 1200);
>  	gpiod_set_value_cansleep(amp->reset, 0);

[Severity: Medium]
Should aw88461_recover() still fall back to the software reset in
aw88461_apply_seq() when amp->reset is NULL?

aw88461_apply_seq() already writes AW88461_SOFT_RESET (0x55aa) to AW88461_ID
before replaying the profile, as in the sibling aw88081 and aw88261 drivers.
Skipping it after a transient fault leaves sticky SYSST fault bits latched,
making every subsequent aw88461_start() fail with -EIO until a power cycle.

Guarding only the GPIO reset pulse with if (amp->reset) keeps the soft-reset
and AW88461_I2SCTRL1 recovery path active.  If AW88461_SOFT_RESET cannot
clear sticky SYSST bits on this silicon, the comment could state that
instead of claiming no reset is possible.

[ ... ]

> @@ -609,7 +612,8 @@ static int aw88461_probe(struct i2c_client *client)
>  	amp->aw_dev.regmap =3D devm_regmap_init_i2c(client, &aw88461_regmap_con=
fig);
>  	if (IS_ERR(amp->aw_dev.regmap))
>  		return PTR_ERR(amp->aw_dev.regmap);
> -	amp->reset =3D devm_gpiod_get(&client->dev, "reset", GPIOD_OUT_HIGH);
> +	/* RSTN can be tied high on a board, so the line is optional. */
> +	amp->reset =3D devm_gpiod_get_optional(&client->dev, "reset", GPIOD_OUT=
_HIGH);
>  	if (IS_ERR(amp->reset))
>  		return dev_err_probe(&client->dev, PTR_ERR(amp->reset), "reset GPIO un=
available\n");
>  	ret =3D devm_add_action_or_reset(&client->dev, aw88461_reset, amp);

[Severity: Low]
Can the reset action and delays in aw88461_probe() be skipped when
amp->reset is NULL?

Without a reset GPIO, devm_add_action_or_reset() registers a no-op callback
and the following usleep_range() calls sleep 3.0 to 3.7 ms per amplifier for
a reset pulse that never happens.  Wrapping the registration, GPIO release,
and delays in if (amp->reset) avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220030550.1032=
198-1-xiaqinghuan@mail.ustc.edu.cn?part=3D3
