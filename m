Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326753;
	b=bK8fVjwWxVRnWm2l4fEbis01DyowaaVSJxLt7BNZMaIz1V+h6pLzfelnfZ4cp7bbv7zR
	 D2mpv+u3I7P2XtFKw43H5QEbwfp41K7XwqlsksMzsL85dzyXq73JjyH64Umtub5wSXW9H
	 aTJ7VF9uMIs4GtxfDwnHS5Pb40C/XEPaevXVrw+WB7fI8ojbogD6u8h0WL3ltVIAm5bKj
	 Cnxgym+eqbURhKihl+AfhMqt9N5Tb8+G9yxxyTkbEXI6RNyhCGJRhuu8qJoQP2d8UUug0
	 gSJJoutbzCv7mF8USB7EU9N1oODZ/YYFVpMaD4pypMVHqUxgQVMtdDqLrWS2CEqNPUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326753;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7mnHfukHgzNYZpn9uxGYPfSjKMvJ40hRYR6LJw+N9z8=;
	b=0wyKBwaSFApzwC5/hqEi0Pg++Q9TMDaPgvgVcYXFBgEcgFTzgq/pj36VybnsIzQzvOd4
	 yxUZqwuFzUMXTQMVyPPWbSg2T7ODDqdyFC63Pjzo6wWBneWD5IWEwdidrYSYWD+AE/w+c
	 qTFadCCPr+C4uS1VkrsaOds9L+OwUBaMzFz4pS9zFrVF6jVdnW8TZ/u4KCwGDt8V6V/5l
	 7jl0XMjXl6akGMgrh7s9xYBPJTAzWkJ+aQ5qtqOKkj6tlDj1U3/cNL6koWKELaZEs48+p
	 FzLvxYiMYUiN2lrqsnZQincUB/m1v83T8uq1DFL7jIcgmrWzdqaRPD6ZAtv+Zxlhs3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2VbtA4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11003606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 09:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2VbtA4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79DE31F00936;
	Tue, 15 Dec 2026 09:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326752;
	bh=7mnHfukHgzNYZpn9uxGYPfSjKMvJ40hRYR6LJw+N9z8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=X2VbtA4sdP5ErDmVcvcynOK7CaDhxKDgCHHxbvQ4xbRhMyA02UK4BTczv0dm6lDXo
	 gdxQsg5VvTZ93nYIKmxC+gSxbYTZ663aH8MyMf80x0GbBsc2Qli+F3xtNOv+pOOckr
	 MRAqbluEGhcOei5SveXvI7QO0A4qQryEiEtdRu4v/Hb+zEJo9lUqTSEe+hMCRvltMd
	 Y9r4At5HFZqv9ApepSL81xwfeKH65ez5tP+OolCO6UTRKNT7g9RI6ydECLh+kpmrcy
	 WqWm42puCv4YB7a5vcLlhIUr1pqKRPASp39xkzoQ5u8cAU8ZO5fjkznGSvJvbXOUvG
	 oyR9exXg8rwDg==
Message-ID: <sashiko-outbox-270298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] ASoC: sdca: enforce platform_max in q78_write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niranjan H Y" <niranjan.hy@ti.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261215091530.4750-1-niranjan.hy@ti.com>
References: <20261215091530.4750-1-niranjan.hy@ti.com>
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
Date: Tue, 15 Dec 2026 09:25:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: sdca: missing Fixes trailer for commit 501efdcb3b3a
--

commit 054b45c1eee39c075ebb2aa3bc1f347d8ca81934
Author: Niranjan H Y <niranjan.hy@ti.com>

> ASoC: sdca: enforce platform_max in q78_write
>
> q78_write() validates mixer writes against the full hardware range
> (mc->max - mc->min) but never checks mc->platform_max, so a
> machine-driver cap set via snd_soc_limit_volume() can be bypassed
> if raw ioctl is used skipping the .info callbacks. So add this
> check to return error.
> Add the same guard that soc_mixer_valid_ctl() already applies in
> snd_soc_put_volsw() - platform_max =3D=3D 0 means not set, skip
> the check so there is no behaviour change for controls that do not
> use snd_soc_limit_volume()
>
> Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>

[Severity: Low]
This fixes a bug introduced when the Q7.8 volume helpers were moved out
of soc-ops without the mc->platform_max check.  Should this include:

  Fixes: 501efdcb3b3a ("ASoC: SDCA: Pull the Q7.8 volume helpers out of soc=
-ops")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215091530.4750=
-1-niranjan.hy@ti.com?part=3D1
