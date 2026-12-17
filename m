Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506722;
	b=OHZspIFmlXPFPmAnqmeB8gdOJZUYQcdUH/AS8cdn+YRvyTdMicF2d7fRyh62Uv+w0IcG
	 OYAwf+c75PCj7lB1jbrT212IvCsDg0eg9tggYZTeVxu5qI89WKrF4niQz5zG7oKdKKXXU
	 3o7+uQLxJsScNqvLjRwi2QZbDmqy6vk3ByS8x9EHeN6o6KPNUEA1Tivu+wvQfcUZFpQ+s
	 M1o08ynIeZNl0D1kBOGN3VTpNXCyyHQo0BbMn52/CxkDi2h9X61pcTIfpc4r2YTrCrxxV
	 Q/oiMoFIZzWGsFIrBP0cMx3rLXKEulsfU1sTdD7NNiC0aNWM2Fs1hpJhdZ/lNoPB4Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506722;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lVXB4ALDGCPJ1zU9WoFdEtGgn4G369wNmH5L0WWiiV4=;
	b=I3MzCpT+XCiR/XFs6K3uS1JZc3YtUGvpnu5T80XNLnbz//42SU+p2+DtwDzbznO5rCtL
	 BYV76XD1s9DA3pk97hmtiI6gYs13ELC61BMKpmsTRXoVHaQZEzAk3VDo+ho/a1tJSQ8Tn
	 USARmCU3U/xF2E5KEjn+UsJ+iycHzlxYjHRRdYz7eWrzS0fWYmd86WmbQdgmWsnTyaELj
	 DbMaCFIrpQYmiCAHRBfp3lPEA4gp82qYEWc/BOob7GsHkf5zEjycm9Gd4112xuz2q4hOD
	 BFOYre2ENywlUw6LMkc9VSYmmxMPOASOiLrXW1sICYsjB/DYhNANNxFtV5U36I+uSwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENtaTxlb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE39606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENtaTxlb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00E3C1F00936;
	Thu, 17 Dec 2026 11:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506722;
	bh=lVXB4ALDGCPJ1zU9WoFdEtGgn4G369wNmH5L0WWiiV4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ENtaTxlbDxNfeW5+nb4+UH21OFY89Vz97TTdFFr2P2pDG67DNWRHRUDJS4I4/D/j/
	 DbLD8k5GrI9ski0ydY21hPwp2C2qPXQVzm2ziPWQkzlPkghve0JeFxq4C7enF48Xzz
	 mu3f0I802TDtQKL6QZt7gnryKVwRaM8SO69DdeuD4gI5hvj9vUZztwF4CZIsE7dOwN
	 aC8dQsqBO6ZAjqclx9WpqMH3MSFTi2NqREwj7arU5eImj/ayr9+ZaI5SbopH2kdRpa
	 BCbEdqYIMsl+OxTMU5bdwQGGggh9MdAzIVTnMY4mFGMBUsZGaQC1C9cIV92VE/2J6f
	 ORDDeLlIyrwLA==
Message-ID: <sashiko-outbox-275134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 15/23] soundwire: amd: guard IRQ work with
 interrupt_enabled and clear STATUS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-16-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-16-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:25:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soundwire: amd: clearing STATUS_8TO11 in
  amd_suspend_runtime() drops wake events
--

commit e9834005d0464e6f77242c2a7ff74ef411378171
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: amd: guard IRQ work with interrupt_enabled and clear STATUS

This commit adds an interrupt_enabled flag to struct amd_sdw_manager to make
amd_sdw_irq_thread() return early while interrupts are being disabled, and
clears the state-change status registers before enabling or re-enabling
interrupt delivery.

> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_mana=
ger.c
> index 40257a8d5884f..f2f5eb440c0d0 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c

[ ... ]

> @@ -1482,6 +1521,9 @@ static int __maybe_unused amd_suspend_runtime(struc=
t device *dev)
>  				return ret;
>  		} else if ((amd_manager->acp_rev =3D=3D ACP63_PCI_REV_ID) &&
>  			   amd_manager->wake_en_mask) {
> +			writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_8TO11);
> +			writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_0TO7);
> +			WRITE_ONCE(amd_manager->interrupt_enabled, true);
>  			mutex_lock(amd_manager->acp_sdw_lock);
>  			val =3D sdw_manager_reg_mask_array[amd_manager->instance];
>  			amd_updatel(amd_manager->acp_mmio,

[Severity: Medium]
Can zeroing ACP_SW_STATE_CHANGE_STATUS_8TO11 here silently drop a pending
peripheral wake event?

Earlier on the AMD_SDW_POWER_OFF_MODE path, amd_sdw_clock_stop() enables
hardware wake detection as soon as the clock stops:

drivers/soundwire/amd_manager.c:amd_sdw_clock_stop() {
	...
	amd_manager->clk_stopped =3D true;
	if (amd_manager->wake_en_mask)
		writel(0x01, amd_manager->acp_mmio + ACP_SW_WAKE_EN(amd_manager->instance=
));
	...
}

Any in-band wake arriving between that write and this block latches
AMD_SDW_WAKE_STAT_MASK (BIT(16)) in ACP_SW_STATE_CHANGE_STATUS_8TO11 while
amd_deinit_sdw_manager() has ACP_EXTERNAL_INTR_CNTL masked (or while
amd_sdw_irq_thread() returns early because interrupt_enabled is false).

Writing 0x00 to ACP_SW_STATE_CHANGE_STATUS_8TO11 clears
AMD_SDW_WAKE_STAT_MASK before reopening ACP_EXTERNAL_INTR_CNTL, leaving
the manager runtime-suspended until another wake or host stream resumes it.

This also contradicts the commit message statement that hardware cannot
assert new status bits after amd_sdw_clock_stop() completes.

Checking AMD_SDW_WAKE_STAT_MASK before clearing
ACP_SW_STATE_CHANGE_STATUS_8TO11 (or clearing the status registers before
arming ACP_SW_WAKE_EN) would avoid losing the wake event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D15
