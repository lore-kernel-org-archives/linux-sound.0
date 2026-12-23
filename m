Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042261;
	b=KvmE8NIT1yHXAB6fYLCI5OiDmgYUJ2CFb/8GKV69L2QatHmfRnOQQdhZ8Bt4TJ1x2ZFH
	 tAqQMM7T7uqbZdlvyedL9JZYAVlxLNxvHg2VLouAP757Y1nsqLPtqNxw1uSxwyQo5PDUD
	 QMiCzNNwgUkcVq/Yh1SMaXTtGK2iUfhPyR54GXYnQf5N1fyzzR1Fkhr0tjdsJ+f0U6Lnj
	 VoDi7yOykaK7xd/nE2ev+b5u6ZEw1g3X6/NPjwORkdYUIyQPx9l5bR8Dms/GaQX6/Il2+
	 /3YeWVysgzqrov+NRIxyxEMp4RsJW0vOjP/X9JjhzpzFbVFTa7a6l+AMLfGjac24rFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P8u3+BewKvQ7oRmY2HxFhxBmsButxLemnQNxMnygmpU=;
	b=kdINPANsWiOtLRUC985VLhnkdnCDy2Tk2nYJZFJ69QnolWzq+R6pVmOa7ljHzhydHlLk
	 nqb0Fcm+AwBePhvCchA+N1tvKiU+iIbL1Tmc6gIXiWxkoKKplEx0ABWkVJhr1Xak4JyKV
	 W/U1JU/7PQFyQjvz6he1C6sPNZ20tTVRoFUG5QbqNHz0+1a++lNvCEHDEXAFJsQiBIOir
	 pVVQo8z+ftqews+TTsKJfU1VtmMs+h0TtQuOi880kmcJot5MCQFxbU4Iq/4BaKdpuIeee
	 YPdnuZj9jn+qI0zS15uaIPv74spFEugmOCmMnNwVkjYaNrlx5ay9dfhX/E4guHFUhwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSbshT8D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C107606A31A;
	Wed, 23 Dec 2026 16:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSbshT8D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C4341F000D9;
	Wed, 23 Dec 2026 16:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042261;
	bh=P8u3+BewKvQ7oRmY2HxFhxBmsButxLemnQNxMnygmpU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oSbshT8DE5U5C+bPEJX1yGbSg76HeoSaMjx5XIjtPrSRIbqsnE19Z3Hy79VNGpG3i
	 wQH9sADg/R+XO7DTicJeU5loMgA+rO+2KgFMQDjlUFh5pqjCIvNkAIO/A/Mt8Xx8xO
	 H5CT415tD9t08TVRFaKIcjzRMmIx44BtzAQ5qr6wJcQ7P3oZF2n9LIXZl/wVPGMh9x
	 3wBwEIjHrogfXRarqHC2L+F5jpUPXfac/pz9V80FlBmKpMcC5KH0PfCCHju88BhtNH
	 +V7vb3bo/8T2gLv6vjw50ZB2iTM1YEFMBH5ZQ1NNOBXsK10d5wsCee6T3H1j8RIs6L
	 wKINFHR2hpKkA==
Message-ID: <sashiko-outbox-286360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: usb-audio: shut down chip on unbind of unused
 interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wencong Xu" <xuwencong2003@foxmail.com>
Cc: linux-sound@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <tencent_A28549421819D87CED4049CF88A17A825505@qq.com>
References: <tencent_A28549421819D87CED4049CF88A17A825505@qq.com>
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
Date: Wed, 23 Dec 2026 16:11:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: usb-audio: binary chip->autopm_active flag leaks
  runtime PM refs
- [Medium] ALSA: usb-audio: partial disconnect leaks autopm refs in
  chip->intf[]
- [Medium] ALSA: usb-audio: unused disconnect races with offload
  snd_usb_autoresume()
--

commit feb526bac147366f621c779410527c05a5a5830e
Author: Wencong Xu <xuwencong2003@foxmail.com>

ALSA: usb-audio: shut down chip on unbind of unused interface

This commit shuts down the owning snd_usb_audio instance and releases its
runtime PM references when a USB_AUDIO_IFACE_UNUSED interface is unbound,
and guards usb_audio_suspend() and usb_audio_resume() against running on a
shut-down chip.

Link: https://lore.kernel.org/all/tencent_751F019FAC9D28B51911574FB1D632210=
B0A@qq.com/

> diff --git a/sound/usb/card.c b/sound/usb/card.c
> index 3e12ef1531b6c..127c0eb24ffab 100644
> --- a/sound/usb/card.c
> +++ b/sound/usb/card.c

[ ... ]

> @@ -1167,16 +1171,42 @@ static bool __usb_audio_disconnect(struct usb_int=
erface *intf,
>  	return true;
>  }
> =20
> +static void usb_audio_disconnect_unused(struct usb_interface *intf)
> +{
> +	struct usb_device *dev =3D interface_to_usbdev(intf);
> +	int i, j;
> +
> +	guard(mutex)(&register_mutex);
> +	for (i =3D 0; i < SNDRV_CARDS; i++) {
> +		struct snd_usb_audio *chip =3D usb_chip[i];
> +
> +		if (!chip || chip->dev !=3D dev)
> +			continue;
> +		if (!atomic_read(&chip->shutdown)) {
> +			if (platform_ops && platform_ops->disconnect_cb)
> +				platform_ops->disconnect_cb(chip);
> +			usb_audio_shutdown_chip(chip);
> +		}

[Severity: Medium]
Can calling platform_ops->disconnect_cb() before usb_audio_shutdown_chip()
race with Qualcomm audio offload and leak runtime PM references?

On a multi-interface device (chip->num_interfaces > 1),
__qc_usb_audio_offload_disconnect() leaves dev->chip populated when
releasing qdev_mutex.  Because enable_audio_stream() in
sound/usb/qcom/qc_audio_offload.c calls snd_usb_autoresume() directly
without holding chip->usage_count or pcm->open_mutex, a concurrent QMI
stream request can enter snd_usb_autoresume() before chip->shutdown is set:

CPU0 (unused intf unbind)         CPU1 (QMI stream enable)
usb_audio_disconnect_unused()
  platform_ops->disconnect_cb()
    /* num_interfaces > 1:
       leaves dev->chip set */
                                  handle_uaudio_stream_req()
                                    enable_audio_stream()
                                      snd_usb_autoresume(chip)
                                        /* chip->shutdown =3D=3D 0 */
                                        usb_autopm_get_interface(...)
  usb_audio_shutdown_chip(chip)
    /* chip->shutdown =3D 1 */
  atomic_xchg(&chip->autopm_active, 0)
    /* sees 0, skips put */
                                        atomic_set(&chip->autopm_active, 1)
                                      ...
                                      snd_usb_autosuspend(chip)
                                        /* shutdown set, returns early */
                                        <-- runtime PM ref leaked

The runtime PM references acquired on the still-bound primary interfaces
are never released, preventing runtime autosuspend.

> +		if (atomic_xchg(&chip->autopm_active, 0)) {
> +			for (j =3D 0; j < chip->num_interfaces; j++)
> +				usb_autopm_put_interface_async(chip->intf[j]);
> +		}
> +		break;
> +	}
> +}

[Severity: Medium]
Does looping up to chip->num_interfaces skip still-bound interfaces after a
primary interface has already disconnected?

On a multi-interface card with chip->autopm_active set, if chip->intf[0]
disconnects first (as in ascending interface-number unbind order),
__usb_audio_disconnect() decrements chip->num_interfaces without compacting
chip->intf[] or clearing chip->autopm_active.  When a USB_AUDIO_IFACE_UNUSED
interface disconnects next, this loop puts the already-unbound chip->intf[0]
and skips higher-indexed interfaces in chip->intf[].

Because pm_runtime_reinit() does not reset dev->power.usage_count, the
skipped interfaces permanently leak a runtime PM reference and cannot
autosuspend.  Releasing the autopm references inside
usb_audio_shutdown_chip() before chip->num_interfaces is decremented would
avoid this mismatch.

[ ... ]

> @@ -1234,6 +1264,7 @@ int snd_usb_autoresume(struct snd_usb_audio *chip)
>  			return err;
>  		}
>  	}
> +	atomic_set(&chip->autopm_active, 1);
>  	return 0;
>  }
>  EXPORT_SYMBOL_GPL(snd_usb_autoresume);
> @@ -1246,6 +1277,8 @@ void snd_usb_autosuspend(struct snd_usb_audio *chip)
>  		return;
>  	if (!atomic_dec_and_test(&chip->active))
>  		return;
> +	if (!atomic_xchg(&chip->autopm_active, 0))
> +		return;
> =20
>  	for (i =3D 0; i < chip->num_interfaces; i++)
>  		usb_autopm_put_interface(chip->intf[i]);

[Severity: Medium]
Can tracking autopm acquisitions with a binary chip->autopm_active flag
leak runtime PM references across concurrent snd_usb_autoresume() and
snd_usb_autosuspend() calls?

snd_usb_autoresume() and snd_usb_autosuspend() run concurrently across PCM,
mixer, and MIDI paths without a shared lock.  If snd_usb_autosuspend() is
preempted after decrementing chip->active to 0, a concurrent
snd_usb_autoresume() can acquire a second reference and overwrite
chip->autopm_active with 1, collapsing two acquisitions into one:

CPU0                                CPU1
/* active =3D=3D 1, autopm_active =3D=3D 1, usage_count =3D=3D 1 */
snd_usb_autosuspend()
  atomic_dec_and_test(&chip->active)
    /* 1 -> 0, returns true */
                                    snd_usb_autoresume()
                                      atomic_inc_return(&chip->active)
                                        /* 0 -> 1 */
                                      usb_autopm_get_interface(...)
                                        /* usage_count: 1 -> 2 */
                                      atomic_set(&chip->autopm_active, 1)
  atomic_xchg(&chip->autopm_active, 0)
    /* returns 1, clears to 0 */
  usb_autopm_put_interface(...)
    /* usage_count: 2 -> 1 */
                                    snd_usb_autosuspend()
                                      atomic_dec_and_test(&chip->active)
                                        /* 1 -> 0, returns true */
                                      atomic_xchg(&chip->autopm_active, 0)
                                        /* sees 0, skips put */
                                        <-- runtime PM ref leaked

Each interface in chip->intf[] permanently leaks a runtime PM reference,
preventing the device from runtime-autosuspending again (and persisting
across unbind/rebind because pm_runtime_reinit() does not reset
dev->power.usage_count).  Counting outstanding acquisitions in an atomic
counter or serializing autopm transitions would avoid losing overlapping
acquisitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_A2854942181=
9D87CED4049CF88A17A825505@qq.com?part=3D1
