Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392011;
	b=ZbCIA0DPJoIcp4+FtG0cGUt4uPozn8bFleUlggP/2qRpGnDWesS/yYZL6XHMNdub2q0V
	 J8qPqowwf0laUz4rwsOuGfj11S0BG9UqOx5EV8biSEkEkaIrEOuw5paFufGjQlYSlYSt9
	 kmQ77gmC0BRTLmONfiKwxXEUBDrdI4iZLZMkLaP0mzyT9NLEAMsVzuilTWEC3dLuT4rFR
	 jDVpiFdJzh2p/pW3XXSujyk588Fkh0V68tnSiw1MvKOQDow3Va5GQBq78mctQ8Kc+unBY
	 jpbWnrJGu1XLzFSaNkzIrxvwgG7zUIlm52dMdhRjlPq2QTKXq45T2dUcmzGKVHihbwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Qq9/j5evlf+BN8mL8CZaCD9zzklDfwi0qXUJs+yXt3Y=;
	b=BXkIZFpyprGFdnXokP1YGI/1jnr2jhg36w4jreoppYcZ5rOFAcDg6DRbRc4TREjzVZvN
	 BruK1lvOMYplUHau/Mm8u788ollEHwvuam5iAM171sys97ENkeUppMVc2SRkYwNK2OqpI
	 kr9tVlolh62uVbW5g1UmKwZ2xBjZo50Vr/P522FV14TXMzAQkz+jt4/SZJDnOmErAft/3
	 lkWvuFLvKq5hBKHZkDMKWLfDoLERckEYiIO2tj7Mv8aldLlj3tGB3qcAbB7JrYafOXrm9
	 NOZ2A9pEAGCX5FzU05f9irYzAon3B/21/0k4xdiVlfgFEgpcHWWxsEBsuQXxx5mysjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lpv0SfSK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59543606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lpv0SfSK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9B571F00936;
	Wed, 16 Dec 2026 03:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392011;
	bh=Qq9/j5evlf+BN8mL8CZaCD9zzklDfwi0qXUJs+yXt3Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lpv0SfSK7ax5m+uT6V1PV/9j+fE1NDV+9vHRAPSUSt4UAgABzRw2eqyrpih/b/T+C
	 +rGOy1GLwOI/L2DfJtf7timk+GTUhUHWQcKzGsToni7AV3r4dERK54xcLN7yThd3Nd
	 EF0Q7o6UzOXj5DRBuAG6U0dJ0tpO4FOgFnkBad+iLjITN2rxiZ8B3hvRdIhcm0TKMZ
	 HX4YQHzUC2Fuq5/ISqUzyK2qhQnawNr/g8WQAyIvDOw+Sxt6w0OSu+hQj/R9j8xtCK
	 Gb/rcoKJcsyEty/YElhgbj/nPwOvsqQAffUJHqdZPhuM6ITo1WfiEIx2D1mE3C+GjO
	 kOLDC/1KB2Akw==
Message-ID: <sashiko-outbox-271985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 01/13] ALSA: jockey3: Add probe skeleton for Reloop
 Jockey 3 DJ controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216031214.1454822-2-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
 <20261216031214.1454822-2-fvdpol@gmail.com>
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
Date: Wed, 16 Dec 2026 03:33:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: jockey3: jockey3_probe() error path leaves intf0 in
  altsetting 1
--

commit e990e886d56cbfcd2ca8315221800d5d6941d056
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add probe skeleton for Reloop Jockey 3 DJ controllers

This commit adds the initial USB probe and disconnect skeleton for Reloop
Jockey 3 DJ controllers, together with the Ploytec EP0 initialization
helpers.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> new file mode 100644
> index 0000000000000..f6473ff7b32de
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
Does the err_free_card path leave interface 0 in altsetting 1?

ploytec_initialize_device() switches interface 0 to altsetting 1 via
usb_set_interface().  If a later step such as snd_card_register() fails,
usb_driver_release_interface() resets interface 1 to altsetting 0 via
usb_unbind_interface(), but usb_probe_interface() does not reset interface =
0.

This leaves interface 0 unbound with active bulk endpoints and breaks the
assumption in ploytec_initialize_device() that both interfaces start in
altsetting 0 on a later probe.  Resetting interface 0 to altsetting 0 in
err_free_card would keep both interfaces consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031214.1454=
822-1-fvdpol@gmail.com?part=3D1
