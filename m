Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338083;
	b=xkq/oWg4tquYh+9WlSBgjGsN1oRttrxnCeb23BUvu3h0dNSBmWEEev50WHr6SxJ7FAeP
	 t8JScfIQIJfUHF29RY5etRRNoldFxXkpL8YSG/8bdE7OEJnLgrR6fmbhUKJTm94dbyya+
	 lOLEGSFaCLJm/zSQnRIHzmSILugKCtx6+xLdAkyTtLd27tObH792TwCYK+GpefbeEQw/L
	 dXhLK51RgfNqtVNI75RHhnjsMfioEu/UKd0WgOrVbTrY3sd7qhHrmR9vOd7rYPl2YrUC6
	 K+oDGuXW+N6LovGf+sqcBeOR1HibtwXKua+9CRznrcAsjI7w4Y8zcyrXTsSIu0PI59g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338083;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q1G8Jm2UChqeaMGEcHCrizPhqVhvPH6D4w5cwVobJs4=;
	b=A0yrEmPwoaHBJevN+8szY6tBaL4nFrZmLNgxnFDhcglOqyz1/Y5xuTck5/ZUjlJ/3+Ls
	 sUwxQdab8YPgHHXNsOspN5rEJUBJcHJ0ppdy75yp/+AOS11V17Mr27BHKYlUabYGHVk4Z
	 6X8S8UuS6Kjk2L8aP3HUyH2U5SUQcZMqqzplH9/vQV3Keu2BP47Q0zkQlKwdkH4s/h//w
	 l97W8sEteeP3xUR6Eebdot8qw/XPp8tpuBJJBPrlazJ79W0quiNdCaqa32CQssjNy9XEH
	 szV6N6Fep2QCyKjVWuGsZzITYS6Lx3JdEcqenedpZ27IODITdBr+wTtdYNhckGUUdxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGCTymJM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 436B2606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 02:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGCTymJM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DD091F000DA;
	Sun, 27 Dec 2026 02:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338083;
	bh=Q1G8Jm2UChqeaMGEcHCrizPhqVhvPH6D4w5cwVobJs4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dGCTymJMttfE32xl1WmLwq5yl33hPrlClugvCO7A2CpQ14I3Dj/XLs5O21XoMTiYF
	 psMrr4j91B57B5l6x9QIsk3LxP3yP7Cm/LNLEyiUjL6dju3rzFa3d95b4CBG5IIZph
	 h9farWh3MAYpvOJKodvAE2P8oYdlIP+EuLccUntX0yfCpq1iQPSzsYV5rlwO43+E5n
	 B9gOeTNX2Uwia4sUJgjSZFC3sPBypo23V/lDQlDRB0xBoa1CiJrpbnNB0593S0GHLW
	 gnclE6SgmIrEYOhmQcgBD4lyhDaK5L7uRKq5Rt5ZPcGvSfi4+X9XOOo8EocJglXw6j
	 7fCzCF4tkMJnw==
Message-ID: <sashiko-outbox-289332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] ASoC: soc-card: clear component jacks before
 card cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gris Ge" <cnfourt@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227020107.258375-2-cnfourt@gmail.com>
References: <20261227020107.258375-1-cnfourt@gmail.com>
 <20261227020107.258375-2-cnfourt@gmail.com>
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
Date: Sun, 27 Dec 2026 02:21:22 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] ASoC: soc-card: unconditional set_jack(NULL) breaks codec
  drivers on unbind
- [High] ASoC: set_jack(NULL) in unbind causes double-free/UAF in
  rt766-sdca
- [High] ASoC: set_jack(NULL) in unbind re-arms work and causes UAF in
  rt5663
- [Medium] ASoC: clearing card->instantiated before set_jack(NULL) skips
  DAPM sync
- [Medium] ASoC: set_jack(NULL) in unbind triggers invalid
  devm_free_irq() in sun8i
- [Medium] ASoC: set_jack(NULL) in unbind doubles disable_irq_nosync()
  in wcd-mbhc
- [Medium] ASoC: wm8994_set_jack(NULL, NULL) leaves jack state dangling
  on unbind
- [Medium] ASoC: soc-card: snd_soc_card_unbind() locks destroyed mutex
  in rt711
--

commit 850ca4e7c0276555aca082a87699861e1bd768b0
Author: Gris Ge <cnfourt@gmail.com>

ASoC: soc-card: clear component jacks before card cleanup

This commit adds a loop in snd_soc_card_unbind() to call
snd_soc_component_set_jack(component, NULL, NULL) on every card component
implementing set_jack before device links and card resources are cleaned up.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 5cb6d11ce60ca..b8dbfaadcb266 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -923,9 +923,21 @@ static void snd_soc_remove_device_links(struct snd_s=
oc_card *card)
> =20
>  void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
>  {
> +	struct snd_soc_component *component;
> +
>  	if (snd_soc_card_is_instantiated(card)) {
>  		card->instantiated =3D false;
> =20
> +		/*
> +		 * Disable component jack detection while the card-owned jacks,
> +		 * their input devices and the DAPM widgets are still alive.
> +		 * Codec jack work must not report through those resources once
> +		 * card cleanup starts disconnecting them.
> +		 */
> +		for_each_card_components(card, component)
> +			if (component->driver->set_jack)
> +				snd_soc_component_set_jack(component, NULL, NULL);
> +
>  		snd_soc_remove_device_links(card);
> =20
>  		snd_soc_card_cleanup_resources(card);

[Severity: Medium]
Does clearing card->instantiated before the set_jack() loop turn
snd_soc_dapm_sync() calls inside codec set_jack(NULL, NULL) handlers into
no-ops?

snd_soc_dapm_sync_unlocked() returns early as soon as
snd_soc_card_is_instantiated(dapm->card) is false.  Because the loop now
runs before snd_soc_dapm_shutdown(card), widgets are still powered when
set_jack(NULL, NULL) runs: in arizona_stop_mic(), snd_soc_dapm_disable_pin()
followed by snd_soc_dapm_sync() becomes a no-op, so info->micvdd is bypassed
and disabled while MICBIAS is still active.  In rt5645_jack_detect(), seeing
!snd_soc_card_is_instantiated() enters the fallback path that powers up
RT5645_PWR_ANLG1, RT5645_PWR_MIXER, and RT5645_PWR_VOL during teardown.

Clearing card->instantiated after detaching component jacks would let DAPM
sync complete while the card is still instantiated.

[Severity: High]
Can snd_soc_card_unbind() safely call set_jack(NULL, NULL) unconditionally
on every component without tracking whether a jack was attached or whether
the callback is idempotent for NULL?

Existing codec drivers do not share a uniform set_jack(NULL, NULL) contract,
causing regressions across multiple in-tree drivers (detailed individually
below for rt766-sdca, rt5663, sun8i-codec, wcd-mbhc-v2, and wm8994).  In
addition, ts3a227e_set_jack() rejects NULL with -EINVAL without clearing
ts3a227e->jack (logging spurious errors via snd_soc_ret()),
rt5668_set_jack_detect() enables JD1 registers and queues jack_detect_work
when hs_jack is NULL, and max98090_set_jack() queues jack_work even when
jack is NULL.

Tracking which components actually had a jack attached and auditing existing
set_jack() implementations for safe, idempotent NULL handling would avoid
breaking codecs that do not expect this call.

[Severity: High]
Does calling rt766_sdca_set_jack_detect(component, NULL, NULL) here cause a
double free of interrupt->name and a double hid_destroy_device()
use-after-free in rt766-sdca?

When rt766->first_hw_init is set, rt766_sdca_set_jack_detect(NULL) calls
rt766_sdca_irq_ctl(..., false) -> sdca_irq_cleanup_late(), which runs
interrupt->free_priv() (calling hid_destroy_device(rt766->hid)) and
kfree(interrupt->name) in sdca_irq_cleanup_flags() without clearing
interrupt->function, interrupt->free_priv, or interrupt->name.  Moments
later in snd_soc_card_cleanup_resources(), rt766_sdca_remove() calls
sdca_irq_cleanup_late() a second time for both uaj_func_data and
hid_func_data, double freeing interrupt->name and calling
hid_destroy_device() on freed memory.

On RT766 components without uaj_func_data, rt766_sdca_set_jack_detect() also
logs dev_err() and returns -EINVAL on every unbind.

[Severity: High]
Can calling rt5663_set_jack_detect(component, NULL, NULL) here trigger a
use-after-free of struct snd_soc_card 250 ms after unbind?

rt5663_set_jack_detect() sets rt5663->hs_jack =3D NULL and then
unconditionally calls rt5663_irq(0, rt5663), queueing
rt5663->jack_detect_work with a 250 ms delay.  When a card unregisters while
the I2C codec stays bound, rt5663_remove() only writes RT5663_RESET without
cancelling jack_detect_work or clearing rt5663->component, and
snd_soc_dapm_free() leaves dapm->card pointing to the freed card.  When
rt5663_jack_detect_work() runs 250 ms later on CODEC_VER_1,
rt5663_v2_jack_detect() -> snd_soc_dapm_force_enable_pin() locks
dapm->card->dapm_mutex on the freed snd_soc_card.

Similarly, rt5665_set_jack_detect() powers on JD1 hardware and enables JD1
interrupts even when hs_jack is NULL; if an IRQ queues jack_detect_work
after unbind, rt5665_jack_detect_handler() reschedules itself every 15 ms
indefinitely once card->instantiated is false.

[Severity: Medium]
Does calling sun8i_codec_component_set_jack(component, NULL, NULL) here
trigger WARN_ON in devm_free_irq() on Allwinner A64 boards?

sun8i_codec_disable_jack_detect() unconditionally calls
devm_free_irq(component->dev, scodec->jack_irq, scodec) without checking
scodec->jack.  On sun50i-a64 boards bound via simple-audio-card, no jack is
attached to sun8i-codec (so scodec->jack_irq is 0), causing devm_free_irq()
to hit WARN_ON(devres_release(...)) on every card unbind.  Even when jack
detection was enabled, platform device unbind releases jack_irq via devres
LIFO before devm_snd_soc_component_release() runs snd_soc_card_unbind(),
hitting the same WARN_ON and writing SUN8I_HMIC_CTRL1 while clocks are
gated.

[Severity: Medium]
Does this cause wcd_mbhc_stop() to call disable_irq_nosync() twice on
hph_left_ocp and hph_right_ocp during unbind on Qualcomm platforms?

pm4125, wcd937x, wcd938x, and wcd939x call wcd_mbhc_stop() unconditionally
on NULL jack without tracking whether MBHC is started, and wcd_mbhc_stop()
unconditionally calls disable_irq_nosync() on both OCP IRQs without clearing
mbhc->jack.  Because Qualcomm machine drivers (such as
qcom_snd_headset_jack_cleanup() in dai_link->exit()) also call
set_jack(NULL, NULL) during snd_soc_card_cleanup_resources(),
wcd_mbhc_stop() now runs twice per unbind and leaves the OCP IRQs with an
unbalanced disable depth across rebind.

[Severity: Medium]
Does calling wm8994_set_jack(component, NULL, NULL) leave jack state
dangling on WM8958/WM1811 and misconfigure WM8994 on unbind?

On WM8958 and WM1811 (such as midas_wm1811), wm8958_mic_detect() never
clears wm8994->micdet[0].jack or cancels mic_work/mic_complete_work in its
jack =3D=3D NULL branch, leaving the card-owned jack pointer dangling across
snd_card_disconnect_sync() until wm8994_component_remove().  On WM8994,
passing data =3D=3D NULL defaults to micbias 1, which leaves micdet[1].jack=
 and
WM8994_MICD_ENA enabled if MICBIAS2 was used, while setting
micdet[0].detecting =3D true and enabling MIC1 debounce bits in
WM8994_IRQ_DEBOUNCE during teardown.

[Severity: Medium]
Can this loop lock an already-destroyed rt711->calibrate_mutex when a
SoundWire codec driver is unbound?

During __device_release_driver(), pm_runtime_get_sync() leaves the slave
RPM_ACTIVE across the autosuspend-backed pm_runtime_put_sync(), then
rt711_sdw_remove() calls pm_runtime_disable() and
mutex_destroy(&rt711->calibrate_mutex) before device_unbind_cleanup() runs
devm_component_release() -> snd_soc_card_unbind().  Because runtime PM was
disabled while RPM_ACTIVE, rpm_resume() returns 1 (which
pm_runtime_resume_and_get() converts to 0), so rt711_set_jack_detect(NULL)
proceeds into rt711_jack_init() and locks the destroyed calibrate_mutex,
triggering DEBUG_LOCKS_WARN_ON under CONFIG_DEBUG_MUTEXES.

Later patches in this series ("ASoC: rt711-sdca: clear jack on card
teardown", "ASoC: rt712-sdca: clear jack on card teardown",
"ASoC: rt721-sdca: clear jack on card teardown", and "ASoC: rt722-sdca:
clear jack on card teardown") convert those four SDCA drivers to
devm_mutex_init() (leaving a bisection regression on this commit), while
rt711-sdw still calls mutex_destroy(&rt711->calibrate_mutex) in
rt711_sdw_remove().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227020107.2583=
75-1-cnfourt@gmail.com?part=3D1
