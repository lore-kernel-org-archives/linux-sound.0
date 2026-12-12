Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093925;
	b=UYGTSzGFsL7ZZHoFD1spQ5YAdgLbhnYelbzI8yzqcJ8ZJSmEAZY/vgDzwQJ1bkJQOBed
	 C24nsP5F9SG9xF2Ql0EUGmDfwoslbZiVmi62rM5FQbLeWlULRbBwrPqBUJDVbtcD46fmx
	 tI06g2yC8kP2vO/iU6NeZR47MlecM8w9yF8EoXUpyCPWYGMYyJjV5nZj7ZXslPW0mbFIk
	 LuihqsclSBDQR13H0kAoYIHL4XQfP1TQXQ7ms9BHzx2V5itXwzQsx6PtAN/NFNtcfni7a
	 kKY1ps7lrF3iOP55jlqEj9mrLk+XGgkr/AMzdadktxfkJRU/2hGN4rJc0BbF8BjI+ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WBtMtvV1s6x57nrMKdRGBateTOSHPHEyEBZ85psJxtk=;
	b=W77r24HTOw5xqYPrsvkaTO4ujl+2BDfNCrP4W+z6yabHpARHcz1CM8w0v/EL/0xR8ZaD
	 /Bgd5Po9HlKxaUrFtnvudNnfW3VVeukSgA4hCSoyfkYFNdrQ+8SSJREDKM6x8FfjWF7rx
	 5g1cDasCD/8fBmz620fVRdJu/9iDgkLvSMVIpZQRRqx61Hf9M8byTF/4xTV3TcJO9xG1d
	 WoSdReDkgAvG/WC4kjQ3O2QJ2RVavWlnEpZOSbSjZssgxgwzkVyGFQOmIdm2Ey5Va6Fay
	 6rgI31uSkOt2qEdxMbUse4+TOv+E/oJ5/HlEBad3+7tgQVzhjJLtdIxOzgE0CuEIa3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJOqLBXt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7366B606A325
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 16:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJOqLBXt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9B41F00936;
	Sat, 12 Dec 2026 16:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093925;
	bh=WBtMtvV1s6x57nrMKdRGBateTOSHPHEyEBZ85psJxtk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OJOqLBXtqsAneF4rdHF3DErmOx5dm3N1NKk3qJUNcEdl6Pslc8CHYP7qOUpwWQo2s
	 renBM6/qORG7jhN+50Nq0azcJAsM3u7J4rTBJ2SUrGD0uUZLM6gLEaGX2U8yohyhMY
	 y3By/4L5lWRPmIB3GX5Sg8ZLd0ZbJVlW2MANUfRnvYGip8lK0B/i2U+F96VMEey9ZL
	 PcRp30uV7zkUpGmUMLK+pfeuizexkeosDPNJBHV7mls0k7XaqohN50OJKJrmFvgoFC
	 KQQWLiz0oUMZJfD/Y/+quiggqHXUPu9KsHaWx7cYVJHP3hDPCTVjwod0o2Q1QjcUUL
	 RGzT2Ol+no0+w==
Message-ID: <sashiko-outbox-265808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: codecs: wcd934x: correct
 wcd934x_slim_set_hw_params mapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pavel Pisa" <ppisa@pikron.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261212163340.9419-1-ppisa@pikron.com>
References: <20261212163340.9419-1-ppisa@pikron.com>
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
Date: Sat, 12 Dec 2026 16:45:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ASoC: wcd934x: per-port multi_mask breaks SLIMbus multi-channel
  grouping
- [Low] mfd: wcd934x: comment misclassifies PORT_INT_SRC/STATUS index
  space
- [Low] ASoC: wcd934x: missing Fixes trailer on SLIMbus register
  indexing bug fix
--

commit afba80357fb12b3fa0a13d67ebab6178acd54221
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
This fixes the shifted RX port register indexing in
wcd934x_slim_set_hw_params() and the SLIMbus PGD macro definitions.
Should this include:

  Fixes: a61f3b4f476e ("ASoC: wcd934x: add support to wcd9340/wcd9341 codec=
")
  Fixes: 6ac7e4d7ad70 ("mfd: wcd934x: Add support to wcd9340/wcd9341 codec")

> diff --git a/include/linux/mfd/wcd934x/registers.h b/include/linux/mfd/wc=
d934x/registers.h
> index 76a943c83c630..43d0a1ad52f86 100644
> --- a/include/linux/mfd/wcd934x/registers.h
> +++ b/include/linux/mfd/wcd934x/registers.h

[ ... ]

> @@ -570,15 +572,18 @@
>  #define WCD934X_SLIM_PGD_PORT_INT_CLR_TX_1			0x3B
>  #define WCD934X_SLIM_PGD_PORT_INT_RX_SOURCE0			0x60
>  #define WCD934X_SLIM_PGD_PORT_INT_TX_SOURCE0			0x70
> -#define WCD934X_SLIM_PGD_RX_PORT_CFG(p)				(0x30 + p)
> -#define WCD934X_SLIM_PGD_PORT_CFG(p)				(0x40 + p)
> -#define WCD934X_SLIM_PGD_TX_PORT_CFG(p)				(0x50 + p)
> -#define WCD934X_SLIM_PGD_PORT_INT_SRC(p)			(0x60 + p)
> -#define WCD934X_SLIM_PGD_PORT_INT_STATUS(p)			(0x80 + p)
> -#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(p)		(0x100 + 4 * p)
> +/* The local, HW matching, SLIM bus indexing expected, RX 0..15, TX 16..=
31 */
> +#define WCD934X_SLIM_PGD_PORT_CFG(p)				(0x40 + (p))
> +/* The port numbers without WCD934X_RX_START should be used as index */
> +#define WCD934X_SLIM_PGD_RX_PORT_CFG(p)				(0x40 + (p))
> +#define WCD934X_SLIM_PGD_TX_PORT_CFG(p)				(0x50 + (p))
> +#define WCD934X_SLIM_PGD_PORT_INT_SRC(p)			(0x60 + (p))
> +#define WCD934X_SLIM_PGD_PORT_INT_STATUS(p)			(0x80 + (p))

[Severity: Low]
Should WCD934X_SLIM_PGD_PORT_INT_SRC() and
WCD934X_SLIM_PGD_PORT_INT_STATUS() be grouped under the unified HW index
comment with WCD934X_SLIM_PGD_PORT_CFG() instead?

WCD934X_SLIM_PGD_PORT_INT_RX_SOURCE0 is 0x60 and
WCD934X_SLIM_PGD_PORT_INT_TX_SOURCE0 is 0x70, and
wcd934x_slim_irq_handler() indexes 0x60 + j with unified HW indices 0..15
for RX and 16..31 for TX.  Passing a 0-based TX port index as the comment
above suggests would access RX interrupt registers instead of TX ones.

[ ... ]

> diff --git a/sound/soc/codecs/wcd934x.c b/sound/soc/codecs/wcd934x.c
> index f274b24c58a75..a697b1b0ffd00 100644
> --- a/sound/soc/codecs/wcd934x.c
> +++ b/sound/soc/codecs/wcd934x.c
> @@ -1692,7 +1692,7 @@ static int wcd934x_slim_set_hw_params(struct wcd934=
x_codec *wcd,
>  	struct list_head *slim_ch_list =3D &dai_data->slim_ch_list;
>  	struct slim_stream_config *cfg =3D &dai_data->sconfig;
>  	struct wcd934x_slim_ch *ch;
> -	u16 payload =3D 0;
> +	u16 multi_mask[MAX((int)WCD934X_RX_MAX, (int)WCD934X_TX_MAX)] =3D {0};
>  	int ret, i;

[ ... ]

> +			multi_mask[port_num] |=3D BIT(ch->shift);

[ ... ]

> +	if (direction =3D=3D SNDRV_PCM_STREAM_PLAYBACK) {
> +		for (i =3D 0; i < WCD934X_RX_MAX; i++) {
> +			if (multi_mask[i] =3D=3D 0)
> +				continue;
> +
>  			/* write to interface device */
>  			ret =3D regmap_write(wcd->if_regmap,
> -			   WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(ch->port),
> -			   payload);
> +					WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(i),
> +					multi_mask[i] & 0x00FF);
> +
> +			if (ret < 0)
> +				goto err;
> +
> +			ret =3D regmap_write(wcd->if_regmap,
> +					WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_1(i),
> +					(multi_mask[i] & 0xFF00) >> 8);

[ ... ]

>  			ret =3D regmap_write(wcd->if_regmap,
> -				WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(ch->port),
> -				payload & 0x00FF);
> +					WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(i),
> +					multi_mask[i] & 0x00FF);
>  			if (ret < 0)
>  				goto err;
> =20
>  			/* ports 8,9 */
>  			ret =3D regmap_write(wcd->if_regmap,
> -				WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(ch->port),
> -				(payload & 0xFF00) >> 8);
> +					WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(i),
> +					(multi_mask[i] & 0xFF00) >> 8);

[Severity: High]
Does replacing the stream-wide payload with per-port multi_mask[] break
SLIMbus multi-channel port grouping?

WCD934X_SLIM_RX_CH() and WCD934X_SLIM_TX_CH() set port_num =3D=3D ch->shift
1:1, and slim_stream_prepare() maps one SLIMbus channel per port bit, so
two channels never share a single port.  Each active multi_mask[i]
therefore holds only BIT(i), and MULTI_CHNL_0/1 receives only the port's
own bit instead of the combined bitmask of all ports in slim_ch_list.

On any multi-channel stream such as stereo playback or multi-mic capture,
peer port bits are dropped (e.g., 0x01 on port 0 and 0x02 on port 1
instead of 0x03 on both), regressing multi-channel TX capture and leaving
RX ports ungrouped.  Keeping a single combined payload bitmask (as in
wcd9335_slim_set_hw_params()) and writing it to each active port's
MULTI_CHNL_0/1 registers preserves multi-channel grouping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212163340.9419=
-1-ppisa@pikron.com?part=3D1
