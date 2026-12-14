Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220435;
	b=GScFflHgtQgL37znarN5jEm7AYKnQr+IST0n2S/pf801JXXp4hz282AMyTvCFvfMU4Pn
	 nNXFYvQ4hp7x/nJfz3xQU0lU8FLDosDZw+pBmlmeY0mA0WXuEOb5fs0b//h62uc9aXsyL
	 Ek9rAceQ2JYzUNgW2zWZaBYeR/eXJ+PNwo2vZgfmOg51YdJtuNNT6mVWnt4ilbMPH2PHz
	 8yr0eO4UigBwmm0FRxb6S9mNm5d0UKs47PdCYSgp1h9NxWQD9Nf18GfazkGs8LhZh/JDC
	 SVsiSHczyrKx01Vd8XLd+H2H0Vr5of78DdmgbqbnByvKFAyBIyiupVxDiBaDJttB1yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220435;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0uawXCLi+EEYlBA2q4t/fMMA1WnaJ8mr2MQMym+MzB4=;
	b=0eiwv6jLKZjwuq75Xc5v7H51TcpQCs5sbhR+ZmzTPGnwc6MkPrNdvDyVwb6Jrnh17ddN
	 9XgJU+buEoRQnya2UQkLbcdiHGbsXVcYYXgQL1b+c+t3ZehIfTV8Qa82R3FtYa1du3EJA
	 q4/S/YTuPg1ODF05RiYVayPnVrmxphQ3/MRhLJ7kAB89Q1xeFeH5VmUhXknGAoNt/IGfb
	 EvvWaStwCruM2NZqaY/Uvh8TO9lTSwqX1r+2ZDnZ+9Wd8uNOAOOqUJ5OYiEwjnRETTNLf
	 q+PVTh1/1B6ibiGF7aiXOaF69JR2ekCvqiDyrCWXAS3QaAFXCt+U/QqZwv26iPElz7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgcbmIPC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C141606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgcbmIPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5E7A1F01567;
	Mon, 14 Dec 2026 03:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220434;
	bh=0uawXCLi+EEYlBA2q4t/fMMA1WnaJ8mr2MQMym+MzB4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fgcbmIPCHhxrPZ80U4BMgf0jjkQoWjQQpRuqncPb0kXkFlrqhlsr4Ay8i8ALxOcmC
	 n/YVuVd72wQkIrufw7qrpe6GoLcPbFv98P0r8/gZwTuUfmhDmrg8dsC3rTscLGcuwT
	 dRGhmgVFYij1b3lshKfNoRR0zOIg+62M5Jyw6LFwD5YZHt59ipw5eTjXdhRVgHp4JR
	 oTKEuxYDFRwTUXMLIRr16wS38eXV8CA7wNWAL6EW0mSkm2YwEu0xUDAdCVlC7xb9Vl
	 8mUTwxQJpSEgtgZThF5o1Bjy4Igp3qL0eIc86znvhWPQgj5R2KbaxkGOsBSJ5m/bdf
	 3Es9wJrpyTqKg==
Message-ID: <sashiko-outbox-267756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] ALSA: usb-audio: allow overriding mixer volume
 minima
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cryolitia PukNgae" <cryolitia.pukngae@linux.dev>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214-sound-rfc-v4-3-80db4d88122d@linux.dev>
References: <20261214-sound-rfc-v4-0-80db4d88122d@linux.dev>
 <20261214-sound-rfc-v4-3-80db4d88122d@linux.dev>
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
Date: Mon, 14 Dec 2026 03:53:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ALSA: usb-audio: apply_mixer_range_override() checks pre-quirk
  reported.min
- [Low] ALSA: usb-audio: get_feature_range() runs quirks and dB check
  prematurely
--

commit 29257b03615fef7189ef9b7fc8e4f4b511fe24aa
Author: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

ALSA: usb-audio: allow overriding mixer volume minima

This commit adds a read-only mixer_range module parameter to override
Feature Unit volume minima, extends range matching to AudioControl
interface and unit IDs, and reorders Feature Unit quirks relative to the
static range table and user overrides.

> diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
> index 716b7f183e08e..98a7021b7d9c6 100644
> --- a/sound/usb/mixer.c
> +++ b/sound/usb/mixer.c

[ ... ]

> @@ -1393,7 +1548,129 @@ static int get_min_max_with_quirks(struct usb_mix=
er_elem_info *cval,

[ ... ]

> +static void apply_mixer_range_override(struct usb_mixer_elem_info *cval,
> +				       struct snd_kcontrol *kctl,
> +				       const struct usbmix_name_map *map,
> +				       const struct usb_mixer_range *reported)
> +{
> +	struct usb_mixer_interface *mixer =3D cval->head.mixer;
> +	struct snd_usb_audio *chip =3D mixer->chip;
> +	const struct usb_mixer_range *range;
> +	int max;

[ ... ]

> +	max =3D min(reported->max, cval->max);
> +	if (range->min < reported->min || range->min >=3D max ||
> +	    cval->res <=3D 0 || (range->min - reported->min) % cval->res) {

[Severity: Low]
Should this validate range->min against the quirk-adjusted minimum rather
than the raw pre-quirk reported->min?

get_feature_range() saves reported.min right after read_mixer_range(),
before snd_usb_mixer_apply_special_range_quirks() and
apply_mixer_range_table() run.

For the ESS Technology Asus USB DAC (0495:3042), the special range quirk
rescales cval->min >>=3D 8 with cval->res =3D 1 while keeping standard TLV.
Checking against the unshifted reported->min lets a mixer_range override
below the rescaled minimum pass validation and undo the quirk.

Full-range replacements in mixer_range_quirks[] hit the same mismatch,
where validating step alignment against the broken hardware reported->min
can reject valid steps on the quirked grid or accept misaligned ones.

[ ... ]

> +static int get_feature_range(struct usb_mixer_elem_info *cval,
> +			      struct snd_kcontrol *kctl,
> +			      const struct usbmix_name_map *map)
> +{
> +	struct usb_mixer_interface *mixer =3D cval->head.mixer;
> +	struct usb_mixer_range reported;
> +	bool had_standard_tlv =3D false, special_tlv;
> +	int ret, db_ret =3D 0;
> +
> +	ret =3D read_mixer_range(cval, 0);
> +	if (ret < 0 && (ret !=3D -EAGAIN || cval->max <=3D cval->min))
> +		return ret;
> +
> +	if (!ret) {
> +		reported.min =3D cval->min;
> +		reported.max =3D cval->max;
> +		snd_usb_mixer_apply_special_range_quirks(cval, kctl);
> +		db_ret =3D update_mixer_db_range(cval);
> +	}
> +
> +	if (cval->control =3D=3D UAC_FU_VOLUME) {
> +		check_mapped_dB(map, cval);
> +		set_mixer_volume_tlv(cval, kctl);
> +		had_standard_tlv =3D mixer_has_standard_tlv(kctl);
> +	}
> +
> +	snd_usb_mixer_fu_apply_quirk(mixer, cval, cval->head.id, kctl);

[ ... ]

> +	if (apply_mixer_range_table(cval, kctl)) {
> +		int dbmin =3D cval->dBmin, dbmax =3D cval->dBmax;
> +
> +		db_ret =3D update_mixer_db_range(cval);
> +		if (cval->control =3D=3D UAC_FU_VOLUME && map && map->dB) {
> +			cval->dBmin =3D dbmin;
> +			cval->dBmax =3D dbmax;
> +		}
> +		if (cval->control =3D=3D UAC_FU_VOLUME && !special_tlv)
> +			set_mixer_volume_tlv(cval, kctl);
> +	}
> +
> +	if (db_ret < 0)
> +		return db_ret;

[Severity: Low]
Can this invoke snd_usb_mixer_fu_apply_quirk() on bogus controls that
__build_feature_ctl() immediately discards?

Previously, __build_feature_ctl() skipped controls with an inverted dB
range or cval->max <=3D cval->min before applying Feature Unit quirks.
Now snd_usb_mixer_fu_apply_quirk() runs first and logs misleading
usb_audio_info() messages on quirked devices for controls that are freed.

Calling update_mixer_db_range() before apply_mixer_range_table() also
logs a spurious "bogus dB values" message when a device in
mixer_range_quirks[] reports a raw range with dBmax <=3D -9600 that the
static table replaces immediately afterward.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-sound-rfc-=
v4-0-80db4d88122d@linux.dev?part=3D3
