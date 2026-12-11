Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984179;
	b=Wm2QtJSB20A1q2+EAW15qDKLR4mznOEX0DiKXFf4KkFDFEeYXs94FI8mQNWngbpXLQN/
	 LtsUBmijh0PzDz5NRRwhXTYSoEN/dXJ7xJr6pj+1V0S+eArqkLn7tPnpQ9iutp5uXy6H6
	 r8Q64Ugl0De9rLXWBZ7zD+foECPOcwvRFgV3MwacAmrO9oPYLEpY8srRTfwFQvs3gbqJL
	 RRH7sr7L92gzGPzagwkZqYsM+K9Ihxuccj0fjqK02z5Swgx8BtkOUpxzoWegYqrt2t1uP
	 HhcctcVHpAscdeG1Jl5AW/a+QCLyXau1Jk/SCpcYYMnQF9oQBxSyz+ViP76Xo0FPJLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XssSrGjMQlb82vjZi/SoJ3hEaNCZvAD8nDvVugOmgu8=;
	b=tZj+Q3XGDgmVLdYc8wsoF3GOmL9bU63yDb5dzFD8A0BGtKm9k5ryHRpvBYYzGdA7gkSA
	 HoICSBsX44T54Ei9BjpwHapRhvU0XCiXcwif3K4X7T42pFmBAc11Am5k5wFg+5qc6n8Ih
	 HJt4TDZoQ6nZI7GX6EUvR8RFfdcBOZBIB4FvRW7UAqTAXjahbS2OjUKb3jSYp/jELSD3b
	 P3gSYv6jhN2cx9zlSLMlM+0qBbgNZu9ursFe9wbJ0L//Nntd3+K8NdwUzV4sT9y5BmRdz
	 r46ufifChSH6lLiXPbS9x2UaaJJBkEfnSKPLASCNKN/p1xWXbMcUaJbj7Tmh059EMwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sf19EZEu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0188A606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 10:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sf19EZEu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 846F61F0093B;
	Fri, 11 Dec 2026 10:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984178;
	bh=XssSrGjMQlb82vjZi/SoJ3hEaNCZvAD8nDvVugOmgu8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sf19EZEuJ8R9JHZpTLRzaay5+60LksvFyLduAoN/a7WxJ/BPY6Bxfa1Ca4/p4td2X
	 kP4vow1L8zPJtckeUx+ciAoCaSsb2lIObf3tIlrMnWZKM61NPZH0a5Ynh9tKoTApad
	 pDDobFmdRAdzh0PKDAxYb1lJbvDb1pT8d6NKgolm88hqBbrldfF+5e/MT9iI4ZLWJM
	 /SATFxTXFDHyR8a2zvUuWPS9oFKVQEG7p5vTW+1icOwzPmGGlUEcys5wS9fI2DJRtB
	 gnWPNCZdoZLBPnK9UIBY92cA0NW4g9PmiU1yJQ8gVam1iR4+l5XSZhH3y36qsjmRkL
	 NBGm/H3jP3GNw==
Message-ID: <sashiko-outbox-263063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/12] soundwire: mediatek: add common definitions and
 core register access
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211092750.47819-2-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
 <20261211092750.47819-2-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 10:16:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] soundwire: mediatek: commit message claims core transfer code
  absent from diff
- [Low] soundwire: mediatek: duplicates Cadence SoundWire Master IP
  library
- [Low] soundwire: mediatek: MCP_INT_MST_ERR_MASK enables RXWL and omits
  CMD_ERR
--

commit 8e983e5ce2a830b2bd4ead5de4492f28f11d0160
Author: Trevor Wu <trevor.wu@mediatek.com>

soundwire: mediatek: add common definitions and core register access

This commit adds the shared MediaTek SoundWire master headers, MCP register
definitions, core data structures, and MMIO register access helpers.

> Add the shared structures of the MediaTek SoundWire master driver and
> the interface of its controller core, and start the core with the
> register accessors, the command issue and completion handling, the
> SCP address programming, the message preparation and the SoundWire
> message transfer path used by the bus, as well as reading the ping
> status.

[Severity: Medium]
Does the commit message match what this patch actually adds?

mtk-sdw-core.c only defines core_readl(), core_writel(), and core_updatel(),
and mtk-sdw-core.h declares no controller core interface functions beyond
bus_to_core().  The command issue, SCP address programming, message transfe=
r,
and ping status logic described here are absent from this commit.

> diff --git a/drivers/soundwire/mediatek/mtk-sdw-core.h b/drivers/soundwir=
e/mediatek/mtk-sdw-core.h
> new file mode 100644
> index 0000000000000..e65a0f309132b
> --- /dev/null
> +++ b/drivers/soundwire/mediatek/mtk-sdw-core.h
> @@ -0,0 +1,223 @@

[ ... ]

> +#define MCP_CONFIG                  0x0000
> +#define MCP_CONTROL                 0x0004
> +#define MCP_CMDCTRL                 0x0008
> +#define MCP_SSPSTAT                 0x000c
> +#define MCP_FRAMESHAPE              0x0010
> +#define MCP_FRAMESHAPEINIT          0x0014
> +#define MCP_CONFIGUPDATE            0x0018

[Severity: Low]
Could this driver reuse soundwire-cadence (drivers/soundwire/cadence_master=
.c)
instead of redefining the Cadence MCP register map and controller core?

The register offsets, banked DP/PDI layout, and bitfields in mtk-sdw-core.h
match cadence_master.c, and struct mtk_sdw_core mirrors struct sdw_cdns
rather than embedding it.  Maintaining a parallel copy of the Cadence IP co=
re
risks diverging on hardware errata, locking, and interrupt-handling fixes.

[ ... ]

> +#define MCP_INT_RXWL                BIT(2)
> +#define MCP_INT_RXNE                BIT(3)
> +#define MCP_INT_CMD_ERR             BIT(7)

[ ... ]

> +#define MCP_INT_MST_ERR_MASK        (MCP_INT_RXWL | \
> +				     MCP_INT_PARITY_ERR | \
> +				     MCP_INT_DATA_BUS_CLASH | \
> +				     MCP_INT_CTL_BUS_CLASH)

[Severity: Low]
Should MCP_INT_MST_ERR_MASK include MCP_INT_CMD_ERR instead of MCP_INT_RXWL?

MCP_INT_RXWL is the normal RX FIFO watermark interrupt (as in
drivers/soundwire/cadence_master.c), not a bus error, so unmasking it in the
error mask generates spurious interrupts when commands are polled.  At the
same time, omitting MCP_INT_CMD_ERR leaves command error interrupts masked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092750.4781=
9-1-trevor.wu@mediatek.com?part=3D1
