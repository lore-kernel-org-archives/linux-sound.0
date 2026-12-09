Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810163;
	b=lnOSWEvwMUzQFt3GSLLYPJxEYwR3PdHrKw/8lELDrBsaNXYoef/Wsbb5alXiPUnmCNv9
	 3AankQRWYERjYBNJFS+rjQWxzQjW0j6CL+N15QbADL5dRkC4UTrQ3vPvGPYegN4bvcr/A
	 fOiTKiWElo2+0YZygQbXvPnzOHbKpX6NH8CLDQQj0D5/2PbHu/5M0gLls9EFzwShDmKlt
	 +ubQfOFdCuwg7ELETARWpF6Dm9ZUWISCUpzMWVvMU5ZJmMqqEW2a/da936o7r/yqFHjHy
	 ygd60WDa/UGVJxc0zfqIBoGvEJ0oywR97JNRMexo+y4OCrUKRky5g9MPyidoVtSoO+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810163;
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
	bh=FCqoyGQagMQarWCbwtKZ0WJme3S/VZeD5GviKsV4OOo=;
	b=1EA/MXtoM20gvM+FuZx+ak+jGz4Ik30+deFeJ5HNVuQvtaX0U5OR8rJjBkmI7BhColot
	 y7R0T5121SFlhXzpeYJC7I5OhJJdyAauPeRvGbACXshV5O5PF+aVidIBKogJCqo0YlCWE
	 qjh8idsgodMyBuCeBVzT/h6OIw1Mbxl7BraeUvm5DslK/H/QdiaZBXg2Z4YRM7MJWoSPR
	 1DsX/c3u0Saa+bYr5i9Ei5633iRLJpHGW8aq11Knx8fgOvfKHLZkPpH5m6xARDXM/OgY/
	 UqB3bzWLSeNYFCtP+2NL0LRNsoFM+5ploK/0/ILtrwqaj6bHGWq+QI4+xWhMhcNJZow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kRfU9fiU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.20
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010020.outbound.protection.outlook.com [52.101.69.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6362C606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 09:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6362C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kRfU9fiU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kW+Qvmb1cOeTgIPBGpbNrWyZFRaEvYrsLciYOKylwFhwrymuT6iuXu2bJSncCzwYxYoGfN8aFt9OC1Tn86LNQ6HFOAyqoDPVyyaKxG1dAjVQysJ+PBUGs+QYiPh1sPzmuara79mvL+ey33eZEQ9AddWPKTGNqf7ha/Kc2R3celFN6YFiq3kNj+5ALaTN0p7STpSxFKQKIgeQAWbS9A9ScWTnLv+AiXLZF4ZRP5ia5Wd13IAUK5/7zr1bVxszF/bGnp9EhrXE5ClLgxhXld8v1hEHcVU0DodGpm7eHNsHcbN1WdNAopD5A/XHibc/0U6RiJ9b7aVbXAcgFPDGSaucLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FCqoyGQagMQarWCbwtKZ0WJme3S/VZeD5GviKsV4OOo=;
 b=l+PxD1EbneTyZy+3EAdwpKKJf4dOugm19e+Hlnvgh8G8yY2wnuBLoLJTDDWDOm63gZdT0PWiAtPw5Fd/5RJqb5WgxfR9ZcPobH2MSU9iYqk/8flze9LPBRg++kz3Ye8swI4D7oXXUKCKCczWSapU/WNGJGatb7fDW3EOznWVqJ4QAOF0prxoY4Pha/wvJwwHwNgP7ZSMEkpxDvzYFDhNEj1ikk+BUQEDz5fvXV6XdEUgUg6iNYjNV32JOx3AyXhnNnMbNCZuZWNxLGdoeemHzu2ubV73VBlY/x7o90zGKuPkWIJVb06VmWNIeZY1uLkJ/OG4rNgaMvLoY+tHhXGBEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FCqoyGQagMQarWCbwtKZ0WJme3S/VZeD5GviKsV4OOo=;
 b=kRfU9fiUGWOJahchxVnzMhINN98NiEi4mfRFq84CTi5eUyqlD6TIlo/BKlkXWnGG4wqZ/YTs6DuNKqymw5eQsiAsjhrb7YnW0+xazyrZxJ7yN9WGoCOT041Xq4tlzzCG/dQWPehfMy9yi2gQf1VD3VtLZqhyClhX2A12BUULoH2YGAw3tQ2IvOTtlo2NfAAJaEK47LkWXWDfDazNp7f7jt2pFSjfAwJmM3TajQQ//oqpljA9dx86sccCrV0n2cibWQMhS62bciMFhu4fBESLSHBiSV149/uRfV9X0lvnrrra7ij8bYPeyMRjnecTs7Wvk8skxbfSDFWUWSOuwZMbUg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by DU2PR04MB9209.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 09:55:59 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 09:55:59 +0000
From: shengjiu.wang@oss.nxp.com
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: perex@perex.cz,
	tiwai@suse.com,
	kuninori.morimoto.gx@renesas.com,
	linux-sound@vger.kernel.org,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: [PATCH 2/2] ASoC: soc-core: Release the phandle reference after DAI name lookup
Date: Wed,  9 Dec 2026 17:57:51 +0800
Message-Id: <20261209095751.2459995-3-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209095751.2459995-1-shengjiu.wang@oss.nxp.com>
References: <20261209095751.2459995-1-shengjiu.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0010.APCP153.PROD.OUTLOOK.COM (2603:1096::20) To
 PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|DU2PR04MB9209:EE_
X-MS-PublicTrafficType: Email
client-request-id: 533eb93e-7ac0-479a-a2ae-5e26d468d147
request-id: 2cbe466e-6499-47f5-1cbc-08df55daa032
X-MS-Office365-Filtering-Correlation-Id: 2cbe466e-6499-47f5-1cbc-08df55daa032
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|376014|56012099006|11063799006|261009223027099003|18002099003|22082099003|261022105027099003|261102123227099003|10067099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	JB4GiHNYHDvvgpo4pfwpyS/4+Jm5vrx8IIm3T4nVyOGvuo6cuH3dLVkWf7qPfAcUsl5T67ZtDuHswHb7Ui3U5m3faKTBRZEHSf+EitXIk+QSUTRWIAzD976fJ0DCnUKOWzrH7zv4UZOnIgjYoIyn8xptYUYx8TUX/ny+efHKraKOh82XvUmpg29nAT1Ot7+YqgVOeZzLXtQ8uVnu6Vpgv+oUTyYZIPrhXN9ruBkRjIyHHVSZz3tcUaHBEkyvsBTm5xey3+MFMeBeDgOo20KqHTlEUVn2sQjwCks9xIhDxCRzK7P6juPnPu9JoLXcrom71aF3niY37I2PGR/MHeku8p95lHZvCXj76VmBjg3xAnGN4NQ8yNLW4bbHo2BaJHaEVGVj6ulURRffgwhxeUjr2dKEGYIl0LDx1GmSc6fpGzd+yv+EBQthct7sH4NQKRMJoGnv5VPnMHkSEaUi/D0bW+uZv8ISjhKfwyx6DG19NFYKMovEwvYSH9y5m0F5fLs4HiPZOgMQ0RTxRZpGuMmvQ3cGBTZVRnjH+GlJ/vJH8gYMqNiT3LmGwmHRLQ/7tlJYB5vjLbndceChMXaPi2c5JA5jLQZ/599qnoHqSyQ5MhQK1+g29PV1rF3Janrs/pT2HkWCV3SssrCrXRdDztBLoQlDpBHkxixhy2Dtkak33Nw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(10067099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9j8XXV1nouh0syBQAhDW+0q40NIhu5uF9TBTA1QvBC5KQ7HAJ9nmb+DcbayD?=
 =?us-ascii?Q?cIA7V7Jr2QsZ9oNRXOiZKXAuiaRUasUIshDPHTQ4CtjFjnbtvx2FHtlTf3Es?=
 =?us-ascii?Q?sm2cgL9u/mqDe1vgSSc6mGTzCinMUNKLeYD8dJmzP/rfAr8KHK7kprYoNxVJ?=
 =?us-ascii?Q?YERnLt5tyJTkJOR7sCW0uoovo6bkrJjJV5iYCtAD1f5tUpwfRbTBjzOuSIJq?=
 =?us-ascii?Q?iyhu/Na9Pzu74tb/Jlsn6SMk4Y/AkVdBNMXZ3q0hziF4lEzE5filwmI0g9s1?=
 =?us-ascii?Q?J2Mzgu4Rtwa6qsQwkfZzEJXcAwqdcEoxQ2xnhhbiQRaw4FeMlvfOufXZhwtC?=
 =?us-ascii?Q?/+DFQG0XSVNRlT9wp3qJyArQgt7GKb89ieUjtes1culbuBNPtz0GHA5/NWap?=
 =?us-ascii?Q?bLXHJ9dYk5mSLV1cSBwSPqo3i9J/RWUPkuG6UmzpKv+cJgUyFr39K8zBqnx+?=
 =?us-ascii?Q?L0OQYANBNxahg9CbCj4m9jIDqG1mNgkXhTOHGVXx9ybt+TMEZQ1oJlRhasQ4?=
 =?us-ascii?Q?n+nKl5/pGWnTmKpooMGsNwrmdKfYwaJSz6O97/WPdgl+thr5Tdiv5yyYIdgo?=
 =?us-ascii?Q?oW9Y3UMdX428bCdzobTKjnN/N0Ececo76gUHHjQQ/7yR2opo9FNoZ0g8piWC?=
 =?us-ascii?Q?b0+4y+7166YsHPmIO/lvpwTgjCH2HcyiWY7dBKGQnwa2BrxThjOT1rmjR93K?=
 =?us-ascii?Q?WqlPfMuU5uOmlkAKJQtTqcB5iDyfxyNu3E4mJr2ML3570D/bxRRf80g0wcZR?=
 =?us-ascii?Q?UkDRTsZIp4QvVW53raCfe3/MytMcV9morxVYOACCdTrN6Cna9jgS5GlGFwgq?=
 =?us-ascii?Q?heRWfR/mp9T2MJcFF1ww1c0FeZTiDltSSw1+7AE1xWrOWJ2d28k4k58omOzP?=
 =?us-ascii?Q?LwbL4UT2ebcJLWUoJAgd59RkcO0bhw5rpPm7QOnWCkrsR1jvL1tkp+ceed9S?=
 =?us-ascii?Q?/d2hxGXFwHpgI7+RYXnjpabXqEeWRXEHuZSK04l7r0uao7B5t4fbQk459Wqa?=
 =?us-ascii?Q?acW9126xCmU3Led0ABxBKEMODRHrcM3rGKGZverNsMCiWAHS4jiSZxDAaiv1?=
 =?us-ascii?Q?wncB7zhZWVX3Qu0gH6xjZsQdCRiZZETAC8o0hX9nl8esvwLETWMKaj6FNwkV?=
 =?us-ascii?Q?C4Vr3pVAotUNFA40/9KNJsw/zmXTIdiCzeRXKcnn/4ST0ZuDSROrKBXj7+t7?=
 =?us-ascii?Q?ZzYl8xm+mPDpgpfJ0lXzKBVGaI+TEkDhKTw3yKBW/FKsgunwLNPyn5xx6FEL?=
 =?us-ascii?Q?UOGGflOM5sYFpFxu4ASMmFsUJUvIxWoPbwd1Z4mQj68vgTrKjFDpjGUPbrCb?=
 =?us-ascii?Q?Y91dJ8jp4oMKjfGuhGDv0uyZFVXTJ5wPaeQnlhwbItrkL9XLiuZMBKH1ziE0?=
 =?us-ascii?Q?Nh4MDagpGJE+y3tfRk1yzicYpBE9qQc9kReBM8aCtWNFVj29QOyUzIp1m5xJ?=
 =?us-ascii?Q?wQPUw/YC5mt2SAYg7HFHgjikxUIuk40dLew1IJD6XV/pfHdWexfdCZhnGO7D?=
 =?us-ascii?Q?px9vZZyC4xGJ1uR+vCf8NN1I8f58fpx7sYq1KRsmj4q2nEqGgjFo7/xIwiOp?=
 =?us-ascii?Q?RjBs7Qsx6bj1jVcSF/ZV6V2qd4jqIKNQXrmPfK5BXJwskdN4nMn3Gfl/Cg+P?=
 =?us-ascii?Q?KDZOGruXlVaugUl8DPZz4gKsL6jVnn9YaD1HpXpSq3A0UQjMZwJCLd3qoQMB?=
 =?us-ascii?Q?v9z2kMh9tIJez0+6/sB2GsL3ZVxzrjo6I8Hn7np3VFoUO4ElQNClhaZAtgnz?=
 =?us-ascii?Q?TAVEC2jKVPshDV8UijOezbCTisfuI9dV2GrYPaA52tt+Yx5lWUvd?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2cbe466e-6499-47f5-1cbc-08df55daa032
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:55:58.9975
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z/8GMGQ51/z8ml9ewU0KGint5LxYihS7q23p/yYLGwyXK2zP0SQD2SNd6hU8gBVtYiiHw5YoafkrNAsHnGmzd9uVjHIcTlwhbFDeKdjUNXwT4Dk6P6/TrBfIqPeIwh2S
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB9209

From: Shengjiu Wang <shengjiu.wang@nxp.com>

snd_soc_of_get_dai_name() calls snd_soc_of_get_dlc(), which stores the
sound-dai phandle reference in a temporary link component on success.
The name-only wrapper returns the DAI name and discards the component
without releasing the node reference.

Put the node after copying the borrowed name. Leave failed lookups to
the lower-level helper, which releases the reference on failure.

Fixes: 05722a0ce6fb ("ASoC: soc-core.c: add snd_soc_{of_}get_dlc()")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/soc-core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index b1a506ad6777..5ad793b230c3 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -2080,8 +2080,10 @@ int snd_soc_of_get_dai_name(struct device_node *of_node,
 	struct snd_soc_dai_link_component dlc;
 	int ret = snd_soc_of_get_dlc(of_node, NULL, &dlc, index);
 
-	if (ret == 0)
+	if (ret == 0) {
 		*dai_name = dlc.dai_name;
+		of_node_put(dlc.of_node);
+	}
 
 	return ret;
 }
-- 
2.34.1

