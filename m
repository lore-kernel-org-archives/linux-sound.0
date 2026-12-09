Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791820;
	b=mPGd2eGZh2u1+IvVnNmfvZVo1vmnGPZsGezhaVz+lXYyl9YWsrbqZq+J3OOmCdtQF+sc
	 lDSTF2hO9ugfyiDnnNAKuMsJO+1D3pLVFDkxnZVwEb6RyaSvirWOTB5rfp7Mdjjy2+hkr
	 LfOTndLA1Dr0GX9ZJqoxxZHdNDalXrTYewzoTuEUyFVhvUdU+8vbHHNSi9T5YrD3W0O7f
	 PUyGhahxjv7YftlGrCny5nHUrYXcCt1RZlputSdUpAHsiaOtoeZcU2YMtPY1C8xFZ+J4P
	 aTOzyNMm+7EW1XZ82aSSe69QIrpfKivnlJx+p3rm3IDuSEVobf3MuJcmlEUkqd/EGdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0SydIXfIC9L4+ZRIaRJxZHiG8fZwQ8wK7iAwGxXGVxY=;
	b=3SPkBrmvwso63gHEN/8MvChyOPEK5aaAeUO5VGvBI1gRQOiNGfcrHl3vTKbXG6QY1dCT
	 zzOU2fjUbNIYl9rowl9LxroRiZg53dgHovO3hry7T36ATUxUmbwpqthOj8A0alkNR6NuZ
	 Ld633kmu5UHFVOiD9hpSL/CxbwvHlRsgRsZNgXsBh+z3PjknE+hp+QQjWjDGqTl3jze3p
	 Tw4qHo0Br19AW8Uabgx0c/vxde47W37SpE8TZaO03c6O1dVz9gSoBqFaehKyVo6bQHICz
	 DW4LhTZ2K0S61Pkn+xfoRsFDAxMtSoNdybetAr3fM1ojncUZWVb0qZRJLKPz9vRUIIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivAEamPo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE3C606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 04:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivAEamPo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB01E1F00936;
	Wed,  9 Dec 2026 04:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796791819;
	bh=0SydIXfIC9L4+ZRIaRJxZHiG8fZwQ8wK7iAwGxXGVxY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ivAEamPoF1VV0KgBUXBvFPXZhyUbN2Yb/jd0k3YkSYjRMCywgZ7A+mU8xx/e36jJi
	 8hY3Nu0No9vpkQnBe9USHoK0kRCMPMv6WtAdoNUARvhAaYf2WMWs9xiKrlJwhMibEV
	 PkK+OWOg+JBvQnrR1khaTv29E+HyfaKqcoWgp72kw6htgECCE2mpSUrPWoB+P5l5XB
	 Wr7RbDd35oPVOFsRQ0dsHuy2/dCd368zUh8GDPskD7XX1yUDygXm+TS0U2aZg9HUGX
	 xR/VW7qWmilRNIcXP/bIgfbc2E8hA0Zz3JB0x/e6ahrpXB/J1QdhrvxJApoCPlYxbA
	 PW1m5FTLRmV3A==
Message-ID: <sashiko-outbox-258052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/3] ALSA: usb-audio: allow overriding mixer volume
 minima
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cryolitia PukNgae" <cryolitia.pukngae@linux.dev>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209-sound-rfc-v1-2-da82e842da35@linux.dev>
References: <20261209-sound-rfc-v1-0-da82e842da35@linux.dev>
 <20261209-sound-rfc-v1-2-da82e842da35@linux.dev>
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
Date: Wed, 09 Dec 2026 04:50:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ALSA: usb-audio: param_set_mixer_range() rejects longer
  0x-prefixed IDs
- [Low] ALSA: usb-audio: apply_mixer_range_override() matches
  non-Feature Units
--

commit 859368336ad52a3c78735a81d98f3db8ebda23e2
Author: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

ALSA: usb-audio: allow overriding mixer volume minima

This commit adds a mixer_range module parameter to override the minimum
volume of a Feature Unit control, matching by USB ID, AudioControl
interface, and unit ID.  The override runs after volume_control_quirks()
and before the dB range calculation.

> diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
> index 5cb16cf150bf2..85effc0750739 100644
> --- a/sound/usb/mixer.c
> +++ b/sound/usb/mixer.c

[ ... ]

> @@ -52,6 +54,71 @@

[ ... ]

> +static int param_set_mixer_range(const char *val, const struct kernel_pa=
ram *kp)
> +{
> +	struct usb_mixer_range *range =3D kp->arg;
> +	char buf[sizeof("ffff:ffff:255:255:min=3D-32768\n")];
> +	char *p =3D buf, *field;
> +	u16 vid, pid;
> +	u8 iface, unit;
> +	s16 min;
> +
> +	if (strscpy(buf, val, sizeof(buf)) < 0)
> +		return -EINVAL;
> +
> +	field =3D strsep(&p, ":");
> +	if (!field || kstrtou16(field, 16, &vid))
> +		return -EINVAL;
> +	field =3D strsep(&p, ":");
> +	if (!field || kstrtou16(field, 16, &pid))
> +		return -EINVAL;

[Severity: Low]
Can strscpy() reject valid 0x-prefixed entries here?

kstrtou16() with base 16 accepts a leading "0x" prefix, so a shorter
entry like 0x3302:0x12c5:0:2:min=3D-14464 fits in the 30-byte buffer,
whereas 0x3302:0x12c5:10:12:min=3D-14464 is truncated by strscpy() and
returns -EINVAL.  Sizing buf to leave room for 0x prefixes (or
explicitly rejecting them) would make the parsing consistent.

[ ... ]

> @@ -1309,6 +1376,46 @@ static void volume_control_quirks(struct usb_mixer=
_elem_info *cval,
>  	}
>  }
> =20
> +static void apply_mixer_range_override(struct usb_mixer_elem_info *cval,
> +				       struct snd_kcontrol *kctl,
> +				       int reported_min, int reported_max)
> +{
> +	struct usb_mixer_interface *mixer =3D cval->head.mixer;
> +	struct snd_usb_audio *chip =3D mixer->chip;
> +	int max =3D min(reported_max, cval->max);
> +	unsigned int i;
> +
> +	if (cval->control !=3D UAC_FU_VOLUME || cval->val_type !=3D USB_MIXER_S=
16)
> +		return;

[Severity: Low]
Can this check match non-Feature-Unit controls?

Other USB_MIXER_S16 controls that use usb_feature_unit_ctl overload
cval->control with a 1-based channel or output index.  For example,
snd_ftu_create_volume_ctls() in sound/usb/mixer_quirks.c leaves
cval->initialized =3D=3D 0 with cval->control =3D out + 1.

When mixer_ctl_feature_info() lazily initializes those controls via
get_min_max_with_quirks(), an override targeting that unit ID silently
applies only to Output 2 (control =3D=3D 2) instead of ignoring non-Feature
Units.  Tracking Feature Unit membership on cval would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-sound-rfc-=
v1-0-da82e842da35@linux.dev?part=3D2
