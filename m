Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059096;
	b=QXv02a7DoCw8g9Vo6BPPBSS0Wr0jLRaOHviwuMUXrxHS3OzFl6xz7AO8yePceMi3rzjj
	 fr/FWpuCOt5xAU8d38QxfeP+SgSBzK77/i7uzfaxyuH/wFsPkzAIMQ6MT5wdNzS9NfuWF
	 zaafe3ZbulKkuISyQxfLOkyN/pyDp3LPkDomiHlPKpGELlvCCBVk45LQLscjC9vwvWDRy
	 nOQR1yeslAtINoom+osnHFPp7zxtlZGVIPP9jshjAMp8sfR8hzteros4Yflba9lCTCo6E
	 ahIc91of0V65qq/a1KXTCgwvvKSlEaGj7w5syEBBHNKQ9W0j6NQ2YcOzdmRbv8SxxBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059096;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1/+1JFXE1GFkNUmx/ttmi7Aefv+D85bu9lzmdaD0vmc=;
	b=N1uM7xJwWaGGeNN53Gna7CJ+Geb2NIUVc3qAdHc9ERZtTx7gFCHJEPFQ0Qdz/wYpd4wn
	 8jRln/WgJhQMQS3KHW1tmwwdD895L2RWHp+9O//AdlDWiYbZuP+XD4aDVo7/usr2vPxTt
	 BEz7d6Zu+m5OD4aWLSJl+axffrVkg/uFDM+7Mu2PCQU2oymc79EpvQLzKzAufmemfFZMg
	 Z/T+hCNPC0yI9exPkngfcSZ7gRDPIEvfzbnB0EhkXv0x99CDynII5V4tQ+tbOL4GZ+bev
	 rgSD6SIWURU6bAumeiNbqW4xSfOH0UGPT5Zhc/AxPsUywWB9yBudmUI5J5F2SxfP2dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ADKBonaq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.10
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013010.outbound.protection.outlook.com [40.107.162.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9A6606A32A;
	Mon, 30 Nov 2026 17:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9A6606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ADKBonaq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UzeO/4uSWMa4QnS1KFTu+GeUQBSYcPrPdZuLkRqfGO76ZcTB+YQxfyObLPBK6rkpIJwHVfOZYtfea1e5PyDMIYVKj77PCywhr/ApVSf28gy1l581O/ZSMbUWexm3CUpuo+jI1jOb4ylbpp7AtZgKzmwUNRM7/QFEEVQBHosZN2uW0ONM+vtxNJaDxrY8b+EwOP4f0GVlK/jRO+vQytq76j8ZSQMpcTc1OIlZFkhftU1W4K/ujGnw1xbKN109c8afI5mt+LC9UzmPZabJrFIw5TMqiI7lyQaa7aAYc9qExVunGVmRHEXBcGL7s7gwYorAm4PrXDqid2PX1iorXAmXeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1/+1JFXE1GFkNUmx/ttmi7Aefv+D85bu9lzmdaD0vmc=;
 b=TZ8CycpSnMUlWT/e1cv38XI/9+DY6rCPPOGsYJ9HgS+Cf2z9M3UkkfUtiCQ5noleedM2LOr0nZ+P9rnsfZlmo38joBRGfKJAd1mQptSuho2L0zFHFjua8pxMaDqxsixAJ4iTmEWyOrg6t6B8TciH8dd9pnD2SSB+KcdllMT3LhAI3YeVPUBhCC36DLNdYPlt4S5QudxnowUUy2a4SCqD5USqQg9ZnPpIHe1JtIg04tTBaaGfGUpTUkpYb/xcHt3yo0y6Ls/I7nT35R5OSD4e3aFXj1k6RXIaRuvp+/d9fOGyf8QWIp0gYXVtsNVYdHJGl1qTQgxsdh52YbPh0bzqOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1/+1JFXE1GFkNUmx/ttmi7Aefv+D85bu9lzmdaD0vmc=;
 b=ADKBonaqPNjlGr+uipPKxH63gn1XMnj09oYfCQevXfwOD7UvFM5JtSkL9BqgCLhWh9SfpSSDY+eKeaQcXKJIJYHVVeaSAhZknJht5C8R52wBMeuNWc83j9eKw+d5Oo9iin4DMHizQiuhLBpTS+EfPnjoO83nfEy6r0m8C2i3Za+a4oLMEsOozkAX8mmrnZVylRHjVArTtkm9Pq6hGtSIbnpAyFFv2LykK3k/oBY2KxP2vWdRPEmdgs0RUBdgpXfnq+H8XfhFQIbD8nGUvJH9/VUDxGVleJ6uuPtmXf8TRRV+Xt9JLOWnPUXAwsQsPXSX0H8JKGV39Zi8fE3L73g6Cw==
Received: from DU2PR04CA0312.eurprd04.prod.outlook.com (2603:10a6:10:2b5::17)
 by PA1PR10MB8840.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:453::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 17:18:03 +0000
Received: from DU2PEPF00028D06.eurprd03.prod.outlook.com
 (2603:10a6:10:2b5:cafe::51) by DU2PR04CA0312.outlook.office365.com
 (2603:10a6:10:2b5::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 17:18:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D06.mail.protection.outlook.com (10.167.242.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 17:18:02 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 30 Nov
 2026 18:19:20 +0100
Received: from [10.48.87.64] (10.48.87.64) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 30 Nov
 2026 18:18:01 +0100
Message-ID: <e8344834-5cfd-453e-af28-5a2bc385e582@foss.st.com>
Date: Mon, 30 Nov 2026 18:18:00 +0100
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
Subject: Re: [PATCH 2/3] ASoC: stm32: spdifrx: Fix refcount on sync failure
To: <phucduc.bui@gmail.com>, Mark Brown <broonie@kernel.org>
CC: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, Arnaud Pouliquen
	<arnaud.pouliquen@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	<linux-sound@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
References: <20261127092345.12383-1-phucduc.bui@gmail.com>
 <20261127092345.12383-3-phucduc.bui@gmail.com>
Content-Language: en-US
From: Olivier MOYSAN <olivier.moysan@foss.st.com>
In-Reply-To: <20261127092345.12383-3-phucduc.bui@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D06:EE_|PA1PR10MB8840:EE_
X-MS-Office365-Filtering-Correlation-Id: f2e700e2-a87c-4a51-7715-08df4f05e41e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|56012099006|10067099003|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261022075727099003|261026140227099003|261022105027099003|18002099003|22082099003|4143699003|11063799006|6133799003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	rBnV7cCA0h1kZawkV2Or1uxDrb9iesXp45b9+UbxWbWXkQG6+49kylztqaTkpoIlxwIVATCr7lpfP5Wil8fXmnk+nh0Sd/in3JeNjSORE2mdbjBpWFL8rcAwn15K4qeviXAK8gw7l+Oo8VPxhlsZPA2MSj06e+KrSqRryANyMvlEPpPADaz72A0XlbynDoWQQB1VFIyn1BHmmpwdUlsEMhuzfVGDlJU1/jta+qZEuEgmgTjz1SgRy92AaEUr9TAyFPC4FqZ2T3nxOA0xAMQNC7kscFqkVwPBdmX9OMoje37BcSphmaxZyaTySqym6Z96N1ozLnex5EP/n2nCbvuIAlncV2Ghl+pLj/Nivc9oIQshqv74rGtGniaapsNOsBE8h2lv7K1okRRNAGTfvLqbqmPdZXZT4h1FsWGEnchWuW7LPfUEht9W3SzWOjToavEH8PF/sE4dJtkAzjiT4Idlz9Vco27qjN9XQy/Omu4vAki7IrtBu6xisTBlNJHCChOab7SNWKGJ62LRKsWjz6kBQqarJZJPsygtHq0nqdW0lZa3F9UydPK3pfSYff/agMWaZayDCJ/MRzJ+9puOFB+kVPCyYYifepCfK39C5OsUXO27ZlxQHg8tMn+nG+hj9JJX06Rn6fR68kxEVsEwKgCxu7tkSe0UKr+wHHBg16bJco9uC2uqWwIUW4TWMXhHCm8cEkD0fXRGF4YrmZU7zV4pyw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026140227099003)(261022105027099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GHxHKqRoy+2YxRp6y0XekozESpu3UN1VjMj/BIb0jKCoFWqDjgrZ+COEpPtI3Wy8wQR0lgQts69NlBRNtan1MYUuZdLC2kl5UhrEoO1QZnZM061HZECE9nKU/cdLwUHFa2fqI48OhdPqvxZuyzpVAL7mT9a0rhi5flUkXqn2rfbIl+nuoIEf0edsdirJff346OXCS45dQUMcIAK714xo1pTnadNa2UfI23C6pcH52mqrNGm4Hsz6gk394j6fyq1gpVQa858UWI97xpDtwihiNApN+4Pypy/HEc+XsmWyxB5Tc+cwvQPJXKv2I1GQb5b1CkSkhLEcJnxKd4eHWuYUyckPn+MHJBE4vc84ziuFZkzraqKW0bkTxTY2D8wbdUqyqrYef8CRFsr+1HEnPNmjVobAVshsoiphZhHztaWtl+o+E37MraJQs2PVBWUhAGbc
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:18:02.9427
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f2e700e2-a87c-4a51-7715-08df4f05e41e
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D06.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8840

Hi,

Thanks for your patches.

On 11/27/26 10:23, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Roll back the refcount when starting synchronization fails.
> Disable interrupts if no users remain.
> 
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
> ---
>   sound/soc/stm/stm32_spdifrx.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
> index 467c3c583a00..ba6c715750aa 100644
> --- a/sound/soc/stm/stm32_spdifrx.c
> +++ b/sound/soc/stm/stm32_spdifrx.c
> @@ -358,9 +358,15 @@ static int stm32_spdifrx_start_sync(struct stm32_spdifrx_data *spdifrx)
>   		cr_mask |= SPDIFRX_CR_SPDIFEN_MASK;
>   		ret = regmap_update_bits(spdifrx->regmap, STM32_SPDIFRX_CR,
>   					 cr_mask, cr);
> -		if (ret < 0)
> +		if (ret < 0) {
>   			dev_err(&spdifrx->pdev->dev,
>   				"Failed to start synchronization\n");
> +			spdifrx->refcount--;
> +			if (!spdifrx->refcount)
> +				regmap_update_bits(spdifrx->regmap,
> +						   STM32_SPDIFRX_IMR,
> +						   SPDIFRX_XIMR_MASK, 0);
> +		}
>   	}
>   
>   	return ret;

stm32_spdifrx_start_sync() is called in both control and data path.

The patch fixes the stm32_spdifrx_get_ctrl_data() path but it seems that 
it can break the stm32_spdifrx_trigger path.

If the trigger START fails (on SPDIFRX_CR update), ALSA calls trigger 
STOP and runs stm32_spdifrx_stop() a second time. The refcount goes to 
-1, so stm32_spdifrx_stop() returns early and the spdifrx is never disabled.

An alternate could be to ensure that stm32_spdifrx_stop() is called in 
stm32_spdifrx_get_ctrl_data() when stm32_spdifrx_start_sync() fails.
Below is the suggested change:

--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -322,16 +322,17 @@ static int stm32_spdifrx_start_sync(struct 
stm32_spdifrx_data *spdifrx)
  {
         int cr, cr_mask, imr, ret;

+       guard(spinlock_irqsave)(&spdifrx->lock);
+
+       /* Callers always balance refcount with stm32_spdifrx_stop(). */
+       spdifrx->refcount++;
+
         /* Enable IRQs */
         imr = SPDIFRX_IMR_IFEIE | SPDIFRX_IMR_SYNCDIE | SPDIFRX_IMR_PERRIE;
         ret = regmap_update_bits(spdifrx->regmap, STM32_SPDIFRX_IMR, 
imr, imr);
         if (ret)
                 return ret;

-       guard(spinlock_irqsave)(&spdifrx->lock);
-
-       spdifrx->refcount++;
-
         regmap_read(spdifrx->regmap, STM32_SPDIFRX_CR, &cr);

         if (!(cr & SPDIFRX_CR_SPDIFEN_MASK)) {
@@ -480,7 +481,7 @@ static int stm32_spdifrx_get_ctrl_data(struct 
stm32_spdifrx_data *spdifrx)

         ret = stm32_spdifrx_start_sync(spdifrx);
         if (ret < 0)
-               goto end;
+               goto stop;

         if 
(wait_for_completion_interruptible_timeout(&spdifrx->cs_completion,
  
msecs_to_jiffies(100))
@@ -489,6 +490,7 @@ static int stm32_spdifrx_get_ctrl_data(struct 
stm32_spdifrx_data *spdifrx)
                 ret = -EAGAIN;
         }

+stop:
         stm32_spdifrx_stop(spdifrx);
         stm32_spdifrx_dma_ctrl_stop(spdifrx);

I realize that cleanup path needs to be at least re-ordered.
I will think about another patch to fix this.

Regards
Olivier



