Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838403;
	b=01AVl2LxXnlP02PrXAHMyrLmxPvu8PVdMsePM8NQs/cNgngey3WUNiLr+1+aPYaYNuPJ
	 uq6A8NDxd7Qiq9MO30ZQ+wP+K6hTz4V1dArv5mFg85S5IdvFWWO2qUgONO+F9SiwQzi9Y
	 RGsAHWe1DQG6cNGcZjpa3fELPAu229gUt4kSRmlMV3So9YTNsfpJsY1JMSDjtGGVrzZ2z
	 bpbtQ8ZRFFnQXvGGItDu0sgEDOxG70r/mtHkDOsU2mDhgYGJz8lz2oIq8NcND7LzjZ1s5
	 ISEJQsQEy4neK7mA/jRzWoqWRbvTxJ4kgCfrRMtEdQ0sWQxekONiCuSNb8P9emQCdhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Message-ID:Subject:To:Cc:In-Reply-To:References:MIME-Version:
	 Date:Content-Type:Content-Transfer-Encoding;
	bh=IYa8OoEGndh0CYAFQL4eHnBZjApZ/dD6pCLXpJCqxMk=;
	b=XEZ/nRRKCEyIXS1qB6OKGWtjekWrXxjebcNxfCii4X41Rc6wYnENznSkIdtt0IZu/tAB
	 ztUZIjqTfUWK5Lwj2aBRlk2/OoeHSMMQHvP6dsA1TwXaRU5yE9tY57UbMl8GfUo4Km5VK
	 xBH2zpd5qfqWbyLhmNfgF+2FeDwz+hDQd1hrriSqtwSFAJcuCklBby8pwNpHqr5aKEH3y
	 SziIJco72oKxf3mmjwzOPXPPmMR30JL2GoFLEkWT4uVOMW0jTVMHA07i7YkGtwN+Nc10T
	 qDT7GqY/ApAG+Z8yLDlna0wOtVxetzfVy3uRFpWwvsM6b5tOgemlGLhPHgkeKRbv1BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OptQIIhC;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F233A606A327
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 17:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F233A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OptQIIhC
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0458cc9easo13987225ad.3
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 09:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838401; x=1797443201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:cc:to:subject:message-id:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYa8OoEGndh0CYAFQL4eHnBZjApZ/dD6pCLXpJCqxMk=;
        b=OptQIIhCkFkBvOD0B1cxN21xpm64UBNy0APFW5c9VMIHm6bELAlNguw+RLpAoplZ6F
         P8XM8MKtqD5So9wWY9FjYv3QmnESdmTenj62AHaekQnndDnvdNCuTIKVqdWh0RxRuJQb
         sDoURj6mRxbk1loypPwRhelXAoKfXn7M1PSJStCsZi6yz5ESe2AtJgTxspemoWYWLfvV
         bK79+bQQsdX3xnSi62UvNXjhgItW+wrsSd//u8G5F/ihTPUqbxPon+iUz44J2rBgAc+u
         Omp8g3FnG7QCL53FA0U93I4eFeOuhlNdqhA8ps8Hk/4gesYj16v9nSnKmDJqKtnxig3X
         cDqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838401; x=1797443201;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:cc:to:subject:message-id:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYa8OoEGndh0CYAFQL4eHnBZjApZ/dD6pCLXpJCqxMk=;
        b=hRwOOV+vYHrljcwgWMW7yXgpfPPDWRcIH4Yg3HFJhrXix5S+8f5/G3PFmV/V64Zox9
         1Kq3tG86dN5WecVCfULi6hbyLvA6naNWng1KX+QCKqgzHFeyB1C0eUYco1paNNxXU4hs
         iAEYgRZ0dRKEdM31rtZ/QS9X7NPHLkiPKfUUX6Cwjat8qNTFp6qc/gOy49YhOx+zw8I3
         NdRMbaSZC7pQcQzFlHvQROcvojd1d7gHkhS5fZs5Cm48OsVsMGoC4D42OQ+9pzdDNeBW
         oGCKfxPmhfpkYrOGcnKZt3spzc3m0Tf0tHz2amaWaHn448nkZR4Frjnzt7UeXVEmlnSY
         dSoQ==
X-Forwarded-Encrypted: i=1; AL+hErHo1Rb6U96GNcW2wMrHPoioZK7GS9Fgh3l2P6vM4ed/eRP+M2gZI826HEo6svgvCE6TJPVoWZoa/Ym6TQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGeGuR9ua8GnxIY145Br1e7gMQgt9u6us4PzU5j8FsWxU3mpqI
	Y0M2HfxtkIsj1y5sk4QJSomldv5m/hAQhZ3OwYgpXdcbo6P8unyyVJiU
X-Gm-Gg: AZFdTZfECwuwwFIXQGeDe4yVlCYnsB2JtwXgzG8F7Q4u8epH3WhOI9suJtkExsqlI6m
	ChsOrsXoyKD8teWPdw052u86TF328C4Vk9x1sJf1yVe/pz2sg8iO/wkewygR35KPCmzh2X5beug
	ZWVon7fyYrp26uBZips+KHMTqoA7OVdfOGa8tm3bZa/XiaNBNViII9tWN15Fe2DPdM07OE14vcH
	qjMV6MDr8/94dfjsSI6oYH9a9YREAAC985ivBrc5S31v0RAcXVxoSRXXdLg8jSn37V6i+lvvJfc
	iNfSut6WBbI7xxzJUTvrC6WFAw877jMlNw9cugoAXnCld8vB73wBqkTZZgoR/fNKFpC96jGgAHf
	4iS3rUpMmlH7W0iMTjFQS80Xand6sI2Vd+vbxZ9F8oD5E/imyO8NrF2ScG+UbrB2/NgtDMfjDoL
	DwnPhaVBRdozqhoTFQwV9Obhps7+VmAFwY9hAcT5ESC9z9VUXhvG5hupcZbrzg9Y9V3haJkFLAu
	qw2FsGSFoBDolGBbneTNNn87YzROfu87sZIAA/7KTPqAubgmsRGXKppN0PC5JV6Ad8vu/6cqt6w
	nwkI6DQKNHDZc9YTipdhkoiJhJsw+a3Uj57WhkAHCnndQwM9oiWIHPsgDoe2rvYuvCCBMAS8kds
	shUwL094Lgti/BVzmz8dSEZ9Iaw==
X-Received: by 2002:a17:903:3504:b0:2e2:dfe4:adab with SMTP id d9443c01a7336-2f42c41eafemr34430505ad.10.1796838401065;
        Wed, 09 Dec 2026 09:46:41 -0800 (PST)
Received: from [127.0.0.1] (ip68-107-67-45.sd.sd.cox.net. [68.107.67.45])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7610sm21501475ad.63.2026.12.09.09.46.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:46:40 -0800 (PST)
From: jasmeet.bhatia.us@gmail.com
Message-ID: <13f862e10e6bdf53642cededd6d9dd81@gmail.com>
Subject: Re: [PATCH v2] ALSA: usb-audio: Reset Blue Yeti firmware 0.20 after
 system resume
To: tiwai@suse.com
Cc: perex@perex.cz, g@b4.vu, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261118013948.73155-1-jasmeet.bhatia.us@gmail.com>
References: <20261118013948.73155-1-jasmeet.bhatia.us@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:46:39 +0000
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Takashi,

Just following up on the patch since it's been about three weeks since
the v2 submission.

I would appreciate any feedback on the revised implementation, and
whether this deferred reset approach is acceptable in the USB audio
driver.

Thanks for your time and review.

Jazz

On Tue Nov 17, 2026 at 5:39 PM -08:00, jasmeet.bhatia.us@gmail.com wrote:
> From: "Jasmeet (Jazz) Bhatia" <jasmeet.bhatia.us@gmail.com>
>=20
> Blue Yeti Classic microphones (046d:0ab7, bcdDevice 0x0020) may
> remain enumerated after system suspend/resume while capture fails with
> -EIO.  USB resets, unbind/rebind and USB_QUIRK_RESET_RESUME do not
> recover capture on this firmware.
>=20
> Send the device-specific AudioControl SET_CUR command to restart the
> Yeti's MCU and USB logic, allowing it to disconnect and re-enumerate.
> Since the command disconnects the device, defer it to a freezable work
> item after the last ALSA interface completes its system-resume
> bookkeeping instead of sending it inline from the resume callback.
>=20
> Keep a single work item in the card, avoid overlapping reset requests,
> and serialize scheduling against the disconnect shutdown transition.
> Drain the work item before ALSA resources are released.  On a failed
> control transfer, allow a later system resume to retry while the device
> remains connected, without immediately requeuing the running work.
> Disable runtime autosuspend for the affected firmware so that a
> runtime-suspended interface does not bypass this system-resume path.
>=20
> On the affected device, five consecutive system suspend/resume cycles
> caused automatic disconnect and re-enumeration, with capture working
> without a manual replug.  Unplug/replug and suspend while unplugged
> followed by reconnect were also tested. ftrace confirmed that the
> firmware-reset worker completed in about 2 ms.
>=20
> Signed-off-by: Jasmeet (Jazz) Bhatia <jasmeet.bhatia.us@gmail.com>
> ---
> v2:
>   - Rebase onto ALSA commit 01f46c3244c9.
>   - Use one embedded work item per card instead of dynamically
>     allocating work and managing module references.
>   - Queue after ALSA system-resume bookkeeping completes.
>   - Synchronize reset scheduling with shutdown and drain work
>     during disconnect.
>   - Retry failed transfers on a later system resume.
>   - Disable autosuspend only for the affected firmware.
>=20
> v1: https://lore.kernel.org/lkml/20261021231754.16928-1-jasmeet.bhatia.us=
@gmail.com/
>  sound/usb/card.c     | 17 +++++++++++++-
>  sound/usb/quirks.c   | 61 ++++++++++++++++++++++++++++++++++++++++++++++=
++++++
>  sound/usb/quirks.h   |  4 ++++
>  sound/usb/usbaudio.h |  6 ++++++
>  4 files changed, 87 insertions(+), 1 deletion(-)
>=20
> diff --git a/sound/usb/card.c b/sound/usb/card.c
> index 59979b7..e681cb8 100644
> --- a/sound/usb/card.c
> +++ b/sound/usb/card.c
> @@ -756,6 +756,7 @@ static int snd_usb_audio_create(struct usb_interface =
*intf,
>  	atomic_set(&chip->active, 1); /* avoid autopm during probing */
>  	snd_refcount_init(&chip->usage_count);
>  	atomic_set(&chip->shutdown, 0);
> +	snd_usb_init_resume_quirk(chip);
> =20
>  	chip->usb_id =3D usb_id;
>  	INIT_LIST_HEAD(&chip->pcm_list);
> @@ -767,6 +768,8 @@ static int snd_usb_audio_create(struct usb_interface =
*intf,
>  	INIT_LIST_HEAD(&chip->mixer_list);
> =20
>  	snd_usb_init_quirk_flags(idx, chip);
> +	if (snd_usb_yeti_fw_020(dev))
> +		chip->quirk_flags |=3D QUIRK_FLAG_DISABLE_AUTOSUSPEND;
> =20
>  	card->private_free =3D snd_usb_audio_free;
> =20
> @@ -1104,12 +1107,20 @@ static bool __usb_audio_disconnect(struct usb_int=
erface *intf,
>  				   struct snd_usb_audio *chip,
>  				   struct snd_card *card)
>  {
> +	unsigned long flags;
> +	bool first_disconnect;
> +
>  	guard(mutex)(&register_mutex);
> =20
>  	if (platform_ops && platform_ops->disconnect_cb)
>  		platform_ops->disconnect_cb(chip);
> =20
> -	if (atomic_inc_return(&chip->shutdown) =3D=3D 1) {
> +	/* Exclude new reset work before waiting for pending work to exit. */
> +	spin_lock_irqsave(&chip->resume_reset_lock, flags);
> +	first_disconnect =3D atomic_inc_return(&chip->shutdown) =3D=3D 1;
> +	spin_unlock_irqrestore(&chip->resume_reset_lock, flags);
> +	if (first_disconnect) {
> +		cancel_work_sync(&chip->resume_reset_work);
>  		/* wait until all pending tasks done;
>  		 * they are protected by snd_usb_lock_shutdown()
>  		 */
> @@ -1248,6 +1259,7 @@ static int usb_audio_resume(struct usb_interface *i=
ntf)
>  	struct snd_usb_stream *as;
>  	struct usb_mixer_interface *mixer;
>  	struct list_head *p;
> +	bool system_resume =3D false;
>  	int err =3D 0;
> =20
>  	if (chip =3D=3D USB_AUDIO_IFACE_UNUSED)
> @@ -1291,12 +1303,15 @@ static int usb_audio_resume(struct usb_interface =
*intf)
>   out:
>  	if (chip->num_suspended_intf =3D=3D chip->system_suspend) {
>  		snd_power_change_state(chip->card, SNDRV_CTL_POWER_D0);
> +		system_resume =3D chip->system_suspend !=3D 0;
>  		chip->system_suspend =3D 0;
>  	}
>  	chip->num_suspended_intf--;
> =20
>  err_out:
>  	atomic_dec(&chip->active); /* allow autopm after this point */
> +	if (system_resume)
> +		snd_usb_apply_resume_quirk(chip);
>  	return err;
>  }
> =20
> diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> --- a/sound/usb/quirks.c
> +++ b/sound/usb/quirks.c
> @@ -11,6 +11,7 @@
>  #include <linux/usb.h>
>  #include <linux/usb/audio.h>
>  #include <linux/usb/midi.h>
> +#include <linux/workqueue.h>
>  #include <linux/bits.h>
> =20
>  #include <sound/control.h>
> @@ -1708,6 +1709,66 @@ int snd_usb_apply_interface_quirk(struct snd_usb_a=
udio *chip,
>  	return 0;
>  }
> =20
> +/* Blue Yeti Classic firmware 0.20 stops capturing after system resume. =
*/
> +bool snd_usb_yeti_fw_020(struct usb_device *dev)
> +{
> +	return le16_to_cpu(dev->descriptor.idVendor) =3D=3D 0x046d &&
> +	       le16_to_cpu(dev->descriptor.idProduct) =3D=3D 0x0ab7 &&
> +	       le16_to_cpu(dev->descriptor.bcdDevice) =3D=3D 0x0020;
> +}
> +
> +/* The device-specific SET_CUR command reboots the MCU and USB device. */
> +static void snd_usb_yeti_reset_work(struct work_struct *work)
> +{
> +	struct snd_usb_audio *chip =3D
> +		container_of(work, struct snd_usb_audio, resume_reset_work);
> +	static const u8 reset_cmd[] =3D { 0x00, 0x09, 0, 0, 0, 0, 0, 0 };
> +	int err;
> +	unsigned long flags;
> +
> +	if (atomic_read(&chip->shutdown))
> +		return;
> +
> +	err =3D usb_control_msg_send(chip->dev, 0, UAC_SET_CUR,
> +				   USB_DIR_OUT | USB_TYPE_CLASS |
> +				   USB_RECIP_INTERFACE,
> +				   0x0a00, 0x1900, reset_cmd,
> +				   sizeof(reset_cmd), USB_CTRL_SET_TIMEOUT,
> +				   GFP_KERNEL);
> +	if (err && err !=3D -ENODEV)
> +		usb_audio_warn(chip, "Blue Yeti resume reset failed: %d\n", err);
> +	if (err) {
> +		/* Retry only on a later system resume if still connected. */
> +		spin_lock_irqsave(&chip->resume_reset_lock, flags);
> +		if (!atomic_read(&chip->shutdown))
> +			chip->resume_reset_queued =3D false;
> +		spin_unlock_irqrestore(&chip->resume_reset_lock, flags);
> +	}
> +}
> +
> +void snd_usb_init_resume_quirk(struct snd_usb_audio *chip)
> +{
> +	spin_lock_init(&chip->resume_reset_lock);
> +	INIT_WORK(&chip->resume_reset_work, snd_usb_yeti_reset_work);
> +	chip->resume_reset_queued =3D false;
> +}
> +
> +void snd_usb_apply_resume_quirk(struct snd_usb_audio *chip)
> +{
> +	unsigned long flags;
> +
> +	if (!snd_usb_yeti_fw_020(chip->dev))
> +		return;
> +
> +	/* Keep queueing atomic with disconnect's shutdown transition. */
> +	spin_lock_irqsave(&chip->resume_reset_lock, flags);
> +	if (!atomic_read(&chip->shutdown) && !chip->resume_reset_queued) {
> +		chip->resume_reset_queued =3D true;
> +		queue_work(system_freezable_wq, &chip->resume_reset_work);
> +	}
> +	spin_unlock_irqrestore(&chip->resume_reset_lock, flags);
> +}
> +
>  int snd_usb_apply_boot_quirk(struct usb_device *dev,
>  			     struct usb_interface *intf,
>  			     const struct snd_usb_audio_quirk *quirk,
> diff --git a/sound/usb/quirks.h b/sound/usb/quirks.h
> index 0a723c2..2b0ce93 100644
> --- a/sound/usb/quirks.h
> +++ b/sound/usb/quirks.h
> @@ -15,6 +15,10 @@ int snd_usb_apply_interface_quirk(struct snd_usb_audio=
 *chip,
>  				  int iface,
>  				  int altno);
> =20
> +bool snd_usb_yeti_fw_020(struct usb_device *dev);
> +void snd_usb_init_resume_quirk(struct snd_usb_audio *chip);
> +void snd_usb_apply_resume_quirk(struct snd_usb_audio *chip);
> +
>  int snd_usb_apply_boot_quirk(struct usb_device *dev,
>  			     struct usb_interface *intf,
>  			     const struct snd_usb_audio_quirk *quirk,
> diff --git a/sound/usb/usbaudio.h b/sound/usb/usbaudio.h
> index c6d5921..1ef0f33 100644
> --- a/sound/usb/usbaudio.h
> +++ b/sound/usb/usbaudio.h
> @@ -7,6 +7,8 @@
>   *   Copyright (c) 2002 by Takashi Iwai <tiwai@suse.de>
>   */
> =20
> +#include <linux/spinlock.h>
> +#include <linux/workqueue.h>
>  #include <sound/core.h>
> =20
>  /* handling of USB vendor/product ID pairs as 32-bit numbers */
> @@ -43,6 +45,10 @@ struct snd_usb_audio {
>  	unsigned int system_suspend;
>  	atomic_t active;
>  	atomic_t shutdown;
> +	/* Protects reset queueing against concurrent device shutdown. */
> +	spinlock_t resume_reset_lock;
> +	struct work_struct resume_reset_work;
> +	bool resume_reset_queued;
>  	struct snd_refcount usage_count;
>  	u64 quirk_flags;
>  	unsigned int need_delayed_register:1; /* warn for delayed registration =
*/
> --=20
> 2.47.3
> base-commit: 01f46c3244c9df036f751d12e4d2037a029f3891

