Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798830170;
	b=B+tCAHGqAfszGgh8CkNZhXjLVi7g7jiIBqDL8HeTWghOv/PQfsve82GTSvBYx+DEevBS
	 WadYOG84tpiYs+Av4teNQgIG9uY+foNy0Mm0rTC7+Obe4eD7MwCvBZfeQ1xUeDxMPNErt
	 +q1sEw22oJtWeOA27o89mbhRg2HyEoIA3TSNsgjN5wY4RQVfIaIf9av6w3ZVX5CBAdZTa
	 7p6+RdZEs36ZebAvcuQZ++rvn76ZiReQmeSWh0/QBV62YwsOxMxPGhaFT+PhfOnnOnkj3
	 PbIno0qmOuJINKpURVZ9UJwh8jcIBL6lIyLMm3srZCNbdFuMFPK5hkmbh8tm7GrXPRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tjtsc1o6TToscO8hCOD8xec5NY2f9bie7MbxDNTKIeo=;
	b=OEMJ9agYFiKmyhstva640Y6gVDYKfH8wMWlNBib0bm0wJLlOh/bmZHouODoJFX3ipV6W
	 QF0zXmmjlM5yfhFsaq3bWcXHJu7DTbPcWu7aOVUMvijqhC2K7wtjDANnVUwINpF8mxQ3w
	 taWdrWx+x7See9NViSuPW4/JknkQOZfg9zfaJt8ZNde2W6OrU0kS0m/qBCRayNxV1y0Br
	 D1vNvQoBQRLaLu7Gh8jFoxWFV8EQb2R+5yPCKS1PUgj8eigJpVyR9m1Z58iq37XT7n7Ws
	 fWmlGOu9/3Odl/R6auUUlJNtZQMH4z2VQiGFkmwallSykREdIBXWJrsRamaMQPDGH2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZVqRM+22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A47606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 19:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZVqRM+22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 911611F000C4;
	Fri,  1 Jan 2027 19:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798830169;
	bh=tjtsc1o6TToscO8hCOD8xec5NY2f9bie7MbxDNTKIeo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZVqRM+22dDx7tUdYR/mZcfZgF63EFXHx31x9kW+3xVZ4BnbmyXwxhpxDumoy2vn/F
	 CjHZSedwTqsK6nYBoyO6maflK2Blo+UAtMT3yBPrsdScOQfQFjR8vuBOG3CRgZLGuu
	 nys3FaOidupD2XoArgkCd8V7MhXzUmJtmdNC1LAU0+/zyhdqiQ7V9dTNK1ftTkhPrO
	 7b9MnT2jodzAYSMofDA3SXfSjNRnpdcdMO7oI0YvhdT/QXeNj8NQW5GwxbRo1kvDQ6
	 EzHhvGhfa+Syux5zoRPsrdfdw65DvSq21c2k+Pw8jXfgx0KsWMjtN9BfC1Cw2AnTcS
	 LyNmS/rKXn1yw==
Message-ID: <sashiko-outbox-294947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] ALSA: usb-audio: check the feedback range before
 snap_fb_quirk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vitaly Babiy" <vbabiy86@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20270101-d90-feedback-v2-2-72a424a36c8a@gmail.com>
References: <20270101-d90-feedback-v2-0-72a424a36c8a@gmail.com>
 <20270101-d90-feedback-v2-2-72a424a36c8a@gmail.com>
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
Date: Fri, 01 Jan 2027 19:02:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: usb-audio: range check before snap_fb_quirk resets
  valid freqshift
- [Low] ALSA: usb-audio: commit message contradicts parent snap_fb_quirk
  behavior
--

commit 2c9e370104f5e19fd84a6e7794d5035578957228
Author: Vitaly Babiy <vbabiy86@gmail.com>

ALSA: usb-audio: check the feedback range before snap_fb_quirk

This commit moves the feedback range check and ep->freqshift reset ahead
of the snap_fb_quirk check in snd_usb_handle_sync_urb().

> With snap_fb_quirk that check is never reached for a wrong shift: valid
> values shifted the wrong way are far from nominal, so the quirk catches
> them first and replaces them with an in-range rate.

[Severity: Low]
Is this description still accurate after commit "ALSA: usb-audio: keep the
last accepted rate on implausible feedback"?

That commit changed the snap_fb_quirk branch to return early without
modifying ep->freqm rather than replacing f with an in-range rate.  If it
still replaced f with ep->freqn, a bogus initial rate would not persist
until stream restart as the next sentence describes.

> diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
> index db052dcf5927f..5c57b0a75ec2b 100644
> --- a/sound/usb/endpoint.c
> +++ b/sound/usb/endpoint.c
> @@ -1911,6 +1911,15 @@ static void snd_usb_handle_sync_urb(struct snd_usb=
_endpoint *ep,
>  	else
>  		f >>=3D -ep->freqshift;
> =20
> +	if (unlikely(f < ep->freqn - ep->freqn / 8 || f > ep->freqmax)) {
> +		/*
> +		 * Out of range; maybe the shift value is wrong.
> +		 * Reset it so that we autodetect again the next time.
> +		 */
> +		ep->freqshift =3D INT_MIN;
> +		return;
> +	}

[Severity: Medium]
Can running the range check before snap_fb_quirk wipe a valid ep->freqshift
during a mid-stream burst of bogus feedback and corrupt ep->freqm?

On a running 48 kHz stream (ep->freqn =3D 0x6.0000, ep->freqshift =3D 0), a
first bogus packet such as 0x0.d15b falls below ep->freqn - ep->freqn / 8
and resets ep->freqshift to INT_MIN before snap_fb_quirk can ignore it.

A subsequent bogus packet like 0x0.c100 then enters format autodetection,
shifts to 0x6.0800 (within 1/128 of nominal), stores the bogus
ep->freqshift =3D 3, and overwrites ep->freqm with a rate off by up to 0.78=
%.

The first valid packet after the burst is then consumed just to reset
ep->freqshift again, leaving ep->freqm corrupted until two consecutive
valid packets arrive.

Separately, when data_ep_set_params() clamps ep->freqmax to ep->maxpacksize
below stuck nominal+1 feedback, every stuck packet hits this check instead
of snap_fb_quirk, suppressing dev_warn_ratelimited() and repeatedly
resetting ep->freqshift to INT_MIN (hiding Feedback Format in procfs).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-d90-feedba=
ck-v2-0-72a424a36c8a@gmail.com?part=3D2
