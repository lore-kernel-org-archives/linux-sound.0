Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273908;
	b=G+gX2zZlurPBsBePxKEfewaCBad2rROBKZF1UbnVXzBKCJYJervE3rihFEktc3hCy8ja
	 DfFFlvfzYVe3kYH48j0yNeZY5o7Lf8g3OVBn4pqu+fddYEVuOMSN+QaozrgN5ACgAOQp9
	 1PxjnKs1Osx3jxXh/B1+RBITzENg3S6IeML+12lzY9Nd6wn/o+A8Wc/9RZnWSdlKZzVQy
	 pbaf4WVtjUAQw4wL+lTiLrUqFRlBehyLLJfOM+y6hJ0E1BqdXtLb+LCpIwKjlJdYilTI5
	 V92+XzUCjsTj04I5pKOjZs9gt8V5893HQbczi9vnQF/Lmi54Okm208gKH/tCGvwswPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273908;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yGx8aZO0Poks5qbIIv1bFqJat10RB7iBX5tdEP0rADE=;
	b=d+y17y9sYoDBV1Pe1Q9oeYoCiyfnTfKdwiS2yOZJMukCazYfrZ9Q+N4QjzP6uLvcOV7a
	 QXEPFRyKlVtbxDPkLvAcijtq3pBy2Fj6OTKz6d2RTqAPYwKb68eBkhDjEiqSmm/U7iWhb
	 QKfovIjC+kMMq5n6hsqLSyGdsqXZ5haKxPEfz4SFMc1P1kkWInOMpp7DsWExLjiB9mn+G
	 y/6ll/rIFFhI/fgWRvEw/Q7f15gMH3PvssoHbFOco1S2MMl/xJiVenjSJXT7aDdJ7UZGS
	 ZaTQCb70kKn6UGYy7c+SxsoW8xd+OEoPsnSSAKZSM0UufteDTM7WPUdUtzM9CblSQ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLorwhfB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B94606A326
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLorwhfB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843BF1F00936;
	Mon, 14 Dec 2026 18:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273908;
	bh=yGx8aZO0Poks5qbIIv1bFqJat10RB7iBX5tdEP0rADE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XLorwhfBT1Ftb45m3JcltXOA5E4ULNr9uFveE9tC39dsAMLYFBNFahjm7C5a+uZxo
	 H9bTL4INHgSp1Qq9GhO2JDE8Y5AGF7jIvFeKmkpiEmgqsqg8Tb60Fc/NEZ6Ryam0GC
	 6VsNTA3zbuWI78mw+cSEPcBEhRPB2Y+QGTePBQlanfyZo535Gzclac7AvjjJaJntem
	 V3Lrehj3ImdyiIkBs7qCbUnd9priRM/Vwwf0dUSNRa8Ny8t250lveolnsFORbWQj4A
	 9sMCicARQxa7V01IlLykEeF6tXJ7p0VDuTIz5of0jIkRCVeLhW/1yPe/ZGbZd8Nri2
	 4TZogNDRSgR/A==
Message-ID: <sashiko-outbox-269286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 12/13] ALSA: jockey3: Keep the card across a device
 reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214182100.412414-13-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
 <20261214182100.412414-13-fvdpol@gmail.com>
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
Date: Mon, 14 Dec 2026 18:45:08 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: jockey3: jockey3_pre_reset() reports XRUN before
  stopping URBs and ungated PCM restart
- [Medium] ALSA: jockey3: jockey3_post_reset() swallows bring-up errors
  and leaves stale rate or broken rings
- [Low] ALSA: jockey3: jockey3_post_reset() runs bring-up and arms
  stall_work on suspended device
--

commit 6d79e98f3a4b1cd263bb260d5b02f4bde775e1da
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Keep the card across a device reset

This commit adds pre_reset and post_reset callbacks to the Reloop Jockey 3
USB audio driver so the USB core keeps the driver bound and the ALSA card
alive across an external device reset.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index 5a889c44f90f0..6fa7e73a0c9ac 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> @@ -2756,6 +2756,50 @@ static int jockey3_reset_resume(struct usb_interfa=
ce *intf)
>  	return 0;
>  }
> =20
> +/*
> + * A reset of the device, which this driver never starts itself: usbfs
> + * USBDEVFS_RESET, say, or another driver on the same device. With these=
 two
> + * callbacks the USB core keeps the driver bound across it; without them=
 it
> + * would unbind and probe again, and the card would go away under its us=
ers.
> + *
> + * rate_mutex is taken and released within each callback rather than held
> + * across the reset. The USB core calls post_reset() only for an interfa=
ce
> + * that is still bound, so a lock handed over from pre_reset() could be =
left
> + * held for good. In between, the resetting thread holds the USB device =
lock,
> + * which keeps jockey3_pcm_hw_params() off the hardware.
> + */
> +static int jockey3_pre_reset(struct usb_interface *intf)
> +{
> +	struct jockey3_chip *chip =3D usb_get_intfdata(intf);
> +
> +	if (chip && intf =3D=3D chip->intf0) {
> +		/* Running streams lose their place; tell them before the gap */
> +		jockey3_report_xrun(&chip->playback);
> +		jockey3_report_xrun(&chip->capture);
> +
> +		scoped_guard(mutex, &chip->rate_mutex)
> +			jockey3_stop_urbs(chip);
> +	}
> +	return 0;
> +}

[Severity: Medium]
Can userspace immediately recover from the xrun and restart the PCM stream
before the URBs are stopped or while the device is mid-reset?

Unlike jockey3_suspend(), which transitions the card to
SNDRV_CTL_POWER_D3hot so ALSA holds PCM ioctls in snd_power_wait(),
jockey3_pre_reset() leaves the card in SNDRV_CTL_POWER_D0 with no reset
gate.  Standard xrun recovery calls jockey3_pcm_prepare() and
jockey3_pcm_trigger(SNDRV_PCM_TRIGGER_START), neither of which takes
rate_mutex or checks urb_stream->stopping:

CPU0 (reset)                      CPU1 (ALSA client)
jockey3_pre_reset()
  jockey3_report_xrun()
    snd_pcm_stop_xrun()
                                  SNDRV_PCM_IOCTL_PREPARE
                                    jockey3_pcm_prepare()
                                  SNDRV_PCM_IOCTL_START
                                    jockey3_pcm_trigger(START)
                                      running =3D true  <-- restarts stream
  jockey3_stop_urbs()
    cancel_delayed_work_sync()
    usb_kill_anchored_urbs()      <-- kills URBs under running stream

Even if jockey3_stop_urbs() finishes first, userspace can still prepare
and start the stream during the reset gap before jockey3_post_reset()
completes, leaving the stream running with no URBs in flight and
stall_work cancelled.  That causes silently dropped frames when URBs
restart without another xrun, or leaves the stream stuck in running state
until disconnect if the reset fails.

Gating prepare and trigger across the reset (or using the card power state
as jockey3_suspend() does) and reporting xrun after jockey3_stop_urbs()
would close both windows.

> +
> +static int jockey3_post_reset(struct usb_interface *intf)
> +{
> +	struct jockey3_chip *chip =3D usb_get_intfdata(intf);
> +	int ret;
> +
> +	if (chip && intf =3D=3D chip->intf0) {
> +		scoped_guard(mutex, &chip->rate_mutex)
> +			ret =3D jockey3_bring_up(chip, true);
> +		if (ret && !jockey3_err_device_gone(ret))
> +			dev_err(&intf->dev, "Could not bring the device up after a reset: %d\=
n",
> +				ret);
> +	}

[Severity: Low]
Can jockey3_post_reset() run bring-up and arm stall_work while the device
is still suspended?

When usb_reset_and_verify_device() aborts a reset because
udev->state =3D=3D USB_STATE_SUSPENDED, it returns -EINVAL without changing
udev->state to USB_STATE_NOTATTACHED, and usb_reset_device() still invokes
post_reset().  Because jockey3_bring_up() checks only USB_STATE_NOTATTACHED,
it runs EP0 transfers, submits all URBs (logging repeated -EHOSTUNREACH
errors), and schedules chip->stall_work.  jockey3_stall_work() also checks
only USB_STATE_NOTATTACHED, so it keeps firing every second while the
device remains suspended and marks streams stalled.

Checking chip->dev->state !=3D USB_STATE_CONFIGURED in jockey3_bring_up()
would avoid bringing up a suspended device.

> +
> +	/* Never non-zero: that would have the USB core rebind the interface */
> +	return 0;
> +}

[Severity: Medium]
Should jockey3_post_reset() really swallow all bring-up errors and return 0?

Unlike jockey3_initialize() at probe, which retries transient EP0 refusals
up to 10 times, jockey3_bring_up() attempts jockey3_initialize_ploytec()
only once.  If initialization succeeds (leaving the hardware at its
post-reset default 44100 Hz) and jockey3_set_rate() then fails,
jockey3_bring_up() still calls jockey3_start_urbs() without updating
chip->current_rate.  Because URBs keep completing, jockey3_stall_work()
does not notice, and later jockey3_pcm_change_rate() calls for the stale
chip->current_rate return early without reprogramming the hardware.

Returning 0 also prevents the USB core from rebinding the interface when
altsetting activation leaves endpoints disabled or jockey3_start_urbs()
partially fails, leaving a permanently depleted URB ring or dead MIDI
input for the lifetime of the binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182100.4124=
14-1-fvdpol@gmail.com?part=3D12
