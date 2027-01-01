Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798777983;
	b=CtQ0uhDovKOsmDSs9lBmQ5PoKHi7yauER7IT+D1yD1Ku6I9xT1m3LUFRTbZ7V8Wkk4VZ
	 8rEkUOnGUu5el5I2ULGGOe8n/ifrCGKnx7Cu5Gm+brouqcvgTNfU4VTjFbkfcROvn48d+
	 PXG681oRvMtxB1uA7bQdafjzw6HBM6haulzAfmHFOLzHgjye0J7Q+tK9ll4P0g84ZXDaT
	 v+DpnGgVwVF0K7JIWNq6z4ZhpIPwqLAircEuNIbrv+G1o/kQUQCCfvxQmLYOMDUPZLCqm
	 RJGo643k6bCWXgKx1o75/MnWRJ/yGuOwK5gF7/5V5MA03iBcoO8eq47L0e62/fBRyhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798777983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pkX52wePnaEkB0KpGYeKYdYzYzeD8YlixszUJrodXBM=;
	b=umj59x+r6lbLfpQDUS6wTO0HmZ9DS7D8zviSGvj9ozt4/ayABD0FuBp5qV1UBwYNimRi
	 SRQanyM4hPXStDJ5IfGd4zAtcDLR5Ji4Mo1CtbfivflAbgPah6IT3pIoMdrkUEQFJEQgO
	 xiyKNCJtU0++5eWx1rU/jbU3PE89oquPdRw2Aok6pj0KXwanZm+MdaH4lgHFzQMJ6Ef/s
	 q9poLgol6a0iRoJUR3oiCGtq+D1jMm2wyl/A4d58muKIpmt/qgIAjCGHyOhDmLIA8e88P
	 4YP3QVwp9qi8z3sh5PrZNxRa3dYUrjwQBnN3hP6Us0e4i2nIIa1G3R8EpPHAlbuGw6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/m2Ob0A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987B7606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 04:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/m2Ob0A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1991F000C4;
	Fri,  1 Jan 2027 04:33:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798777983;
	bh=pkX52wePnaEkB0KpGYeKYdYzYzeD8YlixszUJrodXBM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S/m2Ob0AdvuTQ0Y7uqGgR6xgGJIW+L22L3JADIm6lBJ6UDTNR2UvD3HGQG55E+pD3
	 aiVgAf9L4nE1x0YBjOYzO7SVqlycb7hbJOg7ONqASHDeTC5gRxAaeoyl1G2HiTJGYH
	 qVOunDGa0iQ+t8Ol8Qj6j2q3DW407TCoXQIr7Kzva6eJqxwNJ2OpfEIDGhK1Z5V82c
	 1on51dFvIqNid6V6V3MNQmHi0cSdOivsxt2Eq/jxN4USWCVVGe4D/hUDx1o9cs4zBp
	 a/6ofVTe6XWJDyhn1ABEA3kSl/5qYbHrfjQ5T4RzyXWdhnCDk+UQcvTdbC0YNDilO+
	 VxBnye9dYxTZA==
Message-ID: <sashiko-outbox-294499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ASoC: codecs: rt5682s: Don't reset the codec when
 the card goes away
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lewis Lakerink" <lewis@retsim.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20270101-upstream-rt5682s-card-rebind-v1-2-795f0f015a4a@retsim.com>
References: <20270101-upstream-rt5682s-card-rebind-v1-0-795f0f015a4a@retsim.com>
 <20270101-upstream-rt5682s-card-rebind-v1-2-795f0f015a4a@retsim.com>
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
Date: Fri, 01 Jan 2027 04:33:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt5682s: unsynchronized IRQ in rt5682s_remove()
  re-queues work
- [Medium] ASoC: rt5682s: stale regcache writeback in rt5682s_remove()
  after reset
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] ASoC: rt5682s: delayed work revival race in rt5682s_suspend()
  [1]
--

commit 209f986221d4a6a0303af3355e935728313b3f42
Author: Lewis Lakerink <lewis@retsim.com>

ASoC: codecs: rt5682s: Don't reset the codec when the card goes away

This commit removes the codec reset from rt5682s_remove() and instead
disables jack detection and cancels the jack detection delayed works.

> diff --git a/sound/soc/codecs/rt5682s.c b/sound/soc/codecs/rt5682s.c
> index bace0ad463014..ace7451030653 100644
> --- a/sound/soc/codecs/rt5682s.c
> +++ b/sound/soc/codecs/rt5682s.c
> @@ -2874,7 +2874,17 @@ static void rt5682s_remove(struct snd_soc_componen=
t *component)
>  {
>  	struct rt5682s_priv *rt5682s =3D snd_soc_component_get_drvdata(componen=
t);
> =20
> -	rt5682s_reset(rt5682s);
> +	/*
> +	 * Don't reset the codec here. It's set up in the i2c probe, and that
> +	 * doesn't run again for the next card.
> +	 */
> +	rt5682s_set_jack_detect(component, NULL, NULL);
> +	cancel_delayed_work_sync(&rt5682s->jd_check_work);
> +	if (rt5682s->jack_type)
> +		rt5682s->jack_type =3D rt5682s_headset_detect(component, 0);

[Severity: Medium]
Can these regmap_update_bits() calls undo the hardware reset performed in
rt5682s_i2c_remove()?

When the I2C device is unbound while the sound card is still bound,
__device_release_driver() runs rt5682s_i2c_remove() ->
rt5682s_i2c_shutdown() before devres_release_all() triggers
devm_component_release() -> rt5682s_remove().  rt5682s_i2c_shutdown()
calls rt5682s_reset() without resetting or invalidating the regcache,
leaving pre-reset active values cached.

rt5682s_set_jack_detect() and rt5682s_headset_detect() then call
regmap_update_bits() on non-volatile registers such as
RT5682S_RC_CLK_CTRL and RT5682S_PWR_ANLG_1, writing stale power, IRQ, and
SAR bits back to the reset codec over I2C.  On boards with shared or
always-on supplies, this leaves those blocks enabled after I2C removal.

> +
> +	/* jd_check_work or the IRQ may have queued this again */
> +	cancel_delayed_work_sync(&rt5682s->jack_detect_work);
>  }

[Severity: Medium]
Can an in-flight rt5682s_irq() thread still re-queue jack_detect_work
after this cancel_delayed_work_sync() returns?

rt5682s_irq() is a both-edge threaded IRQ that stays active across card
unbind, and disabling JD1 or push-button interrupts (which remain enabled
until rt5682s_headset_detect()) does not synchronize with a running IRQ
thread.  If rt5682s_irq() re-queues jack_detect_work after
rt5682s_remove() finishes, it can race with card teardown:

CPU0                                CPU1
snd_soc_component_remove()
  rt5682s_remove()
    cancel_delayed_work_sync(...)
                                    rt5682s_irq()
                                      mod_delayed_work(...,
                                          &rt5682s->jack_detect_work, ...)
                                    rt5682s_jack_detect_handler()
                                      card =3D component->card
  component->card =3D NULL
devres_release_all()
  kfree(card)
                                      snd_soc_card_is_instantiated(card)
                                        card->instantiated
                                          <-- use-after-free

On machine drivers that allocate struct snd_soc_card with
devm_kzalloc_obj() (such as acp_sof_probe()), this can read freed memory.
Even without hitting that window, once component->card is NULL,
rt5682s_jack_detect_handler() re-arms itself every 15 ms indefinitely
while no card is bound.

Calling synchronize_irq(rt5682s->irq) (when rt5682s->irq is non-zero)
after disabling JD1 and push-button interrupts and before the final
cancel_delayed_work_sync() would close this race.

[Severity: High]
This problem wasn't introduced by this patch, but rt5682s_suspend() just
below cancels these two works in the opposite order [1], allowing
jack_detect_work to be revived during suspend.

CPU0                                CPU1
rt5682s_suspend()
  cancel_delayed_work_sync(
      &rt5682s->jack_detect_work)
                                    rt5682s_jd_check_handler()
                                      schedule_delayed_work(
                                          &rt5682s->jack_detect_work, 0)
  cancel_delayed_work_sync(
      &rt5682s->jd_check_work)
  regcache_cache_only(..., true)
                                    rt5682s_jack_detect_handler()
                                      <-- I/O on cache-only regmap

Once rt5682s_suspend() puts the regmap into cache-only mode, the revived
jack_detect_work runs against the suspended regmap and its register
accesses fail.

[1] https://sashiko.dev/#/bug/linux-11bd40b7-02d6-4f14-9fd7-0319109df895

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-upstream-r=
t5682s-card-rebind-v1-0-795f0f015a4a@retsim.com?part=3D2
