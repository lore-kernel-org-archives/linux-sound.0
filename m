Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506284;
	b=0jHmdfcwwBBl2yGIRhn94D7SgDjuHB4qiZ7g3a1pN1qH8u5xsGMX+1wuHva558LQ+Ndh
	 wh7Gs4VFYdKyezdomKP24Y8tZKkqpC60x1sFfbikd9LzvM6XrPKc2t9Q71/5FtlQvnYYF
	 PzGUkQIMpI24tmadJilzcavcbPkreYypY68hgr/VjhHHDD4pIOih+BMzEKgUdmmrtsqFt
	 hbghWFYKQkblBOHZozRtE4LTXhWuEC+zN8/SzkIJts3bxPiqtlHnlS3AB6x02nHyfFaSD
	 KtrHEMsAc2LtLGonCo134+P+grAAIb/kxC/5ij7EGksIHxAhpBemIYcYUvjLk9n//ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506284;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u91MfYtB3Cvw/43wV+oxh4HOIshYMqLNaSMT7kxNs8k=;
	b=1MWtu1PsxBUNzeV4KfeAGSDxex5P8tUfM6H1Yg4JifyYULpBB8dfP08SHvFwilc8n9Qy
	 fRW8AT9xyHePfE51NwJ6Gg9Eox02VEt63GKoMgglIosXVtANx+GBuAj43TorDlC8Nz7Iw
	 s1juu/Dzm1arADfUuUwCrNYp/3ZxFRfSy9WO4V4buemylrpgViEu1Q61l7cV8FkO566d4
	 uQlUaNYjkeQjbtBQzkNqXwOc9C2JQcfV8TBEWG+nLeIeli831eu4ROpdJIT+TxQuQjq9X
	 Rnui75D6G/CxeO9tKIWN7KgR3ZmKC5L+hxHnLB6jHpHmQcAV2L2uMZVOFjS5CAcg4Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw7izyah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378BC606A334
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw7izyah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00FAF1F00936;
	Thu, 17 Dec 2026 11:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506284;
	bh=u91MfYtB3Cvw/43wV+oxh4HOIshYMqLNaSMT7kxNs8k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pw7izyahhT0916vKoiMIdtWDCwC3KepGD2Be2srGfn4s4vv2WsHrrlDSe4N7ur1lU
	 4ntFuf/gtJMmCavs1ZQOUVSDIx/ajScMnZzSVWswK7/hNIGvOtz68ZSE+hMAoBYa7O
	 pHz2RDxYoSjeSJLNzU+eZ3mCzyxBddmlzm/7RGIGWrJp1x7I6mrfmOw/WD0D/H9Zk/
	 FNPLXwi6Mx7AcGsqWa6XcVrVTtjXNQmPHL/ZbnEv/0VG5hEPcXE+mytfnMhG2g38Mv
	 Jk+I6YT5uq6eFFEZF8GM2msvXqhd+bbZD0raMQud+QkhqR7nj/Q51EY2u4aC0Q3zJc
	 4Idz9rSmPt5SQ==
Message-ID: <sashiko-outbox-275117@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 10/23] soundwire: amd: cache ping slave status to
 avoid spurious disconnect on timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-11-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-11-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:18:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] soundwire: amd: read_ping_status() ignores clk_stopped and
  masks timeouts
- [Medium] soundwire: amd: ping_slave_stat goes stale on non-PREQ
  state-change IRQs
- [Medium] soundwire: amd: ping_slave_stat not cleared on POWER_OFF_MODE
  suspend
--

commit 6f0fc487e4263da8c54e0bb793af129ebba43095
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: amd: cache ping slave status to avoid spurious disconnect on tim=
eout

This commit adds ping_slave_stat to struct amd_sdw_manager to cache the
last successful ping response and return it on timeout in
amd_sdw_read_ping_status(), resetting the cache in probe and
AMD_SDW_POWER_OFF_MODE resume.

> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_mana=
ger.c
> index bce2ec36a8c8e..2a0a5b896ebc5 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c
> @@ -549,6 +549,9 @@ static void amd_sdw_read_and_process_ping_status(stru=
ct amd_sdw_manager *amd_man
>  		mutex_unlock(&amd_manager->bus.msg_lock);
>  		return;
>  	}
> +	amd_manager->ping_slave_stat =3D
> +		FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_0_3, response) |
> +		(FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_4_11, response) << 8);
>  	mutex_unlock(&amd_manager->bus.msg_lock);
>  	amd_sdw_process_ping_status(response, amd_manager);
>  }

[Severity: Medium]
Can ping_slave_stat go stale when a peripheral detaches via a non-PREQ
state-change interrupt?

In amd_sdw_irq_thread(), interrupts without AMD_SDW_PREQ_INTR_STAT take
the else branch and call amd_sdw_update_slave_status(), which updates
amd_manager->status[] without updating ping_slave_stat.

If a codec later times out in sdw_slave_wait_for_init() and a ping also
times out, amd_sdw_read_ping_status() returns the stale attached bits
and suppresses the disconnect warning in sdw_show_ping_status().

> @@ -560,11 +563,12 @@ static u32 amd_sdw_read_ping_status(struct sdw_bus =
*bus)
>  	u32 slave_stat;
> =20
>  	if (amd_sdw_send_cmd_get_resp(amd_manager, 0, 0, &response))
> -		return 0;
> +		return amd_manager->ping_slave_stat =3D=3D U32_MAX ? 0 : amd_manager->=
ping_slave_stat;
>  	/* slave status from ping response */
>  	slave_stat =3D FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_0_3, response);
>  	slave_stat |=3D FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_4_11, response) << 8;
>  	dev_dbg(amd_manager->dev, "slave_stat:0x%x\n", slave_stat);
> +	amd_manager->ping_slave_stat =3D slave_stat;
>  	return slave_stat;
>  }

[Severity: Medium]
As reported by Pierre-Louis Bossart on v3 [1], doesn't falling back to
ping_slave_stat on any timeout mask genuine active-bus failures in
sdw_show_ping_status()?

When amd_manager->clk_stopped is false and the manager or link is
wedged, returning stale cached bits makes sdw_show_ping_status() report
attached peripherals instead of the disconnect warning.

When amd_manager->clk_stopped is true, such as after
amd_sdw_clock_stop_exit() fails and returns 0, calling
amd_sdw_send_cmd_get_resp() writes the immediate command registers to a
clock-stopped controller and stalls for AMD_SDW_TIMEOUT.

That also leaves a pending ping latched in hardware that can assert
AMD_SDW_IMM_RES_VALID when the clock restarts, pushing the next command
through the bad-state recovery path.

Checking amd_manager->clk_stopped before issuing the command, and only
using the cache when the clock is stopped, would avoid both problems.

[ ... ]

> @@ -1534,6 +1539,17 @@ static int __maybe_unused amd_resume_runtime(struc=
t device *dev)
>  			amd_sdw_oe_ctrl(amd_manager, true);
>  		}
>  		writel(0x00, amd_manager->acp_mmio + ACP_SW_WAKE_EN(amd_manager->insta=
nce));
> +		/*
> +		 * POWER_OFF_MODE tears the bus down completely; invalidate the
> +		 * cached ping status before any failable step so that a
> +		 * partially-failed resume leaves the first post-resume ping
> +		 * timeout returning 0 rather than stale pre-suspend data.
> +		 * CLK_STOP_MODE leaves peripherals attached, so the cache
> +		 * remains valid there.
> +		 */
> +		mutex_lock(&amd_manager->bus.msg_lock);
> +		amd_manager->ping_slave_stat =3D U32_MAX;
> +		mutex_unlock(&amd_manager->bus.msg_lock);
>  		if (amd_manager->acp_rev >=3D ACP70_PCI_REV_ID) {
>  			ret =3D amd_sdw_host_wake_enable(amd_manager, false);
>  			if (ret)

[Severity: Medium]
Should ping_slave_stat be invalidated during AMD_SDW_POWER_OFF_MODE
suspend rather than only on resume?

If amd_suspend_runtime() fails after amd_deinit_sdw_manager() tears down
the bus (for example if amd_sdw_set_device_state() returns an error),
the PM core keeps the device in RPM_ACTIVE, so amd_resume_runtime()
never runs and ping_slave_stat remains permanently stale.

Even on a successful power-off suspend, ping_slave_stat stays stale
until resume because sdw_show_ping_status() does not take a runtime PM
reference on bus->dev.  Clearing ping_slave_stat under bus.msg_lock when
tearing down the bus in suspend would cover both cases.

[1] https://lore.kernel.org/r/94e1b390-903c-4a34-bd9e-9c128b6c1622@linux.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D10
