Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813289;
	b=NrpqCJcckXpmI57ICK2qCFnH3WjMpFrF2SkuH5MgMoXPwR//OfG1424rAn3u+kFySdt6
	 UukbQzy7qso2HKPjlWqt+/nnTKJZ7icXMjiJcfWDMijK9LBu7MZXVBVMikR102hH7z3bB
	 9PsAHOkRl5fsLx+SOx8VmYcu6Tu61RbIKN9v+FNgVpBi4P2zrMuq/lmrdeVlFY5zfHHke
	 oADsub0tCruAYBHAnI85j2ZrIfDCMXLOV+JMV1TLcbAkcv8KTCN/jGJTB7hQUzoabysUN
	 eC3v+FcLlaAn7JS61l5w5kD+BITZ/Lu7s5gTNs1maBDdaHBy7FCof/q4KNtijP2PBpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813289;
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
	bh=mPKpRBNK3r7dUSy82fxqTxe3Sj8pyBTf5JIIxMPUXoA=;
	b=yNj7cGZ9sudPZZK04mMc8Pcie5T5XuOlj2S6PydUqVRjhyG+/4YQbj8CEdo7d3ShB3EX
	 T+OeS8mhN5TqgGcf+5QH9v+7LvMZKeVtYkg05hKRUOaifL5amiw+cFzbODVicZjLNMc2L
	 Q8z/CTasO/b4Dm/KnV1qqxPH875bLlQ1q0mMSMoF56jRP1iwq2FRwKu/XtD6ANTBnyOgs
	 YsykkS8h8zdanqBXIi+0USYqJnzGnT8IL+hFpe73UoyVcG562ToE8tJFC0okTadRha2hj
	 Q1psYRC7j9yVlgjo2hwv52DbTBzNH8WwsOgvwu4dS2tP9iRBB+4dl2ygFFKjjPS9lYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=er2ItkuR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.64
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010064.outbound.protection.outlook.com [52.101.229.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB5F606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=er2ItkuR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OYC7T9kjnJU/T5tFZiuB5j8HwagQv+3TrMCkTGQRzUCN6tEAoQC3wrL1H5v6z3cjqhZ0CZIYrZ29nVZ6yYIFDNbk7k0XEZktHGdpCPgJVfWAqRkM9FVxxN1FGE665scWM2sRQHmDxwyL4k6baXUtnUzzV3BJnb/tGgo+4Aoh4c389sDiIU62Mk2Qa9EIkSg/xKH724LBQdpoyqykYHagGGxqRBcBdUq3yr8l/e0njUiY9WxBUzKpzNTVdhjlOprf5YCuluJUaipSy9ywPoYmVjVwePnTjC79kEBjWsWHGQSnOqaMh8xwFRZ9T0wHWrWHMCe9uBvEzSEuAo/g1pa+lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mPKpRBNK3r7dUSy82fxqTxe3Sj8pyBTf5JIIxMPUXoA=;
 b=vKGzNg7/PtxdhB8XmCUDXvUSstd/vTGkkWH0m95OVH4p+0gw2Glod9Shcq9hZEn8v01Lgnm2EegaW687b/Pf+O0j2DVmxSlJVo2U4JXQhX08XVfEo6GeKhC3EBOrJoNPBBo+xY/NiY5VM5XIFaNjbzBe3ablvAvmCPELsV00fTEUoOFbxL2izAfMUxNxzX9LZB8h9F8a1rS3/660RQSVr82WhIup4ajgbIP6eBvEytAIml9BBNwrRTjmCckERtFjCviBaRLyrS7nvlG+mpNXlSzL3mFuvEeAoN2o7TMVJUOvA5fF9NWkfJ/JrADCtfex1YmSKfs3+cSTsFLzvIWE7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mPKpRBNK3r7dUSy82fxqTxe3Sj8pyBTf5JIIxMPUXoA=;
 b=er2ItkuRj7z4r7BtQ7PfIl5JGfcx6wLcUzKnmFcsFH5gZA2LQYH0eBGWlUAkmxszrVAqyNUNDx0K1YiaBSxkCuIA7amPAlAYVHWWJ23+ne55aIcgmYIe8IDa5GYoZqjANyQldVmN5ufpNNPFKSAAysfRiJ2ConqgUHWdNxB6cjo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYWPR01MB9678.jpnprd01.prod.outlook.com
 (2603:1096:400:230::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:34:46 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:46 +0000
Message-ID: <87h5g7bhei.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 13/26] ASoC: soc-card: add snd_soc_card_[un]register()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:34:46 +0000
X-ClientProxiedBy: TY4PR01CA0006.jpnprd01.prod.outlook.com
 (2603:1096:405:26e::13) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYWPR01MB9678:EE_
X-MS-Office365-Filtering-Correlation-Id: bb3bc4d2-9197-4306-9b96-08df5efa36b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261009223027099003|261102130727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	E2ED0hPwdDszvZicRWyeYQB4lj/hXWqwcm6cqGADL0Qh6DWQRN0xQIBdipk2FvdokAfnKsZptI5bLQS3nYdDS5R35QBCQ2ERWR5Ypek+Pf/0N6F631mlXja9z/gW6mz1NB5tmqtNfIvSHPplrAl+dzcllhMsF/WVY4cLnUSPN0CIZBjsBjXpadKmRwFPGwKVazIgEPo4r9ixtzOZ4zRK2hEMsjPTglhZW+lCcHucvO2I03jLqcC1QKFNZTKUvzTUne+x4GORs7iHPotUovDn4rKNpT7PSY5FM0+Oz1snTPyDWgD0lkbrFfgXBiQXxDU69pwJmvsbi4IYuXr30id+fI9nUbFtuh52cbXvTSJUCslTAO14WdVAs01RPrMmVV+8IJPl+mwUSZblMY2gQMN/tMcKlJ3TH3ofXSxTVp/4YCSPvdnqTUvMqxKyiGqHHfcOL4yr+PdwIzlxVh3tawFbmulZoSfWGD96lnoH03dIf78DUQeT2Mlfp+XBnE4KQSGh+TLwgDvJPkVgPu0tzUQRoFrHrro1a2DpvJRwmPInhu5peZakjFg44wyO6pXgZtIdgJUY5BiDOhEBt7yjqJTNz9BfL8REiMxuBavyotU1wQryiUGFo5MfjT6XjDBneNDmXj2AKAz5HHTWkzPYh8U6yPPkLG8e8fpfGVwguUJVB0BV3IJedydtSK4T5c+jKogBtoQRiz/c1JoAWAofU6so3CPZBUdYrkgvQcbS9hK/lcE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102130727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OMFy3gTbGMEUFY03whgiNbQ3g9ZjnJY+LYovcxMR0TIuX0xmAGuKez8H2kIY?=
 =?us-ascii?Q?iHmpHl7GsK4ChXq+oimV37f+0PPsmtQPOms3rQBCx2q74tX/2UH5P+wkQI2I?=
 =?us-ascii?Q?RaPubZtnxYIZ5Zhqtj0ZJNIsmKExfp1RjN+ZOx340Ax7aY74w05onG0ID4oj?=
 =?us-ascii?Q?YJ7/O/CtUI9MKR8kbhg/hI7v1zX7e+wtPc2DmSgfQsk2o1S1tv3eZ94ngGwQ?=
 =?us-ascii?Q?qoD7DzMbvlH0lrhKZLMjzoR5K1UDJJYlShMjEiRHjhqeq4nyOrZTbTfs3xLF?=
 =?us-ascii?Q?fNJHhcnc34kiC0ShhHpzrrPRtzfe34i4U4qdUjpbI9scfYjPYtPLh1JEoBZm?=
 =?us-ascii?Q?AHyDbE9j3lLOOuc97uRCmWC5ZZ8usk25js7gdwcfe6BTy6X081nP2Vi1UHFt?=
 =?us-ascii?Q?NfnPZmxRSImzPzcEzqUOq+O/edkgmjYZDUOpG49SlNXDP9jzXxJFW5z40OTT?=
 =?us-ascii?Q?X9anS+QlyqacKLkLMDXX711+nkDX2YUZL3NOoUJoaHGPes1Sgm3eacsXR+WB?=
 =?us-ascii?Q?U9M4WTC4bhsHFctjSsgsajDHmOMEDUwkjdNp25y+ntHHo6+paieSOJ30hm/N?=
 =?us-ascii?Q?E1+GBI/3CihnZOXmMvLRRZHKJgODCoA7qzYhPBnfnMV+uxYvEy6liCNebEuB?=
 =?us-ascii?Q?Jxs/JwCiRqDoju8NridQMwyoeeBMacGcg6ctVXIzOtGuUI9uBPeZxMj5P/Su?=
 =?us-ascii?Q?kXXw2UYHtdIMeumi3NCtTbdY1+QEVV5ZhFv42cFLnhU2IzlJAE1Sekr0T4U+?=
 =?us-ascii?Q?Pl9VG8/JRGDlJXVIV41171OVYxZkSQ9RwTUDTrR+BcOW1H9dpThxTkZX2ey6?=
 =?us-ascii?Q?KHUPTCNeLnZVux/hAdkfc29LiiZbYecT4jkWXMEQjU2UakM5cQfoNnqYZWnB?=
 =?us-ascii?Q?1CmWdXOyVp1yh1tvf4M/rCefP8DYm941Ljjlz+hNRlUZdsvmynoSFBVmlMwM?=
 =?us-ascii?Q?/T4kZZsLbbwsc+SdS2gsJMNhYppcTDTbCroQr/gfWacQhOVLjpi1PdIGAs4a?=
 =?us-ascii?Q?zYh8zzks64HRodp84pHssvnBkzZP4Tj91eR8umXhtjoPm2VLv9r4yJ3XpDn7?=
 =?us-ascii?Q?0T/gkQSYOS2pBTv1m3hbB8dg0fJviUUHnkQCIb55xHnaFbOZ4aWtOsDPK0+h?=
 =?us-ascii?Q?2t+1ABGSJOK4IFjAU06XNk+e2X61SmbvcqaJnSI2fFHeb1UTD4MznTLB0IZt?=
 =?us-ascii?Q?i5HTvLHUA1d1F0ubk9tg2Kx7pU5Q92NBkeNY80kYYd5SgayLaV+DPlFyoO6E?=
 =?us-ascii?Q?L0RvUwjftuJaCfB/w3cqT3k8iTPGo+ICHyTkGEvuiYiliB9dcI47fkm528QM?=
 =?us-ascii?Q?J77Hc2K8ppGJ0udQTXuhRaa4jmLXhZNbRdiGV5ldSM8DJFuWFbTSCeWVdF/3?=
 =?us-ascii?Q?NOl0tbzDkJiFsCq04zZZAF409mF5qX/Rdi5q3dGVYSy2nrmFCIvzmyE8a1GY?=
 =?us-ascii?Q?fTUjYf54hx65mtzzkjONbIworSmBe0WqZi1EIjVD1k4F9IUK40wDuDiH0DmR?=
 =?us-ascii?Q?hzfy4nwyQX4i8MidLVL1FbUsZxU88NuoW5USoLF2yCK2tTWzHncqiyfb2PyA?=
 =?us-ascii?Q?LQso1zrmx3fjN0xx8Sui32qJpQ7RK3bfrN00UPUs44V2qcPhFJ9UUJ5NVTlM?=
 =?us-ascii?Q?eNxjI2ZILKrKbFnvpfruYLkTvSTALvq6AGc04cwN1JDYzmzSYB+3gO512p4h?=
 =?us-ascii?Q?f+0Vj17PrPVbON24/sjRl4IUjYT7hMyMfVE2b3iq1EZd++HXD675PjZAXu9E?=
 =?us-ascii?Q?izNke/rtPvwRvoFpzN1CHtWURDRgY4Rp0uPXAP4LYd4gTo5Hdjh2?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb3bc4d2-9197-4306-9b96-08df5efa36b3
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:46.3630
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: guen7p+mUZyHZW9fkYleVL9d140nkDmpXRGuCea0Rj2OoeQCl+TGlBEqpEmRBor7pabhfXz+jeY5uQ8Hum4wDTfgx6dx/RrZ5m7r7D4x/ypDRyK9TJVO+mnbIjypyN9k
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9678

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Component/DAI has driver, but Card doesn't. We uses Card driver
when register it in new style. Adds new snd_soc_card_[un]register().

Current new function is using existing register function for now.
It will be updated when all drivers are swtiched to new function.

Because we will confilict old/new snd_soc_register_card(),
it uses snd_soc_register_card2() for now. It will be replaced.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  7 ++++
 include/sound/soc.h      |  3 +-
 sound/soc/soc-card.c     | 84 ++++++++++++++++++++++++++++++++++++++--
 3 files changed, 89 insertions(+), 5 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 4758650f03702..6156618a298b0 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -9,6 +9,9 @@
 #define __SOC_CARD_H
 
 struct snd_soc_card_driver {
+	const char *default_name;
+	const char *default_long_name;
+	const char *default_components;
 	const char *driver_name;
 
 	struct module *owner;
@@ -94,6 +97,10 @@ void snd_soc_card_set_components(struct snd_soc_card *card, const char *componen
 void snd_soc_card_set_topology_shortname(struct snd_soc_card *card, const char *topology_shortname);
 
 struct snd_soc_card *snd_soc_card_alloc(struct device *dev);
+int snd_soc_card_register(struct snd_soc_card *card, struct snd_soc_card_driver *driver);
+/* RENAME ME */
+int snd_soc_register_card2(struct device *dev, struct snd_soc_card_driver *driver);
+void snd_soc_card_unregister(struct snd_soc_card *card);
 int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
 
 int snd_soc_card_add_controls(struct snd_soc_card *soc_card,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index da7c2fc539b21..a374018a59b79 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -957,6 +957,7 @@ struct snd_soc_card {
 
 	struct device *dev;
 	struct snd_card *snd_card;
+	struct snd_soc_card_driver *driver;
 	struct module *owner;					/* REMOVE ME (goto driver) */
 
 	struct mutex mutex;
@@ -1362,8 +1363,8 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_of_parse_aux_devs			snd_soc_card_of_parse_aux_devs
 #define snd_soc_of_parse_ignore_suspend_widgets		snd_soc_card_of_parse_ignore_suspend_widgets
 #define snd_soc_fixup_dai_links_platform_name		snd_soc_card_fixup_dai_links_platform_name
+#define snd_soc_unregister_card				snd_soc_card_unregister
 
 int snd_soc_register_card(struct snd_soc_card *card);
-void snd_soc_unregister_card(struct snd_soc_card *card);
 
 #endif
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 84c374831c81a..94f78a6c8bc31 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1372,6 +1372,7 @@ struct snd_soc_card *snd_soc_card_alloc(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_alloc);
 
+/* REMOVE ME */
 /**
  * snd_soc_register_card - Register a card with the ASoC core
  *
@@ -1409,13 +1410,88 @@ int snd_soc_register_card(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_register_card);
 
+int snd_soc_card_register(struct snd_soc_card *card, struct snd_soc_card_driver *driver)
+{
+	if (!card->name)
+		snd_soc_card_set_name(card, driver->default_name);
+	if (!card->long_name)
+		snd_soc_card_set_long_name(card, driver->default_long_name);
+	if (!card->components)
+		snd_soc_card_set_components(card, driver->default_components);
+
+	card->driver	= driver;
+
+	/*
+	 * REMOVE ME
+	 *
+	 * To keep compatible, use driver settings as-is for now.
+	 */
+	card->driver_name			= driver->driver_name;
+
+	card->owner				= driver->owner;
+
+	card->probe				= driver->probe;
+	card->late_probe			= driver->late_probe;
+	card->fixup_controls			= driver->fixup_controls;
+	card->remove				= driver->remove;
+	card->suspend_pre			= driver->suspend_pre;
+	card->suspend_post			= driver->suspend_post;
+	card->resume_pre			= driver->resume_pre;
+	card->resume_post			= driver->resume_post;
+	card->set_bias_level			= driver->set_bias_level;
+	card->set_bias_level_post		= driver->set_bias_level_post;
+	card->add_dai_link			= driver->add_dai_link;
+	card->remove_dai_link			= driver->remove_dai_link;
+
+	card->dai_link				= driver->dai_link;
+	card->num_links				= driver->num_links;
+	card->codec_conf			= driver->codec_conf;
+	card->num_configs			= driver->num_configs;
+	card->aux_dev				= driver->aux_dev;
+	card->num_aux_devs			= driver->num_aux_devs;
+	card->controls				= driver->controls;
+	card->num_controls			= driver->num_controls;
+	card->dapm_widgets			= driver->dapm_widgets;
+	card->num_dapm_widgets			= driver->num_dapm_widgets;
+	card->dapm_routes			= driver->dapm_routes;
+	card->num_dapm_routes			= driver->num_dapm_routes;
+	card->ignore_suspend_widgets		= driver->ignore_suspend_widgets;
+	card->num_ignore_suspend_widgets	= driver->num_ignore_suspend_widgets;
+	card->of_dapm_widgets			= driver->of_dapm_widgets;
+	card->num_of_dapm_widgets		= driver->num_of_dapm_widgets;
+	card->of_dapm_routes			= driver->of_dapm_routes;
+	card->num_of_dapm_routes		= driver->num_of_dapm_routes;
+	card->of_ignore_suspend_widgets		= driver->of_ignore_suspend_widgets;
+	card->num_of_ignore_suspend_widgets	= driver->num_of_ignore_suspend_widgets;
+	card->fully_routed			= driver->fully_routed;
+	card->component_chaining		= driver->component_chaining;
+
+	guard(mutex)(&client_mutex);
+
+	return snd_soc_card_bind_call(card);
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_register);
+
+/* RENAME ME */
+int snd_soc_register_card2(struct device *dev, struct snd_soc_card_driver *driver)
+{
+	struct snd_soc_card *card;
+
+	card = snd_soc_card_alloc(dev);
+	if (!card)
+		return -ENOMEM;
+
+	return snd_soc_card_register(card, driver);
+}
+EXPORT_SYMBOL_GPL(snd_soc_register_card2);
+
 /**
- * snd_soc_unregister_card - Unregister a card with the ASoC core
+ * snd_soc_card_unregister - Unregister a card with the ASoC core
  *
  * @card: Card to unregister
  *
  */
-void snd_soc_unregister_card(struct snd_soc_card *card)
+void snd_soc_card_unregister(struct snd_soc_card *card)
 {
 	guard(mutex)(&client_mutex);
 
@@ -1423,7 +1499,7 @@ void snd_soc_unregister_card(struct snd_soc_card *card)
 
 	dev_dbg(card->dev, "ASoC: Unregistered card '%s'\n", card->name);
 }
-EXPORT_SYMBOL_GPL(snd_soc_unregister_card);
+EXPORT_SYMBOL_GPL(snd_soc_card_unregister);
 
 /**
  * devm_snd_soc_register_card - resource managed card registration
@@ -1542,7 +1618,7 @@ int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname)
 	/*
 	 * EINVAL means the property does not exist. This is fine providing
 	 * card->name was previously set, which is checked later in
-	 * snd_soc_register_card().
+	 * snd_soc_card_register().
 	 */
 	if (ret < 0 && ret != -EINVAL) {
 		dev_err(card->dev,
-- 
2.53.0

