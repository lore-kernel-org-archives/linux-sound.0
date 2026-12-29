Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505999;
	b=y6bhi20NHlS7vi98sf7La7NG9drHaneGh+ZLy3N2JhMx4FSGZQE/oU2U4kXk1O16/hnA
	 fGsNfI4CSJ7OYLblqf7TdnC+7p7+gDkqN2+/lEtmTlHL80IOiWPWmvhFZ28dFN373Zin/
	 /hfYVtWQOzUZo31wYIZusmRBEh2xPDHwY+1zT64DY7IAYBaQJFp5fNG8GRjr5b6zuUEiF
	 PEOYn0iNv2nN1oowNN6Y94y2jiDlYe6epFD5OKx5P5bT50Q/wcx2e7aLTUKGHbQc4HSRF
	 AqSBcLCMzp/0B5t8EOkC5ZWDqwkaLlC1sgifuhYwpbn0kOpK8MuSMM+VPjaLx6dxrwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505999;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EwYPByhc+MZKlin6Q3vTq9NhZduTUfWew2ilU2TFlHY=;
	b=WoE4TKzej4U4Fv2Vx7UlF4bMfGBaCbho5QKYgCSEIqS8GdofhCCdTgqt4GxmJX5/Wnnx
	 /Ht/5ZcceJoX6rRS/qEObFgqvYftJrmqd8xtdyoidFAEgpWPWIP7oiS/J2+FCJguAddfV
	 Fj/bPVeJ1NV9QPR5BQwQqBI98Nj60bz+i28DzNl41XHSAdmT04rxwOtz3TF1PTtkW4Rz4
	 bgZi9iulkRbq8VmH+wQvB+N/h0iMDxtCQ0nJIg/u7zI/68UCtZwZgronuY3RpW8YNAnZv
	 UbIyCuWtvft7rRbf53JzsKxiDDsRW5dyuWwCxPgJ0Ia/ORgqQ+bN+89APXNMZklIhnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5Rj0DWX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA585606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 00:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5Rj0DWX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265131F000D9;
	Tue, 29 Dec 2026 00:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798505999;
	bh=EwYPByhc+MZKlin6Q3vTq9NhZduTUfWew2ilU2TFlHY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i5Rj0DWXn5ieiK9unTCe/iTDx0Vt08/OINoqcgtGc9o8cjdClAA7YTX1cA8p0KI+F
	 3Wz7QclG9bXHkhEJl1bUDqD1VDw1B+FbrIPlajBzFkCuFmLgLocPvK5gAPxQED0sL9
	 lCbK+Z3cM7rPo3QF06Z7pAB737SaOqJo2Zo2USxapIXCU6xc0n1sPTbXBmPhVnQlgx
	 8s/+Mouycb688J5ohoXdaZMBHRAfM0wRqusS8NeJCKdh3oxc5fGpvHtsC/e5vy79xX
	 jUjArzXuqc3Bl2yfS62ZAnBseY1pMQBMp6cMr42OisbLgx6EkK7pbUQgNWO5ryQq+l
	 /H2XOgSlY71pg==
Message-ID: <sashiko-outbox-291008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: hda/hdmi: keep the ELD while the sink reports
 it is being updated
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tw6HFoSBIbnlr?= <tomashnyk@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261229004501.1826208-1-tomashnyk@gmail.com>
References: <20261216184105.88250-1-tomashnyk@gmail.com>
 <20261229004501.1826208-1-tomashnyk@gmail.com>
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
Date: Tue, 29 Dec 2026 00:59:58 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ALSA: hda/hdmi: update_eld() fails to cancel pending
  per_pin->work
- [Medium] ALSA: hda/hdmi: suspend and PM errors strand stale ELD and
  drop eld_updating
- [Medium] ALSA: hda/hdmi: unlocked suspend resets and work re-arm race
- [Medium] ALSA: hda/hdmi: inconsistent locking on per_pin->repoll_count
- [Low] ALSA: hda/hdmi: commit message contradicts unconditional
  repoll_count reset
--

commit 8a4cdd07b62bc650cc1db56ba1c0636696d59c2f
Author: Tom=C3=A1=C5=A1 Hnyk <tomashnyk@gmail.com>

ALSA: hda/hdmi: keep the ELD while the sink reports it is being updated

This commit defers ELD invalidation in hdmi_present_sense_via_verbs() by
repolling when a present sink temporarily clears ELD_Valid while a valid
ELD is already cached, and resets repoll tracking on ELD commit and
suspend.

> When the pin still has a valid ELD, wait for the update and repoll, like
> is already done for an ELD that can't be parsed in update_eld. Reset the
> repoll count once the ELD is valid, so that every update gets all the
> repolls.

[Severity: Low]
Is this description still accurate?  update_eld() resets
per_pin->repoll_count unconditionally whenever an ELD is committed
(valid or invalid), and snd_hda_hdmi_generic_suspend() also resets it on
suspend.

> diff --git a/sound/hda/codecs/hdmi/hdmi.c b/sound/hda/codecs/hdmi/hdmi.c
> index 355fd3e731836..6e0f965df0d2a 100644
> --- a/sound/hda/codecs/hdmi/hdmi.c
> +++ b/sound/hda/codecs/hdmi/hdmi.c
> @@ -1164,6 +1164,7 @@ static void update_eld(struct hda_codec *codec,
>  		eld->eld_valid =3D false;
>  		eld->eld_size =3D 0;
>  	}
> +	per_pin->repoll_count =3D 0;

[Severity: Medium]
Should update_eld() cancel a pending per_pin->work here?

When a modeset finishes (ELD_Valid=3D1) or the sink is unplugged via an
unsolicited event before the 300 ms delay expires, update_eld() commits
the new state and clears per_pin->repoll_count and per_pin->eld_updating
while leaving the delayed work armed.  When it fires, hdmi_repoll_eld()
wakes the codec, re-reads the ELD, and on dynamic PCM mapping with active
playback re-runs hdmi_pcm_setup_pin().

If a second modeset begins before that stale timer expires,
schedule_delayed_work() is a no-op on already-pending work and does not
extend the deadline, cutting the first repoll short.  Calling
cancel_delayed_work(&per_pin->work) in update_eld() avoids both issues
and is safe when called from hdmi_repoll_eld() itself.

[ ... ]

> @@ -1423,10 +1437,9 @@ static void hdmi_repoll_eld(struct work_struct *wo=
rk)
>  	if (jack)
>  		jack->jack_dirty =3D 1;
> =20
> +	guard(mutex)(&spec->pcm_lock);
>  	if (per_pin->repoll_count++ > 6)
>  		per_pin->repoll_count =3D 0;
> -
> -	guard(mutex)(&spec->pcm_lock);
>  	hdmi_present_sense(per_pin, per_pin->repoll_count);
>  }

[Severity: Medium]
Is per_pin->repoll_count consistently locked across its callers?

hdmi_repoll_eld() modifies and re-reads per_pin->repoll_count under
spec->pcm_lock only, whereas snd_hda_hdmi_generic_resume() reaches
update_eld() under per_pin->lock without holding spec->pcm_lock (and
snd_hda_hdmi_generic_suspend() resets it without either lock).

CPU0                                    CPU1
snd_hda_hdmi_generic_resume()           hdmi_repoll_eld()
  ...                                     mutex_lock(&spec->pcm_lock)
  update_eld()                            if (per_pin->repoll_count++ > 6)
    /* holds per_pin->lock only */
    per_pin->repoll_count =3D 0;  <-- data race
                                          hdmi_present_sense(...,
                                            per_pin->repoll_count)

If update_eld() zeroes per_pin->repoll_count between the increment and
the call to hdmi_present_sense(), hdmi_repoll_eld() passes repoll =3D 0 and
immediately aborts repolling, tearing down the ELD and PCM on a transient
invalid ELD (or the reset is lost).  Protecting all accesses to
per_pin->repoll_count with per_pin->lock and passing a local repoll copy
to hdmi_present_sense() would give every caller a common lock.

[ ... ]

> @@ -2077,6 +2090,8 @@ int snd_hda_hdmi_generic_suspend(struct hda_codec *=
codec)
>  	for (pin_idx =3D 0; pin_idx < spec->num_pins; pin_idx++) {
>  		struct hdmi_spec_per_pin *per_pin =3D get_pin(spec, pin_idx);
>  		cancel_delayed_work_sync(&per_pin->work);
> +		per_pin->repoll_count =3D 0;
> +		per_pin->eld_updating =3D false;
>  	}
>  	return 0;
>  }

[Severity: Medium]
Can clearing per_pin->repoll_count and per_pin->eld_updating here strand
a stale ELD or skip pin reprogramming?

If runtime suspend runs during the 300 ms repoll window (for instance
with power/autosuspend_delay_ms below 300 ms), cancelling per_pin->work
while leaving sink_eld.eld_valid set leaves userspace seeing
SND_JACK_AVOUT and the old ELD indefinitely, and repeated short
resume/suspend cycles reset repoll_count before it ever exceeds 6.

In addition, snd_hda_bus_reset_codecs() calls hda_call_codec_suspend()
right before hda_call_codec_resume(), so clearing eld_updating here
causes update_eld() to skip pin_cvt_fixup() and
snd_hda_hdmi_setup_audio_infoframe() if ELD_Valid recovered during the
reset.

A similar repoll stall happens if hdmi_present_sense_via_verbs() returns
early on pm.err < 0 && pm_runtime_suspended(dev), dropping the repoll
chain without invalidating the deferred ELD.

[Severity: Medium]
Can snd_hda_hdmi_generic_suspend() race with hdmi_present_sense_via_verbs()
on per_pin->repoll_count, per_pin->eld_updating, and per_pin->work?

snd_hda_hdmi_generic_suspend() writes per_pin->repoll_count and
per_pin->eld_updating without holding per_pin->lock.  During runtime
suspend, power_state.event stays PM_EVENT_ON so hda_codec_unsol_event()
still dispatches unsolicited events, and once hda_call_codec_suspend()
calls snd_hdac_enter_pm(), snd_hdac_power_up_pm() succeeds without
waiting for suspend.

CPU0                                    CPU1
hda_call_codec_suspend()                hda_codec_unsol_event()
  snd_hdac_enter_pm()                     ...
  snd_hda_hdmi_generic_suspend()          hdmi_present_sense_via_verbs()
    cancel_delayed_work_sync(...)           /* passes RPM_SUSPENDING */
    per_pin->repoll_count =3D 0;              CLASS(snd_hda_power_pm, ...)
    per_pin->eld_updating =3D false;          mutex_lock(&per_pin->lock)
                                            per_pin->eld_updating =3D true;
                                            schedule_delayed_work(...)
                                              <-- re-armed after cancel

This causes a data race on both fields, leaves per_pin->eld_updating set
across suspend, and can re-arm per_pin->work after
cancel_delayed_work_sync() so repoll work runs while the codec is in D3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229004501.1826=
208-1-tomashnyk@gmail.com?part=3D1
