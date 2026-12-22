Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939869;
	b=JvOVu+NIGqnJwJ16QETic1HjPkoo4NPmqTxwYsa8kHOKXB0r6w4ugR/wT38kwFSDZI0l
	 1ahiKuDOMFtqsqRG0ukZQBPfvBF1Ir0WIol2dHpeCGBa66CeJdwrBaP6p/4RGiDuwCLDe
	 lcdLldF2fOMZ0CEowaXQOCRLHOyH3+RR83pHVsO9PyLk2FY1r6kvzWZmHKx3rbHjePdZ3
	 r3oJ+2MYGuzSG57VR5+N48bwDFB5xvuzZTkz3uMbrDC8XbQuwPNvLfE/wFDksFO3uQwhO
	 EDnMWQ5rH7WNjh2dveA0VmhXfj4nVMpyFl6Hkl2EtJk/lWkqsVzqVQG+4xN0UztbBmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939869;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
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
	bh=YAROdTviPpNF/xIDUsF7BIHCPcp2BpbqzDvFH3vTjSM=;
	b=ollWwauEsWJ56AM0nF8xDgqOsD1magSoqjsEwvjbKHcN6YCzu19yy7OYBrchbbga8wfl
	 aKUxySB+DkloBfW9Y9iEjV2hcrQdHzzMnWotjinCXBsGm8OSIVTWveGr794QNVBAjr/z4
	 aIiLYjKvUM7a1FwvPkBvUo3On+FwyEOflgVW6+RXG8v91kzkyMrAmgNTi9P+mUAKrY7/G
	 cWMc1OiIvoZFfGqXkutqlyaah6y7pHbQGqGNv+XpnCsJn65uM9/zT9S3UJp4iviSxLIlR
	 OxMNbPXa+F/07Gd1GkyeERUiu0pI3uQvSiBPj6dU+QWt0x8rnAaZYDIUlXZkaaB7XZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=ZJW3Lisg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.70
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011070.outbound.protection.outlook.com [52.101.65.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71345606A688;
	Tue, 22 Dec 2026 11:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71345606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=ZJW3Lisg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=urAvsh3Ltax2lLsLrxc8qWXsXSVpovu7iFYcAEY01lBtaFC/n3KBMnRA7l5Q/DchdSp37v9jrF6Wdoz8Kcq/tLzydmG9MUVh6tRqSmxTZPDYE5DUcV1VLj5Ywe7U8Vmlk7QkYUk8AOJHe7Z9nAkopwkdi8x5HmS0s9X4mAu3fr8xnu0Xz7h+3Q9rJfWcDk1VyboSA5JtjYL7B6cWfp10ABJmZDcphcdF38gBNMbj0ZkkbIk/yY5WuJ+cPqqUrcqE/ZOI+vqfpTUbWZ9mVH34fbyHie8Qs80Hun278yWlUVr/ZRYMr7TDvnNvXgUoKI+XLbmonFH4QfF2xKrGOJjPkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YAROdTviPpNF/xIDUsF7BIHCPcp2BpbqzDvFH3vTjSM=;
 b=e9LJe3jk8RL9oTALG/YuCboSpNUt9uTIQAxqZt4f/t1dsHZWIWrN3AuE/1wiYblL62qiLBPFIjwA11bxvPIGbw+assMCI76K9mhDtczpwLSzazBVf9ZR5Z3zhNaKyJ8jfHsoDIZQSUv7xg/ZxneU+T1Kj8r8/zQjwNAWLsvaMmsejTE2Sue0epSGMYuxM916QM2xvpKk0i/25+2nk916g7Gnt/C6iMEFZpgSigz1N72VIpuV2YeYcEkpchD+vRUwsJtjakFxsSyRoW7B8/v1dfn74UukJ1U1TNP6PmBWQhrvV3vltyFiv9+A50XGFrS/MhCVVyFwKKzc3a1ZobaerA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YAROdTviPpNF/xIDUsF7BIHCPcp2BpbqzDvFH3vTjSM=;
 b=ZJW3LisgPXLPQyLXtSTcyrq3x/flhBgfPIc4xcpiZY67h/BJB6KokZnmqGv9KLjDx2H0541fnkO3Lt2vkkkIApe3qGldDTgrRh43OklLeC3d4CVzo6arQZ1/xsPgcXavLQVBDN6jSaBTemeDUNdTnpxx5gILcD4jylLCLk83ZEiv2SwqWWZaFiqXCKZxJgb5jzhUtQkzpBhoiK4fEpeeAVCUoqiFljo3V6y7aE7Lwl9g0lDI7zPrHpRr1Svq/k6DECpOx9GRgSAExXsElqVk/eaFmwwUotz+e2upXwJrwmleSskva+skuVtIbMlS7Z2bG273XtqpFdr1QL2XVCbciQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AS8PR04MB7720.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 11:44:24 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0731.010; Tue, 22 Dec 2026
 11:44:24 +0000
From: =?UTF-8?q?=C8=98tefan=20Ghe=C8=9Bu?= <stefan.ghetu@nxp.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	LnxRevLi@nxp.com,
	=?UTF-8?q?=C8=98tefan=20Ghe=C8=9Bu?= <stefan.ghetu@nxp.com>
Subject: [PATCH] ASoC: soc-component: don't inherit a DT node the parent's component owns
Date: Tue, 22 Dec 2026 13:44:14 +0200
Message-ID: <20261222114414.1690308-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4P191CA0033.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:657::20) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AS8PR04MB7720:EE_
X-MS-PublicTrafficType: Email
client-request-id: cc251f9c-d93a-4288-9871-91e20a7e813c
request-id: c1a3b548-b953-4270-5fe4-08df6020ece3
X-MS-Office365-Filtering-Correlation-Id: c1a3b548-b953-4270-5fe4-08df6020ece3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|376014|19092799006|1800799024|56012099006|11063799006|261009223027099003|18002099003|261102123227099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	AIqySoA0YnDAECAKZ2K6DwjW1Sw7TGiwwU/jKiV9IhR7+RGm0MRdASv7HS7v+O3c1rMmc289Ie77PXmdKGjESib5IQLd4oXM6JnO2odiddHBPo5XbS8E62DV9EuowFJADT7TpKDEJD2AblWBjPUjtqbEtGiZxLnUfEWyvl936kMqiZ4JrEx5V698J9MZayT/vlNI6qxcIrDAwxN2jc+CBG4rj9eiizyfvcJujihiOzXAS/ONd3ii5fc9MAGVtyswbOCuIGg8BTlLF67hnpXLF1J2zC8+2bFrBcIAjoLkWMQBroyYZaOkGQp7hPazNSGM11JgzuP/l/y+WjeSt2rlEmpBVotG9ajVX2qQeKMEYUInoN84qP8xqJkICvOVeKEQdserk909vJQWbULj+4dhgqy8lV6M5a/BGl9Az8KVECTZfALYUd/v51ZefmcBhGKr1P1vE+mjg2d2qqSAMuratIdzEMQ+GvzxnsV2psIHFAJyeYJ0jyo3jx4P0e2AqHGYPe16/rntqTi5pn487whiNGzOzBOYgln+clY/Z3hb7Vm+hhvt3JrqNUa7yhIFNtS6NynP1raLgXgIdo0E6pC8ek/v6XGKEkaUHWxLsvtzELjWgW8qfUm5ubOO7wXTm60jZAc4m29P9JuIn5756xLousUhZzMBo70vTplKNyQaDrs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(19092799006)(1800799024)(56012099006)(11063799006)(261009223027099003)(18002099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MUFqYlVDUWxUU0JyUCtEUHZ3NktnWVBlaUJBd08wRDA4aFpZYW14UmZhNlZG?=
 =?utf-8?B?QVAxK21meGR0bSt4OFVzQUNQb0dxbGNCejdtZFlPaWF5WEVNR3BoSnhXTVcx?=
 =?utf-8?B?a3hOWFREWFlZendNWm1vaXhpdVVGUFhKcVJkSlI4QWRyN3IvNGFzMTFxaFlS?=
 =?utf-8?B?S3VibTdzNmp3dStBNGkwZnhCMkkvQ2E3VUJMQU1VT2lOMHNSZGR0R1N5UjQ4?=
 =?utf-8?B?VmRiNmFzSzFPTDNyV2VjRkt0V3Z3NnhGNWU2UHpIeVJmNElSdUpURWo4c0dF?=
 =?utf-8?B?Q2VTN2RnYkVJY0RxWmZZdCs1aFdkRkRkdzM2V2lFZ2dwQjd2L2hkMmx4ZTBZ?=
 =?utf-8?B?M0JDNnA2cFVNbGFCeWEzWmxyZmxVM01vejdHaG1wNzJJa3p0TTN1eE0xOEMr?=
 =?utf-8?B?Q09TSDErY1V6alZLSmFkcFlhMmxLdE1WZ05LaUpHUDY5bjBVcUQ0WDIvKzho?=
 =?utf-8?B?Y25ZRVdzSzYyRk04R0NZL3Iwc1JOYUdqVDdwQ2FuMFZibVJtVDhKTHVTZlpw?=
 =?utf-8?B?Q0NaL0ZMUzk1UndvOWIrY3daWnRWOXlPNVMrRTdQV1dLL3JvQWo1WklhWExZ?=
 =?utf-8?B?TkpuQU5sWVBjSTJxNE96VXF6NmdzMTZRa0F3NGU1eDRNZ1c3Zk1hSkFIUmU5?=
 =?utf-8?B?RFA2eUFOcHdPZ0FHSlp5YWpERGJ1TENaYzBRMGlkTi9xekhjdnZ2Q2VFQWZl?=
 =?utf-8?B?VFoyNzVGelNrNzVYM3ZGOTJwdURBTTRsa3NGQnQ0QkdZWjJacHc5SEVrdWVn?=
 =?utf-8?B?K1R0MnU2Yms2cDRhb0hiV3RqdHp5c0V5RklIQ1FvU21vRTl2cVF3THMrenk0?=
 =?utf-8?B?MlhSaUEyaEJmRDRVbVRETkJJZzl0UWsyalFPdE5uSjRQa1l2bU5POUN6eWpp?=
 =?utf-8?B?Rjl3VHBlY3F1SlRaRFNSMURlRmcvQk8vKzRqdm90QzAvS2toR0NMOTB3SWpN?=
 =?utf-8?B?UVh6VFRWditSME5IZVJNeUgzblI4ZkdnY21sUkdWdzZCZTBCalVBcWZkQmhr?=
 =?utf-8?B?TEhTVTF4WjFVTXBPd2Ftbkl1M3FvRENvNDlnR0I4Ty8xM21EQVJ3emhjYTR3?=
 =?utf-8?B?bnBVL2RJbi9tSDkrK1RpSFYzbktFQUZORnE4MkpiREpJVzZyQit5Z3hBZU5C?=
 =?utf-8?B?MC9CNkRUbWp2Nmx6cmZMeHdnclF4RGxxMVFuSXpnMDNRVmtUeWI4R2xkcWY2?=
 =?utf-8?B?UktyZFBNMnpkYU5qMlBtekdrektWdjcrRC9ubWJ6MzRnR0tXZFdwK2VmQjI4?=
 =?utf-8?B?YVo3QTZKZG5QZTY0cXQ2UUduNTlBQ1JTYjRRdGdoQlZnM0QzTzVkaHVWcVYw?=
 =?utf-8?B?N2kvYTc2SVo1S1czaXVqUUlIR0J5UVQ4NUFMSEduS2xnWVYvVmFZd2hkbTBu?=
 =?utf-8?B?anovdjVmTXNYaHdnTElYSTVvbTJQcU5RNnBJSDR6VFhtOE9HZmxnbGtYQzVj?=
 =?utf-8?B?RVlzelVBbFhCUmF2NE93cTBCL0ZjeGladnZWM0lnYzFHU2VVeHdKTGI0QXVD?=
 =?utf-8?B?WXdaMW5ncjhvUGNzeDBwQ1pRVWxVcWordGdKQWpCalJVQTJ0cTRKa2d2N0JG?=
 =?utf-8?B?QkIxdllDaEV5aEU2TmJSVVNsTG1wemZmbS9scGFvV3E1aGN6RHZZN0ZjMkVO?=
 =?utf-8?B?aHFvUEtHQ3Avc1d3eDFkR0JDdVE1YktBWmZFV212VnZVQm9TK0VnZ3pTSXNJ?=
 =?utf-8?B?RWREdWZoTVhKdVhJZGluWUlMdGdERWx4ZCtyRW9GRWsxTmNGaFhvMWhmcTEz?=
 =?utf-8?B?N0Zta0h1U3ZXRnAyTkRBaXpLNnZpUXpka2ZaVUlleVBWWHRGT3hvb3l2SkRx?=
 =?utf-8?B?N2xya2lzcGxjL0drVGlYeUYvM2I4WGtkaTI3Sy9haFlZaHdMVjhVb2tZY0Ix?=
 =?utf-8?B?UEJvempoMDc3aW9PcVowMGVjek5zMEFnRFdTa1RPSFdEK2hOaWE5YXlzd2xk?=
 =?utf-8?B?MllpNVVYODh0eHhNSWdJcXluNzNJejdoWm5nRUxJYXQ5QlJsb1JiUC9seGlD?=
 =?utf-8?B?YzlrOFgyZDF3VjVOMW5ZcmFrN1dLZVY3YUM5LzhuYjNXNzhDS0pTd2E4eTMw?=
 =?utf-8?B?TmQvU3VZeEpLUkR1andESDV2QnpjSkczeU5wVWdMSzcxQndUM1pzZSt4WGtF?=
 =?utf-8?B?MnJuVUdmTER6L01sQmE2MzNtQk42QW1BdnMweUNzNTkyNldBbktlMVZJbEdZ?=
 =?utf-8?B?NHB5cUV4YllJalIxV2orNGNyMm1JR3BObFdZcVBPNEtudC9BYTA4M3FDa1hZ?=
 =?utf-8?B?c3RKejhkVC9xWjlQQThqNEI5ZnJEUWRDVTJwQlhoUm5NSjU4TC9XY0c4TWtR?=
 =?utf-8?B?cElaSjJSUUNURExBOVRDNTl1ZWFyRUlLTStFNjZLVVN6NGhtV3FJdz09?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1a3b548-b953-4270-5fe4-08df6020ece3
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:44:24.1423
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oEMAif27lqNWH9FmGo2uJYIdb9oKXE624w7y1DrkEDORPt04OCV4RiC59558t18D8ZZdKiWYyBRYqbrgIZblOA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7720

snd_soc_component_to_node() gives a component without its own DT node
the node of its parent device. When the parent registered a component of
its own, that node already identifies the parent's component, and the
child then matches every DAI link that targets the parent.

This breaks SOF on DT platforms: the probes client is an auxiliary device
parented to the DSP, so its component also matches the DSP platform links
of the topology card. The card then tries to bind the probes component,
which is already bound to the probes card, and fails with -ENODEV.

Only fall back to the parent's node when the parent has no component.

Signed-off-by: Ștefan Ghețu <stefan.ghetu@nxp.com>
---
 sound/soc/soc-component.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-component.c b/sound/soc/soc-component.c
index 5dce8af9e755..c6939ccd5de2 100644
--- a/sound/soc/soc-component.c
+++ b/sound/soc/soc-component.c
@@ -1423,7 +1423,10 @@ struct device_node *snd_soc_component_to_node(struct snd_soc_component *componen
 	struct device_node *of_node;
 
 	of_node = component->dev->of_node;
-	if (!of_node && component->dev->parent)
+	/* the parent's node belongs to the parent's component, if it has one */
+	if (!of_node && component->dev->parent &&
+	    component->dev->parent->of_node &&
+	    !snd_soc_component_lookup_nolock(component->dev->parent, NULL))
 		of_node = component->dev->parent->of_node;
 
 	return of_node;
-- 
2.53.0

