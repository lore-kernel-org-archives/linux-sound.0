Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669275;
	b=m9cwgVqqqtB9PxvVP8dmXCJIQemaZQk8Nws/v8zqeqzBTHR6BpaOag34XgSTnR4Ojcba
	 /UZ1NITQmQDsUq6+EHeUHcKQz153Scsy3EMjCwPlEQWn4XWez/u8IB7dyuDo18c5x80za
	 NJhbi8G7Xa5D4JDsthkTh3vcTNIQzGF+g+Q1oVfLooAN/Kj3tJCyy8FAtZ0lirlPyZp86
	 Tu1YFUXDgzAkumdVIBKNhwXea73EJMEZe7pGnGWZhXDpIBhA/CgqgI4ddlm//vskaa+eR
	 tFnsiGjWH72zpxE/ylvUuy533FpM44wht/6+AYT68nebllV9A3iYLwmzATU3O1lS80g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669275;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport:Content-Transfer-Encoding;
	bh=qY76ev1ui7hPiwDsAWz8tDPX1HURRXSKjO/+8ZssMrU=;
	b=pJKClhShDjZxWvtgpRWSl7WNdMMJc8rfwz2aZ9pX9zkKr03t6hQzu4eqK8FNzwS56kuK
	 HKcv/E0Kpcg9599K/XtSH88OxbpsJ/rwoz1rPzKz3csl/hp2A5ZqVTWDP3AurH7nt861b
	 Pi2V9eCpVw6jNCH5jGCawiN5+DZyfBqGKylOgXZOVq+xFvEbIVvYP9OEgaCzXbqji+IWh
	 Yeip/UrMzSaa6SDtPNt8tToqU7Uuqk9oDxuoQE5xWf3gSLRFElSqy/4JQQxvhZAOnHLfS
	 Solm9Lg5cPfuD1zKeeLXNNjLYxwE3PKj9mXMKJuvwBgJ5xpqOXJksGvd1jbDhLrHHPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.li;
	spf=pass smtp.mailfrom=gmx.li;
	dkim=pass header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b=V5EVycGB;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9DA606A686
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B9DA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.li
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.li
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b=V5EVycGB
DKIM2-Signature:  i=1; m=1; t=1796669272;
 mf=PGFyY0BnbXgubGk+;
 rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.li;
 s=s31663417:rsa-sha256:Cl2teT4FoetvBmMQB3Uv4gONY+bM
   P9Z8woJYc8NcojQNt8waxFFL2oy6f+nl4TaQ1se3YApegCkQYziq+Lw0wYzzf5GK7SNJY8AgCyO
   5zGUL50FmM3Ynxr7HH/B6e/A2zoKtRnLkDtXU3Kl3DaP1wXIYsZR6U4EH+gV2doAup87LjOXmet
   jaXi6C98v8YENHqMC0OkeEUT1m8bPSFEilTTHVXp/W4Ff2MMqebsU3bO5C/iroB0wQ9w5g2Htl7
   7EBRwZIZotEdL2ygCm8UkLpccO3TK3J2+MJRBwJe81isGcCdVdDj0geWWDdWphrcCcxbzaRl+Xa
   I+Uxm3Fxpsi1yg==;
Message-Instance:  m=1;
 h=sha256:
   +SWcoNe0Si8hKn9336fe2r15o7d1R6eVs1gsUhtRQas=:
   f/uPIaI5o0K/9CQL9PZzsStZWaPtl9xANOIfX2g9dW8=,
  sha512:
   B/S6PCxTFbG2z+bCYgQ4fwmOfNRt0IK1lfDFYry+eHurUKQn0xPBR2dN1vS3aEvuTu1cPfCRxliPiG5RTYomJQ==:
   5dyE/mHRuUsznhzb402v28dE6d33QibCEULjmWAfpMg5wWWWdRpS7B/tdGKXLY991Bpr+3P3BBrjMqlMbyKYGA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.li;
	s=s31663417; t=1796669259; x=1797274059; i=arc@gmx.li;
	bh=qY76ev1ui7hPiwDsAWz8tDPX1HURRXSKjO/+8ZssMrU=;
	h=X-UI-Sender-Class:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:In-Reply-To:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=V5EVycGBdPQiY1T5Sb2OKPg8BQHcbx4qWaQlq4Ho/tecHLLHAfB1GPHLVlMjcmjq
	 lfbrw0kT2n4VdjXfS+5gVgkLHt18HNpheRapQZKKAZw+rrVD+RlEIx5f3gUuvfHMB
	 kyaJWN9nhQ7QXG7bMroE937iJOEydKtyrJxNz+KxY5/mUf++siLrWHHVO984/Yqfr
	 4PhyiA0ZUTuArI3KgXpwx40aWhhSnyPDCOV8U+YHTcZo+dkLw5VHK8wYw05+f2Tro
	 mNL1HhguxL2e29m1yaYH9gwEjtw5MN2s+s1evxiuC4t1VaME1iUMlq/4I4u8/nel+
	 8Mbo+GIyyULEVAuoUA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MzQkE-1yMoWZ0RpA-017ozF; Mon, 07
 Dec 2026 19:47:39 +0100
Date: Mon, 7 Dec 2026 19:47:38 +0100
From: Christian Ruppert <arc@gmx.li>
To: Will Porter <mrwillporter@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>, Nikita Tarasov <nik@tarasov.top>
Subject: Re: [PATCH v3 00/21] ALSA: usb-audio: Audient driver and iD14 MkI
 support
Message-ID: <axb_SuI8Sxm0g1QY@khmer.arcnet>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
 <20261206191248.3615867-1-mrwillporter@gmail.com>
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
In-Reply-To: <20261206191248.3615867-1-mrwillporter@gmail.com>
X-Provags-ID: V03:K1:WgzB+F9DMWQxmtPDSUykLVTDQaJgY7Mo90+xIei5VojCNk7fM4G
 6Tl60swc68cjZ/vbeUueO4e59ef81v4ZktReCA+2wLA036x3RuGz0hQWsyH3/XWZj/hj7FW
 +ItFeBH/cSilOF85NQONs0e9F9foItckFPbQL6s39VzQQkgyjmT22VbiHJrXPPUSBPg4IHK
 ALx0eCo0huQSTs3Qc+uSw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:j1LxzIrRRMA=;miOom6ViTEnGW+/eszGQ8xxYKQu
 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
Content-Transfer-Encoding: quoted-printable

Hi Will,

On Sun, Dec 06, 2026 at 01:12:48PM -0600, Will Porter wrote:
> sashiko-bot reviewed 11 of the v3 patches. About half of its points
> are about commit messages and Fixes tags; five share one missing
> resume callback. Below is what I'd change for a v4, and some
> questions for you.
>=20
> My patches:
>=20
> 1., 2. [...]

Fully agreed.

> 3. Resume (patches 12, 14, 15, 19 and 21): the driver sets no resume
>    callback. After a reset-resume that keeps the card, the write-only
>    controls are not written again, and a put of the cached value on a
>    mixer crosspoint sends nothing. Patch 21 also drops the restore
>    that the generic FU 12 control did on resume.
>=20
> [...]
>=20
>    The cost: after a reset-resume in which the device lost power, the
>    mixer shows the device's power-on values, and the other write-only
>    controls show the last values sent but are not written again. Only
>    user space can write the user's values back, and the usual udev
>    rules run alsactl restore only when a card is added. An
>    alternative for the mixer is to read each cached channel on resume
>    and write it only where the device differs from the cache. Would you
>    prefer that, or the simpler version?

Not sure which one that is but my preference for this kind of things is
generally the most generic implementation with as few special cases as
possible, even if it means some additional reading/writing after resume.

IMHO, we can also submit this as a follow-up, no need to include it in the
current series if it's a separate patch anyway and the bug it fixes is
rather cosmetical.

> Your patches:
>=20
> 4. Patch 10: the boolean get now returns 0 for the channels that the
>    device does not have. On the EVO4 this changes Mic Playback Switch
>    channels 2 and 3 from on (unmuted) to off (muted). Is that what you
>    want? If not, I'd read those channels as a device value of 0,
>    which gives the old result.

This is actually one of the items I was referring to when I said "can be
addressed in the follow-up". In principle, these controls are don't care:
The reason they don't exist is because they don't make sense in the first
place. I only kept them to stay aligned with the number of channels in
controls handled by the generic driver until I decided what to do with
those. Previously, they read the minimum range but this was just a
placeholder as well because it's what the device returns on these constant
read-only values.

> 5. Patch 14: the bot sees a race between the get, which sets a cache
>    bit, and the UAC2 status interrupt, which clears it without
>    mixer->lock. The iD14 MkI control interface has no interrupt
>    endpoint. Does the EVO4 send status interrupts? If not, I'd leave
>    it as it is.

This is a very interesting case and a beautiful proof that this bot is
actually useful :) It's a true bug because the EVO4 does send events on at
least some of the controls. And this bug seems to exist without exception
in all USB mixer drivers that use caching, including the generic one.

The fix would be to move the set_bit to before the get (and also set!) and
clear the bit again in case the operation fails, as so:

>	set_bit(cidx, elem->cached);
>
>	ret =3D snd_audient_get_cur(mixer, ctype, cidx, &buf);
>	if (ret < 0) {
>		clear_bit(cidx, elem->cached);
>		return ret;
>	}
>
>	val =3D le32_to_cpu(buf);
>
>	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_SIGNED)
>		val =3D sign_extend32(val, 8 * ctype->len - 1);
>
>	*value =3D val;
>
>	elem->cache_val[cidx] =3D val;
>
>	return ret;

This way, the value will simply be read again if we lose the race and this
would also have the positive side-effect of not leaving any potentially
stale cache values after a failed operation.

However, as this seems to be a more general problem && it's not a critical
bug && the faulty design pattern is the same in all drivers && above code
might be too obscure for a general solution, I suggest to leave it as it
is for now and submit an RFC with a fix for all drivers after it's merged.
This would decouple a specific (and possibly longer) discussion with all
concerned parties from our patch series.

What's your opinion?

> 6. Fixes tags: it suggests one on patch 3 (the access flags move out
>    of the info callback, which also fixes a snd_BUG_ON) and on patch 8
>    (the length check). I'd add
>=20
> 	Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
>=20
>    to both. Patch 8 comes after the rename, so a backport would need
>    adapting.

OK, why not.

>    It also asks for more detail in the messages of patches
>    3, 4, 5 and 14. Would you like to change any of those?

It's true that patch 14 could use some more explanation of why caching is
important for the iD14 driver (write-only values) and also that it was
previously not implemented because all EVO4 values are readable and most
are volatile. Let's also add a note that the bot discovered the race
condition on elem->cached which will be addressed more generally in a
future RFC series.

I'm not certain, however, what details should be added to 3, 4 and 5
without making everything overly verbose. The intent of these should be
clear from the existing messages. That said, feel free to complement if
you can come up with something of substance.

> I'll wait a few days for other comments before I send v4.

Agreed, let me know if something else comes up,
  Christian
