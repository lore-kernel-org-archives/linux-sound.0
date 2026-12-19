Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709676;
	b=C+H7hreFDyc4gn3+A4X2M44MjT0A+fj9OsGyBFhzQIayftQMnIxJ39oyp7QnYpzCkZTU
	 atN4aOCxWCOrDFqw47DQk3sQvqmVI4jTwvsOihz9HZYF8XdOtT0qL4q84G6cvC/Da+iuc
	 aiQcy0z+iS4Z1cSXBCPbHEIe6UfbyPchPiU/lD6+J1C1jfbzuZn9G47Ic0LPA9zpkhtsf
	 fECsempCOUuHtC7aUikWQqaYDDnQt2m/POeAF/Vjf4BihzqHL3Z2zEykLxyC1s4cC3M0O
	 MYIQWQcSBhPe80yveJKtU6bAWOwyA2sAK3VP2NEex9YV09LHvaF7ar9pQq+kqV1goqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709676;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gPnseasOPnyRKQWc4tjdEuVnbCEAmCZniLyIPCf7EsY=;
	b=iTm4hZHYKqYKGm/OcOO6ElDEGwD1B/I65/AdgUMeI10XVwCM2aYJjqnGbOyYpQVAL+UM
	 rViKZ2KtIH242i7F6XQYb/4b8cxojIdGvjVwmOguB3jg9RBlPrTO7e/wO/pHF2GffnJ20
	 IfqJjDgZCHkHIzAoNda3lLphahLAvtyzRigGtNbYVZMBJrp7yC3xb8rqTNc7yjPA5FJor
	 H0Xoo9VELAlBz1Dja+UbtwhlDmHz/WNXrWxMWgNu+9ksRlZKkAB1bwROkbuscqvtcTmAF
	 kqg9B4x45x8ZZHHnatA2QzUpcL4vthbqi82gElgB3DPWEEnkdmZuekfiWJ+zr8BiANQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dsKlv/d1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C972606A32F
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 19:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsKlv/d1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5AA51F000D9;
	Sat, 19 Dec 2026 19:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797709676;
	bh=gPnseasOPnyRKQWc4tjdEuVnbCEAmCZniLyIPCf7EsY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dsKlv/d1rOmoFHmxcyutmiXQUvhT/DIyvDu+CZDi+AYZKslGVvh0m1D34IOyA0wn1
	 hdZ8n6iAcHv4pwz+aqplT6il9iLEBw1VLr6Vi5egEQ4t7DcWVfQDs9Xkj7m93nh2eK
	 P2j3k9NvKN9kW4KtO43gjxV8WQqaaFvrK1ECq8Lk1RAKT4GSqb9YRVe5ZIXHxjySJh
	 mVfSOusmufZXrF7smdU3YvUMRcwNs2AA0XEopF9nR0hws/ZlKLZVnEvygRnXhjuNl+
	 wpV68sinYlzgLk3GsD1/SY4EFP0cv/08Rbe3Suc46XilNf2nIv+iVWFPezFn1jUU6e
	 Ifi8+tRKYa2wQ==
Message-ID: <sashiko-outbox-279801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ALSA: hda: Check azx_send_cmd() result when probing
 codecs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Phineas Su" <pohaotw@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261219193631.15948-3-pohaotw@gmail.com>
References: <20261219193631.15948-1-pohaotw@gmail.com>
 <20261219193631.15948-3-pohaotw@gmail.com>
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
Date: Sat, 19 Dec 2026 19:47:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: hda: repeated busy-wait chip resets in
  azx_probe_codecs() on dead MMIO
--

commit 7ba8ea9a214fa779120524f0181d337d50a878f0
Author: Phineas Su <pohaotw@gmail.com>

ALSA: hda: Check azx_send_cmd() result when probing codecs

This commit checks the return value of azx_send_cmd() in probe_codec() and
skips azx_get_response() when sending the command fails.

> diff --git a/sound/hda/common/controller.c b/sound/hda/common/controller.c
> index 18dae022b324f..2a59f78da917e 100644
> --- a/sound/hda/common/controller.c
> +++ b/sound/hda/common/controller.c
> @@ -1126,8 +1126,9 @@ static int probe_codec(struct azx *chip, int addr)
> =20
>  	scoped_guard(mutex, &bus->cmd_mutex) {
>  		chip->probing =3D 1;
> -		azx_send_cmd(bus, cmd);
> -		err =3D azx_get_response(bus, addr, &res);
> +		err =3D azx_send_cmd(bus, cmd);
> +		if (!err)
> +			err =3D azx_get_response(bus, addr, &res);
>  		chip->probing =3D 0;
>  	}
>  	if (err < 0 || res =3D=3D -1)

[Severity: Medium]
Can returning -EIO here cause repeated busy-wait chip resets in
azx_probe_codecs() when controller MMIO is inaccessible?

Previously, ignoring azx_send_cmd() let azx_get_response() return 0 and
skip the error path in azx_probe_codecs().  With probe_codec() now
returning -EIO on dead MMIO, azx_probe_codecs() runs azx_stop_chip() and
azx_init_chip(chip, true) on every slot while bus->codec_mask is non-zero.

Commit "ALSA: hda: intel: Bail out if the controller is inaccessible at
probe" only guards intel.c, so cix_ipbloq_hda_probe() still calls
azx_probe_codecs(chip, 8) synchronously.  When STATESTS reads 0xffff,
clearing bits 0..7 leaves bus->codec_mask non-zero and resets all 8 slots.

On all-ones MMIO, each reset busy-spins 200 ms via udelay(10) in
hdac_wait_for_cmd_dmas(), sleeps 100 ms in
snd_hdac_bus_enter_link_reset(), and spins 1 ms with IRQs disabled in
azx_clear_corbrp() when !bus->corbrp_self_clear.

Across 8 slots, this turns a sub-millisecond failure into a ~2.4 s probe
stall with ~1.6 s of CPU busy-spinning.  Should azx_probe_codecs() bail
out instead of resetting when the controller stops responding?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219193631.1594=
8-1-pohaotw@gmail.com?part=3D2
