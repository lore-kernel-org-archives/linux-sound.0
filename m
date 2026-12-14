Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273661;
	b=MEOFxboDvOZobUCEYEU4PzInnjIGTFJhlv/XAinXk5F8TqI2mNtqjqnKAyZt/pmU8vi3
	 KyJQvcHlHg5DCiXDne5qNiaLQ1VuJHx6/ShfxdkE7G0xrn6TB7X0wCCJhEvnG4RAXPnWU
	 KcPJZHeWk08pMlcjEF+RyCjNunLFDT0o8eCkUiIaBDPXwaUYyRSfQ0hap/EjShPZCt1Mo
	 +Vt26c/Ew1Fg15WKmFTf4AsTf2oPj3WUIKl7tXCJ5Vcoihch7VK6bUD+MMnU7mUxj70Qo
	 y1nGhIsalRZYLn+5k6HHg/GT4wHigifaGmtmGtcUnRdMKByvD7H5Nfj3PaO9c44HEow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+OH9HX5bGFHvVS++xGFjsR/hkHbJIAeFNJlildpMl1k=;
	b=0kYKyTheukFG2cn+ZRNtG4sBOYDaKO7Op+ImHTE+Pc0/+8TzHBtOTZNjRgsUwr75+y98
	 sqYsxHoDpUSDMOI4HFfB36maJB7IBpf4ZSQxk/Zq5RtjKg07qRwZqbFhCFy5da7uCulQM
	 HoqWVPSjNL6FdVU+1Z/66JKYsFBfOXsJC8ldtKYMDKiVTOerk39xB0RoFI9Fv2zm1+dY2
	 U4CiakkEzzW70HS+/c38UhbHNc0HvMubUkxwbT/gx5xc7GZw/wJS/QRc+oI9EnhV8fjQ2
	 PzMJjlU8k/V4CrfhlAH+SHpIZXlmM4SVe/x2RBxhHAO8HWFNOT9jto80g8dgjWvG9tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwE2t7CU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79693606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwE2t7CU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 411CA1F01565;
	Mon, 14 Dec 2026 18:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273661;
	bh=+OH9HX5bGFHvVS++xGFjsR/hkHbJIAeFNJlildpMl1k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JwE2t7CUrTt1uUUtWh6DxsF066hShKYZkG9fk/PBP8AHCvhi/F7yLdFtwogkxFr0z
	 TkJtFyGzs+IqTjWSZlY3Zdjo3Z4ncmA9mXqwuk30CEE0NoogOX+QFm+tbRRJ/5MUZ9
	 0sJQpU3kk19KouM8pBoRHIPetRApN8BBUBeihlECNmTUNfRSzdHFMnzm1MHp9AUzUn
	 U2sOpzwBE9ktid1ItJBLeBS+u678/ZjP5Bntf1cHg/xSltEnE7TEuWT7jdKVR3oHT2
	 smtiKgpPMCDPU8LRIGtgHwPFkNn0ys5sUpOX9dhdDYG1gk48vKELov+akKnN+Mr1wf
	 MLeadl/MYKmvg==
Message-ID: <sashiko-outbox-269274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 02/13] ALSA: jockey3: Start the bulk streams
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214182100.412414-3-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
 <20261214182100.412414-3-fvdpol@gmail.com>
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
Date: Mon, 14 Dec 2026 18:41:00 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ALSA: jockey3: IRQ-disabled spinlocks held across
  usb_submit_urb()
- [Medium] ALSA: jockey3: ploytec_set_rate() ignores post-write rate
  readback error
- [Low] ALSA: jockey3: locking docs claim leaf spinlocks despite nested
  USB calls
- [Low] ALSA: jockey3: double midi_lock acquisition in
  jockey3_midi_in_callback()
- [Low] ALSA: jockey3: redundant urbs_in_flight atomics in PCM URB
  callbacks
--

commit 06bd75faf62a2572db1ee566e88f470cce604d96
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Start the bulk streams

This commit adds the sample rate and streaming control requests to
ploytec_proto.c and starts free-running bulk URB rings for playback,
capture, and MIDI input in jockey3.c.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index 4883553369749..f1f9700abb099 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> @@ -105,6 +111,45 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " sound=
card.");
>   * open even there.
>   */
> =20
> +/**
> + * DOC: Locking
> + *
> + * There are three locks, all IRQ-safe leaf spinlocks: playback.lock,
> + * capture.lock and midi_lock. They are never nested inside one another;
> + * anything that needs more than one takes them in sequence, not nested.
> + */

[Severity: Low]
Are playback.lock, capture.lock, and midi_lock actually leaf spinlocks?

jockey3_capture_callback() and jockey3_playback_callback() hold
urb_stream->lock across usb_anchor_urb(), usb_submit_urb(), and
usb_unanchor_urb(), while jockey3_midi_in_callback() holds midi_lock
across usb_submit_urb().  Those calls take anchor->lock and HCD locks.

Unless URB submission is moved outside these spinlocks, this doc comment
and the struct field comments should not describe them as leaf locks.

[ ... ]

> +static void jockey3_capture_callback(struct urb *urb)
> +{
> +	struct jockey3_chip *chip =3D urb->context;
> +	struct jockey3_pcm_urb_stream *urb_stream =3D &chip->capture;
> +	bool data_valid =3D true;
> +	bool stopping;
> +	int ret;
> +
> +	atomic_dec(&urb_stream->urbs_in_flight);

[ ... ]

> +		/* Resubmit or stop, as in jockey3_playback_callback() */
> +		if (!urb_stream->stopping && !jockey3_is_disconnected(chip) &&
> +		    urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
> +			atomic_inc(&urb_stream->urbs_in_flight);
> +			usb_anchor_urb(urb, &urb_stream->anchor);
> +			ret =3D usb_submit_urb(urb, GFP_ATOMIC);
> +			if (ret < 0) {
> +				atomic_dec(&urb_stream->urbs_in_flight);
> +				usb_unanchor_urb(urb);
> +			}
> +		}

[Severity: Low]
Is the atomic_dec()/atomic_inc() pair on urbs_in_flight needed on every
steady-state completion?

urbs_in_flight is only read in jockey3_stop_urbs() as a post-stop check,
so jockey3_capture_callback() and jockey3_playback_callback() do two
net-zero atomics per URB.  Decrementing only when a URB is not
resubmitted preserves that check without the hot-path overhead.

[ ... ]

> +static void jockey3_playback_callback(struct urb *urb)
> +{

[ ... ]

> +	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
> +		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS)
> +			urb_stream->consec_errors =3D 0;
> +
> +		/*
> +		 * Keep resubmitting the URB while the interface is alive and
> +		 * this direction has not given up (see
> +		 * jockey3_urb_error_give_up()). The 'stopping' test and the
> +		 * anchor+submit below must stay in this one critical section:
> +		 * that is what stops a URB being re-added to an anchor
> +		 * jockey3_stop_urbs() has already drained.
> +		 */
> +		if (!urb_stream->stopping && !jockey3_is_disconnected(chip) &&
> +		    urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
> +			atomic_inc(&urb_stream->urbs_in_flight);
> +			usb_anchor_urb(urb, &urb_stream->anchor);
> +			ret =3D usb_submit_urb(urb, GFP_ATOMIC);
> +			if (ret < 0) {
> +				atomic_dec(&urb_stream->urbs_in_flight);
> +				usb_unanchor_urb(urb);
> +			}
> +		}
> +	}

[Severity: Medium]
Should usb_submit_urb() be called with urb_stream->lock held and hard IRQs
disabled?

On HCD_BH controllers (such as xHCI and EHCI), bulk completions run with
IRQs enabled.  Holding spinlock_irqsave across usb_submit_urb() here, in
jockey3_capture_callback(), and in jockey3_midi_in_callback() keeps IRQs
disabled across DMA mapping, allocation, and HCD enqueue on every URB.

Using usb_poison_anchored_urbs() and usb_poison_urb() in
jockey3_stop_urbs() (with matching unpoison on start) would fence
resubmission without holding these spinlocks across usb_submit_urb().

[ ... ]

> +static void jockey3_midi_in_callback(struct urb *urb)
> +{

[ ... ]

> +	case JOCKEY3_URB_OK:
> +		scoped_guard(spinlock_irqsave, &chip->midi_lock)
> +			chip->midi_consec_errors =3D 0;
> +		break;
> +	}
> +
> +	if (unlikely(jockey3_is_disconnected(chip)))
> +		return;
> +
> +	/*
> +	 * Nothing consumes the payload yet, but the endpoint is kept polled: t=
he
> +	 * device is only ever run with all three bulk endpoints serviced.
> +	 */
> +	ret =3D 0;
> +	scoped_guard(spinlock_irqsave, &chip->midi_lock) {
> +		if (!chip->midi_stopping && !jockey3_is_disconnected(chip))
> +			ret =3D usb_submit_urb(urb, GFP_ATOMIC);
> +	}

[Severity: Low]
Can these two chip->midi_lock acquisitions on the JOCKEY3_URB_OK path be
merged into one?

Every normal MIDI IN completion takes chip->midi_lock to clear
midi_consec_errors and then immediately takes it again to check
midi_stopping and resubmit.  Tracking a local flag as in the PCM callbacks
avoids the extra spin_lock_irqsave() cycle on every completion.

[ ... ]

> diff --git a/sound/usb/jockey3/ploytec_proto.c b/sound/usb/jockey3/ployte=
c_proto.c
> index 56041128d9733..eb4c01f36f55e 100644
> --- a/sound/usb/jockey3/ploytec_proto.c
> +++ b/sound/usb/jockey3/ploytec_proto.c

[ ... ]

> + * Return: 0 on success (including when the post-write rate verification
> + * detects a mismatch, which is only logged), negative errno if a control
> + * transfer fails.
> + */
> +int ploytec_set_rate(struct usb_interface *intf, u32 rate, bool cold_ini=
t)
> +{

[ ... ]

> +	if (ploytec_get_rate(intf, PLOYTEC_RATE_IDX_PCM_IN, &current_hw_rate) =
=3D=3D 0) {
> +		if (current_hw_rate !=3D rate)
> +			dev_warn(&intf->dev, "Rate mismatch! Requested %u Hz, Hardware at %u =
Hz\n",
> +				 rate, current_hw_rate);
> +		else
> +			dev_dbg(&intf->dev, "Rate verified as %u Hz\n", current_hw_rate);
> +	}
> +
> +	/*
> +	 * Every vendor sequence goes quiet between verifying the rate and
> +	 * programming the status byte, which is the caller's next step in
> +	 * ploytec_start_streaming(). The window does not vary with the rate,
> +	 * so there is nothing to scale.
> +	 */
> +	usleep_range(50000, 51000);
> +
> +	return 0;
> +}

[Severity: Medium]
Should ploytec_set_rate() handle or propagate a negative error from
ploytec_get_rate()?

The kernel-doc states it returns a negative errno if a control transfer
fails, yet a failed readback (such as -ETIMEDOUT or -ENODEV) is silently
discarded.  Execution still sleeps 50 ms and returns 0, so
jockey3_set_rate() proceeds to ploytec_start_streaming() on a failing EP0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182100.4124=
14-1-fvdpol@gmail.com?part=3D2
