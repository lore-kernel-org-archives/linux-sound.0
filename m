Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767641;
	b=MgsZg/Rb5eYvowy2H7SSvG5Uiyz/pQz3kZh5K6QToDw3FXvtgMWKyEFwUz1OCR7quyRN
	 cKao4iu9JRsiXJ0StRQKu6s+sBEvAePuAfDxa8I0iPiyzG/+fQEw1FjynRl1NYv71FBgC
	 2VR4eKmy7JR+eFSy0l2vm4OXqxgn3Z286LEQszNve6bwRTGsV7YAA07pD6N/4ZwTdKvwZ
	 YMCK4X8RGkte6qOh4MWwwSHJMmFxSHDbvv8rIi/XHh9Kw1exrCUXaJiAFlSZ1SE72LEku
	 4x91qdeb1E7FXDBV+h3QT0W3s8SE9o7yatf2cNK+gfVLrJDTzZ2NiOhZzyd4Z6+cMrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767641;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hu5R88gxS88hQTtnhBSydY7tWyP/LAp6tO9NfTZQYwc=;
	b=wPJfovUsZTNI1FQHub8vbIN0wCe/ZDfjBt4ol9+yhcEmh7bfq0DW/u5RNINq1gYeADqK
	 00Kcg0vz9MDtP2T3IbJeCuLrYAGUSKEjYpE6+X+Lxx6YLC8NesJ4S+LPZppvweRpCcfbz
	 nvDU3vfFMyp/0n1OJ+0r7F/4ZkOCsBqP3zCFbNjS2PhcAqEvZFe5Rl1NzyJRsRp5Ion6o
	 /NBsW2C5PR7k39evURKQO7CCgLoAr+SnlTPur/ihtn980NYYNPdFnmsL7gHRpBWVz4RcU
	 CeYdgn33nT+rHGa5pSh9spm+qWmu6bUKUFR9YG0YChIteKk+Cz+mXC360uk4USPmj4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bxD/U33v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CA2606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 22:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxD/U33v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70AF11F00936;
	Tue,  8 Dec 2026 22:07:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767641;
	bh=hu5R88gxS88hQTtnhBSydY7tWyP/LAp6tO9NfTZQYwc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bxD/U33vm5eVBw1C4KLjY6SjpDmlXlqki9SJfVNgeBZcZN6ne2CFsIAEt1jlhqGRU
	 FwGeWJ6Hj4ytMzWg6W6dfOg9ALhnyvyefLZcrxhEl7lHsrC8q6Le6fPvfZuuDmJtBJ
	 bue1rfbtC3F2yD8kxH1aDTDjsVoj1dGwM43I8O+cTVxk9Np2H22MILh4m556t+Pmba
	 yCImjjPZ4AYikyb5K9JaYRegucMaVjfxDpoNfoksmwfAdGGDu83M/2+PRWKdAKfd/X
	 E96b4h9iITUtgPJbAO+42LUR7yNjsNb5tSYavxw03C1yaHNpZ8DxVZW47gte9ThaAZ
	 5Cl1L8h5MMwNQ==
Message-ID: <sashiko-outbox-257587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/12] ALSA: pcm: oss: Use snd_pcm_lib_get_and_xfer()
 for snd_pcm_oss_sync()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208193623.58899-10-tiwai@suse.de>
References: <20261208193623.58899-1-tiwai@suse.de>
 <20261208193623.58899-10-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 22:07:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: pcm: oss: missing Fixes trailer for commit fe27fb7f1204
--

commit 60e013d52c898a7f88c8fa0065f80cf73c63db69
Author: Takashi Iwai <tiwai@suse.de>

> ALSA: pcm: oss: Use snd_pcm_lib_get_and_xfer() for snd_pcm_oss_sync()
>
> The silencing in snd_pcm_oss_sync() used snd_pcm_lib_write() and
> *_writev() helpers, but those don't take the proper buffer_access
> locking.  Replace with the new snd_pcm_lib_get_and_xfer() helper that
> does both locking and transfer.
>
> Signed-off-by: Takashi Iwai <tiwai@suse.de>

[Severity: Low]
This fixes the missing buffer access gating in snd_pcm_oss_sync() after
fe27fb7f1204 ("ALSA: pcm: Cover buffer access gate in all read/write
ioctls") removed the internal gating from __snd_pcm_lib_xfer().  Should
this include:

  Fixes: fe27fb7f1204 ("ALSA: pcm: Cover buffer access gate in all read/wri=
te ioctls")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208193623.5889=
9-1-tiwai@suse.de?part=3D9
