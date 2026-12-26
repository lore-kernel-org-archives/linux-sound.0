Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322972;
	b=qd8Zg9D9pYcA/Pj3z6cw/b/iFt83n3IzPol/ZnA8U/6+jaZkp+el6AREIUEbTP7fQM54
	 BDur7iMVwnO/OAuhLGLdbeAnFXT2o1Jlz2pZYHJotjHijksJuMxaOA+Au9JRyk+YtWQnK
	 tLz8U8EQ2CJPVDcMyZnycCRsubX/E0sb0RgERhmBEFJ+cRGSOg+/7bSWxn7wOo5QTCX9v
	 2q4W6pqUK2Ckr7A5qrOHouO8VxNLCdhfyeZpkpJJU/smtGPIGW4x00nZ+uBYVxMdDnaa8
	 SH0SlsqlrRk8lla3cBjmEPfw81YZq4L3kHdH/B8y6fcvUu8lBca9x1l1//5X6ZeAavg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322972;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/fRrU2j2BAFQhO+X2XNmzbhX7n4EiOu8QbrdbMNET+4=;
	b=voatR6sr2wFG7JPXhK09IBISDLvEMiJt6klEhXTSu1BOLxtvATrneNdK6Cu+IJCmoClz
	 WAmvRE/qGwu7rQhMrwjqMVlP3XGYrTQOyGZQ/vB9k7emTq+C45UJCTV1q0TjjPChNU5X1
	 uEs6sWZbJsPD/ziu7uhEhzZjzkvIv80JTonqt5fDl2FeG4YfXNXVex94aI9PGt8McLhLG
	 0+RBbQZEKmyjP0Owc7hnRZJhFlWLspvoiSvmpEia2M2pF8AphDWXJKUHJnK0f00hbl9XT
	 nMNFFI43XMZG0umLBIgBg2bKr1igoV4+vS5YPCSHJajOvhPxjdz27iUIwbVoBBTj7iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDbcHNYy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5D7606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 22:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDbcHNYy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5FAA1F000DA;
	Sat, 26 Dec 2026 22:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798322972;
	bh=/fRrU2j2BAFQhO+X2XNmzbhX7n4EiOu8QbrdbMNET+4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BDbcHNYyVEIB5ZA1lkvlN6mrOqxaRyq2mFuDMkDudS5Ib+E7n87jPlMgDCbSrre4N
	 xaGhwMsOmSl5XBKL4qCzlQGys9gpp2ksSpdPVNfQFpTHdUDMRn6WWQUXtx1Ikjkyre
	 UITNnUvlyiGlp2tPRei96++J5C+e5fdwnduH3Wwb1u69MZ82JsHtNADHyA1CiSKL5U
	 rLp/PF4x9gIwtoMaBGA5CGVaJ6oN0uasPvccNTvlWZMFGNsK+V7jyRFsgh5HfT87M8
	 9Mzvbaw/REGc7NRNbMKU7QUn3XQ22k6gTJKQqk4dS8Bwh+zgtsdzFJTmsDr/RTDQgg
	 N0UG0k87olrRA==
Message-ID: <sashiko-outbox-289269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: skip C922 capture mute control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harry Austen" <hpausten@protonmail.com>
Cc: =?utf-8?b?bGludXgtc291bmRAdmdlci5rZXJuZWwub3Jn?= <linux-sound@vger.kernel.org>
In-Reply-To: <20261226220309.6858-1-hpausten@protonmail.com>
References: <20261226220309.6858-1-hpausten@protonmail.com>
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
Date: Sat, 26 Dec 2026 22:09:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: usb-audio: C922 quirk hides FU 5 mute without unmuting
  hardware
--

commit 46af7b1090fe424ac0e8376e27fb49dc521aae9b
Author: Harry Austen <hpausten@protonmail.com>

ALSA: usb-audio: skip C922 capture mute control

This commit adds a usbmix_name_map entry for the Logitech C922 (046d:085c)
to skip creating the ALSA mute kcontrol for Feature Unit 5.

> diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
> index a34ed97d0f15d..67c3d6af56005 100644
> --- a/sound/usb/mixer_maps.c
> +++ b/sound/usb/mixer_maps.c
> @@ -573,6 +573,18 @@ static const struct usbmix_name_map sony_ps_eye_map[=
] =3D {
>  	{}
>  };
> =20
> +/*
> + * The C922 returns all-zero samples after the mute control of Feature
> + * Unit 5 is toggled while capture is active (e.g. muted before opening
> + * the stream and unmuted mid-stream), even after unmuting, until the
> + * camera is power-cycled. Skip the mute control so mute is handled in
> + * software; hardware capture volume remains usable.
> + */
> +static const struct usbmix_name_map logitech_c922_map[] =3D {
> +	{ 5, NULL, UAC_FU_MUTE },
> +	{}
> +};

[Severity: Medium]
Can skipping the Feature Unit 5 UAC_FU_MUTE control leave capture
permanently silenced if the hardware mute is already set?

Feature Unit 5 actively gates capture audio to zero on the C922.  If it
is already muted in hardware when snd-usb-audio probes (for example
after a warm reboot with USB standby power), hiding the kcontrol leaves
userspace unable to unmute it until the camera is power-cycled.

Since toggling mute while capture is idle works cleanly on this device,
unmuting Feature Unit 5 in snd_usb_mixer_apply_create_quirk() and
snd_usb_mixer_resume_quirk() (similar to snd_xiisound_init_fu_pins())
would ensure the hidden hardware mute is cleared.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226220309.6858=
-1-hpausten@protonmail.com?part=3D1
