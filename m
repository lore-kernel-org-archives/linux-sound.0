Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578759;
	b=QqujweZRSZ9B7jxoF6O7d+dgt6WQB3S09M1EP4qFy4n5FMeLsDYdIx/8EVp0lZWWtdio
	 8sm/Om3z5xGfgPN5XHZW4JWIfFQJxA3ToBzjof03sMHwK8i4Pc47SY9KOMLD4lyfe1s12
	 ERpTcpMj3MHMaqJNeh7zRDj2G4sxdj4+/kB1a58PKlPifpur2gNQyw8sA8Dmh4CZf8BjG
	 UCkCdZwog3gIj0zR9XS1bfOFxBM6EmCa5+L+dMsOWM/zKvEH9WnQ7lMthZ8dbZJT2wv4r
	 UWRYDpChbSHXRnwhn1CCwGXrXFBVST/gZ26Iq4djgmZLLJig6RNgdZOJ/lvdn966gdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9BUXfWWZKrSE5MgLpeHOqf7941AzWHS2EalrKhiMoSI=;
	b=h6VXDPYHDaAwXO5R9PG8hz72yfGU3hE72/L1eMzl5i8EzTcOa64j52yCPs+q3Z5xCJ6w
	 MsI27RHdh6W/9+KyWVG5/QLX49f+wyuQ7hkZnBK3e7NfOBC/WMuG4t9x+7e+qNiwmeNMm
	 QiAY9kl0qwedQDkCJVrkf8+621lVKJ5x8ucQJ9JwD/E/mdGf7GslxQUj+BrgdLnIqJl4E
	 UNX+kY+3lB8bDDabBG5Q4LPMSPz+XkLs+FL63IoVNQAmO2AdjV72Qms0tdJ9wuKm5M2f9
	 NghkJMT1LX/aMQsn0rMl2Q6MO1me/0f1SQ6qahXDR3IurtLeF6GROPAB6EbIY+4tTww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c5/zqAov";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4CC606A321
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5/zqAov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80AAE1F0092B;
	Sun,  6 Dec 2026 17:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578758;
	bh=9BUXfWWZKrSE5MgLpeHOqf7941AzWHS2EalrKhiMoSI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c5/zqAovSI8bjqo9UvEqegm/L0wCjiBKguAJzEX+whGgAczNSotB8plKjlxq4Bb15
	 mpYF6P/ix+7Bwbctfv/ayGb1eAQH0DeIaDf5NjOZO/SBMfkAWrFO8goZLe2l/8kS/X
	 AE8KX+Z4XsJHklgFT5bqEbBVsK0scc89PdxCyUYs66rt499Q187WNHAXxyDOiJihwK
	 R6RKkT63w5npoYzmLHEZPVISeve6ak7JPJJUE188/UGwS0D9AGHQ1KDhbiDvUXL7Wb
	 h0eT+MfaLF6SggTOFGPqyyIe4h0ETVe502gf42FpB1hkH8SooIU+BqmjV2aTayhyTP
	 x0F92hHxZ9XLw==
Message-ID: <sashiko-outbox-252674@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 21/21] ALSA: mixer_audient: Replace the Audient iD14
 MkI FU 12 control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261206164605.3509988-22-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
 <20261206164605.3509988-22-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:39:18 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: usb-audio: snd_audient_add_ctrl() drops FU 12 resume
  restoration
--

commit d9e7bd0ccdc8522b3179d66a307fa9a872225f47
Author: Will Porter <mrwillporter@gmail.com>

ALSA: mixer_audient: Replace the Audient iD14 MkI FU 12 control

This commit replaces the generic UAC2 Feature Unit 12 control on the
Audient iD14 MkI with a driver-managed "Monitor Mix Playback Volume"
control that caches writes, avoids GET CUR, and holds Main L/R at 0 dB.

[ ... ]

> diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
> index d5ba0e2d1b03b..bcf7acf3a1379 100644
> --- a/sound/usb/mixer_maps.c
> +++ b/sound/usb/mixer_maps.c
> @@ -543,7 +543,7 @@ static const struct usbmix_name_map audient_id14_map[=
] =3D {
>  /* Audient iD14 MkI: model-specific control map. */
>  static const struct usbmix_name_map audient_id14_mk1_map[] =3D {
>  	{ 11, NULL },			/* FU, see mixer_audient.c */
> -	{ 12, "Monitor Mix Playback" },	/* FU, partial coverage */
> +	{ 12, NULL },			/* FU, see mixer_audient.c */
>  	{ 60, NULL },			/* MU, see mixer_audient.c */
>  	{}
>  };

[Severity: Medium]
Does replacing the generic unit 12 control drop suspend/resume restoration
for FU 12?

Previously, __build_feature_ctl() installed restore_mixer_value on
list->resume so snd_usb_mixer_resume() restored FU 12 after suspend or USB
reset_resume.  snd_audient_add_ctrl() leaves elem->head.resume as NULL, and
mixer->private_resume is unset.

After a bus-power reset or suspend/resume, FU 12 reverts to its power-on
defaults while elem->cached still holds the pre-suspend state.  With
GET_BROKEN set, snd_ctl_audient_get() reports stale levels and neither Main
0 dB nor the cached Cue levels are restored until userspace writes again.

Setting elem->head.resume in snd_audient_add_ctrl() to replay the cached
channels on resume would preserve the previous behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206164605.3509=
988-1-mrwillporter@gmail.com?part=3D21
