Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962578;
	b=a/qF5U8Q1D0nnHX3OuMc/2AJqF1mA6fiBmnN0jk6wAhfPAOHMcRh6K8MoEu1W4tD3i45
	 Jc+Fuc3feJPvwdd0xu3EEq4i+HIgzivdFVfPtLprcfrk8p70yZu8c5k2GNygJIL0BgUo/
	 PnCbCUBPMHIXezpy/McEqaUetJGseI81lMS8HvNhEO81Pn2saxI4v5Irq9CQZDcfM2k5E
	 umhMlQ51V2QvvYqTqL80ySNliCLBjzd+XyG9TmXwBtKLT/DuxuC/HQL3r5SHWjW1gkPeT
	 y8xU900/pVxlAs2+wT5DSpc/+SSJtxe/Bzte5n7bLSgWcQsnBp6shY/Chmtfot9/Fxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962578;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CN2iB6bgpoDDU92k+nVP7rx1YdtY2RxsCTJ0C9mA/cA=;
	b=ZqlHYl93HHlqYxtU/GGxZo/QxNjufEHT4ijJaDGEDBzjtY8xmZgzjHx0W9DJ9lu5SNve
	 AXDe05bEBKf83JTwLxWHi6RXew9JZFmrX+ydHv3fQuH+F9WqYPyoUIuIGudyuO5oeHv5D
	 lzmeO73ZxTXUPMvrJjCn9wvDeqzjQTGMSbYqQXd8ctCrVScQbeLNgGEAiJUhPFOcaJ4XD
	 souHGR5dYbPubouyHTcgLDhvb6iDfPcIS2/9SbXmrpq0DD2XIhz/FZB8pOkWgqoJm5Rkl
	 1l8lXY5OfbQ615tpmMS9BiIYPNL4skvycvP9zgwmAjqPamFagmDeytJMVP/V82Ggp9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtLfuMqD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC27A606A31A;
	Fri, 11 Dec 2026 04:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtLfuMqD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F6C61F00A04;
	Fri, 11 Dec 2026 04:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962578;
	bh=CN2iB6bgpoDDU92k+nVP7rx1YdtY2RxsCTJ0C9mA/cA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtLfuMqDKXZKhGYIEILDJlVX2tmwKeUoZUjSAGQhQn3DEzj1Iw6Y11pXjkZNnKt7p
	 3cSAbj+PqoxQTuZL4SVXvcWJmLq3KL5s4H0rUIw19k9jb/ERbAljh6P6UM2PF8mPGZ
	 CYujqDTLJMHjMhNhCc/RoB29rwk/6+XcMJy4WV7+ia73ll7o8MtW22XtTEnP1J1uGy
	 ux8pKpPTj3EY5mSXru+2LbPPBE0fmIAAiQaZbd0KznBCkLCPdttArNaXJwD2Hv4S6l
	 FmIB6elCiLACPfJvjcsHt6w2gbTDDsPLCSpOnHb7goSKQqwT2o+UWep4yQVl9dd+G1
	 1YMNQxWK637Jg==
Message-ID: <sashiko-outbox-262567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/10] ASoC: codecs: aw88461: use dev_err_probe() in the
 probe path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211035836.2233433-9-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261211035836.2233433-9-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Fri, 11 Dec 2026 04:16:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ASoC: aw88461: aw88461_probe() fails with -ENODEV when
  dvdd-supply is absent
- [Medium] ASoC: aw88461: aw88461_shutdown() skips I2C stop and leaves
  amp->powered stale
- [Low] ASoC: aw88461: aw88461_apply_seq() leaves AW88461_I2SEN set in
  SYSCTRL
--

commit 6c826a744995d1f486f6bed4c6e4966068149322
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

ASoC: codecs: aw88461: use dev_err_probe() in the probe path

This commit switches aw88461_probe() to devm_kzalloc_obj(), treats a
missing awinic,audio-channel property as a probe error, and reports
channel and regmap failures through dev_err_probe().

> diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
> index b3c6a36c81ac6..7dabe5e8242f6 100644
> --- a/sound/soc/codecs/aw88461.c
> +++ b/sound/soc/codecs/aw88461.c
> @@ -600,24 +600,24 @@ static int aw88461_probe(struct i2c_client *client)

[ ... ]

>  	ret =3D devm_regulator_get_enable_optional(&client->dev, "dvdd");
>  	if (ret)
>  		return dev_err_probe(&client->dev, ret, "failed to enable the DVDD sup=
ply\n");

[Severity: High]
Does aw88461_probe() fail with -ENODEV on boards without dvdd-supply?

Introduced in commit "ASoC: codecs: aw88461: support boards without RSTN
and a default image", devm_regulator_get_enable_optional() uses
OPTIONAL_GET and returns -ENODEV rather than a dummy regulator when
dvdd-supply is absent.  Since dvdd-supply is optional for awinic,aw88461
in the binding, treating any non-zero return as fatal breaks probing on
those boards.  Checking for ret !=3D -ENODEV or using
devm_regulator_get_enable() avoids failing when the supply is omitted.

[Severity: Medium]
Can aw88461_shutdown() leave the amplifier unmuted and powered on when
reset-gpios is omitted?

sound/soc/codecs/aw88461.c:aw88461_shutdown() {
	aw88461_cancel_work(amp);
	guard(mutex)(&amp->lock);
	aw88461_reset(amp);
}

After commit "ASoC: codecs: aw88461: support boards without RSTN and a
default image" made amp->reset optional, gpiod_set_value_cansleep() in
aw88461_reset() is a no-op when amp->reset is NULL, leaving an active
amplifier powered on during system shutdown or unbind.  Even when
amp->reset is present, asserting reset without clearing amp->powered
lets a later aw88461_volume_put() or aw88461_event() issue I2C writes to
a chip held in reset.  Calling aw88461_stop(amp) under amp->lock before
aw88461_reset(amp) handles both cases.

[Severity: Low]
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

After commit "ASoC: codecs: aw88461: fix the I2S enable bit and the
I2SCTRL1 writes" moved AW88461_I2SEN into AW88461_SYSCTRL,
aw88461_load_profile() returns aw88461_apply_seq() without calling
aw88461_down().  If the ACF profile sets AW88461_I2SEN, the first
aw88461_start() after probe brings the chip out of power-down with I2SEN
already enabled instead of waiting for PLL lock and boost ready status.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211035836.2233=
433-1-xiaqinghuan@mail.ustc.edu.cn?part=3D8
