Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338072;
	b=NAzOPv3mEULBAkPM2rcXui+iQM5sDuQH7Gg+uug5ch4X9uUycAbVALI+JYr017alBtfZ
	 dXYMnuT7ZCcD/2a/8KQ2X8TxBuaOM1mkDiQNdBpHoZOODskKh3tOFbUpdX9XuGa/5Sjnl
	 GJH1MOdrB8mcajsU7rcjjOjSQUJ9jdsj1hynEPKOY8afBrPo8lMtxB45uTykVyxj12Crv
	 GRpEJcdSQziz1aVNabxjBtY+2qAH2gQXl1jxasjZRt+xJuPhlgp3Kj5Ws6Dwt2dDmkiV1
	 a8n+B+pbReGP8j9LlmdAcFFi0xnp+nmgYYo68YEukAm5XkgXDxx+lBb581Pnb34qLAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338072;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3sjlvYdVV2gS99EFd3EDQo/PNZ0+ZBRd7m7dI+Dgowc=;
	b=XDrS2gWRu2i30GRNOldslIpg044KYdPNnqc0GZ8hlLbMzBgUyjAbe9ufes4g1WtYNoR7
	 2Ciy2obMRLqouJ3BaTQ4Ab3SS9YN21HIXIWbU8Aj1QFnqouh2U8pJd6pmzixJjNNatSP6
	 ajvcFwfsg4Wbfi5BkYTCtXDA+E/18RY3W29jZYK/mR7inRjC9icgHLhwYGbqqafW7BkAh
	 F0liHZgfi0LZWz+ib78mWYfEW5mIAjdPjIeF7lVgiZw7Zv9D+fCpBwTc2u0sGNKlaC+ZS
	 xLmLMCP8rpIpgGYtGQnl939xYbKFitjStMbSpEhBSNV3HmvOtZzVXm94olwR5dc8rBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOmdXuN1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4F3606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 02:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOmdXuN1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7DA31F000D9;
	Sun, 27 Dec 2026 02:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338072;
	bh=3sjlvYdVV2gS99EFd3EDQo/PNZ0+ZBRd7m7dI+Dgowc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LOmdXuN10yx3FQe5p2gCMTMxYXUMc/9XDSJedsJhLb/9vDHeysliJ4eW5nacYCXgb
	 54dDjb9mYYghjr9QLscaFzPLlJYHqNpxZaBO2D3FKKGPj6cN4OF9UcSplM28H8npUw
	 LmqigrZcbQ0Jqn5OjAKvJgQN7mqHT1648cA1g1uobcPfA1ll6C751/gA3DOPI4orU3
	 J3t0DALCfOJ8+YLedP/1bT529eo7hymFO4OjXcGTH9q0p9/hwnCYMNtd8LGl0B97VY
	 0lCNg8mZNe0L1mCb+82k3Bcbhs1S3i921eV/67ComrXJNR8EoLKAqTaDy+tIGRAkz9
	 5erFeBqz0+aYQ==
Message-ID: <sashiko-outbox-289330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] ASoC: rt722-sdca: clear jack on card teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gris Ge" <cnfourt@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227020107.258375-6-cnfourt@gmail.com>
References: <20261227020107.258375-1-cnfourt@gmail.com>
 <20261227020107.258375-6-cnfourt@gmail.com>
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
Date: Sun, 27 Dec 2026 02:21:11 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ASoC: rt722-sdca: rt722_sdca_jack_init() leaves GE trigger
  bit set on disable
- [Medium] ASoC: rt722-sdca: TOCTOU race in rt722_sdca_update_status()
  on jack INTMASK
- [Medium] ASoC: rt722-sdca: pm_runtime_disable() precedes devm jack
  teardown in remove
- [Medium] ASoC: rt722-sdca: data race in rt722_sdca_jack_init() vs IRQ
  callback
- [Low] ASoC: rt722-sdca: data race on jack_type in
  rt722_sdca_interrupt_callback()
- [Low] ASoC: rt722-sdca: rt722_sdca_set_jack_detect() skips state clear
  on PM error
--

commit e1f97702d2e4dbe223d83c8db72e3e057fed7ceb
Author: Gris Ge <cnfourt@gmail.com>

ASoC: rt722-sdca: clear jack on card teardown

This commit clears the card-owned jack pointer, cancels delayed jack
work, disables jack and button interrupts, and releases HIDTX ownership
when set_jack(NULL) or component removal runs.  It also converts the
codec mutexes to devm_mutex_init() so they stay valid through devm
component teardown.

> diff --git a/sound/soc/codecs/rt722-sdca-sdw.c b/sound/soc/codecs/rt722-s=
dca-sdw.c
> index 5218025fb6eab..699bca4f7d765 100644
> --- a/sound/soc/codecs/rt722-sdca-sdw.c
> +++ b/sound/soc/codecs/rt722-sdca-sdw.c
> @@ -259,7 +259,7 @@ static int rt722_sdca_update_status(struct sdw_slave =
*slave,
>  		rt722->hw_init =3D false;
> =20
>  	if (status =3D=3D SDW_SLAVE_ATTACHED) {
> -		if (rt722->hs_jack) {
> +		if (READ_ONCE(rt722->hs_jack)) {
>  		/*
>  		 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
>  		 * if the device attached again, we will need to set the setting back.

[Severity: Medium]
Can this race with rt722_sdca_set_jack_detect() and leave
SDW_SCP_SDCA_INTMASK1 and SDW_SCP_SDCA_INTMASK2 enabled after jack
teardown?

CPU0                            CPU1
rt722_sdca_update_status()
  READ_ONCE(rt722->hs_jack)
                                rt722_sdca_set_jack_detect(NULL)
                                  WRITE_ONCE(rt722->hs_jack, NULL)
                                  rt722_sdca_jack_init()
                                    clear INTMASK1 / INTMASK2
  sdw_write_no_pm(..., INTMASK1)
  sdw_write_no_pm(..., INTMASK2) <-- leaves IRQs enabled

rt722_sdca_update_status() checks hs_jack and writes the interrupt masks
without holding calibrate_mutex or disable_irq_lock, while
rt722_sdca_jack_init() only holds calibrate_mutex.  If a
SDW_SLAVE_ATTACHED callback races with card teardown, the hardware jack
and button interrupts stay armed with no card bound, allowing spurious
alerts and unreturned HIDTX ownership on later events.

> @@ -438,10 +438,17 @@ static int rt722_sdca_interrupt_callback(struct sdw=
_slave *slave,
>  			"%s scp_sdca_stat1=3D0x%x, scp_sdca_stat2=3D0x%x\n", __func__,
>  			rt722->scp_sdca_stat1, rt722->scp_sdca_stat2);
> =20
> -	if (status->sdca_cascade && !rt722->disable_irq)
> +	if (status->sdca_cascade && READ_ONCE(rt722->hs_jack) &&
> +	    !rt722->disable_irq)
>  		mod_delayed_work(system_power_efficient_wq,
>  			&rt722->jack_detect_work, msecs_to_jiffies(280));
> =20
> +	if (!READ_ONCE(rt722->hs_jack)) {
> +		rt722->jack_type =3D 0;
> +		rt722->scp_sdca_stat1 =3D 0;
> +		rt722->scp_sdca_stat2 =3D 0;
> +	}
> +
>  	mutex_unlock(&rt722->disable_irq_lock);
> =20
>  	return 0;

[Severity: Low]
Can writing rt722->jack_type here race with an in-flight
rt722_sdca_btn_check_handler()?

CPU0                   CPU1                      CPU2
btn_check_handler()
  hs_jack =3D READ_ONCE()
                       set_jack_detect(NULL)
                         hs_jack =3D NULL
                         cancel jack_detect_work
                         cancel jack_btn_check_work
                         (waits for CPU0)
                                                 interrupt_callback()
                                                   lock(&disable_irq_lock)
                                                   !READ_ONCE(hs_jack)
                                                   rt722->jack_type =3D 0
  snd_soc_jack_report(..., rt722->jack_type ...) <-- data race

rt722_sdca_interrupt_callback() only cancels jack_detect_work, not
jack_btn_check_work, and rt722_sdca_btn_check_handler() accesses
rt722->jack_type without disable_irq_lock.  Because
rt722_sdca_set_jack_detect(NULL) clears hs_jack before draining
jack_btn_check_work and before masking hardware interrupts, a concurrent
SDCA interrupt can zero rt722->jack_type while the button handler is
still reporting to the jack.

> @@ -482,9 +489,6 @@ static void rt722_sdca_sdw_remove(struct sdw_slave *s=
lave)
> =20
>  	if (rt722->first_hw_init)
>  		pm_runtime_disable(&slave->dev);
> -
> -	mutex_destroy(&rt722->calibrate_mutex);
> -	mutex_destroy(&rt722->disable_irq_lock);
>  }

[Severity: Medium]
Does calling pm_runtime_disable() here prevent
rt722_sdca_component_remove() from disabling the hardware jack
interrupts?

Because the component is registered with devm_snd_soc_register_component(),
rt722_sdca_sdw_remove() runs before devm release invokes
rt722_sdca_component_remove() -> rt722_sdca_set_jack_detect(NULL).  If
the device is runtime-suspended when pm_runtime_disable() runs (for
example when autosuspend expires before or during unbind), the later
pm_runtime_resume_and_get() returns -EACCES and
rt722_sdca_set_jack_detect() skips rt722_sdca_jack_init().

That leaves SDW_SCP_SDCA_INTMASK1 and SDW_SCP_SDCA_INTMASK2 enabled and
HIDTX ownership unreturned after sdw_bus_remove() sets slave->probed to
false, so later jack or button alerts are skipped by
sdw_handle_slave_alerts() and hit SDW_READ_INTR_CLEAR_RETRY without
clearing the interrupt.

> diff --git a/sound/soc/codecs/rt722-sdca.c b/sound/soc/codecs/rt722-sdca.c
> index 40942779aadcf..5811ff9c16104 100644
> --- a/sound/soc/codecs/rt722-sdca.c
> +++ b/sound/soc/codecs/rt722-sdca.c

[ ... ]

> @@ -396,6 +411,21 @@ static void rt722_sdca_jack_init(struct rt722_sdca_p=
riv *rt722)
>  		/* trigger GE interrupt */
>  		rt722_sdca_index_update_bits(rt722, RT722_VENDOR_HDA_CTL,
>  			RT722_GE_RELATED_CTL2, 0x4000, 0x4000);
> +	} else {
> +		/* disable SDCA jack and button interrupts */
> +		sdw_update_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK1,
> +			SDW_SCP_SDCA_INTMASK_SDCA_0, 0);
> +		sdw_update_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK2,
> +			SDW_SCP_SDCA_INTMASK_SDCA_8, 0);

[Severity: Medium]
Should the disable path also clear bit 0x4000 in RT722_GE_RELATED_CTL2?

rt722_sdca_jack_preset() initializes RT722_GE_RELATED_CTL2 to 0xa009
with bit 0x4000 cleared, and only runs again if the codec loses power.
Because RT722_GE_RELATED_CTL2 is cached and non-volatile, leaving bit
0x4000 set across card teardown means a subsequent card rebind writes
0x4000 over 0x4000 with no 0-to-1 transition to re-trigger the GE
interrupt, breaking initial detection of an already-connected headset.

> +		rt722->jack_type =3D 0;
> +		rt722->scp_sdca_stat1 =3D 0;
> +		rt722->scp_sdca_stat2 =3D 0;
> +
> +		/* Return any pending HIDTX ownership to the device. */
> +		rt722_sdca_button_detect(rt722);
> +
> +		dev_dbg(&rt722->slave->dev, "in %s disable\n", __func__);
>  	}
>  }

[Severity: Medium]
Can clearing jack_type, scp_sdca_stat1, and scp_sdca_stat2 here race
with rt722_sdca_interrupt_callback()?

CPU0                            CPU1
rt722_sdca_set_jack_detect(NULL)
  lock(&disable_irq_lock)
  WRITE_ONCE(rt722->hs_jack, NULL)
  unlock(&disable_irq_lock)
  rt722_sdca_jack_init()
    lock(&calibrate_mutex)
                                rt722_sdca_interrupt_callback()
                                  lock(&disable_irq_lock)
                                  rt722->scp_sdca_stat1 =3D ret
    rt722->jack_type =3D 0        <-- data race on stat1/stat2/jack_type
    rt722->scp_sdca_stat1 =3D 0
    rt722->scp_sdca_stat2 =3D 0
    rt722_sdca_button_detect()
                                  if (ret < 0) goto io_error
                                  unlock(&disable_irq_lock)

rt722_sdca_jack_init() only holds calibrate_mutex, whereas
rt722_sdca_interrupt_callback() holds disable_irq_lock while updating
and clearing the same status fields.  When card teardown runs while the
SoundWire slave is still probed, the two paths run with disjoint locks:
they race on jack_type, scp_sdca_stat1, scp_sdca_stat2, and hardware
HIDTX accesses in rt722_sdca_button_detect(), and an io_error exit in
the interrupt callback can leave stale non-zero scp_sdca_stat1 or
scp_sdca_stat2 behind after teardown.

Serializing the interrupt mask update and state reset under
disable_irq_lock would avoid both the data race and stale status.

> @@ -405,7 +435,12 @@ static int rt722_sdca_set_jack_detect(struct snd_soc=
_component *component,
>  	struct rt722_sdca_priv *rt722 =3D snd_soc_component_get_drvdata(compone=
nt);
>  	int ret;
> =20
> -	rt722->hs_jack =3D hs_jack;
> +	scoped_guard(mutex, &rt722->disable_irq_lock)
> +		WRITE_ONCE(rt722->hs_jack, hs_jack);
> +	if (!hs_jack) {
> +		cancel_delayed_work_sync(&rt722->jack_detect_work);
> +		cancel_delayed_work_sync(&rt722->jack_btn_check_work);
> +	}
> =20
>  	ret =3D pm_runtime_resume_and_get(component->dev);
>  	if (ret < 0) {

[Severity: Low]
If pm_runtime_resume_and_get() fails during teardown, should
rt722->jack_type, scp_sdca_stat1, and scp_sdca_stat2 still be cleared?

Those fields are currently reset only inside rt722_sdca_jack_init(), so
an early return on a runtime PM error leaves stale software state from
the previous card.  If the bus later recovers and a card rebinds, a
button-only interrupt before a headset-detect interrupt can report the
stale jack_type.  Clearing these fields right after draining the work
items does not require hardware access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227020107.2583=
75-1-cnfourt@gmail.com?part=3D5
