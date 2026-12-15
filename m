Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324258;
	b=o4q2cOZD2YzoS1+D6o7WHCL5EcEpe4+VxCYEQCERTwPfUaY13uwvpwJyQ1QbJ61vtAVH
	 HKbEG/BtFht5MjvCdL1HvGpkjy5D2yUUaBmW8RsL3VWTIV0AJ3LEBZK9zgHXVC0iHAufE
	 68aydxAo5JpOD7BziT25oW6/pgH7WXwG6n0xosOC+UQeqPsofd5B6KwkXIo6Rnm7Ai/Qt
	 jXpF+QUKUZMsY6S6p//Hw+LZNT7Ge+cCEXJwVHJBJ8cA8PjrcthPhhnb8VHDttPixfGbD
	 ueYpX39fpoAzD+z2nH3vMWTcGLyAqBU8f7SkAUS7GKJEklCNO+0F8Xvn5nuFxqjOv3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324258;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ce8vY5ic+OlBguJCg10kp5DkUiP4ylH2leq7QPKE6YQ=;
	b=tQF5r7k33AfabpLWIPFHdiVzVB8+LIzqJZDJFrHFCkR4U4F0T2rmhytpPDjYMXoIM+pr
	 rMbaWoK0za86P9/oUXWc5x1w5+OTgys7CQeo9xEBw7E0HiSgyBPhuVoPX6g4eOEdgRTLN
	 YFXHLrHB997JwFrG74W4NvBRaH9b1u3GxANaBb4DZycRrBN4OZe7mvOM3kYG/6clo3Uv0
	 rKUBEzzSKQlHRh8NT3mU9jsh8FuoEKjj7QezseAIYnv3ObO/l/cnb4L/Nog2gANV6ksMC
	 Ez+5mshJc02p9pvY8n9YtlDs1M9yOHGud76Y6KG4XODXH/PWlUQqjl8e0ZGAnhlNB4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=utzgmEqh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.1
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012001.outbound.protection.outlook.com [52.101.66.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9BE606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 08:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=utzgmEqh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LWGdXygV0sWLbJRW8GQQqn/nUBGXEbNyHkzDOlnbELBKiMIEinfvkyaVT/1QTLhue+BHFc695DhjOZb2/6VEP+aMFqGFeEQ5Rb+c8HkoG+j5bNkrlOgoYfMeiLUxhD8hxeSpr4Rh0hAPS9Sd9KCMLtzrQSyHNJPWWsLqxnUk+s6YrZgCS/FAfMwYO/EBnQo6/16Lu5de1lp6A8GgrjBlzIW0vq6ZnsJVugZAJPmLTGZM90tz7sWYKf/BoVTRypvTdyuy6iKOZt2Qx8QQH1msrpxdLJy9o2118PA3cSok0xH+2lXwi7g+xYC0Uq1WoIgjOCRO5ksXBkXhFiaOhIDrdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ce8vY5ic+OlBguJCg10kp5DkUiP4ylH2leq7QPKE6YQ=;
 b=wF4O1B7bEuJdolfiPIi5lZkUnxR1fFFKAWPXFzvUa+DqVwbsedXl45Wv+g7BbFe7RnCFvzVEM5qK4BdNpLQ6Z44r1/0PSGb5QhJDvhPPUqekDgQmRD7OjBygxn1rifB29KZTBT5UfOxGpglJBzELGZlTCGgYnl8quJ0HZkn3TlSQgtSjm86Ed2CWd3I7sY9TVn/lGGM3wcuUD30UTyXZ3GLNPEwZ6bxZSySP/NZXJOcnW/2xxPmUzpruNZ+PHYPa27xn+qaYB/jvcO7BZR1KuU2lTc7MCsj/Qt421Dn8FVOKsQ6m3ll1DQs3TesR2gdAzsLrneyY1mnbxhvVFJr/ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ce8vY5ic+OlBguJCg10kp5DkUiP4ylH2leq7QPKE6YQ=;
 b=utzgmEqhCb5XVNCFVfEQULpVeNkF3GXS3lXN7uMNnNWB8l/NRdCjRBzO6pmY99xLbzRCzutDmO7a5dfZ5DlP4IiWQ8w1hPjjlU29V3sD3MH2ECPWB54VIvpISeWKjIfeJDt5UUCaA2K2lfDU6YqSAvjrx+1Pxk+OZe9J1l5RDhOQDOJuBEXTS7d87NoQ+aiO7llmpxZ/b2qobHnlPpKPmTl4Uue7Jb8PxHPr1dsftmR2qwKEIY8QGWRJzXMyJXwRc+f99BzUyf7BFrYslN6CxikLBkHwHHRj6EoELUY5L71RR3cpdXUHy3z80m8hRvktEFwr2T619m/dtA/JnwZ8RQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by WA4PR04MB805442.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 08:44:14 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 08:44:14 +0000
From: shengjiu.wang@oss.nxp.com
To: lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	shengjiu.wang@gmail.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: [PATCH] ASoC: ak4458: Balance shared reset on register sync failure
Date: Tue, 15 Dec 2026 16:46:09 +0800
Message-Id: <20261215084609.3027340-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0242.apcprd06.prod.outlook.com
 (2603:1096:4:c8::11) To PAXPR04MB9351.eurprd04.prod.outlook.com
 (2603:10a6:102:2b6::17)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|WA4PR04MB805442:EE_
X-MS-PublicTrafficType: Email
client-request-id: b159bd17-8cf8-4b17-a0ba-b92317cba3d8
request-id: 0c9e25d3-cfaa-47b3-b897-08df5a879914
X-MS-Office365-Filtering-Correlation-Id: 0c9e25d3-cfaa-47b3-b897-08df5a879914
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	30JjbhwpO1OQJ3KAyq3YfHiGdD3TB/e96v7xXCiRDtRaHc4LjXLatBhP6oyldALV7Z8iGR+JZLHBD9IxO+AaRqPuhkDEngSYkjfKGicXGZRC7vqOrXqyMmDCHEFQlTpg5xNLELLjPG9VtB682gyR7aEkRL8BmJRj0mOs1MO/QYBTLegDYaXgWnU0uHPRaPByfiArq38aO34/AzT98Jt4o2amcrWDMtWAGViOZDGhlLX0l0XlDViRFTJTM1+HIpKI8DqC1Ylbg8ZqMLnbdmRO3grLOkeltimwN1/D5rIHoWPZaDRoUCYRwKCs+XZOsrHGThydQdI6Uz8dLqe54kJXlq/2wW+fDi7MVWVQiPyMhwx8KDs712KLLbHVATiauSQdUg+E2KNJKeKoTvn/WFXY38TRoZ/ustNyXoVFj88FRCM4vaXk4wWwvWhRLXC4bETguVPprlc8qdV5rUNQhp7Av14f8X/oaqtSN6NFYdfmtztqGryUfKFjIyAoY44K/SaznX/XAqRkWhPXGfu/f6w1g4pSkcCMPh5m4GMx92AFCHOXgBRxmsg8Z4pBBjP/G5UJ4ove2dxpcLyWQrGq/SeYrk3+XPiq2lqVHx6bNdCk7jrDQ8IgOscXU/guePgyA3pgzbCxn/xH8AZCxQ0+EGIPDTKe7fZ2GnRKiVIfoaYoI7k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?I43sQIYRBSv/xF9tvzpJjVcPCN9/7kkIqf5bZwAX/g0BvFhuLA8R4IlUk4zX?=
 =?us-ascii?Q?idSaYMklnMq2Q5G5+tWTjnF7PEKB9UXq3vDyXQcPx33tCbCXW4CAg6EUEaXP?=
 =?us-ascii?Q?Zj28lQ84KnySZp3j1Tmy6S4U7UN36n3PgXW/A70auxiYyMl6PgC/B6SF7Qyu?=
 =?us-ascii?Q?rDn4ZBF9jbNo1K+Z3YuvyV+ExqcQYZIypZs98Pu+KQV1wHWEI6lkZTIW1tCK?=
 =?us-ascii?Q?xLlx/9SHL1m1Gir3i7CjCujzFQ7qxV3BFVy+8H+O3HFNpmo6Z/Lr0gkW5nEj?=
 =?us-ascii?Q?JriXLad+hqRblhZK0Smtu1LWU1nserr9c4A8/y2pu1Hn3dC1l/E58D1pGHkH?=
 =?us-ascii?Q?QlnWzutrcw/X9xyd2v3yS5Ham65EjmU+sdU5isCyL4RR78RmYe8ljMOUtFNO?=
 =?us-ascii?Q?dgBHYAoxru/eFFGcokGRYVIuwSn3iGYtKSTVrHmFcQP12TNcq9jh9NrSLyT/?=
 =?us-ascii?Q?JrsBjaCTxEjTtnN+NbmHDUiX91oKnPsANFbqLi29cE4u/q5sW9dNaMXmXniS?=
 =?us-ascii?Q?t1zq2OsKguI2blwnlbTJizJril+QS3uN9h4PXJ3mG9t+L/VBzlExsNknnHO6?=
 =?us-ascii?Q?4zvPk6saDBE7h8JrqZgKFpn3VTOu/WSdLk3U+prp2DHC1txbG/OqbuO58aO4?=
 =?us-ascii?Q?jCTw9HsGdvkndnbha2H709m4Acg/+Q7lNEfybwvFuMZoA0ESdQqsghZDGDIi?=
 =?us-ascii?Q?36ZHwi8+vH76qanB//JUj85hhBGflOI25EHZzuy7T5PqJxeMwPa8TbsAljxY?=
 =?us-ascii?Q?kGLeRbSmc0//++Z04RASzOL1029Vw6L+RCKGyWgpHmWszcWq+SVoD8U0++Q9?=
 =?us-ascii?Q?vV6nzJbx2fvygSMhIKfQKB4Ccn4XAgBDr3qyYFEgiFITYLQ7PLn6btBHdihA?=
 =?us-ascii?Q?n3HCUnbQpL/F1b5aIpEUnLkF5HWrzTSSsBM5neN+TMm+ot8dRfzPJVZXsJ3M?=
 =?us-ascii?Q?E3dJDCRhSgxjE/pJ53tTVxoeWKQXnKmcBntETFjl3GXCgQW3SZ/EFoqV+5Pq?=
 =?us-ascii?Q?jB2utEBpXoZvZT/8RczjLn5cs/lkJYY1NPxOo1oehAtBc7u8DsQ7zm5PHaNu?=
 =?us-ascii?Q?DlIHyp8iDZchZ7qk2VGoL2Jz0WpB2V8xeKgm/nFW1ZhnGjlOcMs1rJM4xmow?=
 =?us-ascii?Q?hKRI0tDSfci0dYtQahUlSQBBi9Sfytb11TLWV5ht16YD6QB4AzNQ2x5kvyxl?=
 =?us-ascii?Q?Z3MED1NUfOR3Fpjmtbw0l9RqRf0B4aC0XIiaSnVbQifWX6cUtQzfE+YEenT3?=
 =?us-ascii?Q?wqn4KBARRQyroL6Wt/5dBG7kR2MR+KS9XQzf04z2b2So9/6AUJSVcry79uUu?=
 =?us-ascii?Q?iY7f/tzjJP1H5tY224SP3KMEf5DzihbMxt2tLtzB+7NNqHb/yLUO4IEllBBd?=
 =?us-ascii?Q?WWURy0v4ruqOc9IMM4Ysnlc9BSaQP70F33CuJTx4iaFZuGqTiq2afu3c2jBJ?=
 =?us-ascii?Q?PezJJIYBH5q+AApYldHKUIrX7AUOflAjAxGNI9sBgRMKFKenoc2NuTJ+4GCq?=
 =?us-ascii?Q?UDjHwMwju9i6fRgs1+HFJkMdc32BsHqxxGSuacf4PPukmMJhHkT7GPrqFIWv?=
 =?us-ascii?Q?dfa3oYMSq5btJsOSltUrP8yo4dL6wfnOzbK2jn37MXN1y4+zON2qLqGl5HNA?=
 =?us-ascii?Q?xNVCSiaMqdyG0HQjvKmjnGf5heBhugvyZ+89y7Ipo39PbIQ69pbwbSphPJ78?=
 =?us-ascii?Q?LfvPbjDLpwEJOb8nfhK9pgsG3xGHNH21EIkd4Vy+0sP29Pwc/tZuPTf6nMac?=
 =?us-ascii?Q?oQVld3r04ZAG3pRr69aAggK0tUgEaBLxPGJhyTr8S9Cit4tkvbq5?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c9e25d3-cfaa-47b3-b897-08df5a879914
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:44:14.7413
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: t4YIrn48EK1ivDosLVuuZ56h37kpYYcSAKViIqNl7+ah20+Wo0H6KvKwrJ5Nnh8fjc0SbxCyTiFW92dbAc7wkzaGW2g5AWCDKNGzRxBgE4T4uGyVWH0hASQhhTFiAaBI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB805442

From: Shengjiu Wang <shengjiu.wang@nxp.com>

ak4458_runtime_resume() deasserts the shared reset before syncing the
register cache. If regcache_sync() fails, the error path disables the
supplies without dropping the reset deassert reference. This leaves
the shared deassert count elevated after the failed resume.

Call ak4458_reset() to drop the reference before disabling the supplies.
Preserve the original regcache_sync() error.

Fixes: 8a0de73cf9dc ("ASoC: ak4458: add optional reset control to instead of gpio")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/codecs/ak4458.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/ak4458.c b/sound/soc/codecs/ak4458.c
index 905c662ec46b..9bc6136e8ce9 100644
--- a/sound/soc/codecs/ak4458.c
+++ b/sound/soc/codecs/ak4458.c
@@ -689,6 +689,8 @@ static int ak4458_runtime_resume(struct device *dev)
 	return 0;
 err:
 	regcache_cache_only(ak4458->regmap, true);
+	ak4458_reset(ak4458, true);
+
 	regulator_bulk_disable(ARRAY_SIZE(ak4458->supplies), ak4458->supplies);
 	return ret;
 }
-- 
2.34.1

