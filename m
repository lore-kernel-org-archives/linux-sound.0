Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079886;
	b=OcJWkS4OmVqIVncZE82xnw07eyV1B1Yro+2d4pC0mp9NwpMAULdqvkAfuzFr7XWtRJxx
	 Auie2b3DOlK9/coArLlBP4ST6s7YGNTahIncpzg6VEhYXXaPg6Q3mMhSpDWetJsm41/np
	 OKr7WQYjHn6t9NFzaV9KKUZQenqItFfBIl79ucTV2mpeSo+piSdbAYafL+QCncfhU/6gX
	 Dyq2XfPiorY3K+reSWsz2CQZcZoKX9wPnn3T1WYMK0oIiZYcYd1tFMPg5a8egx35Lw267
	 xHwWQG9rs9gT6nQeCv2whs2Rzjub0rfb2yESVNInkGPfOM80e4Vduvlb9HPnWNyJD4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yWraAg5Z/SYbHiE80wxS3jBf8pcmN4Fsi6vEtjbB1ds=;
	b=XN2f0y9B8LUB31RnPGIh5ps0++OOhodjrMc/AFZu1TLaV/gA7es4Gz5gxGfKepVaNxxj
	 tTLasfmvvnk35bPKp7b3MhPJ0waicF2u4oFfc2R1gntV2iEsJ/bmZkw7B4zqZuk26+wYQ
	 xSPAP6CmDmXjlhua45gZJaQjT9LX8m2pVEfi8hI8Ac1nbIJVYgSJBTmb6lSFeme0ReVFS
	 exQ3joFI0os1GuQpH5mfkDXhPFyqQZExoUc7H4/SccTjkQw+SrjnrCn93MqJU6oGoxdPD
	 yzoit0M25S+oOtTK96MFzjLIbcOnZmZ5Ls6FSumb8wVO4Hbde73yvcesBwlBw7P4D2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHXf6o8z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002A5606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHXf6o8z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 665B91F000DA;
	Thu, 24 Dec 2026 02:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079885;
	bh=yWraAg5Z/SYbHiE80wxS3jBf8pcmN4Fsi6vEtjbB1ds=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BHXf6o8zv1RgdnO9Ntgsh+CdqZMyHVJSWkDXkL7VmL38jgV1cfYMuhssti4oFP9k4
	 TtJdvVa5ONi+FvFZ07UPvQveoiIdAIs8GShcbzYSF8kFA2jqXqumgL5bDZ2jrutYDD
	 ixakoTjccg9Qn5cWzfv2vmk9JQhVZJZb6OsQHsdZj5VBvxAFK9TIK2aoFSDJEGgVvE
	 DKxQF3wO4Z5dNOSXw31yEZj0jRhqZ3yIElWtgmvUIDrGx890ljQQWf7fhpTqkRPRPP
	 WhZJziYswJrGGQLLpc9zb164CWJYRNOOZgH6FYrFqpfV2cQvkYZsb00iD311eq8+1j
	 55m1AEhG8CAUw==
Message-ID: <sashiko-outbox-286774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/6] ASoC: ts3a227e: Check microphone bias before
 arming headset keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261224022004.1746487-4-mauriziocasciano7@gmail.com>
References: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
 <20261224022004.1746487-4-mauriziocasciano7@gmail.com>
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
Date: Thu, 24 Dec 2026 02:38:04 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: ts3a227e: stale key_work left active in
  TS3A227E_WAIT_BIAS
- [Medium] ASoC: ts3a227e: stale retries across TS3A227E_WAIT_BIAS in
  ts3a227e_arm()
- [Low] ASoC: ts3a227e: ts3a227e.h missing linux/types.h and forward
  declarations
--

commit f3291ee94b0c3e273ba12b2e723b1dd148bd0b1c
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Check microphone bias before arming headset keys

This commit adds a bias readiness check, a settling delay, and
suspend/resume pause helpers to the ts3a227e driver so headset button
detection is only armed once an external microphone bias supplier is ready.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index 26629f63ebe7d..c155c9764afb1 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -297,8 +304,30 @@ static int ts3a227e_enable_keys(struct ts3a227e *ts)
>  	return 0;
>  }
> =20
> +static int ts3a227e_arm(struct ts3a227e *ts, bool settled)
> +{
> +	int ret;
> +
> +	if (ts->bias) {
> +		ret =3D ts->bias->check(ts->bias->component, !settled);
> +		if (ret > 0) {
> +			ts->phase =3D TS3A227E_WAIT_BIAS;
> +			return 0;
> +		}

[Severity: Medium]
Can a stale key_work timer still fire while waiting in TS3A227E_WAIT_BIAS?

If an interrupt arrives while key_work is queued (or blocked on ts->lock)
from TS3A227E_WAIT_CARD, TS3A227E_SETTLING, or TS3A227E_RETRY and
ts->bias->check() returns positive, ts3a227e_arm() enters
TS3A227E_WAIT_BIAS without cancelling key_work or clearing ts->retry_queued.

Because ts3a227e_key_work() only ignores TS3A227E_IDLE and TS3A227E_ARMED,
the stale worker still polls the switch without a supplier notification.
If that poll hits an error, ts3a227e_recover() sets TS3A227E_RETRY, so
ts3a227e_bias_work() drops bias->ready and buttons stay disarmed.

Cancelling key_work and clearing ts->retry_queued on entry to
TS3A227E_WAIT_BIAS, and transitioning out of TS3A227E_WAIT_BIAS in
ts3a227e_bias_work() so ts3a227e_key_work() can ignore TS3A227E_WAIT_BIAS,
would prevent stale workers from running.

[ ... ]

> @@ -521,6 +551,35 @@ static int ts3a227e_register(struct snd_device *dev)
>  	return 0;
>  }
> =20
> +static void ts3a227e_bias_work(struct work_struct *work)
> +{
> +	struct ts3a227e *ts =3D container_of(work, struct ts3a227e, bias_work);
> +
> +	guard(mutex)(&ts->lock);
> +	if (ts->phase =3D=3D TS3A227E_WAIT_BIAS && ts->online && ts->jack &&
> +	    !ts->paused && !ts->suspended)
> +		ts3a227e_queue(ts, 0);
> +}

[Severity: Medium]
Should ts->retries be reset when entering or waking from TS3A227E_WAIT_BIAS?

If the third retry in ts3a227e_key_work() (with ts->retries =3D=3D 3) succe=
eds
on register reads and ts3a227e_arm() enters TS3A227E_WAIT_BIAS, ts->retries
remains at 3 across the wait.

When the supplier later signals bias->ready and ts3a227e_bias_work() queues
key_work, a single transient I2C or ts->bias->check() error sends
ts3a227e_recover() into TS3A227E_RETRY with no retries left.  Button
detection then stays disarmed until unplug or resume.

[ ... ]

> diff --git a/sound/soc/codecs/ts3a227e.h b/sound/soc/codecs/ts3a227e.h
> index 3565e5931ca63..3204577a0ab44 100644
> --- a/sound/soc/codecs/ts3a227e.h
> +++ b/sound/soc/codecs/ts3a227e.h
> @@ -11,4 +11,27 @@
>  int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
>  				struct snd_soc_jack *jack);
> =20

[ ... ]

> +struct ts3a227e_bias {
> +	struct snd_soc_component *component;
> +	int (*check)(struct snd_soc_component *component, bool repair);
> +	struct blocking_notifier_head *ready;
> +	unsigned int settle_ms;
> +};
> +
> +int ts3a227e_set_bias_jack(struct snd_soc_component *component,
> +			   struct snd_soc_jack *jack, const struct ts3a227e_bias *bias);
> +
> +int ts3a227e_pause_jack(struct snd_soc_component *component, bool pause);

[Severity: Low]
Does ts3a227e.h need linux/types.h and forward declarations for
struct blocking_notifier_head, struct snd_soc_component, and
struct snd_soc_jack?

Including this header standalone or before sound/soc.h fails to compile on
bool and triggers -Wvisibility warnings for the struct declarations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224022004.1746=
487-1-mauriziocasciano7@gmail.com?part=3D3
