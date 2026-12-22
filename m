Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923316;
	b=TGE9Gx9/HkHFlICnZP7/t1XoKSzLphgq3IoQG1/VB5DIUwimMCR3ODE5R0d4zj23pWlu
	 I2gKmJIM6oYZn8NxEx07xyt43dZFzkpQt9tT85Gz4eaK+Vqkt0+BWWSnKLVYAEHWu+Fgj
	 8YCiC6Ar1AdaqQPh3V4+sRwFMUoF9KFFpJz0AxEg6sYLunqcP51BCUNwzg7vFrEg5vb3K
	 GVqzN3HduXVwurZ2hVz4IiIf47D2XPJnRwYh3dVNmviO/gp7hcIxd/TouG8WShXy645sC
	 eTAWRcpm2YsSpf5pnkxDAwoh4YlOuibiVsT3xQW4ODvGKFyTeWTler9cK5DxA7MRBtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923316;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6+RYUR6slUasbJIQdJtQDKj36iODrPORw+cE34O9Uuc=;
	b=D2mGcBI6aqB5IkPf0vRAzeyvAz5VDkcDbQWEuYmgfueDG+PVt0t4+vRSMvIQdKcBuFaH
	 eKn5cF8Etcff1xFW45ycHnhKG+f41eKqW1VplHbhQa9DfpGtOveCnHom5bmYbZJ6X+4r6
	 A+YtPotspV/C5uhsGNP5ClCewCd8wMSKnyUc2TORd5xfYP3kRqImdVYXZf3If20IYNUF5
	 1rUNkSoiAXpHIWY6KSf1m99RsOWfNgzh/4Qj8KvzYs9zq937Tkxgq5ALACjWP/DHIG94T
	 U48s6vmGe8rKDXNrTwJoYh5UyVEByeLue2Xqy5C+Kxs4cHTNsdTcRiWFI2bIN8b36mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hm2jZwxh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4EA606A31A
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 07:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hm2jZwxh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33BC31F000D9;
	Tue, 22 Dec 2026 07:08:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797923316;
	bh=6+RYUR6slUasbJIQdJtQDKj36iODrPORw+cE34O9Uuc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hm2jZwxhKFqnUoaXO1CGrMyzWqB65K9PeLSZRpnPQMx1jXyR10tFRlFxiXiREtq25
	 rL/JFqfGxRhRDtwhB+YPqNFD3f0j/B6uNFCaZ9cCvwPhN1kuiisPQG/YG3XU3tKfUM
	 4TTk+9o8Ih3+JL32jb9tcKGIbG6MlwZPkW8wdgVX2LuxRLfdEsjl+qrVaxb9+peLgA
	 s4K9b9i9ISgqzVyh2CNznc6JIo1FiHEJeRnYYGusSnkGI9t1pTA7PJCtNbYTAsI9qC
	 1fxeUj+N6aJ7n80iJbIMV9QK0v+HKxkodWaLhgEciq5jIXDTdI1LIqfYh5ZxeIKWlD
	 5M6QyssKOvhUw==
Message-ID: <sashiko-outbox-283916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: us144mkii: Verify interface 0 driver
 on probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dave Tian" <3474749622@qq.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <tencent_AC1AB2DD6441651A3BCC3FE70422381A4608@qq.com>
References: <tencent_AC1AB2DD6441651A3BCC3FE70422381A4608@qq.com>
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
Date: Tue, 22 Dec 2026 07:08:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: us144mkii: tascam_probe() breaks non-sequential
  interface 1 binding
--

commit 3e4edf234b436a81a620d319aa5115d8c849efbe
Author: Dave Tian <3474749622@qq.com>

ALSA: usb-audio: us144mkii: Verify interface 0 driver on probe

This commit checks that interface 0 is bound to tascam_alsa_driver and
has non-NULL intfdata before attaching interface 1 to it in
tascam_probe().

> diff --git a/sound/usb/usx2y/us144mkii.c b/sound/usb/usx2y/us144mkii.c
> index 58ef23146f209..36f94bdc37471 100644
> --- a/sound/usb/usx2y/us144mkii.c
> +++ b/sound/usb/usx2y/us144mkii.c

[ ... ]

> @@ -422,13 +424,14 @@ static int tascam_probe(struct usb_interface *intf,
>  	if (intf->cur_altsetting->desc.bInterfaceNumber =3D=3D 1) {
>  		struct usb_interface *intf_zero =3D usb_ifnum_to_if(dev, 0);
> =20
> -		if (!intf_zero)
> +		if (!intf_zero ||
> +		    intf_zero->dev.driver !=3D &tascam_alsa_driver.driver)
>  			return -ENODEV;
>  		tascam =3D usb_get_intfdata(intf_zero);
> -		if (tascam) {
> -			usb_set_intfdata(intf, tascam);
> -			tascam->iface1 =3D intf;
> -		}
> +		if (!tascam)
> +			return -ENODEV;
> +		usb_set_intfdata(intf, tascam);
> +		tascam->iface1 =3D intf;
>  		return 0; /* Let the core handle this interface */
>  	}

[Severity: Medium]
Can returning -ENODEV here leave interface 1 unclaimed if interface 1 is
probed before interface 0?

usb_parse_configuration() records interfaces in descriptor order rather than
by bInterfaceNumber, and usb_set_configuration() probes them in that order.
Previously, tascam_probe() still returned 0 when interface 0 had no intfdata
yet, keeping interface 1 bound.

With this change, interface 1 stays unbound and another driver can claim it.
The subsequent interface 0 probe then calls usb_set_interface(dev, 1, 1) on
an interface it does not own and uses interface 1 MIDI endpoints with
tascam->iface1 unset.

Instead of relying on a separate probe, could tascam_probe() reject
bInterfaceNumber !=3D 0 with -ENODEV, claim interface 1 via
usb_driver_claim_interface() during interface 0 probe, and release it with
usb_driver_release_interface() on error and disconnect (as in ua101_probe()=
)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_AC1AB2DD644=
1651A3BCC3FE70422381A4608@qq.com?part=3D1
