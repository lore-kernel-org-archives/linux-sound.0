Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337782;
	b=jFniGSEzqs+36HTScRwHNJc3953LPPyw9gKY1kx9IgUruVuyRTR+gBn4jGD9BIS9aFqU
	 Y87sLO5E+jP0yaDOJVJGmSWGwN9LRVpvLtrbhLjp73YmedblfYuGthXx9nYOgPP7nI7t6
	 BM3QTFDG5SZ2ehkPHDXlto45zNDII7KH7XLYWaeH6j28DrBJZyqARyj95Q7zsXbGe9zTV
	 FZZzmNLnIaZpboaCwCrHOkq+UDnDyFMubwCLHKYY88oFiAL7+V9WGFxbxnQjpaA6GJMDZ
	 4E5uA0p9Kyyqi0cHz9Ydf++IDVKK0yJopFFMnJbWdWIGOrxP0agEDk7D3pA7bzSDFYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337782;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JpkvHTVp0UWiAY9aDeUyNnBa7QmvcrfaUQ4x1oDYQ9U=;
	b=oFBQi/f3mhED3ra1ng3hR54Niu/O60l7A6CPjrrN2MC4/Wlf1svoD7mZSHI1rjaW4f7v
	 IUD/L2wn1UVeH2p5PXVJ9UgvmgYfWaLXz5iPJZLp3V4CrKVrg7r5eLQT0fizO+6U82qd3
	 QdrHegPBLQX/XL6weK9Go0bpCU1u1QfVmA5R8I1YlgvSmTLG9m/to+FQj/wj4ywThfodX
	 BB0NkQ/r4XqkWONWiv0si9eEkBAXPBGPr2nXSYbi0koZnBoTK/Rm/ibtqX5C+o4ZlTnWu
	 4/ZSW1k80QSPpSwxzycFE74exmQKwrF4dmdtkWEHLnTfWFMj2nAHa219cx1ZAcKamRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0cFZIkK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53534606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 02:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0cFZIkK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D131C1F000D9;
	Sun, 27 Dec 2026 02:16:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798337781;
	bh=JpkvHTVp0UWiAY9aDeUyNnBa7QmvcrfaUQ4x1oDYQ9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h0cFZIkKTLnj5FKbLT/Ylqrc4LTvULN166MGm/+UeTBHbx8TaUgbDRd6mVzdfmYlk
	 6B3qC2HMEpbYXtEJzyRDPRZKVzm5F+KxZWP6YAcxWBuiJ+s2bL/n2ysoy6HzT/G9s7
	 56DwjmX5LSeY8ghOAHylktNKTpUoR7Erlvj56/yRycjWceSglfvN4XWUU6DPBSy/gW
	 bKcbq/7dEUyWoPdTKS0RrBScUmw2hKC/CnPzPQuyhqC329lK8cFRlSVa3+HKMWMDMs
	 VZR8t+76jAih2ReJhNHnRE3UGxUueVS7mmAm3O1l6KwcgmbqEx2M5UTjQNSUktnFsY
	 vSXoi9CxGh6Nw==
Message-ID: <sashiko-outbox-289327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] ASoC: rt721-sdca: clear jack on card teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gris Ge" <cnfourt@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227020107.258375-5-cnfourt@gmail.com>
References: <20261227020107.258375-1-cnfourt@gmail.com>
 <20261227020107.258375-5-cnfourt@gmail.com>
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
Date: Sun, 27 Dec 2026 02:16:21 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: rt721-sdca: TOCTOU race re-enables SDCA IRQs in
  update_status()
- [Medium] ASoC: rt721-sdca: pm_runtime_disable() skips jack IRQ disable
  on unbind
- [Medium] ASoC: rt721-sdca: set_jack_detect() skips state reset on
  resume error
- [Medium] ASoC: rt721-sdca: data race between rt721_sdca_jack_init()
  and IRQ handler
--

commit 5ead83b16629d1c6feb1c6f0697ce0440a5a3c35
Author: Gris Ge <cnfourt@gmail.com>

ASoC: rt721-sdca: clear jack on card teardown

This commit clears the headset jack pointer, cancels the delayed jack work
items, disables SDCA jack and button interrupts, and releases HIDTX
ownership on card teardown and component removal, while switching the codec
mutexes to devm_mutex_init().

> diff --git a/sound/soc/codecs/rt721-sdca-sdw.c b/sound/soc/codecs/rt721-s=
dca-sdw.c
> index ee29f57272e3c..c8c465d1cce55 100644
> --- a/sound/soc/codecs/rt721-sdca-sdw.c
> +++ b/sound/soc/codecs/rt721-sdca-sdw.c
> @@ -245,7 +245,7 @@ static int rt721_sdca_update_status(struct sdw_slave =
*slave,
>  		rt721->hw_init =3D false;
> =20
>  	if (status =3D=3D SDW_SLAVE_ATTACHED) {
> -		if (rt721->hs_jack) {
> +		if (READ_ONCE(rt721->hs_jack)) {
>  		/*
>  		 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
>  		 * if the device attached again, we will need to set the setting back.

[Severity: Medium]
Can rt721_sdca_update_status() race with jack teardown and re-enable
SDW_SCP_SDCA_INTMASK1 and SDW_SCP_SDCA_INTMASK2 after they are cleared?

rt721_sdca_update_status() holds neither rt721->disable_irq_lock nor
rt721->calibrate_mutex, so READ_ONCE(rt721->hs_jack) does not serialize
the check and the subsequent sdw_write_no_pm() calls with
rt721_sdca_set_jack_detect(NULL):

CPU0                              CPU1
rt721_sdca_update_status()
  if (READ_ONCE(rt721->hs_jack))
                                  rt721_sdca_set_jack_detect(..., NULL, ...)
                                    lock(&disable_irq_lock)
                                    WRITE_ONCE(rt721->hs_jack, NULL)
                                    unlock(&disable_irq_lock)
                                    rt721_sdca_jack_init()
                                      sdw_update_no_pm(INTMASK1/2, ..., 0)
  sdw_write_no_pm(INTMASK1/2, ...)  <-- re-enables SDCA IRQs

If this happens during card teardown, the hardware keeps generating
spurious SDCA alerts and can leave HIDTX host-owned until a card rebinds.

[ ... ]

> @@ -483,9 +490,6 @@ static void rt721_sdca_sdw_remove(struct sdw_slave *s=
lave)
> =20
>  	if (rt721->first_hw_init)
>  		pm_runtime_disable(&slave->dev);
> -
> -	mutex_destroy(&rt721->calibrate_mutex);
> -	mutex_destroy(&rt721->disable_irq_lock);
>  }

[Severity: Medium]
Does leaving pm_runtime_disable() in rt721_sdca_sdw_remove() cause
rt721_sdca_component_remove() to skip disabling hardware jack interrupts
when the codec is unbound?

During driver unbind, sdw_bus_remove() sets slave->probed =3D false and runs
rt721_sdca_sdw_remove() before devres_release_all() tears down the ASoC
component via rt721_sdca_component_remove() -> rt721_sdca_set_jack_detect().
If the device runtime-suspended before pm_runtime_disable() ran (for
instance when autosuspend_delay_ms is 0 or cancel_delayed_work_sync() waits
past the delay), pm_runtime_resume_and_get() returns -EACCES because
disable_depth > 0 and runtime_status is RPM_SUSPENDED.

rt721_sdca_set_jack_detect() treats -EACCES as runtime PM not yet enabled
and returns early without calling rt721_sdca_jack_init().  Because
slave->probed is already false, sdw_handle_slave_alerts() will not invoke
the interrupt callback, so later jack or button events leave
SDW_DP0_SDCA_CASCADE uncleared and trigger repeated alert retry failures.

Moving pm_runtime_disable() to a devm action registered before
devm_snd_soc_register_component() (or disabling the jack interrupts before
pm_runtime_disable() in rt721_sdca_sdw_remove()) would avoid this.

> diff --git a/sound/soc/codecs/rt721-sdca.c b/sound/soc/codecs/rt721-sdca.c
> index 8bca6b5539770..b0cefe92cd12a 100644
> --- a/sound/soc/codecs/rt721-sdca.c
> +++ b/sound/soc/codecs/rt721-sdca.c

[ ... ]

> @@ -768,6 +784,28 @@ static void rt721_sdca_jack_init(struct rt721_sdca_p=
riv *rt721)
>  			RT721_XU_REL_CTRL, 0x0000);
>  		rt_sdca_index_update_bits(rt721->mbq_regmap, RT721_HDA_SDCA_FLOAT,
>  			RT721_GE_REL_CTRL1, 0x4000, 0x4000);
> +	} else {
> +		/* disable SDCA jack and button interrupts */
> +		sdw_update_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK1,
> +			SDW_SCP_SDCA_INTMASK_SDCA_0, 0);
> +		sdw_update_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK2,
> +			SDW_SCP_SDCA_INTMASK_SDCA_8, 0);
> +
> +		rt_sdca_index_update_bits(rt721->mbq_regmap, RT721_HDA_SDCA_FLOAT,
> +			RT721_GE_REL_CTRL1, 0x4000, 0x0000);
> +
> +		rt721->jack_type =3D 0;
> +		rt721->scp_sdca_stat1 =3D 0;
> +		rt721->scp_sdca_stat2 =3D 0;
> +		rt721->int_cnt =3D 0;
> +		rt721->imp_sensing_ongoing =3D false;
> +		rt721->imp_sensing_done =3D false;
> +
> +		/* Return any pending HIDTX ownership to the device. */
> +		rt_sdca_button_detect(rt721->regmap, RT721_SDCA_ENT_HID01,
> +			RT721_BUF_ADDR_HID1, RT721_SDCA_HID_ID);
> +
> +		dev_dbg(&rt721->slave->dev, "in %s disable\n", __func__);
>  	}
>  }

[Severity: Medium]
Is there a data race on jack_type, scp_sdca_stat1, scp_sdca_stat2, and
imp_sensing_ongoing between this else branch and
rt721_sdca_interrupt_callback()?

rt721_sdca_set_jack_detect() drops disable_irq_lock before calling
rt721_sdca_jack_init(), so SDCA interrupts remain enabled until
sdw_update_no_pm() clears the mask registers.  rt721_sdca_jack_init()
holds only calibrate_mutex, whereas rt721_sdca_interrupt_callback() holds
only disable_irq_lock while reading imp_sensing_ongoing and writing
scp_sdca_stat1, scp_sdca_stat2, and jack_type:

CPU0                              CPU1
rt721_sdca_jack_init()
  lock(&calibrate_mutex)
                                  rt721_sdca_interrupt_callback()
                                    lock(&disable_irq_lock)
                                    rt721->scp_sdca_stat1 =3D ret
  rt721->scp_sdca_stat1 =3D 0  <-- data race
  rt721->scp_sdca_stat2 =3D 0
                                    rt721->scp_sdca_stat2 =3D ret
                                    ... -> goto io_error

If an I/O error makes rt721_sdca_interrupt_callback() jump to io_error, it
also skips the !READ_ONCE(rt721->hs_jack) cleanup block, leaving stale
non-zero scp_sdca_stat1 or scp_sdca_stat2 values across card rebind.

> @@ -777,7 +815,12 @@ static int rt721_sdca_set_jack_detect(struct snd_soc=
_component *component,
>  	struct rt721_sdca_priv *rt721 =3D snd_soc_component_get_drvdata(compone=
nt);
>  	int ret;
> =20
> -	rt721->hs_jack =3D hs_jack;
> +	scoped_guard(mutex, &rt721->disable_irq_lock)
> +		WRITE_ONCE(rt721->hs_jack, hs_jack);
> +	if (!hs_jack) {
> +		cancel_delayed_work_sync(&rt721->jack_detect_work);
> +		cancel_delayed_work_sync(&rt721->jack_btn_check_work);
> +	}
> =20
>  	ret =3D pm_runtime_resume_and_get(component->dev);
>  	if (ret < 0) {

[Severity: Medium]
Should the software jack state fields be cleared unconditionally inside
the if (!hs_jack) block rather than only inside rt721_sdca_jack_init()?

If pm_runtime_resume_and_get() fails (for example with -ETIMEDOUT or
-EACCES), rt721_sdca_set_jack_detect() returns early and skips
rt721_sdca_jack_init(), leaving jack_type, scp_sdca_stat1, scp_sdca_stat2,
int_cnt, imp_sensing_ongoing, and imp_sensing_done stale.
rt721_sdca_jack_init() also does not reset last_real_JD.

When a card later rebinds on RT721_S with a headset already plugged in,
stale imp_sensing_done, last_real_JD, and jack_type cause
rt721_sdca_jack_detect_handler() to hit its settled-state early return and
omit snd_soc_jack_report() for the new hs_jack.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227020107.2583=
75-1-cnfourt@gmail.com?part=3D4
