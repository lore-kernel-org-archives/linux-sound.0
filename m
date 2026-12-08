Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742055;
	b=r1g+rSnOprvEmFBWLa+GksyuUW7aw0St6m0PmuWvfn1WfERWe/bQHAs28jSvtBSFMXLl
	 1F0+GRudYkCKHVgHVY884it8UU5xQrqcRm6r6gXa0AjJLrR193eKzf56a/EeFYCSx+WJz
	 rJoxiZfnAyOGAWXbWMDP0Jryn8W+x1riZ3/fZzKYKMH9gzpoZae0GhHXwU5mkEJMltiEB
	 /pP2cx6Ar6WAIsJss7pamR4CAu3daLh27cYokZzR8kaoUwfPpv/KZS2xNCeTKKTkWgDa6
	 lsQPPyX4VltqnHU4X5y0ms/Sr9aYOENIgDM7BalJX1r+hLCZ1g7BKWFHxhyiBlTXDUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742055;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o8nLECIhM+N33dmXcFXDu/mtFWswmKCY9c+aIGbauhI=;
	b=bimHMcb5EjxsMoXfMrRR+aq6K96sT13rDivPTAYeK/6no5XZsHEE+xemlhV98UCWsvkB
	 KKoMoztK40bHWrcGPaFDqxnLcFtTIHzLvu6GM5rGamcXScAUJd4LjCZwfb+4YnBEH/jzm
	 H27uxlnSReJqzu4d7BSpCFS48AYqbr19thP++SR/nlxU/zN86/owNUx36Fr3icaK09Q19
	 QYzyEWF7vqLZKovWhTilIaowEdqfWwPS7cvD6nY5cijPKNFqmxfB8AlUPHNRv6dgk5ls6
	 z2ZMNAB5opL9EccBqdZrOTN+GtBm+LMkMUZHF6F7kOE7tOGWpskb4NJG0wdMwnztqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4ldsHsE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE8D606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 15:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4ldsHsE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 529C11F0092B;
	Tue,  8 Dec 2026 15:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742055;
	bh=o8nLECIhM+N33dmXcFXDu/mtFWswmKCY9c+aIGbauhI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a4ldsHsEuElJaAW+r56gzcVFCSgdK1krC+wEOn0d3Oeo5rFQ9lrnGg/3mvpUINvOp
	 DGM0pzkY7vhA4b+XS37rhXxibjJSY3gVniyYRmpnEj8mC1u18TQDyfjpxEBid89a3U
	 wXYg8ZZ/+ZF1Jpivz7o1nUn04m9+lUmZZqJNI5RzQCACBzeGA5viaBCntHLJpZZBR/
	 ucnI/kIEKND3FejEHfz9YsVjC+oBB2S5Z2e0AAbFO8waGmNj1Z72FHZuxFcCyGIlgy
	 bCPE//pBok8iUTTPkRls3HtiSgp4i17JVvYTrLyNlhEkZczmM6/olFAgfRk6t8ENna
	 O6dA/jr0eqTcw==
Message-ID: <sashiko-outbox-256823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] ALSA: hda/cs420x: Add CS4208 TDM speaker fixup
 for MacBook8,1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shih-Yuan Lee" <fourdollars@debian.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208143548.7333-2-fourdollars@debian.org>
References: <20261208143548.7333-1-fourdollars@debian.org>
 <20261208143548.7333-2-fourdollars@debian.org>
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
Date: Tue, 08 Dec 2026 15:00:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: hda/cs420x: unlocked share_spdif/kctl update in
  cs4208_fixup_mb81()
- [Medium] ALSA: hda/cs420x: cs4208_mb81_hp_present() treats phantom
  jack as plugged
--

commit 8c17c501cff597484f6f503db14a2eb00415f718
Author: Shih-Yuan Lee <fourdollars@debian.org>

ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1

This patch adds a CS4208_MB81 fixup for the 12-inch MacBook (MacBook8,1) to
configure the 4-channel TDM digital speaker path on pin 0x1d, constrain its
playback format and channel map, and toggle GPIO0 speaker amplifier power on
headphone jack events.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D110561

> diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus/c=
s420x.c
> index 160c4e10714e8..a5232782da3db 100644
> --- a/sound/hda/codecs/cirrus/cs420x.c
> +++ b/sound/hda/codecs/cirrus/cs420x.c

[ ... ]

> +static bool cs4208_mb81_hp_present(struct hda_codec *codec)
> +{
> +	hda_nid_t hp_pin =3D cs4208_mb81_hp_pin(codec);
> +
> +	return hp_pin && snd_hda_jack_detect(codec, hp_pin);
> +}

[Severity: Medium]
Can cs4208_mb81_hp_present() treat a phantom headphone jack as plugged in
and keep the internal speaker amplifiers powered off?

When jack detection is disabled via the jack_detect=3D0 hint, add_jack_kctl=
()
marks pin 0x10 as a phantom jack.  snd_hda_jack_detect() returns true for
HDA_JACK_PHANTOM (unlike detect_jacks(), which checks =3D=3D HDA_JACK_PRESE=
NT),
so cs4208_mb81_update_gpio() drives GPIO0 low and leaves the speakers off.

In addition, cs4208_fixup_mb81() calls snd_hda_jack_detect_enable_callback()
under HDA_FIXUP_ACT_PROBE without checking is_jack_detectable(codec, hp_pin=
),
enabling unsolicited events on a non-detectable pin.  Checking for
HDA_JACK_PRESENT and gating registration on is_jack_detectable() fixes both.

[ ... ]

> +	case HDA_FIXUP_ACT_BUILD:
> +		if (!spec->mb81)
> +			return;
> +		/*
> +		 * Never mirror 2-channel analog HP playback onto the 4-channel
> +		 * TDM speaker converter or clamp HP stream capabilities to it.
> +		 */
> +		spec->gen.multiout.share_spdif =3D 0;
> +		kctl =3D snd_hda_find_mixer_ctl(codec,
> +					      "IEC958 Default PCM Playback Switch");
> +		if (kctl)
> +			kctl->vd[0].access &=3D ~SNDRV_CTL_ELEM_ACCESS_WRITE;
> +		break;

[Severity: Medium]
Does clearing share_spdif and stripping SNDRV_CTL_ELEM_ACCESS_WRITE here
race with concurrent userspace control writes during codec reconfiguration?

During reconfig_codec(), the card is already registered, so
snd_hda_gen_build_controls() publishes "IEC958 Default PCM Playback Switch"
as writable before HDA_FIXUP_ACT_BUILD runs.  Mutating share_spdif without
codec->spdif_mutex and vd[0].access without card->controls_rwsem can race:

CPU0 (reconfig_codec)             CPU1 (userspace ioctl)
snd_hda_gen_build_controls()
  snd_hda_create_spdif_share_sw()
    snd_ctl_add() /* RW */
  share_spdif =3D 1
cs4208_fixup_mb81()
  share_spdif =3D 0
                                  snd_ctl_elem_write()
                                    down_write(&card->controls_rwsem)
                                    vd->access & WRITE /* true */
                                    spdif_share_sw_put()
                                      mutex_lock(&codec->spdif_mutex)
                                      share_spdif =3D 1
                                      mutex_unlock(&codec->spdif_mutex)
                                    up_write(&card->controls_rwsem)
  kctl->vd[0].access &=3D ~WRITE    <-- data race; share_spdif stuck at 1

This leaves share_spdif stuck at 1 on a read-only control, allowing analog
headphone playback to cross-route onto or clamp against the 4-channel TDM
converter, and causes a data race on kctl->vd[0].access with concurrent
control ioctls.

Stripping SNDRV_CTL_ELEM_ACCESS_WRITE under card->controls_rwsem before
clearing share_spdif under codec->spdif_mutex (or skipping creation of the
SPDIF share switch in snd_hda_gen_build_controls()) avoids the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208143548.7333=
-1-fourdollars@debian.org?part=3D1
