Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292389;
	b=JMaeedOr9ma3YUaS5gi99lNIR7UfFYTRtizsZM4OZ/l1pkgx4n8hcHOyd7UCpf3FBj0V
	 xvHr1HTKnG7dqcGEhEs+ECZ7SveM8+6vl+31AIuCOniZroXEv07WH5WsInaXLH3vN11ZY
	 WJu6MaUjQn094yL6RIdedkShENbSXkn1L6nVJy8qm3eJJHmxPHNNWCjmhRiE3Z2nmkQZf
	 dK2tF/+sDSGig3Tb2TMWzJxyjGd4VsJ1fLMIbq9nPuLPIE4U/3xwh0+l5WjOToZ/EcLNh
	 ZRWmC8MS9blVz+BnpHiC/C9JKEvp1sgOO9xMEBys+OP+0xzFiylAddqxLT3e6r1Bh0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292389;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A4lPcWadI879+jjM0LfyqkMvUmz1XiUWqW/a5KLNlCg=;
	b=VlGmK7ZxiyKX9xhqRSabKXi9FgwOKajbu6OxhtTfup6A5S8DRj7IO2tt/XwwDwG72Iwu
	 HEcnlbPQq3VSY43iM21nwiuPuyxNAgf57WP5xNr7Lezfu+80WnF2lHb1SxR6esFlkR49p
	 WGxaUCg2SwYfNCGuvQOhUq0ukKyypT228LwPBMD8UFxWrHjo506yGPwoCgtUmIzJ8MRgs
	 1Osp74sPt/nWAS0K13C4JuKi3yT13OkItIJbzuyj52VScfrIER5w59DSxU2HfSYvS/Yrd
	 RkhYgiU/dcAbawz8XaJV+4ABx2zWE82NEbj7C7aGPKTUo5jAzBua32ZKNXXa/vSdjbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oJ07d0/C";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44C9606A32D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 23:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJ07d0/C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 652181F01569;
	Mon, 14 Dec 2026 23:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292389;
	bh=A4lPcWadI879+jjM0LfyqkMvUmz1XiUWqW/a5KLNlCg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oJ07d0/CX9SPQoINHNhfiZZaHuRRH01+A9C9wIm96vCUNtlsfM7jM4QhHzJfJHSp8
	 rKKrw8e+uwIZ8NbE/Y2+MmsT34ZDOZzRjp85+qd/5olNaGpbJYIVjYaazRYo6PULeu
	 nkMlYuXoegwjJ1FFdkaSmBTocVjpd092ouGVtHEXbbLbFPKW1gbPc/WZzTllvYc/vZ
	 nMRgfQ+tclnjpegsZ6wKSOSmLxWSeAaHFiU3oCMGGjvhM/7PjZFnRj7vksdxkaxRk4
	 uk9k7Snu6RXc7MXK4si2v15xml2RNoeU3O+pV7afs6YJz0nlsk9O9QvrXCf4ws74EL
	 hzWDdamPp4Utw==
Message-ID: <sashiko-outbox-269648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] ALSA: hda/cs420x: Add CS4208 TDM speaker fixup
 for MacBook8,1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shih-Yuan Lee" <fourdollars@debian.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214233714.30393-2-fourdollars@debian.org>
References: <20261214233714.30393-1-fourdollars@debian.org>
 <20261214233714.30393-2-fourdollars@debian.org>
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
Date: Mon, 14 Dec 2026 23:53:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ALSA: hda/cs420x: mutating ALSA core controls_rwsem and
  vd[0].access in fixup
- [Low] ALSA: hda/cs420x: unpropagated OOM in cs4208_fixup_mb81() leaves
  probe broken
--

commit f7a7df7dbcfe823b435a3fd963604ce54ce0d865
Author: Shih-Yuan Lee <fourdollars@debian.org>

ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1

This commit adds the CS4208_MB81 fixup for the MacBook 8,1 to drive its
four MAX98357B TDM digital speaker amplifiers over digital pin 0x1d and
GPIO0.  It configures the pin defaults, vendor coefficients, 4-channel
TDM digital playback stream, GPIO serialization, and SPDIF sharing.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D110561

> diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus/c=
s420x.c
> index 160c4e10714e8..f2cc5dccfdd45 100644
> --- a/sound/hda/codecs/cirrus/cs420x.c
> +++ b/sound/hda/codecs/cirrus/cs420x.c

[ ... ]

> @@ -664,6 +757,177 @@ static void cs4208_fixup_spdif_switch(struct hda_co=
dec *codec,

[ ... ]

> +static void cs4208_fixup_mb81(struct hda_codec *codec,
> +			      const struct hda_fixup *fix, int action)
> +{

[ ... ]

> +	switch (action) {
> +	case HDA_FIXUP_ACT_PRE_PROBE:
> +		mb81 =3D kzalloc_obj(*mb81);
> +		if (!mb81) {
> +			codec_err(codec,
> +				  "Failed to allocate MacBook 8,1 fixup data\n");
> +			return;
> +		}
> +		mutex_init(&mb81->gpio_mutex);
> +		spec->mb81 =3D mb81;

[Severity: Low]
Should cs4208_probe() propagate an allocation failure here instead of
succeeding in a broken state?

Because cs4208_fixup_mb81() returns void, a kzalloc_obj() failure leaves
spec->mb81 as NULL and skips all MacBook 8,1 pin defaults, COEF verbs,
GPIO0 setup, and TDM stream constraints while cs4208_probe() still
returns 0.

Checking codec->fixup_id =3D=3D CS4208_MB81 && !spec->mb81 after
HDA_FIXUP_ACT_PRE_PROBE in cs4208_probe() and returning -ENOMEM would
propagate the error cleanly.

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
Can SPDIF sharing be suppressed in snd_hda_gen_build_controls() instead
of locking card->controls_rwsem and mutating kctl->vd[0].access here?

Acquiring card->controls_rwsem for write reaches into ALSA core internals
that no other driver outside sound/core/ touches, leaves a permanently-0
read-only IEC958 Default PCM Playback Switch exposed to userspace, and
leaves a window during codec reconfig where share_spdif is writable as 1.

Adding a suppression flag to struct hda_gen_spec (similar to
suppress_vmaster or suppress_auto_mute) and checking it alongside
!spec->no_analog in snd_hda_gen_build_controls() would avoid creating the
control altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214233714.3039=
3-1-fourdollars@debian.org?part=3D1
