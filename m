Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611721;
	b=TWucxKmalQIfUS2B4aPSTgjlwOwRI/+FE02a/VwT+HJz/ZsonTp9iWecMJS1M7VbkaPJ
	 IBNMh7s3UxSLAT0MeBcAHQB719w+ILv+CcPLREh66GLppDAAcYsbs5AAT/ZsTU9RNYDVA
	 wrOQ+eeVg9AhMWVfaqhYYyqMQszkCk2rqokKIqoX/88Na5EucvvHtPpAaosD8v+sgKsQ0
	 CE4T8ZJ9QePMBm39OzC9bRP1hquo9AHAErhL8hwJvhq6SZcMnw2XoG0jUQchOGyKe6sUZ
	 PMH0UWKU6kwlWUtgiF0jHR0FPIlur5dOcFhl0GoFu7NaXftuQAzMXNLQGhOJozHWJsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611721;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ms79pFMOgIPn8Sf9d6068VxehXjlz5F0hM91O2Qy1LE=;
	b=Tt+tNglMnmzqkmCWLSCDQm3Th06HkDqsVUtR3EFKBb3TSEgTUzxhl5WrQmdMlEwQB3JG
	 J1DverXI4H3q+ncCicWTLnIKulupqXvUWdM0LA6G8QdXvCbNPsO8lBcAl9fBQdxlvhd4I
	 zBRKF5jccHkQMC56B/6b1xxKVX5lCnoGPc+gmLNkAxciCq5BjQARlRyCqvSt0MwOWfXFe
	 hMgOjOZDhf09KLq11bFbOWv7gEHVEv3zCKUo1pWQJwpoZuNuwLUA8wReDatY7B/ai5yuu
	 Kh2ttKa1m55ZoKuopPwni5I3zwG7fQht2iXgBdiUm1i5yb5yvZr3O/5jRlQKZ2+Ljaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSCIih1o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F4A606A335
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 06:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSCIih1o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53C9F1F000D9;
	Wed, 30 Dec 2026 06:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798611721;
	bh=ms79pFMOgIPn8Sf9d6068VxehXjlz5F0hM91O2Qy1LE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PSCIih1ozvN2apl0q9wZC34nrpDSIV+rFHlZ22EZgsXcSn0gZVF88nauYqwoGUaI2
	 qfBYxui8ZChJ0uOyG1aLZDOabQlyt1wmE2IDadtuTsODvFw0jVQZCiEKZAL+qr+fck
	 LEsvpsGo1RDpqF3tB0OMu/BKf80aTtBRkx2IVK6HNWFR3XmpqXIg7dBYLt+bwW2ZZj
	 G0/tGKLUMSauH1ZVEwb/E2uWVGzDWNAcgy6waw6fk6arkMDT80VLXXhmkL7RS/UA8S
	 x6gCRddmwS3NZYiM9eYwhPL1UxA6e+AdpwTCuY6fMqzMNijuCsnQ+rcfhJ8yLn1ryB
	 l4g2JiBlVZ2fg==
Message-ID: <sashiko-outbox-292340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/5] ASoC: rt711-sdca: clear jack on card teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gris Ge" <cnfourt@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261230055803.9701-3-cnfourt@gmail.com>
References: <20261230055803.9701-1-cnfourt@gmail.com>
 <20261230055803.9701-2-cnfourt@gmail.com>
 <20261230055803.9701-3-cnfourt@gmail.com>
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
Date: Wed, 30 Dec 2026 06:22:00 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ASoC: rt711-sdca: deadlock holding disable_irq_lock in jack
  work handlers
- [Medium] ASoC: rt711-sdca: race with jack teardown leaves SDCA INTMASK
  enabled
- [Medium] ASoC: rt711-sdca: hs_jack and component->jack desync on
  resume or bind errors
- [Low] ASoC: rt711-sdca: data race on scp_sdca_stat2 in interrupt
  callback
- [Low] ASoC: rt711-sdca: commit message misstates
  asoc_sdw_rt_sdca_jack_exit() role
--

commit dd8ac59841fbb8c1232b70e85dda6757d77b6658
Author: Gris Ge <cnfourt@gmail.com>

ASoC: rt711-sdca: clear jack on card teardown

This commit clears the rt711-sdca jack pointer, cancels its delayed jack
work, disables hardware SDCA jack/button interrupts, and releases HIDTX
ownership on card teardown.  It serializes jack state updates with
disable_irq_lock, adds a component .remove fallback, and switches the
codec mutexes and runtime PM enablement to devm helpers.

> A card is also torn down when any of its component drivers is unbound,
> not just when the machine driver is removed. That path bypasses
> `asoc_sdw_rt_sdca_jack_exit()`, so the codec keeps a pointer to the freed
> jack.

[Severity: Low]
Is this description of asoc_sdw_rt_sdca_jack_exit() accurate?

asoc_sdw_rt_sdca_jack_exit() only removes the realtek,jd-src software node
and drops ctx->headset_codec_dev with put_device(); it never detaches or
clears rt711->hs_jack.  Before this series, the codec retained the stale
jack pointer on machine-driver removal as well.

> diff --git a/sound/soc/codecs/rt711-sdca-sdw.c b/sound/soc/codecs/rt711-s=
dca-sdw.c
> index bb8bd42d31c3a..0877da6f6937a 100644
> --- a/sound/soc/codecs/rt711-sdca-sdw.c
> +++ b/sound/soc/codecs/rt711-sdca-sdw.c
> @@ -147,17 +147,20 @@ static int rt711_sdca_update_status(struct sdw_slav=
e *slave,
>  		rt711->hw_init =3D false;
> =20
>  	if (status =3D=3D SDW_SLAVE_ATTACHED) {
> -		if (rt711->hs_jack) {
> -			/*
> -			 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
> -			 * if the device attached again, we will need to set the setting back.
> -			 * It could avoid losing the jack detection interrupt.
> -			 * This also could sync with the cache value as the rt711_sdca_jack_i=
nit set.
> -			 */
> -			sdw_write_no_pm(rt711->slave, SDW_SCP_SDCA_INTMASK1,
> -				SDW_SCP_SDCA_INTMASK_SDCA_0);
> -			sdw_write_no_pm(rt711->slave, SDW_SCP_SDCA_INTMASK2,
> -				SDW_SCP_SDCA_INTMASK_SDCA_8);
> +		scoped_guard(mutex, &rt711->disable_irq_lock) {
> +			if (READ_ONCE(rt711->hs_jack)) {
> +				/*
> +				 * Due to the SCP_SDCA_INTMASK will be cleared by any
> +				 * reset, and then if the device attached again, we will
> +				 * need to set the setting back. It could avoid losing the
> +				 * jack detection interrupt. This also could sync with the
> +				 * cache value as the rt711_sdca_jack_init set.
> +				 */
> +				sdw_write_no_pm(rt711->slave, SDW_SCP_SDCA_INTMASK1,
> +					SDW_SCP_SDCA_INTMASK_SDCA_0);
> +				sdw_write_no_pm(rt711->slave, SDW_SCP_SDCA_INTMASK2,
> +					SDW_SCP_SDCA_INTMASK_SDCA_8);
> +			}
>  		}
>  	}

[Severity: Medium]
Can a concurrent card teardown leave SDW_SCP_SDCA_INTMASK1 and
SDW_SCP_SDCA_INTMASK2 armed in hardware after hs_jack is cleared?

If the card binds before the first attach, rt711_sdca_update_status()
writes both masks while rt711->first_hw_init is still false and then
sleeps inside rt711_sdca_calibration():

CPU0 (SDW attach)                    CPU1 (card teardown)
rt711_sdca_update_status()
  lock(&disable_irq_lock)
  if (rt711->hs_jack)
    write SDCA_INTMASK1/2
  unlock(&disable_irq_lock)
  rt711_sdca_io_init()
    rt711_sdca_calibration()
                                     rt711_sdca_set_jack_detect(NULL)
                                       lock(&disable_irq_lock)
                                       rt711->hs_jack =3D NULL
                                       unlock(&disable_irq_lock)
                                       ...
                                       lock(&disable_irq_lock)
                                       if (!rt711->first_hw_init)
                                         return 0;
                                       unlock(&disable_irq_lock)
    lock(&disable_irq_lock)
    rt711->first_hw_init =3D true
    init_jack =3D rt711->hs_jack
    unlock(&disable_irq_lock)
    if (init_jack)  <-- false, INTMASK1/2 stay enabled

rt711_sdca_reset() does not clear the SoundWire SCP interrupt masks, so
both masks stay enabled with no card bound, causing spurious SDCA alerts
and bus wakeups until the next bind or suspend.  Checking first_hw_init
before writing the masks here, or masking them in rt711_sdca_io_init()
when init_jack is false, would close this race.

[ ... ]

> @@ -327,15 +330,21 @@ static int rt711_sdca_interrupt_callback(struct sdw=
_slave *slave,
>  			"%s scp_sdca_stat1=3D0x%x, scp_sdca_stat2=3D0x%x\n", __func__,
>  			rt711->scp_sdca_stat1, rt711->scp_sdca_stat2);
> =20
> -	if (status->sdca_cascade && !rt711->disable_irq)
> +	if (status->sdca_cascade && READ_ONCE(rt711->hs_jack) &&
> +	    !rt711->disable_irq)
>  		mod_delayed_work(system_power_efficient_wq,
>  			&rt711->jack_detect_work, msecs_to_jiffies(30));
> =20
> +	if (!READ_ONCE(rt711->hs_jack))
> +		rt711_sdca_clear_jack_state(rt711);
> +
>  	mutex_unlock(&rt711->disable_irq_lock);
> =20
>  	return 0;
> =20
>  io_error:
> +	if (!READ_ONCE(rt711->hs_jack))
> +		rt711_sdca_clear_jack_state(rt711);
>  	mutex_unlock(&rt711->disable_irq_lock);
>  	pr_err_ratelimited("IO error in %s, ret %d\n", __func__, ret);
>  	return ret;

[Severity: Low]
Does clearing rt711->scp_sdca_stat2 under disable_irq_lock introduce a
data race with the unlocked read earlier in
rt711_sdca_interrupt_callback()?

sound/soc/codecs/rt711-sdca-sdw.c:rt711_sdca_interrupt_callback() {
...
	if (cancel_delayed_work_sync(&rt711->jack_detect_work)) {
		...
		if (rt711->scp_sdca_stat2)
			scp_sdca_stat2 =3D rt711->scp_sdca_stat2;
	}
...
}

rt711_sdca_set_jack_detect() and rt711_sdca_jack_init() now zero
rt711->scp_sdca_stat2 under disable_irq_lock without holding
slave->sdw_dev_lock, while this read runs before disable_irq_lock is
acquired.  If card teardown and rebind complete before disable_irq_lock is
taken, the stale bit is ORed back into rt711->scp_sdca_stat2 and triggers
a spurious button check on the newly bound jack.

[ ... ]

> diff --git a/sound/soc/codecs/rt711-sdca.c b/sound/soc/codecs/rt711-sdca.c
> index 54a3fd0a4e8df..2801f00a01e15 100644
> --- a/sound/soc/codecs/rt711-sdca.c
> +++ b/sound/soc/codecs/rt711-sdca.c
> @@ -314,12 +314,17 @@ static void rt711_sdca_jack_detect_handler(struct w=
ork_struct *work)
>  {
>  	struct rt711_sdca_priv *rt711 =3D
>  		container_of(work, struct rt711_sdca_priv, jack_detect_work.work);
> +	struct snd_soc_jack *hs_jack;
>  	int btn_type =3D 0, ret;
> =20
> -	if (!rt711->hs_jack)
> +	guard(mutex)(&rt711->disable_irq_lock);
> +
> +	hs_jack =3D READ_ONCE(rt711->hs_jack);
> +	if (!hs_jack)
>  		return;
> =20
> -	if (!snd_soc_card_is_instantiated(rt711->component->card))
> +	if (!rt711->component->card ||
> +	    !snd_soc_card_is_instantiated(rt711->component->card))
>  		return;

[Severity: High]
Can holding disable_irq_lock across snd_soc_jack_report() in
rt711_sdca_jack_detect_handler() and rt711_sdca_btn_check_handler()
deadlock with DAPM runtime PM resume?

snd_soc_jack_report() calls snd_soc_dapm_sync() under card->dapm_mutex.
When DAPM brings rt711 out of SND_SOC_BIAS_OFF, dapm_power_widgets()
waits synchronously on an async worker running dapm_pre_sequence_async(),
which calls pm_runtime_get_sync() -> rt711_sdca_dev_resume():

CPU0 (jack_detect_work)           CPU1 (DAPM async worker)
----                              ----
lock(&rt711->disable_irq_lock)
snd_soc_jack_report()
  snd_soc_dapm_sync()
    lock(&card->dapm_mutex)
      dapm_power_widgets()
        wait for async work
                                  dapm_pre_sequence_async()
                                    pm_runtime_get_sync()
                                      rt711_sdca_dev_resume()
                                        lock(&rt711->disable_irq_lock)

 *** DEADLOCK ***

This also forms an ABBA deadlock with any concurrent DAPM power-up holding
card->dapm_mutex when !slave->unattach_request.

When slave->unattach_request is non-zero, rt711_sdca_dev_resume() instead
waits up to 5000 ms in sdw_slave_wait_for_init() while
rt711_sdca_update_status() and rt711_sdca_jack_init() block on
disable_irq_lock, failing resume with -ETIMEDOUT and leaving both regmaps
cache-only.

Holding disable_irq_lock across card-wide DAPM sequencing and the 200 ms
button-check poll also blocks sdw_handle_slave_status(), stalling alerts
and re-attach handling for every other peripheral on the same SoundWire
link.

[ ... ]

> @@ -538,11 +573,22 @@ static int rt711_sdca_set_jack_detect(struct snd_so=
c_component *component,
>  	struct rt711_sdca_priv *rt711 =3D snd_soc_component_get_drvdata(compone=
nt);
>  	int ret;
> =20
> -	rt711->hs_jack =3D hs_jack;
> +	scoped_guard(mutex, &rt711->disable_irq_lock) {
> +		WRITE_ONCE(rt711->hs_jack, hs_jack);
> +		if (!hs_jack)
> +			rt711_sdca_clear_jack_state(rt711);
> +	}
> +	if (!hs_jack) {
> +		cancel_delayed_work_sync(&rt711->jack_detect_work);
> +		cancel_delayed_work_sync(&rt711->jack_btn_check_work);
> +		scoped_guard(mutex, &rt711->disable_irq_lock)
> +			rt711_sdca_clear_jack_state(rt711);
> +	}
> =20
>  	/* we can only resume if the device was initialized at least once */
> -	if (!rt711->first_hw_init)
> -		return 0;
> +	scoped_guard(mutex, &rt711->disable_irq_lock)
> +		if (!rt711->first_hw_init)
> +			return 0;
> =20
>  	ret =3D pm_runtime_resume_and_get(component->dev);
>  	if (ret < 0) {

[ ... ]

> @@ -563,6 +609,17 @@ static int rt711_sdca_set_jack_detect(struct snd_soc=
_component *component,
>  	return 0;
>  }
> =20
> +/*
> + * The jack belongs to the card but this component can outlive it: the c=
ard is
> + * torn down when any of its component drivers is unbound. Drop the card=
-owned
> + * jack pointer and drain the delayed jack work before the card, its DAPM
> + * context and the snd_jack it owns are freed.
> + */
> +static void rt711_sdca_component_remove(struct snd_soc_component *compon=
ent)
> +{
> +	rt711_sdca_set_jack_detect(component, NULL, NULL);
> +}

[Severity: Medium]
Can rt711->hs_jack and component->jack get out of sync on runtime PM
resume or card bind failures?

snd_soc_component_set_jack() only updates component->jack when .set_jack
returns 0.  If pm_runtime_resume_and_get() fails while attaching a jack,
rt711_sdca_set_jack_detect() returns the error without rolling back
rt711->hs_jack, so component->jack stays NULL and snd_soc_card_unbind()
skips jack_cleanup_on_unbind (for example when a caller ignores the error,
as simple_util_init_aux_jacks() does).

On detach (hs_jack =3D=3D NULL), returning a resume error after clearing
rt711->hs_jack leaves component->jack dangling and causes
rt711_sdca_component_remove() to repeat the failing resume.

Calling rt711_sdca_set_jack_detect() directly from
rt711_sdca_component_remove() instead of snd_soc_component_set_jack() also
leaves component->jack dangling when snd_soc_card_bind() fails after jack
setup, and repeats resume and rt711_sdca_jack_init() on normal teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230055803.9701=
-1-cnfourt@gmail.com?part=3D2
