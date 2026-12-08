Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759843;
	b=h4iVOc5kGKLCUT+gvfMdFdoB3ujM+qRkbPVjMQ1EHyfAV8GOFr86C2GUMQE5z0Y6BvIU
	 3dznp5EitVwAvLTsSSr/yPfbuy03ELZrPHHOinHjEu0QKhjFzKPCjCu4fZHNptU0ZQatU
	 eb72Cx+LyD48hFXNbFp8V3MJsK9LaQpDOCeYsIP+ytEd03SRl1trtuJ+pERwgPAy1aLYs
	 G3QpNoh/8G3vzYnexBLujSRjHMlNXAHUzeQgE/MGJNn2kJ+4h7OHpNPKGs9xyi0YKotDz
	 5TV7jsYWB+NyhBd0j/58Fvijq+KN3ZvF9AVXm3JCiXbiYvz9tgNKejGtjErc3HanA+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759843;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=JRgmJPClecdoKK7YKGYMh5VlR8MHeenZZJ17O79JHmg=;
	b=FGAI5rZLt6gY70e7rHdbNMtvGjryLrT9XBIS86CwytiMSDsSqt3xkN6rJkYV4mYe6qMn
	 xyD+d1Wu1jNk0bttYcKF4sDqH2i//kofskFWDonPVqWkWvDZqylRpP0iysRxKRgoxo6bC
	 Lc65g2sTR0Sco9IX3poZmyx0ce9dGLu7+xkwliya5uielQ+qQAJxc5YpiGnmF9lPgbRON
	 1jjscq/pRabnZD8XMjkCgYtCYiEj8coY9tlIOANMMKNuMtGLWeSzJtzL8Ac6aqQpx3pBG
	 IpIXs1EmLf7WnwOTYGQSjY+Uc5XZaOwdORBrHArvhqvD+6molf0iNVeB68yCeX+E8Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.li;
	spf=pass smtp.mailfrom=gmx.li;
	dkim=pass header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b=kdVDxo8L;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE23D606A691
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE23D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.li
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.li
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b=kdVDxo8L
DKIM2-Signature:  i=1; m=1; t=1796759840;
 mf=PGFyY0BnbXgubGk+;
 rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.li;
 s=s31663417:rsa-sha256:Fm3UAsax8x5LHBpFCeg1a9DB/aFJ
   5FfwIeI165w0H0vNQ7JTT61QPNSsAzh7DMg6nJg8ZW3Ka/AToKD5Zod0NW0TSQIDs9Rt+cEZ2Vh
   dmUnI/HtV2uc5kZ6rFUOsk8jhyiG1e1V3aYXjD4CETfX+2KynKfENAEAyvW83I3O02TedgRdzP2
   1t4s9ybL7rXWhMyoHx8jnsxrlwly9SqdBPzzGVXETunmmVDy9/lNghZwMAwMnFq1bRkwXKgR/Ey
   EjrENHeAJBjVIjG1HCickLw4WQ5mTo2K2OrpWcROTobza4y63yfapN6rZFIw8vicl8lj9yxbyLx
   ERNLp7Bi2Vcspw==;
Message-Instance:  m=1;
 h=sha256:
   xDYvR9Cg3lA50Es9giOM5k3Wl5BHnR9yC5wYEzt8Kkc=:
   vF1wd0Tttjbxu3zGRobKBuSmP5/iXgrLVwNuIqBr8MU=,
  sha512:
   3hXanbBXc/+1rKRKtP8GWcxmqHriZqLU1FM8hJhQrETJrv5ScjN6Zu3LlWSDIeJ1DTDuUioKUuOa2TNPzCsHyw==:
   egViIzPkPSTmz5WoRxBMZrGvBTMT095X+10q9+FMArBK1G3g+Mwdr5pU8XXbFaA4v2uJMI/Bij3D0dLjdtMKUg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.li;
	s=s31663417; t=1796759829; x=1797364629; i=arc@gmx.li;
	bh=JRgmJPClecdoKK7YKGYMh5VlR8MHeenZZJ17O79JHmg=;
	h=X-UI-Sender-Class:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=kdVDxo8L2pJMmYddxfHhxVJCLdMZZIa5xDvR/fs1BoqsSHxsiBslinjNF1GmIstM
	 TOqjq/oMfugoRkgRgp+tnTSemPXyP0XI1Fsy328LxFOkOIituo6eRatayTlVs3rUb
	 WZIt/GdtxEgKBrOCPfNPe/MnFzsl+WxB8Ez9VSEM3zPbgwOzHmKpgbDBqDls7662Y
	 qhaAWSuTnMUDZIOn2hCOldihr/eWTCF1fe62uIf7WDX8TGMO1dTnwjZRmulGOMefV
	 ijzuuWS2HKxR9VUku437Ph3tRrEqqZJMBrxdkVukoGhXqJw3G+2A+4djNI6/ZRnEY
	 dKNaIdQ+OJStfRAy3Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MNbox-1xmnpX3Jbn-00KjkD; Tue, 08
 Dec 2026 20:57:08 +0100
Date: Tue, 8 Dec 2026 20:57:09 +0100
From: Christian Ruppert <arc@gmx.li>
To: Will Porter <mrwillporter@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>, Nikita Tarasov <nik@tarasov.top>
Subject: Re: [PATCH v3 00/21] ALSA: usb-audio: Audient driver and iD14 MkI
 support
Message-ID: <axhhDyEapBqfExRW@khmer.arcnet>
References: <axb_SuI8Sxm0g1QY@khmer.arcnet>
 <20261208030042.3750404-1-mrwillporter@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261208030042.3750404-1-mrwillporter@gmail.com>
X-Provags-ID: V03:K1:12IF7+5yuYa64iuNim5a+dUTkVOlQOTTRZ4TqIwrM4sCQ0o9l0l
 DW1PWTIoLoM6F2u6UrHgNe8qD+ojSo/K+qO2a1rXuaDG5HRoqtyg8T1d7reSN/ZCdOcJR2w
 3LFfB/Wk8FTizrTEeBm034nY8/Ulpkqiuvb5pBrXSq0f0Rujyi+EHP0wPLR546D8sHbEUMk
 PRlDTnogYcc1eHg8AZ9Lg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:6VSajcPodTA=;dp4H2+3datoM5LpQNEmkLtW9ica
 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

On Mon, Dec 07, 2026 at 09:00:42PM -0600, Will Porter wrote:
> Hi Christian,
>=20
> Thanks for the answers, and for testing the series on the EVO4.
>=20
> On Mon, Dec 07, 2026, Christian Ruppert wrote:
> [...]
> So v4 patch 22 now does what restore_mixer_value() does for the
> generic controls: on resume, it sends every cached value again,
> readable or write-only. It has no flag or special case per control.
> On the EVO4 it writes each cached mixer channel. On the iD14 MkI it
> writes up to 13 write-only channels and up to 56 mixer channels. Like
> restore_mixer_value(), it also runs on a runtime resume.

sounds good to me.

> [...]
> The callback takes a mutex of its own, and our get and put take the
> same mutex in place of mixer->lock. The reason: a generic put holds
> mixer->lock while it resumes the device, and the resume calls our
> callback in the same thread.

Not sure if I fully understand this but I'll pay special attention to it
when I go through the patch, it's probably more obvious in the actual
code and it's difficult to comment on locking/concurrency issues without
seeing the actual sequencing anyway.

> [...]
> I'd like to keep it in v4, if that's OK with you. Patch 21 drops the
> restore that the generic FU 12 control did on resume, and patch 22
> gives it back, so the series never loses it. Could you test v4 across
> a suspend on the EVO4? Your Tested-by is for v3, so I will not put it
> on patch 22 until you have.

Fine with me, ultimately it's your decision. I'll see if I can test v4
across a suspend, never tried to suspend the device so no clue how it will
react.

> [...]
> Here is what I'd add to the patch 14 message, after "In preparation of
> id14 support, add control value caching.":
>=20
>     The iD14 has write-only controls: a GET on them stalls or returns a
>     value that is not the control's. The driver must keep the value it la=
st
>     wrote and return that on a get. The EVO4 did not need a cache: all its
>     values are readable, and most are volatile.
>=20
>     On the EVO4 the driver now caches the mixer. Cached controls lose the
>     volatile flag, a UAC2 status interrupt clears the cached value, and
>     mixer->lock serializes the transfers and the cache.
>=20
>     sashiko-bot found a race on elem->cached. The status interrupt clears=
 a
>     cache bit without that lock. A get that reads the device at the same
>     time then sets the bit again and keeps a stale value. The generic
>     USB mixer has the same pattern. A separate RFC will fix it in the
>     drivers that have it.
>=20
> The second paragraph answers the bot's other point on patch 14 (the
> EVO4 changes). Is that OK, or would you change it?
>=20
> > I'm not certain, however, what details should be added to 3, 4 and 5
> > without making everything overly verbose.
>=20
> I left 4 and 5 as they are. With the Fixes tags, patches 3 and 8 get
> one paragraph each, so that the tag has a reason. Patch 3:
>=20
>     Move the access flags from snd_ctl_evo_info() to the control template,
>     so that they can include TLV_READ. This also fixes a bug:
>     __snd_ctl_elem_info() replaces uinfo->access with the element's access
>     flags. So the VOLATILE flag never reached user space, and with
>     CONFIG_SND_DEBUG the assignment in the info callback triggered a
>     snd_BUG_ON().
>=20
> Patch 8:
>=20
>     Before this check, a short read returned a partly uninitialized buffer
>     as a control value, and nothing detected a short write.
>=20
> Patch 10 stays as it is, as you said.
>=20
> I'll send v4 when you are happy with the text above and with patch 22.

These sound all good to me.

Thanks,
  Christian
