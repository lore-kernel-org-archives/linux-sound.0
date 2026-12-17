Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506367;
	b=Dg8kBKid5ydabf6CZfdtCodGjfNHN0STRfFQm5f/QRfysvCk0d/ZuhM6OJ/sPPaMw1z3
	 QOWyPpmGBAgtNWJJtK5bnLCPgBnGzTelWNyzR4UHtbUsqo+EuS9zlWgygQIXQB3hXzeHN
	 VjHZWeElS1WPiT5VzDf05Rd21qNxTtheyi5YHu12Ws+aCACkbU/wiIwbgJQ//8a0Usgn8
	 eFPXjd4GfXukbESRmmJ7rnziI5Sv4kAXzz0ZHUBHoS28L1h8GH7KfqsPY+ltFSo9cIG40
	 5GCvc6PWKSaLNwKRqnXQi/MgnsFp8wfTT8WhJB8hosCrv3s3UABC4674SFFbBd+emzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BtJaLCytF83zOgn/wX0UB8ykyeRzaiGOrmUoOA6bT9I=;
	b=AHlqPTik2defXpibHftklZmtqoP25isTUI/xV1ONtPar0XBbikGeV/Pnv4K0XkghSydm
	 m7rxqFMMg4KZ4qVpbWm7QNn2KYEAS2ACUnMHOjAvayHgnAnsfFD1bMsxWJmZYTygU98Cg
	 OwWjxQdoykgTfvOMmXG8hMDaOHZzCpdXiMwOKzba55aStQYWpLllw7El4TCWCV5E6sfOb
	 hFyloCF3+ZYTe1ccnwWipNaux2TXKCxBa4bcHvrLVivcDkx6OQrRbjTiy6eB34RzA4ksM
	 BDHf09z/X5juytYm+z0iOqxAWWY8xplgO0fHTZ9SY935IBxmH7wIdqN7JHdO62XbEcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHJXZZ+T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB30606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHJXZZ+T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5698F1F00936;
	Thu, 17 Dec 2026 11:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506367;
	bh=BtJaLCytF83zOgn/wX0UB8ykyeRzaiGOrmUoOA6bT9I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SHJXZZ+TdSeVkgsIZvXwzc8wTW1DQi5MaeE+42VxacuKKrflHZVL3hYJdqmx0TbWO
	 TZqjwhqr2FKlpyGBa7BI1jix7tumVzOou1LLOIEQ/ZQ1YXtKbCwOoUi8d5jb1LFKa0
	 RmpV3fWjUIfBtjMO2oyQQWElDH6Hcye/s4BL1tqQlQL9gX+fGHwc2PqPwmQ2e3z6Cn
	 6cJ7DQKT2P4VCbwCvI1YOXlKsm6Xk4mdcNMJBSfZDle+mQi1at+2d4BoaCa92Uhgvd
	 7W/9n52Fd8RPXjLPkCcAyLrTJ3Zo5XWxxvCjqQcZqHo+bXazJbQjFT5zRdv1wB/IrJ
	 EIAtPrXEhZiNQ==
Message-ID: <sashiko-outbox-275120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 05/23] soundwire: amd: fix missing wake interrupt
 and group wake-arming calls in runtime suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-6-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-6-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:19:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soundwire: amd: amd_sdw_wake_enable() ignores wake_en_mask
--

commit edd63d74b64beacbc9e6106791b98b1c9481a855
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: amd: fix missing wake interrupt and group wake-arming calls in r=
untime suspend

This commit moves amd_sdw_wake_enable() and amd_sdw_host_wake_enable()
after amd_deinit_sdw_manager() in the AMD_SDW_POWER_OFF_MODE path of
amd_suspend_runtime() so the interrupt-disable sequence does not clear
AMD_SDW_WAKE_INTR_MASK.

> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_mana=
ger.c
> index 971ddb69dd78e..75ad4b597d608 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c
> @@ -1454,18 +1454,18 @@ static int __maybe_unused amd_suspend_runtime(str=
uct device *dev)
>  		if (ret)
>  			return ret;
>  	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
> -		amd_sdw_wake_enable(amd_manager, true);
> -		if (amd_manager->acp_rev >=3D ACP70_PCI_REV_ID) {
> -			ret =3D amd_sdw_host_wake_enable(amd_manager, true);
> -			if (ret)
> -				return ret;
> -		}
>  		ret =3D amd_sdw_clock_stop(amd_manager);
>  		if (ret)
>  			return ret;
>  		ret =3D amd_deinit_sdw_manager(amd_manager);
>  		if (ret)
>  			return ret;
> +		amd_sdw_wake_enable(amd_manager, true);
> +		if (amd_manager->acp_rev >=3D ACP70_PCI_REV_ID) {
> +			ret =3D amd_sdw_host_wake_enable(amd_manager, true);
> +			if (ret)
> +				return ret;
> +		}

[Severity: Medium]
Should amd_sdw_wake_enable() check amd_manager->wake_en_mask before setting
AMD_SDW_WAKE_INTR_MASK?

Unlike amd_sdw_host_wake_enable(), amd_sdw_wake_enable() sets
AMD_SDW_WAKE_INTR_MASK unconditionally.  Previously, amd_deinit_sdw_manager=
()
cleared it afterwards, so moving the call here now leaves it armed in
AMD_SDW_POWER_OFF_MODE even when wake_en_mask is 0.

On dual-link ACP 7.x systems where only one link has wake enabled,
acp70_enable_interrupts() in sound/soc/amd/ps/ps-common.c enables host-wake
masks for both links if either ACP_SWx_WAKE_EN is set.  A wake signal on the
wake-disabled link can then cause spurious wakes and runtime resumes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D5
