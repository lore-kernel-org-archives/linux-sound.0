Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962186;
	b=17SMnl5rWbc5a8dDyFakESr5Dihx9sOLAMAcXnWP6kUFiE+Zwnsep03gMteNYHOMLTY3
	 LVeH9Isp5z3i8KfeKkerAdkiI0aXyftuca/nFlLEKSfsaAXuLTLvCOAHzaEqja8lxwvD2
	 yL5NNCpgTPYMZmDPJdpxXbBw8GDybftDlu06lmVEvk56wh3oee39m6WQUudThPAdHN7Mi
	 8fmRgBjC+3Gpi+mv4oW713gXb2f19Hf/bYnzHqjsecy2otHfIei5h36fBOQWDQR3AQF+T
	 xCIOz7JbL/UaIS2KUEIhU6g1jQlom8hYFJnJY0XL/a/Cylh4hdIyPZ8wIvugYdX8BqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962186;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YdhM1kQ0NuTlzcUkysWVjIimejFq26P3CilmnqZH2qw=;
	b=O0Za2Cd/POoPA6eAx3SRbsIAqVu+CxBBRx+XxFGTfbOtguXhSY9vQTuEma1N0PbTA3yc
	 pvtuaw132qhQsEAujj2WhsZ8UDpEciRLRLbtcq39OwKIVGKjl896X9UyJeRYeoERkrsT2
	 H9gXHoISUpL2ZqDMTVL09sZsx08cbBYJ454SNCn9Ho4ahsPyOr0wNVBeepqBLIUFFN74p
	 bt7aMElDMA8DmNsw/YJWB4a8LoC/MS833X3ZmCURrFRonOMk54+lg8av1or1gtjsRhJEP
	 t6YTsJAVpwx7K2aK6jBcM9AYnHkEIVhdUgZpksxlagjiwlVqU9AA3LWQ2rgjuYnNDyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgM+TSsI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736D8606A31D;
	Fri, 11 Dec 2026 04:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgM+TSsI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CFF21F0092B;
	Fri, 11 Dec 2026 04:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962186;
	bh=YdhM1kQ0NuTlzcUkysWVjIimejFq26P3CilmnqZH2qw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kgM+TSsIVNhSyyFhsGQeg/0+7D8XoqGI1OI7VYt51fy8Yx1KvU2yGwecvF1yWyATZ
	 UIYeWnG07YgXMC7AqoyaO2MrQAm55m3gQ3NyTkqwkU+bD6m5HzUUREU/zby/NzCIZ6
	 18qt1M73VJVC1G6OO0y3TLkRXtkymqhk0znZM6oDa2CMWbf1U92GWSQcvqIERwlAwg
	 2UQpKn8H1abo6my4dVwiu3ou0Byil1RBrPGZiDiep/bXTctMEyoMtEetq6LQ0lAgqL
	 a+kQ/3pmeaw10CBJEeqeXS8evpFmGiY8rwII9TYzB6YtNFr07TDduOyuRxNdlGcGnZ
	 VZqc/Ir2uEu0A==
Message-ID: <sashiko-outbox-262552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/10] ASoC: codecs: aw88461: support boards without
 RSTN and a default image
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211035836.2233433-4-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261211035836.2233433-4-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Fri, 11 Dec 2026 04:09:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: aw88461_probe() fails with -ENODEV when dvdd-supply is
  absent
- [Medium] ASoC: aw88461_shutdown() leaves amp powered and unmuted
  without RSTN
--

commit b3de1cd39766fa7a86ef32a567f09fbf610e8ee6
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

ASoC: codecs: aw88461: support boards without RSTN and a default image

This commit makes the reset GPIO optional, falls back to a default ACF
firmware filename when firmware-name is absent, and enables an optional
DVDD regulator during probe.

> diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
> index 45e0e6f83655b..e921069203e3a 100644
> --- a/sound/soc/codecs/aw88461.c
> +++ b/sound/soc/codecs/aw88461.c

[ ... ]

> @@ -619,7 +624,11 @@ static int aw88461_probe(struct i2c_client *client)
>  	amp->aw_dev.regmap =3D devm_regmap_init_i2c(client, &aw88461_regmap_con=
fig);
>  	if (IS_ERR(amp->aw_dev.regmap))
>  		return PTR_ERR(amp->aw_dev.regmap);
> -	amp->reset =3D devm_gpiod_get(&client->dev, "reset", GPIOD_OUT_HIGH);
> +	ret =3D devm_regulator_get_enable_optional(&client->dev, "dvdd");
> +	if (ret)
> +		return dev_err_probe(&client->dev, ret, "failed to enable the DVDD sup=
ply\n");

[Severity: High]
Does this fail probe with -ENODEV on boards that omit dvdd-supply?

When CONFIG_REGULATOR is enabled and dvdd-supply is not described,
devm_regulator_get_enable_optional() returns -ENODEV rather than falling
back to a dummy regulator, so the non-zero check breaks probing on every
board without that property.  Checking if (ret && ret !=3D -ENODEV) would
keep dvdd-supply optional.

> +	/* RSTN can be tied high on a board, so the line is optional. */
> +	amp->reset =3D devm_gpiod_get_optional(&client->dev, "reset", GPIOD_OUT=
_HIGH);
>  	if (IS_ERR(amp->reset))
>  		return dev_err_probe(&client->dev, PTR_ERR(amp->reset), "reset GPIO un=
available\n");
>  	ret =3D devm_add_action_or_reset(&client->dev, aw88461_reset, amp);

[Severity: Medium]
Can aw88461_shutdown() leave the amplifier powered and unmuted when
amp->reset is NULL?

Both aw88461_shutdown() and the devm teardown action rely solely on
aw88461_reset(), which is a no-op when amp->reset is NULL.  A shutdown or
reboot during playback then leaves the amp active as I2S clocks stop and
rails drop, risking speaker pops or sticky SYSST faults across warm reboot.

Falling back to aw88461_down(amp, 0) when !amp->reset, similar to
aw88461_recover(), would park the amplifier over I2C.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211035836.2233=
433-1-xiaqinghuan@mail.ustc.edu.cn?part=3D3
