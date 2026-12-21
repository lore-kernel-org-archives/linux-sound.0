Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855893;
	b=yMBjdu0bYkJA3vlcnt2d3lTgjU68qBKCdxVbr9K2H3GdnE1LPBD9Q72ZE3JxmjGo6d0x
	 wfgqkGQriGu6SNjXHQgT4q2x8HkxFy8K8ciEo8LgcI9gIZsUcE0znTTRBoLEFhdcLEiLm
	 CMiJvd2U1LBcRdupiFAY8GBXfkAGDX9iJaZOnC4219nNXPFYxzLzZBlHUVi6AZ1v2YDT9
	 neGVYaVVei+hdkhGg/J2D7PeuxyY5E3UYXlM0ZeA39/bVRl1JT3+8UFO3AF5bWUA3/pok
	 mpXJvbpbGa5SHRO8wrpAm2Zof5t+RX7UTz+3v0CPRYr8tmisIcM1NE60vlpGRUPopMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855893;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LkQ+xP3lm8wp/sQ+NpD5u1BIYRVTJOslJXcmJ6YQxlQ=;
	b=VWZ/s6vtbr0954QspzoTw8Okpc5Dj8VxWXImu5pUl9Zx+OhFNoTXZ7gWHGMGAF0aM92u
	 MCkDMluFgmMiBdXhESyq3Iyf1iBY43Wk3C1HkzlnCT6LQ86RNvtW8UDVw/1Yll/oy5sTq
	 jgiOyScSV82DtddC39cYpThIuP0Z7H6Bt8VNVCAegkOXiMnj6/OzvBoxAUp7g68+yCVBg
	 Wo9lbrrvjkavji7iGL97/8tvf3ogqC+I/Yn8E5+2d87VyKZSRc856zAt6lZlH/UvaSd4n
	 w5qXlDtofNnwaLN2JlVJpUO8IprraLaR7hb0sH2qwN4F6HiPfQI7BHcN4DoiLgT7kPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FruvBnPI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDA1606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 12:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FruvBnPI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDD481F000D9;
	Mon, 21 Dec 2026 12:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855892;
	bh=LkQ+xP3lm8wp/sQ+NpD5u1BIYRVTJOslJXcmJ6YQxlQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FruvBnPIdN8/2wlELW71kuU45Y/AlTNovz4LrKW92kWwS5C9PMZqpXiLCs0WGeMnC
	 +aPViTjXX7pvdDDGWz4QG39vdfmSvnG4FhqHTRVEEMGYlIXvWUoLmrMovtNxC2GQ2P
	 isGtCJ6Koz6MpFHrJpDhLe2pZpr1uj+PL/XOoBw3vHBJS9k5G9GDU4+fvkjuOE1uBh
	 /YYc86jE8vXRYwP64G8r7GuS1tDOKaa6s7dvZ1CUIjQH28QKeYarybhFHpz73jfTfS
	 JHIsTNXUghq56cjq2/EPqkFVlLlkCjtKUFwe4oX+NGibjt4stSNXFaThIqpItHPRVw
	 5/VuTsl5MCPcw==
Message-ID: <sashiko-outbox-281603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ALSA: hda/realtek: enable AW88399 on Lenovo Hudson
Reply-To: sashiko-reviews@lists.linux.dev
To: guanlan@awinic.com, =?utf-8?b?b3BlbiBsaXN0OlNPVU5E?= <linux-sound@vger.kernel.org>
In-Reply-To: <20261221121201.732704-1-guanlan@awinic.com>
References: <20261218104736.725011-1-guanlan@awinic.com>
 <20261221121201.732704-1-guanlan@awinic.com>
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
Date: Mon, 21 Dec 2026 12:24:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: hda/aw88399: unverified ACPI SSID 17AA380A vs 17AA3814
--

commit 4c26faf3a0f6be8addb22625b415d4edd937c01a
Author: Tao Xiao <guanlan@awinic.com>

ALSA: hda/realtek: enable AW88399 on Lenovo Hudson

This commit adds an HDA codec quirk for Lenovo Hudson (0x17aa:0x380a) to
instantiate the AW88399 side-codec amplifiers and adds a "17AA380A" entry
to aw88399_prop_model_table to swap the left and right channels.

> diff --git a/sound/hda/codecs/side-codecs/aw88399_hda.c b/sound/hda/codec=
s/side-codecs/aw88399_hda.c
> index 81ee8a3987fd6..283dd43b043ed 100644
> --- a/sound/hda/codecs/side-codecs/aw88399_hda.c
> +++ b/sound/hda/codecs/side-codecs/aw88399_hda.c
> @@ -168,6 +168,7 @@ struct aw88399_prop_model {
>  };
> =20
>  static const struct aw88399_prop_model aw88399_prop_model_table[] =3D {
> +	{ "17AA380A", aw88399_swap_channels },
>  	{ "17AA3906", aw88399_swap_channels },
>  	{ "17AA3907", aw88399_swap_channels },
>  	{ "17AA3927", aw88399_swap_channels },

[Severity: Medium]
As reported by Marco Giunta on v2 [1], is 17AA380A or 17AA3814 (from v1)
the actual ACPI _SUB on Lenovo Hudson?

aw88399_hda_acpi_probe() matches aw88399_prop_model_table against the
ACPI _SUB string from acpi_get_subsystem_id(), not the HDA codec
subsystem ID.  If _SUB is 17AA3814, aw88399_hda_acpi_probe() silently
returns 0 without calling aw88399_swap_channels().

Both amplifiers still bind and play audio on a mismatch, so basic
playback testing will not catch it and left/right channels stay swapped.
Checking the "AW88399 Bound - SSID" or "Applying properties for SSID"
dmesg line would confirm which value belongs here.

[1] https://lore.kernel.org/r/SN6PR19MB2303EE3A5B75724735DEFF05FC5C2@SN6PR1=
9MB2303.namprd19.prod.outlook.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221121201.7327=
04-1-guanlan@awinic.com?part=3D1
