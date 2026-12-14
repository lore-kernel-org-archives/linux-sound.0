Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292598;
	b=GqYL76ssA1jtVrkhQGxzq5cLJAT9Rp71F5us9+eYyAmR40+0c+JoaWk6Zcp41Ly/HAag
	 ZA1NIKDqIQLAo/xVvyeR8LCROHGbQhV6wEnzo0LDpBp5/msAfIoyCWlv4M24ovyK8rgSe
	 l/WoDQOvtMD5FlYsT0x66S6ihDUfS2mQqX3kRK59OJaK/0gxCj9hyF2HoruHbOyTFlMrO
	 OLuY5FOVFGahK6N/YauC0PVGIojjBIJ39m18r1F94B0DNbbc6+y1H58eTqzaEzlE5rAQT
	 ISYcEn07/f9J6VUc5vKZKncprGvn9bQGzwzhH0ZtCdv91rCaIblcVcDLK2jGs6ddf8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ANNl//KrxOjWv0i3Ao1XEwY6IAyjBCZrfOcoV0LM18Q=;
	b=NiwTd3/OqFUrZRqb4U1qs62UGhKP3C2Vjtapn+zG3PWGjA+Ex6cMkJff1OsepWqOYO3X
	 pAE2dwflKlUNzBJFH8XY2gYC7O3R6nUKsduthwKC0rdgXvQzYvBe5d8rj123Y0sgauC4O
	 R/ljBBjEcrSwVwUW7hJy9oHkz2N1THHpJeW/XUafqY7S6F7miI77IGsLjXnNEY2+xMcin
	 lQXtN1sm2aEy3Gg4oHFJ5wx40CYINxWnBZ39pl7Z91M5hss9qARVSml9KAsPISUc0ypDL
	 YYm1QRp+3V694BGchJttQn1MPqZUTyH2d3rxA4J1irNtIemu6Kt7xIav2LwVcZI5Ddw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5Lj1JkF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104B3606A329
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 23:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5Lj1JkF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C45F21F0156D;
	Mon, 14 Dec 2026 23:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292597;
	bh=ANNl//KrxOjWv0i3Ao1XEwY6IAyjBCZrfOcoV0LM18Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q5Lj1JkFg2NhrVZZbKa/O4RYZW30FU3cROjBAZ1eWRquQuIkK0VAYp79802NVpgdj
	 38tberxVIcuhZzOgVIm8qhGJxgps8UvaAqAqPbrA1bZS7JQhmg4EgEy4DvLbXAzZdF
	 Pk3Xie8fsopTIeWyqYFgGhGWrX8nhFqqmWoSTyyUqWFZNWZSggNbgtx9Oon1MwGOuU
	 dZoapNflJQ2QLgFxSuNXVkkYp+aa/bAIbxgPjwXvfOVYkQRvqEIiGU6T73hgNiQ9t1
	 BU+kDrDhLwi1hjROL41uXCT7p8z2wDhSFz/94+meDVhkIx0WTbW9criMXPuSYnQGiF
	 RQCfA5Rx4JHJA==
Message-ID: <sashiko-outbox-269652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] ALSA: hda/cs420x: Support headset mic type
 detection on MacBook8,1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shih-Yuan Lee" <fourdollars@debian.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214233714.30393-3-fourdollars@debian.org>
References: <20261214233714.30393-1-fourdollars@debian.org>
 <20261214233714.30393-3-fourdollars@debian.org>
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
Date: Mon, 14 Dec 2026 23:56:37 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ALSA: hda/cs420x: ignored snd_device_new() error disables
  headset detection
- [Medium] ALSA: hda/cs420x: UAF in cs_suspend() racing with cs_remove()
- [Medium] ALSA: hda/cs420x: hs_detect_work queued before
  pm_runtime_enable() on rebind
- [Medium] ALSA: hda/cs420x: data race on pin 0x18 jack state with HDA
  jack polling
- [Medium] ALSA: hda/cs420x: UAF on jack->input_dev during concurrent
  jack disconnect
- [Medium] ALSA: hda/cs420x: UAF on mb81 and codec->spec when
  cs_remove() races dev_free
- [Low] ALSA: hda/cs420x: cs_suspend() can cancel boot detection in
  dev_register()
--

commit e83b3b0e462421091c6f7f7904b14383f7d9c178
Author: Shih-Yuan Lee <fourdollars@debian.org>

ALSA: hda/cs420x: Support headset mic type detection on MacBook8,1

This commit adds asynchronous CTIA/OMTP headset microphone type detection f=
or
the CS4208 codec on MacBook 8,1 using vendor COEFs, GPIO4/GPIO5 DFET contro=
l,
and an SNDRV_DEV_JACK lifecycle device.

> diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus/c=
s420x.c
> index f2cc5dccfdd45..d9ccdcb4a7e31 100644
> --- a/sound/hda/codecs/cirrus/cs420x.c
> +++ b/sound/hda/codecs/cirrus/cs420x.c

[ ... ]

> @@ -278,6 +322,412 @@ static const struct hda_verb cs4208_mb81_coef_verbs=
[] =3D {

[ ... ]

> +static void cs4208_mb81_sync_mic_jack(struct hda_codec *codec, bool repo=
rt)
> +{
> +	struct cs_spec *spec =3D codec->spec;
> +	struct cs4208_mb81_data *mb81 =3D spec->mb81;
> +	struct hda_jack_tbl *jack =3D snd_hda_jack_tbl_get(codec, 0x18);
> +	bool present =3D READ_ONCE(mb81->hs_mic_present);
> +
> +	if (jack) {
> +		jack->pin_sense =3D present ? AC_PINSENSE_PRESENCE : 0;
> +		jack->jack_dirty =3D 0;
> +	}
> +	snd_hda_gen_mic_autoswitch(codec, NULL);
> +	if (report && jack && jack->jack)
> +		snd_jack_report(jack->jack, present ? jack->type : 0);
> +}

[Severity: Medium]
Can this race with HDA core jack polling and reporting on pin 0x18's
struct hda_jack_tbl?

Neither hda_jackpoll_work() nor snd_hda_jack_report_sync() acquires
mb81->hs_mutex.  Because jack_dirty shares the same unsigned int bitfield
word as block_report, plain updates to jack->jack_dirty here cause a bitfie=
ld
data race with snd_hda_jack_report_sync() and snd_hda_jack_set_dirty_all().

When jackpoll_interval is enabled, hda_jackpoll_work() can also desynchroni=
ze
capture routing from the reported jack state:

CPU0 (hs_detect_work)             CPU1 (hda_jackpoll_work)
cs4208_mb81_sync_mic_jack()
  jack->pin_sense =3D PRESENCE
  jack->jack_dirty =3D 0
                                  snd_hda_jack_set_dirty_all()
                                    jack->jack_dirty =3D 1  <-- data race
  snd_hda_gen_mic_autoswitch()
    jack_detect_update()
      reads hardware sense =3D=3D 0
      jack->pin_sense =3D 0
      switches to internal mic
  snd_jack_report(jack, type)

Userspace is then notified that the headset mic is plugged while capture
remains routed to the internal mic, and subsequent polls see no sense change
to recover.

[ ... ]

> +static int cs4208_mb81_dev_register(struct snd_device *device)
> +{
> +	struct cs4208_mb81_data *mb81 =3D device->device_data;
> +
> +	mutex_lock(&mb81->hs_mutex);
> +	WRITE_ONCE(mb81->ready, true);
> +	if (mb81->need_boot_detect && !READ_ONCE(mb81->hs_stopping)) {
> +		mb81->need_boot_detect =3D false;
> +		mb81->hs_seq++;
> +		cs4208_mb81_acquire_pm_locked(mb81);
> +		queue_delayed_work(system_freezable_power_efficient_wq,
> +				   &mb81->hs_detect_work, 0);
> +	}
> +	mutex_unlock(&mb81->hs_mutex);
> +	return 0;
> +}

[Severity: Low]
Can cs_suspend() cancel the boot detection queued here?

During snd_hda_card_register(), SNDRV_DEV_CODEC registers before
SNDRV_DEV_JACK, calling pm_runtime_enable() and snd_hda_power_down().  If
runtime PM is already allowed (for example via a udev rule writing auto to
power/control), pm_wq can enter runtime suspend before dev_register runs:

CPU0 (snd_hda_card_register)      CPU1 (pm_wq)
snd_hda_codec_register()
  pm_runtime_enable()
  snd_hda_power_down()
                                  hda_codec_runtime_suspend()
                                    cs_suspend()
cs4208_mb81_dev_register()
  mutex_lock(&mb81->hs_mutex)
  mb81->need_boot_detect =3D false
  pm_runtime_get_noresume()
  queue_delayed_work(...)
  mutex_unlock(&mb81->hs_mutex)
                                      mutex_lock(&mb81->hs_mutex)
                                      cancel_delayed_work(...)  <-- lost
                                      cs4208_mb81_release_pm_locked()
                                      mutex_unlock(&mb81->hs_mutex)

Because pm_runtime_get_noresume() does not synchronize with an in-progress
RPM_SUSPENDING transition, boot-time headset detection is silently cancelled
until the next wake or replug.

> +static int cs4208_mb81_dev_disconnect(struct snd_device *device)
> +{
> +	struct cs4208_mb81_data *mb81 =3D device->device_data;
> +
> +	/*
> +	 * Stay non-blocking here: azx_acquire_irq() can call
> +	 * snd_card_disconnect() synchronously under bus->core.cmd_mutex
> +	 * (and from hs_detect_work or while hs_mutex is held).  Signal stop
> +	 * and cancel any queued timer now; cs4208_mb81_dev_free() /
> +	 * cs_remove() drain hs_detect_work synchronously.
> +	 */
> +	WRITE_ONCE(mb81->hs_stopping, true);
> +	complete_all(&mb81->hs_stop_comp);
> +	cancel_delayed_work(&mb81->hs_detect_work);
> +	return 0;
> +}

[Severity: Medium]
Can this lead to a use-after-free on jack->input_dev when
snd_jack_dev_disconnect() runs concurrently with cs4208_mb81_sync_mic_jack(=
)?

snd_jack_dev_disconnect() calls input_unregister_device(jack->input_dev)
before clearing jack->input_dev to NULL, while snd_jack_report() reads
jack->input_dev without taking jack->input_dev_lock.  Because
cs4208_mb81_dev_disconnect() returns without draining an already-running
hs_detect_work:

CPU0 (hs_detect_work)             CPU1 (snd_card_disconnect)
passes hs_stopping check
                                  cs4208_mb81_dev_disconnect()
                                    cancel_delayed_work(...)
                                  snd_jack_dev_disconnect()
                                    input_unregister_device(input_dev)
cs4208_mb81_sync_mic_jack()
  snd_jack_report(jack->jack, ...)
    input_get_device(input_dev)   <-- use-after-free
                                    jack->input_dev =3D NULL

hda_codec_driver_remove() hits the same race because
snd_hda_jack_tbl_disconnect() runs before driver->ops->remove() (cs_remove(=
))
stops hs_detect_work.

[ ... ]

> +	err =3D snd_hda_power_up(codec);
> +	mutex_lock(&mb81->hs_mutex);
> +	if (!READ_ONCE(mb81->hs_stopping) && !cs_is_shutting_down() &&
> +	    delayed_work_pending(&mb81->hs_detect_work))
> +		/* A newer debounced plug/resume re-armed the timer; keep its PM ref */
> +		goto out_unlock;
> +	/* Hand off debounce PM ref to snd_hda_power_up() above */
> +	cs4208_mb81_release_pm_locked(mb81);
> +	if (err >=3D 0 && !READ_ONCE(mb81->hs_stopping) &&
> +	    !cs_is_shutting_down()) {

[Severity: Medium]
Does an -EACCES from snd_hda_power_up() on late bind or rebind permanently
drop initial headset detection?

In hda_codec_driver_probe(), when !codec->bus->bus_probing and
codec->card->registered, snd_card_register() invokes
cs4208_mb81_dev_register() before snd_hda_codec_register() calls
pm_runtime_enable():

CPU0 (hda_codec_driver_probe)     CPU1 (hs_detect_work)
snd_card_register()
  cs4208_mb81_dev_register()
    mb81->need_boot_detect =3D false
    queue_delayed_work(..., 0)
                                  snd_hda_power_up()
                                    rpm_resume() -> -EACCES
                                  cs4208_mb81_release_pm_locked()
                                  returns without retrying  <-- lost
snd_hda_codec_register()
  pm_runtime_enable()

Because rpm_resume() returns -EACCES whenever disable_depth > 0 and
last_status !=3D RPM_ACTIVE, hs_detect_work exits without running detection=
 and
need_boot_detect is already false, leaving a plugged-in headset mic
undetected until replug or resume.

[ ... ]

> @@ -882,8 +1449,34 @@ static void cs4208_fixup_mb81(struct hda_codec *cod=
ec,

[ ... ]

> +		err =3D snd_device_new(codec->card, SNDRV_DEV_JACK, mb81,
> +				     &cs4208_mb81_dev_ops);
> +		if (err < 0)
> +			codec_warn(codec,
> +				   "Failed to add MB8,1 lifecycle device: %d\n",
> +				   err);
> +		else
> +			mb81->snd_dev_added =3D true;

[Severity: Medium]
Does ignoring a snd_device_new() failure permanently disable headset
detection and pin 0x18 jack reporting?

mb81->ready is only ever set to true in cs4208_mb81_dev_register().  If
snd_device_new() fails with -ENOMEM here, cs_build_controls() still succeed=
s,
but cs_init() and cs4208_mb81_hp_cb() will never schedule hs_detect_work or
report pin 0x18.  Registering the lifecycle device from cs_build_controls()
would allow propagating the error cleanly.

[ ... ]

> @@ -999,17 +1592,81 @@ static int cs4208_probe(struct hda_codec *codec)

[ ... ]

> +static int cs_suspend(struct hda_codec *codec)
> +{
> +	struct cs_spec *spec =3D codec->spec;
> +	struct cs4208_mb81_data *mb81 =3D spec ? spec->mb81 : NULL;
> +	bool shutting_down =3D cs_is_shutting_down();

[ ... ]

> +	mutex_lock(&mb81->hs_mutex);
> +	cancel_delayed_work(&mb81->hs_detect_work);
> +	mb81->hs_seq++;
> +	cs4208_mb81_release_pm_locked(mb81);
> +	if (shutting_down)
> +		cs4208_mb81_reset_hs_state(codec, false);
> +	mutex_unlock(&mb81->hs_mutex);
> +	return 0;
> +}

[Severity: Medium]
Can cs_suspend() race with cs_remove() and cause a use-after-free on mb81
and codec->spec?

During unbind or module removal, __device_release_driver() drops its runtime
PM reference before calling device_remove(), and hda_codec_driver_remove()
calls driver->ops->remove() before snd_hda_codec_cleanup_for_unbind()
disables runtime PM:

CPU0 (__device_release_driver)    CPU1 (pm_wq)
pm_runtime_put_sync(dev)
device_remove(dev)
  hda_codec_driver_remove()
    cs_remove()
      mutex_destroy(&hs_mutex)
      kfree(mb81)
      snd_hda_gen_remove()
                                  hda_codec_runtime_suspend()
                                    cs_suspend()
                                      mutex_lock(&mb81->hs_mutex)
                                        <-- use-after-free
    snd_hda_codec_cleanup_for_unbind()
      pm_runtime_disable()

Because runtime PM is still active while cs_remove() destroys mb81->hs_mutex
and frees mb81 and codec->spec, an autosuspend on pm_wq can dereference fre=
ed
memory and lock a destroyed mutex.

>  static void cs_remove(struct hda_codec *codec)
>  {
>  	struct cs_spec *spec =3D codec->spec;
> +	struct cs4208_mb81_data *mb81 =3D spec ? spec->mb81 : NULL;
> =20
> -	if (spec) {
> -		kfree(spec->mb81);
> +	if (mb81) {
> +		if (mb81->snd_dev_added)
> +			snd_device_free(codec->card, mb81);
> +		else
> +			cs4208_mb81_stop_detect(mb81);
> +		mutex_destroy(&mb81->hs_mutex);
> +		mutex_destroy(&mb81->gpio_mutex);
> +		kfree(mb81);
>  		spec->mb81 =3D NULL;
>  	}
>  	snd_hda_gen_remove(codec);
>  }

[Severity: Medium]
Can cs_remove() free mb81 and codec->spec while cs4208_mb81_dev_free() and
hs_detect_work are still running?

PCI controller removal (azx_remove() -> snd_card_free()) locks only the
parent PCI device, so snd_device_free_all() can run concurrently with codec
driver removal.  __snd_device_free() unlinks dev from card->devices before
invoking cs4208_mb81_dev_free():

CPU0 (azx_remove)                 CPU1 (hda_codec_driver_remove)
snd_device_free_all()
  __snd_device_free()
    list_del(&dev->list)
    cs4208_mb81_dev_free()
      cs4208_mb81_stop_detect()
                                  cs_remove()
                                    mb81->snd_dev_added is true
                                    snd_device_free() -> not found
                                    mutex_destroy(&hs_mutex)
                                    kfree(mb81)
      mutex_lock(&mb81->hs_mutex)   <-- use-after-free
      mb81->snd_dev_added =3D false   <-- use-after-free

Because snd_device_free() silently returns when look_for_dev() misses the
already-unlinked entry, cs_remove() skips cs4208_mb81_stop_detect() and fre=
es
mb81 and codec->spec while dev_free() and hs_detect_work are still using
them.  Concurrent snd_device_free() also traverses and modifies card->devic=
es
without locking against snd_device_free_all().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214233714.3039=
3-1-fourdollars@debian.org?part=3D2
