Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592283;
	b=PdQZn8EkaaX/oS6O5zeccvy8OYZp3cm+ivLgokynETQxHM+dVYUOlTPfeyyKdqhXeA+W
	 dnL2H9fNcm8a9A1UZu5OTCqv75dHB84zptSM6kzNAMIrCK81UDlIPNkGYI/oI4obtymoF
	 WsxyJjVZkQFP14MWrHxSBu6eAhD99gkn+6WK/2/iWiGsy6luVUBI2f09p1vzqaXZ/dBg7
	 /PEJq4DFpuxx3sYXxOFgaHaSfhURNvRL3QCefx9i6RBbaD5fsDQi0s0Vjkm47oWGB81GA
	 s+quRK1mLe320PGJ2J4TyJF8zZhl/17OHfww6l/J13MwOoPHTRvk5ZA6cA1NoEaPwGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592283;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RUMM0cAuIWSs4igBN+ywBJ0HpRMpacvM/Il7bbp0QB0=;
	b=wGhjk8AZ/divgyBEFKnbRv3wkBcu6kZmbn9RzXaSb2u+BAjyuLqJp84EWyjQIaCfLg+R
	 sqjqlt4tqjtSan+O8u9T9rcUx4OMOZKfur2qcCb1huMAEVrmZRcuota4/5m9NOhHI0/uU
	 JVLep3EsHxRDprxtPxqMKZZ1qRUrbMZZS7pGgE8VNFAsvq0KEXTt/aKGZzGD0j3FALyq1
	 tR6n3AK5lMtpyfVF4bsFEQftOriQ/kkAmWOYE1KMSsXWWvOlRI06wWdScUOkSM8oPlsz5
	 av6fm0REoCukiIh3wfGIGvUpu0tbz+46ySfAvIPvFfEMTkPxggKTuAp63B8TgS6fZ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gczN2c33;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA01606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 00:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gczN2c33
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95CDF1F000D9;
	Wed, 30 Dec 2026 00:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798592282;
	bh=RUMM0cAuIWSs4igBN+ywBJ0HpRMpacvM/Il7bbp0QB0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gczN2c33d+AfIBHL1ZnuzjbxLP1WOj+LOf7Xvpf2NBZ+MrgSKUbf1Mtu++arJYh3H
	 BoKBzKACzLhQCqZEZGzcO1BcuiyMuGbe5blpo62c2C2xmUvTg8YCaPdhAzy1+C6YaF
	 QMvdQtHPMJK/ZVsNIjaG/BM9S24o1KJQ1Fj/ThmbMCHh8Rq/twu0VxFk7DpkpJzIWa
	 e0ZZVnYbitR9uyCumu3rih+2AyNIGVeXFmxE8ja6evFwwaVjQuQsCf0kazWbnDP5uv
	 QjQPILSxpkVoUfLvWNO+GoJJ1wZ3CZiizd803hHH2q90RwkR0+JT1Y7g1FhQsEqNao
	 rC3gk+okBtIKQ==
Message-ID: <sashiko-outbox-292217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] ALSA: usb-audio: snap implausible feedback to the
 last accepted rate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vitaly Babiy" <vbabiy86@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261229-d90-feedback-v1-1-5733c06a71b6@gmail.com>
References: <20261229-d90-feedback-v1-0-5733c06a71b6@gmail.com>
 <20261229-d90-feedback-v1-1-5733c06a71b6@gmail.com>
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
Date: Wed, 30 Dec 2026 00:58:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: usb-audio: redundant freqm self-write in
  snd_usb_handle_sync_urb()
--

commit 459946bd93e310890aa05f204216d592ed71c736
Author: Vitaly Babiy <vbabiy86@gmail.com>

ALSA: usb-audio: snap implausible feedback to the last accepted rate

This commit changes the snap_fb_quirk path in snd_usb_handle_sync_urb() to
substitute ep->freqm instead of ep->freqn when implausible feedback is
received, and updates the related comments.

> diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
> index 02f0049cacf32..1f6b2cddd0e9a 100644
> --- a/sound/usb/endpoint.c
> +++ b/sound/usb/endpoint.c
> @@ -1918,13 +1918,14 @@ static void snd_usb_handle_sync_urb(struct snd_us=
b_endpoint *ep,
>  		 * Feedback deviates from nominal far beyond what real
>  		 * clock differences can explain.  This firmware can get
>  		 * stuck at nominal+1 sample per frame, causing audible
> -		 * pops.  Trust the nominal rate instead.
> +		 * pops.  Keep the last accepted rate (nominal until one
> +		 * is accepted) instead.
>  		 */
>  		dev_warn_ratelimited(&ep->chip->dev->dev,
>  				     "EP 0x%x: ignoring implausible feedback 0x%x.%04x (nominal 0x%x=
.%04x)\n",
>  				     ep->ep_num, f >> 16, f & 0xffff,
>  				     ep->freqn >> 16, ep->freqn & 0xffff);
> -		f =3D ep->freqn;
> +		f =3D ep->freqm;
>  	}
> =20
>  	if (likely(f >=3D ep->freqn - ep->freqn / 8 && f <=3D ep->freqmax)) {

[Severity: Low]
Can this branch just return early instead of setting f =3D ep->freqm?

Falling through reads ep->freqm without ep->lock, re-checks the range, and
acquires ep->lock with IRQs disabled only to write ep->freqm back to itself.
When a device gets stuck sending bogus feedback, that adds avoidable ep->lo=
ck
contention with synced_next_packet_size() on every sync URB.

The other rejection paths in snd_usb_handle_sync_urb(), such as f =3D=3D 0,=
 return
early to leave ep->freqm unchanged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-d90-feedba=
ck-v1-0-5733c06a71b6@gmail.com?part=3D1
