Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798769578;
	b=RgAK7BzwxveaqPQ8d3rrITH0uOou09ah86XO7qBvGzsJav/P1Uz/y0iSyYIGz6aKzS24
	 hnQUjYYCc5zFP2SsCu6sHm5NunjIyrtPPkwsswLvkQQjT5jM6ioHSw0ygJFqdKHaiJ1Ll
	 HukKZ0sm6dd3QvilSghI6S7Fqj6qewVpn9OxaZLOHRvdMzvotOqdSYhwhzo08AVN+GssI
	 f+FBWBBsAuBWnpuSdVH1lTYjKyOzPktpgzAB9YZOw6nVfSAilGEfU58Jm8KcXKDXhNQV8
	 9cREFu1Bo3xs7Nvp87xjeWQIwGIt+5doCrieW3PedlwAODfsPiH5Nch/GlCsJ+qhYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769578;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XHn4Eedrr3f5SmfgBr4WCtGIxolR4FhnpQYQ5iHuQ0w=;
	b=bMwZBCYI0Liyqx01rVpsDk42YsdK5Fqo7zpJueVRtn+sIkMpuV4jTrr5Nji8fiF1G2kQ
	 PYV01SLPCHFmk2c3dmR1oVkZ7Q40LK2r6wdNDoxcNPd3ZCh5INbTXebf/HUpI0THXzQUE
	 usXs+4cOZSyyFFD7xDPSSq9urZvgZtyE5nuo690eUia7lxjHwxtXNBjHsn7VnRfdlf1lD
	 0m26DaU1fBVJv8PJeU9J0HGQYnWOzu+URmKQj78U+lPUv42wYHBAIf2Qrihrc6lo/1LJJ
	 bCzTz2/GRUlVzdHXBzSQ5wP8uUFVoc9XFY3mvDNC+6scszR0zV+EdYau5YB1F/vtvhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2KtCccn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C61606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 02:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2KtCccn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63D301F000C4;
	Fri,  1 Jan 2027 02:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798769577;
	bh=XHn4Eedrr3f5SmfgBr4WCtGIxolR4FhnpQYQ5iHuQ0w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S2KtCccnJFlqPUYHyU0h0PXe26outKCClo72+xT+4cUvI4BfxW6PYj74Rx7WGywes
	 HvifBZs1NOF6LqrLYqOCzHFzOifPH5Slw/EpXOvnrTWaf/enNXR1ZCCPWajy87mxJ8
	 VZPitO8wE3FRAiczAxwyMA54ONbcC9pN49jhv/vZi2l27DdJx/nReXcgf85rCsEJeX
	 J/3/Vwb6yhIm4smr2QAi0apHcp374776If/ISrFXZaPUYKwjNoShee+I8NO+MVHxAL
	 RX7Yhl+FRtNiFKOzi5Wn7e3LRPzENbudFu9gCNmnD8GbLFtmMJz1j627Yv8C9hL3Gh
	 0mwlqczvVfnSQ==
Message-ID: <sashiko-outbox-294459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Enable mute LED on HP Pavilion
 Gaming Laptop 15-ec2xxx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonathan Zwierlein" <jonathanzwierlein@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20270101020735.35066-2-jonathanzwierlein@gmail.com>
References: <20270101020735.35066-2-jonathanzwierlein@gmail.com>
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
Date: Fri, 01 Jan 2027 02:12:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: hda/realtek: duplicate mute LED fixup
  ALC285_FIXUP_HP_MUTE_LED_COEFBIT
--

commit 80604545294a57d936d860328c6de400cc7f51ed
Author: Jonathan Zwierlein <jonathanzwierlein@gmail.com>

ALSA: hda/realtek: Enable mute LED on HP Pavilion Gaming Laptop 15-ec2xxx

This commit adds a new ALC285_FIXUP_HP_MUTE_LED_COEFBIT fixup entry for the
speaker mute LED and applies it to the HP Pavilion Gaming Laptop 15-ec2xxx
(0x103c:0x88de).

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index 4c0da98cfe426..3fe62a7f85c3c 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c

[ ... ]

> @@ -7773,6 +7774,10 @@ static const struct hda_fixup alc269_fixups[] =3D {
>  		.chained =3D true,
>  		.chain_id =3D ALC287_FIXUP_CS35L41_I2C_2,
>  	},
> +	[ALC285_FIXUP_HP_MUTE_LED_COEFBIT] =3D {
> +		.type =3D HDA_FIXUP_FUNC,
> +		.v.func =3D alc285_fixup_hp_mute_led_coefbit,
> +	},
>  };

[Severity: Low]
Does ALC285_FIXUP_HP_MUTE_LED_COEFBIT duplicate the existing
ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT fixup?

alc285_fixup_hp_mute_led_coefbit() and alc245_fixup_hp_mute_led_v2_coefbit()
are identical: both configure COEF 0x0b bit 3 with polarity 0 on
HDA_FIXUP_ACT_PRE_PROBE and register coef_mute_led_set, without depending on
the codec variant.

The 0x103c:0x88de quirk could reuse ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT
directly instead of adding a redundant fixup enum and table entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101020735.3506=
6-2-jonathanzwierlein@gmail.com?part=3D1
