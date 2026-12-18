Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607749;
	b=3YLLyv+zP2CbQK2T38Dcevk9EbjtVIZUyv4Waom0FnTKqTa4e1X8q0z3OYQxxsb88q5J
	 RUL8921piPXKJYeoYML1aEESRxTTz9wU9UQtuB88tB0H1RhBTvmnKJVr/9zkHKt4Etk+t
	 0suJGQ0hvWFJQftf5r1IZvaq2TbKlqf/3dh5n+BWUObdkk3Wb1Rzg4Px+32V2ZAvac9nI
	 6nZ6Yy3u0GZPXkNXdqwelCSG0GeWRmj/0YQkEKPGDvQw3MLY94/l82YS1St4gDddHHEi+
	 b5wM40y9olqVQEab1AqZnFroikPgqxSurH2A7P2kwLusL1Wf/pNwpIDS0fPRpr6I1wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607749;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qwL0ic2aUtkStW1ZAAIhlSCZeZw4yaHccH8I/8gLhFo=;
	b=tIaYmwfPY0vrzJEq3JxaRjU+6Qyk7RJhqrImShzrmFqb6ktoIofKCwHxB3U4FwwU9czu
	 bTLOHUvvkhEnRYSlEelhmohrQQcR3dfklo1AXPtFRnmZCDGoyxt3t+r2oftgBAul0Ken/
	 4h273VjP81/b+Ko0bnTTeCH9h80i42k/sqZuldwrI+jBcSPJsV00HyuSWLuKKmWKBCp5e
	 3Xo/LFrr6TE5tuFFzJyQHBCtXk/nwhnkW6SdalBbp4z0r2DG5R8j5P0UiXYrIxzFF4BTa
	 sOwiDpUwNU8CIjYO0J4hqMn4NdxAnA6SKoFsb8dm9H4voApyHGWpTGLU283YUy2jHyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHXpr1fu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C544606A683
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 15:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHXpr1fu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE31D1F000DB;
	Fri, 18 Dec 2026 15:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607749;
	bh=qwL0ic2aUtkStW1ZAAIhlSCZeZw4yaHccH8I/8gLhFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HHXpr1fuQxMc2FvYxi9i35NIaVC4oB41JKYhm13flrgyBYsaVTzm8t74tR3G3Agpv
	 CiZfuTatf5lq4+P30pLi09A/23oeCAsNaUsQ+KESWRaaZAyyY78ys7BHOQICZZzDHS
	 89KBLhJKgmojqeJyllyyiF0AEzyY8elPiZpd7kCxF2OM5LZLpb96Q3jmSYnwvyKjjY
	 qjTCHMrhRYjkjGtsbT9GrM3ZigvCiby9fabgHTTvh1kD3o+4hkVJZyqKmmhy0/Oa1q
	 WrJHCM6rzk/JlsveH4jxFntyU7Yzr2jFH+DpE3V/HIbFyFxI3fAk91P9lhWqML3Vm5
	 9t4+8lQhiNUzA==
Message-ID: <sashiko-outbox-278023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] ALSA: hda/cs420x: Add CS4208 TDM speaker fixup
 for MacBook8,1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shih-Yuan Lee" <fourdollars@debian.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261218151231.8617-2-fourdollars@debian.org>
References: <20261218151231.8617-1-fourdollars@debian.org>
 <20261218151231.8617-2-fourdollars@debian.org>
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
Date: Fri, 18 Dec 2026 15:29:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: hda/cs420x: mutating ALSA core controls_rwsem and
  vd[0].access in fixup
--

commit 1d9e7001febe30e9efa2ae49ee88faa19a023e14
Author: Shih-Yuan Lee <fourdollars@debian.org>

ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1

This commit adds the CS4208_MB81 fixup for the 12-inch MacBook (MacBook8,1)
to configure its 4-channel TDM digital speaker path on pin 0x1d, program
the Boot Camp NID 0x24 coefficients, serialize GPIO0 speaker amp updates on
headphone jack events, and disable analog-to-SPDIF stream sharing.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D110561

> diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus/c=
s420x.c
> index 160c4e10714e8..f515b5f5a6532 100644
> --- a/sound/hda/codecs/cirrus/cs420x.c
> +++ b/sound/hda/codecs/cirrus/cs420x.c

[ ... ]

> +static void cs4208_fixup_mb81(struct hda_codec *codec,
> +			      const struct hda_fixup *fix, int action)

[ ... ]

> +	case HDA_FIXUP_ACT_BUILD:
> +		if (!spec->mb81)
> +			return;
> +		/*
> +		 * Never mirror 2-channel analog HP playback onto the 4-channel
> +		 * TDM speaker converter or clamp HP stream capabilities to it.
> +		 * Follow controls_rwsem -> spdif_mutex ordering and drop WRITE
> +		 * permission before clearing share_spdif so concurrent ioctls
> +		 * during reconfig cannot race and leave share_spdif stuck at 1.
> +		 */
> +		scoped_guard(rwsem_write, &codec->card->controls_rwsem) {
> +			kctl =3D spec->gen.multiout.share_spdif_kctl;
> +			if (kctl)
> +				kctl->vd[0].access &=3D ~SNDRV_CTL_ELEM_ACCESS_WRITE;
> +			scoped_guard(mutex, &codec->spdif_mutex)
> +				spec->gen.multiout.share_spdif =3D 0;
> +			if (kctl)
> +				snd_ctl_notify(codec->card,
> +					       SNDRV_CTL_EVENT_MASK_INFO |
> +					       SNDRV_CTL_EVENT_MASK_VALUE,
> +					       &kctl->id);
> +		}
> +		break;

[Severity: Low]
Can this avoid reaching into ALSA core internals (codec->card->controls_rws=
em
and kctl->vd[0].access) from a codec fixup?

Retroactively stripping write access here leaves a permanently-0 read-only
"IEC958 Default PCM Playback Switch" exposed to userspace for a TDM speaker
path that can never share analog playback, and creates a brief window during
sysfs codec reconfiguration where the control is writable with share_spdif
set to 1 before HDA_FIXUP_ACT_BUILD runs.

Adding a suppression flag to struct hda_gen_spec (alongside suppress_vmaster
and suppress_auto_mute) to skip snd_hda_create_spdif_share_sw() in
snd_hda_gen_build_controls() would avoid touching card->controls_rwsem and
vd[0].access while omitting the unused switch altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218151231.8617=
-1-fourdollars@debian.org?part=3D1
