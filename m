Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798381333;
	b=3TA0hANGpoOZF3dwmfOvlJ/0ephOW3EpAIiX2eCjTJXeFlETBWy0QBm09zElFpiZh7Gp
	 M84w28f/A+oPCW5LImXel7oEyRlIrVl68byG0T3t6WYrb/NxBrSoQsuIrb/7ncdL7I97p
	 Bd9op180s650pXzDgNBtHIFR7FV9sfUOjGOtSivaZsh/zS15LneKLsJFWbe5qoT1SZ8Im
	 QEgin4KJFmOnI5R8MMOlAKw8wf6J3ewdNSJO3/kA6/JgE3YTWPxKE76qJWSRud3NQvt4k
	 TeCHGgSVyB1aOVeTlmOH8j51s9VMkV/erWCp9VqB5S3KjrSOMNv3N8tw3ZiuTBBRW6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798381333;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=EW+lBDYEueFKB048Ges0G0h43eovn9yo7lGxEwW1BUw=;
	b=mILy/uiC84jJySUTO7MCEitqLLto59rYqDLh+redDKZgoC/bieHwTe0vtN/QMwAsxssj
	 8PoWiZSY6Ndo73AJCtWoyB7bisjoxowpOU2eD7zoyqT8q0ZeyXsD08ZRKtN+yCN+m//Vw
	 LT8XlDvmt1SCEMLQD8jY4vtGCVxuBFxpvGG8BgNsV5lC60iKMcy26IetNx+tefa6e8CSB
	 5nwdHWcZ68mGZrQXcQUPPZGiUvTT/AcnPqwRRVWxvlDvpalgrPOgUteeHhqv6cbgQ9HtZ
	 5EdelhY0HBiOXv/i4jO9piC3KFU4umsGZbSz3niYdKnjC44XBRQKz5PkHvlwH+Z8x6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=YoeQZrYD;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2CF606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 14:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D2CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=YoeQZrYD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=EW+lBDYEueFKB048Ges0G0h43eovn9yo7lGxEwW1BUw=; b=YoeQZrYDUO2bsB0bjNf4FGe4p/
	pJJU+q2THG5jB76g4sonxvnD2Ksj67LJwLWkvhmwHbAaHRm3EuZx9/H748OAjSjxCrdmDQ4mQTqWy
	jcqj7PaNhyQX/xFslZChVYYnKXijFecSeaBgIbB2UJaY5UmqpG+2NJ4jCkoa7vrzg8oy37Fc8TvtR
	twzg7rY6Nqo8Mzbkfo1AycM2Olis2bFIo2Ab2FsOxOApWpqUy/VPuzilOx+ws89trRyOLvsw4CmlN
	c1ULehNlWnaPH+rjOgUiWDza5QHahhCeWMv/15bgVn+00R+776KNsfEwaLDwvk61xTaCS3y7t5coo
	lNixngeA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Mark Brown <broonie@kernel.org>, linux-rockchip@lists.infradead.org,
 phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Sugar Zhang <sugar.zhang@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 cassiogabrielcontato@gmail.com, linux-sound@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bui duc phuc <phucduc.bui@gmail.com>
Subject:
 Re: [PATCH v2 2/3] ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable
 on probe failure
Date: Sun, 27 Dec 2026 15:22:08 +0100
Message-ID: <nhMSLXt9Rv25lSn-3U3idQ@sntech.de>
In-Reply-To: <20261223125105.4862-3-phucduc.bui@gmail.com>
References:
 <20261223125105.4862-1-phucduc.bui@gmail.com>
 <20261223125105.4862-3-phucduc.bui@gmail.com>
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

Am Mittwoch, 23. Dezember 2026, 13:51:04 Mitteleurop=C3=A4ische Normalzeit =
schrieb phucduc.bui@gmail.com:
> From: bui duc phuc <phucduc.bui@gmail.com>
>=20
> With CONFIG_PM=3Dn, probe() call i2s_runtime_resume() by hand. If that fa=
ils,
> mclk is left disabled, but the devm action registered earlier still runs.
> So the action calls i2s_runtime_suspend() and disables mclk although it is
> not enabled.
>=20
> Remove the action before returning the error.
>=20
> Fixes: 2d90ecdfa326 ("ASoC: rockchip: i2s: Use managed hclk and runtime P=
M cleanup")
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>



