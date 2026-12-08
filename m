Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714598;
	b=Fs+XfXXUC4FTl2LoP98HsXa8o6MUCY0WsDI0GKOD9Tjtzr8CKH2yPdDLeOVsEEptcZRh
	 RrhWW28b3BVA3zdgtbhL0M3Ksi8hxsRzxRR+sLNxB2cQ4NbNjoKMrx/4dVBhRUVIgogdL
	 708e8Qr9yRUGox04IxM/FnFG/+R+NF0xZiXsY2Y7H5q9i8ydf+wICq4dhuChWyG4FttgE
	 lESrJ1vPB86AQNMbpHcdmUwy6099ANoo78QaLhn1ThBX72W3sfimPUCmfXVsA4QTykxup
	 MZ4UXDMGW7QbzyKX5KWriYk+f2BPuGAjWKznTZ/t85olIcWu1vtkHPFt+Rq3v8H0q2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iC3RAHgz3ppZu6hyvkFsh9vPVy+GnPzdukjGFbfXTpg=;
	b=l7ew3bz9qR0W2Zp7QeO6RwIQuUOb/wlzYDfN0HwhpHl3mfqqDfsWlHQ+xF75rMgGoxxx
	 4/yjkyvC+0ICQnAvpan6n1MLlt14G5XxOTJOUKE9jbWV5rIBTtEGxsQ8n/asz+EfrBgDp
	 d6vU2dtay023ys7XtHyUQJUS0Kx/dCbLxRhQwaT8mQ7AlJ4KSp53J23v4KBDDs60Scd/n
	 d9Y8e/jGj+idZBnvc9wWg9IT8b1qSO/cIMjOSQxKZyroE5EJSOT7GBo+fA5QZ/Yk7eM39
	 1iobwRiM/dmsz70UFMRGq3GYUvqTDcjIr/faY7lFtPdavvCu4EqUWUxFxcPkCucwjtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TJr+qiV/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2CE606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 07:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJr+qiV/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDD741F00936;
	Tue,  8 Dec 2026 07:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796714597;
	bh=iC3RAHgz3ppZu6hyvkFsh9vPVy+GnPzdukjGFbfXTpg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TJr+qiV/7l9TBh2aSCgvb78/UsI/s+45JWFhU0Rn/+F+X43KNT6SazFSnItYYaoRp
	 H1YhAm2fIoxN23UwDkeUzvWNZksa62fc5M7KB7FmzoBmYWRo+xiSPEpwWUX6xlSbG8
	 COGtoAZxycLIvXu5pCa/3IionBw7w8NE2HBVfFs54tF7OAHHFEj6RylQ/WErHMj4gJ
	 LoNeVxoDReldlDvcd2TzNNoJUbT8/YAlDOZz/1pw6g/yprPek/teCferIoVbhRMjGE
	 GwEKHg0o6QOTlgtjHt2jtxEc+1wMd/EeiFP/YvyhwZrQja6SPExz4sQWT2vMX5JTHc
	 nHxllULwY5CUQ==
Message-ID: <sashiko-outbox-255917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: usb-audio: Add mixer quirks for Creative Sound
 Blaster Audigy Fx Pro
Reply-To: sashiko-reviews@lists.linux.dev
To: "Golicza Alpar" <galpar07@proton.me>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208-audigy-fx-pro-quirk-v2-1-f07559cee027@proton.me>
References: <20261208-audigy-fx-pro-quirk-v2-1-f07559cee027@proton.me>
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
Date: Tue, 08 Dec 2026 07:23:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: usb-audio: autoresume on no-op/invalid writes in Audigy
  Fx Pro put
--

commit 36d48dc5344732b9b1e5d163a46a83ec46eefd73
Author: Golicza Alpar <galpar07@proton.me>

ALSA: usb-audio: Add mixer quirks for Creative Sound Blaster Audigy Fx Pro

This commit adds mixer controls for rear jack retasking and analog rear mic
boost on the Creative Sound Blaster Audigy Fx Pro (041e:32b7), initializing
them on probe and restoring them on resume.

> diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
> index 4c7d68311f204..df8b649ed5021 100644
> --- a/sound/usb/mixer_quirks.c
> +++ b/sound/usb/mixer_quirks.c
> @@ -2213,6 +2213,399 @@ static int snd_soundblaster_e1_switch_create(stru=
ct usb_mixer_interface *mixer)

[ ... ]

> +static int snd_audigy_fx_pro_mic_boost_put(struct snd_kcontrol *kcontrol,
> +					   struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct usb_mixer_elem_list *list =3D snd_kcontrol_chip(kcontrol);
> +	struct snd_usb_audio *chip =3D list->mixer->chip;
> +	long val =3D ucontrol->value.integer.value[0];
> +	int err;
> +
> +	if (val < 0 || val > AUDIGY_FX_PRO_MIC_BOOST_MAX)
> +		return -EINVAL;
> +
> +	CLASS(snd_usb_lock, pm)(chip);
> +	if (pm.err < 0)
> +		return pm.err;
> +
> +	guard(mutex)(&chip->mutex);
> +
> +	if ((unsigned long)val =3D=3D kcontrol->private_value)
> +		return 0;

[ ... ]

> +static int snd_audigy_fx_pro_ctl_put(struct snd_kcontrol *kcontrol,
> +				     struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct usb_mixer_elem_list *list =3D snd_kcontrol_chip(kcontrol);
> +	struct snd_usb_audio *chip =3D list->mixer->chip;
> +	unsigned int new_val =3D ucontrol->value.enumerated.item[0];
> +	const struct audigy_fx_pro_ctl_desc *desc;
> +	unsigned int desc_idx, cur_val;
> +	int err;
> +
> +	CLASS(snd_usb_lock, pm)(chip);
> +	if (pm.err < 0)
> +		return pm.err;
> +
> +	guard(mutex)(&chip->mutex);
> +
> +	desc_idx =3D kcontrol->private_value >> AUDIGY_FX_PRO_DESC_SHIFT;
> +	cur_val =3D kcontrol->private_value & AUDIGY_FX_PRO_VAL_MASK;
> +	desc =3D &audigy_fx_pro_ctls[desc_idx];
> +
> +	if (new_val >=3D ARRAY_SIZE(desc->items))
> +		return -EINVAL;
> +	if (new_val =3D=3D cur_val)
> +		return 0;

[Severity: Medium]
Does acquiring snd_usb_lock before checking kcontrol->private_value and
new_val cause unnecessary runtime PM wakeups on no-op or invalid writes?

On a runtime-suspended device, a no-op write (such as from alsactl restore)
triggers snd_usb_autoresume() -> snd_usb_mixer_resume(), running both
snd_audigy_fx_pro_ctl_resume() callbacks with their msleep(150) delays.  Th=
is
stalls for at least 300ms under card->controls_rwsem before returning 0.

Validating new_val and comparing against kcontrol->private_value under a
scoped_guard(mutex, &chip->mutex) before taking snd_usb_lock would avoid
waking the device when no USB transfer is needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-audigy-fx-=
pro-quirk-v2-1-f07559cee027@proton.me?part=3D1
