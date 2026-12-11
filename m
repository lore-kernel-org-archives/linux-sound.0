Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987792;
	b=06oKD5nVygjg/P8CP0skLYYJoja/gZPUS+kaeDiLaI9GWHwdg5Dt+9lsMTd+7vsE7C3N
	 AHqPLksDMi2rSDv01XLweGvml0V6NY/4+Eq0y9zTrdgl4CGz39Kl+AAvG1n6IRq+qizs8
	 A6sB71wC7tvj1EMfrVhd65hEEwGYX3ioq7pXnA+xS1AqZ5+nALwy9N5o0lFx1ofWvHRjE
	 KkU4oV1y5eMcbcc5izZFFaXvpWPmAVugidCahVQOdBdXBtZMr3JUehxVSCmDiCOtSvq5J
	 d98h1bfPLBnvYielfDRKGlcYAP11yk/BQBAo05Pox1U+14Yvsp/TrQW0YHlpM4Ncbuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XuzLcd2R5YCgxEUDvKFuzU2Z/zFxyoznr+hePv3fK6E=;
	b=tRvBVF9Mq56fKwiu50JF2mTegsSjKNPzK+L8K0TqphCxezypB3eEYiayY3QySmb7FxkB
	 gRSsH/QWjcqAkt5kpwpXHRQlkJT98hjBW7fbqqVmHqeKkUHaIlgvmP6olSyoK74AfKh1I
	 F9pumC3D8FW6BmGCJEtyD5vrh5sS+DNFHMWilWtYgu++iMVTAaDa0PfveeOFLRfuI06ly
	 HiHQmMfOlUaabqx+/WLc6snFbUA4B6WS/3RDBzHVEN8LHgXstcXC4CL9i0VVFL+rCfdxy
	 8SlZ5WKYd2Xq8WqCjlCYhzIkrom67GRWYTH1TX+G5ehG6/cqW/JRNtE6QHr4Jra02MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=na8LaKK8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A68A606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=na8LaKK8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B86A11F0093B;
	Fri, 11 Dec 2026 11:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987791;
	bh=XuzLcd2R5YCgxEUDvKFuzU2Z/zFxyoznr+hePv3fK6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=na8LaKK8hkAvHXLaDwFBEGwpRykl0G9VxYIHfoLb444/VikHEGzIBxo87JrvTvF/1
	 xHdpsGrNY5zOY2Q/Wp1GYyJiD5TPD2b7uVo3Qf2vFeAsClq5kJrdlp/IpYHfqSd2yY
	 09/lwT+1C7gVxtNOhWiTHZqs1ROxfCv1PdOWypw1gWkghgOwybk0nJ04gsHmg8Sj9H
	 75mNVo14uipZhB9YwPs5f5jvR9TWwtKmkHTAfHwzMxBrX0RTMAOJFU+ptKYNNvlHeK
	 ies+u2To1RuEancDRU+GlUTgz0J+Wg4kvlMnuSkWMaeq+84+L2sopCrQSZLNw6t58X
	 J7mweIGLwenyQ==
Message-ID: <sashiko-outbox-263244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/12] soundwire: mediatek: add hardware init and reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211092750.47819-5-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
 <20261211092750.47819-5-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 11:16:31 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] soundwire: mediatek: mtk_init_control_setting() clears
  CMD_ACCEPT_MODE
- [Medium] soundwire: mediatek: races in mtk_sdw_enable_irq() teardown
  and MCP_INTMASK
- [Medium] soundwire: mediatek: mtk_init_clock_ctrl() fails to derive
  default_col
- [Low] soundwire: mediatek: duplicates Cadence IP init from
  cadence_master.c
- [Low] soundwire: mediatek: commit message claims ops tables and reset
  added
- [Low] soundwire: mediatek: logging format bugs in
  mtk_init_clock_ctrl()
--

commit a746a41dbfa977709b5993058152f4ec73f00d0a
Author: Trevor Wu <trevor.wu@mediatek.com>

> soundwire: mediatek: add hardware init and reset
>
> Add the configuration update, clock and control setup, core and
> hardware initialization, and the master operations tables that tie the
> core to the SoundWire bus.

[Severity: Low]
Does the commit message accurately describe what this patch adds?

Neither mtk_sdw_core_ops nor mtk_sdw_core_port_ops is added here; both
tables were already introduced in commit "soundwire: mediatek: add bus
properties and port configuration", and this patch only assigns pointers
to them in mtk_sdw_core_init().  Likewise, no bus or soft reset helper
(MCP_CONTROL_HW_BUS_RST or MCP_CONTROL_SOFT_RST) is added;
mtk_init_control_setting() only programs MCP_CONTROL_RST_DELAY and
MCP_CONTROL_CMD_RST.

> diff --git a/drivers/soundwire/mediatek/mtk-sdw-core.c b/drivers/soundwir=
e/mediatek/mtk-sdw-core.c
> index e61004e3f925f..4b4bed443bcc5 100644
> --- a/drivers/soundwire/mediatek/mtk-sdw-core.c
> +++ b/drivers/soundwire/mediatek/mtk-sdw-core.c

[ ... ]

> @@ -396,6 +398,102 @@ const struct sdw_master_ops mtk_sdw_core_ops =3D {
>  	.set_bus_conf     =3D mtk_sdw_set_bus_conf,
>  };
> =20
> +static int mtk_do_config_update(struct mtk_sdw_core *core)

[ ... ]

> +static int mtk_init_clock_ctrl(struct mtk_sdw_core *core)
> +{
> +	struct sdw_bus *bus =3D &core->bus;
> +	struct sdw_master_prop *prop =3D &bus->prop;
> +	int c;
> +	int r;
> +	u32 val;
> +
> +	dev_dbg(core->dev, "[%u]mclk %d max %d row %d col %d\n",
> +		bus->link_id, prop->mclk_freq, prop->max_clk_freq,
> +		prop->default_row, prop->default_col);

[ ... ]

> +	r =3D sdw_find_row_index(prop->default_row);
> +	c =3D sdw_find_col_index(prop->default_col);
> +	val =3D FIELD_PREP(MCP_FRAMESHAPE_NC, c) |
> +	      FIELD_PREP(MCP_FRAMESHAPE_NR, r);
> +
> +	core_updatel(core, MCP_FRAMESHAPEINIT,
> +		     (MCP_FRAMESHAPE_NC | MCP_FRAMESHAPE_NR), val);

[Severity: Medium]
Should prop->default_col be derived from bus->params.curr_dr_freq before
programming MCP_FRAMESHAPEINIT?

When firmware lists multiple frequencies in
mipi-sdw-clock-frequencies-supported, mtk_sdw_read_prop() picks the
highest frequency for prop->max_clk_freq and sdw_bus_master_add() sets
bus->params.curr_dr_freq from it, while prop->default_col may still match
a lower default clock.  Using the stale default_col makes the initial bus
frame rate disagree with prop->default_frame_rate, so MCP_SSP_CTRL_B0/B1
generates SSP at the wrong rate instead of 8 kHz GSYNC until the first
bank switch, and sdw_compute_bus_params() evaluates bandwidth against an
inaccurate default_col.

Both cdns_init_clock_ctrl() in drivers/soundwire/cadence_master.c and
amd_sdw_clk_init_ctrl() in drivers/soundwire/amd_manager.c recompute
prop->default_col =3D bus->params.curr_dr_freq / prop->default_frame_rate /
prop->default_row before programming the initial frame shape.

> +
> +	if (prop->default_frame_rate % SDW_GSYNC_HZ) {
> +		dev_warn(core->dev,
> +			 "[%u]FrameRate:%u not aligned with GSYNC:%d",
> +			 bus->link_id, prop->default_frame_rate, SDW_GSYNC_HZ);
> +	}

[Severity: Low]
This dev_warn() format string is missing a trailing newline, and the
dev_dbg() above uses signed %d instead of %u for four unsigned u32 fields
in struct sdw_master_prop (mclk_freq, max_clk_freq, default_row, and
default_col).

[ ... ]

> +static int mtk_init_control_setting(struct mtk_sdw_core *core)
> +{
> +	u32 val;
> +	u32 mask;
> +
> +	mask =3D MCP_CONTROL_RST_DELAY | MCP_CONTROL_CMD_RST |
> +	       MCP_CONTROL_CMD_ACCEPT_MODE;
> +
> +	val =3D FIELD_PREP(MCP_CONTROL_RST_DELAY, 1) | MCP_CONTROL_CMD_RST;
> +
> +	core_updatel(core, MCP_CONTROL, mask, val);
> +
> +	return mtk_do_config_update(core);
> +}

[Severity: Medium]
Should MCP_CONTROL_CMD_ACCEPT_MODE be set in val rather than cleared?

With CMD_ACCEPT_MODE cleared, the Cadence MCP hardware discards broadcast
commands when a CMD_IGNORED reply is received, as described in commit
36eee232df7b ("soundwire: cadence_master: always set CMD_ACCEPT").
Because sdw_bank_switch() treats -ENODATA (SDW_CMD_IGNORED) as non-fatal
and unconditionally flips bus->params.curr_bank and next_bank, a
peripheral losing sync or detaching during a bank switch leaves software
and hardware on different register banks, causing subsequent next_bank
writes to overwrite the active bank.

[ ... ]

> @@ -757,6 +855,36 @@ static int mtk_sdw_compute_params(struct sdw_bus *bu=
s,
>  	return 0;
>  }
> =20
> +int mtk_sdw_core_init(struct mtk_sdw_core *core)
> +{
> +	core->bus.ops            =3D &mtk_sdw_core_ops;
> +	core->bus.port_ops       =3D &mtk_sdw_core_port_ops;
> +	core->bus.compute_params =3D mtk_sdw_compute_params;
> +
> +	spin_lock_init(&core->stream_ctx_lock);
> +	INIT_WORK(&core->status_work, mtk_sdw_slave_status_work);
> +	return 0;
> +}

[Severity: Medium]
Can mtk_sdw_core_irq() schedule core->status_work after
mtk_sdw_enable_irq(core, false) cancels it during driver removal?

mtk_sdw_core_init() initializes core->status_work with no IRQ-safe lock
protecting core->interrupt_enabled or MCP_INTMASK.  In
mtk_sdw_enable_irq(core, false), MCP_INT_IRQ is only cleared after
core->interrupt_enabled =3D false and cancel_work_sync(&core->status_work),
without synchronizing against an in-flight IRQ handler:

CPU0                              CPU1
mtk_sdw_enable_irq(core, false)   mtk_sdw_core_irq()
                                    if (core->interrupt_enabled) // true
  core->interrupt_enabled =3D false
  cancel_work_sync(&core->status_work)
  core_updatel(..., MCP_INT_IRQ, 0)
  ... (delete bus, clocks off, free)
                                    schedule_work(&core->status_work)
                                  mtk_sdw_slave_status_work()
                                    core_readl(...)  <-- use-after-free

In addition, mtk_sdw_enable_irq(core, false) clears MCP_INT_SLV_MASK
before cancel_work_sync(), so an already-running
mtk_sdw_slave_status_work() unconditionally calls
mtk_sdw_enable_slave_irq(core, true) at the end and leaves
MCP_INT_SLV_MASK enabled.

Finally, mtk_sdw_core_irq(), mtk_sdw_slave_status_work(), and
mtk_sdw_enable_irq() all perform unlocked read-modify-write updates to
MCP_INTMASK via core_updatel(), allowing concurrent updates across
hardirq, workqueue, and process contexts to lose mask bits (such as
restoring MCP_INT_SLV_MASK while slave status remains pending in
MCP_INTSTAT).  Protecting core->interrupt_enabled and MCP_INTMASK with an
IRQ-safe spinlock and disabling MCP_INT_IRQ (plus synchronizing the IRQ)
before cancelling core->status_work would close these races.

> +
> +int mtk_sdw_core_hw_init(struct mtk_sdw_core *core)
> +{
> +	int ret;
> +
> +	ret =3D mtk_init_clock_ctrl(core);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D mtk_init_control_setting(core);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D mtk_init_config_setting(core);
> +	if (ret)
> +		return ret;
> +
> +	return 0;
> +}

[Severity: Low]
Can this reuse the shared Cadence SoundWire IP library in
drivers/soundwire/cadence_master.c instead of duplicating its
initialization?

The MCP register layout and initialization sequence here
(mtk_do_config_update(), mtk_init_clock_ctrl(),
mtk_init_control_setting(), mtk_init_config_setting(), and
mtk_sdw_core_hw_init()) mirror cdns_config_update(),
cdns_init_clock_ctrl(), and sdw_cdns_init().  CONFIG_SOUNDWIRE_CADENCE is
already a standalone vendor-neutral library; duplicating it prevents
future Cadence IP fixes from reaching MediaTek and already reintroduces
known Cadence initialization issues such as clearing CMD_ACCEPT_MODE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092750.4781=
9-1-trevor.wu@mediatek.com?part=3D4
