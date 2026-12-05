Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796510133;
	b=Oh1qM1XKiJCUjOOburyu3krWnWvk9dPQrJcRNxGTNXv4YR/k1FcKsRrQbN5CmDyk9iGJ
	 HsBO051HSESKxbyKPxKOyL6dZWR278bAyhFgTnQ8uW5o4DrGIO34SctT4ozJYGanm6Lmh
	 tcNokktjgwLypkJcDZyzqPQxCWr25WRoqGJ6XjlcjRujJfMlWrP0tHH9UEMVVg1Ly1+xo
	 WxXGouEoHDWJy+EPREymbfuZtHqavvjw3al7CzP1ya30xF8lyAi8EuimH3PCAKtt5oGt8
	 7RBj+ik01oGfFkNyY0Ktr6hoA4mzcA9WRDFlvsJwKp3XFWFzWDJ9MBWGKtHzFjiDHQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510133;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=3boPXgqibggYALPjwCPSGjBpHZVApahvakavN4HZgIg=;
	b=KXjmACpfkzXny8QdSyHu6VvCy75VAAfVfgo0ZzFis0nBLFyJSQ6W5WvbaeDZ3QsWjhrV
	 16sPCUkZOYuxamtiTfrePsk6mMqGk0jfHEt9IkY0YDM9x9daK0rSldzoAYW+/cOR4hERX
	 BpJY1YRuIJKrJOYQs6/QoO2HqoeG7r5ijny6ZRSBWZmKP7bOWinbTrHNBTUgYdG5OcsR1
	 /xx5FozT/lqbdW7I30NTUJa3QhnHqLBNlhbUFAIakOK7GDCKwhgygPBXZhPphH7m6LlOr
	 hUQNTJwwg+lxmN89PiK+c0eqt1Vc4mqwo/nooY2RkEayk5MF133PXK7l8aSPFbuaBHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.li;
	spf=pass smtp.mailfrom=gmx.li;
	dkim=pass header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b=TenEnk4I;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E18E606A32F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 22:35:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E18E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.li
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.li
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b=TenEnk4I
DKIM2-Signature:  i=1; m=1; t=1796510130;
 mf=PGFyY0BnbXgubGk+;
 rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.li;
 s=s31663417:rsa-sha256:CyUtBB1WRfEbxl6/rVqFaRE3dOcU
   ByZtVXoJWR9gbFUi0NKjzDZVHEGopYNWWMWZQp5yvpYId7xFCZ4azJqeclVDopcooGOppw1Erwu
   HUJs974df94uWnnf1qgzKhNWQR9cci0Dncm7tPcMkBpiHz5YTnve9xtFAKN5OgyE8Dc7x3Kcxq/
   HGbOMxxYEOps6x0uxjmzVYGFWmlhN5v5U56EpBGt+XzWou2FDw2vjyJwCok1VqPteM8Z4sRYI6f
   1zWh2fNdI23qjtElwk/Kek4yBEhhYRP5f3hVfSlvtPGkZ0LENF8DgLDTs/+YGJy4WHzHWzsp3z7
   w9ep7Y9aKbhbsw==;
Message-Instance:  m=1;
 h=sha256:
   mz4kk0HuPJegSJ04TRkkr2CQr+k9Nvn82hwmQeVx/fY=:
   VwGL/0egcxk0cUZT2xgGBen5Hbumcp/ZHnZGYS7a4YE=,
  sha512:
   UkdkRdnamAX7PDbNEwCLTBbIVDbiRWnoiPM5213A8iv48+GjbcARRxrQDKIhtFiEIccHp0vNk2E/iNSceVymnw==:
   s31A7Ty8U6kVzEzsD+ozovyPwr8OKPb81dYTjAWoVNFN4+tYysCYypgE5FK+hmBTekI0w0JzkvITlBm7CfXU8w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.li;
	s=s31663417; t=1796510122; x=1797114922; i=arc@gmx.li;
	bh=3boPXgqibggYALPjwCPSGjBpHZVApahvakavN4HZgIg=;
	h=X-UI-Sender-Class:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:In-Reply-To:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=TenEnk4ISa0UmxHpPIYmM9miaQmF+ZxstJT1ssTx8f/56tZ8DkEnGCbBodmuLwO0
	 ezfeJmC4ZCKRWHpkbPKsjdtvT56gbKsR6QUsjtKwZM/WnvLegsSsL5F5nlbDWWgHG
	 5VCyFMxKFC4k2J5mciJldQXb5/Hu0kSMNPb3iOtFg2VdJe16ICzk1KLjiaSf83CDk
	 Qz8jRAlVTSjpiKA2mgVhC2uY2JVvNoArOAxyJSoQl3iMCsF5AgUnq40a0ld7ucjC0
	 pOCDOFK0KrKD94Cf3d4DOEwADAMW2VqfVPLqcXIzrpTRlojPxDm19ic+9xYR0cZnI
	 xTeVwrMAPfPhhad4pA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MXGrE-1xxipI1JHS-00Md7e; Sat, 05
 Dec 2026 23:35:22 +0100
Date: Sat, 5 Dec 2026 23:35:21 +0100
From: Christian Ruppert <arc@gmx.li>
To: Will Porter <mrwillporter@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>, Nikita Tarasov <nik@tarasov.top>
Subject: Re: [PATCH v2 00/21] ALSA: usb-audio: Audient driver and iD14 MkI
 support
Message-ID: <axSRpI1w8OgULqD7@khmer.arcnet>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
 <20261130180828.2995520-1-mrwillporter@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="WgruGLZs9sJ5MFle"
Content-Disposition: inline
In-Reply-To: <20261130180828.2995520-1-mrwillporter@gmail.com>
X-Provags-ID: V03:K1:dKmrVS5k/6/F/q20EFOSif7vN/jlrji27T5bTqCucnIZdhed5mU
 P6zn4uAHWiwZaVreggn6151il8QTHHem3TwRgeoCTlkbZWj3RDhOVZIgxvM0D8aaJjHci69
 4NNdunzxXOnOZdCrv4XsnEMsXdSZZGi1EE3RZr/IKtT7kRTghwyL3zBQM5xBxP4UWp/c17Y
 SnfHgtyT/BVMwZcvxh+Gw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:WG5MyJMo9Qk=;5h9NASvB/y7zIPiCb2QiP1CdAyy
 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

--WgruGLZs9sJ5MFle
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Will,

I checked this set and it looks good to me. No comments, cosmetical and
functional improvements can be fixed in the follow-up as described in your
cover letter.

Tested it successfully on 7.3.7 and 7.4-rc5. Ok to fix the three
sashiko-bot issues and resubmit as p3. I'll re-check everything as soon as
I manage (I might be away for a few days here and there in the coming
weeks).

Thanks,
  Christian

On Mon, Nov 30, 2026 at 12:08:28PM -0600, Will Porter wrote:
> Hi Christian,
>=20
> sashiko-bot flagged three things in patches 2, 4 and 20. I'd like to
> fold these changes into a v3. Any concerns, or would you rather handle
> them another way?
>=20
> 1. Patch 20 ("Unify snd_audient_*_set/get functions for different
>    types"): in snd_ctl_audient_set(), the switch that converts the
>    control value has no default, so val can reach
>    snd_audient_raw_set_one() unset. All current control types are
>    covered, so this path is unreachable. With gcc 15, W=3D2 warns
>    (-Wmaybe-uninitialized). I'd add
>=20
> 	default:
> 		return -EINVAL;
>=20
>    and say so in the existing [will: ...] line. Patch 21 then adds its
>    FU 12 case above the default.
>=20
> 2. Patch 2 ("Fix endianness of boolean inversion"): the commit message
>    names snd_ctl_evo_boolean_get(), but the change is in
>    snd_ctl_evo_boolean_set(). I'd correct the name.
>=20
> 3. Patches 2 and 4: add
>=20
> 	Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
>=20
>    That commit is in mainline since v7.4-rc1, so I'd add the tags.
>    OK with you?
>=20
> Takashi: patches 1, 2 and 4 fix Christian's mixer_evo driver, which
> is in mainline since v7.4-rc1. Would you prefer to take those
> separately for 7.4? If so, I'll base v3 on them and keep patch 3 in
> the series. I plan to send v3 in a few days, with these changes and
> any other review comments.
>=20
> Thanks,
> Will

--=20
  Christian Ruppert                                             <arc@gmx.li>

This message is digitally signed with GnuPG.
GPG/PGP Key fingerprint =3D 4492 2196 75F0 EAA0 981E  B661 1476 F17A 975F 5=
87B

--WgruGLZs9sJ5MFle
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQJPBAEBCAA5FiEERJIhlnXw6qCYHrZhFHbxepdfWHsFAmsUkaQbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEBR28XqXX1h7euwQALBWzZNEcDx1BxIgPUNT
fHMHU8vRjITGsBDW5DtZ3vqaGp6drALBlJ8K5welmVtGhCI7rlo05i+cMPobizpc
PkYt1PN0k8AYiEQFg6NL9TqJ+2t7xqltivUVoGXWOQUqGbNRRMNgyVJ5ZoLWW/mn
zyu5qB39cBRwFvP/mKiQI59Y4BhT6WOcPf6oRHacJidbmLqtt1gJiAzSbsktEAtG
IYarnSpVTxrh8ywQ4k20lw5ViEPd+lgJ09kyRQZ1xgHyJGGKY3TQojFFI3NifXil
2KgQeJRW4DGFwXFwXPb0kssOZyAAM4mBIKHVZt/M+ESeXvnyHRV8nOc9yUU/CfTP
aXyNFbIFn4VEy0ulyhalcFYTJNCmoaC3KgOd8XCM0KFHVDlrsaMPqHlPEgkm8YgJ
ZS+Gk7p8Va16AkOs4rdsa+ceV/yQpHiGlCVDFPZY0dKsJxr3izIWPVgAtbty2jKH
M/fmFhwERWNXqRYCBx5inmvTbVGFy5HCTm2j2DG0Yf668yGKDd9sSLxRocpmGWXJ
hrTFNR/Geccrz+lYaxAJiXjCf3rxRzxII9qKgYfh/qKZwVljxu+RFfXKRnUZWgxa
e6klkyr8Jq3hQApoZ7r8popqNuOB3XSdRIeR836LVdJBXZ4No5GE0n1camg51ijM
CHyNqVG4DA5w635Ck7EvKJY3
=EAKm
-----END PGP SIGNATURE-----

--WgruGLZs9sJ5MFle--
