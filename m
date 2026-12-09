Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810156;
	b=1li6SWb5re5cPG3aL9OKIFNSn53p2ISxriR03rg3jNHIsJW0N7GB8iKKpnMfX87qNcoM
	 KRk+Q0AuaTk4aFPgEubXXWvwDQe8LoXAZE0LSr1+hiGVMw6qo4lTnj4ktk9WTjkNGSl2v
	 t+wv6exX+fVc4fgaKaHrY7579CEtGG9vvm1krk3sOfEowAba8E1WPoTbQQmZUI6UiBtCP
	 PdqO77iVCw1LHFZj3rtdZErcD0cM41Y2ZVdMA17aWZwqsK6R7WF5gYruJmsDoVGL7sxxc
	 Z6d0FZYxvbB9FeRH62aTYdgJwRR4GjRn3iSKKBYFqK9ENP0o/fQXkcRrkzRaTeYRCfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810156;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=yyrnGE0u2o5m6K7PYS9TYfF+AC5jFRjITdAdZFzc+Aw=;
	b=rmsK1gQCaBaShDJh5kH3PFLWXYY5dkJyUfH4DUt5Ux1jpBH2AeqC+c97fd4DyuZ3uCVS
	 LYMdl8Uen2ofZ76rl8os2lBwgDsp+Gg8YIApaKcPrIBHnRX5MPh/JYSuY0HL+dszjAcv1
	 8PQT2oNANCFY3kknDI84lTDaf2qGTX7aoltfiT++XCz7EVZ2dhaGZxm1nM1WCf/EtcgO+
	 F4dPEINYj7byUOqXirei84Ir5d3e7bDXYEXknAw++CpwgCXXglCOiihgVZXI7t85WEJ3F
	 3e1DAs010sYqKugpAVhorTGuKCgVKJR7KvDlKgzXRnKESRMq2gn0Nkv9r54LgSc3rOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uLNsEwI4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.54
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011054.outbound.protection.outlook.com [52.101.65.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092E6606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 09:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 092E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uLNsEwI4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b9hZl5KZ4JuN9cwkiFT4Txcl9pJdyQqcvOM+Z5N8bFT4Ffw1Mvwgg1JxYSSP6Ty0t5HY4FvCouehM+FlFrrhwelpAESvox5/0+dm5qcTeCF9wccl0EKbbmBHXeOSuqOi4Z3+A46vpidsX7sA9YE8gRqr1hRwcvAMWctgJdrTVVC1ioUTV8CgbjT6Q0m9hBPP4HcY6BT50FKqDVy3hWDVb2MCCUNaxLoc/wh5ePB5JtsG/Ok7tW2mJt2bsGBppZMFiZlXEfwGK6dljb3XxibHdJuoKunyS7GcyslKWgr14ex85qPa4ED7rPVEZPKcTyr7KrUf+ioeNq1Jo/ktsUePsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yyrnGE0u2o5m6K7PYS9TYfF+AC5jFRjITdAdZFzc+Aw=;
 b=JuXAIvKaeEPcwNAsgVKdBl6oUfFsB3z0h2Ipb6VlOfaBZatZNMYlgIipOGYjZkSnfgPx0IzbyxGjEuxjzfR7YXXHJwhZ9HEuHvODTtbXz6Za0PRdj2Ez2DaIC+subJxauNx5iUVXNHr2+ghFOBYIUhbYB95A15a34gtg7TGwsQigEOrYvPxJ+XwA4g6cvUrdBIDYjJ6pYi8pJar3E/PoBcj+xN+xWOi3Pj2ttri17HmZ355k/dTWwhgQtvt2YhJTFFQX944kwOo0SgyBjyBQSpYYTyMB/W6THhNMFkMcOPSitt0AORww2YVOXuC2Zn6uDccm4HPcD92obWn3IbNUeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yyrnGE0u2o5m6K7PYS9TYfF+AC5jFRjITdAdZFzc+Aw=;
 b=uLNsEwI4sFpyUvRm+GtsE3dy9Mb7yjgeNKjiVce4K8PZcc/BEsDsZKa3j6XJpkwejAI8uT+R34paVpFb2EiTZ4SPcShLHQiEljjtLXrr/eBzuhGXEUuGWdsJgxv4CUws0vf3oVW79gnrUz4Oz4EOkhH8vdRRdb/vcS8UCnxpqF+pmYWHswAeSCfyxf1US0w6KSyZRqNJl+vol9RovwUXUaEn1UE4DQG5LnzToNzusXkx+Q7hHi9dgRlQQcO6a9uuA4D9erDwpc3pHFPDq/TqiNjEv1EvxMvPnVQxHb1lM9AD0iuog04IDSEibSsRUdrAxQdJ4CT5Tg54jJUsboXZzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by AM9PR04MB8668.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 09:55:51 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 09:55:51 +0000
From: shengjiu.wang@oss.nxp.com
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: perex@perex.cz,
	tiwai@suse.com,
	kuninori.morimoto.gx@renesas.com,
	linux-sound@vger.kernel.org,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: [PATCH 1/2] ASoC: soc-core: Drop the phandle reference if DAI lookup fails
Date: Wed,  9 Dec 2026 17:57:50 +0800
Message-Id: <20261209095751.2459995-2-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209095751.2459995-1-shengjiu.wang@oss.nxp.com>
References: <20261209095751.2459995-1-shengjiu.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0025.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::12)
 To PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|AM9PR04MB8668:EE_
X-MS-PublicTrafficType: Email
client-request-id: ddf52d7c-a110-413b-a7ed-20ca1e5e75d8
request-id: 77e015d8-8336-44c8-5d5f-08df55da9bb5
X-MS-Office365-Filtering-Correlation-Id: 77e015d8-8336-44c8-5d5f-08df55da9bb5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|23010399003|1800799024|376014|56012099006|11063799006|22082099003|18002099003|261021121427099003|261021123027099003|10067099003|261026140227099003|261026121527099003|261102130727099003|261102123227099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	6u1uAPQlTtLHs5+7RNAuLGQNSTwd5di4lGlHG52f7dOv1R9bHC0NOXaIaHBPsd++AhrscUkq5WP3rm/ctViaB/FKVmp+AF9wevWj4uwtYIHrkrhbS7W5i0Ov+0nDa3g73HCPE4VTJSL2EYMWx2VTirDnW+FijIsQ8ONwp+rgRC7zKoyLjs5J10yLYJjP/wbSrdsZeKgpBgpZ3oKMXrl/9lZ6xfMsuhKHok6gjj+yHV5uhdv9DWaUtY6nsY3OmLd1qDwe7XyC4D4rTnViQ8Z1rG/006I0wUcyt9qGmPikdlQN2Nd01kV29sOGhCTLIugUoRFlVAqcE4FGBFfdumtgaKofBup+gWrm1hjBq6+BLFMyECV2gP+jjTUAJ/NRwWOsfGiiz58j0uBK8a7lbihG8VA9AcFOttTzSgbDz1Z1ty/xPH1Qk5UyYGM//WMjAbuQHSdIZg6qLpL6pAA/bnOvnliVUhP4wWllgHPIGfCDMWpaDEIUTK0Q9japkrhXiKMKYt7hxiQtlnpwPUO0bFTI7iDGQ97psnZfIDgkhytDEjKFt9Sx4X7rcPxGW/kfrpFlOmx6wfkNwkA6NiSnwU/1zzOANs4Lgc9GoO1CM7oZh0ZlZ1z1u6GqqVMPfa6QvibwSCrEs8by9vNjE+lhu4FnzrbfLS+U64d6cy+1EG5a99w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(10067099003)(261026140227099003)(261026121527099003)(261102130727099003)(261102123227099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3SlkL82JQFsdOXhZb0TYSr/Uws7XctG7TPsoshi8Vlj6VXh9vn0qo/jw+Ax1?=
 =?us-ascii?Q?3wsvXxlJs6RjMyLvhZ/h7TVY7HDELql8DCveZDtCJljisRMgEl/VXt5CAqDt?=
 =?us-ascii?Q?wNuNmRCA/XwoioleIvXTDGq1+45ZHtmtisoQh45R6B7r/VEmQ33zgylbq8BS?=
 =?us-ascii?Q?IW6KItPUBAWZbgytaeEzcTTrXwz0csxC2+ZSknGAKsPTvbm+i+URhOh2u05C?=
 =?us-ascii?Q?NkFPBx62SRlIXQYF1kPVLc+GgPJrxir0+xhfljykZOnAeqJxb4fjMcTb5FWD?=
 =?us-ascii?Q?LH9IcCoVkrgaoELxu8bb1fpyxpEVZKvNPYK0vcq1XxXRKH/qBr7dR6eVYIFI?=
 =?us-ascii?Q?CuNEMxR7ri1ZduFUgUcZwsKHUstwOFJuW28RAz642z8GtdJcoVKaMx6ItCeY?=
 =?us-ascii?Q?//CSTPpS+LOz73gkHrNBuiu0sfdzQWGVslvnQVNGPGeaeJ0zhMvB65hJF/xJ?=
 =?us-ascii?Q?Jtb7OECyVvt0mk1L4XeBv2Ztpi7FrTAZpws2vewllQIueq6eV8FPz6DR2bu8?=
 =?us-ascii?Q?SrAkF4gyzvhj2/QKthfwmYuaUlojLi03MejlgMOcz4Uf5jU1aNZfLEjV3xLj?=
 =?us-ascii?Q?J6S9cHqg0/5Q1s5M9Yru3w+VE9eOL3QEFZhqlbALKr4/cE3jmvgoA9I9J2se?=
 =?us-ascii?Q?LgQbe4JYlxV9u2qx2KpS1bR4S75c8Hyw9i3dypH2fggecGm0LB0qOIk29FB6?=
 =?us-ascii?Q?A+uy6d9vnd/GOCxeOyG4Zteb9tN7gTvj3YesbzDMhjLZ9HPRPc/PRTrEEUwr?=
 =?us-ascii?Q?v0Oru+RnoM3UnUtivf+nWB83mbhmv09PM8Z6z8BLW1f8Gf+WWUyK2bxGz1Bd?=
 =?us-ascii?Q?94dKMAmO35YQVTlKv6lTqNFiqIThZZ1Ew0QLnCSrL/Y1nX5U8LnhmxhY9nrj?=
 =?us-ascii?Q?6ajqRc/Hz3XaAZcqMegVHB1YOTY0DabseD7zFTVfsYDCLiTP03mYkNb07Qw6?=
 =?us-ascii?Q?LTl4Ow/uPnF2SOvpyc/iIKwCQMBI6l8XI++c8KAKGUd+LAB9IdUKhTIe9JBs?=
 =?us-ascii?Q?R6qmdoqKl895n/SVrlLAQEtKIGpNEn1dA7jowjHDsMxI5ZYQZP4eOA7g0J/c?=
 =?us-ascii?Q?Y1BsF26LsfMOoiagK0uNiqtdB4Fux6VPFfj0sRc15/Y4HIytZS4SGzoZbgnG?=
 =?us-ascii?Q?68XBl6yqqaGBMF2GVNHASTwdd0ssEWIhM2T4eau9bzngWIx0J1SHA7IfeivW?=
 =?us-ascii?Q?V9K1gHBbjl8NnPVZULYxxg8jnUTpSeNzkx9kd9IIMGU9AvR+dd9hW3Milfhb?=
 =?us-ascii?Q?yFHyr5EPb3JXNrl0COZH7/08cXTWZNCrvPa4GXtgHYmY+8K5rnG3ZqYpU97f?=
 =?us-ascii?Q?bO+J2tOztUoFX3yAG0AR1kjd7Ttmd7Uo1m1ajBJHr0eoCzH3cDXo/9LTRxjB?=
 =?us-ascii?Q?aXngHUdrCavS1bb62Igp0c5n8SS9u8W/a/3nxk2zGNdrESMNWhCQWwPLBr6j?=
 =?us-ascii?Q?KOqKUemL5TYeNvjlkGVMKdcVV+eG7WfQ4dLxCjN19hVaD4pLA8kb6DRMEUQk?=
 =?us-ascii?Q?hbKjfT92w1Rar9keA7eIzqVcnjRVccKWSeUwqVPFWVlWSHevSdpVB1Z0jcSc?=
 =?us-ascii?Q?7zt0TWqPva6ySbeWeWaGHlKzc3hPOWPXOe68CHeIXa0gTMWJCjgFaIPWtgcV?=
 =?us-ascii?Q?g+Q9qY6CDQk5kzqkMZ/UivFqUFezWgEkuIVm7ZFVfXSu3YNwuE89B8Xpp70h?=
 =?us-ascii?Q?HzTNhHmgPH2lN3gUXenpJc+MUsx50p9Iu0uO4JHbgm6ZZTRHXOxbIGiT7va5?=
 =?us-ascii?Q?H0yAAfOfGKnh0sBrjj0FsAO5HpB8k8zJ/Ng1y4l6+O51Zr9pFYk1?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77e015d8-8336-44c8-5d5f-08df55da9bb5
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:55:51.4841
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Dkz9uXHaatMGkF7+jjVxCzgN40aF3Xlc28f+hRvMHKE4bqHqRCvs6WZ+rNICaOrBj5GOlzIomi0qfXBsJxOfz62MQwrT2p6YZwLYLTYr5Nhs4sYFA2kiXDvBhd4oHhlx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8668

From: Shengjiu Wang <shengjiu.wang@nxp.com>

snd_soc_of_get_dlc() acquires a node reference when parsing the
sound-dai phandle. snd_soc_get_dlc() stores that reference in the link
component only on success, so a failed lookup leaves it unowned. This
also bypasses codec-list cleanup, which only sees stored references.

Put the node and clear args->np on lookup failure. Preserve the
reference transfer to the link component on success.

Fixes: 05722a0ce6fb ("ASoC: soc-core.c: add snd_soc_{of_}get_dlc()")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/soc-core.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 894a81b2d983..b1a506ad6777 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -2051,7 +2051,13 @@ int snd_soc_of_get_dlc(struct device_node *of_node,
 	if (ret)
 		return ret;
 
-	return snd_soc_get_dlc(args, dlc);
+	ret = snd_soc_get_dlc(args, dlc);
+	if (ret) {
+		of_node_put(args->np);
+		args->np = NULL;
+	}
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(snd_soc_of_get_dlc);
 
-- 
2.34.1

