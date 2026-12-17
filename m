Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506278;
	b=zlojqPc+gJ7FaK18aiCoKnWoC25Ont0VvyBIK6jmhkfcTtBdnzxcJCg0w8yheazJ/xaA
	 SGxRXfA6gtceWjvMWc9v1FxKZFA7rIUxWxezuOQ6iPYtkUv0rsUoN6du4/FdM3PHuHsAa
	 PZqcjxZGByaOXODLKsdmL8Ryj41kOflgVbJmogmwNCL7zzZ7a+Wbiqpm8QBFpUHS6Ben9
	 C83t09QPOGHJY9+05adJpnadKCl6VdxqYwvtJVu411cogjdLbk6Jcp6pAyMb8rg8JN/Ii
	 np5fM+ciDSSfIO6qAWG/yXs4jUnpm5NgBmP5yRe6U3FivUcFqrdax9GVnDIr787Vjtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506278;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dMaAztss2li7BDc+LDFKO/l7qg+b/o5XxQBxcdmjXW8=;
	b=sa1lY94hBpa6TLh6G5XZgq61BOpSqq484MwGLv/Ro8j/B/xb50K1ghant9ecvzneyrhF
	 t6sOaTah8duaj7tVcTfxrYgbh8jxM4DkJ/bnnznd7GlDOzIXAODloklfovF1mvaZW9pYi
	 cgs58BLZRgW5aGr1UZEkZBnSXonegyHa/9PxwZUBKjciANwpCHPRe10/cfcOExAyTlVu1
	 /6dFH43GOb/o1WK90NQ0Ui99T5ykZcaBQwVJKvVTrEyImRl1Pt6c2nNlSdsfgIwxEgKTI
	 tFQNR6+dbMz6ihrCc6H9IT+3cQCy83CVIZekT4k7HhPawqyUx97I2sPwt8/VcrOZjEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MECe1LxU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C19606A336
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MECe1LxU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B13A1F01565;
	Thu, 17 Dec 2026 11:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506278;
	bh=dMaAztss2li7BDc+LDFKO/l7qg+b/o5XxQBxcdmjXW8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MECe1LxUbYFGLGDTXApjU5cYsgEyyefYk9DmHZ2T1SxXLa2PTST5G0RZFr8Z4XqaB
	 I7htBdPbg5D7ejz5HoNQA9wWlhjAozcddLQTtvAuCNW8YrSPr/3y1iyVEMMo3Ao7TQ
	 yut1lCWoU0oN4sebxqKiu40Og936cgd/K+cOzgpQE7h8kYGrEP3eP5GPuZJbTmIL+u
	 HbmdevCDqWRu4a6qtVFeY3VHhu+WR2Q2AJz5mdwxQ70zyfh9Nf6D5WYyqzdViX3Pu5
	 nSzC5ET9rvS3fL5EVYvkuG8KkyVSbHsyzL/Q1zHuMXlntfib8jc4gL6sVKiZzk8M+a
	 E/RtMmAhFFI2w==
Message-ID: <sashiko-outbox-275116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 08/23] soundwire: amd: fix missing wake interrupt
 for ACP6.3 in POWER_OFF suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-9-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-9-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:17:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soundwire: amd: amd_sdw_irq_thread() clears status after
  pm_request_resume()
--

commit c0e443965eff32023f7e0785e7819e5f8c3e929f
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: amd: fix missing wake interrupt for ACP6.3 in POWER_OFF suspend

This commit re-enables the SoundWire instance interrupt bit in
ACP_EXTERNAL_INTR_CNTL during POWER_OFF_MODE runtime suspend on ACP6.3
platforms when wake is enabled, so that wake events are delivered to the
CPU.

> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_mana=
ger.c
> index 429079fd0ab53..ff697440058ba 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c
> @@ -1467,6 +1467,13 @@ static int __maybe_unused amd_suspend_runtime(stru=
ct device *dev)
>  			ret =3D amd_sdw_host_wake_enable(amd_manager, true);
>  			if (ret)
>  				return ret;
> +		} else if ((amd_manager->acp_rev =3D=3D ACP63_PCI_REV_ID) &&
> +			   amd_manager->wake_en_mask) {
> +			mutex_lock(amd_manager->acp_sdw_lock);
> +			val =3D sdw_manager_reg_mask_array[amd_manager->instance];
> +			amd_updatel(amd_manager->acp_mmio,
> +				    ACP_EXTERNAL_INTR_CNTL(amd_manager->instance), val, val);
> +			mutex_unlock(amd_manager->acp_sdw_lock);
>  		}
>  		/*
>  		 * For ACP 7.0/7.1/7.2: disable OE only; keeper and schmen remain

[Severity: Medium]
Can routing ACP6.3 POWER_OFF_MODE wake interrupts through
amd_sdw_irq_thread() cause it to wipe out newly latched post-resume
peripheral status?

When AMD_SDW_WAKE_STAT_MASK is set, amd_sdw_process_wake_event() calls
pm_request_resume() before amd_sdw_irq_thread() clears
ACP_SW_STATE_CHANGE_STATUS_8TO11 and ACP_SW_STATE_CHANGE_STATUS_0TO7.
Nothing serializes amd_sdw_irq_thread() with amd_resume_runtime():

CPU0                                 CPU1
amd_sdw_irq_thread()
  amd_sdw_process_wake_event()
    pm_request_resume()
                                     amd_resume_runtime()
                                       amd_init_sdw_manager()
                                       amd_enable_sdw_interrupts()
                                       amd_enable_sdw_manager()
                                       <peripheral attaches / alerts,
                                        latches STATE_CHANGE_STATUS>
  writel(0, ..._STATUS_8TO11)
  writel(0, ..._STATUS_0TO7)         <-- wipes post-resume status

The trailing writes then clear the new status bits before the next
amd_sdw_irq_thread() reads them, which can drop peripheral re-enumeration
or alerts after resume.  Clearing the status registers before calling
pm_request_resume() would avoid wiping post-resume events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D8
