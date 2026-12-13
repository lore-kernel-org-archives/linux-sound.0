Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139280;
	b=1ZXEMP/xPMgHqPZ4vVIkAPO7YXd1a1twQkqTOBMxhio41QBY25CfxCJVGcGXcAUDn+d2
	 AJAx/aRkXw0QztcKN9c2Cd3EpF9h7IRLA9c+L5hQSbM9wEyNA5EDy2318zzvLfeBHjXSS
	 HJlfjUCPUtZ/6U88bgrAs44i15ObqiPIrsJel+vjk/qmyTMSlbVM+n1u1skAGE73xcy5s
	 fSN5CEmuGc8w6CfswQLrUDABe8W6PKUJTlxvSxvlNOzuQsnegWqgEw7YgPFslbaGQ+1gw
	 Kx/A/lpWAbkJQCD4V6/smtS2ipXegrqTF05MM0oG5iRofYB/2+ZQIOS8vGkuXBE6knw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139280;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c0zHVT8IEYzME79wnck1ecGK/pMeWj5Nk9+6qdbHHT0=;
	b=shLcy0QPYEAL2ENv6dsLGKOvuPTNzLHc1tiCccNXtonCUKLuoD/opib/zwjQDwfmFYck
	 ScSt8Hq3xiCkNMQ8U4YZXhWK/Hv2+LvKiLc3fQ3p2+ag1B+SqJM2uiF5rPOxhY9K2SWi1
	 LmmSJwCE46BLicX09Cn/mLt78Xzl6Xgj3TgjltZEJ2wz/hAGfYLkRIDp1fhyE8nyR1FLT
	 rC43GQnZlVFZDIO1MU6n8d1nBt4HueFoMEabvpsJEmGxWHOEkbPTFTuZe/dFRCCylCgLQ
	 iGiZfOvAf96ZSr6q19nmmhNYV1n8M+VLxyBiT+KrlZdsXx0vPyhzw3nEueQFhAf2b9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUcZUH7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83DD606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUcZUH7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80FCB1F00936;
	Sun, 13 Dec 2026 05:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797139280;
	bh=c0zHVT8IEYzME79wnck1ecGK/pMeWj5Nk9+6qdbHHT0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oUcZUH7UJXelCKMcjOxl21gVTaTvR6g3hMFkGCPTWglgWFEOvQSYU8nd4SaJuE8TU
	 kfc26SfWOOWCuZZPhg9/ca0HvNbvM1JIMxxDJ6LuJynH5rpkL0xeZEJ/XnJ0oUPmtg
	 DvD4YoOhB4TgmWiR6uo1UdFrhynNscr2LbUci0hdATdvIPP0JTSqTJ5zlJqGP+vf8T
	 yk0qNVUE3HsxxTKoj0OJATj2CBrKhgAg5mG2cs0lkBgwQUJlXwJCmQhewEmLJ7kHdV
	 9fOjq+W9g9xHXE+Xs46OgMoz2ParUyTQImZep/W6EEODe/V6xa1rjioF6RGC6Jy0bb
	 6fUbqitmPuleQ==
Message-ID: <sashiko-outbox-266310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 22/22] ALSA: mixer_audient: Restore cached controls
 on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213050334.4145299-23-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
 <20261213050334.4145299-23-mrwillporter@gmail.com>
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
Date: Sun, 13 Dec 2026 05:21:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: usb-audio: NULL deref in Audient resume after partial
  disconnect
- [Medium] ALSA: usb-audio: UAF/NULL deref of Audient lock on mixer
  create error
- [Medium] ALSA: mixer_audient: snd_audient_resume() races with
  snd_ctl_audient_set()
--

commit fcc5d15639976e50983aae8fe4abf6413da6a4e3
Author: Will Porter <mrwillporter@gmail.com>

ALSA: mixer_audient: Restore cached controls on resume

This commit adds a per-mixer lock in mixer->private_data and resume
callbacks to restore cached Audient control values on resume, dropping
cached entries after the first failed write.

> diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
> index de076f3833b17..ae17efdb15186 100644
> --- a/sound/usb/mixer_audient.c
> +++ b/sound/usb/mixer_audient.c
> @@ -640,6 +640,44 @@ static inline int snd_audient_set_cur(struct usb_mix=
er_interface *mixer,
>  }
> =20
> =20
> +/*
> + * Per-mixer state. The lock serializes the transfers and the cache of t=
he
> + * Audient controls, between gets, puts and the resume callback. It is n=
ot
> + * mixer->lock: a generic put holds mixer->lock while it resumes the dev=
ice,
> + * and the resume calls snd_audient_resume().
> + */
> +struct snd_audient_data {
> +	struct mutex lock;	/* transfers and cache of the Audient controls */
> +	bool resume_failed;	/* a write failed in this resume: stop writing */
> +};
> +
> +static struct mutex *snd_audient_lock(struct usb_mixer_interface *mixer)
> +{
> +	struct snd_audient_data *const data =3D mixer->private_data;
> +
> +	return &data->lock;
> +}
> +
> +/* called once per resume, before the resume callbacks of the controls */
> +static int snd_audient_private_resume(struct usb_mixer_interface *mixer)
> +{
> +	struct snd_audient_data *const data =3D mixer->private_data;
> +
> +	guard(mutex)(&data->lock);
> +	data->resume_failed =3D false;
> +
> +	return 0;
> +}
> +
> +static void snd_audient_private_free(struct usb_mixer_interface *mixer)
> +{
> +	struct snd_audient_data *const data =3D mixer->private_data;
> +
> +	mutex_destroy(&data->lock);
> +	kfree(data);
> +	mixer->private_data =3D NULL;
> +}

[Severity: Medium]
Can snd_audient_private_resume() and snd_audient_resume() dereference a
NULL mixer->private_data after a partial disconnect?

On a multi-interface device (chip->num_interfaces > 1), unbinding the
first interface runs snd_usb_mixer_disconnect() ->
snd_audient_private_free(), which frees data and clears
mixer->private_data while leaving mixer on chip->mixer_list.

If a remaining bound interface then suspends and resumes,
usb_audio_resume() does not check chip->shutdown and
snd_usb_mixer_resume() does not check mixer->disconnected, so
snd_audient_private_resume() calls mutex_lock() on NULL (&data->lock).

snd_audient_resume() hits the same NULL pointer dereference via
snd_audient_lock().  Returning early when !data (or checking
mixer->disconnected in snd_usb_mixer_resume()) would prevent it.

[ ... ]

> @@ -822,7 +871,7 @@ static int snd_ctl_audient_get(struct snd_kcontrol *k=
ctl,
>  	if (pm.err < 0)
>  		return pm.err;
>  	/* serializes the transfers and the cache, also between gets */
> -	guard(mutex)(&mixer->lock);
> +	guard(mutex)(snd_audient_lock(mixer));

[Severity: Medium]
Does moving the lock from mixer->lock to mixer->private_data->lock
introduce a use-after-free or NULL pointer dereference if
snd_usb_create_mixer() fails?

Previously mixer->lock was destroyed and freed in snd_usb_mixer_free()
only after snd_ctl_remove() drained active control callbacks.  Now
snd_usb_mixer_free() calls snd_usb_mixer_disconnect() ->
snd_audient_private_free() before snd_ctl_remove():

CPU0                              CPU1
snd_usb_create_mixer()
  snd_audient_add_ctrl()
    snd_ctl_add()
                                  snd_ctl_audient_get()
                                    CLASS(snd_usb_lock, pm) // ok
                                    mutex_lock(&data->lock)
  ... // later add_ctrl fails
  snd_usb_mixer_free()
    snd_usb_mixer_disconnect()
      snd_audient_private_free()
        mutex_destroy(&data->lock)
        kfree(data)               <-- freed while held
    snd_ctl_remove()              // waits on controls_rwsem
                                    mutex_unlock(&data->lock)
                                      <-- use-after-free

This happens when a secondary AudioControl interface is probed after
chip->card is registered (for example via delayed_register), so
chip->shutdown is 0 and userspace ioctls pass CLASS(snd_usb_lock, pm).

A get or put entering between snd_audient_private_free() and
snd_ctl_remove() instead hits a NULL pointer dereference in
snd_audient_lock() (the same applies to snd_ctl_audient_set()).

[ ... ]

> @@ -993,6 +1042,52 @@ static int snd_ctl_audient_info(struct snd_kcontrol=
 *kctl,
>  	return 0;
>  }
> =20
> +/*
> + * After a reset-resume the device may have lost its state. Send each
> + * cached value again, as the generic driver does for its controls, so
> + * that the device and the cache agree. After the first failed write in a
> + * resume, send nothing more: each write can wait for the USB timeout.
> + * Drop the cached value of each channel not written: a readable channel
> + * then reads the device on the next get, and a write-only channel
> + * returns its init value. Runs on every resume, runtime resume included.
> + * Errors do not fail the resume.
> + */
> +static int snd_audient_resume(struct usb_mixer_elem_list *list)
> +{
> +	struct usb_mixer_elem_info *const elem =3D mixer_elem_list_to_info(list=
);
> +	struct snd_kcontrol *const kctl =3D list->kctl;
> +	const struct snd_audient_ctrl_type *const ctype
> +						=3D snd_audient_kctl_type(kctl);
> +	const unsigned int hwchan =3D snd_audient_kctl_hwchannels(kctl);
> +	const u8 base =3D snd_audient_kctl_cidxoffs(kctl);
> +	struct snd_audient_data *const data =3D list->mixer->private_data;
> +	unsigned int i;
> +
> +	if (!(ctype->flags & SND_AUDIENT_CTYPE_FLAGS_CACHE))
> +		return 0;
> +
> +	/*
> +	 * A get or put can pass its PM reference while the device resumes:
> +	 * snd_usb_autoresume() does not wait if the device is already active.
> +	 */
> +	guard(mutex)(snd_audient_lock(list->mixer));
> +
> +	for (i =3D 0; i < hwchan; i++) {
> +		const unsigned int cidx =3D base + i;
> +
> +		if (cidx >=3D MAX_CHANNELS || !test_bit(cidx, elem->cached))
> +			continue;
> +
> +		if (data->resume_failed ||
> +		    snd_audient_raw_set_one(elem, ctype, cidx,
> +					    elem->cache_val[cidx], true) < 0) {
> +			data->resume_failed =3D true;
> +			clear_bit(cidx, elem->cached);
> +		}
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can a concurrent snd_ctl_audient_set() during runtime resume lose its
newly cached value if an earlier control fails to restore?

During runtime suspend, card->power_state stays SNDRV_CTL_POWER_D0 and
usb_audio_resume() increments chip->active before
snd_usb_mixer_resume().  A concurrent put therefore passes
snd_usb_autoresume() and can run between per-control resume callbacks:

CPU0                              CPU1
usb_audio_resume()
  snd_audient_private_resume()
    data->resume_failed =3D false
  snd_audient_resume(ctrl1)
    ... // USB write fails
    data->resume_failed =3D true
    unlock(&data->lock)
                                  snd_ctl_audient_set(ctrl2, new_val)
                                    lock(&data->lock)
                                    snd_audient_raw_set_one(..., new_val)
                                    set_bit(cidx, elem->cached)
                                    unlock(&data->lock)
  snd_audient_resume(ctrl2)
    lock(&data->lock)
    // data->resume_failed is true
    clear_bit(cidx, elem->cached) <-- drops new_val

For a write-only control (GET_BROKEN), later gets then hit -ENODATA and
return snd_audient_init_val() instead of new_val, and future resumes
will not restore it.

On a readable cached control after a reset-resume, a concurrent put of
the stale cached value can also skip the USB write before
snd_audient_resume() clears the cache, leaving hardware at power-on
state.

Restoring all Audient controls under one data->lock critical section in
snd_audient_private_resume() with a local resume_failed flag would
prevent mid-resume interleaving.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213050334.4145=
299-1-mrwillporter@gmail.com?part=3D22
