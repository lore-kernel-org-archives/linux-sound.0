Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363868;
	b=gjk+aCijjzyN2jjQNb6OcGpX4Oa4BKeefB2MVsMIb6JWf6KkLkf5RnKCiuhCWaTIhmu3
	 MJqaSOwCWIZWBHfS4HiCC6qS0BrT+TTInUZUUqnar9J6IzqXwzjul5JU95mi/jw1rFJ7U
	 bFTwV3VY5XoFI2tks2jqXJs6gp8MJu+y1Zpi5ZLg7GveLi9auZ0utAD91fiZqwAui8gMb
	 SGO7V2f6LooTPVv6iGuogxu8pKWS14wOR6AtCY3MI5cq2m6xkoTfRgD1sJ+6NJ9IWQAls
	 OliFNpNbV/eQlj4Use+Dz1JkZb8TVM0NJ9dCEDstLiLoqtHqdmHJGA/1nPJd/GJppxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363868;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=MvFGsxwAjw5bdxGlzzEuG/IroutGMRFAS48rlEAUeRk=;
	b=Dhy3WsbLOIMIg9htCqXjhuMS9ut+50NTsxU9xAGsDmeN79eBZWqrC8WL6807sUb8Pxaw
	 4UFUIvwCRuokh9DiPNyIxYKcCsmYV8rHdvHu+I3UH3j0fEVp5cgzfrdxRn9NJt6rAK4Kx
	 jqcvr45W3mcaI0BUx/GNNVRBsHix3haIxh6RPh52vONSRGo/th5+aHhqNQF9nGDJUsPUL
	 0L67w3EOb4/1BIjp4rEnzoCSNkyXmbUcqomJsegjjGtjXh2bBNXORq0Wm3xP3SmOkTUOW
	 1fmn/w9kHvyZ2oxj1kefrlmlooP7d1fNEFiBCWePsj1zdXpzJrgJhSx6ftwv4OKnoxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.li;
	spf=pass smtp.mailfrom=gmx.li;
	dkim=pass header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b="cg9fTw/t";
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5FB606A6BB
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 19:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5FB606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.li
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.li
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b=cg9fTw/t
DKIM2-Signature:  i=1; m=1; t=1797363865;
 mf=PGFyY0BnbXgubGk+;
 rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.li;
 s=s31663417:rsa-sha256:SNxTNC2cxyO4IawIMyQ0MIScTtsQ
   dYyfOCA9AU3UFnRa2P7uPmRcvLfmDQrYgk6SuOXJKMOl3x8jdPmfPzhINwTxIv6mnI7UayAUljv
   hB8nHdHRPltBKHUTpNFqQLfpsROgJkCihA5Iwiy2ousk0tcl5TOkD470iFbuf10ipRqyLvdWD7M
   NZhSXl8PqeOk034nGpUOmG9Hubr9fZ8yQI+X1EJY4i3LJoJ+qqNPq6t45BAJzkdV+oGo0W/f922
   1iRJqMUVoD+IJoBwNBxen4vyGMwMC1y62vR4Bfkg9ms/ezJCz907p2aN1Q1/v0PA5go1mTVt8KE
   hvYpyjk50Pua9w==;
Message-Instance:  m=1;
 h=sha256:
   MVAYv5XHD6YSzAG5m21OPVoSfZCS9n1ivzdeqtIALwU=:
   rmwwgOJY/DitmdgBjG7LGodwvQbWgtbpuKFDmF3OfqU=,
  sha512:
   3RHHZp/QDu100vreOfVIZuWe5Hsw6tgH1eueWEVuNB8eswTf5+6QpDQ8V7m67KHWjFqPwVXyFUlcyqbZ8uaS0w==:
   Q97F/Wi5MnHEn01Bk/ohw/nhO1Szscpp41K9Wp1vrbV3IqOUDf7aVTNVm6dfUHYVjpzWO2FjHTIleVSUwxeSHA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.li;
	s=s31663417; t=1797363860; x=1797968660; i=arc@gmx.li;
	bh=MvFGsxwAjw5bdxGlzzEuG/IroutGMRFAS48rlEAUeRk=;
	h=X-UI-Sender-Class:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=cg9fTw/tCKXTsm93YlL0c1s4f/pvZd3YB5uyCnUBLxf2NgR4nsYIhb2xF0pONhFt
	 eVDZ/hvc1JoFyq/y6umgnQXK/D2RMrJME1ke/QcEyf7UUh3ZAW5xwODQVpYwWWawo
	 7frRLQdLAYN8TxOd1b4pFY5ljsqgCjq4i3tAmB0rHohUeGX9US+FC56yFSXNyWTeq
	 kYLPBMCEz0WiIGkl8mEjCDokk/QAwswh/HhRIRwKQo5PuYvEf1lp+sMtaI9Gh6zw4
	 jW/K02SWnezhbwY+h2fHuAb+mpvMWuZtvbrP/TcGlijpGchhIuuTHv/1H49TNJk5i
	 ic2LpUBlL941czj8Pw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MmlT2-1y5VPm2eP8-00ajnM; Tue, 15
 Dec 2026 20:44:20 +0100
Date: Tue, 15 Dec 2026 20:44:21 +0100
From: Christian Ruppert <arc@gmx.li>
To: Will Porter <mrwillporter@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>, Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: Re: [PATCH v4 22/22] ALSA: mixer_audient: Restore cached controls on
 resume
Message-ID: <ayGYjq47yb2rs4lu@khmer.arcnet>
References: <ayBFGiyn27C7oP1V@khmer.arcnet>
 <20261214223651.816795-1-mrwillporter@gmail.com>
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
In-Reply-To: <20261214223651.816795-1-mrwillporter@gmail.com>
X-Provags-ID: V03:K1:foMzJGLNgY/+NhKUWq3w6mU8+ECtdJt/SNqTnvgsOw39aRJkzTh
 qNtY0K2S0UJWQDz1N7kMiL1AddeKsLURc0Rip0fsIJtBIi5KXS561LExXa69FWYt7lYURWD
 /ck0yWT+JPB/Vc8yxEJCtBELRuOIysSmcfs2W6hr500Lf82bhSskXXpBhwQOHkvM7EaaSwc
 puctOdvBSCX8LxlY6SNVA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Z8e2Tz2jnmA=;QvgrraPEUq277+Bj4MDXvI/C4RY
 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
 OKnAe2nlt3ooUCYhe6vbQ=

Hi Will,

On Mon, Dec 14, 2026 at 04:36:51PM -0600, Will Porter wrote:
> [...]
> The new patch 22 is below. On the iD14 it passes a system suspend, and
> runtime resumes while one process reads all controls and another writes
> one of them. It also passes both with an injected write failure. The
> race with a PCM open is not tested. Is this OK with you for v5?

Looks good, I'll find some time to test the full v5 series with resumes
this week-end if you manage to send it by then.

> For the broader discussion, on your two ideas:
>=20
> - A guard in snd_usb_autoresume() would deadlock as the code is now,
>   because the generic get and put already hold mixer->lock when they
>   call it.
>=20
> - The PM reference before the lock everywhere would let the restore take
>   mixer->lock. The new GSX 1000 quirk uses that order, with a lock of
>   its own. But I think there is another problem to fix (see below)
>   before we could use that order everywhere.
>=20
> The problem I mentioned, for the future RFC:
>=20
> An unsent version of this patch took the PM reference first, as v4 does.
> With it, some gets on the iD14 failed with -EPROTO in 3 of 10 runtime
> resumes. I suspect that a second caller of snd_usb_autoresume() returns
> before the device is awake, and sends its request too early. With
> mixer->lock first I saw no failure in 10 resumes. That is a small
> sample, but it fits: a get that takes the lock waits while another get
> resumes the device under the same lock. A PCM open takes no lock, so a
> get at that moment could still fail. Maybe one change in
> snd_usb_autoresume() can fix both problems.

This would definitely be preferable to changing all the existing drivers
and then making sure the locking/wakeup order is correct in all new ones.

> Shall we put this in the same RFC as the cache race with the status
> interrupt?

I'd separate them in two different threads. This will make the discussions
easier to follow and also make the fixes more independent if one of them
turns out to be trickier than the other.

Thanks,
  Christian
