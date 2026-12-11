Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011008;
	b=LPuyBBAxRwXnrS5pCGMGm5p4LfHgAdVoky5Qqv0PxQNJRmDltj3RDxmAEfX9riarqbB9
	 1NYtQg4KmWw76hMEmtKCShA/5Xody56URwgJeutk6EChDsTO94Noa8gLxJMtcSL76aZYz
	 hsueOaI28w/Zat3p7gfteXYTQtu+Ddr1UDoHT/dD6hNZidp8MDV/SWU/UQ+TwKXRu9X68
	 sHDWRHccqQWupR0x/H7Zho0vUsdXbfa92kymLu+4ss2i2rxCAbCnpBjcWj73e9iDHoMo/
	 aZyFg6xyEnzMO1q83HUErkxKoezXBolF2n3IU2IO/CzYwFx69T6wQ16NN/eSvPH6Z4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011008;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8TuV9PzdCilZS/ELSODrGuJvHZuKEVSAkhevjwrrIRE=;
	b=jR+ld6MV6557lMn0XgqoKaUOOHGhMd3dYH0i5SEyiWmqBVEiKuRwaJ362qm+avbGe6Qq
	 9QYOeEOmDkhNxisJjnJI2m1wHsQr7XS9zdz2XM751sE5tCDleKzHfovHemGH63upj+/Zu
	 d8aju9uUc8pYzRIbXS8AuSdRdkUXl3XCE5A0+aMl5l3ThY9tQRzqZ3pjQjL/FVRKhWHAD
	 gmnQxyiisf/HIW7T+6Zeiuk6vJQMZt6TUCf+Lo/SZvvrRtpW+U3/jgpWGDoZFt3sWfI9K
	 oJOY1AIimKe26MPRbnDddwFpRX1rISOWpEOlpmdTdnfobuAWHwd/QKETOHPhFiouhxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajIF6Vsd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78ED6606A336
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 17:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajIF6Vsd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 429211F01562;
	Fri, 11 Dec 2026 17:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011008;
	bh=8TuV9PzdCilZS/ELSODrGuJvHZuKEVSAkhevjwrrIRE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ajIF6VsdvGLW1snEamEG3oij0IIYBPwzzOh+WzUq1mDde/A/3FlYJSLN4jgyxohPu
	 igdnXWym9yOzRhC2NOzdwrZhH+GjKXc99VGwqmif12ZVtS7NEhbJzQWReylrrM8JWF
	 OWmJUbqvHod/4v+p4bP8PzK7VCzVXmqVEtruZAMjiSlH0XOT3oyqI0jp0W+U+3qfZm
	 00jWDFHaveibmxO1l/O6ViS4z9i8TcWaR/BAyZmEX6l7vB95ik5kctEmcuuytQa8bd
	 Q1fhdKAD+Tb4K7W1znM7J05+Tp27CtAaMmMj1XcMcoR4Y1s72fTeLalzAYg2jxXJQM
	 6EJ6YYHLUX69w==
Message-ID: <sashiko-outbox-264160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: amd: acp3x-es83xx: Add HP GPIO active-low quirk
 for Huawei BOM-WXX9
Reply-To: sashiko-reviews@lists.linux.dev
To: "Valery Teslenko" <teslenko.70@mail.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211-for-next-v1-1-17a958c7598f@mail.ru>
References: <20261211-for-next-v1-1-17a958c7598f@mail.ru>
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
Date: Fri, 11 Dec 2026 17:43:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: amd: missing Fixes trailer referencing commit 54fcd9dd44b2
--

commit c583e4ecdf01f3bd5edec8c21e6fd2b4d80c0c35
Author: Valery Teslenko <teslenko.70@mail.ru>

> ASoC: amd: acp3x-es83xx: Add HP GPIO active-low quirk for Huawei BOM-WXX9
>
> On the Huawei BOM-WXX9 (M1010) the headphone amplifier enable GPIO
> (_CRS GpioIo entry 1) is active low, while the driver unconditionally
> configures it as active high. As a result the headphone amplifier is
> driven with inverted polarity and there is no sound from the headphone
> jack.
>
> Add an ES83XX_HP_ACTIVE_LOW quirk bit and enable it for this model.
> Speaker GPIO polarity is unchanged.
>
> Tested on Huawei BOM-WXX9 (M1010) with kernel 7.3.8: with the quirk
> applied, headphone output works.
>
> Signed-off-by: Valery Teslenko <teslenko.70@mail.ru>

[Severity: Low]
This fixes broken headphone output on Huawei BOM-WXX9 (M1010), whose DMI
entry and unconditional active-high headphone GPIO polarity were introduced
with the driver.  Should this include a Fixes tag for stable backporting?

  Fixes: 54fcd9dd44b2 ("ASoC: amd: acp: Add machine driver that enables sou=
nd for systems with a ES8336 codec")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-for-next-v=
1-1-17a958c7598f@mail.ru?part=3D1
