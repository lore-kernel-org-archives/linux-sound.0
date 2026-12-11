Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990032;
	b=uGol+QmSaz/HgujTsbvs76U8wil3FDSNHFKLwlSyHDzcRFO6fwIrzREk4CBM1YgplKHI
	 lsN+YUX0F16C2kv31oULHjs0aAWkO4YiuhQcfjc/M5JBEGLwBIGP+zT6mS4HZKFu+55sk
	 xfwDyEfH2kBnwh5ozEr0K13JLNvJA1ubc1yNMXhtUMgCKrEoQVw5GTsYINTV20b5Nh+Ss
	 0J1G9/gtiHEnn/6khg16gwr4DVqaiaaT9rf/c13WxQ2jfEqhWF5TAHQ9rO/HC4L4VCI6M
	 a0myyjvFaC2PLLlSoVw3tEzuZ1NmG+bA5CmtOHpaFOjBAyKnG21uReO0EhDqfwtNnLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V8GVPPF+YVh18E8RGZvd46ze996bgPSHralawK5+qqc=;
	b=n4j2xi7VVNXuGDZWANkuXdEyH9DLhieKtb3JXtskQDQ/35dK+Is1Gs7qCvzmzshYj/QW
	 NwWbOmpddwsq5615l2WPz4jZOyhicaT0048DjZuHuYiMWcPLRux/pQK3bCKo5hUZQC+ct
	 jXFCcCYkfR/ONER8KcQRYK9Hf/u4dSalBjgco3NEkN9vUywkd8Ig4yftNsOrFgXlIy4zP
	 PDqx4Hxk49NP8CcTaB3L7hJ4qVZ77YPf7bQvlk6DnARas15cnEGQMzSsKU6O7qOi+vncG
	 KXeEBGD3Mtyn0iWDSPMO8FXgb5eMptPMo9CojBJG6ntlAVW8xp5WiQhJw4IEYiqia6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxqUVja9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A208606A31D
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxqUVja9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 273D21F0092B;
	Fri, 11 Dec 2026 11:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990032;
	bh=V8GVPPF+YVh18E8RGZvd46ze996bgPSHralawK5+qqc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QxqUVja9V5fvuqTJ6mR4qQzV+pWGQKqGbS/0gTICXLsVl3HqVAjDmpagDf8GWOyVN
	 MaTVydsE/+fmRbA2yMgI5cZWqV+eqqKCQej+3DGKzSnfZac1nBCTuwZYGwy8vOhLi2
	 afTcXj86xjLZ46G1by0GPBm7uBDoOM7EMmNfRbBR+k0q2CfDIVUQ65mas7VUo0pzjQ
	 kiviKhvkJg3dcNhbvZaAZ0karWLd6ymif5Z5Hpy38B+s410S10wWLhFnh6XkvI2svT
	 XGddMkMOtNXgBy9eE8jzsZeeuDsWgmd1MQr2Ti21kuXnLv+HqmB9KteZHFTV9USHBl
	 WLVDX48LvdJfQ==
Message-ID: <sashiko-outbox-263311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/12] soundwire: mediatek: add ACPI property parsing
 and link setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211092750.47819-8-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
 <20261211092750.47819-8-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 11:53:51 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] soundwire: mediatek: IRQ/status_work teardown race in
  mtk_sdw_enable_irq()
- [Medium] soundwire: mediatek: mtk_sdw_register_machine() silently
  ignores OOM
- [Medium] soundwire: mediatek: mtk_sdw_link_init() enables IRQs before
  HW init
- [Medium] soundwire: mediatek: unpinned sdw_slave UAF in
  mtk_sdw_register_machine()
- [Low] soundwire: mediatek: unchecked DP range in
  mtk_sdw_parse_dp_allocation()
--

commit d1aa469d248b16b8bd620a71eee9fcfddfdaaabd
Author: Trevor Wu <trevor.wu@mediatek.com>

soundwire: mediatek: add ACPI property parsing and link setup

This commit adds ACPI property parsing for MediaTek SoundWire controllers,
per-link bus master setup and teardown helpers, and ASoC machine device
registration.

> diff --git a/drivers/soundwire/mediatek/mtk-sdw.c b/drivers/soundwire/med=
iatek/mtk-sdw.c
> new file mode 100644
> index 0000000000000..90893fd916ccd
> --- /dev/null
> +++ b/drivers/soundwire/mediatek/mtk-sdw.c

[ ... ]

> +static int mtk_sdw_parse_dp_allocation(struct mtk_sdw *mst, int idx,
> +				       struct fwnode_handle *node)
> +{
> +	struct mtk_sdw_link *link =3D &mst->links[idx];
> +	u32 dp[4];
> +	int ret;
> +
> +	ret =3D fwnode_property_read_u32_array(node, "acpi-scd-dp-allocation", =
dp,
> +					     ARRAY_SIZE(dp));
> +	if (ret)
> +		return dev_err_probe(mst->dev, ret,
> +				     "link %d: bad acpi-scd-dp-allocation\n",
> +				     idx);
> +
> +	/* { source_base, source_num, sink_base, sink_num } */
> +	link->src_base =3D dp[0];
> +	link->src_num =3D dp[1];
> +	link->sink_base =3D dp[2];
> +	link->sink_num =3D dp[3];
> +
> +	dev_dbg(mst->dev, "link %d DP alloc: src %u..%u, sink %u..%u\n", idx,
> +		link->src_base, link->src_base + link->src_num - 1,
> +		link->sink_base, link->sink_base + link->sink_num - 1);
> +	return 0;
> +}

[Severity: Low]
Can link->src_base + link->src_num - 1 underflow here when a link has zero
source or sink ports, and should these values be validated against
MTK_SDW_MAX_DP?

On a single-direction or unused link with base and count both 0, the dev_db=
g()
arithmetic wraps to 4294967295.  In addition, storing raw u32 counts without
checking bounds or addition overflow against MTK_SDW_MAX_DP lets malformed
ACPI properties overflow the signed int total in mtk_sdw_register_dais()
(added in commit "soundwire: mediatek: add ASoC component") and under-alloc=
ate
mst->dais.

[ ... ]

> +static int mtk_sdw_link_init(struct mtk_sdw *mst, int idx)
> +{

[ ... ]

> +	mtk_sdw_enable_irq(core, true);
> +
> +	ret =3D mtk_sdw_core_hw_init(core);
> +	if (ret) {
> +		mtk_sdw_enable_irq(core, false);
> +		sdw_bus_master_delete(&core->bus);
> +		return ret;
> +	}

[Severity: Medium]
Should mtk_sdw_enable_irq(core, true) wait until clock, frame shape, and
command FIFO reset setup have completed?

mtk_sdw_enable_irq(core, true) unmasks MCP_INT_SLV_MASK and MCP_INT_IRQ
without clearing stale MCP_INTSTAT bits.  mtk_sdw_core_hw_init() then
reprograms bus clocks and asserts MCP_CONTROL_CMD_RST while polling
MCP_CONFIGUPDATE.

If MCP_INTSTAT has latched bits (for example after an unbind/rebind) or an
interrupt fires during that poll, mtk_sdw_core_irq() schedules status_work,
which writes MCP_COMMAND(0) concurrently with the command FIFO reset and can
cause command timeouts or missed peripheral enumeration.

Splitting pre-IRQ setup ahead of mtk_sdw_enable_irq(core, true) and clearing
MCP_INTSTAT before unmasking, leaving only the SDWC_OM_NORMAL transition
afterward, would avoid the race.

[ ... ]

> +static void mtk_sdw_link_deinit(struct mtk_sdw *mst, int idx)
> +{
> +	struct mtk_sdw_core *core =3D &mst->links[idx].core;
> +
> +	mtk_sdw_enable_irq(core, false);
> +	sdw_bus_master_delete(&core->bus);
> +}

[Severity: Medium]
Can mtk_sdw_slave_status_work() use-after-free core->bus here (and on the
mtk_sdw_core_hw_init() error path) when tearing down a link?

mtk_sdw_enable_irq(core, false) clears core->interrupt_enabled without lock=
ing
or synchronize_irq(), and leaves MCP_INT_IRQ enabled until after
cancel_work_sync(&core->status_work) returns while the devm-managed IRQ is
still active:

CPU0                                  CPU1
mtk_sdw_link_deinit()
  mtk_sdw_enable_irq(core, false)
                                      mtk_sdw_core_irq()
                                        if (core->interrupt_enabled)
    core->interrupt_enabled =3D false
    cancel_work_sync(...)
    clear MCP_INT_IRQ
  sdw_bus_master_delete(&core->bus)
                                        schedule_work(&core->status_work)
                                      mtk_sdw_slave_status_work()
                                        sdw_handle_slave_status(&core->bus)
                                          <-- use-after-free

In addition, an already-running mtk_sdw_slave_status_work() unconditionally
calls mtk_sdw_enable_slave_irq(core, true) on exit, re-setting
MCP_INT_SLV_MASK while cancel_work_sync() waits.  Process, hardirq, and work
contexts also perform unlocked core_updatel() RMWs on MCP_INTMASK, so a
concurrent hardirq can overwrite the clearing of MCP_INT_IRQ.

[ ... ]

> +static int mtk_sdw_register_machine(struct mtk_sdw *mst)
> +{
> +	struct snd_soc_acpi_mach *mach;
> +	int ret;
> +
> +	mach =3D mtk_sdw_machine_select(mst);

[Severity: Medium]
Can snd_soc_acpi_sdw_link_slaves_found() dereference a freed struct sdw_sla=
ve
during mtk_sdw_machine_select()?

Because mtk_sdw_link_init() enables IRQs and starts bus operation before
machine registration runs, an undescribed peripheral attaching on the bus c=
an
trigger sdw_slave_add() concurrently.  mtk_sdw_get_peripherals() copies raw
struct sdw_slave pointers from bus->slaves and drops bus->bus_lock without
pinning them:

CPU0                                  CPU1
mtk_sdw_register_machine()
  mtk_sdw_machine_select()
    mtk_sdw_get_peripherals()
                                      mtk_sdw_slave_status_work()
                                        ... -> sdw_slave_add()
                                          list_add_tail(&slave->node, ...)
      lock(&bus->bus_lock)
      peripherals->array[idx] =3D slave
      unlock(&bus->bus_lock)
                                          device_register(&slave->dev) fails
                                          list_del(&slave->node)
                                          put_device(&slave->dev) -> kfree()
    snd_soc_acpi_sdw_link_slaves_found()
      peripheral->bus->link_id
        <-- use-after-free

Splitting sdw_bus_master_add() from mtk_sdw_enable_irq() and
mtk_sdw_core_hw_init(), and running machine selection before starting link
IRQs and hardware, would keep bus->slaves stable during matching.

> +	if (!mach) {
> +		dev_info(mst->dev, "no card from this controller\n");
> +		return 0;   /* no card from this controller; not an error */
> +	}

[Severity: Medium]
Does returning 0 here silently swallow -ENOMEM from
mtk_sdw_get_peripherals()?

mtk_sdw_get_peripherals() returns NULL when kmalloc_flex() fails, and
mtk_sdw_machine_select() propagates that NULL the same way as an unmatched
card.  That leaves the controller bound without registering the ASoC machine
device instead of failing probe.

Returning ERR_PTR(-ENOMEM) on allocation failure and checking IS_ERR(mach)
here would separate the two cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092750.4781=
9-1-trevor.wu@mediatek.com?part=3D7
