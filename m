Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506161;
	b=vAIzJdrbB6qzrXKeGgEO1lZGm5/RgkKQEumAEM3fiHtPaWJxRR3Ei/Az7d/bI77c3wSR
	 wRZnwylbMbN3ykgR2OBKWDPdlUGT1DsfzZUdyWjAC3zbUqQhqw5vruEuEyoRu6gsXnQOS
	 qW2efvPaob6+uOCwTzXl5TQ/1lIaNb4Wfn1uaQtlDiPOCZKJBO0OG5/7hVCPE6IDJ0uOw
	 eqh7eyWIJUQkNPqF7F7ygOxCTgmrZBZ2rnw1tc2RrShhjWLR6S1+TfPI0REC2XJylNR9P
	 sVsQOhUtEbueanpfKVaAZMMgBQoJBDTfMy/9k2N0TYcQzkEixdEpNuwHnUJHOtFzSvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zvVEJ01nnISgiZynE3qnM7cu/h1JhXERUQe+pScMSIw=;
	b=Ps+0x/JpzadRfIjXvC1/F5DtWlP3sKsyG3pwOLoLXX2BOgENX6h7RdOmQMZYRHQGfXUy
	 T0yeu+DPoYqt/aXaJutBBuqdrG/QFj3Vxd231WhddZWKO+ESn21DFRU9tZycradpeEQ2w
	 YQcfnTrrNyuEEaZp9gf5BgPALvD1jQbAcrcbD1xdtNrufRruSR/6lHRowC/P7i18bIHVz
	 dLJP0oJYmlKpFHPOw/4uQ3BiJsb2MzREGmpcGJfIs1e1DRPcTyW6xWp9bV4enL/ICu6MR
	 QZ+enTaFruTim70KzD2JUZrEsJUzh3KG+BOt6YvepaxV8QkcLwuc8TQuD8Tb7X3bIYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IxuaADK/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC83606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxuaADK/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 784DA1F00936;
	Thu, 17 Dec 2026 11:16:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506160;
	bh=zvVEJ01nnISgiZynE3qnM7cu/h1JhXERUQe+pScMSIw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IxuaADK/5H4AYOUC37epRpKb/VkiiIdtvYBCWxoeMb+OvBLIQuiDbhFfRAxLqbbaZ
	 SFju4P7CGNbi3jVPB8f+Fykvcxx0HpKDFe8reIN0FP6fqSIDck9bN5qpr/gg2nOA5N
	 5m0M6ALL8x2BkG6yt7TVkT+FUkBXuR4dLEGafR/Uzv9MX+ZYUwkwSfmKnTyIZukPZW
	 4hrx3+uy6Y3Q8nDgKG1ff0qKyPCM2/atK4YXUGZiXOU+dnrMToo9B1uBxe/4hC0Aby
	 JWqJ8kqnaN+EElyhXHwZpJkQOK/QhxuVhE50tk7VjFsF7AXSCRLzV4rAxqryQiypZ+
	 B6Dar1mVhMnSg==
Message-ID: <sashiko-outbox-275112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 07/23] soundwire: amd: remove STATUS_8TO11 clear
 from amd_sdw_process_wake_event()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-8-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-8-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:16:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] soundwire: amd: wake fall-through races with async
  pm_request_resume()
- [Medium] soundwire: amd: tail status clear in amd_sdw_irq_thread()
  still drops events
--

commit 689584f737c09d60fe108be9e27a93f6b2ae94e5
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: amd: remove STATUS_8TO11 clear from amd_sdw_process_wake_event()

This commit removes the writel(0x00, ...) to ACP_SW_STATE_CHANGE_STATUS_8TO=
11
from amd_sdw_process_wake_event() so the register is only cleared at the end
of amd_sdw_irq_thread().

> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_mana=
ger.c
> index 2a4520b851809..429079fd0ab53 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c
> @@ -1093,7 +1093,6 @@ static void amd_sdw_process_wake_event(struct amd_s=
dw_manager *amd_manager)
>  	dev_dbg(amd_manager->dev, "SoundWire Wake event reported\n");
>  	pm_request_resume(amd_manager->dev);

[Severity: High]
Can the fall-through in amd_sdw_irq_thread() access the bus while the manag=
er
is still runtime-suspended or mid-resume?

pm_request_resume() queues amd_resume_runtime() asynchronously on pm_wq and
returns immediately.  When a wake interrupt coalesces with
AMD_SDW_PREQ_INTR_STAT or peripheral status bits, amd_sdw_irq_thread() falls
through before the manager exits clock stop or re-enables ACP_SW_EN:

CPU0 (amd_sdw_irq_thread)         CPU1 (pm_wq)
amd_sdw_process_wake_event()
  pm_request_resume()
amd_sdw_read_and_process_ping_status()
  amd_sdw_send_cmd_get_resp()     amd_resume_runtime()
    <-- bus stopped or resetting    amd_init_sdw_manager()

The ping command times out, corrupting amd_manager->status[] with
SDW_SLAVE_RESERVED (or silently dropping the update after commit "soundwire:
amd: fix SDW command timeout return value handling").  If peripheral status
bits are set instead, amd_sdw_work is scheduled immediately and its _no_pm
transfers and mask writes race with amd_resume_runtime().

Synchronizing the fall-through ping and amd_sdw_work with runtime resume
would ensure the manager is active before issuing bus transfers.

>  	writel(0x00, amd_manager->acp_mmio + ACP_SW_WAKE_EN(amd_manager->instan=
ce));
> -	writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_8TO11);
>  }

[Severity: Medium]
Does removing this write prevent losing status bits asserted before the tail
clear?

amd_sdw_irq_thread() snapshots ACP_SW_STATE_CHANGE_STATUS_8TO11 and
ACP_SW_STATE_CHANGE_STATUS_0TO7 at entry, runs amd_sdw_process_wake_event()
and any ping or status handling, and then unconditionally writes 0x00 to bo=
th
registers at the tail.

Any status bit asserted by hardware between the entry reads and the tail
writes, such as after pm_request_resume() re-enables the bus on pm_wq or
while amd_sdw_read_and_process_ping_status() polls for a response, is never
captured and is wiped before the next invocation reads the registers.

Clearing both status registers immediately after reading them (and clearing
ACP_SW_WAKE_EN before pm_request_resume()) would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D7
