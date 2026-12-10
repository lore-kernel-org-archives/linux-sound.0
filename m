Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895761;
	b=4iixSeMDl5U/j9+rt13Y9CZNCcFgjOec54VawejIxV3PP00FwJvRpwqy4xXulHTTNwWP
	 8SJCjFbPT9l6mGZqE4JdJ5brRkW3h2U32ARAhUeVeqaWt4rlTbrxBiF+wP8+KxBZR3I0X
	 BN9WV1GqUlSZsFtvRu6oIjJGOaoLQ7aPvEtf7POFbaE3WSjOCJBPtyUocNMAsmFsBcEuh
	 kqbEzjRz17DPcRXxwIfqOQGv6+mjunPNuw773Knlt+oPRSOaISQmHR3DmfFkr2umgQapl
	 zInBJBABAC2tjdg/6n29u502qu0V4Jnay/KPdZkncfMfZr9Sv+jpRwtW5E8BjeMT8nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895761;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xss1EPUb/aLGVPtMkwchEZhdqokHLZBNA5ah1Nc3RkY=;
	b=v470DrgVjyVR/2Uhz6BnpHBFvyZp08nCesx9H4sQhdJNOGD6KyKD68Y9VApigjfbDW4s
	 MzO/nxVgqNv5SThxQQciZ41Ht2Y/cz6li1+fuCpxgVyzJ4K7yt2oNiEt2Sg0ZbDAjtUiW
	 QeMH+r5NPRcKvNzLDEgn3KizSsMqfYYjlDT63FeYSo18JjmDhNXCRzKIE5hK85URaYN96
	 eTxZDv/gh0HXo4C679sXEoU5iVVhk0g39P8yxMMOSaga9AWm26+b8h4lwS04bN1DOWu0p
	 2viIQ1szC3YtfRwr7FF2dPzzYXt2Q4ItBSbWR7+XES/kbyJ2OPcOuSok6OsxCGHMSfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JmwYrXT/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EAB606A32F
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 09:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmwYrXT/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47791F00A11;
	Thu, 10 Dec 2026 09:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895760;
	bh=xss1EPUb/aLGVPtMkwchEZhdqokHLZBNA5ah1Nc3RkY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JmwYrXT/ZT7ZJX2HKTTVpXWJqSbkHTKkeEgTZKvvg2ZjlWBfzc+7TKY6kUx2bvPAy
	 fmo1Maffl7Y8eEkSU6s2Igm1VuNQUbtOqhIDaXVU0WY+gEkQclq1PJEnYglKBBhGfA
	 VMSFJtJGQO3P4wxrOXrgfqGZ+OTz0Jm30xFgK/QQ086UjUjvaK4xtklFe1WqZJrmOT
	 vaPFUxE9igWEMChDWHCFvAa1+E9iLaJoPWG35P8EauvZTECOhjungKF5isl3Hrcjyh
	 dnVrIiiDopIlTdhT2Gfsy7PUIpsWyHA3RcxfCpF5yRiZ1vwzchner6WeWvokDrayKX
	 aZ+kKaznfG94Q==
Message-ID: <sashiko-outbox-260707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] ASoC: codecs: factor Senary SDCA helpers out of
 sn624x
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianghua Wang" <qianghua.wang@senarytech.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210092349.796559-1-qianghua.wang@senarytech.com>
References: <20261210092349.796559-1-qianghua.wang@senarytech.com>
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
Date: Thu, 10 Dec 2026 09:42:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: senary: commit message contradicts SN624x runtime and
  Kconfig changes
- [Low] ASoC: senary-sdca: inconsistent exported API signatures and
  missing kernel-doc
--

commit 362dd24c7e738e6875aeae8e992f9c80ae22914b
Author: Qianghua Wang <qianghua.wang@senarytech.com>

ASoC: codecs: factor Senary SDCA helpers out of sn624x

This commit moves shared SDCA SoundWire helpers from sn624x-sdca-sdw.c
into a new senary-sdca-sdw-common module and switches the SN624x driver
to use them.

> Move shared SDCA SoundWire helpers (PDE/FU DAPM, IRQ mask/flush,
> DisCo MIC probe, ACPI init-table writes, regmap resume) into
> senary-sdca-sdw-common.c and switch the in-tree SN624x driver to
> use them. Intended no functional change for SN624x.
>
> Add snd-soc-senary-sdca-sdw-common (EXPORT_SYMBOL_GPL), selected by
> SND_SOC_SN624X_SDCA_SDW, matching the snd-soc-rt-sdw-common pattern.

[Severity: Low]
Does this commit actually preserve SN624x runtime behavior without
functional changes?

In senary_sdca_regmap_resume(), sdw_slave_wait_for_init() now runs
unconditionally when first_hw_init is set rather than only on
slave->unattach_request, and regcache_sync() failures now roll back
cache_only, mark the cache dirty, and propagate the error to callers.

In senary_sdca_irq_mask_all(), the SDW_SCP_SDCA_INTMASK1..4 writes are
now skipped unless slave->status is SDW_SLAVE_ATTACHED or
SDW_SLAVE_ALERT, while sn624x_sdca_sdca_irq_mask_all() still logs that
all SDCA sources were masked.

These behavioral changes could be split out or documented in the commit
message, and the debug log adjusted to match.  Also,
SND_SOC_RT_SDW_COMMON uses only default y/m rules without select,
whereas SND_SOC_SENARY_SDCA_SDW_COMMON combines both.

[ ... ]

> diff --git a/sound/soc/codecs/senary-sdca-sdw-common.h b/sound/soc/codecs=
/senary-sdca-sdw-common.h
> new file mode 100644
> index 0000000000000..63b36576b492e
> --- /dev/null
> +++ b/sound/soc/codecs/senary-sdca-sdw-common.h
> @@ -0,0 +1,67 @@

[ ... ]

> +int senary_sdca_flush_pending_irqs(struct sdw_slave *slave,
> +				   struct device *dev,
> +				   const char *log_prefix,
> +				   unsigned int *scp_stat1,
> +				   unsigned int *scp_stat2);
> +
> +int senary_sdca_dapm_pde_event(struct snd_soc_dapm_widget *w,
> +			       struct snd_kcontrol *kcontrol, int event,
> +			       unsigned int fun, unsigned int ent,
> +			       struct regmap *regmap,
> +			       const struct senary_sdca_pde_ps_cfg *cfg,
> +			       const char *log_prefix);
> +
> +int senary_sdca_fu_mute_event(struct snd_soc_dapm_widget *w,
> +			      struct snd_kcontrol *kcontrol, int event,
> +			      struct regmap *regmap,
> +			      unsigned int mute_l, unsigned int mute_r,
> +			      unsigned int vol_l, unsigned int vol_r,
> +			      unsigned int vol_val, bool unmute_on_pmu,
> +			      const struct senary_sdca_fu_dapm_cfg *fu,
> +			      const char *log_prefix);
> +
> +int senary_sdca_write_init_table(struct device *dev, struct regmap *regm=
ap,
> +				 struct sdca_function_data *fn,
> +				 const char *label, const char *log_prefix);
> +
> +int senary_sdca_regmap_resume(struct device *dev, struct sdw_slave *slav=
e,
> +			      struct regmap *regmap, bool first_hw_init,
> +			      unsigned int probe_timeout_ms,
> +			      const char *log_prefix);

[Severity: Low]
Can the exported helper signatures in senary-sdca-sdw-common be cleaned
up before more codec drivers depend on them?

senary_sdca_fu_mute_event() takes 12 positional arguments, including five
adjacent unsigned int parameters (mute_l, mute_r, vol_l, vol_r, vol_val)
that are easy to transpose silently; grouping them into a const struct
would avoid that.

Both senary_sdca_dapm_pde_event() and senary_sdca_fu_mute_event() take an
unused kcontrol parameter even though they cannot be used directly as
DAPM callbacks, and argument ordering is inconsistent across the module
(for example (slave, dev, log_prefix, ...) vs (dev, slave, ..., log_prefix)=
).

None of the eight EXPORT_SYMBOL_GPL helpers in senary-sdca-sdw-common.c
have kernel-doc comments describing return values, sleeping behavior, or
locking and runtime PM expectations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210092349.7965=
59-1-qianghua.wang@senarytech.com?part=3D1
