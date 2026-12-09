Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841182;
	b=JWwvspWB6gH6QaXJ23rrDy9z+9UL6dGRYS07jyNXj1cjrpWJLBqQJrb2cnYw/g6X2tBI
	 RJENY1vtofrCueSDzXnB2gR+rYK2xy2qExqmT+iemtAb7ZWpbAPL2dEUjsLnNRTrbFM3V
	 m59pv3BYnkcT39jhV9l4pWktJXvnazgijr64F2pelLyG3mKIquRuomEaYbiuMzfkuPYbx
	 zMpIOc1fgdJxmSg02IIWaIVSMfeF+m9ZVywr1YO5C6Z2CHrYsXTYHP9HZ/1gH62laBgXg
	 h+54X0inI1HXzm/jQth6ZLH4C1IB2xbZz9VYLFX7cGUpnCeDfZOGUpyTDem2YwnJZLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841182;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+Ds0BQWLEEg5TEVYongIsN57v/n9qKrEmGcf+xEOlpQ=;
	b=LE1yqwY0g+6lgc7bS1CRAG64BWC57dtVvrjHCJkXWxvq536l+FvzwVZ3p8XdtJGroMHn
	 USH+vPnoiK8/bCuHqF3bXZXJBbarxEvWX0lKAuT5odzzjnxrLzZz0IibSL5Ybtv/kLIGD
	 sCOtrb0HyM1y1jLJbH+GPd29sw+KSdzFeTAflx5ohto9oU1GKXSfe1mgeFKx2P0/UsngZ
	 92hnrADK2DM21rm7l5lst3AR27iJZzF/u7TuhrrHqd9JF4/nNzB+oENCBSQGh5N0MngFS
	 T8rYM3cis5DPja3u8JvqVKKwZwH4Iu0Rum4D9topOT7VgCHyMtwLHutFlhij+9DbWWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3Z4ZDa0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C63606A68C;
	Wed,  9 Dec 2026 18:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3Z4ZDa0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1074D1F00A1F;
	Wed,  9 Dec 2026 18:33:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841182;
	bh=+Ds0BQWLEEg5TEVYongIsN57v/n9qKrEmGcf+xEOlpQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o3Z4ZDa0+TW26uHemIqH70oKAoCb2WUleCPUp8BX3sL0YhHWAyOEeVuCjpfNEJ9IE
	 19E3DuPFs+hlQOsMJSZas6UfGF9JGlxihWbN444aBJ8Ks9QLgC9XStHdhPYxnmgx0e
	 HORmWo8rR6aqjGWv2ATWOlpyU8TL5RsoB0UIE314QKmhAyzX1LYKFaexDeI65xircy
	 YiR/Db5q9nfh6WaR7oP+r5sc9CtONadyJ74D/tc8XfFs/OvkySl49NaP9CeZ8mAKru
	 TPMeMpJcWQxsf9/yd0wwojyI2Q2mqaNjQWxAiFuYrxhvv81+miWpAAK8i3kRpWp3ed
	 ebFdzsEnq/oyw==
Message-ID: <sashiko-outbox-259371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 8/8] Documentation: sound: add the Babyface Pro
 proprietary-mode design doc
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <ismail@ismailbahloul.com>, linux-sound@vger.kernel.org
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209172901.61994-9-ismail@ismailbahloul.com>
References: <20261209172901.61994-1-ismail@ismailbahloul.com>
 <20261209172901.61994-9-ismail@ismailbahloul.com>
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
Date: Wed, 09 Dec 2026 18:33:01 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Low] Documentation: sound: broken section ref and probe restore
  inaccuracy
- [Low] Documentation: sound: false claim that URB handlers read
  appl_ptr
- [Low] Documentation: sound: URB sizing omits default 1.5-period split
  and floor
- [Low] Documentation: sound: false claim PipeWire detaches driver via
  usbfs/libusb
- [Low] Documentation: sound: mischaracterizes snd-usb-caiaq transport
  and vendor
- [Low] Documentation: sound: false claim class-compliant mode has no
  mixer quirk
- [Low] Documentation: sound: OUT-wheel description contradicts hardware
  smoothing
- [Low] ALSA: babyfacepro: missing MAINTAINERS entry for
  babyface-pro.rst
--

commit a767d812eba2261ebc5f0972125d2d2512b53b20
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

Documentation: sound: add the Babyface Pro proprietary-mode design doc

This commit adds design documentation for the snd-usb-babyface-pro
driver in Documentation/sound/cards/babyface-pro.rst and links it from
Documentation/sound/cards/index.rst.

> diff --git a/Documentation/sound/cards/babyface-pro.rst b/Documentation/s=
ound/cards/babyface-pro.rst
> new file mode 100644
> index 0000000000000..2b79a52d963e1
> --- /dev/null
> +++ b/Documentation/sound/cards/babyface-pro.rst
> @@ -0,0 +1,218 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +RME Babyface Pro / Pro FS (snd-usb-babyface-pro)
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

[Severity: Low]
Should this commit also add F: Documentation/sound/cards/babyface-pro.rst
to the Babyface Pro entry in MAINTAINERS added earlier in commit
"ALSA: usb: add RME Babyface Pro driver core (probe, PCM stream)"?
Without it, get_maintainer.pl will not route patches to this document to
the driver maintainer.

[ ... ]

> +it; the driver is standalone, modelled on ``snd-usb-caiaq`` (another
> +interrupt-streaming RME/NI-style device).

[Severity: Low]
Is this description of snd-usb-caiaq accurate?  In
sound/usb/caiaq/audio.c:alloc_urbs(), snd-usb-caiaq streams PCM over
isochronous endpoints via usb_sndisocpipe() and usb_rcvisocpipe(), not
interrupt endpoints, and sound/usb/caiaq/device.c only matches Native
Instruments devices (USB_VID_NATIVEINSTRUMENTS), not RME hardware.

> +Why interrupt endpoints and not isochronous is a hardware/firmware
> +choice on RME's side, not something this driver can change - the
> +class-compliant mode already exists on the same device for users who
> +want a fully standard, quirk-free path with a subset of the
> +functionality (no mixer, no front panel).  This driver is for users
> +who want the full mixer, routing matrix, and hardware DSP EQ that
> +only the proprietary mode exposes.

[Severity: Low]
Does this contradict the existing class-compliant Babyface Pro FS quirk
in snd-usb-audio?  In sound/usb/mixer_quirks.c,
snd_bbfpro_controls_create() already exposes the 12x12 input and PCM
crosspoint routing matrix, Main-Out volumes, mic/line gains, and switches
for USB ID 2a39:3fb0, so class-compliant mode is neither quirk-free nor
mixer-less and the routing matrix is not exclusive to proprietary mode.

[ ... ]

> +* A full reset of the device's registers - which the cold init at
> +  probe and at resume does - has to be followed by replaying the
> +  *entire* cached state back, in the right order, or the card comes
> +  back silent or at the wrong levels.  This is what
> +  ``babyface_restore_state()`` and ``bf_state_apply_flags()`` do (see
> +  "Mixer-state persistence" below).

[Severity: Low]
Does probe actually replay cached state via babyface_restore_state()?  In
sound/usb/babyfacepro/babyfacepro.c, babyface_restore_state() is only
called from bf_resume_locked() on resume (along with
bf_state_apply_flags() and bf_eq_reupload()), whereas babyface_probe()
writes factory defaults via babyface_write_default_mixer(),
bf_state_apply_flags(), and bf_eq_reupload() and leaves saved user
settings to alsactl.

Also, there is no "Mixer-state persistence" section in this document; the
section below is titled "Mixer state across re-probes and resume".

[ ... ]

> +``hw_params`` splits the period into the fewest URBs of at most
> +``frames_per_urb`` frames, each a whole number of the device's IN
> +packets, and keeps two periods' worth in flight (at most ``nurbs``).

[Severity: Low]
Does this match the default urb_split=3D0 behavior in bf_urb_frames() and
babyface_pcm_hw_params()?  For common 128- and 256-frame periods (for
example at 44.1/48 kHz), bf_split_period() returns true, halving the URB
size into two URBs per period and decrementing the queued URB count so
that 3 URBs (1.5 periods) stay in flight rather than two periods' worth.

bf_urb_frames() also clamps the URB size against a lower bound of
urb_frames_min rounded up to whole IN packets.

> +The URB handlers copy to and from the ring the core allocates and take
> +the application's position from the shared control page, so the ring can
> +also be mapped by the application, which JACK requires.

[Severity: Low]
Do the URB handlers actually read the application's position from the
shared control page?  Neither babyface_capture_copy() nor
babyface_playback_copy() reads rt->control->appl_ptr; both copy
unconditionally at chip->hw_ptr[dir] % buf_frames and advance hw_ptr by
the full URB frame count, as the next paragraph notes.

[ ... ]

> +A userspace client can claim the proprietary interface directly via
> +``usbfs`` (``USBDEVFS_DISCONNECT_CLAIM``) - both PipeWire grabbing the
> +device for a sink and the project's own TuxMix userspace daemon do
> +this via libusb.  That detaches the kernel driver and the ALSA card
> +disappears for the duration; when the client releases the interface,
> +the driver re-probes.

[Severity: Low]
Does PipeWire really detach the kernel driver via libusb and
USBDEVFS_DISCONNECT_CLAIM when grabbing the device for a sink?  PipeWire
opens the ALSA PCM and control devices provided by this driver; detaching
the kernel driver removes the ALSA card rather than giving PipeWire a
sink.

[ ... ]

> +The front panel (IN/OUT/SET/MIX/SELECT/DIM buttons, the rotary
> +wheel) has no on-device intelligence of its own for turning a wheel
> +click into a mixer change - on Windows/Mac, RME's TotalMix
> +application polls the same 0x17 status register this driver polls,
> +decodes button/wheel deltas, and performs the resulting mixer writes
> +itself.  Standalone (no host software) mode exists on the hardware,
> +but the proprietary USB mode this driver targets always has a host
> +attached, so this driver has to do what TotalMix does: poll 0x17 on
> +a delayed work item (``panel_poll_ms`` module parameter, default
> +20 ms to match TotalMix's own ~50 Hz), decode the button flash and
> +signed wheel delta, and apply the resulting change (an output level
> +step, a preamp gain step, a monitoring level step, a phantom toggle)
> +exactly like the corresponding ALSA control's ``.put`` would.

[Severity: Low]
Does this contradict how the OUT wheel works in
sound/usb/babyfacepro/babyfacepro-ctl.c?  The firmware autonomously moves
an analog output's level on wheel clicks with ~12 ms smoothing (and even
raises a muted analog output unless bf_panel_remute() re-mutes it).  To
avoid zipper noise, bf_panel_out_wheel() does not apply the step like
bf_master_put() would: it writes only the 16-bit master register while
turning and defers the 8-bit master write until 150 ms after the wheel
comes to rest in bf_panel_out_resync().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209172901.6199=
4-1-ismail@ismailbahloul.com?part=3D8
