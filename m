Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621761;
	b=sKn8u5BUIpKLv4uuf7HEegfvmtcm6Oka33JiGuF6pthcTRYpvtJoHxzvYoYT9GxwQQLy
	 slrSC+CWj9Cs7nHZiNCnL1pCjuwmYVHW1S1G0ZMwuSyu1UAG4oyKlKFr2AZj69LdV1UsF
	 6rBn6Cc1SHDsvmwF9mi5tFc/4X9CFy//Kjwq5PkQPaCRGl/vk2GBKfhk405FkNE+1oLPL
	 wkNRH1kTcHhhb2ByMCjwRSg0oly6/pNpRKY4XffCLTUVUOWjC8SHEKw9rQ4dUZdnkFydz
	 DsWgZJQ9yEdqUg+1z2Dfzpp+ISVfeJSbLXI0wqxgr9Lua+BjwWRWfkpXkDLGtlTcWyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621761;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n2qnMFbqwBVAdAmn2FtRNl9mvvuDdKkmUQH9J4RJ7dc=;
	b=b/axVx9KfzStr/pRzaLXeBpjhvcY3nYb+8VUboyoZSPmayc149sW4/nZpFXgmO4fUqu3
	 gLxR7Th5HnqAJLY0EXpn64LR1qZUPtNuOrAMIpxGHMety37Ma2/N/bLPviY8d/6ATrU/D
	 1093fphShCqVCWu57Mwqbcrgd49+Cmo/6tB2lEi86uoSQlKWChBUSwDqtqe5+fciyTh6/
	 M1SRB7OmPsGRT1aRLBpcXTcXR4LmVK70GprL70UwqjUPAxpJGJ3z7NVKjPCODW8HfmBmz
	 Q4yGwTKEl1Jas/lwtnQ23GCNJkAcoFKMzo074B7gFCrUhtb/jgYl3LQ5B4uolxalGGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lw3oX4uu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A0D606A31F;
	Wed, 30 Dec 2026 09:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lw3oX4uu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7093C1F000D9;
	Wed, 30 Dec 2026 09:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621760;
	bh=n2qnMFbqwBVAdAmn2FtRNl9mvvuDdKkmUQH9J4RJ7dc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lw3oX4uuFNU0myGZJPTNnBBqqFfXYsxDA2o0MDF/cCDCrcFsVXDNdCtVorn0gePaf
	 /pSfnyKKH3DjmvIqss7Vcmrf8x7X1eu+Dky3Em1twnO0JOQJeAyc8HMS9sKHsYxRhI
	 lZIv1WBJn+UG3+feOAZru2yeTmSiqMnWqaIhVBJqtknHjoqOz2JNzZkbcMIV8si2PK
	 wgT0isBPBEnC2TbnxItU3x5JzFmjoCrXGsemeiFY5c3NIh3LxCVsU3Iyl+dNoX6WBr
	 kfmBwKs2QZj05+mtVNMAx8CE8W31/DIb+7IrbPCKHpYsDnkHwuepF7oTza4B5xrQ2E
	 tQtoo+wxw189Q==
Message-ID: <sashiko-outbox-292550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/1] ASoC: cs35l45: fix DSP boot sequence after
 firmware download
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <179862109227.17600.1832915570683272130@163.com>
References: <179862109125.17600.13250338500916123870@163.com>
 <179862109227.17600.1832915570683272130@163.com>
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
Date: Wed, 30 Dec 2026 09:09:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: cs35l45: cs35l45_dsp_preload_ev() skips pre_run,
  booted, regmap checks
- [Low] ASoC: cs35l45: missing Fixes trailer for DSP boot sequence bug
  fix
--

commit 246b85a4363decabd7d4a55dcb1552d0267604d9
Author: River Zhou <riverzhou2000@163.com>

> ASoC: cs35l45: fix DSP boot sequence after firmware download
>
> The protection DSP firmware is downloaded asynchronously by wm_adsp.
> PRE_PMU only queues the download work, and POST_PMU can run before the
> download has completed. It also starts the core without resetting it and
> without setting PM_REMAP. On the Lenovo Legion Y700 (SM8250), with two
> CS35L45 amplifiers, this leaves the DSP running from ROM: the first
> playback after boot fails with "Failed to set mailbox cmd 2 (status 1)"
> and the POST_PMU event fails with -42 (both amplifiers).
>
> Flush the wm_adsp download work before the core reset, then follow the
> vendor sequence: assert CORE_SOFT_RESET and set PM_REMAP in
> CCM_CORE_CONTROL before wm_adsp_event() starts the core. The vendor
> driver uses this sequence for the same firmware.
>
> Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
> 7.3.11 and the corresponding board support: both CS35L45 amplifiers load
> their protection firmware and playback works. Only the Y700 was tested;
> other CS35L45 boards were not available for regression testing.
>
> Signed-off-by: River Zhou <riverzhou2000@163.com>

[Severity: Low]
This fixes a DSP boot bug introduced when DSP support was added.  Should
this include:

  Fixes: 74b14e2850a3 ("ASoC: cs35l45: DSP Support")

[ ... ]

> diff --git a/sound/soc/codecs/cs35l45.c b/sound/soc/codecs/cs35l45.c
> index 95763e12dd855..7a6255b27930e 100644
> --- a/sound/soc/codecs/cs35l45.c
> +++ b/sound/soc/codecs/cs35l45.c
> @@ -130,9 +130,25 @@ static int cs35l45_dsp_preload_ev(struct snd_soc_dap=
m_widget *w,
>  		if (cs35l45->dsp.cs_dsp.running)
>  			return 0;
> =20
> +		/*
> +		 * PRE_PMU only queued the firmware download through wm_adsp;
> +		 * make sure it has completed before resetting the DSP core.
> +		 */
> +		flush_work(&cs35l45->dsp.boot_work);
> +
>  		regmap_set_bits(cs35l45->regmap, CS35L45_PWRMGT_CTL,
>  				   CS35L45_MEM_RDY_MASK);
> =20
> +		/*
> +		 * Match the vendor boot sequence: reset the DSP core, then keep
> +		 * it stopped with PM_REMAP set before wm_adsp_event() starts it.
> +		 * Without PM_REMAP the core can run the ROM instead of the loaded
> +		 * protection firmware, so the first mailbox command fails.
> +		 */
> +		regmap_write(cs35l45->regmap, CS35L45_DSP1_CORE_SOFT_RESET, 1);
> +		regmap_write(cs35l45->regmap, CS35L45_DSP1_CCM_CORE_CONTROL,
> +			     CS35L45_CCM_PM_REMAP_MASK);
> +
>  		return wm_adsp_event(w, kcontrol, event);

[Severity: Medium]
Should this setup live in a wm_adsp pre_run callback instead of flushing
dsp.boot_work directly in cs35l45_dsp_preload_ev()?

wm_adsp_boot_work() discards the return value of wm_adsp_power_up(), so
flush_work() completing does not mean firmware loaded or cs_dsp.booted is
true.  If firmware loading fails, these writes still latch MEM_RDY and
PM_REMAP in hardware before cs_dsp_run() aborts with -EIO, and
cs_dsp_halo_stop_core() does not clear them.

The return values of regmap_set_bits() and both regmap_write() calls are
also ignored.  If a bus error prevents setting PM_REMAP, wm_adsp_event()
still starts the DSP core without it.

Registering a dsp->pre_run callback in cs35l45_dsp_init() (like
cs48l32_dsp_pre_run()) to do these writes and return regmap errors avoids
touching private boot_work, runs under dsp->pwr_lock only when dsp->booted
is true, and aborts cs_dsp_run() before starting the core on failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179862109227.17600.=
1832915570683272130@163.com?part=3D1
