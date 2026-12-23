Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035990;
	b=X7IW67zKM1D+MUTFgojnli6SJLX/aAZSdcpQYpJkwqRRsyp1w4tzD4th9/MwKPhsWqaq
	 2lh7YI8Ymi55te5Tqh9uyKR6dvbEtzUECqjbQZkdjPiTPivkf4Ytpv1xIwHWAwwUAbzW9
	 LV3jPK5ZYLVUtFYolzAGsYRcQso+jJhiraizzvGKIcsJacx9PxxlLHJEoHbtyQpi8RQKn
	 k0NXCyD/E1xHfUG/aHlgp7Tt5kqWtQ5TyC9KeoFu9TuV62fEP4d9wOxe3ZM5xAtolDYKO
	 TXtPZMjbiTx2Xjl/UEon+Fo0dskJGPBMvnHAV2NjJnZlPxKhy4jiUjBGLK1FbyIQGSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4SRc0t0dyrTmUdJnXoOS/cIY/zhQmYSE1bXeKHvqZwY=;
	b=NNZfhVlQr+R0F3Nues+I6H50faVbnMoXtR39WPmIhAHABWfoYA/U3gfD78k+rljztz0E
	 2Re0SwGvgtitwwBfcbvOoUJEzW2jVr/9iySwkeAuOzYlBd5Mu+ZPnGC+bBkxWWiqCi4vy
	 boaNr2iBOEhfZXpmAJ8P6TIlIJ+g1usqiLWBKtJQrjwKubPxp8iLdcWsncpnjIyDETWwp
	 pwZTArtVfydu2WWKvkOIPx0kHnILGTG3wWG4RuWzfGEPffKw/s6yrwELEaBW8QSNirojf
	 kx+Z1HlrM74gPfWdtTx1ZFAgREeZsaI0Aizf9XOeR6gI+JYxzQfsRZz8LNVmEdzN/JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MavwsB8p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3480606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 14:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MavwsB8p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4410C1F000D9;
	Wed, 23 Dec 2026 14:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035990;
	bh=4SRc0t0dyrTmUdJnXoOS/cIY/zhQmYSE1bXeKHvqZwY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MavwsB8pC2YhpCmG+xf+aVELmOnznQ8Nxz0ObDayaBi9WbrxZ5IFmQbKVONWcWF8H
	 kjArrj2rBa9cbTdICyucyMoH8GNZ1yZERfQT4UsXwFw7+dCmtwFuljBaVeK++kdric
	 S0hgcLmtwweZMSNI6a85n7EFClv/flfbHBa1ik5zbVK00MBMtYdZdR5IYRXemgPr2E
	 ERYuwbwFrb/rWfhjXs7PqwH1KAhd+CkDQPq+SKy42i/eWflp8Yct3EX0rwuAQXZJUb
	 Cvu6T3Kptta/oSV1HAnbGReUlmSRpQ6OUlGhxWMzugZ6ijJXHb70PF8y3a5+6cwDm8
	 yoCnE4Cjh5/6w==
Message-ID: <sashiko-outbox-286288@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Fix headphone detection on HP Laptop
 15s-eq3xxx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Mergel" <alexion4@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261223141645.22619-1-alexion4@gmail.com>
References: <20261223141645.22619-1-alexion4@gmail.com>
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
Date: Wed, 23 Dec 2026 14:26:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: hda/realtek: alc_fill_eapd_coef() bypasses
  spec->skip_coef36
--

commit eed8b6f06c28e96fcb276b84bd5efe76d198a000
Author: Alexander Mergel <alexion4@gmail.com>

ALSA: hda/realtek: Fix headphone detection on HP Laptop 15s-eq3xxx

This commit adds a skip_coef36 flag to struct alc_spec and a fixup for
the HP Laptop 15s-eq3xxx (PCI SSID 103c:89fc) to skip writing COEF 0x36
in alc256_init().

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index 4c0da98cfe426..8b6a13a0a9dad 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -499,7 +499,17 @@ static void alc256_init(struct hda_codec *codec)
>  	 * Documentation/sound/hd-audio/realtek-pc-beep.rst for details of
>  	 * this register.
>  	 */
> -	alc_write_coef_idx(codec, 0x36, 0x5757);
> +	if (!spec->skip_coef36)
> +		alc_write_coef_idx(codec, 0x36, 0x5757);
> +}
> +
> +static void alc236_fixup_hp_skip_coef36(struct hda_codec *codec,
> +					const struct hda_fixup *fix, int action)
> +{
> +	struct alc_spec *spec =3D codec->spec;
> +
> +	if (action =3D=3D HDA_FIXUP_ACT_PRE_PROBE)
> +		spec->skip_coef36 =3D true;
>  }

[Severity: Medium]
Does alc_fill_eapd_coef() still write COEF 0x36 even when
spec->skip_coef36 is set?

sound/hda/codecs/realtek/realtek.c:alc_fill_eapd_coef() {
    ...
	case 0x10ec0215:
	case 0x10ec0236:
	case 0x10ec0245:
	case 0x10ec0256:
	case 0x10ec0257:
	case 0x10ec0285:
	case 0x10ec0289:
		alc_update_coef_idx(codec, 0x36, 1<<13, 0);
		fallthrough;
    ...
}

alc_fill_eapd_coef() is reached via alc_pre_init() in two paths:
alc269_probe() calls alc_pre_init() before snd_hda_pick_fixup() and
HDA_FIXUP_ACT_PRE_PROBE have set spec->skip_coef36, and alc_init() calls
alc_pre_init() again on S4 resume right before alc256_init().

On a 0x10ec0236 codec matching this quirk (or any future user of
spec->skip_coef36 on one of these codecs), COEF 0x36 is still written on
probe and hibernation resume, leaving verb reads and headphone detection
broken.  Checking spec->skip_coef36 in alc_fill_eapd_coef() and running
HDA_FIXUP_ACT_PRE_PROBE before alc_pre_init() would close both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223141645.2261=
9-1-alexion4@gmail.com?part=3D1
