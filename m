Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798381666;
	b=xEuGgWlqftk6eVoCSKd1Pw5JcPk63HKG+eSrI60fP+A8MqPj9SqqxvakxI9p2d5nEIZk
	 LJ38E+Dax1PKpzFg/tdGk3VvOnXCAZM5ypektKtgfa1DPsoLaJmqYa+60j+jZx0vx2gqw
	 g7YP1nNqBqxncFu+ojbNjUskcVOYYP7MEATg1TLJ+1a3IC5P6YTwhm67YfgTdTRELl1F1
	 PIcuDlerjY5o1v3BlYgmXLwfedmKXtYyIAOf0grIczC6njxwObp6jMKozJrxWQIM1B0Ek
	 ZrcbDcwSuKGzNkbB4KTzYSggn8xhUQ7hXXxgWm//2YBt3s+huzBzkSZTmNRDN6rlCVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798381666;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=Aqm82o2Rp5dJSOU3FZ9qdrRXFB2xT28ioXYeUOc81rw=;
	b=3aO0LWjNdn/KxlvltpeJS5xze7Sr4p5oIqxg4nZCghH3mehuTmAKu5UvAEDwou9sDfs0
	 qRn9gMobzyBO1ZKAN+G0FYHcU5ZMHStkS9MFnWiK0BcW+pCVoCIfN8TECS5wM4Tpcu5Yc
	 rxcwQ4eD8Mpp4rnfkExLXoIoGaiUnVwwxGS+KZXpW5hO4MM4Rn5rRBXAIi3cLfCIG/cvT
	 reqdLvD0D9JQYW+u/HvoXEU1j2rt0IxlJej/YV3HgviTeYRMsroVQm4IGogFg3bb+7m3E
	 UeOz8WXUbgPTRQi0cU3A4pa6qNwJTtUYumD54W/AHrpGC0n0h0szZroa7L2akKsQW1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=EF2Zwee5;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00AF606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 14:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=EF2Zwee5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=Aqm82o2Rp5dJSOU3FZ9qdrRXFB2xT28ioXYeUOc81rw=; b=EF2Zwee5fzVrghwRUGwxSxfFlF
	HTM30f0GL+2wTqGi3pOl7gn8Zam6HuC4BAJG7/M+/KjbNGJYzVONfh2j6bomCJQBR1QGcUlz2SNze
	iittfHgWvC2ayBOO6SnI2Yr+h9/fcZP7oYRja4rX1f3i0+KwQCxxHETOr3/wQ/QQazoXRFvA5yuMC
	VMxY8nWKxsPTi38R7/o1dZC73LAAIlsljZzrRf5jUo/DEKPRoVMDDKY9GTPZaNv5tdKyQTMsWXG/T
	vkmETVYyDxG+GSTrxFaFPvu616GoRaJ02ucVk/+BidNYck9RuLvNFCA9E8pzIJ0kE84NIUzqPD6Z3
	XVxWmCIQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Mark Brown <broonie@kernel.org>, linux-rockchip@lists.infradead.org,
 phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Sugar Zhang <sugar.zhang@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 cassiogabrielcontato@gmail.com, linux-sound@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bui duc phuc <phucduc.bui@gmail.com>
Subject:
 Re: [PATCH v2 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk
Date: Sun, 27 Dec 2026 15:27:39 +0100
Message-ID: <ugA7Qp3ZSuC6Bf6l732XkA@sntech.de>
In-Reply-To: <20261223125105.4862-4-phucduc.bui@gmail.com>
References:
 <20261223125105.4862-1-phucduc.bui@gmail.com>
 <20261223125105.4862-4-phucduc.bui@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Mittwoch, 23. Dezember 2026, 13:51:05 Mitteleurop=C3=A4ische Normalzeit =
schrieb phucduc.bui@gmail.com:
> From: bui duc phuc <phucduc.bui@gmail.com>
>=20
> hclk is acquired with devm_clk_get_enabled(), so it stays enabled until
> the driver is unbound, even while the device is runtime suspended. This
> wastes power.
>=20
> Get hclk with devm_clk_get() and enable it from the runtime PM callbacks
> together with mclk, so that it is only on while the device is active.
>=20
> As hclk is now off until the first runtime resume, set the regmap to
> cache-only mode in probe() to avoid accessing the registers before then.
>=20
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

I assume this was tested to hardware, just to make sure there is no
behaviour change?


> @@ -101,9 +102,15 @@ static int i2s_runtime_resume(struct device *dev)
>  	struct rk_i2s_dev *i2s =3D dev_get_drvdata(dev);
>  	int ret;
> =20
> +	ret =3D clk_prepare_enable(i2s->hclk);
> +	if (ret) {
> +		dev_err(i2s->dev, "hclk enable failed %d\n", ret);
> +		return ret;
> +	}

please add a blank line between the clk_prepare_enable calls



>  	ret =3D clk_prepare_enable(i2s->mclk);
>  	if (ret) {
> -		dev_err(i2s->dev, "clock enable failed %d\n", ret);
> +		clk_disable_unprepare(i2s->hclk);
> +		dev_err(i2s->dev, "mclk enable failed %d\n", ret);
>  		return ret;
>  	}
> =20

with that
Reviewed-by: Heiko Stuebner <heiko@sntech.de>



