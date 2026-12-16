Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392437;
	b=gXe+QbPvtpcyylLrEndql8LbZcSItQ6YbqtZMxHB/XoSR+JDB53/HQVs/BLKKXI2poRI
	 6O7f3e+dOVTo1mu7w6fxtA35szxyyOZgs7+dVCs1k5QkKMSKctB4+5j1QajL1cqpRXoLK
	 ZQoxmYqKWRNg0shVOF7knhHj1x5d5fDqLaNOLfRkj26ZT/oEdRlFRehGMK3dwLi62jend
	 7ASOZHj+k9NjzxZSXz22CJnhnpWSEY7fs/rl4Bfv+dO+WSVWyEgknuLqLeLUZFYi8xyRX
	 89yfzBAviSMC9wieuXzwiGDXOrqX+YzAF2dbqGDjOLm0T60ETkq6UfMsVm5Ka0g63iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GHHL7w84IDkA02yH6S/d4gyIdj6xmamX5ZpvXUzjwzA=;
	b=GUhWbcBhQPSWvsvYeP4JJDFVnWn1yhwI+xyxaOQe8zWgGBZgKb6ultHXs1G5tLerKgI0
	 MmY8USCxb0bulak7wbuLMfK+Gcl6MothaygRu6Zj8tEYM3ti6ZE3u+rppoRYEwmVrJBrs
	 YRXnv1mMbdQAh+BIpEae8sCkP9jf4fCANowmvoehkR7suZhuf8Jo7+FecVqaWtRs7cjo3
	 Ld57k7tvu4kMlWGtAL1zpGhwNTqzA8hXc73g1MNtrLd35quyM+ewCxZKNz8MLzoVsahxh
	 h7ZJJWyev0bXYebVzU3N45KpOnyOAX7vFvBqNf3lyzCfPXk7W+TqnU5GTxxuNRdOTbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONsEwn6w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE50606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONsEwn6w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D9A31F00936;
	Wed, 16 Dec 2026 03:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392437;
	bh=GHHL7w84IDkA02yH6S/d4gyIdj6xmamX5ZpvXUzjwzA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ONsEwn6ww+Lfa0WdJf2sxYeHYkxhyEtn+UhPJrJETsReE55BCalHzpD/MoYnw176Q
	 Sa/HD2m8lWFHReKeNcolyyW7t286WLk0DszfQfStG7TEfpcrRWoUdoTA3J2TACcgdb
	 5qj8VicLXsf7LVjXVI5IyNlUE9XQRwgjUsRY8p0eLekbXLjPQ3wOsYSJRgm5K7Pt/B
	 VBi/46UhLKA+hoNCVhJPKJaWNujdt3qszQEQ6+lAa/2i7L3ptCY+6e9zThcy5HPZ7v
	 W3j/4twACCFmdJPlwCJLVzhfURKASAr6UIDWmRbxs3rUzpN+bRhwTqt21ZYWhneNbc
	 YzAtWn4Vom7kg==
Message-ID: <sashiko-outbox-272004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 12/13] ALSA: jockey3: Keep the card across a device
 reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216031214.1454822-13-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
 <20261216031214.1454822-13-fvdpol@gmail.com>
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
Date: Wed, 16 Dec 2026 03:40:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: jockey3: post-reset rate failure leaves open PCM
  streams at wrong rate
- [Medium] ALSA: jockey3: jockey3_post_reset() swallows partial URB
  start failures
- [Low] ALSA: jockey3: jockey3_bring_up() misses USB_STATE_SUSPENDED
  after reset
--

commit ded3b9d16b2bd2e8e5ea95761d497082011927b4
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Keep the card across a device reset

This commit adds pre_reset and post_reset USB driver callbacks so the
driver stays bound across an external device reset, stopping URBs and
reporting xrun before the reset and re-initializing the device afterward.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index 3e18eb05c9069..6424f04fff6ad 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> @@ -2814,6 +2814,55 @@ static int jockey3_reset_resume(struct usb_interfa=
ce *intf)

[ ... ]

> +static int jockey3_post_reset(struct usb_interface *intf)
> +{
> +	struct jockey3_chip *chip =3D usb_get_intfdata(intf);
> +	int ret;
> +
> +	if (chip && intf =3D=3D chip->intf0) {
> +		scoped_guard(mutex, &chip->rate_mutex)
> +			ret =3D jockey3_bring_up(chip, true);

[Severity: Low]
Can jockey3_post_reset() invoke jockey3_bring_up() while chip->dev->state
is USB_STATE_SUSPENDED?

If a prior system resume failed at pm_runtime_resume_and_get() in
usb_port_resume(), the device stays bound in USB_STATE_SUSPENDED with
RPM_ACTIVE.  A later USBDEVFS_RESET fails in usb_reset_and_verify_device()
with -EINVAL without disconnecting, and usb_reset_device() still runs this.

Because jockey3_bring_up() and jockey3_stall_work() only check
USB_STATE_NOTATTACHED, bring-up runs EP0 transfers (failing with
-EHOSTUNREACH in usb_set_interface()), submits URBs on the suspended
device, and leaves stall_work polling every second.

Bailing out when chip->dev->state !=3D USB_STATE_CONFIGURED would avoid thi=
s.

> +		if (ret && !jockey3_err_device_gone(ret))
> +			dev_err(&intf->dev, "Could not bring the device up after a reset: %d\=
n",
> +				ret);
> +	}
> +
> +	/* Never non-zero: that would have the USB core rebind the interface */
> +	return 0;
> +}

[Severity: Medium]
Does returning 0 after a jockey3_set_rate() failure leave already-open PCM
streams running at the wrong sample rate?

After a reset, jockey3_initialize_ploytec() starts streaming at 44100 Hz.
If jockey3_set_rate() then fails, jockey3_bring_up() still starts the URBs
with chip->rate_valid false, so URBs complete normally and stall_work
never marks the streams stalled.

ALSA xrun recovery calls prepare() and trigger() without hw_params(), and
neither jockey3_pcm_prepare() nor jockey3_pcm_trigger() checks
chip->rate_valid.  Open streams configured for another rate silently
resume at 44100 Hz while ALSA and midi_rate_divisor assume current_rate.

Also, jockey3_bring_up(chip, true) tries jockey3_initialize_ploytec() only
once without jockey3_initialize()'s retry loop for transient EP0 refusals.
If ploytec_initialize_device() fails in usb_set_interface(), returning 0
suppresses USB core rebind while the host endpoints remain disabled.

[Severity: Medium]
What happens if jockey3_start_urbs() fails to submit chip->midi_in_urb or
some of the PCM URBs during jockey3_post_reset()?

Returning 0 keeps the driver bound with MIDI IN permanently dead or the
PCM URB rings permanently at reduced depth.  Only completion handlers
resubmit URBs, and jockey3_stall_work() only checks that playback and
capture each complete at least one URB per second.

Neither MIDI-only users nor PCM streams recovering from xrun via
snd_pcm_prepare() re-invoke jockey3_start_urbs(), so the partial failure
is never recovered while the device remains bound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031214.1454=
822-1-fvdpol@gmail.com?part=3D12
