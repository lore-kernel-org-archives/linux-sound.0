Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520641;
	b=Jd2a+jllvn5eMlY8p9iTcpKrtU0ajx9ch15lnbqUQDTZnOif6Rp1ZP71BtBHYSPvi9L0
	 e4IfEG/FPfU+tCOrY0iGG5IioEZIHKJb4+xWhLokEJew2Zu8+VuA0/8AgTpGqozqVsi0J
	 /1M9fPi/WirxHXQ12pXiMvLR3VwXX+h/lWG/6xn5oFRQKK8MJ/qeogrrAnNYgNkb4Itm5
	 CE8OP2wwuDIiPqUOOBbq7vP22E1SVDsjVN4C1wj3QyR6uPingnsAQacdQjyIw+dtNQpC4
	 SePpofLRwSIgUt1N/Hrmy8XOkrgO2+47xg/sR3aSHxk2y0hBRNUS08V4d6MTSJ4ivhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520641;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0QMIcJKiKWCVt671pYfSf9vGkDqgguuCwmvBpJvgP64=;
	b=zXiH3U/BXj2BSiGq8VAfdgmMCkMODBjHGiTO52oHimolW2a/Gh3M1zNo6/o9f5Y37MDi
	 xgazzXFNfgX07yOTx1s10ZdMCJNw693eDrNoSO7asJEksJposrRShrHKXHAvPd9agqamI
	 SY24YTbR8mCzGI+rDRm2yd/1icmKmzamggsvV352aaWjNS39msoFQkEkZK5djoNHb2pkk
	 2AOlhczwsGqQXAYPMv+FLlX14tdGdauJO/oo4kznVhmVLtEO2jNa3SuDe2JiIQGVms4Nl
	 TtvSGFvrtIBQyLJpZz90sCB+TG/vGWrLBL5BBvgwAY7xkuMX62ib817GdR5dsu9Hcqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofr1HtGk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEFF606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 15:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofr1HtGk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E0B31F000D9;
	Thu, 17 Dec 2026 15:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520640;
	bh=0QMIcJKiKWCVt671pYfSf9vGkDqgguuCwmvBpJvgP64=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ofr1HtGkmMzt6QX2VY/wjgW4QDkhECnZ5XBZX9xaEY17WnBrymUYqJsEgBvV5DPDb
	 slW812252cEXOXM5vHjMTI0guxU9/dMJqfWETfq7Eu/UaTUdnvTdB0C4TcUNQYGwhV
	 wp78rOqmcsWR8qkW+pf8iZqchShFaxMGDPYcUNQRb5mGMdrZLvuOdoROqPNzn4eRNx
	 ygKzOOcybrQSLFoIKQ40gzJOn0grmmMC3IYKg6+cqTeKV7nPZjLBs3FsVAt0+wQaOh
	 7wFtCinr2oOBkl/1PFXc54vT3ByUwKh9Q3f74m3IcebqWfY1UVoP0VCjPZaQBq181D
	 aJzArqrRuOGlg==
Message-ID: <sashiko-outbox-275539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda: ensure PM runtime autosuspend is enabled on
 rebind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Crofts" <crofts@kernel.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217-sound-autosuspend-fix-v1-1-b1ff6cbdc36e@kernel.org>
References: <20261217-sound-autosuspend-fix-v1-1-b1ff6cbdc36e@kernel.org>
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
Date: Thu, 17 Dec 2026 15:17:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: hda: pm_runtime_use_autosuspend() called before
  pm_runtime_enable()
- [Medium] ALSA: hda: lockless bitfield RMW race on
  codec->use_autosuspend
- [Medium] ALSA: hda: TOCTOU race on codec->use_autosuspend during
  rebind
--

commit fa2beb4031c350276a5cdf58ace881d53a492610
Author: Joshua Crofts <crofts@kernel.org>

ALSA: hda: ensure PM runtime autosuspend is enabled on rebind

This commit tracks whether PM runtime autosuspend was enabled via
snd_hda_codec_set_power_save() in a new codec->use_autosuspend flag and
restores pm_runtime_use_autosuspend() in snd_hda_codec_register() so
autosuspend survives codec driver unbind and rebind.

> diff --git a/include/sound/hda_codec.h b/include/sound/hda_codec.h
> index c7f29ad64e02c..1a609683950cd 100644
> --- a/include/sound/hda_codec.h
> +++ b/include/sound/hda_codec.h
> @@ -253,6 +253,7 @@ struct hda_codec {
>  	unsigned int dump_coef:1; /* dump processing coefs in codec proc file */
>  	unsigned int power_save_node:1; /* advanced PM for each widget */
>  	unsigned int auto_runtime_pm:1; /* enable automatic codec runtime pm */
> +	unsigned int use_autosuspend:1; /* restore autosuspend on rebind */
>  	unsigned int force_pin_prefix:1; /* Add location prefix */
>  	unsigned int link_down_at_suspend:1; /* link down at runtime suspend */
>  	unsigned int relaxed_resume:1;	/* don't resume forcibly for jack */

[Severity: Medium]
Can lockless writes to codec->use_autosuspend corrupt neighboring bitfields
in struct hda_codec?

Writing /sys/module/snd_hda_intel/parameters/power_save reaches
snd_hda_codec_set_power_save() via param_set_xint() holding only
card_list_lock, while runtime suspend/resume and HDMI notifications update
other flags in the same 32-bit bitfield word (such as pins_shutup,
forced_resume, and acomp_requested_resume) without that lock:

CPU0                              CPU1
param_set_xint()
  ...
    snd_hda_codec_set_power_save()
                                  hda_codec_runtime_suspend()
      codec->use_autosuspend =3D 1    snd_hda_shutup_pins()
                                      codec->pins_shutup =3D 1 <-- data race

Concurrent read-modify-write updates on the shared bitfield word can
silently lose changes to use_autosuspend or neighboring flags such as
pins_shutup.  Making use_autosuspend a separate bool would avoid tearing
neighboring bitfields.

> diff --git a/sound/hda/common/codec.c b/sound/hda/common/codec.c
> index e367cc1c6e78f..296e923fa34ff 100644
> --- a/sound/hda/common/codec.c
> +++ b/sound/hda/common/codec.c
> @@ -818,6 +818,10 @@ void snd_hda_codec_register(struct hda_codec *codec)
>  		return;
>  	if (device_is_registered(hda_codec_dev(codec))) {
>  		snd_hda_codec_display_power(codec, true);
> +
> +		if (codec->use_autosuspend)
> +			pm_runtime_use_autosuspend(hda_codec_dev(codec));
> +
>  		pm_runtime_enable(hda_codec_dev(codec));
>  		/* it was powered up in snd_hda_codec_new(), now all done */
>  		snd_hda_power_down(codec);

[Severity: Medium]
Does calling pm_runtime_use_autosuspend() before pm_runtime_enable() leave
runtime_status stuck at RPM_SUSPENDED when autosuspend_delay is negative?

If userspace writes a negative value to power/autosuspend_delay_ms and then
unbinds and rebinds the codec driver, pm_runtime_reinit() sets
runtime_status to RPM_SUSPENDED and clears use_autosuspend while keeping
the negative autosuspend_delay.  On rebind, pm_runtime_use_autosuspend()
enters update_autosuspend(), increments usage_count, and calls
rpm_resume(dev, 0), which fails with -EACCES because disable_depth is still
non-zero and the error is ignored.

After pm_runtime_enable() and snd_hda_power_down(), the codec remains active
in D0 with usage_count =3D=3D 1 while runtime_status stays RPM_SUSPENDED, so
hda_codec_pm_prepare() treats it as suspended and skips system suspend via
direct-complete.  Moving pm_runtime_use_autosuspend() after
pm_runtime_enable() (and still before snd_hda_power_down()) lets
rpm_resume() succeed.

> @@ -3447,12 +3451,14 @@ void snd_hda_codec_set_power_save(struct hda_code=
c *codec, int delay)
>  		delay =3D 3000;
> =20
>  	if (delay > 0) {
> +		codec->use_autosuspend =3D 1;
>  		pm_runtime_set_autosuspend_delay(dev, delay);
>  		pm_runtime_use_autosuspend(dev);
>  		pm_runtime_allow(dev);
>  		if (!pm_runtime_suspended(dev))
>  			pm_runtime_mark_last_busy(dev);
>  	} else {
> +		codec->use_autosuspend =3D 0;
>  		pm_runtime_dont_use_autosuspend(dev);
>  		pm_runtime_forbid(dev);
>  	}

[Severity: Medium]
Can snd_hda_codec_set_power_save(codec, 0) race with
snd_hda_codec_register() and leave autosuspend enabled after power_save is
turned off?

During codec rebind, hda_codec_driver_probe() calls snd_hda_codec_register()
under device_lock(dev), while a concurrent write of 0 to the power_save
module parameter runs snd_hda_codec_set_power_save(codec, 0) under
card_list_lock only:

CPU0                              CPU1
hda_codec_driver_probe()
  snd_hda_codec_register()
    if (codec->use_autosuspend)
                                  param_set_xint()
                                    snd_hda_codec_set_power_save(codec, 0)
                                      codec->use_autosuspend =3D 0
                                      pm_runtime_dont_use_autosuspend(dev)
    pm_runtime_use_autosuspend()  <-- re-enables autosuspend

This leaves dev->power.use_autosuspend set even though codec->use_autosuspe=
nd
is 0 and power_save was disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sound-auto=
suspend-fix-v1-1-b1ff6cbdc36e@kernel.org?part=3D1
