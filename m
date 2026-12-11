Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993676;
	b=K+Q2qg21ARIrxOuAflfR0vhm4+VnW2C8mKtIVOCmfSojiKvrQYPZB/C66b3XZcHTs8NL
	 85KKY64SoYIX1L4K9WHcKQ43tJjLCbJr+WTEA0IGIev0x2zUU0qCD8QShuMEXlD+dEVsx
	 w6TMs2gfQ0d72tfrRkeLdi0ivMkBt/54g6PTB4OOwZtj84pqSg4UNTwI4+9zKkUoJh4/z
	 EeKhRs+ZKfYxupZcgZP5lZ1fGniU2ruoygjikE/fcxb6LB6S+kyTNJxdxByXs6NDsRU6g
	 oNjCmQ7YxjOXtAaJ7YS1a1ExaD2i4KHLmLYVeTQKApbxMHZZ1crTrM63VZWK7QztLWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993676;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=glVUv4sE9Yv/NS55I66QelUqRcuTVOChOsNAm0X5XNk=;
	b=y5W92zst0QDng+uOcZzVCmno8vt+szCtOH31MA214712cl0Io4MboGVAod+s1VtZrs2Q
	 uFqvJdwt+Efw3p6XSUvP3Yo0Qad6ywSYkkT7WFnsuZdB1ThrCwQtcicL09DnECCCCDqFj
	 K30uE0wXLpbOn4TziO4ZykwbfdlEoxboYQsMahJPdvTeG80CdfVn7iuVQmfeg3K9g/Hwm
	 VbLBR9MfqlRgJYJ9EWsobmjYwIeDCC2NCT7LGDwcm+4KA+C5ZcvggmW0fiTu3jBujG6eo
	 gH9z3eefRFmF2NukCSehribcZS+9zC2x0fMjfKkNhG59b2ls1h/pxQyLcUociq/WGrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBkrs4A7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC00606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 12:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBkrs4A7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A4FF1F0093B;
	Fri, 11 Dec 2026 12:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796993675;
	bh=glVUv4sE9Yv/NS55I66QelUqRcuTVOChOsNAm0X5XNk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BBkrs4A7vx3yHOCng2ea7tdjACxCbmJuSEtHKEIxh2CVeE7SI3xbck1swtP2L+dzZ
	 q+EZ825IgGLUSVj+WtciIt6i/QIhTQW7wlQrxjGM3eTNAQye6a9TTNFMEfIYbMdwFP
	 BRqNF7Nztj9ue/Ry/qApWEdWyZUHUTG+ycBsbmRd2eskN8njRHqtPIXWsF97MK56Qu
	 ojNwpUeNRx7GB2BtXK36X3T9cWYhJPzhiETgeI9zCWqFwu5UuvXNn2tYTf3+6WcMIL
	 l5udMBC206SyZ0UX3oMIqe1hlTzEmtDzX6fKI13A59pPputdFcg1k6vWufPlFhHuDM
	 38/TepV0i29fQ==
Message-ID: <sashiko-outbox-263439@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/12] soundwire: mediatek: add platform driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211092750.47819-12-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
 <20261211092750.47819-12-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 12:54:34 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] soundwire: mediatek: slave IRQ re-enabled during
  mtk_sdw_enable_irq() disable
- [Medium] soundwire: mediatek: unlocked MCP_INTMASK RMW race across IRQ
  and workqueue
- [Medium] soundwire: mediatek: unlocked device_is_bound() and late
  device_link_add()
- [Medium] soundwire: mediatek: devm_request_irq() outlives
  mtk_sdw_link_deinit()
- [Medium] soundwire: mediatek: devm_request_irq() runs before
  mtk_sdw_link_init()
- [Medium] soundwire: mediatek: links torn down before devm ASoC
  component removal
- [Medium] soundwire: mediatek: data race on dp_pdi_mask[] in route_put
  and hw_params
- [Medium] soundwire: mediatek: missing bounds checks on
  acpi-scd-dp-allocation
- [Low] soundwire: mediatek: dev_err() logged on -EPROBE_DEFER in
  mtk_sdw_probe()
- [Low] soundwire: mediatek: platform_get_irq() called before link
  enabled check
--

commit 9da29883d8ddba5d7c4c2b24b8b53ab8bb8b994d
Author: Trevor Wu <trevor.wu@mediatek.com>

soundwire: mediatek: add platform driver

This commit adds the MediaTek SoundWire platform driver, including AFE
regmap lookup, per-link probe and removal, and ACPI device matching.

> diff --git a/drivers/soundwire/mediatek/mtk-sdw.c b/drivers/soundwire/med=
iatek/mtk-sdw.c
> index fb564f89768fa..3c879b28ac647 100644
> --- a/drivers/soundwire/mediatek/mtk-sdw.c
> +++ b/drivers/soundwire/mediatek/mtk-sdw.c

[ ... ]

> @@ -915,3 +919,226 @@ static int mtk_sdw_parse_acpi_scd_props(struct mtk_=
sdw *mst)

[ ... ]

> +	/* The regmap exists before the AFE driver has finished its probe */
> +	if (!device_is_bound(afe_dev))
> +		return dev_err_probe(dev, -EPROBE_DEFER,
> +				     "AFE driver not bound yet\n");
> +
> +	mst->afe_regmap =3D dev_get_regmap(afe_dev, "afe");
> +	if (!mst->afe_regmap)
> +		return dev_err_probe(dev, -EPROBE_DEFER,
> +				     "AFE regmap not ready\n");
> +
> +	if (!device_link_add(dev, afe_dev, DL_FLAG_AUTOREMOVE_CONSUMER))
> +		return dev_err_probe(dev, -EINVAL,
> +				     "failed to link to AFE\n");

[Severity: Medium]
Can this use a freed mst->afe_regmap if the AFE driver unbinds during probe?

device_is_bound() requires the caller to hold device_lock(afe_dev), and
dev_get_regmap() returns a borrowed pointer owned by afe_dev's devres list
before device_link_add() establishes the supplier-consumer link:

CPU0                              CPU1
                                  __device_release_driver(afe_dev)
                                    device_links_busy(afe_dev)
                                      /* DL_DEV_UNBINDING, no link yet */
mtk_sdw_get_afe()
  device_is_bound(afe_dev) -> true
  dev_get_regmap(afe_dev, "afe")
                                    device_unbind_cleanup(afe_dev)
                                      regmap_exit(afe_regmap)
  device_link_add(dev, afe_dev, ...)
    /* non-NULL link in SUPPLIER_UNBIND */
mtk_sdw_top_init()
  regmap_*(mst->afe_regmap)  <-- use-after-free

Because klist_remove(&afe_dev->p->knode_driver) only runs after
device_unbind_cleanup(), CPU0 can also trigger WARN_ON splats in
device_links_driver_cleanup() and device_links_driver_bound().

Adding the device link before taking device_lock(afe_dev) to check
device_is_bound(afe_dev) and call dev_get_regmap() would close both the
locking violation and the race window.

[ ... ]

> +		irq =3D platform_get_irq(pdev, i);
> +		if (irq < 0) {
> +			ret =3D irq;
> +			goto err;
> +		}
> +		mst->links[i].ip_idx =3D i;
> +
> +		ret =3D mtk_sdw_parse_link_subprops(mst, i);
> +		if (ret)
> +			goto err;
> +
> +		/*
> +		 * mtk_sdw_link_enabled() already checks dev_count, so a
> +		 * described controller with no peripherals in its
> +		 * acpi-scd-dev-list is skipped here too.
> +		 */
> +		if (!mtk_sdw_link_enabled(mst, i)) {
> +			dev_dbg(dev,
> +				"link %d: disabled or no devices, skipping bring-up\n",
> +				i);
> +			continue;
> +		}

[Severity: Low]
Should platform_get_irq() be moved after the mtk_sdw_link_enabled() check?

Calling it earlier aborts the entire controller probe if firmware omits an
IRQ resource for a link that is disabled or has no peripherals, whereas
devm_platform_ioremap_resource() and devm_request_irq() already wait until
after the enabled check.

> +		core->regs =3D devm_platform_ioremap_resource(pdev, i);
> +		if (IS_ERR(core->regs)) {
> +			ret =3D PTR_ERR(core->regs);
> +			goto err;
> +		}
> +
> +		ret =3D devm_request_irq(dev, irq, mtk_sdw_core_irq, 0,
> +				       dev_name(dev), core);
> +		if (ret) {
> +			dev_err(dev, "IP%d: request_irq failed: %d\n", i, ret);
> +			goto err;
> +		}
> +
> +		ret =3D mtk_sdw_link_init(mst, i);
> +		if (ret)
> +			goto err;

[Severity: Medium]
Can mtk_sdw_core_irq() run against uninitialized, unclocked hardware here?

devm_request_irq() unmasks the IRQ line immediately, before
mtk_sdw_link_init() sets core->dev and core->bus.link_id, initializes
core->status_work, and enables the top clock via mtk_sdw_enable_top_clock().
If a pending or spurious interrupt fires in that window, mtk_sdw_core_irq()
immediately reads MCP_INTSTAT on unclocked MMIO and logs with a NULL
core->dev.

Requesting or enabling the IRQ only after core state initialization and
mtk_sdw_enable_top_clock() would prevent this.

[Severity: Medium]
With mtk_sdw_core_irq() now registered, can concurrent core_updatel() calls
on MCP_INTMASK race and lose mask updates?

core_updatel() performs an unlocked read-modify-write on MCP_INTMASK from
hardirq (mtk_sdw_core_irq()), workqueue (mtk_sdw_slave_status_work()), and
process context (mtk_sdw_enable_irq()):

mtk_sdw_slave_status_work()
  core_updatel(core, MCP_INTMASK, MCP_INT_SLV_MASK, ...)
    tmp =3D core_readl(core, MCP_INTMASK)
    <hardirq>
      mtk_sdw_core_irq()
        mtk_sdw_enable_slave_irq(core, false)
        schedule_work(&core->status_work)
        clearstat &=3D ~MCP_INT_SLV_MASK
    core_writel(core, MCP_INTMASK, ...)  <-- re-enables MCP_INT_SLV_MASK

Because the slave status bits in MCP_INTSTAT were left unacknowledged for
status_work, restoring MCP_INT_SLV_MASK immediately re-triggers the IRQ.
On teardown, the same race with mtk_sdw_enable_irq(core, false) can clobber
cleared MCP_INT_IRQ or MCP_INT_MST_ERR_MASK bits back to 1.

Protecting MCP_INTMASK updates and core->interrupt_enabled with a spinlock
using spin_lock_irqsave() would serialize all three contexts.

> +	ret =3D mtk_sdw_register_dais(mst);
> +	if (ret) {
> +		dev_err(dev, "failed to register DAIs: %d\n", ret);
> +		goto err;
> +	}

[Severity: Medium]
Can malformed acpi-scd-dp-allocation values overflow mst->dais and drvs or
compute out-of-bounds MMIO offsets?

mtk_sdw_parse_dp_allocation() stores four unchecked u32 values into
link->src_base, src_num, sink_base, and sink_num without validating them
against MTK_SDW_MAX_DP or checking for overflow.  In
mtk_sdw_register_dais(), adding src_num + sink_num into int num can wrap
around to a small positive value, causing devm_kcalloc() to under-allocate
mst->dais and drvs while the subsequent init loop writes past both buffers.

Even without wraparound, port numbers >=3D MTK_SDW_MAX_DP flow into
MCP_DPN_CONFIG() and related macros in mtk-sdw-core.h, which compute
0x0100 + (n) * MCP_DP_SIZE without bounds checks.

[Severity: Medium]
With mtk_sdw_component and its DAIs registered here, is there a data race
on mst->dp_pdi_mask[] between mixer route updates and PCM hw_params?

mtk_sdw_pdi_route_put() runs under card->controls_rwsem and updates
mst->dp_pdi_mask[] in two steps, while mtk_sdw_dai_hw_params() runs under
card->pcm_mutex with no shared lock:

CPU0                              CPU1
mtk_sdw_pdi_route_put()
  for (d =3D 0; d < MTK_SDW_MAX_DP; d++)
    mst->dp_pdi_mask[d] &=3D ~BIT(pdi)
                                  mtk_sdw_dai_hw_params()
                                    pdis =3D mst->dp_pdi_mask[port_num]
                                      <-- reads cleared bit, returns -EINVAL
  mst->dp_pdi_mask[dp] |=3D BIT(pdi)

Protecting accesses to mst->dp_pdi_mask[] with a dedicated lock would
serialize route changes against hw_params.

[ ... ]

> +err:
> +	while (--i >=3D 0) {
> +		if (!mtk_sdw_link_enabled(mst, i))
> +			continue;
> +		mtk_sdw_link_deinit(mst, i);
> +	}

[Severity: Medium]
Can mtk_sdw_slave_status_work() re-enable MCP_INT_SLV_MASK while
mtk_sdw_link_deinit() is shutting down interrupts?

In mtk_sdw_enable_irq(core, false), MCP_INT_SLV_MASK is cleared before
cancel_work_sync(&core->status_work), while MCP_INT_IRQ stays set until
after cancel_work_sync() returns:

drivers/soundwire/mediatek/mtk-sdw-core.c:mtk_sdw_enable_irq() {
    ...
	mtk_sdw_enable_slave_irq(core, enable);
	mtk_sdw_enable_master_irq(core, enable);
	core->interrupt_enabled =3D enable;
	if (!enable)
		cancel_work_sync(&core->status_work);
	core_updatel(core, MCP_INTMASK, MCP_INT_IRQ, enable ? MCP_INT_IRQ : 0);
}

If status_work is already running, it finishes by unconditionally calling
mtk_sdw_enable_slave_irq(core, true) without checking
core->interrupt_enabled.  That re-asserts MCP_INT_SLV_MASK while
MCP_INT_IRQ is still open, and leaves MCP_INT_SLV_MASK set in hardware
after mtk_sdw_enable_irq(core, false) returns.

Clearing MCP_INT_IRQ before cancel_work_sync() (or clearing all mask bits
afterward) and checking core->interrupt_enabled before re-enabling slave
interrupts in mtk_sdw_slave_status_work() would prevent this.

> +static int mtk_sdw_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct mtk_sdw *mst;
> +	int i, ret;
> +
> +	ret =3D mtk_sdw_probe_controller(pdev);
> +	if (ret) {
> +		dev_err(dev, "failed to probe_controller %d\n", ret);
> +		return ret;
> +	}

[Severity: Low]
Does this emit a spurious error log on -EPROBE_DEFER?

mtk_sdw_get_afe() and platform_get_irq() use dev_err_probe() specifically
to keep probe deferral quiet, so using dev_err_probe() here (or dropping
the redundant log) would avoid printing an error while waiting for the AFE
driver.

[ ... ]

> +static void mtk_sdw_remove(struct platform_device *pdev)
> +{
> +	struct mtk_sdw *mst =3D platform_get_drvdata(pdev);
> +	int i;
> +
> +	if (mst->mach_dev)
> +		platform_device_unregister(mst->mach_dev);
> +	for (i =3D mst->num_links - 1; i >=3D 0; i--) {
> +		if (!mtk_sdw_link_enabled(mst, i))
> +			continue;
> +		mtk_sdw_link_deinit(mst, i);
> +	}
> +}

[Severity: Medium]
Can an in-flight mtk_sdw_core_irq() outlive mtk_sdw_link_deinit() and
trigger a use-after-free on mst?

Because the IRQs are requested with devm_request_irq(), free_irq() does not
run until devres_release_all() after mtk_sdw_remove() (or a failed
mtk_sdw_probe()) returns.  Meanwhile, mtk_sdw_link_deinit() cancels
status_work, deletes core->bus, and disables the top clock without first
disabling or synchronizing the IRQ:

CPU0                              CPU1
                                  mtk_sdw_core_irq()
                                    if (core->interrupt_enabled) /* true */
mtk_sdw_remove()
  mtk_sdw_link_deinit()
    core->interrupt_enabled =3D false
    cancel_work_sync(&status_work)
    sdw_bus_master_delete()
    mtk_sdw_disable_top_clock()
                                    mtk_sdw_enable_slave_irq(core, false)
                                    schedule_work(&core->status_work)
devres_release_all()
  free_irq()
  kfree(mst)
                                  mtk_sdw_slave_status_work()
                                    ...  <-- use-after-free

Any interrupt firing between mtk_sdw_disable_top_clock() and devres
free_irq() also accesses core->regs with top clocks disabled.  Freeing or
disabling and synchronizing the IRQ before cancel_work_sync(),
sdw_bus_master_delete(), and mtk_sdw_disable_top_clock() would close this.

[Severity: Medium]
Does tearing down the links here (and on mtk_sdw_register_machine() failure
in mtk_sdw_probe()) leave the ASoC component registered against deleted
buses?

mtk_sdw_register_dais() uses devm_snd_soc_register_component(), which only
unregisters mtk_sdw_component during devres_release_all() after
mtk_sdw_remove() or a failed mtk_sdw_probe() returns.  When mst->mach_dev
is NULL (for an external machine driver) or during probe unwind, DAI
callbacks can still execute after sdw_bus_master_delete() and
mtk_sdw_disable_top_clock() have run.

Registering link teardown via devm_add_action_or_reset() before
devm_snd_soc_register_component() would preserve LIFO teardown order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092750.4781=
9-1-trevor.wu@mediatek.com?part=3D11
