Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925453;
	b=o2EQUZdPlmREHG8T44WxLRNmIMBbKRQS89Ng4sCNAeMloDm/axh7Qnw8x8zh0+esDGIZ
	 ifcraSBoLzL80uL3Kgyci2N7AS/DuadmQEiOum5d0jngr76e59ii90Nb3gDI7uEGackFW
	 B2HVGJ1dwpIdOo47TdppOdBsu9z5uO03llMbyVS5Uo87qwEXMuWh+bFMR9G7LSUTPw8Zv
	 QrJl9CJ5+eGg6RzfzBQMsB67sQBQCWWGxvYaIPtbB4ouDDu03p5cZ39K+aPkG2PWaOqXc
	 6nRIz/P5nJX+qFu6D0/9I3hJg3lsvONzucBpoXoLMlUiEunTUyQCEFHzVl7RLiC2Asg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nO4uFQyvS1tgNV98NkLV/zNX6KrC2rX4F2zBrl/1nEc=;
	b=otMf1uKN+HDyJRUHOAJHjsnIjYeVAKuvQmxHW1mYmglbd+ifU65LTm+FC+ogs8KXLuqr
	 bFSyBdsf4nij2mUBV13wwgz5C7zuQaJ5CK6FJEDG+ss4gaDQkGlOWsoztPxNhULouzfY3
	 dOHrSF9UpEl7e/fBzz3o8JIKwdz9rPgh95AZv7eAup1zbpKHXTM+t5OgwqsTU4N+wiEqV
	 4rPuam6nhQ3IkYU/9v+H8URIq1HCyv2gPT2N4LkHwizu3I8C6GU1R5XIMVO6JKWJd1E20
	 iLewAfetoWrgFmAz6MjZivUE1HVuLVzpLJ+dL2fhPCDFKzWQLKxAq9nLXcC1ULxeCdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBtIhL7P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E5F606A327
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 17:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBtIhL7P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB8F61F0092B;
	Thu, 10 Dec 2026 17:57:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925452;
	bh=nO4uFQyvS1tgNV98NkLV/zNX6KrC2rX4F2zBrl/1nEc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TBtIhL7PaQ6yC9Y501kQBj4H7JZyZhAENKNhb4gEyZsGEfHWPqgU5Pmzw7Q1cZgkc
	 qdRvEbfvMSOCujksw2lkdh/zzhEw5RtIk+Na4+MX1SlYlbF9e966J6zthCuFsih+i+
	 58buThU2mu7gZH9Q97FsyEPt8kFyRPCG7syYvBGuwaDu6vUKzWabPku4QE/I9+UCxX
	 8gbgqXf+7AR23ARX2h8NMTtd8yGjKz8SplJh1DaXTPwh+fa1r+XnMVsVtIDLpzj/LS
	 Rfy1JLYGuZViw/uxU7UB7JaZOB/7TRQTv3KI7/DK0YxlrBb1Mfo0SsjfiteicvuKmN
	 qzLBTIwTtuZZQ==
Message-ID: <sashiko-outbox-261797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: hda/realtek: Enable mic-mute LED on HP
 OmniBook X 16-bg0xxx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derin Eryilmaz" <derineryilmaz0@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210174324.153032-1-derineryilmaz0@gmail.com>
References: <20261210174324.153032-1-derineryilmaz0@gmail.com>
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
Date: Thu, 10 Dec 2026 17:57:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: hda/realtek: unused ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED
  fixup entry
--

commit 22aa22dcf04b175c2f18941df2a1aea5c4264516
Author: Derin Eryilmaz <derineryilmaz0@gmail.com>

ALSA: hda/realtek: Enable mic-mute LED on HP OmniBook X 16-bg0xxx

This commit updates the 0x103c:0x8e60 quirk entry in alc269_fixup_tbl[]
to use ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED instead of
ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED so that the microphone mute LED is
configured alongside the speaker mute LED.

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index 2d436bf233873..ce57514f71df5 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -8347,7 +8347,7 @@ static const struct hda_quirk alc269_fixup_tbl[] =
=3D {
>  	SND_PCI_QUIRK(0x103c, 0x8e3b, "HP OmniBook 7", ALC245_FIXUP_CS35L41_I2C=
_2_MUTE_MICMUTE_LED),
>  	SND_PCI_QUIRK(0x103c, 0x8e43, "HP Laptop 15-fd2xxx", ALC236_FIXUP_HP_MU=
TE_LED_MICMUTE_GPIO),
>  	HDA_CODEC_QUIRK(0x103c, 0x84ee, "HP Pavilion AiO 24", ALC225_FIXUP_HP_A=
IO_SPK),
> -	SND_PCI_QUIRK(0x103c, 0x8e60, "HP OmniBook 7 Laptop 16-bh0xxx", ALC245_=
FIXUP_CS35L41_I2C_2_MUTE_LED),
> +	SND_PCI_QUIRK(0x103c, 0x8e60, "HP OmniBook 7 Laptop 16-bh0xxx", ALC245_=
FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED),

[Severity: Low]
Does this leave ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED unused?

This quirk entry was the only user of ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED
in the tree.  Should the enum value and its alc269_fixups[] entry also be
removed to avoid leaving dead code?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210174324.1530=
32-1-derineryilmaz0@gmail.com?part=3D1
