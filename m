Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447238;
	b=UnLuYbNrOlEMt3lFreewfb84FqoFOJUyHtwCVZMOjY4Wiz4th+cSTc6/a3t0rgbeROdy
	 VJkKh3t4lsxea6lLO77vuT4CvZ0KcHFy7xmM02UNleDrpNr6rpIY/aH6x5CQYK6Hd/iPb
	 qBbON+BrPOArSPY4C3rsHrCV12+gyEVabaBPQ3nw47a5jVvvO5QlpR6MgvQH4wkZ4N65B
	 ycf2JR3Vu4TtCFC20VJJy8lKXsc9v7sOXiserP4uEddPm5lqcaRycB+ZfDP0n6Ia/AyF7
	 VHkzU+gLxdKJrJV6OFHjZeIR7DJ9rc3jRFupTKHL40U+dDWyf+Xfz6iJ/R4sx/K4I/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447238;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=88ylvhDXgW/O5bt4zpalUXQ19LbgAHelCuR1kZ8tjjU=;
	b=3pKm+jv3W8tlGbrirM71+mcAZYFCYTqOcluYeJS1HlVMCNQE+mQRKhcttwBbxSmA1joG
	 GImW2av/3vnLvAkYt+bXyeJJBnygBFKvYjLKAIjkc6OA4pcRswl1qOlQ75KjUdT+0KMOt
	 UI13lAi3wu2MZO/MUVr6PD17rbwja/D7YirSLzhyQLOng0VFtYxEEBx7CswbFYQtcxQY8
	 ewkwupRUukRjCupvYoRkOu6xFvH8EvtQ74fIuDzNvIrmIwNm6RDzk7p+WqWknblQkBNKS
	 MwAJhf28ikioc+OWVe8XifFhEv46PHBQaHuq134htfEXB7H5kypnDNZ0x36O5M5TvJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SRg/5wXe";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5B8606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 18:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRg/5wXe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A72E1F01569;
	Wed, 16 Dec 2026 18:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447238;
	bh=88ylvhDXgW/O5bt4zpalUXQ19LbgAHelCuR1kZ8tjjU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SRg/5wXerisVMCRGj8wwA2k2vJAHQjkBVU/Rs5xbLc/PAwBpCnMPxJRk4TyimCggW
	 dbmW9CXOerz3lWqyDlWTNz3nuxwa3kaPXdLi9pViuuLPJ5lmx9+VchWMRFPEa3dZ+y
	 LXOP8CtsNLZPbvfk6CHf7WhvHAKvjxlZ1x+G0Euf7mJtfAZkYBNLgGrn11WI7v0iBx
	 kNKZffExxuL7QPh+zk/iiDLOpQAN6J7kECtUARKd256v9jChfReKXkFmJxOluAIgnv
	 1CsRfrdNEjasTuTq6smMVn8FrDk9zPRLpVi9RDsysjbRZF1Ohm8whFeCxoXnvpbps9
	 PExJ9SPUjSQPA==
Message-ID: <sashiko-outbox-273665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/hdmi: keep the ELD while the sink reports it
 is being updated
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tw6HFoSBIbnlr?= <tomashnyk@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261216184105.88250-1-tomashnyk@gmail.com>
References: <20261216184105.88250-1-tomashnyk@gmail.com>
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
Date: Wed, 16 Dec 2026 18:53:57 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: hda/hdmi: early return skips update_eld() recovery
  after modesets
- [Medium] ALSA: hda/hdmi: data race and TOCTOU on repoll_count in
  hdmi_repoll_eld()
- [Low] ALSA: hda/hdmi: incomplete repoll_count reset leaves stale retry
  counts
--

commit 906ffd6769c043a30006b9a5cfe1eabaa307b69b
Author: Tom=C3=A1=C5=A1 Hnyk <tomashnyk@gmail.com>

ALSA: hda/hdmi: keep the ELD while the sink reports it is being updated

This commit defers invalidating an existing ELD in
hdmi_present_sense_via_verbs() when the monitor is still present by
scheduling a repoll, and resets per_pin->repoll_count in update_eld() once
a valid ELD is obtained.

> diff --git a/sound/hda/codecs/hdmi/hdmi.c b/sound/hda/codecs/hdmi/hdmi.c
> index 355fd3e731836..e8eb84178b288 100644
> --- a/sound/hda/codecs/hdmi/hdmi.c
> +++ b/sound/hda/codecs/hdmi/hdmi.c
> @@ -1164,6 +1164,8 @@ static void update_eld(struct hda_codec *codec,
>  		eld->eld_valid =3D false;
>  		eld->eld_size =3D 0;
>  	}
> +	if (eld->eld_valid)
> +		per_pin->repoll_count =3D 0;

[Severity: Medium]
Can writing per_pin->repoll_count here race with hdmi_repoll_eld()?

hdmi_repoll_eld() increments per_pin->repoll_count before taking
spec->pcm_lock and then re-reads it to pass to hdmi_present_sense().  When
an unsolicited event commits a valid ELD around the 300 ms repoll window,
the two paths can interleave:

CPU0                            CPU1
hdmi_intrinsic_event()          hdmi_repoll_eld()
  lock(&spec->pcm_lock)           per_pin->repoll_count++  /* 0 -> 1 */
  ...                             lock(&spec->pcm_lock)    /* waits */
  update_eld()
    per_pin->repoll_count =3D 0
  unlock(&spec->pcm_lock)
                                  /* acquires spec->pcm_lock */
                                  hdmi_present_sense(per_pin,
                                    per_pin->repoll_count) <-- reads 0

CPU1 then passes repoll =3D 0 into hdmi_present_sense(), disabling repolling
if the ELD is transiently invalid.  The unlocked read-modify-write can also
overwrite the reset with a stale incremented value.

Since snd_hda_hdmi_generic_resume() calls hdmi_present_sense() without
spec->pcm_lock, protecting per_pin->repoll_count under per_pin->lock and
passing the updated count in a local variable would avoid both races.

[Severity: Low]
Should per_pin->repoll_count be reset unconditionally here rather than only
when eld->eld_valid is true?

Any path reaching this point in update_eld() is committing a final state
without scheduling another repoll.  If an unplug or invalid-ELD commit runs
late in a repoll sequence and a queued per_pin->work fires afterwards,
per_pin->repoll_count can remain at 7, so the next repoll cycle wraps to 0
on its first attempt and gives up after a single wait.

snd_hda_hdmi_generic_suspend() also cancels per_pin->work without resetting
per_pin->repoll_count, carrying a stale count across suspend and resume.
In addition, committing an ELD from an unsolicited event leaves any
already-queued per_pin->work armed for an unnecessary follow-up poll.

[ ... ]

> @@ -1278,6 +1280,16 @@ static void hdmi_present_sense_via_verbs(struct hd=
mi_spec_per_pin *per_pin,
>  		"HDMI status: Codec=3D%d NID=3D0x%x Presence_Detect=3D%d ELD_Valid=3D%=
d\n",
>  		codec->addr, pin_nid, eld->monitor_present, eld->eld_valid);
> =20
> +	/*
> +	 * Present without a valid ELD means it is being updated, e.g. during
> +	 * a modeset: keep the old ELD until it is valid again or we give up.
> +	 */
> +	if (eld->monitor_present && !eld->eld_valid &&
> +	    per_pin->sink_eld.eld_valid && repoll) {
> +		schedule_delayed_work(&per_pin->work, msecs_to_jiffies(300));
> +		return;
> +	}

[Severity: Medium]
Does returning early here skip active-stream recovery in update_eld() after
a real modeset or display reset?

Because per_pin->sink_eld.eld_valid stays true while ELD_Valid is 0, when
ELD_Valid returns to 1 within the repoll window, update_eld() sees
old_eld_valid as true and skips re-initializing the pin:

sound/hda/codecs/hdmi/hdmi.c:update_eld() {
    ...
	if (eld->eld_valid && !old_eld_valid && per_pin->setup) {
		pin_cvt_fixup(codec, per_pin, 0);
		snd_hda_hdmi_setup_audio_infoframe(codec, per_pin, per_pin->non_pcm);
	}
    ...
}

On codecs with static_pcm_mapping (such as atihdmi without acomp),
update_eld() also skips hdmi_pcm_setup_pin(), so the pin output amp,
channel allocation, and audio infoframe are never restored after a modeset.

On dynamic-mapping codecs (such as nvhdmi and non-acomp Intel codecs),
hdmi_pcm_setup_pin() does not call pin_cvt_fixup(), so converter-sharing
fixups like nvhdmi_not_share_assigned_cvt() are skipped.  It also runs
before pin_eld->info is updated, leaving the audio infoframe programmed
with stale ELD fields if the ELD changed across the modeset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216184105.8825=
0-1-tomashnyk@gmail.com?part=3D1
