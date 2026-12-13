Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153817;
	b=zHLW+NdRkGdyJDHZbYNw6KJpNrSW66PBma3LO7MTkL3gV7z2YlGOTQCbyMe6Jjg3tUJR
	 qJv8szAblXLgJns6xyY8g1HxBbj3gqyGv7Fxn3puCilwn/ZFagZrUMxIPFvIX2/LUK4L/
	 MpiQWQiGD5wt+Y7njDUmqiXuQDW4t4RBzLs4MOoICpvdM/nd6vdAoxcgTUX5S3y5aNdLq
	 3PoUyMz4Zi1GVi2g4kBMF6+d2hFoiUW1p6kwIxfMf+OC5yH07SGNPMJM72B7UQz6ApiDj
	 Hs/mgFP3NupU8QIfLmlC9ndM0tMrKCbaOPaNhHgVU9phf57e9otgJrTCEm9+Gw5dkwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153817;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hYQJzDfRu38dIYcRrSY7rwDIxb4s6Ei47kmoTIkDBNE=;
	b=sxdEJGGbRb8KuJIs5+aK/hmnuGjTFQHWD0n9u50bgdYVraE7UYwnZCVfZeFCW9VMe4VW
	 ZX8wVw9Goi28THUl/KVuxzHWjRfqBoa8MXz2GYveGJv3+RL7mIh4OubTm7X/WyFMLLj2m
	 +vWEZTz8unY6yVNYPHqJNukSCspb8zfs1jT75xIbk248xXDm+G3PIve2z1nvXthgQTmvb
	 TJGgrzLyy7rVJ4Tn3At8ODcuI515dOPds3XyvKTFZ/J6FBueHyxVL9E0kBBvWkNHCf/6k
	 0ewuHNyGx4wO6ufYXO4S+yZybAv4ehJIAU2DfYnc346n7jy1Heop4VuHTJcQBFwXCdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9XHrDzV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F15606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 09:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9XHrDzV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57EA51F01562;
	Sun, 13 Dec 2026 09:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153817;
	bh=hYQJzDfRu38dIYcRrSY7rwDIxb4s6Ei47kmoTIkDBNE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L9XHrDzV/H0PcY8RcKbirA4A+De7FlxGVlIHZTCNrzCfzCeAY4gg03oNWGRe6LEuY
	 b77qDt7z193cdP/H89IwPpBsIw3XVrD3EFGfko3TQIxREHoPw2GvWp9MlEL4xl4KAI
	 fwRclg1ql7hx8moDXfO9qPvZLAabgEdW3u2AkzL9ykO9g6vz4rPov9cblLC7gTrWQf
	 JCisbuysxP/rIKnd2+dJElKibswJPTdZDuHhLtMAdsqNaNoVxiI83xYWSZCaRSi/BA
	 hSoD5NwBtGt6+rx+I56AULg6+NRWWrLvbrGkRJ6GNyueBQOrreEI8Vi/Q+Wj5xl2zG
	 XbJGuHIEjy/FQ==
Message-ID: <sashiko-outbox-266549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Add capture selector quirk for ASUS
 Xonar U7 MKII
Reply-To: sashiko-reviews@lists.linux.dev
To: Wedge009 <wedge009@wedge009.net>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213-xonar-u7mkii-v1-1-9a59c2654bd8@wedge009.net>
References: <20261213-xonar-u7mkii-v1-1-9a59c2654bd8@wedge009.net>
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
Date: Sun, 13 Dec 2026 09:23:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: usb-audio: unguarded UAC2 quirk aborts probe in
  snd_xonar_u7mkii_init()
- [Medium] ALSA: usb-audio: snd_xonar_u7mkii_init() resume races with
  selector controls
--

commit d463c50bcdc5d0cf8c6e1ca0940537cd78f19127
Author: Wedge009 <wedge009@wedge009.net>

ALSA: usb-audio: Add capture selector quirk for ASUS Xonar U7 MKII

This commit adds a mixer quirk for the ASUS Xonar U7 MKII that toggles
UAC2 Selector Unit 20 to the other input and back during mixer creation
and resume so microphone capture works after power-up.

> diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
> index 6ab868182ff5d..70f9ef42597e0 100644
> --- a/sound/usb/mixer_quirks.c
> +++ b/sound/usb/mixer_quirks.c
> @@ -5205,6 +5205,55 @@ static int snd_gsx1000_controls_create(struct usb_=
mixer_interface *mixer)

[ ... ]

> +static int snd_xonar_u7mkii_init(struct usb_mixer_interface *mixer)
> +{
> +	struct snd_usb_audio *chip =3D mixer->chip;
> +	u8 cur =3D 1;	/* 1 =3D Mic, 2 =3D Line */
> +	int err;
> +
> +	err =3D snd_usb_ctl_msg(chip->dev, usb_rcvctrlpipe(chip->dev, 0),
> +			      UAC2_CS_CUR,
> +			      USB_RECIP_INTERFACE | USB_TYPE_CLASS | USB_DIR_IN,
> +			      UAC2_SU_SELECTOR << 8,
> +			      snd_usb_ctrl_intf(mixer->hostif) |
> +			      (XONAR_U7MKII_SELECTOR_ID << 8),
> +			      &cur, sizeof(cur));
> +	if (err < 0 || (cur !=3D 1 && cur !=3D 2))
> +		cur =3D 1;
> +
> +	err =3D snd_xonar_u7mkii_set_selector(mixer, cur =3D=3D 1 ? 2 : 1);
> +	if (err < 0)
> +		return err;
> +	return snd_xonar_u7mkii_set_selector(mixer, cur);
> +}

[Severity: Medium]
Can snd_xonar_u7mkii_init() abort probing the entire audio device when
the device is not in UAC2 mode, lacks Selector Unit 20, or stalls a
control transfer?

It sends hardcoded UAC2 requests to unit 20 without checking
mixer->protocol =3D=3D UAC_VERSION_2 or whether unit 20 exists, continues to
SET_CUR even when GET_CUR fails, and propagates negative SET_CUR errors
to snd_usb_mixer_apply_create_quirk().

In snd_usb_create_mixer(), a negative return frees the mixer and fails
usb_audio_probe(), breaking playback as well as capture.  Guarding on
mixer->protocol =3D=3D UAC_VERSION_2, returning 0 if GET_CUR fails, and
warning instead of failing on SET_CUR errors would keep the card usable.

[ ... ]

> @@ -5424,6 +5476,9 @@ void snd_usb_mixer_resume_quirk(struct usb_mixer_in=
terface *mixer)
>  	case USB_ID(0x0bda, 0x4014): /* Dell WD15 dock */
>  		dell_dock_mixer_init(mixer);
>  		break;
> +	case USB_ID(0x0b05, 0x183c): /* ASUS Xonar U7 MKII */
> +		snd_xonar_u7mkii_init(mixer);
> +		break;
>  	case USB_ID(0x040b, 0x0897): /* Weltrend XiiSound (Redragon H878) */
>  		snd_xiisound_init_fu_pins(mixer);
>  		break;

[Severity: Medium]
Can snd_xonar_u7mkii_init() race with concurrent selector kcontrol
updates during USB runtime resume?

During runtime autosuspend, usb_audio_suspend() leaves card->power_state
in SNDRV_CTL_POWER_D0, so control ioctls do not block.  usb_audio_resume()
increments chip->active before snd_usb_mixer_resume(), so
snd_usb_autoresume() returns early without waiting for resume to finish:

CPU0                                CPU1
usb_audio_resume()
  atomic_inc(&chip->active)
  snd_usb_mixer_resume()
    snd_xonar_u7mkii_init()
      GET_CUR -> cur =3D 1 (Mic)
                                    mixer_ctl_selector_put(Line =3D 2)
                                      lock(&mixer->lock)
                                      snd_usb_autoresume() -> 0
                                      SET_CUR(2)
                                      unlock(&mixer->lock)
      SET_CUR(2)
      SET_CUR(1)  <-- reverts Line back to Mic

The user's switch to Line is silently overwritten back to Mic with no
ALSA control event notification, or skipped if mixer_ctl_selector_put()
reads the transient value 2 between the two SET_CUR calls.

Note that acquiring mixer->lock directly inside snd_xonar_u7mkii_init()
would self-deadlock when a mixer kcontrol triggers runtime autoresume
while already holding mixer->lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-xonar-u7mk=
ii-v1-1-9a59c2654bd8@wedge009.net?part=3D1
