Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394997;
	b=McZ1IGBL4w/3ZmSd557r43opxz8xATVQsGG3eXHEN4ETuNPTraZ75v+IrzwBxXE3azjN
	 8LTibW+4dVW/7OA14uAi+OrvIG4w7lZ9bHi45BWdKEcpGaIHYcz6Jyje6zUPpdO951+AP
	 Yxi7pQo9uyrIYA4FmY+BBYJ4ObYWbQC5/mo7qGR6sZMxaOC3qHp1vmRlVHJvcz2vfmBj9
	 2AfRSgTgly1H80RYcBXCmtxyyfI631Hl/K4jPQegXuIbwhmSdY1ngIp8ZKBK3D06MBvw4
	 em9C8JYhgZAWeUY/uTIFHyO0w5Ax6ydPq6bvqhYm9OZq0owbEdKGcdJ58WRXHNFXMiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394997;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:
	 Subject:User-Agent:To:Cc:In-Reply-To:References:Content-Type:Date:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=PlD5GxFKXTv49JrU/D9+OpG3xM/4l5I2nuEtUm400dI=;
	b=qqMknkLjvVL9c9UvqMYZMTo335xfGkLp5MOiSdRRVlLBK2febTZ2YlrXE9NrKOJqzdsl
	 o/vJZNEd3Xn1UPR5Xtqu2KxT1/pjO+j6GcAT1WO3hkl6CybOG6s5UTK2m+v6KhFZFSvqW
	 N/PLs+cXsknQUjI2e65JvzrrMGmKnPKqFVKuDW6gjBAG4pQpkI9qBdnde7nibVY4SrY8r
	 TkufTjwoduDGxEJQ5NIVZCX+8BONAFWzopflfjfuPa5oVO/T7c3k738s5KFEPTciEtq/Z
	 rlhqqoOazhCQZfoP2dPdi7d+WgwJgO2n+Aq3+5iTw8EUDnzj61S0Q1zEHKQX0gkqRPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NdCdIpTk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.45
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011045.outbound.protection.outlook.com [52.101.125.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C136606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C136606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NdCdIpTk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nYjvMtajdzXAvQGgPiYHsOmdvweBuN7PNK/Me2QVVXcAutYnJmYacreXc8N2ESERKt+0eBcTPlbuA5YJnbcGE7cb0WhORgaSTLNTzltjYoqAMXZ7Pu3i0Zd2oEF3SV9+P3jZdlOwG+MGKR4KOOZGdtnDqOonNklp/aQLU/hC6ME6GQ5Nm4Sxw3mOOm7pSD93ZxBI34i5Fgn4J2i1mZv8ihGqoZxo/qtqaM4SFAaeJt9IT1oTEa7jdqRxzT3tUtfqQXmR6H+yDZ6zJxyipaatoc+PIALI5FOkOJiOV8iPPT7vbibhDjNGjnSzvhhbMfe641x+z9atb4ytsZ4g9ZxByA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PlD5GxFKXTv49JrU/D9+OpG3xM/4l5I2nuEtUm400dI=;
 b=srhSnj+13lGUJcdSPcSbnogyYrw27HVwUMP4TtPUDfKnN3I/ezT8veCLyWvSvh7/hBZLzgxR1mahE83FDSWJmqOgUnqVSDXEdGe+ZapwRENWW2e9PPRDKB6/n+vaTq5UqPtJ7NfXeB1c7fcjIGMTwg7PoGaP2FMelggbLJnHyYTmEqN5YWiflWFsCNv9jJ4pp+B1xzYiWiRlthNOQcaJ+F3zTTDWuZtX1EWyiPCsxkV6HL+rZmpV4vbzZsAjxzsn/Jij7cPkaMXZlNuronrhxxXEjjmQ+3N777arnrONTlKXqr2a4xny3v/SDetg+WI6IMBsVwy6XD56rO+dSBNDmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PlD5GxFKXTv49JrU/D9+OpG3xM/4l5I2nuEtUm400dI=;
 b=NdCdIpTkNyoiP+c/WciADCTYL3JDlpsJBAYXUCAnop0DN92JKvhIheD3vZviyl3lu5xZ0t8Z7kYQxFxKc8SOq5A/8TwqYkVBDO/4zmfDcbzAVPW2Kcst6XEIM8W+IwF5UGNW7d6g5eN4IzCfUdqO9f2qzc0+o9JEnf4VH+PeoyU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB10004.jpnprd01.prod.outlook.com
 (2603:1096:400:1e8::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 04:23:14 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:23:12 +0000
Message-ID: <87v74tyhu8.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 25/26] ASoC: soc-card: tidyup for_each_card_dapms()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:23:12 +0000
X-ClientProxiedBy: OS7PR01CA0026.jpnprd01.prod.outlook.com
 (2603:1096:604:24f::11) To OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB10004:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a2c6199-0ca1-4cb1-a142-08df5b2c4c08
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|56012099006|11063799006|18002099003|22082099003|261026121527099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	YuHujXqHBdIqXr0hPxeB7JFGTgFxu/G2AH0S9Zx+EjZzUxanTozWkZR2Cjfl7VSrmng05JaQKjJF56GYgRU2Qds2I0FjT2bth+buM+4zlLJDsbbxgKKr4CD8G07W1g37RirP6xAaSgPQKtdUJcpjb0BR6FgSWZBXK1nul7trXbQDD57Qi/hsam21wGR3Gs61vQdQ8BRw/PzwvMJYhwwEPQxAqsqV2UdZFeIAWVjcWFFHcyc1WqDa+jhWA42+VniMY2k343lDITu1By+FBxzyzEdy0CGD9q1gMk1KIklCAK9C9Vei7MJ6xo8g1HjdSq0tRfDS4oEReKC2Fg95U1/RDYgINskFdQUD36RpBmr6q8D1shO/jAUgbEeDdw7qm5CwGGBE9ixDKmJaZwTNoX/uRpzBRTZtnzBeR3hRt9E4r6pvaxnCgGpQWr+Dqdk9EkfbalooQppqqxO/P4LDbJU6oPslB2onXDjCSIZfS2JdpfkY2IG8bkamEGbqy11PD/C4U39OATaWd9E8FMaW9Bz0aFm9QmWCpf/ETSS0zTtgth3h8ZSZV019K9lyFXXZSM5izAFOrDfan2TWgZgISdWlOv8hWkscWbQwzDPIxhmw+AH/12e2TZPgNfamKPMgL6qenG9bPqLlzKWkVnDIr0zBtT24JQYfRGF9CqPuXAA+sIr6DSEsO5MxMfnKR7UrFklvr022Z+Py9alIRt8/jyT2ev4m5aQ1PtdZDC0P96y02j4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?07k4jH7YYfDwcYMXQGcrAI7NtSETNFHNR+VybTQuIPdkxftSIWyRu+rdRXUe?=
 =?us-ascii?Q?wMuX+fFlah+XUQjDes+t0qiVyRpp9KXOmsCXMVqameQLZwM1PX5qVlPCOYD8?=
 =?us-ascii?Q?QO39pP1tgoGrYU1BB0J8fz1uhHiiuBMg4TW66zbU2M9KgA8xyJNxy1XdmJHz?=
 =?us-ascii?Q?BeM23biSKummjG+T1QlgEqZe/pnvN2PXSrmGLZjChbJYeD6pM7Jx8V29ZwS5?=
 =?us-ascii?Q?Xb9n92pMsEOUqRuYl1Ssw0L6rKybJZPNY7FFFBIoQ2g2NGEtMu/8z4uPw0wi?=
 =?us-ascii?Q?PqueSEggGgYtdDAVEoHDMaRuAw6s/W15CkJVYzBy0JqyxktDvKT3gTt6OdZE?=
 =?us-ascii?Q?VR2iIapsQ0K7rvES5g4y6W8yoVqw/qCyS5vH8pI8GliE+VBWHsHt99nzWRms?=
 =?us-ascii?Q?m4trSaQOLUp8LLchbG3vQc3MJwYhWimaJxXmTD0eUS8BX3ERE9uOTpDce05O?=
 =?us-ascii?Q?ZdL88wANQ50M2G95D2ZM0jQvxE5K1HyGpd2V91bCFt0JvxO+lkMuOq3wfeGA?=
 =?us-ascii?Q?Tezd8NmcI/ucpRarQcSt9TLPNq4nPKoq1q53pUsAf3jQS58PIxyFQZgDdKPz?=
 =?us-ascii?Q?yA5BZEtNIs6rqgaafAbmTZXjURcHQjPlcmVpZgWYJ49ItQ5wW6p5374MWjW1?=
 =?us-ascii?Q?/tT2CJkHaIzz6KS6xzZkhsN1hn5eXEheqtVLEISe/hbMVkBojKcQvr2KHtRo?=
 =?us-ascii?Q?YdRT7mhVAAw5lrmrzqL4Y7YKA55EVVXumGSw3WqB7P9TdX/E2+qITlKN60Fy?=
 =?us-ascii?Q?L8FAvr28CurPrVLgkHlTXw4L7v4Cqhm8/GWLYg45E9GJbsEWOrm+B8M3qCnp?=
 =?us-ascii?Q?HaFNviKr645j27NoKcxD7sKViitHhci/v+QeL1eeDNoo9tvlP4BdTgaElkt9?=
 =?us-ascii?Q?sllX32PH5DVoIlJEdLFUct12TeYwfbbz9vy8erxUjlQDH+sVRcqcOB3tJKZu?=
 =?us-ascii?Q?+UD6+asGjhpZOEdrgfL1HkEnuyUFxiQ3M70kjOBssmAs0TPMeRHTbxYwsURs?=
 =?us-ascii?Q?JvNB6cbl8kV6xVDXoCcnGqxM5EiKUVFBos59YQA0wHh2jcbdOUgMB01uV0x6?=
 =?us-ascii?Q?gf4NOUsJg1o4bDAw9gb4HYBtpS02pM/dmSoRiw0bzKxHizyuZK6z9ewAgMLp?=
 =?us-ascii?Q?JG2aL0Qs/sFV1Vcg/bh0m9WGYPSRTzWC1h5du+MeTIgZ3UGkCE4hl5fxcg+3?=
 =?us-ascii?Q?/HeoIn/LXJSMkI4Uki9hgGedDe+YwP+iqCkGKryXsj7HKk9SZ+xZkym9BCZi?=
 =?us-ascii?Q?yarQKUk7ggtuJPtqc5O8pLlYL8DySmFcm3/t3+bMFt33Usl0iSGIk2BXwe2L?=
 =?us-ascii?Q?bDysq0nLiI9FddkjtBn8XPHxrUNbqxZUKITh+6wKbUnw3neGmHL+Vz4VHYqc?=
 =?us-ascii?Q?vnEIetQ03rltbQb6gZ0adHxAK4M1mubXgJaWbx451Z/9HzpQfwBpvbV0HHUl?=
 =?us-ascii?Q?/CW0PVykc8jD9vPgKvofWuu2JF3sRB5Lrj08lWBYF1aMNsa6UneUk08TKyv5?=
 =?us-ascii?Q?yD4UnyY8mJ2kpAe3/RdxcdNcn1KjXJ5Y7F/8AW+YxrxdVeg6VZ9R/SNufJzU?=
 =?us-ascii?Q?bXiV73RRYlcD61drYZsyML44cZgKiY/gvyfaz6fmS6R/V0vcDFXZ/4OzLDvH?=
 =?us-ascii?Q?ymKJC0Jr34+u1W6EyQ9Jn/vWTtRt1I+XE/gw0VJ+9vSFbFDVf/eNqoJMWRlh?=
 =?us-ascii?Q?if9PZ10GjpFiuSNoZnpdEUL6oD/HvJRtfoLyvBb+qJQ9ApOkqvJWnkTqxXGG?=
 =?us-ascii?Q?Xp2EvcrWZXdutzud/8gN61n77JYrQbAOAe09xahfari8bAZ6z9ox?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a2c6199-0ca1-4cb1-a142-08df5b2c4c08
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:23:12.2813
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 44Bfm3+yBq8XIk1AzzEfpNJgmOhvcBh0AK+SBQUDZH5c/WJmObsOq3dAitePzWh43n0QirnBsRQBvLk8eE6Cs/Y5bLMEOX/D3dmsOUS9MmQRipkkyVbPk5MyfTHPL1a9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB10004

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Don't use card->xxx_list_head

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 73532f59866a7..bfde390e40002 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -261,7 +261,7 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 	     component = snd_soc_component_from_component_list(snd_soc_component_to_component_list(component)->next))
 
 #define for_each_card_dapms(card, dapm)					\
-	list_for_each_entry(dapm, &card->dapm_list_head, dapm_list)
+	list_for_each_entry(dapm, snd_soc_card_to_dapm_list_head(card), dapm_list)
 
 #define for_each_card_widgets(card, w)					\
 	list_for_each_entry(w, &card->widget_list_head, widget_list)
-- 
2.53.0

