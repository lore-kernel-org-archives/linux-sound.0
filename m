Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506644;
	b=Oe791fDzzrDyV4hGKhaPToe6JdRzXOB3kZJl+gyXeBIh26V5l93otzI+41y7Tfnhzjsf
	 jx9DwJrVFyehlrwEBbUEP0Jf8AQKWV5p6Dq/REZMcxyiFP6xE4wdicB+jcRSQIhkEvsis
	 grV1FJQE78XE0lDWeLYqqNNJ3dEooUlWbwPu/FgT04rYluZRRMQNwYoKxOo6MxBRJcRz4
	 XR0L8RiooD097Qg5UWoMkqf4aP1AsByM8/joklyGGmDtYJHNBydHXDfdNRp0c/d46iMMH
	 3izunVsMxwEQrh7OaTrp0RtruSaCnuOIFED6oaZykGDxiWMiI6G6V7t6YfngA6OxxXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6U1HsY2fz4/IDN2v+S/0EiWGb8U5UoVFOjPoJLjFCXw=;
	b=359gVL0LnkdWcYTY9ZOF1uhTp5eJwJruc0/UcS7y2Kdx4y3magYv9r15qx408jfmEg31
	 X9uUc2deGGxdwNC+9hIP+db6uCW7jpUXNLqjlEkL+eK4/AbEKmsLjWD/Zpo2N4fupdFmA
	 fOlhkZH8esrMkQIIUjNjQFzXc8uxmjum4t5JIpeR7ErQSD7k4YtaUWKwPfRXLcJmsgLio
	 TDznx6lbP7fV1W6MPoTyRU11ueVDuP/uZ6BfQ9E3ub+6SytjkvbzIpZPINydASZ9iy0EM
	 ahWFhqgjV9cbnyXzl2n8LJNKa3BomtQNhVrmJXKDLopTFFVc3ZcH49d8eanbrPctBJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N96Lcu89;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06850606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N96Lcu89
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 055641F00936;
	Thu, 17 Dec 2026 11:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506643;
	bh=6U1HsY2fz4/IDN2v+S/0EiWGb8U5UoVFOjPoJLjFCXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N96Lcu89pXVTxh8FDxFNXrINtwWmxVqcJVyxG6b/sa7EF7yvJpRXD1iK4WZCay8eP
	 PD3xHqfRiD/ismh9mJPOHYhaRz8bj0b80uSZwFqN66Zi4fAQBbrrTCVhtqmIwlNrPZ
	 jKXQPcs1jMd5AuKQeVay1x00BrtzJXt/2hZyo6Z8yxhA0k60P1xuVhhxa8Yw0sJ2it
	 iIBy0TJta1ZXp9Tk9ys7Jx3+iZnxWbSKtBFTu1nkQAln3M0ixbcHlIhgOkhLeCCEtU
	 yC6h4TOa1iJqidpsNKo++UwGv5uih841hVW/9tLJemU/FcbQz7YAio8AjIk/BLE2fP
	 oyPqdotx/sNPg==
Message-ID: <sashiko-outbox-275128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 06/23] soundwire: amd: fix IRQ thread dropping
 STATUS_0TO7 on simultaneous wake
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-7-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-7-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:24:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soundwire: amd: amd_sdw_irq_thread() wipes post-wake
  STATUS_0TO7/8TO11 bits
- [Medium] soundwire: amd: wake fallthrough wipes STATUS_0TO7 after
  pm_request_resume()
--

commit 449e8df54980e3d006090208f36c3a1884bdfcc4
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: amd: fix IRQ thread dropping STATUS_0TO7 on simultaneous wake

This commit removes the early return after amd_sdw_process_wake_event()
in amd_sdw_irq_thread() and clears AMD_SDW_WAKE_STAT_MASK from the local
status_change_8to11 variable so any simultaneous slave status bits are
still processed.

> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_mana=
ger.c
> index 75ad4b597d608..2a4520b851809 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c
> @@ -1110,8 +1110,11 @@ static void amd_sdw_irq_thread(struct work_struct =
*work)
> =20
>  	dev_dbg(amd_manager->dev, "[SDW%d] SDW INT: 0to7=3D0x%x, 8to11=3D0x%x\n=
",
>  		amd_manager->instance, status_change_0to7, status_change_8to11);
> -	if (status_change_8to11 & AMD_SDW_WAKE_STAT_MASK)
> -		return amd_sdw_process_wake_event(amd_manager);
> +
> +	if (status_change_8to11 & AMD_SDW_WAKE_STAT_MASK) {
> +		amd_sdw_process_wake_event(amd_manager);
> +		status_change_8to11 &=3D ~AMD_SDW_WAKE_STAT_MASK;
> +	}
> =20
>  	if (status_change_8to11 & AMD_SDW_PREQ_INTR_STAT) {
>  		amd_sdw_read_and_process_ping_status(amd_manager);

[Severity: Medium]
Can falling through after amd_sdw_process_wake_event() wipe newly latched
post-resume bits in ACP_SW_STATE_CHANGE_STATUS_0TO7 and
ACP_SW_STATE_CHANGE_STATUS_8TO11?

amd_sdw_process_wake_event() queues amd_resume_runtime() asynchronously
on pm_wq via pm_request_resume(), while amd_sdw_irq_thread() continues on
system_wq and unconditionally zeroes both status registers at its tail:

drivers/soundwire/amd_manager.c:amd_sdw_irq_thread() {
    ...
	if (status_change_8to11 || status_change_0to7)
		schedule_work(&amd_manager->amd_sdw_work);
	writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_8TO11);
	writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_0TO7);
}

Because system_wq and pm_wq are not serialized, amd_resume_runtime() can
restart the bus and hardware can latch peripheral attach or alert bits
before amd_sdw_irq_thread() reaches those trailing writes (especially if
amd_sdw_read_and_process_ping_status() blocks on bus.msg_lock).  Those
writes then discard the new events before the re-queued work item reads
them, causing missed jack-detection alerts or Device 0 re-enumeration.

Note that commit "soundwire: amd: remove STATUS_8TO11 clear from
amd_sdw_process_wake_event()" removes the duplicate clear inside
amd_sdw_process_wake_event(), but the trailing clears in
amd_sdw_irq_thread() remain.  Clearing the status registers right after
reading them, before queuing pm_request_resume(), and skipping registers
whose snapshot was zero would avoid losing post-wake events.

[Severity: Medium]
On a wake-only interrupt from runtime suspend, does removing the early
return introduce a race that clears ACP_SW_STATE_CHANGE_STATUS_0TO7 after
the bus clock has already resumed?

Previously, amd_sdw_irq_thread() returned immediately on wake and never
wrote ACP_SW_STATE_CHANGE_STATUS_0TO7.  Now it falls through and writes
0x00 to ACP_SW_STATE_CHANGE_STATUS_0TO7 even when status_change_0to7 was
zero:

CPU0 (system_wq)                    CPU1 (pm_wq)
amd_sdw_irq_thread()
  read STATUS_8TO11 (wake)
  read STATUS_0TO7 (0)
  amd_sdw_process_wake_event()
    pm_request_resume()
                                    amd_resume_runtime()
                                      amd_sdw_clock_stop_exit()
                                        write AMD_SDW_CLK_RESUME_REQ
                                        <peripheral latches STATUS_0TO7>
                                        <IRQ queues amd_sdw_irq_thread>
  writel(0x00, STATUS_0TO7)         <-- wipes post-resume status

Because writing 0x00 clears the whole register rather than write-1-to-
clear, a waking peripheral's alert or re-attachment (such as headset jack
detection) is silently lost before the next run of amd_sdw_irq_thread()
can read it.  Deferring pm_request_resume() until after the status
registers are cleared would prevent this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D6
