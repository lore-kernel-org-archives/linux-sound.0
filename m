Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217904;
	b=pLqZibijNtIvsOPoO6jpbkKxBfyetX61/ztKyHA5hlwGOEsa6CPf0Tocee5tDYCQtXA3
	 Bvs8XmtTuL0niZCFMujAnYNinREKLNkcGU/GHs+zOrB+oqA90T+MLcadp0enX4VhApQpR
	 XvsUySe1kLppiTnsqIWX7v+YxpSZ7sD/lh7xooFsHd+XSbadqFCskhsKUacGAOuVQp4ue
	 OJoZtEJc2DL5yGckK4JxnCGmCuXWjeJTlwCsOK7yooeCUao0ROiGZ2WjKRWgKQh8NNkRy
	 xoBLZScZ6aiTUyMftAII6TjsiPypx7mov7G+ohPImHf11VaipkNAvLbU/eBfCkltvSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OGhw5qtLpS8bsTqXraAYfFG6vlygOxUbf8SZDQJUlX8=;
	b=2UTnetkQsJQ94z+G2/berJ6tf9KAx2PgmVymbgyvW5BO65eAA0qIe6MONqCCg7Oa5Idz
	 E/UwwV9Ea0qahUEcLDAm2pISrNUXIK1jIElbWP694fP+MOtBfpnN9142qAKEuUlZVvDvK
	 kcq+nDSgPM6YUYtDNn6JuR9zIIyaxVWg6OBV2Od3xu/VWc2N8PuR2H8Xjvy2YmqnOH7eu
	 gZsQ4PXJCyb3EjcH7+X+n+rKo+XyYiNXIZjzCqaC2+NuvFiVfcVi001n3ZYqQUEGDg3cU
	 qqpqJ8NFIQ/jmrEX/TQwt+0Nu/yNWPZzjAn1M7Yviffk1sXOFYKEPSB8+pW9KhEUFSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3WsTtCJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEE1606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3WsTtCJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBB211F00936;
	Mon, 14 Dec 2026 03:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217904;
	bh=OGhw5qtLpS8bsTqXraAYfFG6vlygOxUbf8SZDQJUlX8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l3WsTtCJ4I2/UMB2SzcZWHfmSDoCnrNTUdgoPyzLPMLbVKqFfo8dksuKi/xLO2DLh
	 1Mx1YqE5xxZICEVYSyR6BiOlSdJkh1hxfBRAY/S8RUoIBPVeeIIl+0XiL3KEkRw5cO
	 +6mSLnn1JLemeWgZjCJf83ThihsElK5XLUDvZVvJDD9384RSIS69FbZ2poNgOQoESG
	 zKXCAGFn+DczeYeuVRlBdpmPpOBd6PJ9CVxeQFx5iiMPbb4EBekw+fjD9icPukZzs3
	 kXrRVIL3jMlZNzu+VIoG2sTMOgjI/AV3dtiy8TKYzeWTQ17YYCxBuj0EhGhSxqFJI1
	 sHyY3i8J9eJYQ==
Message-ID: <sashiko-outbox-267726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] ASoC: codecs: factor Senary SDCA helpers out of
 sn624x
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianghua Wang" <qianghua.wang@senarytech.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214030020.4605-1-qianghua.wang@senarytech.com>
References: <20261214030020.4605-1-qianghua.wang@senarytech.com>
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
Date: Mon, 14 Dec 2026 03:11:43 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] ASoC: senary_sdca_irq_mask_all() ignores sdw_write_no_pm()
  errors
- [Low] ASoC: senary-sdca: false non-sleeping kernel-doc on IRQ helpers
- [Low] ASoC: senary-sdca: inverted first_hw_init polarity in kernel-doc
- [Low] ASoC: senary-sdca: wrong return and sleep doc on
  senary_sdca_fu_mute_event()
- [Low] ASoC: senary-sdca: hardcoded PS0/PS3 delays in
  senary_sdca_pde_request_ps()
- [Low] ASoC: senary_sdca_fu_mute_event() kernel-doc contradicts -ENODEV
  return
- [Low] ASoC: senary-sdca-sdw-common.{c,h} missing trailing newline at
  EOF
- [Low] ASoC: Senary DAPM helpers document card mutex instead of
  card->dapm_mutex
--

commit 20f63ab6f5fa231b13e9602a9bc680c667c43d1e
Author: Qianghua Wang <qianghua.wang@senarytech.com>

ASoC: codecs: factor Senary SDCA helpers out of sn624x

This commit moves shared SDCA SoundWire helpers out of sn624x-sdca-sdw.c
into a new snd-soc-senary-sdca-sdw-common module and switches the SN624x
driver to use them.

> diff --git a/sound/soc/codecs/senary-sdca-sdw-common.c b/sound/soc/codecs=
/senary-sdca-sdw-common.c
> new file mode 100644
> index 0000000000000..3cfce272fd74a
> --- /dev/null
> +++ b/sound/soc/codecs/senary-sdca-sdw-common.c
> @@ -0,0 +1,480 @@

[ ... ]

> +/**
> + * senary_sdca_irq_mask_all - Mask all SDCA SCP interrupt sources
> + * @slave: SoundWire slave
> + *
> + * Writes are skipped unless the slave is ATTACHED or ALERT (bus ready).
> + * Does not sleep; uses SoundWire no-PM accessors.
> + *
> + * Return: %true if INTMASK1..4 were cleared, %false if skipped.
> + */

[Severity: Low]
Can senary_sdca_irq_mask_all() and senary_sdca_flush_pending_irqs() both
sleep?  sdw_read_no_pm() and sdw_write_no_pm() only skip runtime PM;
they still go through sdw_transfer(), which acquires bus->msg_lock.
Documenting them as non-sleeping could mislead future codec drivers into
calling them from atomic context.

> +bool senary_sdca_irq_mask_all(struct sdw_slave *slave)
> +{
> +	if (!slave || !senary_sdca_slave_bus_ready(slave))
> +		return false;
> +
> +	sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK1, 0);
> +	sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK2, 0);
> +	sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK3, 0);
> +	sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK4, 0);
> +
> +	return true;
> +}

[Severity: Medium]
Should senary_sdca_irq_mask_all() check the return values of
sdw_write_no_pm()?  If a SoundWire transfer fails (for example after a
concurrent unattach or bus sync loss), the error is discarded and the
helper still returns true, leaving SDCA interrupt sources unmasked while
callers like sn624x_sdca_sdca_irq_mask_all() assume masking succeeded.

[ ... ]

> +static int senary_sdca_pde_request_ps(struct device *dev, struct regmap =
*regmap,
> +			       unsigned int fun, unsigned int ent,
> +			       unsigned int ps,
> +			       const struct senary_sdca_pde_ps_cfg *cfg,
> +			       const char *log_prefix)
> +{
> +	const struct sdca_pde_delay delays[] =3D {
> +		{ .from_ps =3D SDCA_PDE_PS0, .to_ps =3D SDCA_PDE_PS3,
> +		  .us =3D cfg->poll_budget_us },
> +		{ .from_ps =3D SDCA_PDE_PS3, .to_ps =3D SDCA_PDE_PS0,
> +		  .us =3D cfg->poll_budget_us },
> +		{ .from_ps =3D SDCA_PDE_PS1, .to_ps =3D SDCA_PDE_PS0,
> +		  .us =3D cfg->poll_budget_us },
> +		{ .from_ps =3D SDCA_PDE_PS2, .to_ps =3D SDCA_PDE_PS0,
> +		  .us =3D cfg->poll_budget_us },
> +		{ .from_ps =3D SDCA_PDE_PS0, .to_ps =3D SDCA_PDE_PS0,
> +		  .us =3D cfg->poll_budget_us },
> +		{ .from_ps =3D SDCA_PDE_PS3, .to_ps =3D SDCA_PDE_PS3,
> +		  .us =3D cfg->poll_budget_us },
> +	};

[Severity: Low]
Does this hardcoded delays[] table miss PS1/PS2 to PS3 transitions as
well as any non-PS0/PS3 states configured in cfg->ps_active or
cfg->ps_sleep?  sdca_asoc_pde_poll_actual_ps() requires an exact
(from_ps, to_ps) match and silently falls back to a 100 ms total timeout
otherwise, which can cause slow transitions to fail with -ETIMEDOUT.
Since all entries share cfg->poll_budget_us, a single entry using
{ .from_ps =3D from_ps, .to_ps =3D ps, .us =3D cfg->poll_budget_us } would
cover every transition.

[ ... ]

> + * Codec drivers wrap this in a widget callback that matches the DAPM pr=
ototype.
> + * May sleep when polling ACTUAL_PS. Called from DAPM with card mutex he=
ld.

[Severity: Low]
Is "card mutex" accurate here and in the senary_sdca_fu_mute_event()
kernel-doc?  dapm_power_widgets() runs with card->dapm_mutex held
(snd_soc_dapm_mutex_assert_held(card)), not card->mutex.

[ ... ]

> + * Zero @regs->mute_r or volume fields skip the corresponding writes. Er=
rors are
> + * logged with dev_warn; return value is always 0 for DAPM compatibility.
> + *
> + * May sleep on PRE_PMD (usleep_range). Called from DAPM with card mutex=
 held.

[Severity: Low]
Doesn't senary_sdca_fu_mute_event() also sleep on SND_SOC_DAPM_POST_PMU
because regmap_write() on a SoundWire regmap acquires bus->msg_lock?
The "return value is always 0" note here also contradicts the -ENODEV
return when regmap, regs, or fu is NULL.

> + *
> + * Return: Always 0.
> + */
> +int senary_sdca_fu_mute_event(struct snd_soc_dapm_widget *w, int event,
> +			      struct regmap *regmap,
> +			      const struct senary_sdca_fu_mute_regs *regs,
> +			      bool unmute_on_pmu,
> +			      const struct senary_sdca_fu_dapm_cfg *fu,
> +			      const char *log_prefix)
> +{
> +	struct snd_soc_component *component =3D
> +		snd_soc_dapm_to_component(w->dapm);
> +	struct device *dev =3D component->dev;
> +	int ret;
> +
> +	if (!regmap || !regs || !fu)
> +		return -ENODEV;

[Severity: Low]
Should the Return kernel-doc be updated to mention -ENODEV when regmap,
regs, or fu is NULL instead of stating "Always 0"?

[ ... ]

> + * @first_hw_init: Driver flag cleared after initial hardware setup
> + * @probe_timeout_ms: Timeout for sdw_slave_wait_for_init()
> + * @log_prefix: Short driver tag for dev_dbg
> + *
> + * No-op when @first_hw_init is false. Otherwise waits for slave re-init=
, leaves

[Severity: Low]
Is the @first_hw_init description inverted?  Both the next paragraph and
the early return on !first_hw_init expect the flag to be set (true)
after initial hardware setup, matching sn624x_sdca_io_init(); a future
driver following the parameter doc would silently skip regcache sync on
resume.

[ ... ]

> +MODULE_IMPORT_NS("SND_SOC_SDCA");
> \ No newline at end of file

[Severity: Low]
Both senary-sdca-sdw-common.c and senary-sdca-sdw-common.h are missing
a trailing newline at the end of the file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030020.4605=
-1-qianghua.wang@senarytech.com?part=3D1
