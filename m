Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273165;
	b=J+jeXXbibmBr7slJksxAdMpXLpKd9J0KxBFacfqn2dexy+VS7/6nHjwVOh+zvQH7TQWB
	 PLl9MPjUif+LMDfPiZYduZ5iXoucQuv5D9si5azh4P/H5ztMjCwEjrUTqLVP29gCTGwdX
	 vgWedFGZQoGWgyAjk4CGS9UyoKKKW7dVO2kQZTL/VMJeb035GFStgNWpPY4SG6wbCIy7H
	 AnbaWkk+UxA8U0bMRYdgMuhhBQP2H2gUvTMU+JGMYmI0t3B73iBjowW+aao7l66U6JmHZ
	 Ue/Ixj5CKDN1tgpWP2sI2jA93M7vJd2T9eo+QW2FgATuUjHBYrqeMrStoNEcY16wsUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dfFTPV+sICdI84ywfug1UQ9UrK+d+O17pSTZVbubqJQ=;
	b=447NBlU567rZ7Q6k/mAAUtszpxpbpqlDl9kAjsch41XFE2LMBCtFnXopnkkFCxjpeZ8u
	 4jyZNT0EHoLz+djP0LvtlFENHk/3pgwHajTOcVqR4LIzI7czDy8wxzEiNWnY0RpUJNiGh
	 mLiit8K5TnAtf+MVlV01O+ITaXqc3sMsKkqHNYi39LGcg/nkGxsAShgR8ptmnLYI7rSlJ
	 XnjwQlBABQ96usdJi4xDY0OA9Wwnv+43okO7XvShJi4PdMKqegr8JBHSYlk3l1n9CD3Pr
	 7FCYOsdBsn+2woc7BQEZ6ctTnknyTItWU5PvevRPrnExe2vRQzblk4RVgHY6IPgNjrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cH+fOk6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7296606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cH+fOk6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 349321F00936;
	Mon, 14 Dec 2026 18:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273165;
	bh=dfFTPV+sICdI84ywfug1UQ9UrK+d+O17pSTZVbubqJQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cH+fOk6IWj5uZGjWWZCR7FsZ6pb9r3zabQ8CtSu4Hf9xAac1GFroRl/PlC4d5a3Ul
	 z9+PWmekjLTuOLI+lqHNFFf9Il5dXpxA0+0Mz0QSG0R5+ZEqr6HL3ewrppYfyzwT5m
	 3xJk108roIj0NM3OeOAq/Tq7eSB5M8gASyLwLr1aUORvyScOCEvp9QgIDnq8tezgLR
	 GFcZ7BfbUlkjTxBpot393RZhFsdXxJHB7OPbkUu4xfFfSxctLzWSALdMk8ERMpdCwY
	 vJTroiRJg+hAVl0mCB++aFH0KJECq1i5N0lAhJCNQUynuzBI6+uQHuLAOxpgAtQIZ/
	 /wlfn2zPFKQLw==
Message-ID: <sashiko-outbox-269249@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 01/13] ALSA: jockey3: Add probe skeleton for Reloop
 Jockey 3 DJ controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214182100.412414-2-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
 <20261214182100.412414-2-fvdpol@gmail.com>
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
Date: Mon, 14 Dec 2026 18:32:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ALSA: jockey3: bogus firmware log when ploytec_get_firmware()
  fails
- [Low] ALSA: jockey3: jockey3_probe() error path leaves intf0 in
  altsetting 1
--

commit eeb9a997b4926975f76b2f02fbf43bd59517aa73
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add probe skeleton for Reloop Jockey 3 DJ controllers

This commit adds the initial probe skeleton and Ploytec EP0 protocol
helpers for the Reloop Jockey 3 Master Edition and Remix USB DJ
controllers, validating endpoints, claiming interface 1, running the
startup handshake, and registering an ALSA sound card.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> new file mode 100644
> index 0000000000000..4883553369749
> --- /dev/null
> +++ b/sound/usb/jockey3/jockey3.c

[ ... ]

> +	usb_set_intfdata(intf, chip);
> +	ret =3D jockey3_initialize(chip, usb_id->driver_info);
> +	if (ret < 0)
> +		goto err_free_card;
> +
> +	ret =3D snd_card_register(card);
> +	if (ret < 0)
> +		goto err_free_card;
> +
> +	return 0;
> +
> +err_free_card:

[ ... ]

> +	usb_set_intfdata(intf, NULL);
> +	set_bit(JOCKEY3_FLAG_DISCONNECTED, &chip->flags);
> +	usb_driver_release_interface(&jockey3_driver, intf1);
> +	snd_card_free_when_closed(card);
> +	return ret;

[Severity: Low]
Does this error path leave interface 0 in altsetting 1 if probe fails
after ploytec_initialize_device() calls usb_set_interface(dev, 0, 1)?

When snd_card_register() or a later step in ploytec_initialize_device()
fails, usb_driver_release_interface() runs usb_unbind_interface() on
interface 1 and resets it to altsetting 0.  Unlike usb_unbind_interface(),
usb_probe_interface()'s error path does not restore altsetting 0 on
interface 0, leaving it unbound in altsetting 1 with active bulk endpoints
and allocated HCD endpoint rings until disconnect or reset.

Resetting interface 0 to altsetting 0 (or setting intf->needs_altsetting0)
in err_free_card would keep both interfaces consistent on probe failure.

> diff --git a/sound/usb/jockey3/ploytec_proto.c b/sound/usb/jockey3/ployte=
c_proto.c
> new file mode 100644
> index 0000000000000..56041128d9733
> --- /dev/null
> +++ b/sound/usb/jockey3/ploytec_proto.c

[ ... ]

> + * @fw_version: Optional, set to the packed firmware/hardware version on=
 success

[ ... ]

> +	ret =3D ploytec_get_firmware(intf, fw_version);
> +	if (ret < 0) {
> +		dev_warn(&intf->dev, "Firmware version read failed: %d\n", ret);
> +		if (ploytec_ctrl_ep_unresponsive(ret))
> +			return ret;
> +	}

[Severity: Low]
Can ploytec_initialize_device() return 0 without populating *fw_version,
contrary to its kernel-doc?

If ploytec_get_firmware() fails with a non-unresponsive error such as
-EPIPE and the remaining handshake steps succeed, *fw_version is left
untouched.  jockey3_initialize() pre-initializes fw_version to 0 and
unconditionally logs it on a 0 return, printing a bogus "Firmware 0x00
v0.0.0" right after the read-failure warning.

Skipping the firmware log when fw_version is 0 (or documenting that
*fw_version is left unchanged on a non-fatal read failure) would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182100.4124=
14-1-fvdpol@gmail.com?part=3D1
