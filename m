Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248662;
	b=P92ismpGVsVRqIckEDl5Av+wiCCQMIsSLZaDoxJxPObP/nf8sq6rHgzvzGVE+S57JE1C
	 CB8ZpPmGmz9dSyo/lmR7YruCDupuk+vWL8MMZ8AWiALWWPnkUbRIBY02ucWzStCkdNBvl
	 yyMVjCAPTwHNEyxsozJ4c0K6e6HJ6idFSXkYZhdsCzzFLtdfv7jdEeJi8oVWdYOO6IqtC
	 rS7Rfdz68y+rH9bJY3+pKjv/XCfmt86/iWXt2vTbXUe9e3ICaO8RRl+H8SqohEr9EnnSt
	 v5joGQZoX9JYARcd1YyokgvbaPM/fGWedHcxWQI+vSvV08wFlyLozjA7jnAaTGnWSAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248662;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MrbZ1V5yf1f90qKQt3ih+5++eClVVQSB+LRNcHJDSeg=;
	b=ECmIO8nasT2M1vyuStQGhrWXfALzLh2hQHac2dKp6eUA0odd/XKX6ipHafIvmi5UdhUr
	 Cvkpa5Ju+5pFtE/pZmyr7PyjYOT/4MtvsN+Yf+4zqlAqXgK6SugrBOAqDzWbvD3KXPM7n
	 cojDDOa/1abuJi/KQbbnta5V0L0YQlaxHoNq9zsSzFbnGPJiFTMtpSzeqjQLA/FmS9AAH
	 ggvRrpF690xX/x+WuIzKz9H/cEtqgrR3t8k/mYaF9FejrelM5gBxwfbtn7gIM/Uv70l3P
	 Q6m4lvlP6ABAUfsG8N7AJ7U/qqJ5caH/x2zXA3eZM39swvtrorXi0XeSgAzGpfhbMKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/ZgRCg7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EC1606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/ZgRCg7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07E3B1F00936;
	Mon, 14 Dec 2026 11:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248662;
	bh=MrbZ1V5yf1f90qKQt3ih+5++eClVVQSB+LRNcHJDSeg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S/ZgRCg7V+Y6oaO0pV+qgc75SJI7I0bnFvdTR6o+GlbfziHUYv6oDVENkgYlHr7k4
	 i03fCMLjC+ZiJ5uzAKRXJ3j/C4iS6eEwtuQXEBZMWzlEnweqIEut1EOZjTcKXP/pBs
	 irf2S/Mw0T5sIfGenMuLS2jhba9FOcxuxUrAizCN1peexr9uoljqh1AKZP5VFekXMl
	 D4GtfgypRcZiqmY1raqJyZNJiXt4Knqprfr9bbM2iYwVVV8Xwe8LK7YzFQxRWyLoEb
	 lwURSz2b9IEglBofpjyTpyIyQ3SfFn5WLoT858EdixEu2hp6zXVtl0ciaqz8Jw4uYC
	 ynLFe+cdThEmQ==
Message-ID: <sashiko-outbox-268465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: codecs: wcd9378: defer SoundWire SCP init
 until attachment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ajay Kumar Nandam" <ajay.nandam@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214-b4-wcd9378-defer-scp-init-v2-v2-1-cae48890a012@oss.qualcomm.com>
References: <20261214-b4-wcd9378-defer-scp-init-v2-v2-1-cae48890a012@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 11:44:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: wcd9378: class_boot_work() races with deferred SCP init
  on warm probe
- [Medium] ASoC: wcd9378: failed SCP init in update_status() ignored
  with no retry
--

commit f82077b4f52a78188d2b58d8029f06d882e2ae08
Author: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

ASoC: codecs: wcd9378: defer SoundWire SCP init until attachment

This commit moves the one-shot TX PDM clock-divider and SDW_SCP_COMMIT
writes out of wcd9378_sdca_probe() into a new sdw_slave_ops.update_status
callback so that probe does not block on sdw_slave_wait_for_init().

> diff --git a/sound/soc/codecs/wcd9378-sdca.c b/sound/soc/codecs/wcd9378-s=
dca.c
> index efbbeb3dc721a..f4aa807d8dbf7 100644
> --- a/sound/soc/codecs/wcd9378-sdca.c
> +++ b/sound/soc/codecs/wcd9378-sdca.c

[ ... ]

> @@ -1012,24 +1019,11 @@ int wcd9378_sdca_probe(struct sdw_slave *slave,
>  		usleep_range(20, 30);
>  	}
> =20
> -	/* SCP writes below need the slave attached. */
> -	ret =3D sdw_slave_wait_for_init(slave, 5000);
> -	if (ret)
> -		return dev_err_probe(dev, ret,
> -				     "slave attach timeout: %d\n", ret);
> -
>  	/*
> -	 * TX PDM clock: bank-1 shadow + SCP_COMMIT.  SCP survives PDE
> -	 * cycles; one-shot before any port is enabled.
> +	 * SCP init moved to wcd9378_sdca_update_status(): when this driver
> +	 * binds before the controller starts the bus, waiting for attachment
> +	 * here would just time out.
>  	 */
> -	ret =3D sdw_write_no_pm(slave, WCD9378_SCP_HOST_CLK_DIV2_CTL_B1, 0x01);
> -	if (ret)
> -		return dev_err_probe(dev, ret,
> -				     "HOST_CLK_DIV2_CTL_B1: %d\n", ret);
> -
> -	ret =3D sdw_write_no_pm(slave, SDW_SCP_COMMIT, 0x02);
> -	if (ret)
> -		return dev_err_probe(dev, ret, "SCP_COMMIT: %d\n", ret);
> =20
>  	/* DT has no DisCo enumeration; seed the descriptor here. */
>  	if (!data->num_functions) {

[Severity: Medium]
Can class_boot_work() race ahead of wcd9378_sdca_scp_init() when the
peripheral is already attached before this driver binds?

wcd9378_sdca_probe() tail-calls sdca_class_probe(), which queues
class_boot_work() on system_long_wq before drv->probe() returns.  When the
peripheral has already attached (for example on a late module load or
deferred probe), slave->initialization_complete is already signaled:

CPU0                               kworker
sdw_bus_probe()
  wcd9378_sdca_probe()
    sdca_class_probe()
      queue_work(..., boot_work)
                                   class_boot_work()
                                     sdw_slave_wait_for_init()
                                     /* already complete */
  mutex_lock(&slave->sdw_dev_lock)
  read_prop() / sysfs_dpn_init()
                                     class_function_boot()
                                     devm_snd_soc_register_component()
                                       <-- runs before SCP init
  wcd9378_sdca_update_status()
    wcd9378_sdca_scp_init()

class_boot_work() never acquires slave->sdw_dev_lock, so it can write
wcd9378_sdca_init_table[] and register the ASoC component and DAIs before
wcd9378_sdca_scp_init() runs.  That allows TX PDM ports to be enabled
before the clock-divider and SDW_SCP_COMMIT writes complete.

[ ... ]

> +int wcd9378_sdca_update_status(struct sdw_slave *slave,
> +			       enum sdw_slave_status status)
> +{

[ ... ]

> +	ret =3D wcd9378_sdca_scp_init(slave);
> +	if (ret)
> +		return ret;
> +
> +	priv->scp_initialized =3D true;

[Severity: Medium]
If wcd9378_sdca_scp_init() fails transiently here, is there anything that
will actually retry it while the peripheral stays attached?

Both SoundWire core callers (sdw_bus_probe() and
sdw_handle_slave_status()) only log a negative return from update_status()
and still signal slave->initialization_complete, letting class_boot_work()
register the ASoC component and DAIs.

In steady state, qcom_swrm_irq_handler() skips unchanged status, and
clock-stop runtime resume in swrm_runtime_resume() does not call
update_status().  TX PDM capture then stays uninitialized until an alert
or detach/reattach, whereas previously a failed SCP write failed probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-wcd9378=
-defer-scp-init-v2-v2-1-cae48890a012@oss.qualcomm.com?part=3D1
