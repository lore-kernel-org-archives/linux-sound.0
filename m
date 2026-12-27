Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338072;
	b=0EzIS3Lnk81w1EaDRqbLicSAoRMRugLJzZxmDbQhgrHXCj/8tvf7wS42pf7q0m7oZuQN
	 PxLeJE8qh5DtQVCmcSaDg2R1u/Gr14Aha/YKu/ezkprk9fKycUxOrcY8t1lDMnHlTog0I
	 FxYxP/YCs7VyWfO9NRsmrLG8SF0uHDJPZ5Cy3fi9ATKaaZqnxi3l11fQB/y3uuJmnBEFy
	 ykrLMLsmp51fw1j3VWm2ih2GcIW2LJM4DkPgjplUbL5MQVyBTs0j4283BXcuabfL92Mov
	 HZzgc62PB0RV0XCGEB+2SAM9gnvleK5dSrGIJJy74Qr3mXIAX4vGsCA6DLjc4hWzilA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338072;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z02h8fVwc/LwPZBpc2yi+HHjANkw6IY47LQ3sQulx7c=;
	b=gsCEVOW1b2oG0lfUnyD7rXqTFfbBQW4CjqWW8mz+lv8uIhUP4NL3cJ/LGlBVLNsdVSQQ
	 w/KQ6rOlCTyXlXurBi1Gnm1xitcnUnexRQebkXLsWK8mezuRNcmE1vLSguuUMWrtNN+Gs
	 tM6A1b3FxgSXSToecFry8NX+SoLqJltwIQwIwFTx9TZjAYl9dqJkIjr7my6WNbWXakA42
	 XLynnnPV+nSTLLLfy5+9sr17XXYoT73IhWgMyAQaWv0dqMeTSr7GIUZSSx1iWJcpdjFQX
	 7lO7CmUmCQwdGdnjHisBSPUPfs9b6nwHcSmaqg11K8Ne87ksEFhjqwxfBOibp9LyO5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuVHHlhF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB95606A320
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 02:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuVHHlhF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79F101F000DA;
	Sun, 27 Dec 2026 02:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338072;
	bh=z02h8fVwc/LwPZBpc2yi+HHjANkw6IY47LQ3sQulx7c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZuVHHlhF55/IoSc21LJwuX0RCD3D/3/u0NqrkQo2vm16V0EUSAKedm1aNtku0rNrs
	 TjtSpaa4G5MEm5JAuVuSoQW0OL4ti/v/GJGHe7OOGFAeGpqLJ0XxWj+fiQ6Qui1JCh
	 EMthrgwo5+XLBz86CANCBEp3gEkZy4OqOl+gUxTBNLL55iL6f5HDxhjVp5aLi0BnV5
	 AaaVXDWcMM/NZI1kQQ9oOMZIFMNPqylPRXiut80I5pzOPLlotzTkMvTu5MnEkJJh50
	 l+hCEXwrlBTuN8BXeYqwWhiYosl/Clm/isoSGIqi0CFOSrLiLj9P92YjBbM0yVym30
	 0A+5WkKIx2qCw==
Message-ID: <sashiko-outbox-289331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] ASoC: rt712-sdca: clear jack on card teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gris Ge" <cnfourt@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227020107.258375-4-cnfourt@gmail.com>
References: <20261227020107.258375-1-cnfourt@gmail.com>
 <20261227020107.258375-4-cnfourt@gmail.com>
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
Date: Sun, 27 Dec 2026 02:21:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] ASoC: rt712-sdca: TOCTOU race on hs_jack and
  SDW_SCP_SDCA_INTMASK1/2 writes
- [Low] ASoC: rt712-sdca: disjoint locking on jack_type and
  scp_sdca_stat1/2
- [Low] ASoC: rt712-sdca: pm_runtime_disable() precedes component jack
  teardown
--

commit 11c405a162488f0e64f8912cebf8f550c8c8cb24
Author: Gris Ge <cnfourt@gmail.com>

ASoC: rt712-sdca: clear jack on card teardown

This commit clears the card-owned jack pointer, cancels the delayed jack
work items, disables SDCA jack and button interrupts, and releases stale
HIDTX ownership during card teardown and component removal.  It also
switches the codec mutexes to devm_mutex_init() so they remain valid until
after component release.

> diff --git a/sound/soc/codecs/rt712-sdca-sdw.c b/sound/soc/codecs/rt712-s=
dca-sdw.c
> index c0385644cd221..ce087a6ecfa4f 100644
> --- a/sound/soc/codecs/rt712-sdca-sdw.c
> +++ b/sound/soc/codecs/rt712-sdca-sdw.c
> @@ -170,7 +170,7 @@ static int rt712_sdca_update_status(struct sdw_slave =
*slave,
>  		rt712->hw_init =3D false;
> =20
>  	if (status =3D=3D SDW_SLAVE_ATTACHED) {
> -		if (rt712->hs_jack) {
> +		if (READ_ONCE(rt712->hs_jack)) {
>  			/*
>  			 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
>  			 * if the device attached again, we will need to set the setting back.

[Severity: Low]
Can rt712_sdca_update_status() re-enable SDW_SCP_SDCA_INTMASK1/2 after
rt712_sdca_set_jack_detect(NULL) has torn down jack detection?

rt712_sdca_update_status() checks READ_ONCE(rt712->hs_jack) and writes
SDW_SCP_SDCA_INTMASK1/2 while holding only slave->sdw_dev_lock, and
rt712_sdca_jack_init() clears those masks while holding only
calibrate_mutex:

CPU0                              CPU1
rt712_sdca_update_status(...)
  READ_ONCE(rt712->hs_jack) !=3D NULL
                                  rt712_sdca_set_jack_detect(NULL)
                                    lock(disable_irq_lock)
                                    WRITE_ONCE(hs_jack, NULL)
                                    unlock(disable_irq_lock)
                                    cancel_delayed_work_sync(...)
                                    rt712_sdca_jack_init()
                                      sdw_update_no_pm(INTMASK1/2, 0)
  sdw_write_no_pm(INTMASK1/2)     <-- interrupts re-enabled

The hardware jack and button interrupt masks are then left enabled with
hs_jack cleared.  rt712_sdca_jack_init() also updates INTMASK1/2 without
disable_irq_lock against rt712_sdca_dev_system_suspend() and
rt712_sdca_dev_resume().

Taking disable_irq_lock around the hs_jack check and INTMASK1/2 writes in
both rt712_sdca_update_status() and rt712_sdca_jack_init() would close
this race while preserving the existing lock order.

[ ... ]

> @@ -345,10 +345,17 @@ static int rt712_sdca_interrupt_callback(struct sdw=
_slave *slave,
>  			"%s scp_sdca_stat1=3D0x%x, scp_sdca_stat2=3D0x%x\n", __func__,
>  			rt712->scp_sdca_stat1, rt712->scp_sdca_stat2);
> =20
> -	if (status->sdca_cascade && !rt712->disable_irq)
> +	if (status->sdca_cascade && READ_ONCE(rt712->hs_jack) &&
> +	    !rt712->disable_irq)
>  		mod_delayed_work(system_power_efficient_wq,
>  			&rt712->jack_detect_work, msecs_to_jiffies(30));
> =20
> +	if (!READ_ONCE(rt712->hs_jack)) {
> +		rt712->jack_type =3D 0;
> +		rt712->scp_sdca_stat1 =3D 0;
> +		rt712->scp_sdca_stat2 =3D 0;
> +	}
> +
>  	mutex_unlock(&rt712->disable_irq_lock);
> =20
>  	return 0;

[Severity: Low]
Is there a data race on rt712->jack_type and rt712->scp_sdca_stat1/2
between rt712_sdca_interrupt_callback() and rt712_sdca_jack_init()?

rt712_sdca_interrupt_callback() updates those fields under
disable_irq_lock, whereas rt712_sdca_jack_init() clears them under
calibrate_mutex after rt712_sdca_set_jack_detect(NULL) has released
disable_irq_lock.  An in-flight SDCA interrupt can therefore run
concurrently with rt712_sdca_jack_init().

In addition, an I/O error in rt712_sdca_interrupt_callback() jumps to
io_error after scp_sdca_stat1/2 have already been updated, skipping the
reset block when hs_jack is NULL and leaving stale status bits behind.

Finally, between WRITE_ONCE(rt712->hs_jack, NULL) and
cancel_delayed_work_sync(&rt712->jack_btn_check_work), an active
rt712_sdca_btn_check_handler() reads and writes rt712->jack_type without
locking while rt712_sdca_interrupt_callback() can concurrently zero it,
since the interrupt callback only cancels jack_detect_work.

[ ... ]

> @@ -390,10 +397,6 @@ static void rt712_sdca_sdw_remove(struct sdw_slave *=
slave)
>  	cancel_delayed_work_sync(&rt712->jack_btn_check_work);
> =20
>  	pm_runtime_disable(&slave->dev);
> -
> -	mutex_destroy(&rt712->calibrate_mutex);
> -	mutex_destroy(&rt712->disable_irq_lock);
> -	mutex_destroy(&rt712->gc_lock);
>  }

[Severity: Low]
Does calling pm_runtime_disable() in rt712_sdca_sdw_remove() cause
rt712_sdca_component_remove() to skip hardware jack teardown?

During driver unbind, __device_release_driver() calls pm_runtime_put_sync()
and then device_remove() (which runs rt712_sdca_sdw_remove()) before
device_unbind_cleanup() runs devm_component_release() ->
rt712_sdca_component_remove() -> rt712_sdca_set_jack_detect(NULL).

If power/autosuspend_delay_ms is 0 (or expires before device_remove()),
pm_runtime_put_sync() synchronously suspends the codec into RPM_SUSPENDED
before pm_runtime_disable() runs.  When rt712_sdca_set_jack_detect(NULL)
later calls pm_runtime_resume_and_get(), rpm_resume() returns -EACCES, so
rt712_sdca_set_jack_detect() returns 0 early without calling
rt712_sdca_jack_init().

That leaves RT712_GE_RELATED_CTL1 events, SDW_SCP_SDCA_INTMASK1/2, and any
pending HIDTX ownership enabled after unbind.  Because sdw_bus_remove() has
already cleared slave->probed, later jack or button alerts on an active
SoundWire bus cannot invoke interrupt_callback(), leaving SDCA cascade
interrupts uncleared and triggering repeated "Reached MAX_RETRY on alert
read" warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227020107.2583=
75-1-cnfourt@gmail.com?part=3D3
