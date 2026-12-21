Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867620;
	b=2VNyocz/uvvwO/b2m1x6H6ImJBbVQj5kJkFk3UaRwub+my7x2y5GpvVh1F6HCBvoR7Dv
	 tFHbP17qqsiXUbDbxMn4IM9Gg8yXzGsrxjyt2OXNt6+JCVitGdzaptCp1eGZWKWNyyHWX
	 YazTDkKiYkSZgAkC2WPAVDhfLABpjAuV6XtkdmUMzFMXBz4z5dP6W3/Ac8lN9NW4fU9pM
	 hRXN2evxEy3tJIy7ySIzkHW8gYEpWSTajGwcVpEgzQW1ty0ydP2v3MZxe/V0EB+LtOhKe
	 OJZkgGxxl6Ef85kUmOU0htk7R9fGd4RuvFhYoV/IJpUJ3E+kgMRKRuyjZFN691Op+9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i6UOafU0APFjthFz+xcXFdBUb32sN/tR5zri0b33doQ=;
	b=LD5Tr5veSLsCXp/MxvUhd+yO09Czt3XahHQB9lai8lpahZEnx38hgEzYJL7EdrE66dxv
	 1AdTrAlu4//sIl0qOr+Vu3xYWF1XuSzqC9Ka+gp8sEj+fBwWb7uZmMEtSa24IOXBSCXh2
	 493EEFNVP6wC0PN+ylooToI81W51AO4bRPpvvBqnF2h+YtReE15BEGgBwTAqxVmvuLF/W
	 tLafj/uD0E8rHWiPoTGi8w/a15txMRDll5mjCmBjqiJcWZekBIPltywFMrwsRRlT2bFdl
	 c+6LNQ+Woraz3lFaWv9cJQayGWDUYJiH0KfR7GuanualSyt0tGOxUPPUApBLc4Bt8zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTc5rMM5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A068606A683;
	Mon, 21 Dec 2026 15:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTc5rMM5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B06F1F000DD;
	Mon, 21 Dec 2026 15:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867620;
	bh=i6UOafU0APFjthFz+xcXFdBUb32sN/tR5zri0b33doQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fTc5rMM5KHC1BVaY6QVYmGfP+KhExgCNQ0SpGTCS4ud8djZsYRcyiSYqPLjBKQlMX
	 ybrrgpVc3qe4mrnYxeVCHawtrIBMkYsosW+vBFZRf1u75GVxGsmzWMsuO/gWVlv9Du
	 II/uc/ANdJ7s8vJo+YvzVhvY7LARzYGEVlujccDNTQKGJiYm6Ic6uMfN5ggil3vwZR
	 cdStdNx3CSg70GoHCwrTKzaBCF6y1MQWihDcRqy4eHMbzUPnuObkvzL6kaW993xTsI
	 33HTlgH/f0n2IxRQqz1Hv8hSo73+0QKXnEm8eYGu8/OclpWD5IFLo1Ozm09V/id5fI
	 bbKwbpRWYmTNg==
Message-ID: <sashiko-outbox-281887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/8] ALSA: usb: babyfacepro: add output masters and
 crosspoint routing
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <ismail@ismailbahloul.com>, linux-sound@vger.kernel.org
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221153136.355620-3-ismail@ismailbahloul.com>
References: <20261221153136.355620-1-ismail@ismailbahloul.com>
 <20261221153136.355620-3-ismail@ismailbahloul.com>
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
Date: Mon, 21 Dec 2026 15:40:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: usb: babyfacepro: non-zero ALSA indices on uniquely
  named controls
- [Medium] ALSA: usb: babyfacepro: partial USB write failures desync
  mixer cache
--

commit cd0cb00206f95fcaeb12f2c07a3071e611e88e81
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

ALSA: usb: babyfacepro: add output masters and crosspoint routing

This commit adds ALSA mixer controls for the six output masters (volume
and mute) and the 6x14 crosspoint routing matrix on the Babyface Pro,
along with power-on default routing and host-side state caching.

> diff --git a/sound/usb/babyfacepro/babyfacepro-ctl.c b/sound/usb/babyface=
pro/babyfacepro-ctl.c
> new file mode 100644
> index 0000000000000..f749d7bf6123d
> --- /dev/null
> +++ b/sound/usb/babyfacepro/babyfacepro-ctl.c
> @@ -0,0 +1,570 @@

[ ... ]

> +static int bf_xpoint_put(struct snd_kcontrol *kctl,
> +			 struct snd_ctl_elem_value *ucontrol)
> +{

[ ... ]

> +	if (l =3D=3D chip->xpoint[out][src][0] && r =3D=3D chip->xpoint[out][sr=
c][1])
> +		return 0;
> +
> +	ret =3D bf_xpoint_write(chip, out, src, l, r);
> +	if (ret < 0)
> +		return ret;
> +
> +	chip->xpoint[out][src][0] =3D l;
> +	chip->xpoint[out][src][1] =3D r;
> +	return 1;
> +}

[Severity: Medium]
Can a partial failure in bf_xpoint_write() leave the hardware mixer out of
sync with chip->xpoint?

bf_xpoint_write() issues two sequential bf_vendor_write() calls.  If the
first succeeds and the second fails on a transient USB error,
bf_xpoint_put() returns without rolling back or invalidating
chip->xpoint[out][src].

Hardware then keeps the partially updated routing, while subsequent
attempts to restore the old cached pair hit the equality check and return
0 without touching the device.

bf_master_put() and bf_mute_put() also ignore the return value of their
rollback bf_master_write(), leaving retries blocked if the rollback fails.

In addition, bf_master_put() still issues redundant mute writes when
chip->muted[out] is already true, so a USB error there blocks updating
the cached pre-mute level.

[ ... ]

> +int babyface_create_xpoints(struct snd_usb_babyface *chip)
> +{
> +	struct snd_kcontrol *kctl;
> +	int out, src, err;
> +
> +	for (out =3D 0; out < 6; out++) {
> +		for (src =3D 0; src < 14; src++) {
> +			kctl =3D snd_ctl_new1(&(struct snd_kcontrol_new){
> +				.iface =3D SNDRV_CTL_ELEM_IFACE_MIXER,
> +				.name =3D "Playback Volume",
> +				.index =3D out * 14 + src,

[ ... ]

> +			strscpy(kctl->id.name, bf_sources[src].name,
> +				sizeof(kctl->id.name));
> +			strlcat(kctl->id.name, " to ", sizeof(kctl->id.name));
> +			strlcat(kctl->id.name, bf_out_names[out],
> +				sizeof(kctl->id.name));
> +			strlcat(kctl->id.name, " Playback Volume",
> +				sizeof(kctl->id.name));

[ ... ]

> +int babyface_create_masters(struct snd_usb_babyface *chip)
> +{
> +	struct snd_kcontrol *kctl;
> +	int i, err;
> +
> +	for (i =3D 0; i < 6; i++) {
> +		kctl =3D snd_ctl_new1(&(struct snd_kcontrol_new){
> +			.iface =3D SNDRV_CTL_ELEM_IFACE_MIXER,
> +			.name =3D bf_out_names[i],
> +			.index =3D i,

[ ... ]

> +		strlcat(kctl->id.name, " Playback Volume", sizeof(kctl->id.name));

[ ... ]

> +		kctl =3D snd_ctl_new1(&(struct snd_kcontrol_new){
> +			.iface =3D SNDRV_CTL_ELEM_IFACE_MIXER,
> +			.name =3D bf_out_names[i],
> +			.index =3D i,

[ ... ]

> +		strlcat(kctl->id.name, " Playback Switch", sizeof(kctl->id.name));

[Severity: Medium]
Should .index be left at 0 for these uniquely named controls?

Both babyface_create_xpoints() and babyface_create_masters() give every
control a unique name, yet assign non-zero indices (out * 14 + src and i).

Because elem_id_matches() in sound/core/control.c requires an exact index
match when kctl->count is 1, name-based lookups with the default index 0
fail with -ENOENT for 83 of the 84 crosspoints and 5 of the 6 master pairs.

This contradicts the commit message's statement that each crosspoint is
identifiable without its index, and once merged these indices become
permanent userspace ABI in alsactl state files and UCM profiles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221153136.3556=
20-1-ismail@ismailbahloul.com?part=3D2
