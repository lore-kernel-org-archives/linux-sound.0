Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276964;
	b=ID/1uGrbxOELJ7rdOKym+WX3tnslnuSJMX1C7kaVzcaWGxfa9Qh8x9MsPhhPu3/ImYrV
	 fs8FqDmrdmbb4gPewsfxC6cShxjuEdwmP2MPL458GhxNl0SlQJXflaH5HyQWmRv+SdrmF
	 GTzTDIDl7Lprj+/X4HoKxbGQQTmKh/XEP4gc7TIufalMJnnBxa0UkHiYcUSyzzrvFY+i8
	 legkgY0YPKnNofkG9T/XxBFY5fw2mhW6Z3lyp/rkELw7L9rxn6or0VQqww5XDNuY4iErZ
	 7JdfvhUzmxPWpN/KUpRaKGe9rf3hMdYuI9asuTlSICtrxLAtosRglzzMStp6GZgbRIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276964;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport:Content-Transfer-Encoding;
	bh=OzWyeur5E+JLL+ArzPM5g4WRSkcoT0cRa1GVmQd3Vgo=;
	b=zgeNZuC727mZHYKmL5tCU3vu0MDRp9rjsS86R/gmG8atJBv6xF5n+n8w/W8LzQjmjvNg
	 miUsffy6z9JbxjoYSjMhkBEXhi9e6UDl9tTs4EgFPYtnLFvAHa0lsbrR3G7qY3fPxFK4b
	 cR4MragTrftEK7QvHQwjy3kEOIaZBbtouzQkXxcIWpLS++o58DosoluduVFOhnRBO3HG1
	 AelGDOm1OxRD88xP0UNfCGdLXM/kQbYAp3+j/b4sSCnISasMwv4l4qW9zX+utzNCcGxjM
	 6T3SBle5U+10rFPind+HJnDaMyK7ugAhBtUPx430BHlrReLd8vJ+7Z+s2kC555bRFVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.li;
	spf=pass smtp.mailfrom=gmx.li;
	dkim=pass header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b=RPi5VG8I;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD692606A68B
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 19:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD692606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.li
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.li
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b=RPi5VG8I
DKIM2-Signature:  i=1; m=1; t=1797276961;
 mf=PGFyY0BnbXgubGk+;
 rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.li;
 s=s31663417:rsa-sha256:A+iFEkhxGihBjYWJy3WWfxjoDNnI
   QLzLDKdhjM9oOsMFYu5cgULskyIZA/DglZb/CG2WJfOCpOGFN1/AhPMawWZSVt7m6NR/1tDR7wS
   09gwpIq+5zXvHO5pB9LWZihfMR/A6MwlrRn548F6QIekkIpeLvW0hLqAdV5iRkpcE50n6eMFw8a
   YrHENpUxC1S5vA0VqXoVEu74h3hMmfZkebMBCyEk2T5kU0OreUahkEaXJjzxI8BxSxE6JcU33r4
   8K6Yn8JWUT7S5Cj7xPQdz/C8C0HuPmZ/reihuqVCBZbtWfloNXI7ANancptq2ZYZQV+DoGiT5lD
   FOq3skkPP25Wng==;
Message-Instance:  m=1;
 h=sha256:
   oFW6cJC5BbXR6pRJv0o9Yz5jFtRoFk9V/OpPs+WCcQg=:
   1fg66MZ4Oax8am5JYaEqv+yg5Fdt+vSXfU84HZ28Bgw=,
  sha512:
   NS6HstqitfVrGRjJQKc1+dd4ZsUsxhI0XJ6s1I/UEfnFqztYS1JGnWGMgGEdnmtX5paD8pZ+X+in9e/AzzuZYw==:
   yzlpJeLvahd9M6Jcfgiq1KiwdeUMx7XHkCVRjmNxXn4qdauURq2E3+o1VTGfm+J+obLlZppLCdEP+a/7uIUv0w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.li;
	s=s31663417; t=1797276955; x=1797881755; i=arc@gmx.li;
	bh=OzWyeur5E+JLL+ArzPM5g4WRSkcoT0cRa1GVmQd3Vgo=;
	h=X-UI-Sender-Class:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:In-Reply-To:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=RPi5VG8IhCUNuUk+GV02ekwmKKhuKaRd0cvnAS2liEFG6AI6xMzyTyy32mz/0m7j
	 /CHBzZvp2Hu5T5FyCSqODCuETc5z/I6UTN7Y+F2n1bUSD9SX894JFcuTfBaM4bKnc
	 zv9Wo1rKej6xp7t6Mv+0q0TmkxeqWkSRYrx9pHU8ia+AF1JlCcF29WnMUR2VH+qb3
	 sbPwT+6NAZSOXiiPPFc2Co+Y5PY/Es7Bm2rnfbLNjgYR33cqNtziaj9d2rnIDrZBr
	 Yz+KhESYV/bdeC3yJlVwccBAMQQ62p5LvrIYtKs97o96fCsot3fGDcQmv9BD6+bHc
	 A5Ne3vfrrpCI91FJAQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MVNB1-1xnsRI2ZKJ-00SRFa; Mon, 14
 Dec 2026 20:35:55 +0100
Date: Mon, 14 Dec 2026 20:35:54 +0100
From: Christian Ruppert <arc@gmx.li>
To: Will Porter <mrwillporter@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>, Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: Re: [PATCH v4 22/22] ALSA: mixer_audient: Restore cached controls on
 resume
Message-ID: <ayBFGiyn27C7oP1V@khmer.arcnet>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
 <20261213050334.4145299-23-mrwillporter@gmail.com>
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
In-Reply-To: <20261213050334.4145299-23-mrwillporter@gmail.com>
X-Provags-ID: V03:K1:lZZNruCu/C2Uy1ZWxIoGcjASSbUTA0NI1q6QYTLq7h5Y7pMdZJC
 OSsFS2fF7ZK9HPXPmfGjLrPj8uwaalQcwCxwCCP/KAxGifCeZB+71pawUjTS1q/agTTMPCd
 0JFwY1bk/TjLVSQnAWzmXCWysi6kTP4/Qd52NntW4moRn7qV+AF3IDX+Gjv4Wy2IBspOsUD
 nEF9oTJQV1N5rtQzbM+SQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:iiXwf2owvzo=;a9jYy9tz/8iGeChtsTB5gsyE1wo
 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
Content-Transfer-Encoding: quoted-printable

Hi Will,

On Sat, Dec 12, 2026 at 11:03:34PM -0600, Will Porter wrote:
> The driver sets no resume callback for its controls. A reset-resume
> can keep the card while the device loses its state, and the cache
> then disagrees with the device. A get returns the old value, a put of
> that value on a readable control sends nothing, and the write-only
> controls keep their power-on values. Replacing the generic iD14 MkI
> FU 12 control also dropped the restore that the generic control did
> on resume.
>=20
> [...]
>=20
> The callback cannot take mixer->lock: a generic put holds that lock
> while it resumes the device, and the resume calls the callback in the
> same thread. A get or put can also run during a runtime resume:
> snd_usb_autoresume() returns at once when chip->active is already
> raised, and the resume raises it. So the Audient controls get a lock
> of their own in the mixer's private data, which the get, the put and
> the callbacks take.

OK, the scope of the new lock is clear now but I remain confused about the
bigger picture:

The vast majority of USB mixer drivers (including the generic one) do not
grab the global lock in their resume calls. Do they rely on it being taken
by the triggering function and does this cover all code paths, including
snd_usb_autoresume?

If yes: Could we solve the issue by reordering CLASS(snd_usb_lock,...) and
guard(mutex)(...) in the audient driver instead of adding this new mutex?

If no: This should probably lead to another broader discussion about how
to fix a design pattern used almost universally in the USB audio mixers
and which doesn't belong in this patch set. Possible solutions to examine
would rather be adding the guard into snd_usb_autoresume or systematically
placing CLASS(snd_usb_lock,...)() before guard(mutex)() everywhere outside
the audient driver.

To be honest, I'm a bit scared of duplicating the global mixer lock
because, at least for the EVO4 and the forthcoming ID14 MKII, controls are
split between the generic driver (which takes the global lock) and the
quirk (which would take the specific lock). This might lead to chaos and
bugs if (present or future) generic code understandably relies on the
absence of interference while the global lock is held.

> Signed-off-by: Will Porter <mrwillporter@gmail.com>
> ---
>  sound/usb/mixer_audient.c | 128 +++++++++++++++++++++++++++++++++-----
>  1 file changed, 111 insertions(+), 17 deletions(-)
>=20
> diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
> index de076f3833b17..ae17efdb15186 100644
> --- a/sound/usb/mixer_audient.c
> +++ b/sound/usb/mixer_audient.c
> @@ -640,6 +640,44 @@ static inline int snd_audient_set_cur(struct usb_mi=
xer_interface *mixer,
>  }
> =20
> [...]
> +
> +static struct mutex *snd_audient_lock(struct usb_mixer_interface *mixer=
)

In case we keep this code I would make this inline as it's the classical
case of a pure typecasting convenience macro.

Regards,
  Christian
