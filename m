Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584629;
	b=wFmHPC7pWhXzMPQA3BYNFrt55kuV1NTwsZfPVqoNshDwa+LE/K5Sy0M1f5DISUlR7Usz
	 441SH5v4SYr7jFGi+lmvjGawphGijvsvubqPfjZ5A7wEgvtDFeiNshaOuB4P4qPonurSk
	 xFPAvUaR/K+hIX1w8JRwRH34BPUEhCdTpyrsmcNkPo9vDOnPWRc5gQ9c3o84rCx4SKWS3
	 nsCae8L+9GgQCLHy4PNJZCEAlOdu3FehWgjjja5JABcCY49cflgB2voir4PV4EC1ZhNAa
	 FGFb2SqIcReuiTBhSoZzzBa71fyG6uvAhzvkMqlKN0xYw0uLRVa0KgwqYjACA3RUjew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584629;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport:Content-Transfer-Encoding;
	bh=QWJYJ54L/awfpGU/9RyeM1hskAA3e1mimW39NSZ/EKI=;
	b=sZFnqdVu2j2hwuY6VFuxv73ePaY79FY8IRRuqoFBnNEqUJ6kUuYGZ6wOVwT2c7TxsL9C
	 IAVwT3+BAW+AyKftuRxE6JsSaMSQBo998hWaI8UR1bmbSjd68RGCZMdztHQ2jZeKob4Lt
	 6MeR4xcZKGuaVDvlsTaayhihml4XByftsMDfs0iS3nAFjc/NUi5Qx8VZPhDvoC3C8K3JL
	 rfj3VEef1fCyZp2q9KcryaQczmuKCEtKpT3XYDTMQBYtTpXP5//BriA/iURsO/GqXO0jc
	 YCMx0rEZvVv7QU52PAcXpmT3KZY/3PwgigZtqBD8iN9cVEh/4df0nejhkVKSjPHng2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.li;
	spf=pass smtp.mailfrom=gmx.li;
	dkim=pass header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b="ZOLfx3j/";
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73451606A332
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 19:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73451606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.li
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.li
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b=ZOLfx3j/
DKIM2-Signature:  i=1; m=1; t=1796584626;
 mf=PGFyY0BnbXgubGk+;
 rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.li;
 s=s31663417:rsa-sha256:GOcVCM4H9V2cZSh+vTdEPNxYOI+z
   TKYV8IoDTdpYSerVVruthd4U5tbvnHGfIS0SsyGz/7dgFCjT/seGX7lXhG45bH0fTNI/4HifvOL
   iNXY7dKkrt4V1hxrLwReN9L9Pzijq5t/NFvG8bplzo7nNmhzhrHYgIMGupltV/9Imcgd3CTwjO2
   New7oENEQO0MiTkS9AZ9UMYHgDLl/HLgd4Q2M+BL7Pft89jZW/ifFF9pJFGZdogCg9hpeMZf7Ew
   WQWzejH5CjKV+5Yuvn3UhwnRJnRKfCx9OyARS2NT4G17N3sO290VuzGDkecUYyrYMcRE8FQ7dAf
   KuOvU211YUQvTg==;
Message-Instance:  m=1;
 h=sha256:
   qV9IuJJWquoBS30hRHCZrGSZRxrnD58RMLFeKPlI1g0=:
   AHyfjMMYk6AFX7tvUj+X4KPBr0fQr0dpJZYkBepl/+I=,
  sha512:
   NtyMYgrT65iEkGDzX2d7mJ5yT5gIJS0tKhJTzoQrs7hD8rLrXb8lHmQFBtLFRRlbeHDN6U4mZH35kre/JimYuA==:
   sp+QVUuNQZ9wadDo5RgO/f4V1HApSDcllwUKX9YsUAVBNz+zfP42m6ajSyK7NetKqiBjxoFe6IuI2CSI1xni7w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.li;
	s=s31663417; t=1796584622; x=1797189422; i=arc@gmx.li;
	bh=QWJYJ54L/awfpGU/9RyeM1hskAA3e1mimW39NSZ/EKI=;
	h=X-UI-Sender-Class:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:In-Reply-To:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=ZOLfx3j/CxBxhwev+DGsfllwlBYt9OEKo+OnSZlCEbs/69miYyMDP8F4xqmKEQVf
	 V82rqqtuC8efJmiTJ41ehALWrodtp3b+N4kmtiIzzNwxJb3DHyR7Sj9vjKUbAmzZ/
	 CbXRobKq3MeMN2k+m5qeeds9rcOG3y/ON40Fs/POs5hWei7h38CQGgmXHbE2zJRJV
	 z+LHFbV4ujMC7V8iNqweKin2Qz1znLqeCfHkXdeBUfBTM6MNtc2R6oq2tDTv/sUv7
	 0Ck4Ge9HODdVyRZ/yZRQWKVvzDfskRBOzyQW6jcPXdxY8tc4iZ4OfnH9O8aDWHnfN
	 r6U+Gu2s3aegtW4TVQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MFsUv-1xg11F2FP5-004xPR; Sun, 06
 Dec 2026 20:17:02 +0100
Date: Sun, 6 Dec 2026 20:17:01 +0100
From: Christian Ruppert <arc@gmx.li>
To: Will Porter <mrwillporter@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>, Nikita Tarasov <nik@tarasov.top>
Subject: Re: [PATCH v3 00/21] ALSA: usb-audio: Audient driver and iD14 MkI
 support
Message-ID: <axW0neCmjsZ0zWtC@khmer.arcnet>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
X-Provags-ID: V03:K1:FMwIUCEd1Fq3hTA3/jNieLpKsfK+eah57AOgMJLK2gqr44UkVlc
 /n13xVKGcqnf2tW87kOI4Y3f++QY6SMPw0fwepkQwdbiJFE5LYMxicVVPYVooKgaG7AQC66
 evrc+fI8HiBysbXRFDVrnm3TKjttoAoNeU6NgyjBa+phCiZkHkLxqllbTBsLxTymkQVmyjD
 6GHeiSSXvmzlZwAv+MIRA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:lf+UOOV7D48=;ha6EZs0SKoUubj4eBZTfH3SQuvr
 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
 s7/AeoQk/DdZfqotSeWoj1Nf
Content-Transfer-Encoding: quoted-printable

All good from my side. I tested everything with EVO4 hardware on
linux-7.3.8, linux-7.4-rc5 and sound/master. As this series was heavily
co-developed with mixed authorship between Will and myself I don't think
there's much value in adding my tags to every single patch so I'll add
them here for the entire series for what it's worth. Takashi, please let
us know if you would like to see more fine-grained mutual tagging and if
so how it should be structured.

Thanks,
  Christian

Cc: Takashi Iwai <tiwai@suse.de>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>

On Sun, Dec 06, 2026 at 10:45:44AM -0600, Will Porter wrote:
> This series makes mixer_evo, the EVO4 driver, the shared driver for
> Audient USB devices, and adds the Audient iD14 MkI (2708:0002) to it.
>=20
> - Patches 1 to 4 (Christian) are his four pending mixer_evo fixes
>   (see "Base" below).
> - Patches 5 to 15 (Christian) rename mixer_evo to mixer_audient and
>   extend its control types. They add integer range checks, init at
>   probe, write-only controls, a value cache in usb_mixer_elem_info
>   and a matrix built from a name list. Patch 5 also renames the
>   MAINTAINERS entry and adds me as a second maintainer.
> - Patches 16 and 17 (Will) add a step size for integer controls and
>   add enumerated controls.
> - Patch 18 gives the iD14 MkI its own mixer map. The MkII keeps the
>   shared one.
> - Patch 19 adds the iD14 MkI tables: monitor section, routing, mixer
>   matrix and the write-only controls.
> - Patch 20 (Christian) merges the type-specific get and put into one
>   get and one put.
> - Patch 21 replaces the generic FU 12 control of the iD14 MkI. GET
>   CUR on that unit returns a reply buffer that the device shares
>   with other units, so the control is a new type with GET_BROKEN.
>=20
> Changes since v2 (sashiko-bot findings, agreed with Christian in
> the v2 thread):
> - Patch 2: the commit message names the changed function,
>   snd_ctl_evo_boolean_set(). Patches 2 and 4: add Fixes tags.
> - Patch 20: the put conversion switch has a default case that
>   returns -EINVAL. No current control type reaches it; gcc 15 with
>   W=3D2 warned that val may be used uninitialized. Patch 21 adds its
>   FU 12 case above the default.
> - Rebased on the current sound for-next. No other changes.
>=20
> v2 thread on these changes:
> https://lore.kernel.org/r/20261130180828.2995520-1-mrwillporter@gmail.co=
m
>=20
> v2: https://lore.kernel.org/r/20261130164428.2930348-1-mrwillporter@gmai=
l.com
>=20
> v1 was a separate driver for the iD14 MkI only:
> https://lore.kernel.org/r/20261019230159.834954-1-mrwillporter@gmail.com
> Christian and I then agreed to share one driver, and worked it out
> in RFC rounds on linux-sound. RFC V4:
> https://lore.kernel.org/r/20261115214336.17917-1-arc@gmx.li
>=20
> Patch 21 has my authorship and Christian's Co-developed-by and
> Signed-off-by: most of its code is from his RFC V4 patch 19.
>=20
> Tests: Christian tested v2 on 7.3.7 and 7.4-rc5. I tested this
> version on an iD14 MkI, with the sound/usb directory of this series
> built for Linux 7.2.15: every control reads and writes as expected,
> and change events arrive as expected. Each patch builds on its own
> with clang, and with gcc and W=3D1, without warnings.
>=20
> Base: sound for-next b68ca538670e. Patches 1 to 4 are Christian's
> four mixer_evo fixes (Patchwork series 1193966, "ALSA: mixer_evo:
> minor fixes and tlv addition"), with the changes above. They are
> not in for-next yet, so I carry them here and the series applies
> on its own.
>=20
> Not in this series (agreed with Christian, to follow later):
> - FU 12 as a plain integer control, with a mask of the channels
>   that the driver must not write.
> - The EVO4 channels that are marked software-only are in fact
>   read-only. The driver does not handle them as read-only yet.
> - A variable 0 to 10 dB mic boost on the iD14 MkI. This series
>   keeps it a switch, because the iD14 documentation describes a
>   fixed +10 dB boost.
>=20
> Tool use: I wrote the iD14 MkI patches and my changes to Christian's
> patches with an LLM coding assistant (Claude). I read and reviewed
> all of it, and I tested the series on the iD14 MkI. Earlier revisions
> carried Assisted-by tags; I removed them after commit 1e035297ffda
> ("docs: remove Assisted-by references").
>=20
> Christian Ruppert (16):
>   ALSA: mixer_evo: Remove double end marker device list
>   ALSA: mixer_evo: Fix endianness of boolean inversion
>   ALSA: mixer_evo: Add tlv for mixer channels
>   ALSA: mixer_evo: Add missing snd_usb_lock calls
>   ALSA: rename mixer_evo to mixer_audient
>   ALSA: mixer_audient: explicitly define full control names
>   ALSA: mixer_audient: clarify USB control message definition
>   ALSA: mixer_audient: Add length check to USB transfer
>   ALSA: mixer_audient: make USB control transfer size configurable
>   ALSA: mixer_audient: Allow arbitrary boolean control values
>   ALSA: mixer_audient: Add integer range checks
>   ALSA: mixer_audient: Add control initialization at probe
>   ALSA: mixer_audient: Add readback-free parameter set
>   ALSA: mixer_audient: add control value caching
>   ALSA: mixer_audient: Create matrix programmatically
>   ALSA: mixer_audient: Unify snd_audient_*_set/get functions for
>     different types
>=20
> Will Porter (5):
>   ALSA: mixer_audient: Add a step size to integer controls
>   ALSA: mixer_audient: Add enumerated controls
>   ALSA: usb-audio: Give the Audient iD14 MkI its own mixer map
>   ALSA: mixer_audient: Add Audient iD14 MkI controls
>   ALSA: mixer_audient: Replace the Audient iD14 MkI FU 12 control
>=20
>  MAINTAINERS               |    7 +-
>  sound/usb/Makefile        |    2 +-
>  sound/usb/mixer_audient.c | 1124 +++++++++++++++++++++++++++++++++++++
>  sound/usb/mixer_audient.h |   13 +
>  sound/usb/mixer_evo.c     |  505 -----------------
>  sound/usb/mixer_evo.h     |   12 -
>  sound/usb/mixer_maps.c    |   10 +-
>  sound/usb/mixer_quirks.c  |    5 +-
>  8 files changed, 1154 insertions(+), 524 deletions(-)
>  create mode 100644 sound/usb/mixer_audient.c
>  create mode 100644 sound/usb/mixer_audient.h
>  delete mode 100644 sound/usb/mixer_evo.c
>  delete mode 100644 sound/usb/mixer_evo.h
>=20
>=20
> base-commit: b68ca538670e6fc7c4cf0d58d20be98c7b449da2
> --=20
> 2.47.3
>=20

=2D-=20
  Christian Ruppert                                             <arc@gmx.l=
i>

This message is digitally signed with GnuPG.
GPG/PGP Key fingerprint =3D 4492 2196 75F0 EAA0 981E  B661 1476 F17A 975F =
587B
