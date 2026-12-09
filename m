Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776934;
	b=jbDjeTWwz6YJ7gr4QHOmAaKPzosUHISDJLdrxgXTHNIaBhmzbcok7wWP5HZjfRoEA7+x
	 LoXNWuHBFHcnNFj15jKeXgjR8BHpjLmBXRGA8TpmLXpz9/GxV0JnwW1N4R0cAWxKEdWg2
	 qtuxWPMB3M+wX1yKoMDZXxQT7nmjFQ0nMgJXWASx3RA9zhc5Hr1UL2IxXCIg4ya3at5Rt
	 AvULk579kzt7s1kuOxcdSm3RhmNarnkub0LDe5VGGrgmJRRu4rgMmdFFF6wftpfMH0EOO
	 pQRmnOvAnMoJreNQPxzLo7pXyXRF4c4buJPibPfAhwXQb6LfoR6CLA2NwfYcS9FT1bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0nx8q5U9XbqYUEMG86oa444GCHg/MHnc2y82hnMfgiA=;
	b=Lvd9Y08ib1cfTHgy1E7LA97siQ05LCtXjPo6j7iNozqrKonDudINK+mzlQ+r1IA+7dzB
	 a4V/QSEnetn53HTXEN5uv3NdrAjxczQYbpfvrg1s3rkQaE5G0mePKW4absq2K5IZc/7RI
	 fISovu1Ok/EVQMKF9NqDs9R8tWT2se/OO9hxhHFnI2YMIuAKK4SZfNWRvVLdysUaXfAaF
	 nAyE3lh/mC0MLKRmWpV65hLGiroF7Hr9Y5Cfgfj1NxgV76dXOKn77pGAHPLSyHG/KTy6J
	 ZCfEDbKvjobCX10hiiZATOfn2da24Ycl2iMjGpnRr4DD9v4YNCnMuVrGFBvt/z7YjjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXLs4uVc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECB0606A336
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 00:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXLs4uVc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2689B1F00A12;
	Wed,  9 Dec 2026 00:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796776934;
	bh=0nx8q5U9XbqYUEMG86oa444GCHg/MHnc2y82hnMfgiA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TXLs4uVcuflscywsC2kg5k2jjk9iOYbiqwmw+xUjWqfyJpoWitu3uP1kgtwldMeKQ
	 wbLmy6pyIE6mPQBGqQezBS5guxX9CSqBZBiBxO0URtyYfNRBdNE0fddm9XgLDYwkjc
	 qg3UQrS3fzMJsZgBwX7M3Gtjr17LSyIj7Z+ApjICH4nNSzG4fhcTZeP7F5SpVuDmzw
	 iNm1o539j5sZ4o750WmnhBncFpAaqs71loZOYSdoC+E/fENmu255cLGm6Ny9suvAFo
	 MqOxoLxdpOm9pwy0+f4Yiji8LAru0ttZ4gWHxN7Jc2NV+u8P3oPdQHp9IA52FuHaZ1
	 2rEkx76YC9S8w==
Message-ID: <sashiko-outbox-257725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Add quirks for new HP HDA audio
 platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpYS1MaW4gS2FvIChBY2VMYW4p?= <acelan@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209002456.282347-1-acelan@gmail.com>
References: <20261209002456.282347-1-acelan@gmail.com>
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
Date: Wed, 09 Dec 2026 00:42:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: hda/realtek: 0x103c:0x9068 uses non-inverted mute LED
  quirk
- [Low] ALSA: hda/realtek: commit message contradicts 18 LED-only HP
  quirks
- [Low] ALSA: hda/realtek: 0x103c:0x9068 TAS2783A/TAS2781 I2C driver
  mismatch
--

commit 92d628cef0ca97d28c5a3106a7f4e6b03e398377
Author: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

ALSA: hda/realtek: Add quirks for new HP HDA audio platforms

This commit adds 19 PCI SSID entries to alc269_fixup_tbl[] for new HP
platforms using Realtek HD-Audio codecs.

> - 16 inch workstation (0x9068, ALC3315 with 2x TI TAS2783A I2C
>   amps) -> ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED, following
>   HP ZBook 8 G2a

[Severity: Low]
Does the 0x103c:0x9068 platform actually use TAS2781 (ACPI HID TXNW2781)
rather than TAS2783A?

ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED calls tas2781_fixup_txnw_i2c(), which
only binds i2c-TXNW2781:00-tas2781-hda.0.  tas2781_hda_i2c_probe() has no
TAS2783A support; in-tree TAS2783A support only exists in the SoundWire
driver sound/soc/codecs/tas2783-sdw.c.

If this machine exposes an ACPI HID other than TXNW2781, the companion amps
will fail to bind and leave the speakers silent.  Otherwise, the commit
message should be updated to match the hardware.

> Without these entries the codec gets no fixup, leaving speaker and
> headphone output silent and the mute/mic-mute LEDs unconfigured on
> these models. The quirks have been verified on hardware.

[Severity: Low]
Is this description accurate for the 18 ALC3247 entries?

ALC236_FIXUP_HP_GPIO_LED and ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF only
configure mute and mic-mute LEDs with no chained audio fixup, so they do not
affect speaker or headphone output.  Unmatched 0x103c codecs also fall back
to ALC269_FIXUP_HP_MUTE_LED in alc269_fixup_vendor_tbl[].

If speaker and headphone playback are actually silent on those models, these
LED-only quirks will not fix it; otherwise the commit message should reflect
that they only configure the LEDs.

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index d4646f0253688..6789e87963065 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c

[ ... ]

> @@ -8176,6 +8178,23 @@ static const struct hda_quirk alc269_fixup_tbl[] =
=3D {
>  	SND_PCI_QUIRK(0x103c, 0x8f7e, "HP Messi", ALC245_FIXUP_HP_TAS2781_I2C_M=
UTE_LED),
>  	SND_PCI_QUIRK(0x103c, 0x8f94, "HP ZBook 8 G2a 14", ALC245_FIXUP_HP_TAS2=
781_I2C_MUTE_LED_INVERTED),
>  	SND_PCI_QUIRK(0x103c, 0x8f95, "HP ZBook 8 G2a 16", ALC245_FIXUP_HP_TAS2=
781_I2C_MUTE_LED_INVERTED),

[ ... ]

> +	SND_PCI_QUIRK(0x103c, 0x9068, "HP ZBook Fury 16 G3i", ALC245_FIXUP_HP_T=
AS2781_I2C_MUTE_LED),

[Severity: Medium]
Should 0x103c:0x9068 use ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED_INVERTED
instead?

The commit message says this entry follows HP ZBook 8 G2a, but all six HP
ZBook 8 G2a entries (0x8f40, 0x8f41, 0x8f42, 0x8f62, 0x8f94, 0x8f95) use
ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED_INVERTED after commit 022e9f8f0942
("ALSA: hda/realtek: Use inverted mute LED quirk for HP ZBook 8 G2a").

ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED installs
alc245_hp_spk_mute_led_update() after commit d3be95efc6a1 ("ALSA:
hda/realtek - Fixed Speaker Mute LED for HP EliteBoard G1a platform"), which
drives COEF 0x0b on when unmuted and off when muted.

If 0x9068 shares HP ZBook 8 G2a's LED polarity, the speaker mute LED will
work backwards; if it genuinely needs non-inverted polarity on mainline, the
commit message should not say it follows HP ZBook 8 G2a.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209002456.2823=
47-1-acelan@gmail.com?part=3D1
