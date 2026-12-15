Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331236;
	b=mLJY5xmuD4niJ9F8KIispfwiNsD7fbpnS1L9wnSmvaksr8miSSFjN8gzY194K2EyWQyx
	 SP8EqL70I9wDqq2MOtw9MbJBuygsyIY9FWapQMOdymD8xIw8nFLg9zhLF5TcxQldbFjyl
	 wJebEDtRs0dj3If2WOFWMeppPVe7L71G3970UUiZsFak1n2ETg2c7iVfkf8KYMHb0Tr2T
	 hm2vUWsij0wgHtGuKsC0JHVxMdLdrIiVSLkSS2NvKh0bhBIrnU/WuK+kaVv+yfSQW1snN
	 CgTCWRQIGygpnB302vOCRdlZNQo+WXFaLMYR0E9DT8iVVWKq02EFBky77bz1ADhaFpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gSeGLV2XfjeIinZTpumEShqisoXUi0FnbEBd1KRo2Oo=;
	b=QJRmRo0TiSEzBuzlaVeGksL+k35zA+DCoVhqJ0w1BTqhQoBdAfANQlNGYnhZVxpiKpDZ
	 zxgFR/0RKTAbJ3sZD+AXaq39/qatZ3/KbncB6G4vZOF6TLaX2eZwClHz2FgVqLa7yhljg
	 jgGNIyuLSYsqrVtrQseCH7T6cjmHXVSwQLW6yVk+jfh0Adjht3s5b1w6WGyXfwm53UVDS
	 IO094JKLCIMfNrLmqFdO98uKQja/WnP3mny1sUa4Hu0pXya/EgH07e3a8+iB0KqtK9VKs
	 WL1ja8rozATgAzogFvLt87f6kOxpcVmtqUDf1UjumPrF4D3YoQOmG/1FyArlk7wpyDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKE9Mqez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53692606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 10:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKE9Mqez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 092E11F01566;
	Tue, 15 Dec 2026 10:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331236;
	bh=gSeGLV2XfjeIinZTpumEShqisoXUi0FnbEBd1KRo2Oo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CKE9MqezjZj1YQOyQqb/3XCyG816zhYmI5T9bMeXJ506zdbOxT5il1/DHqmdxQIJl
	 DOvj+M0gySeHfnl7g9F+bG0ZiJ1c+Q5OSEXRmI8qRu6c7ogu1kyswaD1gq6Qt7/jjO
	 cosxNOLtKVpLPM/1ghNnaO5mc/bbUKcRwUgnrfxHStjRp2W3rfIrket7W2QJfstygK
	 4y25M1iiTrHMX0mz5DEABWLRf25/wT/RcAbc0vjszYSlWXz0ics41dRM2GBmTBO+QQ
	 fkJdrbxjMW7iiFHfWfi1frYVUx81P6hQW6N5ocspFqXpzaeA8tXe6bu60MUIxG9EVP
	 YPwl5c/GTGwIw==
Message-ID: <sashiko-outbox-270396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] ALSA: hda/cs420x: Add CS4208 TDM speaker fixup
 for MacBook8,1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shih-Yuan Lee" <fourdollars@debian.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261215102627.12834-2-fourdollars@debian.org>
References: <20261215102627.12834-1-fourdollars@debian.org>
 <20261215102627.12834-2-fourdollars@debian.org>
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
Date: Tue, 15 Dec 2026 10:40:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: hda/cs420x: mutating ALSA core controls_rwsem and
  vd[0].access in fixup
--

commit 38e40704f404e200c65a828d10209caf47434e1b
Author: Shih-Yuan Lee <fourdollars@debian.org>

ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1

This commit adds the CS4208_MB81 fixup for the MacBook 8,1 to configure
its four MAX98357B TDM digital speaker amplifiers over digital pin 0x1d
with GPIO0 power control and dedicated 4-channel TDM stream parameters.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D110561

> diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus/c=
s420x.c
> index 160c4e10714e8..f515b5f5a6532 100644
> --- a/sound/hda/codecs/cirrus/cs420x.c
> +++ b/sound/hda/codecs/cirrus/cs420x.c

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
Can this avoid taking codec->card->controls_rwsem and mutating
kctl->vd[0].access directly from a codec fixup?

Retroactively disabling share_spdif_kctl reaches into ALSA core internals,
leaves a permanently-0 read-only IEC958 Default PCM Playback Switch
exposed to userspace, and leaves a window during sysfs reconfiguration
where the control is writable with share_spdif =3D 1.

Adding a suppression flag to struct hda_gen_spec (like suppress_vmaster
and suppress_auto_mute) to skip snd_hda_create_spdif_share_sw() in
snd_hda_gen_build_controls() would avoid touching ALSA core internals and
keep the unused control from being created.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215102627.1283=
4-1-fourdollars@debian.org?part=3D1
