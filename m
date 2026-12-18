Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569038;
	b=ji2ksP5TjQK/bj4GYKjV9+83/LJ3nHatytAk3oWCqqKkEJoGYBCyiZFkcYP4BjJbQNNu
	 A/Y1Yb+JcmLItN3Aee45Hy8BjCCrQrQBXrqMbninKbfCwsVZnRNj2H3mOJvwzU+dWl0em
	 DmpnQNwFqaHc/w6L6UzZ1+TMus1EtyhPE8KXFnzc7v2DLc+NV/ShSjf3aMZ2wUMiCG0yV
	 vxJU1mOAHKkwdsm0oCuUKbdUnFO2yoOpRn1a5akgo/wY+SyB3F0Dgv9f/ZxraoD9+GgAH
	 X+cTCu7GqI+5AC7zNDOD1F9ykPMdkuZ/nZZyV88DxVi3X9jQtedzH978Ad0WpBbtKTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569038;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UtX3Ce7V0WcdB6S7TbfkIjpkCr4DYZCD+h2kwhGED3M=;
	b=LBCgEx/2F+Xo3Z+u/UkHnAg2pQzBtRMhdN8oWD2NEo/uPN5r+qoOIS/4nZYJ2OPdLtWN
	 smFoiaidQvY9ObV6mpOgLm+xAhuMhsW2wYtNiyk9sgB3lerSb34g7qOaEQ3zN2UmbWE0g
	 wqCYiOBuzPw512FkOAyTLqWjyWn52+K3FGuWeWGUkchS3rpKUrqHceS1+n74eXKPNdLxB
	 a+2D1uFY2OPylUTM4kn+/zLH96vM5m4Bga9CBzTBgSGGUndlUrTY6rtZzTw1/BzhGxGvY
	 wXSkDwEIMpQHNISlfa3R6tGpXMfrA57yLQn4UfamVHGef2/Ydp2lMXdrOXDgRzg8unA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Frz2r3sF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2155606A31D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 04:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Frz2r3sF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E44F1F000D9;
	Fri, 18 Dec 2026 04:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797569037;
	bh=UtX3Ce7V0WcdB6S7TbfkIjpkCr4DYZCD+h2kwhGED3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Frz2r3sF4TSJ5qEG/TWIYN/6XMxJPCwN8XdBV16Oz7WjQL4zQ1VCJ+KzPjcJq93Fp
	 KR/11EZA4EpHUkv+x8Pv3nENX4+7QR9YRacdRVOdm2mwGizqGf500uWGYenJIOv7Iq
	 ONFZUgJC78t2Udo7rE5pypgrHrXeA4gh0Zm30Ls85VrxevPV3Qxb44ntCmXJhX+rMr
	 P6mvQdPOhLBjyGHD+mRedbmxMcP3CNDik/rS+IgAfierFHWXYhhgMDVIABwzHDCQbd
	 0dQ1HPk8IbY5Lbg4VzY4tTmAbCSPG/m8Zqd/U2EoBtXWyiLLTUstkM62BbEeJvc5ae
	 OBKpGziLTaDyA==
Message-ID: <sashiko-outbox-276711@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: emux: Fix dangling SoundFont zone on GUS load
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luis Di Vittorio" <divittorioluis@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261218043343.53670-1-divittorioluis@gmail.com>
References: <20261218043343.53670-1-divittorioluis@gmail.com>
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
Date: Fri, 18 Dec 2026 04:43:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: emux: Fixes trailer cites wrong commit instead of
  14577c25169b
--

commit bd3990ed5199585940b5272a556584e0c8dfd446
Author: Luis Di Vittorio <divittorioluis@gmail.com>

> ALSA: emux: Fix dangling SoundFont zone on GUS load failure
>
> load_guspatch() links the new zone into sf->zones in sf_zone_new(), then
> calls the sample_new callback.  If sample_new() fails, the error path cal=
ls
> sf_sample_delete() and kfree(zone) without unlinking the zone, so sf->zon=
es
> retains a dangling pointer.  A later SNDRV_EMUX_IOCTL_RESET_SAMPLES or
> soundfont clear traverses the list and frees the zone again.
>
> Unlink the zone from sf->zones before freeing it on the error path.
>
> The failure was reproduced with a QEMU kernel harness using an EMUX test
> device whose sample_new callback returns -EIO; slub_debug reports an
> object already free in snd_sf_clear() after RESET_SAMPLES.
>
> This deterministic load-error path is distinct from commit 34e3e04b8a17
> ("ALSA: emux: Fix UAF of soundfont zones at note-on") and CVE-2026-99990
> ("ALSA: emux: Stop voices before freeing zones in all cases"); it still
> reproduces on 7.3.9.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>

[Severity: Low]
Should the Fixes tag cite 14577c25169b ("ALSA: synth: emux: soundfont.c:
Cleaning up memory leak") instead of 1da177e4c3f4 ("Linux-2.6.12-rc2")?

The sample_new() error path in load_guspatch() did not call kfree(zone) in
1da177e4c3f4 ("Linux-2.6.12-rc2"), so sf->zones had no dangling pointer
until 14577c25169b ("ALSA: synth: emux: soundfont.c: Cleaning up memory
leak") added kfree(zone) without unlinking it:

  Fixes: 14577c25169b ("ALSA: synth: emux: soundfont.c: Cleaning up memory =
leak")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218043343.5367=
0-1-divittorioluis@gmail.com?part=3D1
