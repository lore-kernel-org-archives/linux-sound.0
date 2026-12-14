Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211951;
	b=slbHflcNFOU+WqiDtf/zn4q7yTVkboZ2YzjjpOusms5gqUCd9C1B/RTAhqMdA8bxpadk
	 huwtq/h269eBsfxQPtH5BA5XaFthpApuQ56d9wSh4BYZxmfYEjc8GVn50D3I/3APGqNZz
	 IVGEiNU8WSP8lnbv+ji9Vt7B/GO/cMhDE3kntFFBszSg7jD7sxb/hIKEwpmufHaGzEPf/
	 KwqblT75UR+wmlkZD/qdkbEVuiATI3LVDOj1NiDS7IkjpGiieeXU7PInXmyl50GGG08zJ
	 sRZ/2+Q+6UfPtsl3IOi6PFfWHQRbwp0NKYBp8f1lUGqbc/qeboYr2V4VSYOO0oEBCTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211951;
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
	bh=rZIX9EmmksRrxKrRlNVSivzKPnhIA6hOgUftPQL7+aQ=;
	b=Xixd6z5yNIDHGmrOa4PibziE7YXEmYQnsLpfRNmcpvvKnWYs2p7wyJ3kKNcYotyvf0eY
	 5rnnHWoitZbrjDFIlSvEPZkX5/7kmf7IoeAGHQ15V6fjpulLbpMKHYkudNbIWs2UXBw1s
	 ZMm+1P7ZGSVBdN6cxSAac0I0ZMPsO+B/XwSfwxRW6UoyTkAZioi8zX3J+ucMqVZXvepR2
	 4ituQTxyHo4Gzpx1XisvNocrvSsFGkjyicy8BJCGx0shKEohl4nCAPrb5oW4wYhT6m4qN
	 53jsPi/0pqDi0YOAMucQkprp7xKSnYTjJ/FDK8y01Nmk/T49mUZ/b0ipxf0K79B72WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=jW0P1qvb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.18
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011018.outbound.protection.outlook.com [52.101.125.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3710E606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3710E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=jW0P1qvb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IPTpuPQCjjjtbMohU3vN8a9o2/ykMpoqzxtLmgX3MqfuomtW9X55faoZMYP3OrpWnkHd2QZvybtwbRmG0ckiTQylu24p0W+D7DPL8cADr0lKzZsW1UUxMTrvKpsoDVV4I9XfINImilZ08yM/L21lJwZdh3v64zcTfA09gJJzX/kFqDUl/0n5UyVlxZUVboqrTIrIWHliE0SyTvzvRxxqU6PvTdNYC1hgPliH5W+PN/W/B+TFhORYf2pZfVrXrzLL5rB8MbC1HDcAtkJHXgaAe0elw1Ppx0JRb1oj0V06ZhXu73gv4HlYM+m7vJ57/2LgQmtdUxEzRfmylkRvSkl9Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rZIX9EmmksRrxKrRlNVSivzKPnhIA6hOgUftPQL7+aQ=;
 b=gGewjpy/Xsh4CJa3A03p6gTkvsw03CMFpxvO4hcxN9lODmXX1fYYoMgjtrSQLA5PE15CxKEy8Zttj7OVn2oIe1VdfMOBMXWhV4hNlDXV2NVMRp5gHfL3JURMPIuE4WINEXilevl74ePz3wIWm23l3gtam2SiS01YotDeV4UC57OBFrsEo026hOw2z1lJxEyg1GfEX/4ZW1felgJD4/7crOAK4ElfqJpgmqicPML1e60wia8Lvqq6fdAY5eDfbVcz/9YbopmdbDBYyMzRxTPKWszYG5TRKQP7CJaIEQIzp+piagIwMfvSpWzZatksLSyHp3jEE3BU1hD+q3IQki5w3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rZIX9EmmksRrxKrRlNVSivzKPnhIA6hOgUftPQL7+aQ=;
 b=jW0P1qvbHjRzsieGCz53EqSZ2Pky83TZFG7TKF+/dSwXUzjW7pAPu7eo8iRRt5+aNUqL+u3y0pyUn8g5dzroPgRwINfW52EyUGPEbtnRe3CCjl84FMjL/V+9swCBZmzr3CjhSeB6MtpeGNixGcGPnW68WVetCMjDP3OnwTe/tEE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB8126.jpnprd01.prod.outlook.com
 (2603:1096:400:100::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 01:32:28 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:32:28 +0000
Message-ID: <87wlpcbqab.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 02/23] ASoC: soc-component: add soc_component_{to/from}_member()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:32:28 +0000
X-ClientProxiedBy: TYCP286CA0045.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29d::19) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB8126:EE_
X-MS-Office365-Filtering-Correlation-Id: a56d7810-89e5-446d-4038-08df59821d80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|38350700014|10067099003|261102130727099003|56012099006|261102123227099003|261028144727099003|261009223027099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	UyPJ1LATGnyzmcbhVsHHnGcX7m1EP1FF+r+xd+OF9YfqVhZGe9b7Fwxl1DC3h5HBmGXFQgQ1WH3DVT5vnrh4hGuwfxHQGUK4Frk44GQtO5VC859zQJGQtdOmXj0S50Zad96s44hESw5VEbfwOxP6iXD1jskOJ+jz+16mDQk2PWg7gl9N3kNB8yWQV6gI4iFGMDrXHhWweivuiiXaVBCENWkwajMub9P6TxjxFn8jc2jtmjVmRVlgDxHUnBXGww9pVi7HG2gltmFlDzWKEJqIyxtBAIuClaGEptJQvkVEaT4kOyKpP3AlXgNm4/SpmqbuyljuyCICopBP/uBVjDxMG5jnu1YhSb7bODp9HUKAotA+NLPKOEQqraSLDSTMHSrRZoglsTkgiyCsZoxhnkd1cyRaWyRob2QJp5Dn/CcZNZJUCsnocG1381ccmXR7/KVQc8wDlovskWh0k10VGGJUwkYYUsms3BRJEht73BZEGymLwu+u10Tn6a3HKvUT4voqmrQxUakzUCWfvtIXwp2BQt7csvLRxvdA8TS92lx3vTugk5F4KbpfOFgE4wcgjV20k/hpqLlCRunCrF8SjBYzxVFz27afn+Z35CABZtk9avphWu8VpdOVT6G7R68f8xHKHMIp5jxrf3hBPVycxdtky7P9ujSDh/G+zde6VJlgj3gJ9zU9MtZ3d1P1KcnO2zESJLRC5Tw2rhKkG4EM6aSKcw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(38350700014)(10067099003)(261102130727099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oMYBTExOUUB2jSvnV4okl5Fw2FtdJSGGe7pWWquZOnfReP9rrBL4kg4bicuL?=
 =?us-ascii?Q?bZyFwfyqsp57W3591LjlpyoFqX/MLJtLYDJWr/vy5l0y9nHSDbn/xIOHaIeQ?=
 =?us-ascii?Q?+yohLWbZPfyf8rs8X+uIjCWkiy3PKUvP9UxouHulgSCkLbG5sElUr8Jnek+4?=
 =?us-ascii?Q?1wNLME45FwTBWd7LI1SPyDpk+HisYHU1uYiWezz5Yk4mqSmdx9I/vRr+MQeS?=
 =?us-ascii?Q?JvsW3U6sbcFWS88kPazpquqs69llxHPoDfknA7u8riPVM/zOjvRcZWM3mA5i?=
 =?us-ascii?Q?ayoAXH1qA6MBdQuWIKUpuO8i/fZeMwqJCzC97e0TSzS8m604logNJ1rs7fa6?=
 =?us-ascii?Q?duL7D0PaawFtszZh6o8/7GCmIGGgeNI8cqjx5wJlsyXI/upyxCIcBOixtJZ0?=
 =?us-ascii?Q?KLB+5xxymkmJufSmXenOkVChEVAxpM/yl+1a0LEUa6PJUV85I+nZEOsGrnkb?=
 =?us-ascii?Q?ZcqkjMY9i9GdS5lIfKAIvXvJvicVh6nSFL6pWPNKRNs2clMgcmxoGzCYc2wZ?=
 =?us-ascii?Q?KeIcc+NNZSXpkczH44OiU9osiOIEVZlaQ+wmiX+mJ5Bl7QbHs8AREoEGVCkR?=
 =?us-ascii?Q?dLxWA8ncfzOJOczuBQUR7/l77A0T6uUHGE4lTBwt6t4WsNDsWao1zu2PEhe0?=
 =?us-ascii?Q?mQR9YuYxQUoczi3d+ziOSrXwPoUHJFtWHfatCBnl1UBowtO15vpofJcPDT3M?=
 =?us-ascii?Q?tCMOREMOnKwkFstBhPS0mzLEKlmSX1t0AfD8Sqkx80oxOM9BPzfuhj01wPTw?=
 =?us-ascii?Q?n8wSwuU7ttBAeML/YfckE206u5MaqcQACtkMmK7mHczLRonhUx+jGQX+zLZ2?=
 =?us-ascii?Q?9D0I+JxZGFKGvC92fbdbX0665gRbqhT8KSFpIelLLb91qhA8x7vLiPdHmyln?=
 =?us-ascii?Q?JvO9zhvUIssqFmBorfGfN9jqzi9pFD6UhkM1fLv34XXs5A8UxjHKnInuimgB?=
 =?us-ascii?Q?IagticIIJmq3fO6Ja/79SeqOBEAA7GR0kcJh2/ZUdT7vgCJjTfwVL50rkA7v?=
 =?us-ascii?Q?lRc6m/q1mKTtsCnnkCbw+327SrMIUrutrcjenmK9294wY2oWfbGBDBcY//yR?=
 =?us-ascii?Q?ntxSjsJQCVBwN4iP94Q4sVvIxU3DFXjSrTAtkBLhn5yQ9TRN5Cb+wayHsxK6?=
 =?us-ascii?Q?VM8A1je3gdVukZ8/PA9b866lp/6VkXSBzV1hOcBG3X6EOv3giKyrcFI0fYLU?=
 =?us-ascii?Q?TE6HvbkeCmJG/FzDRRfto5foZFmWU3LfdL52Qz3oSGA0sllGNKB04Smk/NZ2?=
 =?us-ascii?Q?SC1/SY59swjuQHry48tF1Y+gbRz65iIcxagEfq3X7F88FcTbwO+8eLeZPbLl?=
 =?us-ascii?Q?Isrn5mp9hWUhg+y71Ng9FNjXMAQ79lV47pYuSUcG7oV3hmFU/vvPOf2jGqEL?=
 =?us-ascii?Q?Cv0wMvE8jxc8wxvtb9aNclHaadGQqlX9CGFlqg7D5fwXt3o9LbK42+zHL15F?=
 =?us-ascii?Q?P/ei43Q3AlsRBEg4Cl3yrKvcQSLjtYQ9xPCnKtnEJx7Uaebsfd42KmE1XDkT?=
 =?us-ascii?Q?1KVbNb4vQFftMx/NNOtjNIeH+PhIkoFAxqXf8/blo/O9II3Fj370bkeMxTVP?=
 =?us-ascii?Q?KLuXPv0mY5rmN24Dq1Ag7Lv01aXyplsm1jiR3rGuNI/TntrU3lQvezzqttku?=
 =?us-ascii?Q?04nVnFskt4X6NgoEKqgU/VxSaAgqE14kEvTZtSCzZncLkcu8JiuWzB9xVrTs?=
 =?us-ascii?Q?w2xDl6pgu31dHeOKzEb2mV8rmPmd/XN/aoLH1EUpHbN81toVsJpzzmRgYou8?=
 =?us-ascii?Q?Jw5Z9nB7P6Lnv6MCPmK5VuAMF6x+9kI=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a56d7810-89e5-446d-4038-08df59821d80
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:32:28.6457
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OmCaexgg934XcgTo0vls8Izhx7RzaeOI9qdm0xTo0rl8IGFCY/8lP+kmBQombH3S6wKVnchLwWKjHMsE6d1DD/zGrEhSp5f2cYifLBtSV/euBB9S1AIkgr9SwBvERt0O
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB8126

struct snd_soc_component will be capsuled soon, its member will not be
able to access from non soc-component.c.

snd_soc_component has many list_head.

	struct snd_soc_component {
		...
		struct list_head component_total_list;
		struct list_head component_list;
		struct list_head aux_list;
		struct list_head dobj_list_head;
		struct list_head dai_list_head;
		...
	}

list_head macro uses container_of() which expand a macro.
The "member" here is the list_head name.

	#define list_entry(ptr, type, member) \
=>		container_of(ptr, type, member)

Thus, we need to prepare each list head function to access them.
This patch uses macro to prepare snd_soc_component_{to/from}_memebr()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-component.h | 24 +++++++++++++----
 sound/soc/soc-component.c     | 49 +++++++++++++++++++++++++++++++++++
 sound/soc/soc-dai.c           |  1 +
 sound/soc/soc-internal.h      |  6 +++--
 sound/soc/soc-topology.c      | 20 +++++++-------
 5 files changed, 83 insertions(+), 17 deletions(-)

diff --git a/include/sound/soc-component.h b/include/sound/soc-component.h
index cba4657b0882c..a662ff446ab18 100644
--- a/include/sound/soc-component.h
+++ b/include/sound/soc-component.h
@@ -260,14 +260,14 @@ struct snd_soc_component {
 };
 
 #define for_each_component_dais(component, dai)					\
-	for (dai = snd_soc_dai_from_dai_list((component)->dai_list_head.next);	\
-	     snd_soc_dai_to_dai_list(dai) != &(component)->dai_list_head;	\
+	for (dai = snd_soc_dai_from_dai_list(snd_soc_component_to_dai_list_head(component)->next);\
+	     snd_soc_dai_to_dai_list(dai) != snd_soc_component_to_dai_list_head(component);	\
 	     dai = snd_soc_dai_from_dai_list(snd_soc_dai_to_dai_list(dai)->next))
 
 #define for_each_component_dais_safe(component, dai, _dai)				\
-	for (dai = snd_soc_dai_from_dai_list((component)->dai_list_head.next),		\
-	     _dai = snd_soc_dai_from_dai_list(snd_soc_dai_to_dai_list(dai)->next);	\
-	     snd_soc_dai_to_dai_list(dai) != &(component)->dai_list_head;		\
+	for (dai = snd_soc_dai_from_dai_list(snd_soc_component_to_dai_list_head(component)->next),\
+	     _dai = snd_soc_dai_from_dai_list(snd_soc_dai_to_dai_list(dai)->next);		\
+	     snd_soc_dai_to_dai_list(dai) != snd_soc_component_to_dai_list_head(component);	\
 	     dai = _dai, _dai = snd_soc_dai_from_dai_list(snd_soc_dai_to_dai_list(_dai)->next))
 
 struct device *snd_soc_component_to_dev(struct snd_soc_component *component);
@@ -308,6 +308,20 @@ struct snd_soc_component *snd_soc_component_lookup_nolock(struct device *dev,
 struct snd_soc_component *snd_soc_component_lookup(struct device *dev, const char *driver_name);
 struct snd_soc_component *snd_soc_component_lookup_by_name(const char *component_name);
 
+#define SOC_COMPONENT_LIST_DEFINE(member)				\
+struct list_head *snd_soc_component_to_##member##_list(struct snd_soc_component *component);\
+struct snd_soc_component *snd_soc_component_from_##member##_list(struct list_head *list)
+
+#define SOC_COMPONENT_LIST_HEAD_DEFINE(member)				\
+struct list_head *snd_soc_component_to_##member##_list_head(struct snd_soc_component *component)
+
+/* see with SOC_COMPOENT_LIST_ENTRY() in soc-component.c */
+SOC_COMPONENT_LIST_DEFINE(component_total);
+SOC_COMPONENT_LIST_DEFINE(component);
+SOC_COMPONENT_LIST_DEFINE(aux);
+SOC_COMPONENT_LIST_HEAD_DEFINE(dobj);
+SOC_COMPONENT_LIST_HEAD_DEFINE(dai);
+
 /* component IO */
 unsigned int snd_soc_component_read(struct snd_soc_component *component,
 				      unsigned int reg);
diff --git a/sound/soc/soc-component.c b/sound/soc/soc-component.c
index 5dce8af9e7553..09a62078a561c 100644
--- a/sound/soc/soc-component.c
+++ b/sound/soc/soc-component.c
@@ -150,6 +150,55 @@ int snd_soc_component_device_link_add(struct snd_soc_component *component)
 	return 0;
 }
 
+#define SOC_COMPONENT_LIST_ENTRY(member)				\
+struct list_head *snd_soc_component_to_##member##_list(struct snd_soc_component *component)\
+{									\
+	return &component->member##_list;				\
+}									\
+EXPORT_SYMBOL_GPL(snd_soc_component_to_##member##_list);		\
+									\
+struct snd_soc_component *snd_soc_component_from_##member##_list(struct list_head *list)\
+{									\
+	return list_entry(list, typeof(struct snd_soc_component), member##_list);		\
+}									\
+EXPORT_SYMBOL_GPL(snd_soc_component_from_##member##_list)
+
+#define SOC_COMPONENT_LIST_HEAD_ENTRY(member)			\
+struct list_head *snd_soc_component_to_##member##_list_head(struct snd_soc_component *component) \
+{								\
+	return &component->member##_list_head;			\
+}								\
+EXPORT_SYMBOL_GPL(snd_soc_component_to_##member##_list_head)
+
+/* for git grep */
+/*
+ * snd_soc_component_to_component_total_list()
+ * snd_soc_component_from_component_total_list()
+ */
+SOC_COMPONENT_LIST_ENTRY(component_total);
+
+/*
+ * snd_soc_component_to_component_list()
+ * snd_soc_component_from_component_list()
+ */
+SOC_COMPONENT_LIST_ENTRY(component);
+
+/*
+ * snd_soc_component_to_aux_list()
+ * snd_soc_component_from_aux_list()
+ */
+SOC_COMPONENT_LIST_ENTRY(aux);
+
+/*
+ * snd_soc_component_to_dobj_list_head()
+ */
+SOC_COMPONENT_LIST_HEAD_ENTRY(dobj);
+
+/*
+ * snd_soc_component_to_dai_list_head()
+ */
+SOC_COMPONENT_LIST_HEAD_ENTRY(dai);
+
 /*
  * We might want to check substream by using list.
  * In such case, we can update these macros.
diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 6db677df91b60..412e9f1aa2f02 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -10,6 +10,7 @@
 #include <sound/soc.h>
 #include <sound/soc-dai.h>
 #include <sound/soc-link.h>
+#include <sound/soc-component.h>
 #include "soc-internal.h"
 
 #define soc_dai_ret(dai, ret) _soc_dai_ret(dai, __func__, ret)
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index b6226af38f6d9..a3957c43e744a 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -74,7 +74,9 @@ void snd_soc_component_active_update(struct snd_soc_component *component, int ac
 void snd_soc_component_device_link_del(struct snd_soc_component *component);
 int snd_soc_component_device_link_add(struct snd_soc_component *component);
 
-#define for_each_component(component)					\
-	list_for_each_entry(component, snd_soc_component_total_list_head(), component_total_list)
+#define for_each_component(component)							\
+	for (component = snd_soc_component_from_component_total_list(snd_soc_component_total_list_head()->next);	\
+	     snd_soc_component_to_component_total_list(component) != snd_soc_component_total_list_head();	\
+	     component = snd_soc_component_from_component_total_list(snd_soc_component_to_component_total_list(component)->next))
 
 #endif /* __SOC_INTERNAL_H */
diff --git a/sound/soc/soc-topology.c b/sound/soc/soc-topology.c
index 8440438bea80a..65d9e3b3be4f8 100644
--- a/sound/soc/soc-topology.c
+++ b/sound/soc/soc-topology.c
@@ -901,7 +901,7 @@ static int soc_tplg_dbytes_create(struct soc_tplg *tplg, size_t size)
 	if (ret < 0)
 		return ret;
 
-	list_add(&sbe->dobj.dobj_list, &tplg->comp->dobj_list_head);
+	list_add(&sbe->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 	return ret;
 }
@@ -935,7 +935,7 @@ static int soc_tplg_dmixer_create(struct soc_tplg *tplg, size_t size)
 	if (ret < 0)
 		return ret;
 
-	list_add(&sm->dobj.dobj_list, &tplg->comp->dobj_list_head);
+	list_add(&sm->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 	return ret;
 }
@@ -969,7 +969,7 @@ static int soc_tplg_denum_create(struct soc_tplg *tplg, size_t size)
 	if (ret < 0)
 		return ret;
 
-	list_add(&se->dobj.dobj_list, &tplg->comp->dobj_list_head);
+	list_add(&se->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 	return ret;
 }
@@ -1082,7 +1082,7 @@ static int soc_tplg_dapm_graph_elems_load(struct soc_tplg *tplg,
 		if (tplg->ops)
 			route->dobj.unload = tplg->ops->dapm_route_unload;
 		route->dobj.index = tplg->index;
-		list_add(&route->dobj.dobj_list, &tplg->comp->dobj_list_head);
+		list_add(&route->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 		ret = soc_tplg_add_route(tplg, route);
 		if (ret < 0) {
@@ -1238,7 +1238,7 @@ static int soc_tplg_dapm_widget_create(struct soc_tplg *tplg,
 	if (tplg->ops)
 		widget->dobj.unload = tplg->ops->widget_unload;
 	widget->dobj.index = tplg->index;
-	list_add(&widget->dobj.dobj_list, &tplg->comp->dobj_list_head);
+	list_add(&widget->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 	ret = soc_tplg_widget_ready(tplg, widget, w);
 	if (ret < 0)
@@ -1438,7 +1438,7 @@ static int soc_tplg_dai_create(struct soc_tplg *tplg,
 	dai_drv->dobj.type = SND_SOC_DOBJ_PCM;
 	if (tplg->ops)
 		dai_drv->dobj.unload = tplg->ops->dai_unload;
-	list_add(&dai_drv->dobj.dobj_list, &tplg->comp->dobj_list_head);
+	list_add(&dai_drv->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 	/* register the DAI to the component */
 	dai = snd_soc_register_dai(tplg->comp, dai_drv, false);
@@ -1569,7 +1569,7 @@ static int soc_tplg_fe_link_create(struct soc_tplg *tplg,
 		goto err;
 	}
 
-	list_add(&link->dobj.dobj_list, &tplg->comp->dobj_list_head);
+	list_add(&link->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 	return 0;
 err:
@@ -1804,7 +1804,7 @@ static int soc_tplg_link_config(struct soc_tplg *tplg,
 	link->dobj.type = SND_SOC_DOBJ_BACKEND_LINK;
 	if (tplg->ops)
 		link->dobj.unload = tplg->ops->link_unload;
-	list_add(&link->dobj.dobj_list, &tplg->comp->dobj_list_head);
+	list_add(&link->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 	return 0;
 }
@@ -2205,7 +2205,7 @@ int snd_soc_tplg_component_remove(struct snd_soc_component *comp)
 	for (pass = SOC_TPLG_PASS_END; pass >= SOC_TPLG_PASS_START; pass--) {
 
 		/* remove mixer controls */
-		list_for_each_entry_safe(dobj, next_dobj, &comp->dobj_list_head,
+		list_for_each_entry_safe(dobj, next_dobj, snd_soc_component_to_dobj_list_head(comp),
 			dobj_list) {
 
 			switch (dobj->type) {
@@ -2242,7 +2242,7 @@ int snd_soc_tplg_component_remove(struct snd_soc_component *comp)
 	}
 
 	/* let caller know if FW can be freed when no objects are left */
-	return !list_empty(&comp->dobj_list_head);
+	return !list_empty(snd_soc_component_to_dobj_list_head(comp));
 }
 EXPORT_SYMBOL_GPL(snd_soc_tplg_component_remove);
 
-- 
2.53.0

