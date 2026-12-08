Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723109;
	b=a33aM8jQ3OHu67Lh+LBp76m57DJWZSl0bGLYduuwOXyAAbKYI2H0TVg0iKLU3z1NtAfq
	 LiF2088HY9IVxoMTtdoeq5sbJ9gDaIdjFDvpYj/jl9V2VpMoVp6uhfcPPPd2Yrv5c50Wr
	 eTcA2wy2jyIqYXcRcX6T+d76Zq6I48Okpi+Ew/ovQtPu3XGhp8BgofEeZJGC0gjNTFK8P
	 rJqdEAAGmwgkEhV/KEaDg5zTPRW2rCuJqCcW6uh2nv9B9pIRt7R4DSKsoETuW6gonWDD+
	 vaH6cfazrfkvCJm80NCZ4r3gBr+AAysG53eNi5cZvfpjogrBjJVRI9sQHEqhEaOZLcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3018eK3yb9qK2hHVEsHIVYWNctTrqFoRiZNyPdY/FEE=;
	b=qL2kVTWKlMrO3tt0m7Z2llQpfWRZETp1LZNiQ60AUIgZmSUEmZ69w5le+g/W9GcKoj6/
	 /VeHva3GPqVFHzB+vO1LmWMtu2+l/1k5APs0Jfjc4c/vwAiKaxirDN6s0dCxYYdJYYvZx
	 ryh3XHwt50ntIa4dCcMhSASuTCro0v03J15Am8xOvtQUxIxqmsYatP2AVXS6IDiZUq0TX
	 ecQMYcxDCt89hlZd1tk6lHvN0LF3TUSZRnR19C5Wb8pBgaYLEf/JmeAyJkPzkVtbVxfyQ
	 /sV2A+xZ3ZyXT+qTCUjq8KG/FQkp5Mtk5uM61Zy2g/PwK8F4RmPFZ8tDD4cY2AN5XPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZbQAlLo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86F5606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 09:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZbQAlLo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90BAD1F0092B;
	Tue,  8 Dec 2026 09:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723109;
	bh=3018eK3yb9qK2hHVEsHIVYWNctTrqFoRiZNyPdY/FEE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MZbQAlLoquLJ63ebMD4/Ya7Lldr01N8ZesOez/3vXR+JOY4geXvzBCW+E6G3YPzJm
	 u4C4bNz4pmgUUKtQULe8wqaOf0KIwwt0FvbpXIiQR2O1gaamuLoRmkyW2dgznftZyg
	 2Ixfx1qWxbq1DtYV0gU4RFP8rd3lXtMI3cNf/RgRbnIo5b5uYy8f4TtKqWHbFV/6JT
	 QCwJPZ8dM+ytKvay6N1hXU7JBNP/iJ2wtaJG3bwZuqu9xAvBZNTYjj8BYAMNZPxNUP
	 Hc9FEjbB5pzi/zonhBhx0Tp0/FBrQOgYIh4CDHg5PYN06nOMzOrYTzQ/eaKNGGZJNJ
	 dnR3zQJ5x0PkQ==
Message-ID: <sashiko-outbox-256121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/1] ASoC: codecs: factor Senary SDCA helpers out of
 sn624x
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianghua Wang" <qianghua.wang@senarytech.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208092132.764704-2-qianghua.wang@senarytech.com>
References: <20261208092132.764704-1-qianghua.wang@senarytech.com>
 <20261208092132.764704-2-qianghua.wang@senarytech.com>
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
Date: Tue, 08 Dec 2026 09:45:09 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ASoC: senary: regcache_cache_only not restored on
  regcache_sync() failure
- [Medium] ASoC: senary: senary_sdca_irq_mask_all() skips masking in
  SDW_SLAVE_ALERT
- [Medium] ASoC: senary-sdca: senary_sdca_pde_request_ps() skips
  REQUESTED_PS write
- [Medium] ASoC: senary: senary_sdca_regmap_resume() skips init wait
  when unattached
- [Low] ASoC: senary: dead code and non-shared linkage in
  senary-sdca-sdw-common
- [Low] ASoC: senary-sdca: senary_sdca_pm_recover() added as unused dead
  code
--

commit 33a0e1872fc02b19585c20c5542a802edf52fad6
Author: Qianghua Wang <qianghua.wang@senarytech.com>

ASoC: codecs: factor Senary SDCA helpers out of sn624x

This commit moves shared SDCA SoundWire helpers out of sn624x-sdca-sdw.c
into senary-sdca-sdw-common.c and switches the SN624x driver to use them,
linking the new object directly into snd-soc-sn624x-sdca.

> diff --git a/sound/soc/codecs/Makefile b/sound/soc/codecs/Makefile
> index a8a7fd6598c68..cd3371215294f 100644
> --- a/sound/soc/codecs/Makefile
> +++ b/sound/soc/codecs/Makefile
> @@ -308,7 +308,7 @@ snd-soc-sigmadsp-regmap-y :=3D sigmadsp-regmap.o
>  snd-soc-si476x-y :=3D si476x.o
>  snd-soc-sma1303-y :=3D sma1303.o
>  snd-soc-sma1307-y :=3D sma1307.o
> -snd-soc-sn624x-sdca-y :=3D sn624x-sdca-sdw.o
> +snd-soc-sn624x-sdca-y :=3D sn624x-sdca-sdw.o senary-sdca-sdw-common.o
>  snd-soc-spdif-tx-y :=3D spdif_transmitter.o
>  snd-soc-spdif-rx-y :=3D spdif_receiver.o
>  snd-soc-src4xxx-y :=3D src4xxx.o

[Severity: Low]
Will linking senary-sdca-sdw-common.o directly into snd-soc-sn624x-sdca-y
cause duplicate-symbol link errors once a second built-in Senary driver
shares it?  Sibling helpers in this Makefile (such as snd-soc-rt-sdw-common)
use a Kconfig-selected library module with EXPORT_SYMBOL_GPL() instead.

In addition, senary_sdca_slave_attached(), senary_sdca_slave_bus_ready(),
and senary_sdca_pde_request_ps() have no callers outside
senary-sdca-sdw-common.c and can be made static rather than declared in
senary-sdca-sdw-common.h.

> diff --git a/sound/soc/codecs/senary-sdca-sdw-common.c b/sound/soc/codecs=
/senary-sdca-sdw-common.c
> new file mode 100644
> index 0000000000000..750b5b9ac1905
> --- /dev/null
> +++ b/sound/soc/codecs/senary-sdca-sdw-common.c

[ ... ]

> +void senary_sdca_irq_mask_all(struct sdw_slave *slave)
> +{
> +	if (!slave || !senary_sdca_slave_attached(slave))
> +		return;
> +
> +	sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK1, 0);
> +	sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK2, 0);
> +	sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK3, 0);
> +	sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK4, 0);
> +}

[Severity: Medium]
Does senary_sdca_irq_mask_all() skip masking SDCA IRQs when slave->status
is SDW_SLAVE_ALERT?

sdw_handle_slave_alerts() leaves slave->status in SDW_SLAVE_ALERT until a
later ATTACHED update.  Because senary_sdca_slave_attached() rejects that
state, system suspend via sn624x_sdca_jack_irq_mask() silently skips all
four INTMASK writes, regressing pre-patch sn624x_sdca_sdca_irq_mask_all().

Checking senary_sdca_slave_bus_ready() here would cover SDW_SLAVE_ALERT.
Both status helpers also read slave->status without bus->bus_lock or
READ_ONCE() while sdw_modify_slave_status() updates it concurrently.

[ ... ]

> +	if (from_ps =3D=3D ps)
> +		return 0;
> +
> +	ret =3D regmap_write(regmap, req, ps);

[Severity: Medium]
Can this early return leave REQUESTED_PS out of sync with ACTUAL_PS and
the regmap cache?

sn624x_sdca_volatile_register() marks ACTUAL_PS volatile while
REQUESTED_PS is cached in REGCACHE_MAPLE.  If a prior PRE_PMD wrote
REQUESTED_PS =3D PS3 that has not finished transitioning yet (so ACTUAL_PS
still reads PS0), a following POST_PMU requesting PS0 returns early here.

Both hardware REQUESTED_PS and the cache then stay at PS3, letting the
domain power down while active and causing regcache_sync() to replay PS3.
This regresses pre-patch sn624x_pde_request_ps() and leaves the PS0->PS0
and PS3->PS3 entries in delays[] unreachable.

[ ... ]

> +void senary_sdca_pm_recover(struct device *dev, const char *log_prefix)
> +{
> +	int ret;
> +
> +	if (!pm_runtime_enabled(dev))
> +		return;
> +
> +	ret =3D pm_runtime_resume(dev);
> +	if (ret >=3D 0)
> +		return;
> +
> +	dev_dbg(dev, "%s: reset runtime PM after resume failed (%d)\n",
> +		log_prefix, ret);
> +	pm_runtime_dont_use_autosuspend(dev);
> +	pm_runtime_disable(dev);
> +	pm_runtime_set_suspended(dev);
> +	pm_runtime_use_autosuspend(dev);
> +	pm_runtime_enable(dev);
> +}

[Severity: Low]
senary_sdca_pm_recover() was not factored out of sn624x, is not mentioned
in the commit message, and has no in-tree callers.  It also enables
autosuspend unconditionally and ignores pm_runtime_set_suspended()'s
return value; consider dropping it until a caller is introduced.

[ ... ]

> +	if (slave->unattach_request) {
> +		ret =3D sdw_slave_wait_for_init(slave, probe_timeout_ms);
> +		if (ret)
> +			return ret;
> +		slave->unattach_request =3D 0;
> +	}
> +
> +	if (!senary_sdca_slave_bus_ready(slave))
> +		return -ENODEV;

[Severity: Medium]
Can this return -ENODEV prematurely when the peripheral is transiently
SDW_SLAVE_UNATTACHED with unattach_request =3D=3D 0?

After sync-loss or a peripheral self-reset, sdw_handle_slave_status()
transitions slave->status to SDW_SLAVE_UNATTACHED and reinitializes
initialization_complete without setting unattach_request.  Skipping
sdw_slave_wait_for_init() then hits the bus-ready check and fails resume.

On system resume, that regression aborts sn624x_sdca_dev_system_resume()
before syncing regcache, clearing disable_irq, and restarting jack
polling.

Calling sdw_slave_wait_for_init() unconditionally (as in
rt722_sdca_dev_resume()) avoids this, since commit 5677a551f458
("soundwire: Always wait for initialisation of unattached devices")
returns immediately when already attached and clears unattach_request.

> +	regcache_cache_only(regmap, false);
> +
> +	ret =3D regcache_sync(regmap);
> +	if (ret < 0)
> +		return ret;

[Severity: Medium]
Should this error path restore regcache_cache_only(regmap, true) and
regcache_mark_dirty(regmap) when regcache_sync() fails?

On runtime resume failure, rpm_resume() reverts the device to
RPM_SUSPENDED while regmap remains out of cache-only mode, so later
register accesses while suspended attempt live SoundWire I/O and registers
flushed before the error lose dirty tracking.

On system resume, propagating this error also causes
sn624x_sdca_dev_system_resume() to abort before clearing disable_irq and
restarting jack polling.  Restoring cache-only and dirty state here would
match rt722_sdca_dev_resume().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208092132.7647=
04-1-qianghua.wang@senarytech.com?part=3D1
