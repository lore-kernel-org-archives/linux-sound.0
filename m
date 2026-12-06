Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552911;
	b=HwO+npcsDvYG4mA4Xx+C+cau9bra6V7Otc39BTX2ZnjNEANhx4pphU8N6zzBP3LgoX2s
	 y17lCLC+4MDU6wXDOqIxtA2RBKwiqEQ/x2NqU96wW+vgHj1KV/yf91zWOKV/Q8wLmWYP7
	 gRFGQICP+07GxDHkTKn57LwlQ+MzCo9MuLr1v5VZiamFRXat4B5fhn0PvPPGQcUPhNUUu
	 RpL5a4zs9EHESr0Y2tj9jVzWJG/QasKQHzM9pDH+tvf2NJCCpdBzpL5cUN7Bq18Ph0ota
	 ue6/RKcevYsdhxmWpZZKhwobV68zlcKmSypT9zYUc7717X/Gb4Qu4UJO2XBIWFbGOgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552911;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SUVEg9wl7wJ9qpL4xOtcP58PyzYCAJkZXmLxSpM2aJw=;
	b=T1PEy1fFEGDHQYIyHbYWQKEwDs7Vuf0OEgUm71XjG5EjbNLgf7BF4jjUYhG9ajmgupfl
	 v+Fh43KE4pQop3hjKAePRc9MJfNA4J4bKpz0ZKpHMEsnKtNiqP+LyNAC5xbALfNnFdhCE
	 gzylFHWElF8Oo7T49vrN+tpkpqw9phV2YsQUX32xjnteTDO8oejoBcob4ca2eggyQzPjq
	 OHgh/2DQyhkRuW7sFPQg0jIzYDfM0xn63AvOFusLLMZJhTvmtmNfCcFh7xLN88SHMLimB
	 H7i7MSlchfhSoT8eHa84ffkewVAOPdQOOElPXzGgg3v+HWwcAYlpuog6umdQX8Ib3AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cce+niU5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07405606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 10:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cce+niU5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 925C81F0092B;
	Sun,  6 Dec 2026 10:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796552910;
	bh=SUVEg9wl7wJ9qpL4xOtcP58PyzYCAJkZXmLxSpM2aJw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cce+niU5dRKx06GZwW5r8pHINMUrIwqm+xrfuK9HdHi/RmDdJwq29DOdFpoJA063R
	 t6plcRPVSa3BMJulrGEfiWtDsvBvTcYYIzNiu05FHvxcD42qG6ncJxnDxMy0yed22P
	 Nzx3REWqKaP4fq7GbvVqrbuYz960dgQUNJ3GCXO1F7tnndBWdcUM8LrioObwxOLq99
	 jzj0wQ/o/8UmYROFcj7K6UGEKg3wcAVKzsP1MNc4TzecxxRTbI7LUs9H0IAlEyQWVP
	 MeZIwWjDEBHRoFZpo7LffknMbwAVkG5CO+9T4+fni5vbLWf6IiWdYLnWYlyuPVBSiE
	 YCUzXndThAuaQ==
Message-ID: <sashiko-outbox-252360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda: Use readl() to read PPCTL register
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sreeraj S Kurup" <sreekuttan2156239@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261206101500.2818-1-sreekuttan2156239@gmail.com>
References: <20261206101500.2818-1-sreekuttan2156239@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 10:28:30 +0000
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
- [Low] ALSA: hda: missing Fixes trailer for readw() bug on PPCTL
--

commit 225ec8a417f7d9ede7fb1fd8058bdf1554e6db06
Author: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

> ALSA: hda: Use readl() to read PPCTL register
>
> The PPCTL register is a 32-bit register, but
> snd_hdac_ext_stream_decouple_locked() currently uses readw()
> to read it.
>
> This reads only the lower 16 bits of the register. As a
> result, PROCEN bits above bit 15 cannot be detected, causing
> the function to incorrectly determine the stream decoupling
> state on hardware that implements these bits.
>
> Use readl() instead of readw() to read the full 32-bit
> PPCTL register. This allows the function to correctly check
> all implemented PROCEN bits across supported hardware
> generations.
>
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

[Severity: Low]
This fixes the readw() access on AZX_REG_PP_PPCTL introduced in
snd_hdac_ext_stream_decouple_locked().  Should this include:

  Fixes: 09a8bf812c66 ("ALSA: hda: check stream decoupled register state")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206101500.2818=
-1-sreekuttan2156239@gmail.com?part=3D1
