Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880798;
	b=gOBfDvME+DkHI7cn3BK628bxL2ikSjBAXX1WiZpTWIliKuHeFy1q5AmKMgXupG4p2F9Z
	 qprysVxI8TCF+Sx1QfP+1xT1XbrZTgLPNIjcjV97jH1hohGxMtd/5Jys6LudTHwaQTj2E
	 si/DKVGUaI0FciK+7EcGppj7MIKs85CK3zXmxwuGoHIycxYJnSh1mbyOQHBz9lcF1aO0Y
	 Fd5fNRofoxUmFInh/M98kQUypteA/pwQdw3LCBGaBaJfeX77JAfepmfqxTng6W40F04Vn
	 0eK0JhApaLLM0Oln95TbEpPkttFTb8q2LcpwkvDtN/4O6z9cyKzfgFNoVe0XRpLHdtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880798;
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
	bh=Zgz4vKuwPTnQsl7f+xFnbxAo9/uea/z/L+gcqYJihQU=;
	b=yDAq+HgD+b3t3s8FbOCKecPv4jrUYcCViZBMivQVDoluAtdfkBwOdD6dIelY3ejzGCyt
	 RqmvbyCphN8kVof8UwyKwdNRh3YBWwaRaql27OlWdwS8Cfw5QvyXHELh7zLpgjp1bEPjm
	 bXEycuS1RiQ9EOf97cbJPNeobJENnK6e6o8Er+NycvBVL0KsIGQVur9eKjXO5NFgaquBK
	 ZKbIDXcIvPFRQ3Tj7soq5EVP8IKtrnaQsdhWwH1ZDKfebTLvGILLnFwWhIU6nsquqaxSS
	 SQMCim5CZbsQVva6IxedhrtYS8v3tWqZgfHPffN/Hsg/HH4aBupxnE3JPG6q24pCgtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=l0i+dehW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.7
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010007.outbound.protection.outlook.com [52.101.229.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C5A606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=l0i+dehW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I7YXia3xHArx9DmQHTd4lUFEBVMHk3u/pRp1CPf9QK4WiNMUOjMAgSKpFLVbszaN9qEuhNar5oDLr2YJNGP3t+4OXx2mTtgENX6pogMB23pNms7q/fzV4/3/kZ1kolMvwCTMBi9WEGXJY+jAjy5PdXIP1xm1aXmzoWZz5HXBVJj1w84bBYDhDahS+E5B6zRX2Kb1bDV+SP9Wm0Nt7iT4d9/Vr5/Q2fIGjqXzM49+/rXFecnKCwC9z8/6UBNz8+kwruRnJPzjD3frluIv+n78HPvtGpbrJuD4JmW1tMKs32CadjDIy64gCfu1rsX7FNx2vKkDhcy78Uy/Q7N7ZUcWSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zgz4vKuwPTnQsl7f+xFnbxAo9/uea/z/L+gcqYJihQU=;
 b=UKhrco4jf2WIQj3MZO7E1/7pFca0MJqVu4oGHyYvwMcshr5vXQUvy8RoDYeoDk43z9Uz9RXIvHXyy7TcvDiOmflFX/mIj4b5EoiP8BD+V70iz2iQA63NmfutamVTDp1XDvTOAMBeTsVYrrIuiCDB86mmDLPLQlTcKlpsGSuqkrjWXuE4T0mwt+3pI2uVf6ZCX0EqLcWNwoePOHdXbNPkQvH1S+JJ4UAUrnGEloyu3TKlQNc49idGhwyZVuoMV3ypix5V4G9qM3h06OdVQHsustgqwPB3zNJYsbPhfW7NqCEelQcYyhjFZd0WCXcsRiBhMLUVecLD5683XJofPfsEPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zgz4vKuwPTnQsl7f+xFnbxAo9/uea/z/L+gcqYJihQU=;
 b=l0i+dehWK+c+W+eMfs8jgmRymSjnvnwfl7dKRQIvm7QpckBhZZ7eVVZqB+lAGcYQRxnew9rUUeZ3Ads1Its9t81JzdIMop2eiEcj9c+Ut3RILJkY7O9HBFphY88WWv2Wp9smG5bF4c8O2OgrCX448CRUBcL5WJpwJrlYRlFkph4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS3PR01MB9607.jpnprd01.prod.outlook.com
 (2603:1096:604:1cc::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 05:33:15 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:33:15 +0000
Message-ID: <877bhh4s4l.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 18/23] ASoC: soc-card: move snd_soc_of_parse_aux_devs() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:33:15 +0000
X-ClientProxiedBy: TYCP301CA0017.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:381::8) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS3PR01MB9607:EE_
X-MS-Office365-Filtering-Correlation-Id: 1eee8c6c-fe60-46a0-b637-08df567f16b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|52116014|1800799024|56012099006|11063799006|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261009223027099003|261021123027099003|261022105027099003|261102130727099003|261102123227099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	qsY0SyJojC3qJ0iwHFfWIIs5lFTEQ4YE7h/sehcnONv32KW6izX0gq6wk7CSCNAMV6Q+Omfh8J2I4iHTFmR4ol6vr7AcAddxoiOEniOQTYRQw52OIbrRhrqmyBG1Deen0q+d835kMZrNvBwsc7AGSibzTRoWTc4CsMFKRhsPPje2OY6ltpKSkdkN1NA5lyHgDph3akQQpuvQWSqwvWHPWjxKSe1zXE0LDLX8SvLlTqihtCRvNl+BELmRfMFD/4D9BZCuf0n86t5Y4pyYuv1SC1+XncETNjTBiZiywfb1RQTXuQ/dN8ghdxPakcm0qoZKgMMa950Z9lUF6caUoqMk1nT6NqzHNqJ6iIADssutPOI3Ny2BdhCkvufk7X+gkkJ7Rj/TSBT8+21MMeo6zjvKoJi7Pb8+ecQc7AtF1rHTqSIN5XIFObZd/2Fieh//Z3Nuuu03kGJkr4eH9BEkNoym8+GwkvEgcJk0kuhDx3ZPT/ncbivr/E15K2PsL/YnzwOLxK1wELNYgK/eYwjoOuqDTGev6voPdqbW6hXS7sg6KuiH8K7ahZRoNBlspICFgq6nFn7vQ/PPb7TvAkq9DjTAtXhJGxzORB93rd9JQjrNy0BABGUrtLXvxGPjjkUO/JdwzDYAp5dibQ3bVLtJyFcy3Irx7e4bS2SgfdiTe9W7RwhW325xksIV9iZ3f+I96G0MK6SqztJ9gyaO8hz+7E33rmeTwDrT89Z3R6P3KvQUBo4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(52116014)(1800799024)(56012099006)(11063799006)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022105027099003)(261102130727099003)(261102123227099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6QCsgSLkhL7eWp8tU2BX/oFYPBppFnyiJYL8GR62msgHoFLb0ssrYyfRJPg3?=
 =?us-ascii?Q?LNDsEItpwFFLdOliIiZPPUVrfRL2Po12V7XCsnWPfCEMoKYop8QuuY+t3Y7G?=
 =?us-ascii?Q?UQ/LPEz06jEliJ4Vggh/9GOkNn5yTnLDNkfWfWmen3JUe9QVvjkaPWs0WQJC?=
 =?us-ascii?Q?G/1Ce1K7o3Y2i9vESTCriXNJOS+EbxV3L6L7ib5fzJ4dXDUBqR5BdH1dimQk?=
 =?us-ascii?Q?Cv/QlSx38svzgGXAdW3KXCfZrG5cAlNxgSfmJR4HNsed9sukNpqXK3Ztb3R0?=
 =?us-ascii?Q?yB0LknQIsacqdsY5OFBKMWfCa6fCbpoB+0cmu1Pvw+W4iOPu2oYeVNEXrwXd?=
 =?us-ascii?Q?M+fTF3vg2DdcFTAqGK2kTLcpB+S8gdBjJKET09i79Ho5w4R80uPg9gQAD2Ns?=
 =?us-ascii?Q?1TKbx0tb+rOLFYi8iaUsbV//s+HmQLoq8g/XjKfGpwwMuzCisHVn4B1+G6m2?=
 =?us-ascii?Q?iiz9qGnBwdE7cHbiLSiK8EYI/Gc6EBmEDXXXWp0VkBfV4Y0J4jGU5QRIM2OQ?=
 =?us-ascii?Q?n/P13tJsggdMtU3oBzboB8cmuBnZXzPvt5/3Req3aZILcktFBSNOqpHo/UoD?=
 =?us-ascii?Q?8M6Vt4JGMLAYX7C7izDHjOiYDgVj5Uj4Qkm9Qw6ZiX/2kfLhHnDrV87PJTnQ?=
 =?us-ascii?Q?wXR+whGbqJBf0tPxoIVx3HOSFTF9aw0oTpLY38I3+t+fpUYyecwxRrZXCYBR?=
 =?us-ascii?Q?Q17tUogiT3LZLnyesV/ouzAPECYxPV5StB8RNZ0Xies/XOaz/Cq1tBhDZFPY?=
 =?us-ascii?Q?1wd0Q7Nl/NX9mRewdkVrGsTjlEDG6FMG4kQXf01gKZR9B570c9qG0WSt38Ec?=
 =?us-ascii?Q?rsIh1fWV0JHwjt2jtoSpe4MzwBs/ZSPae29RplzKKwbutzyawT7a5nPufb4H?=
 =?us-ascii?Q?tN495/psgxYcCqjEBzqbGbbzQ2GqGXRkUtaJqb/gDFJDVe3m8JJMt1C5D6SS?=
 =?us-ascii?Q?mcZxVezLfpESqcZDD7gmw9eKAdKkL4endJ3Joaxk7aDF4+UnR45jt9nOimPL?=
 =?us-ascii?Q?EN/Be6APm8rGPoKNcf9PRCjaUNMpNTxp+yqdBGPNZgSRs/vF2KimJQR9usZW?=
 =?us-ascii?Q?6YQt3HtLMgKueooD/oIay2sJzhUiklhuPXyzsOOqyfxcWRuhQzmJckWhjU5Y?=
 =?us-ascii?Q?E9d/j0W2HJC0LAW4ASP1mUZa0aiM5UkLEXEIyf98ceRWMuSvwga1ZUgkul/+?=
 =?us-ascii?Q?4UovFtvllXSeaWr3lbQuQXKbi4xp0yKy8B60Zt5xVpghCL4cTfs2FLq6iyj0?=
 =?us-ascii?Q?iWTtYTlTZ47/bVigcsgpR341vSVuzl8pr/rIA7gWzcy30vKAVWm3wphuzOIV?=
 =?us-ascii?Q?qP9TRnl/Li1fH4YQdzxy8e5K9nJTJgEK6Asga2x4yjVjp0De4vAlN55RotPu?=
 =?us-ascii?Q?p0sIp+v03nbJVrFZvQZUmSkUoTBvvLQcwxrx27CIGWZoElWpprIBMVtqvNOM?=
 =?us-ascii?Q?0N+N+0h7W8CoqkBbqsBFs0OX/73po60YoKmiGiY2c54ZMnvygJJpsxJ4Xe/a?=
 =?us-ascii?Q?KsxDcOe3wQpb5JxFOcRpYyxBLsy9lgIlnZ3J19ZgYVa45bAPseknewXoUzep?=
 =?us-ascii?Q?tsBdOOjkH/11ryJIghKn9PjuwwrKdwI0Fas9FvJ3ZdUBNrcCwHeJVSdnWP+8?=
 =?us-ascii?Q?K3PGW+dNw9RZEiWhaVa6wm6TDyyizezU9dACuCBR4n3rMKNLpjHNYjAtqV2h?=
 =?us-ascii?Q?t1KpoA91+ri1Cd4xO5L0Q0+cF8GBLnzfLWr1XV+bK0aBsXyhBScilrhmOK5B?=
 =?us-ascii?Q?cNSQrvRALkYMn1ouB/LC8+YGmkJlteLNmZ1IV8g0j13ugauykpVO?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1eee8c6c-fe60-46a0-b637-08df567f16b0
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:33:15.2028
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5b5VINiGMCKoCbUZaaBNMApo5g6+bJ+YXn18f24kFPYD86t5HO+u7PkG0X5IzRLoMXuR1wj428IM4Uv30WnN3zsZC4qfTSVk7DHuqtPPZufADOxk5ZqfLXWgkrBPEPQB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9607

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_of_parse_aux_devs() to soc-card.c

It renames function name
	- snd_soc_of_parse_aux_devs()
	+ snd_soc_card_of_parse_aux_devs()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  1 +
 include/sound/soc.h      |  2 +-
 sound/soc/soc-card.c     | 31 +++++++++++++++++++++++++++++++
 sound/soc/soc-core.c     | 31 -------------------------------
 4 files changed, 33 insertions(+), 32 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 7218e455f23f1..b57f0de849256 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -52,6 +52,7 @@ int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 1c47811e4be19..01dbed8b9004c 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1287,7 +1287,6 @@ void snd_soc_of_parse_node_prefix(struct device_node *np,
 				   struct device_node *of_node,
 				   const char *propname);
 
-int snd_soc_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
 int snd_soc_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
 
 unsigned int snd_soc_daifmt_clock_provider_flipped(unsigned int dai_fmt);
@@ -1414,6 +1413,7 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_of_parse_card_name			snd_soc_card_of_parse_name
 #define snd_soc_of_parse_pin_switches			snd_soc_card_of_parse_pin_switches
 #define snd_soc_of_parse_audio_routing			snd_soc_card_of_parse_audio_routing
+#define snd_soc_of_parse_aux_devs			snd_soc_card_of_parse_aux_devs
 
 int snd_soc_register_card(struct snd_soc_card *card);
 void snd_soc_unregister_card(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 9fd513a9c2998..65128a7ca7617 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1537,3 +1537,34 @@ int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *p
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_audio_routing);
+
+int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname)
+{
+	struct device_node *node = card->dev->of_node;
+	struct snd_soc_aux_dev *aux;
+	int num, i;
+
+	num = of_count_phandle_with_args(node, propname, NULL);
+	if (num == -ENOENT) {
+		return 0;
+	} else if (num < 0) {
+		dev_err(card->dev, "ASOC: Property '%s' could not be read: %d\n",
+			propname, num);
+		return num;
+	}
+
+	aux = devm_kzalloc_objs(card->dev, *aux, num);
+	if (!aux)
+		return -ENOMEM;
+	card->aux_dev = aux;
+	card->num_aux_devs = num;
+
+	for_each_card_pre_auxs(card, i, aux) {
+		aux->dlc.of_node = of_parse_phandle(node, propname, i);
+		if (!aux->dlc.of_node)
+			return -EINVAL;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_aux_devs);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index b969deb50b7f6..a54fc7a1df0ed 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1377,37 +1377,6 @@ void snd_soc_of_parse_node_prefix(struct device_node *np,
 }
 EXPORT_SYMBOL_GPL(snd_soc_of_parse_node_prefix);
 
-int snd_soc_of_parse_aux_devs(struct snd_soc_card *card, const char *propname)
-{
-	struct device_node *node = card->dev->of_node;
-	struct snd_soc_aux_dev *aux;
-	int num, i;
-
-	num = of_count_phandle_with_args(node, propname, NULL);
-	if (num == -ENOENT) {
-		return 0;
-	} else if (num < 0) {
-		dev_err(card->dev, "ASOC: Property '%s' could not be read: %d\n",
-			propname, num);
-		return num;
-	}
-
-	aux = devm_kzalloc_objs(card->dev, *aux, num);
-	if (!aux)
-		return -ENOMEM;
-	card->aux_dev = aux;
-	card->num_aux_devs = num;
-
-	for_each_card_pre_auxs(card, i, aux) {
-		aux->dlc.of_node = of_parse_phandle(node, propname, i);
-		if (!aux->dlc.of_node)
-			return -EINVAL;
-	}
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(snd_soc_of_parse_aux_devs);
-
 int snd_soc_of_parse_ignore_suspend_widgets(struct snd_soc_card *card,
 					    const char *propname)
 {
-- 
2.53.0

