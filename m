Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576428;
	b=RBZpDFMbnHedHQici6jZATx/EZh3+DQom3ewddaDno01mG1iW98gzQNkiQeCyW1mBa+I
	 N57tknBRczpU4GLWcPmjb8wqm9qMdmJNJxYLjTG2Y+K3hiEJYvOYpz26vwnqocxgMiMwd
	 ZrcwCsxM9jPiGR4+gucQth+dfBMwobJyl40je98mkbUD4VwFJN/YEmPBFt2r//mMgd6zz
	 9SOy72Fs38HzRd06ZE6LyHrqHd1YJx2SXZYyT57O9iDGy7FxWB9vBS8eC8Al7kBmiUIbY
	 AlKnpXRIXjUMMROo448+sZ5hq5G2EO3PUaNnmUv6njynaMDuLip9RInbXHbuyFLUiUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=j3UWdIKFJTU9e5V3ymsuIT6foS18AcgH+C4sP6ut9Q8=;
	b=g2Ocwlv0wRzdooCmU/xKVV46BAKyB9V/33B6lDEmeisG0nh2YbQTiRwd4c6CxXGVRIL9
	 ynkET6ubuXqJIgSmj70zAZG6u1zGTuC/8cCA+e8a0PMzlnn//N8BCNUfqWlqMs7fKl048
	 97a9qlVoAlm7mwxPlcnijtMN1L22M3p0sEN55I1gWFY7hYIot+ZU9iI+2aUGcXtoaKPku
	 BPhapCjT4CSA+ywyQOxXHXfDbL7B71Cox+k225gsLLIRoi2dVAr5ZXi+4Wd1Ubr/LXEz1
	 Z2vGrJG7CkNNCG4XxXpKaFHmIRoIyTJweFGEL+ZS8Iy02IxZUw8ZHx51nxXohKhAWpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFRjDFQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBDB606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFRjDFQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 367CE1F0092B;
	Sun,  6 Dec 2026 17:00:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796576428;
	bh=j3UWdIKFJTU9e5V3ymsuIT6foS18AcgH+C4sP6ut9Q8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RFRjDFQFA9PEwCz25uztDJoU3ZNhzKiN6+cnwQoXAWEuxetdPy3hK2Vvuefq8mvby
	 N3Dpd9kLtg5g/obGgdPXn3wp3drWLjXn7E9KwV30UtThh8RgM+NqJZnnitlT5NY8ef
	 2dZqeDP1FpYq2glaumxMWywvmmhu9H7JdsBM9agkuagAcmEhz+OmRliBa365N2GRvh
	 u0m0oF3YUq3QMuSkH+GJkBpiat7asN5wq/ZVv4nmpmNVi8tv10f576sBK0T+9Zq84l
	 PRsu2fYk0A40TwV9VdKlrYF66Bh70rd3PiGRbEAWCkyJxXpycnVpWbCQrFFf90WOkS
	 KzVnBrLYwDIPQ==
Message-ID: <sashiko-outbox-252595@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/21] ALSA: mixer_evo: Add tlv for mixer channels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261206164605.3509988-4-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
 <20261206164605.3509988-4-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:00:27 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ALSA: mixer_evo: commit message omits access-flag fix and Fixes
  trailer
- [Low] ALSA: mixer_evo: missing Fixes trailer for access-flag and TLV
  bug
--

commit 296e724fab2771a03be7ee771c21385a88e157e4
Author: Christian Ruppert <arc@gmx.li>

> ALSA: mixer_evo: Add tlv for mixer channels
>
> mixer_evo didn't declare tlv for the recording mixer matrix which seems to
> confuse some userland programs. Add tlv definitions to fix this.
>
> We still do not add tlv for the crossfader (generally labelled "mixer")
> because there doesn't seem to be a way to declare this so that userland
> programs just keep it as linear as it is and should be.
>
> Signed-off-by: Christian Ruppert <arc@gmx.li>
> Signed-off-by: Will Porter <mrwillporter@gmail.com>

[Severity: Low]
This fixes both the missing mixer TLV declarations and the broken
uinfo->access assignment introduced in commit 025877a3833d ("Add Audient
EVO4 mixer quirks").  Should this include:

  Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")

> diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
> index dc1bec71779ca..29b41c9ce1c4f 100644
> --- a/sound/usb/mixer_evo.c
> +++ b/sound/usb/mixer_evo.c

[ ... ]

> @@ -415,8 +422,6 @@ static int snd_ctl_evo_info(struct snd_kcontrol *kctl,
>  	const struct snd_evo_ctrl_type *const ctype =3D snd_evo_kctl_type(kctl);
> =20
>  	uinfo->type =3D ctype->type;
> -	uinfo->access =3D SNDRV_CTL_ELEM_ACCESS_READWRITE
> -			| SNDRV_CTL_ELEM_ACCESS_VOLATILE;
>  	uinfo->count =3D snd_evo_kctl_channels(kctl);
>  	uinfo->value.integer.min =3D ctype->min.integer;
>  	uinfo->value.integer.max =3D ctype->max.integer;
> @@ -438,6 +443,10 @@ static int snd_evo_add_ctrl(struct usb_mixer_interfa=
ce *mixer,
>  	knew.info =3D snd_ctl_evo_info;
>  	knew.private_value =3D snd_evo_kctl_priv(ctrl->type, ctrl->val_offs,
>  					       ctrl->hwchannels);
> +	knew.tlv.p =3D ctype->tlv;
> +	knew.access =3D SNDRV_CTL_ELEM_ACCESS_READWRITE
> +			| SNDRV_CTL_ELEM_ACCESS_VOLATILE
> +			| (ctype->tlv ? SNDRV_CTL_ELEM_ACCESS_TLV_READ : 0);
> =20
>  	switch (ctype->type) {
>  	case SNDRV_CTL_ELEM_TYPE_INTEGER:

[Severity: Low]
Should the commit message mention moving SNDRV_CTL_ELEM_ACCESS_READWRITE
and SNDRV_CTL_ELEM_ACCESS_VOLATILE from snd_ctl_evo_info() to knew.access?

Previously, setting uinfo->access in snd_ctl_evo_info() triggered
snd_BUG_ON(info->access) in __snd_ctl_elem_info() under CONFIG_SND_DEBUG
and was overwritten by vd->access, silently dropping the volatile flag.

Moving the flags to knew.access fixes that bug and activates
SNDRV_CTL_ELEM_ACCESS_VOLATILE on all EVO4 controls, exposing it to
userspace and bypassing snd_ctl_put_verify() under CONFIG_SND_CTL_DEBUG.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206164605.3509=
988-1-mrwillporter@gmail.com?part=3D3
