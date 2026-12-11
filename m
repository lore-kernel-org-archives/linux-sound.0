Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985518;
	b=lFwHvT+zUKJMwq8IvWCxlMPghE5IJifjLI2LZ6dpSih9IwgIrkmG8rmhO+UugfMuCV9G
	 W+bY6WLruTlt5knFwbb+KXwX2xOk5+fjJ87ftfLzXvIF/o/byer2DN/eLJhSY5umlhRow
	 GEmqUSVoG5mElEHc3vTIU9x3TMsPGFP8kAGem1CHM9qES7j3Jg+zSEMnik+muZQ4Q1vsa
	 F/UXs+sXB+y9BTQyKBhCAubIGgRqtXgmbnjoRsYxVg8OInCxepZK7cyAzoZXTU7xdKYQD
	 V3ByQ7+djlLJEnsh6mR1uI9Xt4Gi/BEvlfRWszPw4VzzUaQWBo9SqpD6geU9bSvZwxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985518;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IlFHJ/xMYX+mMlP2Rf8kAagmYmOZgo0LvJEeY3HEsAo=;
	b=y8NNnt0v3doe37R+Z8GWOLVjMPe22iNutXmVGLiFj/hBWOFx2p+BwPUgjB69NbAfdug3
	 yNuQ+sigcTQbPIxy8P2JO9Hx61VUJ0ShdZGzfhQzhxKgIu5Ump4Uk8LwfKK1gx/7pyaKm
	 aFsdM8RLakm9khrvSxtqXtBlwVKSgWWq+NihIVtw8SDnalsiwxFs8nu03VSLRzDsOIBNT
	 68yuZ17UOMx/S+nxj8qhCWg0zdogwsfyx62RzJR8n8YDSa/SATcfqGPmM9DC/nYrQUbHe
	 B9H0wFgO6W9rDwKWS8EhO3sx5EZXXkgTLTW9a66k6Q7/1IgvMhorLL2oI8KfZyYRS1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3CU9LDN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59B6606A331
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 10:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3CU9LDN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E8971F0092B;
	Fri, 11 Dec 2026 10:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985518;
	bh=IlFHJ/xMYX+mMlP2Rf8kAagmYmOZgo0LvJEeY3HEsAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o3CU9LDNo0OmTDpL6KnpZntcdz3fdHO3gBuLdEUeKJ0orGFuVy2HtRwhkunbbiNab
	 PDVqFaiGMB2xCtmMecrSQ2uysfkY5tNHeaecvqN1EKwHjVZZvXkqNsTRJwj59C5hHM
	 PyAktH26RMj3OmfBN0MNCTqmSCSpGoxXJXY2wRCUhp8RboO5nEDCFuFuE+uEdO/47a
	 iKpcmTvUo9jSyGwXsKJcNWsq2f/9n1yTEXmsBSTqeXyYeFYRwEP9iRWb/IUZzet30A
	 ttdP5QH5BjtB4UE73Mea/shTuKM8V/CbWIpzkPJGG7DKV5R4pWw5HNlJ7r15GQzpcR
	 isdO/AwA8gQyA==
Message-ID: <sashiko-outbox-263119@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/12] soundwire: mediatek: add bus properties and port
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211092750.47819-3-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
 <20261211092750.47819-3-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 10:38:38 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] soundwire: mediatek: double-counted high byte in
  mtk_sdw_recalc_block_offset()
- [Medium] soundwire: mediatek: mtk_sdw_xfer_msg() masks SCP paging
  error responses
- [Medium] soundwire: mediatek: missing RX FIFO drain/reset on timeout
  in core_send_cmd()
- [Medium] soundwire: mediatek: NULL clk_freq deref on error in
  mtk_sdw_read_prop()
- [Low] soundwire: mediatek: commit message contradicts diff contents
- [Low] soundwire: mediatek: contradictory clock comment in
  mtk_sdw_set_bus_conf()
- [Low] soundwire: mediatek: duplicate Cadence IP and MIPI DisCo core
  helpers
--

commit 4f771359599a6cf17302fe00715e4698952bee79
Author: Trevor Wu <trevor.wu@mediatek.com>

soundwire: mediatek: add bus properties and port configuration

This commit adds command transfers, master property parsing, bus and data
port configuration, PDI helpers, and bus parameter computation to the
MediaTek SoundWire core driver.

> Add reading of the master properties from the firmware, the bus
> configuration, the data port parameter programming and channel
> enabling, a data port register dump, and the computation of the
> bus parameters together with the PDI and port configuration.

[Severity: Low]
Does the commit message match the diff?  It mentions adding a data port
register dump, which is not present in the patch, while omitting
core_send_cmd(), mtk_program_scp_addr(), mtk_core_prep_msg(),
mtk_sdw_xfer_msg(), and mtk_sdw_read_ping_status(), which are added here
instead of in commit "soundwire: mediatek: add common definitions and core
register access".

> diff --git a/drivers/soundwire/mediatek/mtk-sdw-core.c b/drivers/soundwir=
e/mediatek/mtk-sdw-core.c
> index 4b2af13cd7861..5702cd5158179 100644
> --- a/drivers/soundwire/mediatek/mtk-sdw-core.c
> +++ b/drivers/soundwire/mediatek/mtk-sdw-core.c

[ ... ]

> @@ -25,3 +34,599 @@ static void core_updatel(struct mtk_sdw_core *core, u=
32 off, u32 mask, u32 val)
> =20
>  	core_writel(core, off, (tmp & ~mask) | (val & mask));
>  }
> +
> +static int core_send_cmd(struct mtk_sdw_core *core, u32 cmd, u8 *rdata)
> +{
> +	u32 resp;
> +	int ret;
> +
> +	core_writel(core, MCP_COMMAND(0), cmd);
> +
> +	ret =3D readl_poll_timeout(core->regs + MCP_STAT, resp,
> +				 resp & MCP_STAT_RX_NE,
> +				 CORE_CMD_POLL_US, CORE_CMD_TIMEOUT_US);
> +	if (ret) {
> +		dev_err(core->dev, "cmd 0x%08x timeout\n", cmd);
> +		return SDW_CMD_TIMEOUT;
> +	}
> +
> +	resp =3D core_readl(core, MCP_COMMAND(0));

[Severity: Medium]
Can a late response after a timeout permanently desynchronize the command
and response FIFO?

On timeout, core_send_cmd() returns without asserting MCP_CONTROL_CMD_RST
or draining the RX FIFO, and subsequent calls do not drain pending
MCP_STAT_RX_NE entries before writing MCP_COMMAND(0).  If the timed-out
command completes after the poll window, the next core_send_cmd() reads
that stale response as its own and leaves its response queued, shifting
every following register access by one entry.

[ ... ]

> +static int mtk_core_prep_msg(struct mtk_sdw_core *core, struct sdw_msg *=
msg)
> +{
> +	int ret;
> +
> +	if (msg->page) {
> +		ret =3D mtk_program_scp_addr(core, msg);
> +		if (ret) {
> +			msg->len =3D 0;
> +			return ret;
> +		}
> +	}
> +
> +	switch (msg->flags) {
> +	case SDW_MSG_FLAG_READ:
> +	case SDW_MSG_FLAG_WRITE:
> +		break;
> +	default:
> +		dev_err(core->dev, "Invalid msg cmd: %d\n", msg->flags);
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}
> +
> +/* =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> + * sdw_master_ops
> + * =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> + */
> +static enum sdw_command_response
> +mtk_sdw_xfer_msg(struct sdw_bus *bus, struct sdw_msg *msg)
> +{
> +	struct mtk_sdw_core *core =3D bus_to_core(bus);
> +	int i, ret =3D 0;
> +
> +	ret =3D mtk_core_prep_msg(core, msg);
> +	if (ret)
> +		return SDW_CMD_FAIL_OTHER;

[Severity: Medium]
Should mtk_sdw_xfer_msg() preserve the sdw_command_response returned by
mtk_program_scp_addr() instead of collapsing it to SDW_CMD_FAIL_OTHER?

When a paged access targets an unresponsive peripheral or times out during
SCP page setup, returning SDW_CMD_FAIL_OTHER turns SDW_CMD_IGNORED and
SDW_CMD_TIMEOUT into -EIO in find_response_code() instead of -ENODATA and
-ETIMEDOUT, which also causes sdw_transfer_unlocked() to log dev_err() for
ignored commands.  In addition, mtk_core_prep_msg() writes the SCP page
registers before validating msg->flags.

[ ... ]

> +	nval =3D fwnode_property_count_u32(link,
> +					 "mipi-sdw-clock-frequencies-supported");
> +	if (nval > 0) {
> +		prop->num_clk_freq =3D nval;
> +		prop->clk_freq =3D devm_kcalloc(bus->dev, prop->num_clk_freq,
> +					      sizeof(*prop->clk_freq),
> +					      GFP_KERNEL);
> +		if (!prop->clk_freq) {
> +			fwnode_handle_put(link);
> +			return -ENOMEM;
> +		}
> +
> +		ret =3D fwnode_property_read_u32_array(link,
> +						     "mipi-sdw-clock-frequencies-supported",
> +						     prop->clk_freq,
> +						     prop->num_clk_freq);
> +		if (ret < 0) {
> +			fwnode_handle_put(link);
> +			return ret;
> +		}
> +	}

[Severity: Medium]
Can this expose a NULL pointer dereference in clock_frequencies_show() if
devm_kcalloc() fails or sleeps?

sdw_bus_master_add() registers the master sysfs attributes before calling
bus->ops->read_prop() and does not unregister bus->md on error.  Because
prop->num_clk_freq is set before prop->clk_freq is allocated and is not
cleared on error, reading the clock_frequencies attribute iterates up to
prop->num_clk_freq and dereferences a NULL prop->clk_freq.  Assigning
prop->num_clk_freq only after devm_kcalloc() and
fwnode_property_read_u32_array() succeed avoids this.

[ ... ]

> +	/* curr_dr_freq is the *double* rate; halve it to get the bus clock. */
> +	if (params->curr_dr_freq && prop->mclk_freq) {
> +		mclkd =3D (prop->mclk_freq / params->curr_dr_freq);
> +		if (mclkd > 0)
> +			mclkd--;
> +		core_updatel(core, MCP_CLOCKCTRL(next), MCP_CLOCKCTRL_MCLKD,
> +			     FIELD_PREP(MCP_CLOCKCTRL_MCLKD, mclkd));
> +	}

[Severity: Low]
This comment contradicts the calculation right below it: curr_dr_freq is
not halved because prop->mclk_freq already stores the 2x IP clock.

[ ... ]

> +const struct sdw_master_port_ops mtk_sdw_core_port_ops =3D {
> +	.dpn_set_port_params           =3D mtk_sdw_dpn_set_port_params,
> +	.dpn_set_port_transport_params =3D mtk_sdw_dpn_set_port_transport_param=
s,
> +	.dpn_port_enable_ch =3D mtk_sdw_dpn_port_enable_ch,
> +};
> +
> +const struct sdw_master_ops mtk_sdw_core_ops =3D {
> +	.read_prop        =3D mtk_sdw_read_prop,
> +	.read_ping_status =3D mtk_sdw_read_ping_status,
> +	.xfer_msg         =3D mtk_sdw_xfer_msg,
> +	.set_bus_conf     =3D mtk_sdw_set_bus_conf,
> +};

[Severity: Low]
Is there a reason this driver cannot reuse CONFIG_SOUNDWIRE_CADENCE and
the MIPI DisCo helpers instead of duplicating them?

The MCP register layout and bitfields match the Cadence SoundWire IP, and
the port ops, ping status, bus clock divider, and command transfer logic
reimplement drivers/soundwire/cadence_master.c.  Similarly,
mtk_sdw_read_prop() copies mipi_fwnode_property_read_bool() and the link
subproperty parsing from drivers/soundwire/mipi_disco.c while omitting
standard properties such as clock scales/gears, dynamic frame shape, and
command error threshold; factoring a fwnode-based helper out of
sdw_master_read_prop() would let this driver reuse the common parser.

> +static void mtk_sdw_recalc_block_offset(struct sdw_port_runtime *p_rt)
> +{
> +	struct sdw_transport_params *tp =3D &p_rt->transport_params;
> +	int offset;
> +
> +	offset =3D (tp->offset2 << 8) + tp->offset1;
> +	offset -=3D 1;
> +
> +	tp->offset1 =3D offset & 0xFF;
> +	tp->offset2 =3D offset >> 8;
> +}

[Severity: High]
Does mtk_sdw_recalc_block_offset() double-count the high byte whenever the
block offset is 256 or greater?

sdw_compute_master_ports() and sdw_compute_slave_ports() pass the full
unmasked port_bo into sdw_fill_xport_params(), which stores it verbatim in
tp->offset1 alongside port_bo >> 8 in tp->offset2.  For port_bo =3D 257,
(tp->offset2 << 8) + tp->offset1 computes (1 << 8) + 257 =3D 513 instead of
257, shifting the port to offset 512 instead of 256.

On padded odd-channel TX streams, mtk_sdw_recompute_slave_ports() also
masks slave offset1 to 8 bits while leaving master offset1 unmasked, so
master and slave ports end up at different offsets (512 vs 256) and
desynchronize audio slots.  Masking tp->offset1 with 0xFF before adding
tp->offset2 << 8 fixes both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092750.4781=
9-1-trevor.wu@mediatek.com?part=3D2
