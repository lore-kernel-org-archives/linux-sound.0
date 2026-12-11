Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962734;
	b=3amYDRo9o2xhYdpQEAJo198k3VcaOxDeB6SRGvfwYaVAe64ZrcZ9AEGLtbCZxch24vld
	 AcrGHB4x1zcO0vUVmsMPyRhV1zxDBUQIG/mhMmAXdRmOvRPSBaZNr9AuP8p+7//wqv29E
	 bfVTW+AuQ8vXEYlUECvT54NU1+QB2QCbGXxrPm2XJMu/7f7nWzNrqClqCNO9UfWWKwd1R
	 zo1KjjyRQLH792FbZ6Csvy+A3pLWjaw/wdfvNdGwlXGR+1O5r99KylcMWS2MRPbsoeFwx
	 o/gOciYqd+0hEsFK4qIZeVU6kgIrwH78xmkiQZOtBmltt1FdsUybd65FWN8k5CODmTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962734;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AObu0SOVdGqyjrYqdofIbtmpBey1DTTlDFDptydNxsc=;
	b=pgg2zqFVEpKu242E9CH2oXPbPFnV3oj+JSVAx6Is0cBKYLNGFfgaRQG/Kh7jbi4n8Dx0
	 t+SO6k5X2+hxdItklet++sZ7bDNgsTcaHeZk8P2DwwPgfhftlx1YLoGnu4C+M+XorPQob
	 ANxESKHPh07d33aewRqy7xKbgO78Ai5p1QTcAAj1ZWDxfRw1Zy8R2xa1DO2HjW1sLWeuE
	 yzT1zyZAJxD8xmddNvnRMJFEwCEV52mFBWhat56uASVUZ7bB7zYYta234dz2ya119wrlc
	 RFoN8QIFHTDQtpdyg7si5CK4C8B3u7R7rMnB2gvc8I/y0x3QzyC5LyGgoe/FQWRJLkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWEZfh9G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64223606A31D;
	Fri, 11 Dec 2026 04:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWEZfh9G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AC401F0092B;
	Fri, 11 Dec 2026 04:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962734;
	bh=AObu0SOVdGqyjrYqdofIbtmpBey1DTTlDFDptydNxsc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oWEZfh9GgwEVfkw+9tetVd6KBNcNDirI5ZCVVk60plquz0hPvU5QOXOUOAvnOwgCR
	 YV1MjNeUFko7sFxjKnY7Ol88hOlnix2ZbTA60xzqRxB0OrijcXVfophEwjXN3s88SR
	 BAxJixFH2Jv9DVmtI+9Q6eIkK2XKNB8zkMSlX/6zK6iHZEBYaT2iqplNjqF6oq98iD
	 gKS2gKiaAf5Ia7h61HopH0IAWNf07NlwiPm0VC+NFtMXQCpa+dcj5NqvspeYzsNJUE
	 xtwKJU2xSCWS1WpEZH+xTNVNwrDhFIoM0PmNlr7waBX9lVOmWPGtoXjJPDv5sSjNo8
	 NiFolzgPd4i4A==
Message-ID: <sashiko-outbox-262568@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/10] ASoC: codecs: aw88461: name registers and masks
 consistently
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211035836.2233433-11-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261211035836.2233433-11-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Fri, 11 Dec 2026 04:18:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: codecs: aw88461: aw88461_probe() fails when optional dvdd
  is absent
- [Medium] ASoC: codecs: aw88461: aw88461_shutdown() skips power-down
  without reset GPIO
--

commit 759409e5dc8b26e56118def915495abecaf09176
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

ASoC: codecs: aw88461: name registers and masks consistently

This commit renames the AW88461 register address, bitmask, and soft reset
macros to use consistent _REG, _MASK, and _VALUE suffixes.

> diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
> index 8b8b1b3e35adf..989f43b26e562 100644
> --- a/sound/soc/codecs/aw88461.c
> +++ b/sound/soc/codecs/aw88461.c

[ ... ]

> @@ -636,7 +638,7 @@ static int aw88461_probe(struct i2c_client *client)
>  	usleep_range(AW88461_RESET_DELAY_US, AW88461_RESET_DELAY_US + 200);
>  	gpiod_set_value_cansleep(amp->reset, 0);
>  	usleep_range(AW88461_RESET_SETTLE_US, AW88461_RESET_SETTLE_US + 500);
> -	ret =3D regmap_read(amp->aw_dev.regmap, AW88461_ID, &id);
> +	ret =3D regmap_read(amp->aw_dev.regmap, AW88461_ID_REG, &id);
>  	if (ret)
>  		return ret;
>  	if (id !=3D AW88461_CHIP_ID)

[Severity: High]
In commit "ASoC: codecs: aw88461: support boards without RSTN and a default
image", does aw88461_probe() fail when the optional dvdd supply is absent?

sound/soc/codecs/aw88461.c:aw88461_probe() {
	...
	ret =3D devm_regulator_get_enable_optional(&client->dev, "dvdd");
	if (ret)
		return dev_err_probe(&client->dev, ret, "failed to enable the DVDD supply=
\n");
	...
}

devm_regulator_get_enable_optional() returns -ENODEV rather than 0 when
dvdd-supply is not in DT.  Because dvdd-supply is optional for
awinic,aw88461, rejecting -ENODEV breaks probe and audio playback on boards
without it; checking ret && ret !=3D -ENODEV would avoid this.

[Severity: Medium]
Now that commit "ASoC: codecs: aw88461: support boards without RSTN and a
default image" makes amp->reset optional, does aw88461_shutdown() leave the
amplifier powered and unmuted on boards without a reset GPIO?

sound/soc/codecs/aw88461.c:aw88461_shutdown() {
	...
	aw88461_cancel_work(amp);
	guard(mutex)(&amp->lock);
	aw88461_reset(amp);
}

When amp->reset is NULL, aw88461_reset() calls gpiod_set_value_cansleep(),
which is a no-op; the devres action registered in aw88461_probe() does the
same on unbind.  Shutting down or rebooting during playback then leaves the
amplifier switching with I2S/TX enabled, risking speaker pops.

Calling aw88461_down() (or aw88461_stop()) when amp->reset is NULL would
mute and power down the amplifier over I2C.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211035836.2233=
433-1-xiaqinghuan@mail.ustc.edu.cn?part=3D10
