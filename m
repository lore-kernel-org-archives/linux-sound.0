Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816877;
	b=EQJ9lF2Zrmru+eWtY1ZnMLDP2cPI+E/3DGepI2+03p2+2iTKlgeJSTyQ9mH91116wvJW
	 aoBztTcrBnr9lA8FZdgskdJTTAyjL603W1cePo94dCEfbueN6HUcQJuRtmfTTlpnV5ciO
	 St6nerEjBMluOTXYWbrJJmG9wmPTegH2H26w+z3DxWug8cf/OEB6C9QPxNht3WRPAg/PE
	 OJZZCtQuxIa214/T0HVznP4R3opeyE4sQNzcWJ6UQKEwBKj8+97yNXqWBpl4s7Rsd3G5Y
	 o+7YetBjWnicb6EUOQ/Wr2y582OV3CwbOK05g7ZJwf0zl9lLoLrKP0d0NyyZffJhjIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8zJgb4brlSokIa6Rj0VHVPHi9MKpmSe/+ln3bdJwo/M=;
	b=um+ttlV2bmtkAxQ9XBmTUDJCVHthkh68iQUbqsKgvjfpeRl70vAcJVRKIsqkfH06nzx0
	 AU1UseCU5S94/KHSiwqPMhIuQKqCZeDdwGSO6IzjZ+9e8IYNY/x/cPPDsWUCu/5Ii4496
	 K6nbWqgk4hJ/ezBnMakVtcvdbJJsO8et7EkYkNppa0Hp1MXmTvNzNkV2qaxrlecFi3pP5
	 boMS1tbWNhDYcHCiTTMvKlp6cZDZnZ5ayon3iY9bmgtFuhc5sd3Mc3tk/of+kqODjLipR
	 fLFiTCuC2R481ActNDzlG0Juqfu7kJ6n6tHuM9DefH//Q/lT7w/jkxVszjc8efmYXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZhXP3uC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61774606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZhXP3uC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 274071F000D9;
	Mon, 21 Dec 2026 01:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797816877;
	bh=8zJgb4brlSokIa6Rj0VHVPHi9MKpmSe/+ln3bdJwo/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oZhXP3uC5Wk6oFifuj3KNqGkwjHnpd/7C7tRbq840qYFoDnglI5SqsXcKRPgg4Xmk
	 VOMNz6NXOMNRRaGMEp2TkXMy4VNxKwFSQQZlyFFzPLvNdXNr7tNOGGrR8rXTsJJi/L
	 gD+R4Xckek35r294psZ+V/yp3aP+zysszEFc4/Op4k3tSoHSswl/gV4v11ayWat8Ey
	 6sRLcNoV46zVmkMjwNKDC7Pxcnbj4/YbAIcdIJITPYRZp8+nfRRqJtJNcSSj1hp7Xg
	 ZIyxH/Q03YmnEJt2lMtzVaMwctOve0MO8MdmbjwOONFnH/6lihJBd8IiYaSzVbqyv3
	 QF7o2Ok+w2BkA==
Message-ID: <sashiko-outbox-280824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: pcxhr: Don't lose the resync request from the
 hard IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Gao" <gyf161023@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261221011756.18685-1-gyf161023@gmail.com>
References: <20261221011756.18685-1-gyf161023@gmail.com>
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
Date: Mon, 21 Dec 2026 01:34:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: pcxhr: incomplete lockless conversion of
  mgr->dsp_time_last
--

commit b151e2da692966d63d2ef1ee0b847ceed77c366c
Author: Yifei Gao <gyf161023@gmail.com>

ALSA: pcxhr: Don't lose the resync request from the hard IRQ

This commit converts mgr->dsp_time_last accesses in pcxhr_interrupt() and
pcxhr_threaded_irq() to use WRITE_ONCE(), READ_ONCE(), and cmpxchg() so an
async hard-IRQ invalidation is not overwritten by the threaded handler.

> diff --git a/sound/pci/pcxhr/pcxhr_core.c b/sound/pci/pcxhr/pcxhr_core.c
> index f855d3bfad4b6..df059cb345aa5 100644
> --- a/sound/pci/pcxhr/pcxhr_core.c
> +++ b/sound/pci/pcxhr/pcxhr_core.c
> @@ -1244,7 +1244,7 @@ irqreturn_t pcxhr_interrupt(int irq, void *dev_id)
>  			 * some kind of xrun error will probably occurred
>  			 */
>  			/* better resynchronize all streams next interrupt : */
> -			mgr->dsp_time_last =3D PCXHR_DSP_TIME_INVALID;
> +			WRITE_ONCE(mgr->dsp_time_last, PCXHR_DSP_TIME_INVALID);
>  		}
>  		mgr->src_it_dsp =3D reg;
>  		wake_thread =3D true;
> @@ -1268,15 +1268,16 @@ irqreturn_t pcxhr_threaded_irq(int irq, void *dev=
_id)
>  		/* is a 24 bit counter */
>  		int dsp_time_new =3D
>  			PCXHR_INPL(mgr, PCXHR_PLX_MBOX4) & PCXHR_DSP_TIME_MASK;
> -		int dsp_time_diff =3D dsp_time_new - mgr->dsp_time_last;
> +		int dsp_time_last =3D READ_ONCE(mgr->dsp_time_last);
> +		int dsp_time_diff =3D dsp_time_new - dsp_time_last;

[ ... ]

> -		mgr->dsp_time_last =3D dsp_time_new;
> +		/*
> +		 * The hard IRQ handler may have invalidated dsp_time_last
> +		 * (async notification) while we were running; don't
> +		 * overwrite that resync request.
> +		 */
> +		cmpxchg(&mgr->dsp_time_last, dsp_time_last, dsp_time_new);

[Severity: Low]
Should pcxhr_hardware_timer() in sound/pci/pcxhr/pcxhr.c also be updated to
use WRITE_ONCE() when storing PCXHR_DSP_TIME_INVALID into
mgr->dsp_time_last?

pcxhr_hardware_timer() runs under mgr->setup_mutex rather than mgr->lock, a=
nd
pcxhr_close() stops the DSP timer without calling synchronize_irq(mgr->irq).
On a rapid close and reopen, an in-flight pcxhr_threaded_irq() from the pri=
or
session can still be running when pcxhr_prepare() restarts the timer:

CPU0                                CPU1
pcxhr_close()
  pcxhr_hardware_timer(mgr, 0)
                                    pcxhr_threaded_irq()
                                      dsp_time_last =3D READ_ONCE(...)
pcxhr_prepare()
  pcxhr_hardware_timer(mgr, 1)
    mgr->dsp_time_last =3D
      PCXHR_DSP_TIME_INVALID;  <-- data race with READ_ONCE / cmpxchg
                                      cmpxchg(&mgr->dsp_time_last, ...)

This leaves an unmarked data race on mgr->dsp_time_last, and if the in-flig=
ht
threaded IRQ read PCXHR_DSP_TIME_INVALID, its cmpxchg() can overwrite the n=
ew
session's sentinel with a stale timestamp and delay a stream resync.
Converting the store in pcxhr_hardware_timer() to WRITE_ONCE() (or
synchronizing the IRQ when stopping the timer) would complete the conversio=
n.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221011756.1868=
5-1-gyf161023@gmail.com?part=3D1
