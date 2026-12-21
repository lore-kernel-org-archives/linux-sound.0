Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848653;
	b=EPxKzRchx/PCrpC8NoUG+8YgbYkp/glflUDztV+bFwcomWAbycIjdBzlID5jw7VDM00i
	 bUzOOd0o4QLXgwmzIXkXu8NhAcdCXqyxPb4cuNjQn4YPDxBxEoGz6MHjsqmrLthNx9BL/
	 Ourp9TDbR3rQ3gt1GQjqMpZODAlU4eGf9giBifiFAMBmwKNGKtuovE+B4+w/DFbZOKBGy
	 2p6i4q3KXAAGwIdFqha4tuOzZC68pdrK0yVJeDoiBg4P10q+i+QXRbVMg42BjWxW8KaGk
	 sauWPAn6f1kzsFj1B3/trXBTC9Tzv1mkStJJ9/laoVmalMM7AxQvhps16jrFU1HQxZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848653;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eYpuJerTBhE3xn2m4+l7Huf5EzRMM17y3PKv96qeJ68=;
	b=nY5M+GhsjtbTRUT7U5XM/mlBKMiBobPeRZgFzgalzlRdUJet8fky4/zbzwWMDNcVyu+4
	 B5ThDlcG8qtcFhduzvBXIpQ1t+UcA2FpB+BITvkEZHpGW0hYN3cpBtbaIHWHKVKT8K5yv
	 HN9+8iBb8XNWV/S3W07x6/f5fbztst4buOpDW8OsOV7HfTuWjdZ+wrS9vOjyLJT/yXFTZ
	 m6lP/lmpSlQ4Q1jFZ7wiRjDxGW2duvEk1Zl5c3ef4Us9wMdECFfDVlOamMvKuNWheIff/
	 aq18qQRgjbj9hEfrykTbEUrk5eFwZOugH7YiPDYr5nEHCqPSRxP780+BDkVKZgTFrFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jU0cFlwH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E4F606A334
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 10:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jU0cFlwH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57A051F000D9;
	Mon, 21 Dec 2026 10:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848653;
	bh=eYpuJerTBhE3xn2m4+l7Huf5EzRMM17y3PKv96qeJ68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jU0cFlwHMigm/XblZ5764ublwyAPZXpkLJLN37PW62+yonQDTCPhlI8vZTJPOVY+l
	 6ZNeYuvI8uFamPrWXI7cL8HdXaF3UEfhM3dpH4rR8RJMT9asXEGxs0ggxnOp02mYlY
	 WdV03C9QBLyTo/N9rHW/5SF1jz8KtW4n3rz+z1m9vI0TEUARDXiDstci7Tm3xcVVAk
	 /6oq07JMfSVP0VQoDbR1816eayFD6MWV0wap5G3mZQkZQ/ODtWRSH7mB9OBepIWjB3
	 FL+Pl5rxx1pP0xs94gNnrjOz9Gul14c01Y5cdmv8VmspDXQS12x20UmCBoabdPKQ3b
	 TyGFza6OgYlBQ==
Message-ID: <sashiko-outbox-281453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: hda/realtek: Use pin quirk match for Haier
 Boyue G42
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ai Chao" <aichao@kylinos.cn>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261221101340.2609465-1-aichao@kylinos.cn>
References: <20261221101340.2609465-1-aichao@kylinos.cn>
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
Date: Mon, 21 Dec 2026 10:24:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: hda/realtek: pin quirk on default 0x10ec SSID risks
  false matches
--

commit 5f779213c3c138587cbb94a118e6eed19f973a9f
Author: Ai Chao <aichao@kylinos.cn>

ALSA: hda/realtek: Use pin quirk match for Haier Boyue G42

This commit replaces the PCI subsystem ID quirk for the Haier Boyue G42
with a pin configuration quirk in alc269_pin_fixup_tbl and switches the
fixup from ALC269VC_FIXUP_ACER_VCOPPERBOX_PINS to
ALC269VC_FIXUP_ACER_MIC_NO_PRESENCE.

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index 4c0da98cfe426..7cb3d77b39eaa 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c

[ ... ]

> @@ -9541,6 +9540,11 @@ static const struct snd_hda_pin_quirk alc269_pin_f=
ixup_tbl[] =3D {
>  		{0x14, 0x90170110},
>  		{0x19, 0x02a11020},
>  		{0x21, 0x0221101f}),
> +	SND_HDA_PIN_QUIRK(0x10ec0269, 0x10ec, "Haier Boyue G42", ALC269VC_FIXUP=
_ACER_MIC_NO_PRESENCE,
> +		{0x12, 0x90a60140},
> +		{0x14, 0x90170120},
> +		{0x15, 0x04211010},
> +		{0x18, 0x04a11030}),

[Severity: Medium]
Can matching on Realtek's default subvendor 0x10ec in alc269_pin_fixup_tbl
false-match unrelated ALC269 laptops?

snd_hda_pick_pin_fixup() checks only codec->core.vendor_id (shared by
ALC269VA/VB/VC/VD), the upper 16 bits of the codec SSID, and the pin
configs (ignoring sequence and association).  Any ALC269 laptop with an
unprogrammed 0x10ec0000 SSID and this standard four-pin layout will match.

On a false-matched laptop with separate headphone and mic jacks,
ALC269VC_FIXUP_ACER_MIC_NO_PRESENCE sets AC_DEFCFG_MISC_NO_PRESENCE on
NID 0x18, making is_jack_detectable() return false and disabling auto-mic
switching in check_auto_mic_availability().

Because alc269_pin_fixup_tbl runs before alc269_fixup_vendor_tbl in
alc269_probe(), a false match also preempts vendor-level fixups.

Could this instead keep the 0x1d17:0x3288 PCI quirk and narrow it in a
fixup callback using spec->codec_variant, pin configs, or DMI?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221101340.2609=
465-1-aichao@kylinos.cn?part=3D1
