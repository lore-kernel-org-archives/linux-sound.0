Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391479;
	b=2oPt1OQcO3jftLYsp6r6kvEimShfpFgFqw3iaKLoMOUnkw9F2YgBi+alHp1Qy4O4fIi+
	 h8sEYwHXe3s+fGOyC+vYPeVwb/iQW8PJ36YH+vtpUhvAOlC5pppWFjh6A7bg+yGFCYLak
	 98PoY4cOFrPk94BJVvrRU2UBYl46dkHl3PxN023F1Oc/wUaYgoSxRekU3Q9MyqPWquFDc
	 HPU+f5j8Iiy1ur49pDbJEZQDjGBFf6dzMzsVuMbGMATFAm2GxNQG6cmVsUpdsKPexPP7o
	 ocRLput0ftDOfAwhZnIGZ0oE6DWkY4t9rjh1+9KSCOHcCIdem1r3RMW7wtXE6vT+chw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391479;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TG4UuzFUObGqiNA3cbmZuHA+SKuUjIlvh0gVMKdP0gM=;
	b=kTTe8fMM6fzVC/o9a3PBq/ld+TfisPwLcgOwY0yg18EPd3xdDToabaBGWjnVrzaznNjy
	 hQe0ekdanmQCTM2YH4ZAFSHnPklzDkoZsQhFof+sz/B4tcoy4W9V1/Zwhi9ZM4RaaJuGk
	 FxPfkh0nLxzrJwzi+VewiDIx8pBK3lLWimtdPy1J32HqW+pv60Z0znuf7wD1LI7psfJzi
	 yzTvqtwM1Y1l3C+Mo/zftlYNeD1gf/QhhhF30NwPuUx1itLKlZfeocztjcAfFEg9sT2jF
	 xtFBD0LdSRo3+4tafUkyASaQvPNfljjtU21yp/Kg3AE12K67DDJV3+IYBQZfQdnb4sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApzaAID0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C308606A339
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApzaAID0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFDA51F00936;
	Wed, 16 Dec 2026 03:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391478;
	bh=TG4UuzFUObGqiNA3cbmZuHA+SKuUjIlvh0gVMKdP0gM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ApzaAID0CGCRWj/dDit2acALRTYqYi9cDpuxppFxqbIPFV9tMg3Dbgc2cDMWnHrwv
	 9Ibtjem6r51S1lrTTjcVQSJ0JuyT37GHIKsd8TxSf8zU82BfSXe/d1ChtyITg3Dfl5
	 Fvp8koanb30dEBBViXXP9tGOfIsd0kBcCvi+mP3ckj9CDlp0F9LohxASuWNyQrEwtA
	 NaDZUy9eljZR2nX8oB8wHTznVerTuAe8ZM+AhXHH9vLLm+mtryArVNGomsS0pawMUA
	 edTjMDL1FMeLacEZKBv3N77zOkBGp4NPJco04EVLkGKfyrR+qpylTqmuV4T1vC+hf1
	 hAOKFFtlQlYXA==
Message-ID: <sashiko-outbox-271967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/13] ALSA: jockey3: Report a stalled stream
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216031214.1454822-9-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
 <20261216031214.1454822-9-fvdpol@gmail.com>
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
Date: Wed, 16 Dec 2026 03:24:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: jockey3: undisclosed timeout removal in
  jockey3_pcm_sync_stop()
--

commit 34b315c18dd7414f3839173483ce6e4e2ad1cd87
Author: Frank van de Pol <fvdpol@gmail.com>

> ALSA: jockey3: Report a stalled stream
>
> The URBs run for as long as the device is bound, and every error path in
> the driver hangs off a URB completion. A device that stops completing
> URBs is therefore not noticed by anything. A playback stream in that
> state does not even get an xrun, because the hardware pointer stops
> advancing, and the application waits until the ALSA core times out.
>
> Add a delayed work item that checks once a second that each direction
> has completed at least one URB with data. When a direction has not:
>
>  - the stall is logged once;
>  - a running substream gets an xrun;
>  - .prepare and the start of a stream fail with -EIO until URBs complete
>    again or the ring is restarted.
>
> A direction that gave up after too many URB errors counts as stalled at
> once, so no stream starts on it in the meantime.
>
> The check only reports. It does not restart the ring or reset the
> device.
>
> jockey3_start_urbs() schedules the work and jockey3_stop_urbs() cancels
> it and waits for it, so it never sees a ring that was stopped on
> purpose.
>
> Signed-off-by: Frank van de Pol <fvdpol@gmail.com>

[Severity: Low]
Should the commit message also mention the change to jockey3_pcm_sync_stop(=
)?

The patch replaces the 1000 ms wait_event_lock_irq_timeout() and its timeout
log with an unbounded uninterruptible wait_event_lock_irq(), to avoid a
use-after-free now that preemptible jockey3_stall_work() can enter the
callbacks_active safe zone.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031214.1454=
822-1-fvdpol@gmail.com?part=3D8
