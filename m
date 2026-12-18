Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607886;
	b=rFQ+IdlsfEVcnq7u0xD/8Q5U4QOQIc3ZQxbnXHJU5OuLgK7uq4RHZRU94A7zmiFURiY0
	 9AA4Ytes3usBZVHeW/tJD4lA0XhxrAcCfTVaQLGtv1DtHEvWwjzBC6YUK3MDkFkKOiPkB
	 uLq7gLzl6VgNi3kJynaIEKXBCBXGIkCFBKF7s+oaFsAsEBjCM90vt2xxdTOhskX1YLKIa
	 nDKWnkpwecO+vSXNczfxnPdL6sdtRdo+kFMMHTl2XobcZTDVM7qiJLTqZ0epaZGyteoGl
	 vmtx45q+nNZxVRsmoBckR/eMhlYZqdpcBdSwZWytAEeUx/wf6ZyHTwNtS5zn4+4FIgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fVp6pBibsatjjLUsxyyCUAOF9+UbYVVStkX9dYhB6h0=;
	b=i4i6efvxsoCmBbVIe8bdb/iRGotVxod16pbs10wDnBBxvAXI+7G0ScEHBQiNdKjGSFZm
	 KVO+ftc5gBJeTu+yMtbDwM38m75GWz7HSUP9Y9AfKsf2SjvMxVlXxgKLH7cHebi3cNm96
	 f+cHSX6zwfPQwNcTCWEGkcGuJK8rIlKXKABHFP1JhbSKadqG4m6u246G/CZYvLCFv8RSZ
	 KHiQIDR9vz2uEhsPmKoa24CovcrWBDA/Dx3aJsXuGKldOrf/vkxBn3gUgl8BSWnaDTliz
	 DB5+JbzrigIo++3pqlhRISVvSAm0xVagsJ0WKr6cgNFeIPuF8GKmD+mo4qxnqtWUeRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jV63e/n5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83105606A334
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 15:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jV63e/n5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 376351F000DB;
	Fri, 18 Dec 2026 15:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607886;
	bh=fVp6pBibsatjjLUsxyyCUAOF9+UbYVVStkX9dYhB6h0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jV63e/n5ojzFNUMuAEzG6bGSs+FYblxfFCkrvMFjdn9++5P8DAAtkErT0y1EnujFt
	 PU6rQahgCnAyYE962PQJ5Zj0u1BDR6FE3sgPjiqGM+29waeXN1OSLHY0KxCzp/nPh3
	 P3dW6pVD4Np+dg3r1bFVMTIiSvFwIsk73a8208S/ZC2zv/aXOWNKsTz/p9GG5SowJD
	 TanlkKqn59ezAQZ08CpMToX/rAkcYNqPrWooMIEhZVGfK5/upo7XHj2QsiS5FPZWid
	 HHHEKkPOhHbzYB3MNDE4bXXgqT2N95o36oxbC8SxKJskWgyMKuQYdWJlcBrx+ebS1w
	 rbi4348Rl67hA==
Message-ID: <sashiko-outbox-278027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] ALSA: hda/cs420x: Support headset mic type
 detection on MacBook8,1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shih-Yuan Lee" <fourdollars@debian.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261218151231.8617-3-fourdollars@debian.org>
References: <20261218151231.8617-1-fourdollars@debian.org>
 <20261218151231.8617-3-fourdollars@debian.org>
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
Date: Fri, 18 Dec 2026 15:31:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: hda/cs420x: UAF of mb81 in cs_suspend()/cs_init() vs
  cs_remove()
- [Medium] ALSA: hda/cs420x: UAF on jack->input_dev and snd_jack during
  jack teardown
- [Medium] ALSA: hda/cs420x: data race on pin 0x18 hda_jack_tbl with
  jack polling
--

commit 591181133e3379e26168e8646982b78ed19f364c
Author: Shih-Yuan Lee <fourdollars@debian.org>

ALSA: hda/cs420x: Support headset mic type detection on MacBook8,1

This commit adds headset microphone type detection (CTIA, OMTP, and
3-pole headphone) and jack reporting for the CS4208 codec on MacBook8,1,
using an asynchronous debounced work item and runtime PM callbacks.

> diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus/c=
s420x.c
> index f515b5f5a6532..8d567123be0e6 100644
> --- a/sound/hda/codecs/cirrus/cs420x.c
> +++ b/sound/hda/codecs/cirrus/cs420x.c

[ ... ]

> @@ -278,6 +320,366 @@ static const struct hda_verb cs4208_mb81_coef_verbs=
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
Can concurrent jack polling or unsol reporting race on pin 0x18's
jack->pin_sense and jack->jack_dirty here?

Neither hda_jackpoll_work() nor snd_hda_jack_report_sync() acquires
mb81->hs_mutex, and jack_dirty shares a non-atomic unsigned int bitfield
with jack_detect and phantom_jack in struct hda_jack_tbl.  When
codec->jackpoll_interval is non-zero and a 4-pole headset is detected,
hda_jackpoll_work() can interleave as follows:

CPU0 (hs_detect_work)                 CPU1 (hda_jackpoll_work)
cs4208_mb81_sync_mic_jack()
  jack->pin_sense =3D AC_PINSENSE_PRESENCE
  jack->jack_dirty =3D 0
                                      snd_hda_jack_set_dirty_all()
                                        jack->jack_dirty =3D 1
  snd_hda_gen_mic_autoswitch()
    jack_detect_update()
      reads hw pin sense 0
      jack->pin_sense =3D 0
      jack->jack_dirty =3D 0
      selects Internal Mic            <-- capture stuck on Internal Mic
  snd_jack_report(..., jack->type)
                                      snd_hda_jack_poll_all()
                                        sees !jack->jack_dirty, skips

Because pin 0x18 has no mechanical jack-sense switch, every subsequent
poll tick sees old_sense =3D=3D 0 matching the hardware pin sense of 0 and
skips cs4208_mb81_mic_autoswitch(), leaving capture permanently routed to
Internal Mic while userspace sees Headset Mic plugged.

[ ... ]

> +static void cs4208_mb81_hs_detect_work(struct work_struct *work)
> +{

[ ... ]

> +		report =3D cs4208_mb81_hs_detect_locked(codec, hp_present, seq);
> +		if (report && !cs4208_mb81_is_stopping(mb81))
> +			cs4208_mb81_sync_mic_jack(codec, true);
> +	}
> +out_unlock:
> +	mutex_unlock(&mb81->hs_mutex);
> +	atomic_dec(&mb81->hs_detecting);
> +	snd_hda_power_down(codec);
> +}

[Severity: Medium]
Can this call snd_jack_report() on a freed jack->input_dev or struct
snd_jack during codec teardown?

During unbind or module unload, hda_codec_driver_remove() disconnects all
codec jacks before calling cs_remove() to stop hs_detect_work, while
hs_stopping is still false and card->shutdown is 0:

CPU0 (unbind / rmmod)                 CPU1 (hs_detect_work)
hda_codec_driver_remove()
  snd_hda_jack_tbl_disconnect()
    snd_jack_dev_disconnect()
      input_unregister_device(...)
                                      cs4208_mb81_sync_mic_jack()
                                        snd_jack_report(jack->jack, ...)
                                          input_get_device(jack->input_dev)
                                            <-- use-after-free
      jack->input_dev =3D NULL
  ...
  cs_remove()
    cs4208_mb81_stop_detect()

snd_jack_report() reads jack->input_dev without holding
jack->input_dev_lock, so this can hit a use-after-free on jack->input_dev.
On card teardown via snd_card_free(), snd_device_free_all() also frees
SNDRV_DEV_JACK (struct snd_jack) before SNDRV_DEV_CODEC runs cs_remove(),
leaving a TOCTOU window after cs4208_mb81_is_stopping().

[ ... ]

> @@ -1001,17 +1546,78 @@ static int cs4208_probe(struct hda_codec *codec)
>  	return 0;
>  }
> =20
> +static int cs_suspend(struct hda_codec *codec)
> +{
> +	struct cs_spec *spec =3D codec->spec;
> +	struct cs4208_mb81_data *mb81 =3D spec ? spec->mb81 : NULL;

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
> +
>  static void cs_remove(struct hda_codec *codec)
>  {
>  	struct cs_spec *spec =3D codec->spec;
> +	struct cs4208_mb81_data *mb81 =3D spec ? spec->mb81 : NULL;
> =20
> -	if (spec) {
> -		kfree(spec->mb81);
> +	if (mb81) {
> +		cs4208_mb81_stop_detect(mb81);
> +		mutex_destroy(&mb81->hs_mutex);
> +		mutex_destroy(&mb81->gpio_mutex);
> +		kfree(mb81);
>  		spec->mb81 =3D NULL;
>  	}
>  	snd_hda_gen_remove(codec);
>  }

[Severity: Medium]
Can cs_suspend() dereference a freed mb81 or lock a destroyed
mb81->hs_mutex while cs_remove() is running?

__device_release_driver() drops its runtime PM reference via
pm_runtime_put_sync() before calling device_remove(), and
hda_codec_driver_remove() calls cs_remove() before
snd_hda_codec_cleanup_for_unbind() disables runtime PM:

CPU0 (unbind / rmmod)                 CPU1 (pm_wq)
__device_release_driver()
  pm_runtime_put_sync(dev)
  hda_codec_driver_remove()
    cs_remove()
      cs4208_mb81_stop_detect()
        pm_runtime_put_autosuspend()
                                      hda_codec_runtime_suspend()
                                        cs_suspend()
                                          mb81 =3D spec->mb81
      mutex_destroy(&mb81->hs_mutex)
      kfree(mb81)
      spec->mb81 =3D NULL
      snd_hda_gen_remove()
                                          mutex_lock(&mb81->hs_mutex)
                                            <-- use-after-free
    snd_hda_codec_cleanup_for_unbind()
      pm_runtime_disable()

Because hda_codec_runtime_suspend() runs cs_suspend() without device_lock
or codec_bind_lock, it can access freed mb81 (or codec->spec) and lock
the destroyed hs_mutex concurrently with cs_remove().  In the same window,
a runtime resume invoking cs_init() can likewise dereference freed mb81.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218151231.8617=
-1-fourdollars@debian.org?part=3D2
