Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630622;
	b=zjyKkchITvI5CFPkBmVD0snmSsxT5xQNErR9OWZVgYiOeY886zT3hmd4TF+Hyl3upPL/
	 gqJw0yYXk1z0gjZLZAooXf1LZZiNrthE5G4ltKBXgT3IsTRX5zdvJETasFktdNLO/rKPJ
	 w3/f2Du6odBpop/a/tgwI14iTuma09nzvdtAE9QO0FnlyXfQrS+i9eMSkE1prNrrmBvU+
	 FrT6cBVGr1alVkuwRL9OyLgf6RJzitmISiaxOREv1GH/HvN/xn8CYNcgsx5BxtU4O2CiU
	 iacba4p6cyooRjQ4zoWE7/RnWI4Ryn4pQs1sAYu2bBly3l2Ztcgljy6FEX79E+8MsXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630622;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZHTOY2kVcinBypqyO3StLOqsELm8YwERM8+N4DQnfK4=;
	b=NgUQjNkm+QKv7saWZtawxlxwxpoSZlO3a7VDn7HjqBlZs/NFw0+ch3snq1QWLrip4LIO
	 sSY+14hXjtV3LMiJMW+RBCpcd0WJN9DwAloOJrB06Jyjb+cqekL/MOyO9e/+N5HCnD6B1
	 yV4s4r21F9i8t2LIMe3V0jZ6FI+PB98/rq4Qt3siFtZk2mwlx4XZIssoh1SZj9MKWtbGR
	 F1vgOVJQ4Ltm+zb0etK8LItUtX+2J2HReIATJQ0C/kPNwUQh+AO7JixTUCsrrDueMm5M3
	 z1oMN2ZCU6Itv0cpwBJWuCVq7u2U8HXcAfi/5YeDG1V/mRs63yXHqQAZrbBxqfQD7+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOP9q5Ah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA46F606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 08:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOP9q5Ah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DDDC1F00936;
	Mon,  7 Dec 2026 08:03:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630622;
	bh=ZHTOY2kVcinBypqyO3StLOqsELm8YwERM8+N4DQnfK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GOP9q5AhkXVk1fplHiXHH0OKwaSPfVG6sXBdm0Mr4UZOpVBYkXr8/ifqOX3g1oWkV
	 ur+OT18J9HqslfRgLDODnMXl5I1+5EYdostVHHog0e0BOdSmOXkKK1UfTUvdt3OplI
	 pRAqF67M3p4vGzluN/CDWNqJ5zZXxK7KE5T6RDNvaogjCKo9B358ZyrzL5mLLJj3l1
	 JNV/+0o8cZLIUz4EpnhCIuor5KmyL9m9bqtpqrD/4kuCK6vVTcYHqPyrxfWj8FacAS
	 PcRGFstSoEIkU48V8GgIF6upvxXXbXU5KQmDHkLMeCisNxI9JMoP8pYN+sg9mv8QgH
	 sdonJoGuHEKdw==
Message-ID: <sashiko-outbox-253532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] ALSA: usb-audio: Add mixer quirks for Creative
 Sound Blaster Audigy Fx Pro
Reply-To: sashiko-reviews@lists.linux.dev
To: "Golicza Alpar" <galpar07@proton.me>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207-audigy-fx-pro-quirk-v1-1-ecfea023d3ac@proton.me>
References: <20261207-audigy-fx-pro-quirk-v1-1-ecfea023d3ac@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:03:42 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: usb-audio: missing mutex between Audigy Fx Pro put and
  resume
- [Low] ALSA: usb-audio: no rollback in
  snd_audigy_fx_pro_mic_boost_set()
--

commit 452d6f27af5adfdb2d2f82fdcc6c59c3ec740121
Author: Golicza Alpar <galpar07@proton.me>

ALSA: usb-audio: Add mixer quirks for Creative Sound Blaster Audigy Fx Pro

This commit adds USB mixer quirk controls for the Creative Sound Blaster
Audigy Fx Pro (041e:32b7) to retask its rear output and input jacks and
adjust the 4-step analog rear mic boost, including probe initialization
and resume restoration.

> diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
> index 4c7d68311f204..2a401a2cb3bda 100644
> --- a/sound/usb/mixer_quirks.c
> +++ b/sound/usb/mixer_quirks.c
> @@ -2213,6 +2213,340 @@ static int snd_soundblaster_e1_switch_create(stru=
ct usb_mixer_interface *mixer)

[ ... ]

> +static int snd_audigy_fx_pro_mic_boost_set(struct snd_usb_audio *chip,
> +					   unsigned int level)
> +{
> +	u8 nib =3D level * AUDIGY_FX_PRO_MIC_BOOST_STEP;
> +	u8 reg =3D 0;
> +	int err;
> +
> +	CLASS(snd_usb_lock, pm)(chip);
> +	if (pm.err < 0)
> +		return pm.err;
> +
> +	/* Preserve unrelated bits in both boost registers via read-modify-writ=
e */
> +	err =3D snd_audigy_fx_pro_reg_read_locked(chip,
> +						AUDIGY_FX_PRO_REG_MIC_BOOST_HI,
> +						&reg);
> +	if (err < 0)
> +		return err;
> +	reg =3D (reg & 0x0f) | (nib << 4);
> +	err =3D snd_audigy_fx_pro_reg_write_locked(chip,
> +						 AUDIGY_FX_PRO_REG_MIC_BOOST_HI,
> +						 reg);
> +	if (err < 0)
> +		return err;
> +
> +	err =3D snd_audigy_fx_pro_reg_read_locked(chip,
> +						AUDIGY_FX_PRO_REG_MIC_BOOST_LO,
> +						&reg);
> +	if (err < 0)
> +		return err;
> +	reg =3D (reg & 0xf0) | nib;
> +	return snd_audigy_fx_pro_reg_write_locked(chip,
> +						  AUDIGY_FX_PRO_REG_MIC_BOOST_LO,
> +						  reg);
> +}

[Severity: Low]
Can a transient USB error on AUDIGY_FX_PRO_REG_MIC_BOOST_LO leave the two
mic boost registers out of sync?

AUDIGY_FX_PRO_REG_MIC_BOOST_HI is written before reading or writing
AUDIGY_FX_PRO_REG_MIC_BOOST_LO, with no rollback if the second transfer
fails.  snd_audigy_fx_pro_mic_boost_put() then keeps
kcontrol->private_value at the old level and returns 0 early when
userspace tries to re-apply that value, so the two boost registers stay
mismatched until a different level is written.

Reading both registers before writing either closes the read-failure
window, and saving the original high-register byte allows a best-effort
rollback if the low-register write fails.

[ ... ]

> +static int snd_audigy_fx_pro_mic_boost_put(struct snd_kcontrol *kcontrol,
> +					   struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct usb_mixer_elem_list *list =3D snd_kcontrol_chip(kcontrol);
> +	long val =3D ucontrol->value.integer.value[0];
> +	int err;
> +
> +	if (val < 0 || val > AUDIGY_FX_PRO_MIC_BOOST_MAX)
> +		return -EINVAL;
> +	if ((unsigned long)val =3D=3D kcontrol->private_value)
> +		return 0;
> +
> +	err =3D snd_audigy_fx_pro_mic_boost_set(list->mixer->chip, val);
> +	if (err < 0)
> +		return err;
> +
> +	kcontrol->private_value =3D val;
> +	return 1;
> +}
> +
> +static int snd_audigy_fx_pro_mic_boost_resume(struct usb_mixer_elem_list=
 *list)
> +{
> +	return snd_audigy_fx_pro_mic_boost_set(list->mixer->chip,
> +					       list->kctl->private_value);
> +}
> +
> +static int snd_audigy_fx_pro_retask(struct snd_usb_audio *chip,
> +				    u16 idx, u8 val)
> +{
> +	int err;
> +
> +	CLASS(snd_usb_lock, pm)(chip);
> +	if (pm.err < 0)
> +		return pm.err;
> +
> +	err =3D snd_usb_ctl_msg(chip->dev, usb_sndctrlpipe(chip->dev, 0),
> +			      AUDIGY_FX_PRO_REQ_RETASK,
> +			      USB_RECIP_DEVICE | USB_TYPE_VENDOR | USB_DIR_OUT,
> +			      0, idx, &val, sizeof(val));
> +	if (err < 0)
> +		return err;
> +
> +	/* Allow the MCU to complete the jack retask before subsequent transfer=
s */
> +	msleep(150);
> +	return 0;
> +}

[Severity: Medium]
Can runtime resume race with userspace mixer writes in
snd_audigy_fx_pro_mic_boost_set() and snd_audigy_fx_pro_retask()?

CLASS(snd_usb_lock, pm)(chip) only takes a shutdown reference and calls
snd_usb_autoresume(chip); it provides no mutual exclusion.  During runtime
autosuspend, usb_audio_suspend() leaves card->power_state at
SNDRV_CTL_POWER_D0, so SNDRV_CTL_IOCTL_ELEM_WRITE is not blocked while
usb_audio_resume() runs snd_usb_mixer_resume() without card->controls_rwsem
or a mutex:

CPU0                                CPU1
usb_audio_resume()
  atomic_inc(&chip->active)
  snd_usb_mixer_resume()
    snd_audigy_fx_pro_ctl_resume()
      read kctl->private_value
      snd_audigy_fx_pro_retask()
        snd_usb_ctl_msg(0x6c)
        msleep(150)                 SNDRV_CTL_IOCTL_ELEM_WRITE
                                      snd_audigy_fx_pro_ctl_put()
                                        snd_audigy_fx_pro_retask()
                                          snd_usb_autoresume() -> 0
                                          snd_usb_ctl_msg(0x6c) <-- overlaps
                                        kctl->private_value =3D ...

With no shared lock, concurrent put and resume paths can overlap the 150 ms
retask settling window, interleave the four-transfer read-modify-write
across AUDIGY_FX_PRO_REG_MIC_BOOST_HI and AUDIGY_FX_PRO_REG_MIC_BOOST_LO,
clobber new settings with stale resume state, and data-race on
kcontrol->private_value.

Serializing the register read-modify-write sequences, retask plus
msleep(150), and private_value accesses with a dedicated mutex (or
chip->mutex) acquired after CLASS(snd_usb_lock, pm)(chip) avoids this
(mixer->lock cannot be used here because mixer.c holds it across
snd_usb_lock_shutdown()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-audigy-fx-=
pro-quirk-v1-1-ecfea023d3ac@proton.me?part=3D1
