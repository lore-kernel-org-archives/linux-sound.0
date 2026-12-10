Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879016;
	b=ouVam6mu+WBWiguT4KetNXsyHj0oBjFtHDbAZcwLTsljtStlqQ0EtVYojBzVCLWScgIY
	 +YgIXfXqsPzZ0ZbFs8Tzs7WlYBPYwEzJ4CvLEWTvl/Bnmy+skCIo0AAy7BT6wN+h4oSD8
	 WbVIkN8duO2Ct8p3nlx5tLEiOWCBdyDlugUKXV9v+MR92Js5Y+SYeO9sNR6jdkOUjjQVi
	 y4El54cZqMZ6jdksJPshes6VRvMpXz5Is9+HU3V3yMQEMPhS6u+06u1uP9GmIZSwizI5r
	 25IIXA7cv+kfR/iMB2ACoNudT1bK8Q44AxTUHxeVKxMI8C4W0Jhg6sLEYTnER876UFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879016;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v2m0DeSKLGNsS9SFQE91T/ZXW0WEGTcFZn+pQwAs+q4=;
	b=PCVnOYBvNKbTxNzcu9IpLvxi9NEiQgU4KqbMsRB35aCk28DtlJJrwrP3+jmvzvQ0RwmF
	 zUr/e84+s39NsS1U1yUwbauqnntYw4VqdL2lnmkx6kcT1+YDGjg1PT3r/Mrpd17CeqMQZ
	 aZW1dDb5M5a6UogmzTCfrAglljJl88WPXuQ1tFZY/acPV6zjg7oJ1kQskEkbufCn+wry6
	 PLJVej3uDTiikyoknyvhmzY2b515nOeY54VfgYP4g0AI7IJfbgLfq+06zUsJOPYRJsTNe
	 cnb+Lj8aG1WPL99xWQv0XHk9JQIQx2vwGM4omC3iYIdbz/Qt9mBlw5pODcHyki6Llsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEglXvr3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB28606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEglXvr3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2561F0092B;
	Thu, 10 Dec 2026 05:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796879016;
	bh=v2m0DeSKLGNsS9SFQE91T/ZXW0WEGTcFZn+pQwAs+q4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LEglXvr3SXPORtMA6++05Lanj5v+UL+WEgdX3oHFM57mKmj4c1yd5XnyVQLS7aOZa
	 86241ejfZU9Vtnu8zEIYO++2+LAuxSFdPAMkQpHZbvhJG0EFwN0CRYCMPLh3llLO0C
	 Uo5+ANg1tuLFOz2TJeOahd8GwjEPcKJla01WwbpJyvxUBe75zQWsjboVh81Q0kOF3b
	 y8unw0vJzdmn5On6HrHaMtf7Ppkb7jVCKze4lwA5Usi+uTRXoRba9TFTyz5ilTBd0Q
	 R7QZ6CEAYxEbq9mT4Z2rq4BZG149VD0iTO0Snjof/ZypCXmeTZVJ+A6rDIvP4DZ5Pj
	 BgDNqN34Yb5bg==
Message-ID: <sashiko-outbox-260217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 2/4] ALSA: usb-audio: move fixed mixer range
 quirks into a table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cryolitia PukNgae" <cryolitia.pukngae@linux.dev>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210-sound-rfc-v2-2-945612822bbf@linux.dev>
References: <20261210-sound-rfc-v2-0-945612822bbf@linux.dev>
 <20261210-sound-rfc-v2-2-945612822bbf@linux.dev>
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
Date: Thu, 10 Dec 2026 05:03:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: usb-audio: mixer_range_quirks hardcodes -90 for
  0x0495:0x3042
--

commit ecd557ea5f02bc70808bf947784818c8180dee12
Author: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

ALSA: usb-audio: move fixed mixer range quirks into a table

This commit moves fixed USB mixer range quirks from volume_control_quirks()
into a static table matched with glob_match(), leaving value-dependent
quirks in volume_control_quirks().

> diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
> index cbc91746c6199..05998d20a2be4 100644
> --- a/sound/usb/mixer.c
> +++ b/sound/usb/mixer.c
> @@ -53,6 +54,128 @@

[ ... ]

> +static const struct usb_mixer_range_map mixer_range_quirks[] =3D {

[ ... ]

> +	/* ESS Technology Asus USB DAC */
> +	{ USB_ID(0x0495, 0x3042),
> +	  { .name =3D "*Playback Volume*", .flags =3D USB_MIXER_RANGE_ALL,
> +	    .min =3D -90, .max =3D 0, .res =3D 1 } },
> +	{ USB_ID(0x0495, 0x3042),
> +	  { .name =3D "*Capture Volume*", .flags =3D USB_MIXER_RANGE_ALL,
> +	    .min =3D -90, .max =3D 0, .res =3D 1 } },

[Severity: Medium]
Does hardcoding .min =3D -90 for USB_ID(0x0495, 0x3042) change behavior
compared to the previous cval->min >>=3D 8 shift in volume_control_quirks()?

Any matching Playback or Capture Volume control reporting a minimum outside
[-23040, -22785] now gets a different minimum.  For example, a control
reporting 0 was previously skipped by __build_feature_ctl(), whereas it now
exposes a -90..0 range and can send out-of-range writes to the device.

The commit message also states that quirks depending on the reported value
were left in volume_control_quirks().  Should this entry remain in
volume_control_quirks() unless a fixed -90 minimum is verified and
documented?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-sound-rfc-=
v2-0-945612822bbf@linux.dev?part=3D2
