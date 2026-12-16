Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421998;
	b=GG1F0eRod1RIA5bxMQkXqo+fdQEtYZnPemMwOauaRYbKncb/HNamgjlupZXIIuoCCc8n
	 XfGmLWk14KPSw+yWkWMx0exfn3AwJECZR6ej38I1pSbmrTZghWQkfskJ/uZJhTtiP0hln
	 PETlrPUP7isJnB/5aAYTNSeepfNhmQW3DScTN75AjXk9wHKYsh4R/EdCew7opQp3RQThG
	 lROANdW5XLLln05uSrVmWmOf4AWh2cg302B6qJoMW48ldGh+FLWcUvpIRDcAugD46EWMH
	 uwUgvSn9C780RdLxOR6E4/ZUiP66vpu/AwCC2G+YLFBemxltmnNbhkbj5vDiLqHWuHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421998;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z12uGFqUJcQ5++SsSMG7KFDqy5DUhJ02TSpmmVlYwos=;
	b=hg1uQnjdRKeAVgRGRmFb5oiwvBRgjHy9C4Ja62VQNkXe6wvjn1brCUUB5QdUASriTK6P
	 LggIGEsjlZpHJ9RZoSYSZTBYlLmWQfgUHdRAJvNU/FBhImN0vxbClemf+tLApktBWjNL3
	 9q5WF7o+qHg3yAYinO71o4Z5SbwnZNzrFm5X06+NwTJlZl3Q41MGCcBX1VZwljoMzXOih
	 6Zq0Rs8CP8yyr8a4XEuQF9HgIJu1ohjDBLuJ9bLp2W0hvmIuqVjb9NWkuKA21MMMpycO6
	 6Jmw9KUtQqAqnSi5GBYWwK6+YbU5UErUrtYFmbPDTw67fjpDWQPDwk75P70QQAbmltg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SgiSPF/k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC01606A326
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgiSPF/k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 294BF1F00936;
	Wed, 16 Dec 2026 11:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421998;
	bh=z12uGFqUJcQ5++SsSMG7KFDqy5DUhJ02TSpmmVlYwos=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SgiSPF/kgbkdwKDh1BnsOA+64oYhCGPc77zyM2pFUZE5waVMJd+RPLHdyhEHwzKf2
	 v+7oFcAvMZSUJuOjjv4k2NQruxH4ZLIoMn7AmTkvgeCG0Ze7z0GUN9LOohoZEyfxCi
	 PVEt9KFgKPh2NY6mHcaHgKLx9Esm/wGQpCkpOaMXC1g+bdm3EoHTA2SLRue/UefvRe
	 6YteZTlo3alY7awxhDoRZtrOpz+PHC5Fq2oKMl/0qJiRJeX7FrtQm/u/a9M99WM8MZ
	 znEHUWRDw/Q2MeTD+lCedDrfoWnV4BdprQ6XEYG9nc8kSH4vsoZGcBPhrWLKMtBoju
	 4+6Z+9A5PRTzw==
Message-ID: <sashiko-outbox-272947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Skip the broken monitor mix control on
 Audient iD14 MkII
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aleksei Arsenev" <alesharik4@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261216114637.1166222-1-alesharik4@gmail.com>
References: <20261216114637.1166222-1-alesharik4@gmail.com>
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
Date: Wed, 16 Dec 2026 11:53:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: usb-audio: skipping FU 12 on iD14 MkII leaves
  attenuated state stranded
- [Low] ALSA: usb-audio: stale audient_id14_map comment still references
  iD14 MkII
--

commit 24cf846f753697177fe3ab230822d87c0e3eea31
Author: Aleksei Arsenev <alesharik4@gmail.com>

ALSA: usb-audio: Skip the broken monitor mix control on Audient iD14 MkII

This commit adds a separate mixer map for the Audient iD14 MkII that skips
feature unit 12, preventing alsactl from saving and restoring a bogus
-127 dB value.

> diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
> index a34ed97d0f15d..b8fa0ad66c990 100644
> --- a/sound/usb/mixer_maps.c
> +++ b/sound/usb/mixer_maps.c
> @@ -540,6 +540,18 @@ static const struct usbmix_name_map audient_id14_map=
[] =3D {
>  	{}
>  };
> =20
> +/*
> + * Audient iD14 MkII: GET_CUR on FU 12 does not report the real gain, so
> + * the control reads as -127 dB while the hardware is at 0 dB.  alsactl
> + * then stores -127 dB and writes it back on the next probe, which mutes
> + * the right channel of the main stereo pair and leaves only the left.
> + * Skip the control so that no saved state can be written to it.
> + */
> +static const struct usbmix_name_map audient_id14_mk2_map[] =3D {
> +	{ 12, NULL },	/* FU, broken GET_CUR, mutes R at min */
> +	{}
> +};

[Severity: Medium]
Can skipping FU 12 leave an already-attenuated iD14 MkII stranded with
the right channel muted?

Commit 9c0564fcc21a ("ALSA: usb-audio: Rename the Audient iD14 monitor
mix volume control") noted that FU 12 retains its attenuation across a
module reload.

If alsactl already wrote -127 dB before a warm reboot that keeps USB
VBUS powered, __build_feature_ctl() skips FU 12 without resetting it,
leaving no software way to unmute the right channel until the device is
power-cycled.

Pinning FU 12 to 0 dB in snd_usb_mixer_apply_create_quirk() and
snd_usb_mixer_resume_quirk() (like snd_xiisound_init_fu_pins() in
sound/usb/mixer_quirks.c) would ensure an attenuated device recovers.

[ ... ]

> @@ -684,7 +696,7 @@ static const struct usbmix_ctl_map usbmix_ctl_maps[] =
=3D {
>  	{
>  		/* Audient iD14 MkII */
>  		.id =3D USB_ID(0x2708, 0x0008),
> -		.map =3D audient_id14_map,
> +		.map =3D audient_id14_mk2_map,
>  	},

[Severity: Low]
Should the comment above audient_id14_map be updated now that it only
applies to the iD14 MkI?  It still says "Audient iD14 MkI and MkII",
describes MkII channel coverage, and states that the map keeps the
monitor gain reachable, which contradicts audient_id14_mk2_map.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216114637.1166=
222-1-alesharik4@gmail.com?part=3D1
