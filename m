Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630940;
	b=cKzhQuWuRH7RF2qHPqiiRQJ+I5CaViR9Jj4KXQ5M/OwHB0NT68sZnHlRtSeM/3rl9YDd
	 Gok1xwFm4Q93eRZcOYjEDpA0Rg5Pw0/WXLlSG/vnjXnZC0SLjxVUcCZqJXzWnE2c8vrFy
	 mmAwwefJGa2lx410LRyGOgYCbQbLyVKTI7O2ATT5sb3+CsQ+VUCGuCUCNk8SWnQF767Lp
	 G3oVt/AXczdcf/4bLVQviMqsQwuh5ufAcFrVF6IxFofA8umIc7ke35lGiZs5B0vpdvjnQ
	 cBP0AoMJWWOUsJv4lhUDLfI8mxw6wADqDVfNKJ4b3ffT/Hh/Mc+XSAQ5Y4w6CLo719A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630940;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kIBP5wN2RZSlSDetDa+k5CMUH2K9NolPzCYwPplx5aE=;
	b=JAu1Wd8MZBJr8NwsAkggtulK71P0TGAQ2EyGOtMFrMuyD8oL0SbSfqiE0/telm2If6yB
	 v6LouJJ/iwO8CWwSP+LwmNshxkUEKHB7xmoH02F+XJo0Fn/K0tZAIOvZ+x4mzMLqcZ5wf
	 PGARZliw5HxJhwOwSsPrY5ayN+l0bWHZpn/qCQTojRGgbpUP4eA5akob1UUwP3cMljqCC
	 IIsPHpgVoAALFHriPuLjsZR5AnlHUwN3Svkhg6BOQt8KbAsgUcSOFPbPZSwpw2z6kLA0T
	 N7iBDoHFecv5cupKksQCerxR5x+weCa40kc8VIEV5EvElAU5GiBiMLyG3qV+KvG6uZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWQGSc+x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6A0606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 21:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWQGSc+x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C74531F000D9;
	Fri, 18 Dec 2026 21:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797630939;
	bh=kIBP5wN2RZSlSDetDa+k5CMUH2K9NolPzCYwPplx5aE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YWQGSc+x6tI97pSez2sro9Myt2kog9O09xQ4NSVnLaUlYkkzGcN4yhrkcbCBML4ar
	 JZf6yk8AVs4QLyXj6tyDBpHXd+NhwDk49Y+byyIIkyYL0D6fDrn3ex0pDxL9XlfIvd
	 3IXkaN5x4MY7CjYPVB8ew+Zw01LRz9TXdOT0vrWdCiUXf7IDCD0oFv61djJJwkZTPd
	 jucYl61CGp+IkhBsYusiTrmaWxPaJbSfZVa3+bsBNB4UjsxXyW2ogQrpa5m+w4/9mG
	 XqG/VB1896end1L9u9MWtwD+Z8XuXML7NuVQwYnEUlF8BeQ466ArwXYo1ka2AesAT7
	 JWpj3Aq8E+LGg==
Message-ID: <sashiko-outbox-278721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Enable mic mute LED on Acer Aspire
 A715-51G
Reply-To: sashiko-reviews@lists.linux.dev
To: Tech-Fear <ajeet.personal.mail@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261218214747.9783-1-ajeet.personal.mail@gmail.com>
References: <20261218214747.9783-1-ajeet.personal.mail@gmail.com>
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
Date: Fri, 18 Dec 2026 21:55:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: hda/realtek: 1025:1608 quirk shadows Acer ALC256
  headset mic fallback
--

commit 9daac254a59c655dacf3b4c6f6435e56a6f0cf15
Author: Tech-Fear <ajeet.personal.mail@gmail.com>

ALSA: hda/realtek: Enable mic mute LED on Acer Aspire A715-51G

This commit adds a PCI quirk in alc269_fixup_tbl for the Acer Aspire
A715-51G (1025:1608) using ALC256_FIXUP_ACER_SFG16_MICMUTE_LED to enable
the GPIO2 microphone mute LED.

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index 4c0da98cfe426..96e0c7a5dcad1 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -7827,6 +7827,7 @@ static const struct hda_quirk alc269_fixup_tbl[] =
=3D {
>  	SND_PCI_QUIRK(0x1025, 0x159c, "Acer Nitro 5 AN515-58", ALC287_FIXUP_ACE=
R_MICMUTE_LED),
>  	SND_PCI_QUIRK(0x1025, 0x1597, "Acer Nitro 5 AN517-55", ALC2XX_FIXUP_HEA=
DSET_MIC),
>  	SND_PCI_QUIRK(0x1025, 0x159e, "Acer Nitro 5 AN515-46", ALC2XX_FIXUP_HEA=
DSET_MIC),
> +	SND_PCI_QUIRK(0x1025, 0x1608, "Acer Aspire A715-51G", ALC256_FIXUP_ACER=
_SFG16_MICMUTE_LED),

[Severity: Medium]
Can this quirk shadow the Acer ALC256 headset mic fallback and break the
combo-jack microphone on 1025:1608?

In alc269_probe(), alc269_fixup_tbl is checked first, and
snd_hda_pick_pin_fixup() skips alc269_fallback_pin_fixup_tbl once
codec->fixup_id is set.  Previously, Acer ALC256 systems with BIOS pin
NID 0x19 unconnected got ALC2XX_FIXUP_HEADSET_MIC from that fallback.

ALC256_FIXUP_ACER_SFG16_MICMUTE_LED does not chain
ALC2XX_FIXUP_HEADSET_MIC, so this drops the headset mic fixup if this
laptop or a sibling sharing 1025:1608 leaves NID 0x19 unconnected.

Commit b23012149ca8 ("ALSA: hda/realtek: keep headset mic on Acer SSID
0x1640") fixed the same regression on 1025:1640.  Unless NID 0x19 is
properly configured by BIOS on all 1025:1608 variants, should this use
ALC256_FIXUP_ACER_HEADSET_MICMUTE_LED instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218214747.9783=
-1-ajeet.personal.mail@gmail.com?part=3D1
