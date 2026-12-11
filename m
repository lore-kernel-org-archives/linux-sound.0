Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986756;
	b=pRK0rHMKw30QNymo4X6dZzv93dBjjA7KZ4yEcrlR9NPSPEfHQKuiIAwP5vPQt56vzul6
	 eMmNcCTL80+wDKqnvCLmSGQn18CwhWyWgdM+HeJq2BSb61ViItE/qg4j0b3O9WJPi+pur
	 V60AlZBwesczhEhD5dMbE4k6429ylQRIenhxXh+dPpM5T2ZX4XUVvhcPlq9Ar3tXf6YlJ
	 ZrT8Axm1jkkNzCtC3QQl+74k0VCPdCJ4HgKflxJExdsQ3mgAnpZA9CNXhsr4vcq9kSZxl
	 ECroqbtxBEPFyVcwl4r+dNUm9A5bC01lKhq3ONFui2t9d3y4it5CmcwmmvvUjOmG9cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986756;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pQGWgXFdQQknJa8SIEdGrJZq7u12DGS4AecsXDgYcsU=;
	b=JaIMPJmiXlBp0l0QfrFS0bkPPvOUGHwSMXoJsMyGgRPOHCyKUuU7cGhrwuJqIBxrlgpD
	 em3ez495dKnoJQKCVnExykPbGpJjbSLvjwBAHVQv2eXgMJL43SjtifxEsxEH+4hd6meMr
	 x6vpPniYWSlT7kS9HPHd5Jryk/e0wpy/X0h6EENQPYcyv1YRmgg+M0vUSdUotqZEL5Q/c
	 3sKgmVp0M5TqdF9g3F0JAtsG7sROZTTkL6BOq4F8mBdi5hd4HTzUmQANgGPSos22NHeyL
	 WlcK0M5ZnBV02kZHowxT2PLlccfp+VAm7qn6ZAwYtlfjIcPW1tIQ4f94eCewcqANLSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TALaHaCX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E55606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 10:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TALaHaCX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 918CC1F0092B;
	Fri, 11 Dec 2026 10:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986755;
	bh=pQGWgXFdQQknJa8SIEdGrJZq7u12DGS4AecsXDgYcsU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TALaHaCXNNXE7QJ59DwWr/OIV8OVYXyYj5QecUrJcRmUqPPJ98U10DKRmtlGsmZ/X
	 eH/oCHMmnAoW5yQpyhrBQYTIkShGEcsTCppcnovZ1r4sBV6Dg7F9ijTN07cV3DBIk0
	 3oUeT6VvGxGBBR73DxFGLGeBr4CUhVUnLMgQvL1L6rUD4UoivWMuELYgFw21597KPw
	 oz8KT0IJ5Vgwii3F0GTJxiRdwCj8LRJwnovNpy2Pw0oHXhP6PQMwdnitFtanh8IKO6
	 jYdssxJi++XF6s0mve/Iw1Xqa+IpaOth3/5M3XwmzFevAJ6VBMYZIoePbJOpGP5cLT
	 kwLThjTMs07xw==
Message-ID: <sashiko-outbox-263191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/12] soundwire: mediatek: add slave status and
 interrupt handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211092750.47819-4-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
 <20261211092750.47819-4-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 10:59:15 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] soundwire: mediatek: IRQ race queues status_work after
  cancel_work_sync()
- [High] soundwire: mediatek: unlocked MCP_INTMASK RMW race across IRQ
  contexts
- [Medium] soundwire: mediatek: wrong mask-clear order in
  mtk_sdw_enable_irq()
- [Medium] soundwire: mediatek: MCP_INT_RXWL enabled despite polled
  command path
- [Low] soundwire: mediatek: duplicate Cadence MCP IRQ and status
  handling
- [Low] soundwire: mediatek: unratelimited dev_warn() in
  mtk_sdw_core_irq()
--

commit 7d126d32bd94a9d8ac1d526ca8c7ac1d20d0b992
Author: Trevor Wu <trevor.wu@mediatek.com>

soundwire: mediatek: add slave status and interrupt handling

This commit adds interrupt enable/disable helpers, the slave status update
work item, data port interrupt handling, and the controller interrupt
handler for the MediaTek SoundWire driver.

> diff --git a/drivers/soundwire/mediatek/mtk-sdw-core.c b/drivers/soundwir=
e/mediatek/mtk-sdw-core.c
> index 5702cd5158179..e61004e3f925f 100644
> --- a/drivers/soundwire/mediatek/mtk-sdw-core.c
> +++ b/drivers/soundwire/mediatek/mtk-sdw-core.c

[ ... ]

> @@ -381,6 +396,187 @@ const struct sdw_master_ops mtk_sdw_core_ops =3D {
>  	.set_bus_conf     =3D mtk_sdw_set_bus_conf,
>  };
> =20
> +static void mtk_sdw_enable_master_irq(struct mtk_sdw_core *core, bool en=
able)
> +{
> +	u32 mask =3D MCP_INT_MST_ERR_MASK;
> +
> +	core_updatel(core, MCP_INTMASK, mask, enable ? mask : 0);
> +}

[Severity: Medium]
Should MCP_INT_MST_ERR_MASK unmask MCP_INT_RXWL when command transfers are
polled?

core_send_cmd() polls MCP_STAT_RX_NE in process context and pops
MCP_COMMAND(0), while mtk_sdw_core_irq() only logs and clears MCP_INT_RXWL
without draining the RX FIFO.  If the hardware default watermark triggers
during a polled transfer, this generates spurious hard interrupts and can
trigger an interrupt storm starving core_send_cmd() until timeout if the
interrupt re-asserts while the FIFO remains non-empty.

Also, mtk_sdw_core_irq() checks MCP_INT_CMD_ERR even though it is not
included in MCP_INT_MST_ERR_MASK.  Removing MCP_INT_RXWL from
MCP_INT_MST_ERR_MASK avoids the spurious watermark interrupts.

> +void mtk_sdw_enable_irq(struct mtk_sdw_core *core, bool enable)
> +{
> +	u32 stat;
> +
> +	if (enable) {
> +		/* Clear slave status latched while the interrupts were off */
> +		stat =3D core_readl(core, MCP_SLAVEINTSTAT0);
> +		core_writel(core, MCP_SLAVEINTSTAT0, stat);
> +		stat =3D core_readl(core, MCP_SLAVEINTSTAT1);
> +		core_writel(core, MCP_SLAVEINTSTAT1, stat);
> +
> +		core_writel(core, MCP_SLAVEINTMASK0, MCP_SLAVE_INTMASK0_MASK);
> +		core_writel(core, MCP_SLAVEINTMASK1, MCP_SLAVE_INTMASK1_MASK);
> +	} else {
> +		core_writel(core, MCP_SLAVEINTMASK0, 0);
> +		core_writel(core, MCP_SLAVEINTMASK1, 0);
> +	}
> +
> +	mtk_sdw_enable_slave_irq(core, enable);
> +
> +	mtk_sdw_enable_master_irq(core, enable);
> +
> +	core->interrupt_enabled =3D enable;
> +
> +	if (!enable)
> +		cancel_work_sync(&core->status_work);
> +
> +	core_updatel(core, MCP_INTMASK, MCP_INT_IRQ, enable ? MCP_INT_IRQ : 0);
> +}

[Severity: High]
Can an in-flight mtk_sdw_core_irq() queue status_work after
cancel_work_sync() has already returned?

On disable, mtk_sdw_enable_irq() clears core->interrupt_enabled and calls
cancel_work_sync(&core->status_work) while MCP_INT_IRQ is still enabled
and without locking or synchronizing against mtk_sdw_core_irq():

CPU0                                CPU1
                                    mtk_sdw_core_irq()
                                      if (core->interrupt_enabled) // true
mtk_sdw_enable_irq(core, false)
  core->interrupt_enabled =3D false
  cancel_work_sync(...)
  ...
  sdw_bus_master_delete(&core->bus)
  devm_kfree(mst)
                                      schedule_work(&core->status_work)
                                    mtk_sdw_slave_status_work()
                                      core_writel(...)  <-- use-after-free

During device unbind or probe error unwind, this leads to a use-after-free
of core and &core->bus (as well as unclocked or unmapped MMIO accesses)
when status_work runs.  Mask MCP_INT_IRQ and synchronize with in-flight
handlers via synchronize_irq() or an IRQ-safe spinlock before calling
cancel_work_sync(&core->status_work).

> +void mtk_sdw_enable_slave_irq(struct mtk_sdw_core *core, bool enable)
> +{
> +	core_updatel(core, MCP_INTMASK, MCP_INT_SLV_MASK,
> +		     enable ? MCP_INT_SLV_MASK : 0);
> +}

[Severity: High]
Can unlocked read-modify-write updates to MCP_INTMASK lose mask bits
across IRQ, workqueue, and process contexts?

core_updatel() reads and writes MCP_INTMASK without a lock or local IRQ
masking, while mtk_sdw_core_irq(), mtk_sdw_slave_status_work(), and
mtk_sdw_enable_irq() all update MCP_INTMASK concurrently:

mtk_sdw_slave_status_work()
  mtk_sdw_enable_slave_irq(core, true)
    tmp =3D core_readl(core, MCP_INTMASK)
    <hardirq>
      mtk_sdw_core_irq()
        mtk_sdw_enable_slave_irq(core, false)  // clears MCP_INT_SLV_MASK
        schedule_work(&core->status_work)
        clearstat &=3D ~MCP_INT_SLV_MASK         // leaves slave status set
    core_writel(core, MCP_INTMASK, tmp | MCP_INT_SLV_MASK)
                                               // <-- hard IRQ storm

Because MCP_INT_SLV_MASK is left set in MCP_INTSTAT for status_work to
clear, restoring the mask bit re-triggers the hard IRQ immediately.  The
same race against mtk_sdw_enable_irq(core, false) can also restore
MCP_INT_IRQ or MCP_INT_MST_ERR_MASK after teardown.  Protect all
MCP_INTMASK read-modify-write accesses with an IRQ-safe spinlock.

> +static int mtk_sdw_update_slave_status(struct mtk_sdw_core *core,
> +				       u64 slave_intstat)

[Severity: Low]
Can this reuse drivers/soundwire/cadence_master.c instead of duplicating
the Cadence MCP interrupt and slave status handling?

The register map in mtk-sdw-core.h matches the Cadence SoundWire Master
IP, and mtk_sdw_enable_irq(), mtk_sdw_update_slave_status(),
mtk_sdw_slave_status_work(), and mtk_sdw_core_irq() re-implement
sdw_cdns_enable_interrupt(), cdns_update_slave_status(),
cdns_update_slave_status_work(), and sdw_cdns_irq() (including the same
Device 0 retry loop).  Duplicating the shared library means missing future
Cadence IP fixes and has already introduced divergences such as the
disable-ordering and MCP_INT_RXWL issues above.

[ ... ]

> +	} while (retries++ < SDW_MAX_DEVICES);
> +
> +	mtk_sdw_enable_slave_irq(core, true);
> +}

[Severity: Medium]
Does mtk_sdw_slave_status_work() leave MCP_INT_SLV_MASK enabled when
racing with mtk_sdw_enable_irq(core, false)?

mtk_sdw_enable_irq(core, false) clears MCP_INT_SLV_MASK before calling
cancel_work_sync(&core->status_work), and only clears MCP_INT_IRQ
afterward:

CPU0                                CPU1
                                    mtk_sdw_slave_status_work()
mtk_sdw_enable_irq(core, false)
  mtk_sdw_enable_slave_irq(false)
  core->interrupt_enabled =3D false
  cancel_work_sync(&core->status_work)
                                      mtk_sdw_enable_slave_irq(core, true)
                                        // sets MCP_INT_SLV_MASK while
                                        // MCP_INT_IRQ is still set
  core_updatel(..., MCP_INT_IRQ, 0)     // <-- MCP_INT_SLV_MASK left set

This leaves MCP_INT_SLV_MASK enabled after interrupts are disabled, and
if a slave interrupt fires before MCP_INT_IRQ is cleared,
mtk_sdw_core_irq() skips masking MCP_INT_SLV_MASK because
core->interrupt_enabled is false.  Clear the mask registers after
cancel_work_sync() and check core->interrupt_enabled under a lock before
re-enabling slave interrupts here.

[ ... ]

> @@ -561,6 +757,87 @@ static int mtk_sdw_compute_params(struct sdw_bus *bu=
s,
>  	return 0;
>  }
> =20
> +irqreturn_t mtk_sdw_core_irq(int irq, void *data)
> +{
> +	struct mtk_sdw_core *core =3D data;
> +	struct sdw_bus *bus =3D &core->bus;
> +	u32 intstat =3D core_readl(core, MCP_INTSTAT);
> +	u32 clearstat;
> +
> +	if (!(intstat & MCP_INT_IRQ)) {
> +		dev_warn(core->dev,
> +			 "[%u]interrupt request not enabled IntStatus:0x%x",
> +			 bus->link_id, intstat);
> +		return IRQ_NONE;
> +	}

[Severity: Low]
Should this dev_warn() be ratelimited (or dropped) to avoid flooding logs
from hard IRQ context?

On a spurious or stuck interrupt, or when an in-flight IRQ races with
mtk_sdw_enable_irq(core, false), this unratelimited warning can flood
dmesg and serial consoles and cause hardirq latency spikes before the
spurious IRQ detector disables the line.  The format string here, and the
dev_dbg() in mtk_sdw_slave_status_work(), are also missing a trailing
newline.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092750.4781=
9-1-trevor.wu@mediatek.com?part=3D3
