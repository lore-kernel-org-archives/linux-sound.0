Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827921;
	b=eenKfkKer3WXMizy2V+5wH0roURiqae/GrzESvyYEJ60bDoDt/r9Xvqk5niG5PqDslOR
	 PcRT1GrD8NqxIc+2E05BtkXQxuWdYI/nNiu8CZ+Y9UhCxI2gOW76HjLKSi/PmRXb0aOkB
	 lB4kqmBJbhtHyE+4WQNUexjE1C0sLoxvpwViKoX+L4aJoG5lfuIkGizwOUd6etmj07P9b
	 8vQbt+b5SPaYyqYq7cqhl2ZLxlaD+eYYhXNfIljQhF9HRgdalPKKUun87g0YMLo5DfcNx
	 PbiP72aaHKI6l7XQ+n99S+C64fbUkQJuBBeUert9uQRja6yTnCctfJc5rLK4VX33Clw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+gtOrAToiVK3TDhEz/4lb0JKRBSc3zuZm7l53ba7NxY=;
	b=raqK7b8QvKt6bR2DT4C3oDPZyIfJYt30wtePDtaVaFOrpaeuDZ92tMkVbqp6sJy4YSuA
	 LeWOBbyyKlcNvQpqFxjIRGImevn6u3MKpdldyB0QZc27gd/hPxnzFfW0KMwqVNWCoHuDi
	 xkiFKdwfytwDfIr/rMYnffQzGwK9UO3icrDXK9IpHx+Ig8xlickHziLj1PalIMg+rMaEu
	 SsfT9HygMugnS93tR6cPIYN14KRLyy3ngnR1VcwROlDVG5z3dtINRilFSgU4mw4zrmU3K
	 ZRN1nXUD60fNy2ndkQCWC1A8AWhj3zgyqvkjO6ba1qBSUFhU/2mtqcook+vP/awbJ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElPqLxC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A14A606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 14:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElPqLxC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6E11F0092B;
	Wed,  9 Dec 2026 14:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827920;
	bh=+gtOrAToiVK3TDhEz/4lb0JKRBSc3zuZm7l53ba7NxY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ElPqLxC6k8C9MxBmu6oFet7ejIjMKIkNP4DTJq7Y9Thc3w7UK82TFnjYGC5obut7K
	 0NrfMqGz4imsqO+aQ6KgdNJgx8vEVcFMXhUy7bGre8A56ZTbhlQaxrvgGg9VdVWO8U
	 y4UqmeUGfPRWCgvioGMxYfrxUaUX3dkd9IOfNC0v0FlBU5jMGJHbrSFgHbHEo+q/hf
	 oC9k4G6n191scQjrwR0rrXuS2nStKOw6rVX8pe7froP/BhpRthjG0Lv+6L46xk8JK0
	 QI2T2/cJtKmt1QxXnRuo+wMe3gEBKcfIa6etqqeKgc9YjRNXhzlDao23qzVIHu+7Wj
	 GG6ffvpw9H7UA==
Message-ID: <sashiko-outbox-258972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] ALSA: hda: Fix unbind PM/jack teardown ordering
 and skip blocked jacks on poll
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shih-Yuan Lee" <fourdollars@debian.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209143431.19529-2-fourdollars@debian.org>
References: <20261209143431.19529-1-fourdollars@debian.org>
 <20261209143431.19529-2-fourdollars@debian.org>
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
Date: Wed, 09 Dec 2026 14:52:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ALSA: hda: skipping block_report breaks resume and jackpoll_ms
  detection
- [Low] ALSA: hda: inaccurate and missing Fixes trailers in commit
  message
--

commit 06801dcc5264c6321e41c468f90ccc29e7066461
Author: Shih-Yuan Lee <fourdollars@debian.org>

> ALSA: hda: Fix unbind PM/jack teardown ordering and skip blocked jacks on=
 poll
>
> Fix three core HD-audio codec teardown and jack-polling races:
>
> 1. In hda_codec_driver_remove(), driver->ops->remove() currently runs
>    before snd_hda_codec_cleanup_for_unbind() calls pm_runtime_disable().
>    Because __device_release_driver() drops its runtime PM reference before
>    invoking device_remove(), pm_wq can run hda_codec_runtime_suspend() ->
>    driver->ops->suspend() concurrently with or after ->remove() frees
>    codec->spec, causing a use-after-free.  Pin runtime PM active with
>    pm_runtime_get_sync() across ->remove() and
>    snd_hda_codec_cleanup_for_unbind() (canceling jackpoll_work again in
>    case resuming re-armed it), then drop the reference with
>    pm_runtime_put_noidle() once runtime PM is disabled.
>
> 2. In hda_codec_driver_remove(), snd_hda_jack_tbl_disconnect() runs before
>    driver->ops->remove(), unregistering jack->input_dev while codec-priva=
te
>    delayed jack detection work (canceled in ->remove()) may still call
>    snd_jack_report().  Move snd_hda_jack_tbl_disconnect() after
>    driver->ops->remove().
>
> 3. In snd_hda_jack_set_dirty_all() and snd_hda_jack_poll_all(), skip jack
>    entries with block_report set so software-managed or transitional jacks
>    are not overwritten with hardware pin sense during jackpoll_ms ticks or
>    resume.
>
> Fixes: 37c4fd0db7c9 ("ALSA: hda: Do disconnect jacks at codec unbind")
> Fixes: 26a6cb6cca22 ("ALSA: hda - Implement a poll loop for jacks as a mo=
dule parameter")
> Signed-off-by: Shih-Yuan Lee <fourdollars@debian.org>

[Severity: Low]
The Fixes: trailers look incomplete and partly inaccurate:

- 26a6cb6cca22 ("ALSA: hda - Implement a poll loop for jacks as a module
  parameter") predates block_report, which was added in 0f568959de1c
  ("ALSA: hda - Add a block_report flag to jacks").

- The runtime PM unbind fix in hda_codec_driver_remove() has no Fixes:
  tag; pm_runtime_disable() was placed in
  snd_hda_codec_cleanup_for_unbind() after ->remove() by c4c2533f802d
  ("ALSA: hda - Fix possible runtime PM refcount unbalance").

[ ... ]

> diff --git a/sound/hda/common/jack.c b/sound/hda/common/jack.c
> index 9fda0bdd97e93..7de7dacb0d1a4 100644
> --- a/sound/hda/common/jack.c
> +++ b/sound/hda/common/jack.c
> @@ -253,7 +253,7 @@ void snd_hda_jack_set_dirty_all(struct hda_codec *cod=
ec)
>  	struct hda_jack_tbl *jack;
> =20
>  	for (jack =3D codec->jacktbl; jack; jack =3D jack->next)
> -		if (jack->nid)
> +		if (jack->nid && !jack->block_report)
>  			jack->jack_dirty =3D 1;
>  }
>  EXPORT_SYMBOL_GPL(snd_hda_jack_set_dirty_all);
> @@ -774,7 +774,8 @@ void snd_hda_jack_poll_all(struct hda_codec *codec)
> =20
>  	for (jack =3D codec->jacktbl; jack; jack =3D jack->next) {
>  		unsigned int old_sense;
> -		if (!jack->nid || !jack->jack_dirty || jack->phantom_jack)
> +		if (!jack->nid || !jack->jack_dirty || jack->phantom_jack ||
> +		    jack->block_report)
>  			continue;
>  		old_sense =3D get_jack_plug_state(jack->pin_sense);
>  		jack_detect_update(codec, jack);

[Severity: High]
Does skipping block_report entries here cause a regression in resume and
jackpoll_ms detection on ca0132 and cm9825?

Both ca0132 and cm9825 set block_report in hp_callback() and clear it
from delayed work, which ca0132_codec_suspend() and cm9825_suspend()
cancel without clearing block_report.  On resume, skipping those entries
in snd_hda_jack_set_dirty_all() leaves jack_dirty clear.

As a result, ca0132_select_out() and cm9825_cm_std_resume() read stale
pre-suspend pin_sense and program the wrong headphone or speaker routing.
In polling mode (codec->jackpoll_interval > 0), unsolicited events are
disabled, so skipping block_report permanently wedges that jack as well.

On desktop ca0132 alt-function cards, ca0132_unsol_hp_delayed() also
never clears block_report on spec->unsol_tag_front_hp, so front-headphone
detection breaks across resume and polling after the first event.

Should software-managed jacks use a dedicated flag instead of overloading
block_report?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143431.1952=
9-1-fourdollars@debian.org?part=3D1
