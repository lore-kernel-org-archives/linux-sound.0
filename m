Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879346;
	b=mtvzZz/lIlkQQ7enRG9cB+kvT4qVoxzAt7jTOHIfwrCTnn4aiQaM/5O7T5PLg8b84qag
	 p3yd/ShjfRsDBnv5PDCvH42dJgJKjc56YClkoyLEo52j+XG2qyIr5rSzgg4SkX+zPPlvs
	 mMwO4gzI6MJtmIyWCKm0mqCEskudqCmb+qg0EBCpPbxo3Gx4WkTUp5a5dxacAiydMo5Gq
	 TdJhBiIZVGKxZGV+/JBk6NYZXK3wmLEyGeTsLkXywZiuGsMYDx7jWT67R5F2SmorKiQRC
	 o/keItVt4z0XxcBnMM9eL85jcf41qIMKQ8m2au+LoDzZmYZQ0ZmtC1hLzwVREKG1Vgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ci2blrY8GYuC2f8UzTJ6tOQm8GqDioSqJ44W6YxAX4s=;
	b=eu9MbEzPhvWhflsogqJMStwl2bazZgXwKOPmj7U1BZcuOLmE6tKO31DigZS3xSSooThL
	 EStmuw98t3gNZoRqP4SDh+GkJlj6AOBzvn/+zPTVMWg8M2PoZrmHKRtPuMywC31pe7AQV
	 qHgwnKhYJa3OS+hDvEOWgiqgyooUIIjDUJoBZ+1tz6QSIJRsul9sSA79f1brp7y8qK8v5
	 q/ZGBDeCvzB2VP8P6y2G8IgIK9b+11ePd3/Qd8bEev5lJexZ2FiRepbf0u9CyoZAx7GTD
	 SXlHw+Wa8p7imPdhU779oNfWyB7cPtkmcegKH9AZtBnOiMhcCzeTLrBzq+55F2/QQKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZJj537/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5214606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJj537/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CE3D1F0092B;
	Thu, 10 Dec 2026 05:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796879346;
	bh=ci2blrY8GYuC2f8UzTJ6tOQm8GqDioSqJ44W6YxAX4s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZJj537/xYYCu94hNPsNrOOmQJF/1JfikSk3ouaYgBoRqq6EbZQ6X85EVRQBXXt0g9
	 OFFeer6OG0Jn6sNJVz8EqcXuGZzgTOrA0h94meJCjPLbZfTSCa/8+Y1T7eRW01BxCf
	 LfYzDfbYX4iEcQ6OcTBr32RZRvpLZdhkWAZFzVEN6HrOssm5x0zXmftnEuUlEQg+mI
	 hpnpigPR/AWNuGBQYjnxTqslN09ovGwHZJmO9XdulhaS8Z5BZwjrrbbD+lbHBwSk7g
	 8b2gPe59CfUiQ95WL6gCI0R6ZFphSDL8nVQO/NDoJ6uDBC9ecIyM1icXDUpHGKFryy
	 uLiuPeWA5T0Kw==
Message-ID: <sashiko-outbox-260223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 3/4] ALSA: usb-audio: allow overriding mixer
 volume minima
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cryolitia PukNgae" <cryolitia.pukngae@linux.dev>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210-sound-rfc-v2-3-945612822bbf@linux.dev>
References: <20261210-sound-rfc-v2-0-945612822bbf@linux.dev>
 <20261210-sound-rfc-v2-3-945612822bbf@linux.dev>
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
Date: Thu, 10 Dec 2026 05:09:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ALSA: usb-audio: split __free(kfree) declaration in
  parse_mixer_ranges()
- [Low] ALSA: usb-audio: apply_mixer_range_override() leaves clobbered
  cval->dBmax
--

commit 53c6d6cc3f4a794d82c6257156f60921cf9c1da5
Author: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

ALSA: usb-audio: allow overriding mixer volume minima

This commit adds a read-only mixer_range module parameter and
interface/unit-based range matching so users can override Feature Unit
volume minima at probe time.

> diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
> index 05998d20a2be4..fa5d02dcdbf62 100644
> --- a/sound/usb/mixer.c
> +++ b/sound/usb/mixer.c

[ ... ]

> +/* Parse the read-only module parameter once for each mixer interface. */
> +static int parse_mixer_ranges(struct usb_mixer_interface *mixer, int ctr=
lif)
> +{
> +	struct snd_usb_audio *chip =3D mixer->chip;
> +	struct usb_mixer_range range;
> +	unsigned int count =3D 1, i =3D 0;
> +	u32 usb_id;
> +	char *p, *entry;
> +
> +	char *options __free(kfree) =3D NULL;
> +
> +	if (!*mixer_range)
> +		return 0;
> +
> +	for (p =3D mixer_range; *p; p++)
> +		if (*p =3D=3D ',')
> +			count++;
> +
> +	options =3D kstrdup(mixer_range, GFP_KERNEL);
> +	if (!options)
> +		return -ENOMEM;

[Severity: Low]
Can options be declared and initialized in a single statement at the
kstrdup() call?  The Cleanup API convention prefers defining __free()
variables at initialization rather than initializing them to NULL at the
top of the function, and here the scope is identical.

[ ... ]

> +static void apply_mixer_range_override(struct usb_mixer_elem_info *cval,
> +				       struct snd_kcontrol *kctl,
> +				       const struct usbmix_name_map *map,
> +				       const struct usb_mixer_range *reported)
> +{

[ ... ]

> +	usb_audio_info(chip, "%d:%d: overriding %s minimum from %d to %d\n",
> +		       cval->head.id, mixer_ctrl_intf(mixer), kctl->id.name,
> +		       cval->min, range->min);
> +	set_mixer_range(cval, range);
> +	cval->max_exposed =3D 0;
> +	cval->dBmin =3D (cval->min * 100) / 256;
> +	set_mixer_volume_tlv(cval, kctl);
> +}

[Severity: Low]
Can this leave cval->dBmax clobbered at 0 when a user override restores a
range broken by a static quirk?

In get_feature_range(), apply_mixer_range_table() and update_mixer_db_range=
()
run before apply_mixer_range_override().  If a static USB_MIXER_RANGE_MIN
entry sets a negative cval->min above cval->max, update_mixer_db_range() hi=
ts
the cval->dBmin > cval->dBmax fallback and overwrites cval->dBmax with 0.

When a mixer_range override then lowers cval->min back below cval->max, only
cval->dBmin is recomputed here, leaving ALSA TLV metadata reporting 0.00 dB
instead of (cval->max * 100) / 256 and bypassing the -96 dB bogus-range
check.  Calling update_mixer_db_range(cval) here would recompute both bound=
s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-sound-rfc-=
v2-0-945612822bbf@linux.dev?part=3D3
