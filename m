Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166619;
	b=g/v/hMkN38G84nuEckIZ0PTnACMTOgK1R9nhnnzZDm1QM/+BhuvBAJYiaadeH5XkbBy8
	 dgChfz2l9MZXI88HbDNvYVEIIQiBzx0rW7L6oDeKWQDjM6GL/BLqEKyAveOCLPfLJcVtd
	 ukyl3+Ok6L361Bmz4QQNWq2K7KsXHa/uzgTStZfgB5pBM0od6kCJEsTsimMU/Eob2IlMS
	 UurUZGZDc4rDXarW516B5vmrK4ht/q59Ht6nYiHZhtUiutRAnO5PgwC4XnrEWBHPRsjWw
	 WnGrSKpGAYPiY5hkDeNDasGxZI2kwsyXngpILSqn5mO1SPHMzaArJ9uv9rXkjMZarzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166619;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zuK193OCkdm3KUJq3xBkLUO3Fi0owxKj3GnthNVfOh4=;
	b=e62V7LkG5vq6En9c6mbt/efZIw/0zk58WRIJfKGdE749ZBdwad0nYsaldc06EAPSMUHe
	 6Ph3nMunBvmBjchEq03fKP1e85Qb1WiMl7M0H2wfO6klS20Jjc08kgX7yHoB5s2OzUObf
	 xwXqquao9jOQS3P2QTnU6bjZo+M94g8zRKUyWhMQhhbvvFLf9cJqeEtkvq4XBDsMTt+t0
	 9CNhZWi8cXCXoj7Skyq4tuhdGvYrAfjHxLGHVjX3DBF+NaONpTThdF6QFoiN0CE/TJp/k
	 5ja7/yp81v+ybQzzQLPCDVRyhA38O1JhYEAJezL3WLRqbDXsXjoai0wl662mQ4yvtSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=St5rLeWp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC68606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 12:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=St5rLeWp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B2141F00936;
	Sun, 13 Dec 2026 12:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797166619;
	bh=zuK193OCkdm3KUJq3xBkLUO3Fi0owxKj3GnthNVfOh4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=St5rLeWp2aZIsOpvoZW2MhdTxcmFgG2186FAb1d0aSO0uGcmPum3xso8acQ9vKCIb
	 GBGmTooYkK+nXAuDkC10zFQoruwI+kvqgX5Jyi9AXh79EnQD3PuKTpacanq+B0hh+L
	 Tekmxa8/uGBkYed3buY5OrqcC80Vh22A3Z8Quy269tm9rUqKsP3+j6tsY1UrlDSo30
	 kQhcDACahKfj4dKLuEpwLup9GcfUcZcHkCjqjctvHXDNsQBy4oNu3LylrbgcPrL1aM
	 AC0VpeVf/1edr4B9guRHNMVadE+2khfRruNcVdk2/XvogtOII2LWgOTgoOlaAGslif
	 2hj0hfY0xg9Cg==
Message-ID: <sashiko-outbox-266790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: usb-audio: Add capture selector quirk for ASUS
 Xonar U7 MKII
Reply-To: sashiko-reviews@lists.linux.dev
To: Wedge009 <wedge009@wedge009.net>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213-xonar-u7mkii-v2-1-7fe5ee55f743@wedge009.net>
References: <20261213-xonar-u7mkii-v2-1-7fe5ee55f743@wedge009.net>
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
Date: Sun, 13 Dec 2026 12:56:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: usb-audio: snd_xonar_u7mkii_init() runtime resume
  toggles and races
- [Low] ALSA: usb-audio: partial failure in snd_xonar_u7mkii_init()
  inverts selector
--

commit 702633a706bed50f93123c3a25f1377811d73656
Author: Wedge009 <wedge009@wedge009.net>

ALSA: usb-audio: Add capture selector quirk for ASUS Xonar U7 MKII

This commit adds a mixer quirk for the ASUS Xonar U7 MKII that toggles
UAC2 Selector Unit 20 to the alternate capture input and back during
mixer creation and resume so the device starts routing the microphone.

> diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
> index 6ab868182ff5d..c219cf7a21cb8 100644
> --- a/sound/usb/mixer_quirks.c
> +++ b/sound/usb/mixer_quirks.c

[ ... ]

> +static void snd_xonar_u7mkii_init(struct usb_mixer_interface *mixer)
> +{

[ ... ]

> +	err =3D snd_xonar_u7mkii_set_selector(mixer, cur =3D=3D 1 ? 2 : 1);
> +	if (err >=3D 0)
> +		err =3D snd_xonar_u7mkii_set_selector(mixer, cur);
> +	if (err < 0)
> +		usb_audio_warn(chip,
> +			       "Xonar U7 MKII: cannot set capture source: %d\n",
> +			       err);
> +}

[Severity: Low]
If the first snd_xonar_u7mkii_set_selector() succeeds and the second
fails, does this leave Selector Unit 20 switched to the opposite input
without userspace knowing?

Unlike snd_usb_mixer_set_ctl_value(), snd_xonar_u7mkii_set_selector()
does not retry transient control transfer errors.  On resume,
snd_usb_mixer_resume_quirk() also runs before snd_usb_mixer_activate()
resubmits the status interrupt URB, so userspace audio daemons keep a
stale selector value unless snd_usb_mixer_notify_id() is called.

[ ... ]

> @@ -5424,6 +5496,9 @@ void snd_usb_mixer_resume_quirk(struct usb_mixer_in=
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
Does calling snd_xonar_u7mkii_init() unconditionally from
snd_usb_mixer_resume_quirk() toggle Selector Unit 20 on runtime resume
and race with concurrent mixer_ctl_selector_put() calls?

usb_audio_driver sets supports_autosuspend =3D 1 and uses
usb_audio_resume() for both .resume and .reset_resume.  During runtime
autosuspend, usb_audio_suspend() leaves the card in SNDRV_CTL_POWER_D0
so ALSA control ioctls are not blocked, and usb_audio_resume()
increments chip->active before calling snd_usb_mixer_resume().  When a
non-mixer path such as snd_usb_pcm_open() triggers runtime resume, a
concurrent selector write sees chip->active !=3D 0 in
snd_usb_autoresume() and proceeds without waiting:

CPU0                                 CPU1
snd_usb_pcm_open()
  snd_usb_autoresume()
    usb_audio_resume()
      atomic_inc(&chip->active)
      snd_usb_mixer_resume()
        snd_xonar_u7mkii_init()
          GET_CUR -> cur =3D 1
                                     mixer_ctl_selector_put(..., 2)
                                       mutex_lock(&mixer->lock)
                                       snd_usb_autoresume() // returns 0
                                       SET_CUR(2)
                                       mutex_unlock(&mixer->lock)
          SET_CUR(2)
          SET_CUR(1)  <-- overwrites user's choice

This silently reverts the hardware back to the old input without
notifying userspace (or, if mixer_ctl_selector_put() runs between the
two SET_CUR calls, it reads the transient value and skips its write).
Even without a concurrent control call, every runtime resume flips the
capture mux even though bus power was not lost.

Taking mixer->lock in snd_xonar_u7mkii_init() would deadlock when a
mixer control callback triggers autoresume while holding mixer->lock;
limiting the toggle to system and reset resumes (handling .reset_resume
as well as chip->system_suspend, since a runtime-suspended device that
loses power during S3 resumes via .reset_resume with
chip->system_suspend =3D=3D 0) avoids both the unnecessary runtime toggles
and the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-xonar-u7mk=
ii-v2-1-7fe5ee55f743@wedge009.net?part=3D1
