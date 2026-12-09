Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828073;
	b=fOMK2uJs/GDEqlrBDd484WzJZiL/UbZFUIMzNL/FgNvHLfKkPyUa2iX38udJol85JF23
	 36LV2Qy2KAWMN4EG+cheS3kO70Hi1lLl74yo16RgBgdipJLq1wHAOdI3C+FAa9Qh7iBc6
	 ChKVPXLycjQ2hLiycHDbW/wAQcmqZAxHVNTtHeM4L+itJWbCaipHdJXAc57+fhhDyYSZC
	 C9uVGwetRQFAyKyKVI8oNNu1p//jLQSCoYgf5d2iH+hCH1yGeuuCnBVyuRnYyodc1HJDd
	 +ZsctsB5UngtdZ1P+HAv9QtKQZxi8VnH4gMATvxEGzektB7aASUGB/tEOLR3L0eacTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XHf7cM1ncOtcIO6PNekiCgiz47FO28S3Dc3GyVzqSUg=;
	b=pDmkfQ7bZqoKUDhBiE2GjeO+DqdYJctQyzhqIIruhILDJJ0qJDzba7Fcfsqz/4U8IYB8
	 zG0jrC4qKwSa066Q5ZvrfkGRyB68kwg0VrJXDIcvSt4hLd82bSvfmO2juERKwuovSLyNX
	 KNuQ/LdyugLwfy1b4rf/2qyy0l3WbSC9LLOslAEM/qsObxlIEq8SJAk+Riokplp3bWH1Z
	 Ig3Di4oOddc/+kRDdJBEjobnv4sLgk63Z9sHN/21p4m8X/UlAsmkmJJT3KcQ5fNE6q8HK
	 VaqSZHkUGds1FOURaXi6yuoX4n6WVl46KQMbRY5rLxLkObYR2DGM1DwVzcaJr2tZrOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O8ZCzFP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8E1606A68D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 14:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8ZCzFP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756FB1F00936;
	Wed,  9 Dec 2026 14:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828073;
	bh=XHf7cM1ncOtcIO6PNekiCgiz47FO28S3Dc3GyVzqSUg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O8ZCzFP/NIbfm/itD0TmwNXfes+tj2qza0A5nc9igcaRbtmyKiYek/dubRUHjoPbe
	 8RNpC6nWicrlmTTd564gMpLie1Ty0LsOJ42OAPJAESUL++V+DMv3yZIA4ZULUXG4UB
	 N/ZJGzrRo/9SHcd3+qDg8xuJuk5Py6dSFnNt01siOfmOxk8OHmzTL9ABEK5deDYwjF
	 d9pWN222G+PA/J1yQ6w/X1XxTjbnd5J8BlPQJyaW6+HgmaDaQhRxtcyP6aCeOuyuDz
	 ymhqWiS8YzS6FHqXcWS4S2b2X718Xd4hHgpTCvu4X+YrgKLJCsrwXrYZSBPF47dapL
	 RYqawf5A+P6vg==
Message-ID: <sashiko-outbox-258976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] ALSA: hda/cs420x: Add CS4208 TDM speaker fixup
 for MacBook8,1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shih-Yuan Lee" <fourdollars@debian.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209143431.19529-3-fourdollars@debian.org>
References: <20261209143431.19529-1-fourdollars@debian.org>
 <20261209143431.19529-3-fourdollars@debian.org>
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
Date: Wed, 09 Dec 2026 14:54:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: hda/cs420x: cs4208_mb81_hp_present() ignores
  jack_detect=3D0 on init
- [Low] ALSA: hda/cs420x: missing VALUE notify and card-wide ctl lookup
  in mb81
- [Low] ALSA: hda/cs420x: mutating ALSA core kctl internals instead of
  opt-out
--

commit 349e66b951f388352ea3781b53c7d53e57f39681
Author: Shih-Yuan Lee <fourdollars@debian.org>

ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1

This commit adds a CS4208_MB81 fixup in the Cirrus HD-Audio codec driver to
support the four MAX98357B TDM digital speaker amplifiers on the 12-inch
MacBook8,1. It configures pin defaults, NID 0x24 TDM coefficients, 4-channel
44.1 kHz S16_LE digital PCM constraints, GPIO0 speaker amplifier power
control, and disables analog-to-SPDIF stream sharing.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D110561

> diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus/c=
s420x.c
> index 160c4e10714e8..c145526a2cb13 100644
> --- a/sound/hda/codecs/cirrus/cs420x.c
> +++ b/sound/hda/codecs/cirrus/cs420x.c

[ ... ]

> +static bool cs4208_mb81_hp_present(struct hda_codec *codec)
> +{
> +	hda_nid_t hp_pin =3D cs4208_mb81_hp_pin(codec);
> +
> +	return hp_pin &&
> +	       snd_hda_jack_detect_state(codec, hp_pin) =3D=3D HDA_JACK_PRESENT;
> +}

[Severity: Medium]
Does cs4208_mb81_hp_present() ignore jack_detect=3D0 during initial cs_init=
()?

In snd_hda_codec_build_controls(), snd_hda_codec_init() runs before
build_controls() -> snd_hda_gen_build_controls() ->
snd_hda_jack_add_kctls() creates the phantom entry in codec->jacktbl.
When jack_detect=3D0 is set, cs4208_fixup_mb81() skips creating a jacktbl
entry and callback for hp_pin, so snd_hda_jack_detect_state() finds no
jacktbl entry and falls through to hardware pin sense.

If headphones are plugged in at boot or reconfig, initial cs_init() drives
GPIO0 low and mutes the speakers; because no jack callback was registered,
unplugging headphones never restores GPIO0 until a suspend/resume cycle.
Checking is_jack_detectable(codec, hp_pin) here avoids querying raw hardware
pin sense before phantom jack creation.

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
> +			kctl =3D snd_hda_find_mixer_ctl(codec,
> +						      "IEC958 Default PCM Playback Switch");
> +			if (kctl) {
> +				kctl->vd[0].access &=3D ~SNDRV_CTL_ELEM_ACCESS_WRITE;
> +				snd_ctl_notify(codec->card,
> +					       SNDRV_CTL_EVENT_MASK_INFO,
> +					       &kctl->id);
> +			}
> +			scoped_guard(mutex, &codec->spdif_mutex)
> +				spec->gen.multiout.share_spdif =3D 0;
> +		}
> +		break;

[Severity: Low]
Should snd_ctl_notify() run after clearing share_spdif and include
SNDRV_CTL_EVENT_MASK_VALUE?

snd_hda_gen_build_controls() publishes "IEC958 Default PCM Playback Switch"
with share_spdif =3D 1 before HDA_FIXUP_ACT_BUILD runs, so notifying only
SNDRV_CTL_EVENT_MASK_INFO before resetting share_spdif leaves subscribed
mixer clients with a stale cached value of 1 during codec reconfig.

Also, snd_hda_find_mixer_ctl() searches card-wide rather than using
spec->gen.multiout.share_spdif_kctl, so if this codec skipped creating the
switch (for example under user_pin_configs), this can strip
SNDRV_CTL_ELEM_ACCESS_WRITE from another codec's or user-created control of
the same name.

[Severity: Low]
Can this use an opt-out flag on struct hda_gen_spec instead of locking
codec->card->controls_rwsem and mutating kctl->vd[0].access directly?

snd_hda_gen_build_controls() is the only place that creates "IEC958 Default
PCM Playback Switch" and sets spec->multiout.share_spdif =3D 1. Gating that
on a parser opt-out flag (like suppress_auto_mute or suppress_vmaster)
avoids reaching into ALSA core kctl internals, avoids exposing a dead
read-only switch stuck at 0, and closes the transient share_spdif =3D 1 win=
dow
during codec reconfig.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143431.1952=
9-1-fourdollars@debian.org?part=3D2
