Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132030;
	b=xgXHr6t7Kx9pHOBVV8YisD3az9XpEhNTz2fwiae+TPTIVhqna5NdpSm+Z0Lw4gWeC19V
	 jAN4i053zI22Y0x4uGUOgX7o71VuhewYiaza9eujtP9fc6Aga3FDP+VVIVHuo9BJAC8Qs
	 aYi242tNHkTtsv6ZSZDA9qOMucY4bLkIe4+pZMnuH3zKHzP/ZTf+w5mampcM79GARhfyy
	 +3HUvnr9UtZal6LvI1TMkxnUT/SSRX0/hgLvf5gM/szdGb9A055fxI7uLGzqqv6Yvwphm
	 Dz9NPwWuK6W5grpdQ8LVS8tsjI9LE96TaBiuLcxg89UEsvJhzIurq6n+3xNgGDO6xRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4JL7gzR4u1rGujOKUsnN9Lxw4fhBS1kw2QQAmH5LiGw=;
	b=cWPTLfONEDk5UHXh5IFPiIwZ2SP4s5wJb3SzIjyZ1zrvk279tIH2AzC2uWgTpCqQT0/s
	 5A6krVe8Lwr67m0Lsc5X7PGeVGtnRN2u5JgGSyDSpHFITLl5IGZW4fR1bevtANmr64iKj
	 gRT8lJnJc5wpEGqedZ3WdzpZuNkcrMFLltqWtz2P5d3WPzGA4/hK/6KuQKqnkQryoZKm3
	 sZqbktt1mTWPorlM2cy7SlpmsWhKVmysgP/GVC6qOeqCjpTRZTMVyu1SDE1hKnK09j0bB
	 ByfnUerd4w0poibHMvwngmhtjjlg7XpQ9GdPxPoBpdbFZrs6zOmELs0qKkw3jQUPpSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5wnazQu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95730606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 17:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5wnazQu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0077E1F000DA;
	Thu, 24 Dec 2026 17:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132030;
	bh=4JL7gzR4u1rGujOKUsnN9Lxw4fhBS1kw2QQAmH5LiGw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O5wnazQuj/Sip2Lxypqk6egfrAXSosT3Ys0pl5X+DXdpEt3XiulkQjcvKCTZt0TJI
	 9uOoceo/0LfU1hLU+XRqvXavHGi599G4p4kS1tTQCVM2QOMtJa4hB31d76vmuX04x+
	 IdAbtv5jPEAJI65736s/QTuwmq5nTkvCxeoZkQ7YcWfSThv+MS6U6xIBrdwzJK39cx
	 Ed7aubevOpwp1Jc7IK7DFDozwfF4tvUvlAjzI4jAK3uy+AbjY4J8T9q9ZbZp4uMU9f
	 Ye1pOfO+yj3bYK92BTppWBG9gBaYJT++e3QaEuVgQJ+in7ncK2aSjjk3Z9RpRYJBQs
	 I+y9xIzB27Tkg==
Message-ID: <sashiko-outbox-287549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Add mute LED quirk for HP Laptop
 15-da0xxx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Javid Guluzada" <cavid.quluzada.corp@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261224165832.74126-1-cavid.quluzada.corp@gmail.com>
References: <20261224165832.74126-1-cavid.quluzada.corp@gmail.com>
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
Date: Thu, 24 Dec 2026 17:07:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: hda/realtek: HP 15-da0xxx quirk drives unverified
  micmute LED on 0x18
--

commit ff13a26207e498ef5cef10d9f03eefc17a174349
Author: Javid Guluzada <cavid.quluzada.corp@gmail.com>

ALSA: hda/realtek: Add mute LED quirk for HP Laptop 15-da0xxx

This commit adds a PCI quirk entry for the HP Laptop 15-da0xxx (103c:84a7)
using ALC269_FIXUP_HP_LINE1_MIC1_LED so the speaker mute LED on pin 0x1a
is driven by the driver.

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index 4c0da98cfe426..12e574436dfe6 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -8026,6 +8026,7 @@ static const struct hda_quirk alc269_fixup_tbl[] =
=3D {
>  	HDA_CODEC_QUIRK(0x103c, 0x8486, "HP Pavilion x360", ALC295_FIXUP_HP_PAV=
ILION_X360),
>  	SND_PCI_QUIRK(0x103c, 0x8497, "HP Envy x360", ALC269_FIXUP_HP_MUTE_LED_=
MIC3),
>  	SND_PCI_QUIRK(0x103c, 0x84a6, "HP 250 G7 Notebook PC", ALC269_FIXUP_HP_=
LINE1_MIC1_LED),
> +	SND_PCI_QUIRK(0x103c, 0x84a7, "HP Laptop 15-da0xxx", ALC269_FIXUP_HP_LI=
NE1_MIC1_LED),
>  	SND_PCI_QUIRK(0x103c, 0x84ae, "HP 15-db0403ng", ALC236_FIXUP_HP_MUTE_LE=
D_COEFBIT2),
>  	SND_PCI_QUIRK(0x103c, 0x84da, "HP OMEN dc0019-ur", ALC295_FIXUP_HP_OMEN=
),
>  	SND_PCI_QUIRK(0x103c, 0x84e7, "HP Pavilion 15", ALC269_FIXUP_HP_MUTE_LE=
D_MIC3),

[Severity: Medium]
Does the HP Laptop 15-da0xxx actually have a mic-mute LED wired to pin 0x18?

ALC269_FIXUP_HP_LINE1_MIC1_LED does not only configure the speaker mute LED
on pin 0x1a; alc269_fixup_hp_line1_mic1_led() also sets
spec->cap_mute_led_nid =3D 0x18 and registers /sys/class/leds/hda::micmute =
via
snd_hda_gen_add_micmute_led_cdev().

On capture mute toggles and D3 transitions, vref_micmute_led_set() and
led_power_filter() write VREF pin-control verbs to NID 0x18.  If pin 0x18 is
an analog mic pin rather than an LED, dropping VREF to Hi-Z can break it; if
unused, this still exposes a bogus hda::micmute device.

Unless a mic-mute LED on pin 0x18 is verified on this machine, a
speaker-mute-only fixup calling alc269_fixup_hp_mute_led_micx() for pin 0x1a
alone would avoid the unintended side effects on NID 0x18.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224165832.7412=
6-1-cavid.quluzada.corp@gmail.com?part=3D1
