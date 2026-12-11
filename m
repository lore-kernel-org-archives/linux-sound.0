Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961759;
	b=mmg8mcMFXwCXD07EkGv0qM/hIRASt4oiKI93u6VP25rTN/gE/X0sWlL9wsVk2RZomjUK
	 LQFzNg6sHEfgxFY9tLxdLl2pA0arLFJ7qO30fQpjCaIpEN3p53XNuGbD4QRdARMFeEopN
	 ng3KjovaKplix9SvncBkPvsHfqHHIDe6y6+oGAcXBhS1CDOoBC1peOiQrbKLq10b/x4oh
	 6CwXn3C41Faj1NqaVFjR3R20fjW3080tH45V2XAztck3s7Iyb1b2h6zVQy9JpH/c7//tW
	 tHl5ii0KDAm4wEeyMoYf6fGjC+whr0rg99FPHfFgdu79vNHIWOofB14LTVx4iFvrYKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ujkkr+fhKoOVRaLqHe3Ks9aNGSBzomt6w92dIrUbmDo=;
	b=vh++DFsFEOnaqLICuyjY3WgVEXJTftkaeZdrHlNMW0lLvKU3ajCXlO6UwPSAJvy+Gtfx
	 5vVqDS4dLPgetwx57Kxg93eGPGcKF+IvMIiEfSphRDx1J34Tad7MuJR4fXFYhLKM45Hrg
	 msWx5kDDdGduOx4I2uy5v1R2ItG9obdJ5sER2MIcYU7ZWe4cxavYfi3AhQOGE4Gz4lui8
	 Qdh+Crjfr4w4CnhTSZvjINVEqogukl0CuT/ckmVEZkSEMwPC36unfWEQc4Dvf7jvGuFjO
	 qqkbMbtyBKv87o0WY9QJSoYm1DElpBadM/yDvrSxqJZ2juIEO11YwuRn25FEIGFE+AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5dEldXT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0760606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 04:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5dEldXT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5C31F00A07;
	Fri, 11 Dec 2026 04:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961758;
	bh=ujkkr+fhKoOVRaLqHe3Ks9aNGSBzomt6w92dIrUbmDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U5dEldXT1rln2nymL7uLCHajn5FwGrl0qbYCQBkH/lU949OwVU6ntRI2NZKw4qhCe
	 nICEa+H7BwDHy7DHfZiZcKrMxlqvi55sVgC/RUdyYnLJg44iftohM4BtJ+fAoVZNUN
	 pC5IWko13mm+aAM5U2b20xonF+jCvbaDgX0Vp0R6bo6kCKSTE5+OpJbSzIgRf9iFmH
	 MdPVELTXakIS07VwGq9J8+1EhS7APljZp3uWXR7+Q6MRsZkX5CjQ/Cdi0u6S9NEGM/
	 hG6NJW79u82hQHC4Q6AGYIm0Ts3P+2vEMlgpvIiNrWVyPs42GLyrCn3vNmJIvh934l
	 tyC+f6L+3X1Bg==
Message-ID: <sashiko-outbox-262542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 2/4] ALSA: usb-audio: move fixed mixer range
 quirks into a table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cryolitia PukNgae" <cryolitia.pukngae@linux.dev>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211-sound-rfc-v3-2-1b82f044f69d@linux.dev>
References: <20261211-sound-rfc-v3-0-1b82f044f69d@linux.dev>
 <20261211-sound-rfc-v3-2-1b82f044f69d@linux.dev>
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
Date: Fri, 11 Dec 2026 04:02:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: usb-audio: mixer_range_quirks hardcodes -90 for
  0x0495:0x3042
--

commit 35fb9bbfbf69bec36c420eb3bbe1a07f55da26c0
Author: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

ALSA: usb-audio: move fixed mixer range quirks into a table

This commit moves fixed USB mixer volume range quirks from
volume_control_quirks() into a static table in quirk/mixers/range.c
matched with glob_match(), keeping value-dependent quirks and mic
resolution flags in snd_usb_mixer_apply_special_range_quirks().

> diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
> index cbc91746c6199..716b7f183e08e 100644
> --- a/sound/usb/mixer.c
> +++ b/sound/usb/mixer.c
> @@ -1148,165 +1148,32 @@ void snd_usb_mixer_elem_free(struct snd_kcontrol=
 *kctl)

[ ... ]

> -	case USB_ID(0x0495, 0x3042): /* ESS Technology Asus USB DAC */
> -		if ((strstr(kctl->id.name, "Playback Volume") !=3D NULL) ||
> -			strstr(kctl->id.name, "Capture Volume") !=3D NULL) {
> -			cval->min >>=3D 8;
> -			cval->max =3D 0;
> -			cval->res =3D 1;
> -		}
> -		break;

[ ... ]

> diff --git a/sound/usb/quirk/mixers/range.c b/sound/usb/quirk/mixers/rang=
e.c
> new file mode 100644
> index 0000000000000..de0d60e7cf080
> --- /dev/null
> +++ b/sound/usb/quirk/mixers/range.c
> @@ -0,0 +1,185 @@

[ ... ]

> +	/* ESS Technology Asus USB DAC */
> +	{ USB_ID(0x0495, 0x3042),
> +	  { .name =3D "*Playback Volume*", .flags =3D USB_MIXER_RANGE_ALL,
> +	    .min =3D -90, .max =3D 0, .res =3D 1 } },
> +	{ USB_ID(0x0495, 0x3042),
> +	  { .name =3D "*Capture Volume*", .flags =3D USB_MIXER_RANGE_ALL,
> +	    .min =3D -90, .max =3D 0, .res =3D 1 } },

[Severity: Medium]
Should USB_ID(0x0495, 0x3042) stay in
snd_usb_mixer_apply_special_range_quirks() instead of hardcoding
.min =3D -90 here?

The previous quirk computed cval->min >>=3D 8 from the reported value, and
the commit message says value-dependent quirks remain in the special
quirk function.  Hardcoding -90 changes the range and dBmin for any
matching control or variant whose reported minimum does not shift to -90.

For example, a control reporting minimum 0 previously ended up with
cval->max <=3D cval->min and was skipped by __build_feature_ctl(), whereas
this entry fabricates a -90..0 range and lets init_cur_mix_raw() send
out-of-range control values.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-sound-rfc-=
v3-0-1b82f044f69d@linux.dev?part=3D2
