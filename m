Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101870;
	b=EF4C76nArnXxJ9EtcKRb1QpBaxF0+CjwxnUIGoMu7ube/xnywVdRl6sQixH1qt9P7m+F
	 E6UEXOSPHlgm4zP70Iw7BWTYoZYvzAZRsDAOKmFAxCDhcFQdoVhFJwQ3Zkai2x1kRkcp5
	 mf26Egxkjevi1vjUs71QzeFY3kogC/VpNHP9qyQsqLVZ3Uq/n359m6c8Q18nw6fSvO/kL
	 12H9De3oTGpq7QP5mAV/Dbqee/tIvXpA5CVvVoaQlvv5T0zuMtj730g1pQZ9wEBBKDOb4
	 hVCd27nXEGi80jgjAHn0JVJHQ0Y6QwKMA72C3f6jG5BkI4MkLfB/ZRUYlcJs7Vehd7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101870;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MTmyf7JvZMXL57PraDvo1SlBI79vxSNaASgVSNdCIOE=;
	b=XceKMmBBHcQfq/RzJ3kD1mmVA5hh8rcmNit7bZw3RchCLDqm/6tHFEgZXfxZuNZi+Xow
	 v/OH4r/RoWrLa7hoplpYsDzPybabI9Wsu7/5HmNQ4jTKCsTvSxRuZAUjV1e7+UxbTw80U
	 2NB11ulxb37iGSPIXp2qgO54kuUbVbQXo3dJsgWYFN9x1MwYCuCw03y2Llj3bNLcJuW1G
	 jRPEbo2+WUQTOj48Bw4qY4ndrY/y1M39l4gB/ICKmrURdEaS+u8cLTaTm7ITBzIqevcP8
	 SX09ocZjaYGDFQrPD2HLAr5xIaq4D3iUnaJv5bYXivnbFSyeMioEsSGB6fB2topSpaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b="RHJQX/sg";
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3DF606A31A;
	Sat, 12 Dec 2026 18:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E3DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=RHJQX/sg
Received: from [IPV6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd] (unknown [IPv6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id 6DC3E53401E9;
	Sat, 12 Dec 2026 19:57:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1797101867;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=MTmyf7JvZMXL57PraDvo1SlBI79vxSNaASgVSNdCIOE=;
	b=RHJQX/sggY8QPAAKwGHAVX8HO5a/r/uLMKgWZntYSrdcgQHYJrr8MoMCxKg4F8KDA96kpE
	3bA01ePZcGEzDISwN+m5+zSspsBEfjKin0xxVua0OfUhjM2ufQjdjeuz2naeMxFL6iw8tV
	mP2Jkukw0sxOVYP+q/PRG6CYdcr6sNE=
Message-ID: <a4859da5-419c-4594-bbb8-b22d583f3f65@ixit.cz>
Date: Sat, 12 Dec 2026 19:57:46 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ASoC: codecs: wcd934x: correct
 wcd934x_slim_set_hw_params mapping
To: Pavel Pisa <ppisa@pikron.com>, linux-sound@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
 Mark Brown <broonie@kernel.org>, Shen Xiaopeng <doloers@hotmail.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Takashi Iwai <tiwai@suse.de>, Lee Jones <lee@kernel.org>
References: <20261212163340.9419-1-ppisa@pikron.com>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <20261212163340.9419-1-ppisa@pikron.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/2026 17:33, Pavel Pisa wrote:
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
> ---
> Changes in v2:
> - resolved problem with WCD934X_SLIM_PGD_RX_PORT_CFG shifted indexing
> - ensure that WCD934X_SLIM_PGD_RX_PORT_CFG and WCD934X_SLIM_PGD_TX_PORT_CFG
>    registers are assigned only once
> - optimized stack usage by only one multi_mask array use, only one
>    direction is possible during given wcd934x_slim_set_hw_params() call
> 
>   include/linux/mfd/wcd934x/registers.h | 21 +++++---
>   sound/soc/codecs/wcd934x.c            | 75 +++++++++++++++++++++++----
>   2 files changed, 77 insertions(+), 19 deletions(-)
> 
> diff --git a/include/linux/mfd/wcd934x/registers.h b/include/linux/mfd/wcd934x/registers.h
> index 76a943c83c630..43d0a1ad52f86 100644
> --- a/include/linux/mfd/wcd934x/registers.h
> +++ b/include/linux/mfd/wcd934x/registers.h
> @@ -559,6 +559,8 @@
>   #define WCD934X_WINDOW_LENGTH					0x100
>   
>   /* SLIMBUS Slave Registers */
> +/* The HW indexing in registers layout and bitfields is RX 0..15, TX 16..31 */
> +/* The external SoC mapping is vice versa, which is reflected by WCD934X_RX_START */
>   #define WCD934X_SLIM_PGD_PORT_INT_EN0				0x30
>   #define WCD934X_SLIM_PGD_PORT_INT_STATUS_RX_0			0x34
>   #define WCD934X_SLIM_PGD_PORT_INT_STATUS_RX_1			0x35
> @@ -570,15 +572,18 @@
>   #define WCD934X_SLIM_PGD_PORT_INT_CLR_TX_1			0x3B
>   #define WCD934X_SLIM_PGD_PORT_INT_RX_SOURCE0			0x60
>   #define WCD934X_SLIM_PGD_PORT_INT_TX_SOURCE0			0x70
> -#define WCD934X_SLIM_PGD_RX_PORT_CFG(p)				(0x30 + p)
> -#define WCD934X_SLIM_PGD_PORT_CFG(p)				(0x40 + p)
> -#define WCD934X_SLIM_PGD_TX_PORT_CFG(p)				(0x50 + p)
> -#define WCD934X_SLIM_PGD_PORT_INT_SRC(p)			(0x60 + p)
> -#define WCD934X_SLIM_PGD_PORT_INT_STATUS(p)			(0x80 + p)
> -#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(p)		(0x100 + 4 * p)
> +/* The local, HW matching, SLIM bus indexing expected, RX 0..15, TX 16..31 */
> +#define WCD934X_SLIM_PGD_PORT_CFG(p)				(0x40 + (p))
> +/* The port numbers without WCD934X_RX_START should be used as index */
> +#define WCD934X_SLIM_PGD_RX_PORT_CFG(p)				(0x40 + (p))
> +#define WCD934X_SLIM_PGD_TX_PORT_CFG(p)				(0x50 + (p))
> +#define WCD934X_SLIM_PGD_PORT_INT_SRC(p)			(0x60 + (p))
> +#define WCD934X_SLIM_PGD_PORT_INT_STATUS(p)			(0x80 + (p))
> +#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(p)		(0x100 + 4 * (p))
>   /* ports range from 10-16 */
> -#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(p)		(0x101 + 4 * p)
> -#define WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(p)		(0x140 + 4 * p)
> +#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(p)		(0x101 + 4 * (p))
> +#define WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(p)		(0x140 + 4 * (p))
> +#define WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_1(p)		(0x141 + 4 * (p))
>   
>   #define SLIM_MANF_ID_QCOM			0x217
>   #define SLIM_PROD_CODE_WCD9340			0x250
> diff --git a/sound/soc/codecs/wcd934x.c b/sound/soc/codecs/wcd934x.c
> index f274b24c58a75..a697b1b0ffd00 100644
> --- a/sound/soc/codecs/wcd934x.c
> +++ b/sound/soc/codecs/wcd934x.c
> @@ -1692,7 +1692,7 @@ static int wcd934x_slim_set_hw_params(struct wcd934x_codec *wcd,
>   	struct list_head *slim_ch_list = &dai_data->slim_ch_list;
>   	struct slim_stream_config *cfg = &dai_data->sconfig;
>   	struct wcd934x_slim_ch *ch;
> -	u16 payload = 0;
> +	u16 multi_mask[MAX((int)WCD934X_RX_MAX, (int)WCD934X_TX_MAX)] = {0};

This line looks kinda brutal to me :) maybe using #define for this?

>   	int ret, i;
>   
>   	cfg->ch_count = 0;
> @@ -1702,7 +1702,6 @@ static int wcd934x_slim_set_hw_params(struct wcd934x_codec *wcd,
>   	/* Configure slave interface device */
>   	list_for_each_entry(ch, slim_ch_list, list) {
>   		cfg->ch_count++;
> -		payload |= 1 << ch->shift;
>   		cfg->port_mask |= BIT(ch->port);
>   	}
>   
> @@ -1712,39 +1711,93 @@ static int wcd934x_slim_set_hw_params(struct wcd934x_codec *wcd,
>   
>   	i = 0;
>   	list_for_each_entry(ch, slim_ch_list, list) {
> +		unsigned int port_num;
>   		cfg->chs[i++] = ch->ch_num;
>   		if (direction == SNDRV_PCM_STREAM_PLAYBACK) {
> +			if (ch->port < WCD934X_RX_START) {
> +				dev_err(wcd->dev, "%s: RX port %d < WCD934X_RX_START\n",
> +					__func__, ch->port);
> +				ret = -EINVAL;
> +				goto err;
> +			}
> +			port_num = ch->port - WCD934X_RX_START;
> +			if (port_num >= WCD934X_RX_MAX) {
> +				dev_err(wcd->dev, "%s: RX port %d exceeds WCD934X_RX_MAX\n",
> +					__func__, ch->port);
> +				ret = -EINVAL;
> +				goto err;
> +			}
> +			multi_mask[port_num] |= BIT(ch->shift);
> +			dev_dbg(wcd->dev, "%s: RX port=%u ch=%u shift=%u mask=%u\n",
> +				__func__, ch->port, ch->ch_num, ch->shift, multi_mask[port_num]);
> +		} else {
> +			if (ch->port >= WCD934X_RX_START) {
> +				dev_err(wcd->dev, "%s: TX port %d >= WCD934X_RX_START\n",
> +					__func__, ch->port);
> +				ret = -EINVAL;
> +				goto err;
> +			}
> +			port_num = ch->port;
> +			if (port_num >= WCD934X_TX_MAX) {
> +				dev_err(wcd->dev, "%s: TX port %d exceeds WCD934X_TX_MAX\n",
> +					__func__, ch->port);
> +				ret = -EINVAL;
> +				goto err;
> +			}
> +			multi_mask[port_num] |= BIT(ch->shift);
> +			dev_dbg(wcd->dev, "%s: TX port=%u ch=%u shift=%u mask=%u\n",
> +				__func__, ch->port, ch->ch_num, ch->shift, multi_mask[port_num]);
> +		}
> +	}
> +
> +	if (direction == SNDRV_PCM_STREAM_PLAYBACK) {
> +		for (i = 0; i < WCD934X_RX_MAX; i++) {
> +			if (multi_mask[i] == 0)
> +				continue;
> +
>   			/* write to interface device */
>   			ret = regmap_write(wcd->if_regmap,
> -			   WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(ch->port),
> -			   payload);
> +					WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(i),
> +					multi_mask[i] & 0x00FF);

Current convetion is using lowercase for hex, e.g. 0xff (I would omit the zeroes 
too).

> +
> +			if (ret < 0)
> +				goto err;
> +
> +			ret = regmap_write(wcd->if_regmap,
> +					WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_1(i),
> +					(multi_mask[i] & 0xFF00) >> 8);

Ditto, etc., etc..

David

>   
>   			if (ret < 0)
>   				goto err;
>   
>   			/* configure the slave port for water mark and enable*/
>   			ret = regmap_write(wcd->if_regmap,
> -					WCD934X_SLIM_PGD_RX_PORT_CFG(ch->port),
> +					WCD934X_SLIM_PGD_RX_PORT_CFG(i),
>   					WCD934X_SLIM_WATER_MARK_VAL);
>   			if (ret < 0)
>   				goto err;
> -		} else {
> +		}
> +	} else {
> +		for (i = 0; i < WCD934X_TX_MAX; i++) {
> +			if (multi_mask[i] == 0)
> +				continue;
> +
>   			ret = regmap_write(wcd->if_regmap,
> -				WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(ch->port),
> -				payload & 0x00FF);
> +					WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(i),
> +					multi_mask[i] & 0x00FF);
>   			if (ret < 0)
>   				goto err;
>   
>   			/* ports 8,9 */
>   			ret = regmap_write(wcd->if_regmap,
> -				WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(ch->port),
> -				(payload & 0xFF00) >> 8);
> +					WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(i),
> +					(multi_mask[i] & 0xFF00) >> 8);
>   			if (ret < 0)
>   				goto err;
>   
>   			/* configure the slave port for water mark and enable*/
>   			ret = regmap_write(wcd->if_regmap,
> -					WCD934X_SLIM_PGD_TX_PORT_CFG(ch->port),
> +					WCD934X_SLIM_PGD_TX_PORT_CFG(i),
>   					WCD934X_SLIM_WATER_MARK_VAL);
>   
>   			if (ret < 0)

