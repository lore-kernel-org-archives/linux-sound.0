Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840471;
	b=us+OgTEYZgtZjOCc0Vyd0WA5PvC4bM58KQKBhtzIbf3qZ6CoSqTHv2Wklsqti1rms2tJ
	 a4tWBXHvJNMnU+zcyMJ+oVm/MZRIdegOVB6SAo/XK+l0OIwdzQN386+dHex265Y1tG2se
	 ALNNBZB7m/2eYlgVRPSFlmKcgvyYgVcCcTvH3GvJhn6ppCEonCsurcFnbAoGOQkL2QdKi
	 VfE1xR/HgXF88eqEyvn+8W71nwHBhtXoRYcN8rATaMXey/TWG/e+RcdXEZ0xSGzf5HjKz
	 KAYS08flVzEmO/kj8VorQ242zT7ZuVLz0xtzVY7Xy6eArJoAA0nXzHy3l9kuzunhC5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TDefRzcp0V3Iyp2HXAvjvEILR7kTNL8iTFkQ8To4eSk=;
	b=UNbt4CMuNlILpMGYZUecOK94tPjf+6o+SOG3IIbnsFNuq1qn7PYm5WUdw63vPytHXj+B
	 B7E4YB1Ggi5ECL0kM8Iz3+Q083Bfhl3mPp2XyEdddaEQ79rCAYlLSSJkyGBgdukfzFnWi
	 mvs1BwiD3yhD/HCPLpGOugI/yJbl/kZgFKGInx99zdg1n+bDgalXSVZGnaXCGJnHFjl3p
	 pQhYfvdjlq616YKUQrMdoPiJodu0DuztNcceY96o3Q3pqXH5c0KN/5qcpaPkt0ceja044
	 HsiR3Dotp5V8WrllTvF7TvXJY2JiZp9Hy9EznVGVWdPimqWxZYqrXSGHwciEkSJUnIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NFfi2OI2;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31409606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 08:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31409606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NFfi2OI2
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1019551f8f.3
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840469; x=1798445269; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TDefRzcp0V3Iyp2HXAvjvEILR7kTNL8iTFkQ8To4eSk=;
        b=NFfi2OI2NMel/fFYrsKgpqSmlR+Cez3521HiKR8ucfyijeWTCy/mzAiNTXMeP4Loz/
         Ogaans3HlzWFLdyQxUSCfDbqd6Wali071lsrtM1JfX4LcOvhz8u2RHY80cuf25TXE2QW
         xiOVZkQLZA6kWsxN3Tpbkykqg4W1TlDkBlIpUmJMIxpzFZZOvLjCH6UhIg5EnxqG/MHD
         3HESES74lUAU5H8CNjNeTPDTJ4jNOb/qQF95RSBe2UGLsGgHgb57txrr+XkpBnv9unan
         TwYrNeNCoxgLinkImHDEqgE7brNWOvXOZ+Mg2ubygM9y8xkUNBpmSRSyyA3lYrHQjf+V
         uIvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840469; x=1798445269;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TDefRzcp0V3Iyp2HXAvjvEILR7kTNL8iTFkQ8To4eSk=;
        b=AzLrj89Xkfea+QJqZBlAD7oMUBlO8BXFS/gaN8yUMQcAOQSIhqf2wBDzdbvBe7kh8K
         ZJTdFCta1f1l/Fg71p7Ep7BO6xvMgoGh4W5YJA1wXws73KeCmTIhg5z2ObkRx0qd4gkl
         9yocLy+1MnkjL6QNu30voIhQ2cSheVerhG+R4s/9XpwfIGHr0tSsK00jnF6dUuIZ/8sF
         fKb/DNvOmYQKKfzHQUgRBTL3niD+uOOAAxdmLFgwKY5DDZ7E9KMpdx16SHFB2XDEWBeB
         ZA3clhFpSH3loUziTbQJBH1YPu/dkQbDt3Sjpx9z7Keoz4rdGOLMYv5ocKqRePMDWVt+
         uExw==
X-Forwarded-Encrypted: i=1; AL+hErHfTdH1fIgG1rj9NRu7Hiygi+rbTvZu4F7bijSWJGOzfcQ0tljopcT951J1isR/n58JXju4QJdpqUcGDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEq5Sn3HfsWoJKxvsoLCABlFm6E3bqixlTOIXni6HNj0XSovMfq
	yKPGynygwah/WeT3ZaGES3A9gP3xPVa63olMrBniPC9z8/O2D1N3LaIlT148gExj5vvGtePy41a
	VTCFn5wc=
X-Gm-Gg: AZFdTZeZj0mrINOVCtTbsV2U4D4jYDhmss4xxdng9frKKSQU/ZNh5s2uGnYV2W3SFYE
	KvWbojSqlJo2mwpSOxi6Ot5jzjQB/jekHHpKri16k3lZJcx7OnSj5xYyuVJx2zG/b0UVFAlOHNF
	76gEowVMWZ7LsDneMAuZeyoeQL5LIt2bTKIoyDMhoFUspWyiswhdAWBgISuAS4ST8kkpbBY/JzN
	3Wf+37RUpnPRxqGLr9URxzkUZyigWUkTfvCCEUSVFJ/sBwu7RlVsqJvo1yiRge1Y7YLb/k9DX++
	pFyYD/wa5m5xGN9uDPDSTQMo6xgexINL9mcXyF0H1itdJfP+f+HjIGItv6ZdL5a3Clw9YDguIV7
	NThRvTLgoZZNvtblG6J9/hKrYQk3NdAE6mTMlB4daBNEubJ7OSBBlwIOV4NSw4l4QRPeiWcXmTw
	m/AQyZV9C8vSIS+khDfKfMBUQIPR9Nl0KvlkfIi37H6L3SCkcJQOJtyRyo86iKp5OrUOp9wlzDE
	QEgJh1VGuSrRyyzMLu/tkLqGLLYauUpUfFVkBXxKjHn2xZvtj5ya86A/qxAQ/A9u3FBZrqmDPa4
	FyizlWxG3sjLx/NuekO/0PoQk93uwkK/JXSIcJ5nbBEk1bbqrU2O4cC7K49VyL/DmBcG5AOyswK
	GgE/ntzzLevkXGDqIB44RoB9fi9Qkzd7so00LfQ==
X-Received: by 2002:a05:600c:64c6:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bdb2545b3fmr95419715e9.6.1797840469545;
        Mon, 21 Dec 2026 00:07:49 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm178985785e9.10.2026.12.21.00.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:07:48 -0800 (PST)
Date: Mon, 21 Dec 2026 09:07:47 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/6] ASoC: sunxi: Add Allwinner A100 audio codec driver
Message-ID: <ayjdmI9xzTT74get@monoceros>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
 <20261219203215.343285-4-alexander.sverdlin@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="b4ix2ag7p6mmg3n2"
Content-Disposition: inline
In-Reply-To: <20261219203215.343285-4-alexander.sverdlin@gmail.com>


--b4ix2ag7p6mmg3n2
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/6] ASoC: sunxi: Add Allwinner A100 audio codec driver
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 09:32:06PM +0100, Alexander Sverdlin wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> which gives you more
build dependencies that you need. Just <linux/platform_device.h> for
of_device_id is good enough.

> [...]
> +static struct platform_driver sun50i_a100_codec_driver = {
> +	.driver = {
> +		.name		= "sun50i-a100-codec",
> +		.of_match_table	= sun50i_a100_codec_of_match,
> +		.pm		= pm_ptr(&sun50i_a100_codec_pm_ops),
> +	},
> +	.probe = sun50i_a100_codec_probe,

You're aligning the = for .driver, but not those of
sun50i_a100_codec_driver. I'm not a fan. In my subjective opinion, just
use a single space before a = because that's the only way to prevent
diverging over time without patches that touch more context than
semantically necessary.

Best regards
Uwe

--b4ix2ag7p6mmg3n2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3k8ACgkQj4D7WH0S
/k6xUAgAji4HKK6YKToWhU5roYJWOa6mCnHSRliuKpeECIw9t/aq+NZvVKUvWnM6
Pjh0hRLlDlIftHaKRf0wIM+0+g2Fl2vQ6cEu6F9a7OPEKvrA/ku2+qgD5qN4L/xs
kpD1rbE1FdrfQltu35IkQl+jy027NTTEdqkuenaaaGWxO0hVgKG+X+4b/XmIAEm6
nKs8POBw7OB351QBf4QKRZy946OB7qonoAxrZp1IBHbZ9NzpMTBBIwado/CHUA4o
vyWF9k7RvyIjdaExjVKtLadXa8mY+KpG1a6kstUO+ed0P8ejGVZQMxXlV7QertNl
hclarTiIc7CzwDmcDb1nVWUPsIRgHQ==
=kY6u
-----END PGP SIGNATURE-----

--b4ix2ag7p6mmg3n2--
