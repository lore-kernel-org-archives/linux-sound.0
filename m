Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337941;
	b=rL1LwRrd9/A3XjzZZCTBWQ/bWIx6xiCXJzdGwR4CRs2XbE5cjueQhzu3KiowBKah17mn
	 NKwqRx478YGRxb1VehpJznBnKdFiygLk/xTiqatxQcwV7+1r3SmbbWitWXFIO9LfPH65D
	 XGdbgi/wc7OxwjN2u6cL+0Yu81pNbYQzrqlQfdjWhbkok0k1pHxFZjGIZcnMrcCSylDCE
	 ymvRWH50osdW4zSuc1aiEzVHzCJQvHfLYM4Kx6tQPP73MRgIsL3YUD8EGFFriHg9c1YLd
	 EnhGVXUJpy/l0SItbPMIWnXBpVcipm1GN46s+7hfAl9dK81wylfIlse/G4xfoFRdJeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9M11BjgVsALs1ptlTIvUVEdqCDPH9oJ0q1gF+IHUZhc=;
	b=HxJGbCUhZv7eOS79zjpvHZpl2H+YIuQ8SMCpO2Lf6qcjuqcJLszrw2q48LEmngHxOf/7
	 Ym72ziWdbdK+MqfestQLAGTm2mHYr2MrbStFWnURgaryOgf+6iL6nbOMaOnyFOTZ2mq6P
	 +perKHHeOgid7eskGpJOWzUKR4Y3klQ0VJfeyNanwq05IvHCvguCrL7Hgq9cnrClf+cW0
	 D257ZHCjeqGHhoXFJ9qxWjRoHUOs4hg155MrhluLjlv+G73qzP90ATbvia1HULyiBD4Q3
	 jlcIFRp2k+8LbzR7kV+OJkryXozN6k3693IU7lgnt8y+Y/i82LV9wNZnzxrVp+gOBwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyAn6COn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F7FF606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 02:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyAn6COn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9FF81F000D9;
	Sun, 27 Dec 2026 02:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798337941;
	bh=9M11BjgVsALs1ptlTIvUVEdqCDPH9oJ0q1gF+IHUZhc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lyAn6COnn9X0qLuCfLRMlrw/2XmMyJILBjkI7Ob1kkxZjl+4kPMCEcvdY5151uUKQ
	 DTa8d7ja7K06guELFQUX1gZ1SHQ3sm85Achpo/qYRzaZFGK6x3AHLuBdbOC3ngZzXR
	 Y+uMP8nq6XqbU3uYczhi+N20YfmjP9tIeE7t/OUg7MeHq+LrDyBaiAgGZRsUDURjfg
	 FnkmWYGT9K3NBkNjORnhfeCPSomgTtIat+53RVmu1DBbL+j5j99uID16T+HrT+jMxB
	 EUmucZ+PHL5/1JdoL9v/QhZse9BDOjy1UMMgqrioYFpjnFOL4Rob2gxRRWQYHIuDkK
	 lY8zemlGEXS/A==
Message-ID: <sashiko-outbox-289328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] ASoC: rt711-sdca: clear jack on card teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gris Ge" <cnfourt@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227020107.258375-3-cnfourt@gmail.com>
References: <20261227020107.258375-1-cnfourt@gmail.com>
 <20261227020107.258375-3-cnfourt@gmail.com>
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
Date: Sun, 27 Dec 2026 02:19:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: rt711-sdca: rt711_sdca_jack_init() races without
  disable_irq_lock
- [Medium] ASoC: rt711-sdca: pm_runtime_disable() runs before devm jack
  teardown
- [Medium] ASoC: rt711-sdca: TOCTOU race between io_init() and
  set_jack_detect(NULL)
--

commit 756efbfd6d18feba246674eb2ba77c8cd484e45d
Author: Gris Ge <cnfourt@gmail.com>

ASoC: rt711-sdca: clear jack on card teardown

This commit clears the card-owned jack pointer, cancels the delayed jack
work items, disables hardware jack and button interrupts, and releases
HIDTX ownership on set_jack(NULL) and component removal. It also switches
the codec mutexes to devm_mutex_init() so they stay valid through devm
component teardown.

> diff --git a/sound/soc/codecs/rt711-sdca-sdw.c b/sound/soc/codecs/rt711-s=
dca-sdw.c
> index bb8bd42d31c3a..98ee54f9a9282 100644
> --- a/sound/soc/codecs/rt711-sdca-sdw.c
> +++ b/sound/soc/codecs/rt711-sdca-sdw.c

[ ... ]

> @@ -372,9 +379,6 @@ static void rt711_sdca_sdw_remove(struct sdw_slave *s=
lave)
>  	cancel_delayed_work_sync(&rt711->jack_btn_check_work);
> =20
>  	pm_runtime_disable(&slave->dev);
> -
> -	mutex_destroy(&rt711->calibrate_mutex);
> -	mutex_destroy(&rt711->disable_irq_lock);
>  }

[Severity: Medium]
Can pm_runtime_disable() here cause devm component teardown to skip
rt711_sdca_jack_init() hardware cleanup?

In __device_release_driver(), pm_runtime_put_sync() and device_remove()
run before device_unbind_cleanup() invokes devres_release_all(). If the
codec suspends before pm_runtime_disable() runs (for example with
power/autosuspend_delay_ms set to 0, or if autosuspend expires while
cancel_delayed_work_sync() waits), pm_runtime_disable() leaves the device
in RPM_SUSPENDED.

When devres_release_all() later calls rt711_sdca_component_remove() ->
rt711_sdca_set_jack_detect(NULL), pm_runtime_resume_and_get() returns
-EACCES, which rt711_sdca_set_jack_detect() treats as runtime PM not
enabled yet and returns 0 without calling rt711_sdca_jack_init(). That
leaves SDW_SCP_SDCA_INTMASK1/2, RT711_GE_MODE_RELATED_CTL, and pending
HIDTX ownership enabled after slave->probed is false, so later alerts go
unacknowledged in sdw_handle_slave_alerts().

Using devm_pm_runtime_enable() or tearing down jack detection before
pm_runtime_disable() would keep runtime PM available during component
removal.

> diff --git a/sound/soc/codecs/rt711-sdca.c b/sound/soc/codecs/rt711-sdca.c
> index 54a3fd0a4e8df..99a33cc3a2152 100644
> --- a/sound/soc/codecs/rt711-sdca.c
> +++ b/sound/soc/codecs/rt711-sdca.c

[ ... ]

> @@ -528,6 +543,19 @@ static void rt711_sdca_jack_init(struct rt711_sdca_p=
riv *rt711)
>  		rt711_sdca_index_update_bits(rt711, RT711_VENDOR_HDA_CTL,
>  			RT711_GE_MODE_RELATED_CTL, 0x0c00, 0x0000);
> =20
> +		/* disable SDCA jack and button interrupts */
> +		sdw_update_no_pm(rt711->slave, SDW_SCP_SDCA_INTMASK1,
> +			SDW_SCP_SDCA_INTMASK_SDCA_0, 0);
> +		sdw_update_no_pm(rt711->slave, SDW_SCP_SDCA_INTMASK2,
> +			SDW_SCP_SDCA_INTMASK_SDCA_8, 0);
> +
> +		rt711->jack_type =3D 0;
> +		rt711->scp_sdca_stat1 =3D 0;
> +		rt711->scp_sdca_stat2 =3D 0;
> +
> +		/* Return any pending HIDTX ownership to the device. */
> +		rt711_sdca_button_detect(rt711);
> +
>  		dev_dbg(&rt711->slave->dev, "in %s disable\n", __func__);
>  	}
>  }

[Severity: Medium]
Can rt711_sdca_jack_init() race on SDW_SCP_SDCA_INTMASK1/2 and the
scp_sdca_stat fields because it does not hold rt711->disable_irq_lock?

rt711_sdca_set_jack_detect() drops disable_irq_lock before calling
rt711_sdca_jack_init(), which only takes calibrate_mutex. Because hardware
SDCA interrupts remain enabled until sdw_update_no_pm() finishes,
rt711_sdca_interrupt_callback() can run concurrently under only
disable_irq_lock:

CPU0                                CPU1
rt711_sdca_jack_init()
  mutex_lock(&calibrate_mutex)
                                    rt711_sdca_interrupt_callback()
                                      mutex_lock(&disable_irq_lock)
  sdw_update_no_pm(INTMASK1/2, 0)
  rt711->scp_sdca_stat1 =3D 0
  rt711->scp_sdca_stat2 =3D 0
                                      rt711->scp_sdca_stat1 =3D ret  <-- ra=
ce
                                      sdw_read_no_pm() -> error
                                      goto io_error (skips !hs_jack reset)

That data race can leave stale non-zero scp_sdca_stat1/2 values after
teardown if an IO error bypasses the !READ_ONCE(rt711->hs_jack) reset in
rt711_sdca_interrupt_callback(). In addition, the non-atomic
sdw_update_no_pm() writes to SDW_SCP_SDCA_INTMASK1/2 (and the enable
writes above, which also do not check rt711->disable_irq) race with
rt711_sdca_dev_system_suspend() and rt711_sdca_dev_resume(), which
serialize those registers under disable_irq_lock.

[ ... ]

> @@ -1657,7 +1706,7 @@ int rt711_sdca_io_init(struct device *dev, struct s=
dw_slave *slave)
>  	 * if set_jack callback occurred early than io_init,
>  	 * we set up the jack detection function now
>  	 */
> -	if (rt711->hs_jack)
> +	if (READ_ONCE(rt711->hs_jack))
>  		rt711_sdca_jack_init(rt711);
> =20
>  	if (rt711->first_hw_init) {

[Severity: Medium]
Can rt711_sdca_io_init() leave hardware jack and button interrupts enabled
if rt711_sdca_set_jack_detect(NULL) races with initial attachment?

If set_jack() bound a jack before first SoundWire attach, card teardown
can run concurrently with rt711_sdca_io_init() before first_hw_init is
set:

CPU0                                CPU1
rt711_sdca_io_init()
  READ_ONCE(rt711->hs_jack) !=3D NULL
  rt711_sdca_jack_init()
    READ_ONCE(rt711->hs_jack) !=3D NULL
                                    rt711_sdca_set_jack_detect(NULL)
                                      WRITE_ONCE(rt711->hs_jack, NULL)
                                      if (!rt711->first_hw_init)
                                        return 0;  <-- skips hw teardown
    enable GE_MODE & INTMASK1/2  <-- left enabled with hs_jack =3D=3D NULL
  rt711->first_hw_init =3D true

Because rt711_sdca_set_jack_detect() checks first_hw_init without
synchronization and returns early, RT711_GE_MODE_RELATED_CTL and
SDW_SCP_SDCA_INTMASK1/2 remain enabled with hs_jack cleared, generating
spurious SDCA interrupts and stale HIDTX ownership until a later rebind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227020107.2583=
75-1-cnfourt@gmail.com?part=3D2
