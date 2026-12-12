Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079519;
	b=QlX/4J/lx3UWtM1G3DQDRB/rTQXW+RqMgDaiFqR2gcBrO/bgKRu5xaucq7ssNBL85x0Q
	 0O5ovX+dcK0IjZkDMlncC6gujsR+gqACMQuzlOwU8mDE01+eSYn2iVq1GKO05ExWobFua
	 mHAK0OQ8NgBVPgczR8ei6WSZUCraHF/zmmina1uS1DcgxVGdi3uk30afiSyLmbSpx6oLI
	 NTrr+fuBtx0Z94R2C/+ChUv27GFM+FTyW97b7Gg7LjMBKkdZreoaBOvTobwLHDURj6WNy
	 vXbcimSdCUggf9h+XopOVhDaorvywx0AZYRRwyyVd5ABYFATZKhgnKPYwVtc3gtC8NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=43UNHActfbvoKwfO3/CPUaZH9RtFH073fCPEVib0xzY=;
	b=I6KYiinSsoi8Mf9JLhf1Mkmz8+LjBbVnAs119QjTKoFvCXSYS/wDIC2BSh4Z//OxU1lP
	 wmMm1KbCX6LYXTtXjk7ndsHFWz3iHtgyvLTqDUcG7vCyYxIeCyeKLQalYHqCDwr+tXKpb
	 5E75S5O2YEjph4yE3YxBalSgxVJlKXKmLcw5GE3rU6L6U9h3CXShb0ZwxwPV2daxRsn9w
	 AbFLAMEveOVG1MJDI31guXZCis8QTHpSKN0JuWA0ee8Y3JOZUBYlt8BKvEY6r28DnJYI5
	 +IYBRw5x+NzY4udIPK4sa5vWfVjh9jgUwoE0W8U2smGmJC3Pbv2Oxo4Tb2ds7ai9+Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laxfSm6V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F056D606A327
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 12:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laxfSm6V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4963B1F00936;
	Sat, 12 Dec 2026 12:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797079518;
	bh=43UNHActfbvoKwfO3/CPUaZH9RtFH073fCPEVib0xzY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=laxfSm6Vz2MbBandTEwath2Ht/mNu0oSgj3YV0oJq3mTLhiSrwpygzs3NFY/b1MVz
	 jEWhJBeLkwA7B8HzmY9H7ipHIP0hi4s1HCZLM1XN4oShJekeD2Iz52J1D9kCsf8dv1
	 M1OUyhMgFlnoc7sDpIi5zo+zBr2BR16ZTht1cYc8YhjAR9fJHTzj3OtyFVwuAulU0z
	 zaSEY0Bu+/i9zUApuY5T79D466KxrojxOVGFs2FXVHRay2vX7+w7TtHrIrGOtyDbVj
	 XmOnD5C4sGvApuU+Lxgs7ubXqE129C4C63U3k6eLocEIxmmf5Sgr88xTFFhtFc8jxv
	 KPC3G6z937cqw==
Message-ID: <sashiko-outbox-265547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd934x: correct
 wcd934x_slim_set_hw_params mapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pavel Pisa" <ppisa@pikron.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261212123115.4811-1-ppisa@pikron.com>
References: <20261212123115.4811-1-ppisa@pikron.com>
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
Date: Sat, 12 Dec 2026 12:45:17 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ASoC: wcd934x: RX_PORT_CFG() writes to IRQ regs with 0-based
  port_num
- [High] ASoC: wcd934x: per-port masks break multi-channel SLIMbus port
  grouping
- [Medium] ASoC: wcd934x: uninitialized or stale ret on port validation
  error paths
- [Low] ASoC: wcd934x: missing Fixes trailer on bug-fix commit
--

commit a08321df7a108318f7a46bbe9fd4fff4bd3978ac
Author: Pavel Pisa <ppisa@pikron.com>

> ASoC: codecs: wcd934x: correct wcd934x_slim_set_hw_params mapping
>
> The code ch->port directly for WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0
> indexing, but the logical RX port numbers are shifted
> by WCD934X_RX_START offset (16). The unrelated registers
> has been accessed by this mistake.
>
> The logic does not check and accumulate multichannel
> bit masks correctly when two channels are mapped
> to the single port.
>
> The register access macros would break if there
> an expression is used in the port number parameter.
>
> Signed-off-by: Pavel Pisa <ppisa@pikron.com>

[Severity: Low]
This fixes the WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0() register indexing in
wcd934x_slim_set_hw_params().  Should this include:

  Fixes: a61f3b4f476e ("ASoC: wcd934x: add support to wcd9340/wcd9341 codec=
")

[ ... ]

> diff --git a/sound/soc/codecs/wcd934x.c b/sound/soc/codecs/wcd934x.c
> index f274b24c58a75..194301e6f1ccc 100644
> --- a/sound/soc/codecs/wcd934x.c
> +++ b/sound/soc/codecs/wcd934x.c
> @@ -1692,7 +1692,8 @@ static int wcd934x_slim_set_hw_params(struct wcd934=
x_codec *wcd,
>  	struct list_head *slim_ch_list =3D &dai_data->slim_ch_list;
>  	struct slim_stream_config *cfg =3D &dai_data->sconfig;
>  	struct wcd934x_slim_ch *ch;
> -	u16 payload =3D 0;
> +	u8 rx_multi_mask[WCD934X_RX_MAX] =3D {0};
> +	u16 tx_multi_mask[WCD934X_TX_MAX] =3D {0};
>  	int ret, i;

[ ... ]

>  	list_for_each_entry(ch, slim_ch_list, list) {
> +		unsigned int port_num;
>  		cfg->chs[i++] =3D ch->ch_num;
>  		if (direction =3D=3D SNDRV_PCM_STREAM_PLAYBACK) {
> +			if (ch->port < WCD934X_RX_START) {
> +				dev_err(wcd->dev, "%s: RX port %d < WCD934X_RX_START\n",
> +					__func__, ch->port);
> +				goto err;
> +			}
> +			port_num =3D ch->port - WCD934X_RX_START;
> +			if (port_num >=3D ARRAY_SIZE(rx_multi_mask)) {
> +				dev_err(wcd->dev, "%s: RX port %d exceeds WCD934X_RX_MAX\n",
> +					__func__, ch->port);
> +				goto err;
> +			}

[Severity: Medium]
Do these new port-range checks (and the matching TX checks below) jump to
err without setting ret?

ret is uninitialized before the loop, so failing on the first iteration
returns an uninitialized stack value and can trigger -Wmaybe-uninitialized.
Failing on a later iteration returns 0 from the prior regmap_write() after
freeing cfg->chs and skipping slim_stream_allocate(), leaving
dai_data->sruntime unset for wcd934x_trigger().  Assigning ret =3D -EINVAL
before each goto err would fix this.

> +			rx_multi_mask[port_num] |=3D BIT(ch->shift);
> +			dev_dbg(wcd->dev, "%s: RX port=3D%u ch=3D%u shift=3D%u mask=3D%u\n",
> +				__func__, ch->port, ch->ch_num, ch->shift, rx_multi_mask[port_num]);
> +
>  			/* write to interface device */
>  			ret =3D regmap_write(wcd->if_regmap,
> -			   WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(ch->port),
> -			   payload);
> +			   WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(port_num),
> +			   rx_multi_mask[port_num]);

[Severity: High]
Does replacing the stream-wide payload with per-port rx_multi_mask[] (and
tx_multi_mask[] below) break multi-channel SLIMbus port grouping?

Every entry in wcd->rx_chs[] and wcd->tx_chs[] has a distinct port and
shift (via WCD934X_SLIM_RX_CH() and WCD934X_SLIM_TX_CH()), so each port's
MULTI_CHNL register now gets only its own BIT(port_num) instead of the
combined mask of all ports in the stream.  This regresses multi-channel
capture and prevents the hardware from synchronizing peer ports in stereo
playback.

Also, even if two channels shared a port, writing MULTI_CHNL and PORT_CFG
inside the accumulation loop would enable the port with a partial mask on
the first channel.

[ ... ]

>  			/* configure the slave port for water mark and enable*/
>  			ret =3D regmap_write(wcd->if_regmap,
> -					WCD934X_SLIM_PGD_RX_PORT_CFG(ch->port),
> +					WCD934X_SLIM_PGD_RX_PORT_CFG(port_num),
>  					WCD934X_SLIM_WATER_MARK_VAL);

[Severity: High]
Does passing 0-based port_num to WCD934X_SLIM_PGD_RX_PORT_CFG() write
WCD934X_SLIM_WATER_MARK_VAL to the SLIMbus port interrupt registers instead
of the RX port configuration registers?

WCD934X_SLIM_PGD_RX_PORT_CFG(p) is defined as (0x30 + (p)) because it
previously took ch->port, which already includes the WCD934X_RX_START
(0x10) offset, while 0-based RX port config starts at
WCD934X_SLIM_PGD_PORT_CFG(p) (0x40 + (p)).

On every playback stream setup, passing port_num in 0..7 writes 0x05 to
0x30..0x37, clobbering the RX/TX port interrupt enable registers 0x30..0x33
concurrently used by wcd934x_slim_irq_handler() and
wcd934x_codec_enable_int_port(), while leaving the RX port watermark and
enable registers (0x40..0x47) unconfigured.  Either update
WCD934X_SLIM_PGD_RX_PORT_CFG(p) to use base 0x40 or use
WCD934X_SLIM_PGD_PORT_CFG(port_num).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212123115.4811=
-1-ppisa@pikron.com?part=3D1
