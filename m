Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212069;
	b=U2RbAawhrTebbPgaz9vrJTIzKrWfymZ0072VC876MFQ0zgNSQ+zCusehjcfTV7qshyxt
	 PRabU5ydopY7edNwCoFuAbMM2sythNwtRwRomjkqjjz1Bpnc7p+bGO7CMLjHgeRVxChjc
	 91Rbq1B03VI/9Lnudorg+RbQpxOr59uRmPrkv5fWh75NguXu1vp9oWd2ls0fiJRABy87h
	 LPDq+/2F/V2DPFn2ncGyKAomSEnIsknzgl3naHOhk82oS9V4lOuATp/r7PWxz7wfmn6rT
	 E1dbv6/QgJPj1GmSK1vgEBlRB4ENNYCOu8yXOp6G2+q5ABYRrJsJBTSsaFQaQ9c653Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212069;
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
	bh=di6ZhjcLD56TXWbw5pt/+uacDCJvwf1P3ryHjh6Fvfs=;
	b=d7tzxEumyqxWcfiFIgCNKXV1aIAa+RaHVBkvI3yTrsiuXAaekdaVlRDF084Q+wU1aumR
	 3/kvGsCOM6+VUVmoJvivxa5gP6oKackN8FgakUDLaxfwfIedrVP26K9rNTeS3ouCsWS4S
	 tXwyjyn/noDd4VSj9aaEp421HpuivIxbH1a12lOQT7iSy59ftMFB9KJjRSv9D/VRAV7nD
	 ad54IgMUlqtdTmzXVyuGYDbSV91PnZG32l56TCnCrhxRsvx1lUNHRUEx3WnGtf0Xxxjfo
	 xRWrwSIQXexT3TNU+XK0PtVEC8LxreiaSJ/nwg4BJNuD3Y6jcsjzFQGVpcgWdkIrPZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FQYQHOB8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.7
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011007.outbound.protection.outlook.com [40.107.74.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4A1606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C4A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FQYQHOB8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RbvFe/NW1z4xE8L1dia1MoAk1OpC10LyXzq74NLTy4HSV1/BKALrRYi7QiE9KYvx0wSxHOsZwX3RSJtgiKrZsXN0jUkYoIQWf8Oj9wga8sOWu7S3eLRdC+IX8pdvnoFI+oqQa6wciqI+fOrgkrakcvySvFKLgewAqF0fNkhOZ0BhFpT64lo9LdiA+H1haeqqFRCNBCieQdHG4KVFLvu8BpXYNwrsoQaql6UjHtfyZq8b87d3E7/XnzSUuCHfq4eJn5jdJNSm+u2ZsSzA5ItxlaVEE9LdeT9INJTkUtq32okoBI33pLeqlJYz9vO68apsylofczwfW+0lnPMWVT43rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=di6ZhjcLD56TXWbw5pt/+uacDCJvwf1P3ryHjh6Fvfs=;
 b=OrSE3sBs9ldOzb6r3kSbY3wGB0NYO32TJzLoT+G2QWkZ5Lk0M/5UmUg3J5zDKpGnZyC4AuQ+y4jC/1t+kcMA1uN3OAcRMRZh0pMrYNliUv/bopTXsC5timMHf+0TDaER9Tek+f4OssC6xNmqofhUjB+x+rIBPFwT9345BqepS3X+7knJFR+iF8OB7GrIdh1YymyasW5PZXDFzs4xBRj1yeR1uqi1lCEx6oj4gkADfDNC5xQHZy8h7OoLc0x0/pQQoGxu79jrXxidJ4PlkNbPidjl41V/NL/IYqAChPHUYsifBY2THNfqSPYgq54W1r3je21IMxMisCQLQoDlyOu3TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=di6ZhjcLD56TXWbw5pt/+uacDCJvwf1P3ryHjh6Fvfs=;
 b=FQYQHOB8dP14sjmbncKHg8b+LE6gUizSDg070xysNwFU906U8j7eH/RFSZkaDAYjsZSlQd2t2oiEUQzDpl9hk/YKVO+gW3vmhknRA+PsP/YBEhHlqAHlv52JLwtxy7ihuzw4Wmsuo6wrCiuuke8devhC5JS352ly5s6jn67SGzs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9290.jpnprd01.prod.outlook.com
 (2603:1096:400:196::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 01:34:26 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:34:25 +0000
Message-ID: <87ecbkbq73.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 15/23] ASoC: soc-card: move snd_soc_of_parse_audio_simple_widgets() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:34:25 +0000
X-ClientProxiedBy: OS0P286CA0087.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:b0::20) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB9290:EE_
X-MS-Office365-Filtering-Correlation-Id: 78d65c0d-54bd-469d-4f3e-08df598262fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261102130727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	WESpcKNlL/ETVbqkkI0zrsEm6ObI4STrDuD287cQ9OIpXkFvQ3sBbgHN38UmS1cGhQL+JC9aVFoBOKD6Ysxh7Xcv9q7FMOUQQDf/s12foYFR7BY0GL8kRVkwaGigaaNuFaILBVRsiTh64QcYzJ7qkkTFx/ggg3C/2rHz5EbM1/kBjZANGy5d83oaM7mIbrVFCAT6Lm4nPiAY6O8ckc84e9i8OokXGfhSW5JsCksGSYg6Req6AXH9Spw+aJIKid/J52ZE51GRw1GGUzr1We+69H5qPP8De8iN/Kr6CqKEhRfRDjln9JLTA1zKRSerqUrLQdHF0zQCYF5w3M9R0h5S+5FJ7hhHoLSzZ9Lwrfa0dZ7clR4XAHDUG6mKS40EH/tbZ5tValXgK/BfngTqcBqXL/R7bQJABjfI08Zed7WxSQb37E73m45MFMZ1OAkgPcQXKZz2YSah0WcVXPNgCf9eNuTh4qDIRas8tbTQKNIkVBbieuWPGTlUiF0I917u3EVhlqD7D3imZMkDtZOo09fIeEyNtmTBJKwXSA0oOJJO6f/63SZZckwoR3pZG4yXKKzocGw2XF92xZwdaXZn1S/k4sP8IklDZNaJl1VgGelAoKhxvJD1mkYai6nMIivbiGO1ChcVn/J/5cDHjNg1BXIGvIqK7SCO8WXgpg8iGnpcDKyiOrKd8dm+WB1JXN+R7SkggRg+Mr0ZbDlUT9b2BW56T/PXiQtiab53eBoHm5EZ0ug=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261102130727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?d6dLc6sI/oYqLudjZC/LouZhJICtE9k47V8X/I6NDPqH1FiM8mnqx403+Ljb?=
 =?us-ascii?Q?NQ8kZ/bvJ295i1Ju7XFoR1yXRmyCPG/JRSXKpZk3kqwaCwmXD3GZ+mPLxIPl?=
 =?us-ascii?Q?cer0nIrcZan4M2C/AB9An+yh0tIT0TrMAFJWj3TlKzv9N2i1SQVPZLwvtTHb?=
 =?us-ascii?Q?HM7eOHGCpXpwvWf//Q/WMmJGQP1JgR0HQpv30c6T6GwcnWvUCurfqlFRLZUX?=
 =?us-ascii?Q?tGBTHhf5TCEKuTOqjbpOKfK6SYWiqE5jupw1nNckJ4W3Qhp3GB16sA+wzTez?=
 =?us-ascii?Q?mSFOX/h+wiEtO6/WyZOOXqqGRYx0HY3OES9nFxQnKq7qPjBlMTsPnxc2/6jN?=
 =?us-ascii?Q?xYSOnLyEw5L6W7FMtfKltRhfDYHRo3OB9b/mJB5W5u5Fe6R7ajo4JXWOnQv3?=
 =?us-ascii?Q?ysm8fIQ+fSwRSub1QYvoZAzxr8CFQW1pjtez/Hw3+00qXcHKQ8W8X/pKGGTo?=
 =?us-ascii?Q?bxsSv6TXw5BrwvnrwjHEjUxmnS5YmRVhwBpPXX037ZxPZHrFs/g8a6xbeQNd?=
 =?us-ascii?Q?cVnoIkgTRoEeQrOlNLmhIl+uR3TmAxG0ktcT95Io2N4V8M/+ngovdTxgj9Bj?=
 =?us-ascii?Q?PKQtjAvUO5GGWoo/CtzaxxcS1w5HRfvuipGzvrEa+fnE9ZwXAb7VSFLqhHIM?=
 =?us-ascii?Q?fAW3tauxI3ycAepTAHN8abco7bIXJ1ypA7bX5xQV5OyYret9dLSrtdhZIxDk?=
 =?us-ascii?Q?xNakwHDZ8j+eSas/71GQRFMY0XoP9Iw9MDQovLwqmHmeBBL9UnJHodEnKwA8?=
 =?us-ascii?Q?6ZU6vMPd7GneiMIwT6aTyt/OgJghjXVtuOc3+y/Pydgab6NpNDUXi35ld3Eu?=
 =?us-ascii?Q?lj+XBC2CtkFtmNUJ66AjRXx9DCbhosrxu8d6fcYLeVqSwttaLyRxNCSXL2UN?=
 =?us-ascii?Q?EtbFJBzHZFk/ekpH1oJUqwwJyM6KqcWaRtxbZmDv0PzezRTMOvp7qkRJn9ZM?=
 =?us-ascii?Q?IMqFHBGcOctMzInWkcx5iHqE+JnzReb1UScm4Z61hyAcxmMb2HO019C8cizA?=
 =?us-ascii?Q?7dS9TMBhUpsmUrQzzEPhnFr3d1QeL6scdZgXL3qTzvsjcRUgelR5/4+eFynX?=
 =?us-ascii?Q?Uo0fvbFFcNG/01xblOFWQB747DZL4YJslYqakYzTrTyy4gVnNT4kVHIHDS52?=
 =?us-ascii?Q?nsFcUcumaBX8fjAsObBAZNgpYJF5ZsJh5Ul6PY+zhrxSqxhlyTr2kJjdh56F?=
 =?us-ascii?Q?s3T1k/aTVRuB1bSXzKbHK7aHEBws/UcNRXiQAwif9HRZ7Jg4ddeJYoVqQBAV?=
 =?us-ascii?Q?NesNb520QhVWgFqamPwFbgEVmS7XAwT6pcnJJEzo8q8TNBQCXZitYfedPxeb?=
 =?us-ascii?Q?io6qM5dTAXW/o1oi1gMJ6dLNL83UQ1wWPg29aK1KlRqIfKHLUteyDlvvc0Dn?=
 =?us-ascii?Q?Ql2SBVlfcmD/Yr2F5mgQy7rO3tUOhm06K2B58Li0NXwdhRkwIZLTo1JKlknP?=
 =?us-ascii?Q?ycwYvCnmUOt0occ+bjXKkAUVejV4445/emBwSM2xw6wnNfF3EuLXEo1/0QXR?=
 =?us-ascii?Q?rYKqs3s5WQXjQGGkm7ppI6H7P+YdaizXpuwnpVZ/p76tkigONAKfczCWfsNU?=
 =?us-ascii?Q?WVMZ6U73KN79MpBcqbYyamtqoyUvdzSZCzsYogHaTIS1mxQ8U9kzfSMX2X2Y?=
 =?us-ascii?Q?rrxslQn22el1mds+6b+AfBzieASp9dIPhW1L0Pol/lz/IXlnPl5FhBWhoK5X?=
 =?us-ascii?Q?A3Gy9fat+/s+RrBjtF8xW5IwN1lQo0Sa+7KB1DRs7WTw6xzUn3luEeRX7WQU?=
 =?us-ascii?Q?81sA/+NDrDxRrG/7SZ72uoFQ1gW3ZnJfBj8VjtzR7EQzQWpa7lSk?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78d65c0d-54bd-469d-4f3e-08df598262fc
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:34:25.2200
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: spcFF5O7/Snd/vPeRBYy3MvHtt5eb9uqwalMsB4azytAz/uLs+7AD5hdxWQO2kWnqJn4zlX64blkw1Zi14LT+s7nYhSVvVjYvuvjBxRjIoVQX0ijqZP3yLYPpNuCsM+D
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9290

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_of_parse_audio_simple_widgets() to soc-card.c

It renames function name
	- snd_soc_of_parse_audio_simple_widgets()
	+ snd_soc_card_of_parse_simple_widgets()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  2 +
 include/sound/soc.h      |  3 +-
 sound/soc/soc-card.c     | 85 +++++++++++++++++++++++++++++++++++++++
 sound/soc/soc-core.c     | 86 ----------------------------------------
 4 files changed, 88 insertions(+), 88 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index b2ba7b6cadf47..177f7f58659b0 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -48,6 +48,8 @@ int snd_soc_card_add_dai_link(struct snd_soc_card *card,
 void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
+int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
+
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
 			       unsigned short vendor,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 61373e672f1fe..7bcf4ba86d520 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1276,8 +1276,6 @@ void snd_soc_util_exit(void);
 
 int snd_soc_of_parse_card_name(struct snd_soc_card *card,
 			       const char *propname);
-int snd_soc_of_parse_audio_simple_widgets(struct snd_soc_card *card,
-					  const char *propname);
 int snd_soc_of_parse_pin_switches(struct snd_soc_card *card, const char *prop);
 int snd_soc_of_get_slot_mask(struct device_node *np,
 			     const char *prop_name,
@@ -1417,6 +1415,7 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_add_component_controls			snd_soc_component_add_controls
 #define snd_soc_add_card_controls			snd_soc_card_add_controls
 #define devm_snd_soc_register_deferrable_card		devm_snd_soc_register_card
+#define snd_soc_of_parse_audio_simple_widgets		snd_soc_card_of_parse_simple_widgets
 
 int snd_soc_register_card(struct snd_soc_card *card);
 void snd_soc_unregister_card(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 365393d3e6386..d87285655dad5 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1325,3 +1325,88 @@ void snd_soc_unregister_card(struct snd_soc_card *card)
 	dev_dbg(card->dev, "ASoC: Unregistered card '%s'\n", card->name);
 }
 EXPORT_SYMBOL_GPL(snd_soc_unregister_card);
+
+static const struct snd_soc_dapm_widget simple_widgets[] = {
+	SND_SOC_DAPM_MIC("Microphone", NULL),
+	SND_SOC_DAPM_LINE("Line", NULL),
+	SND_SOC_DAPM_HP("Headphone", NULL),
+	SND_SOC_DAPM_SPK("Speaker", NULL),
+};
+
+int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname)
+{
+	struct device_node *np = card->dev->of_node;
+	struct snd_soc_dapm_widget *widgets;
+	const char *template, *wname;
+	int i, j, num_widgets;
+
+	num_widgets = of_property_count_strings(np, propname);
+	if (num_widgets < 0) {
+		dev_err(card->dev,
+			"ASoC: Property '%s' does not exist\n",	propname);
+		return -EINVAL;
+	}
+	if (!num_widgets) {
+		dev_err(card->dev, "ASoC: Property '%s's length is zero\n",
+			propname);
+		return -EINVAL;
+	}
+	if (num_widgets & 1) {
+		dev_err(card->dev,
+			"ASoC: Property '%s' length is not even\n", propname);
+		return -EINVAL;
+	}
+
+	num_widgets /= 2;
+
+	widgets = devm_kzalloc_objs(card->dev, *widgets, num_widgets);
+	if (!widgets) {
+		dev_err(card->dev,
+			"ASoC: Could not allocate memory for widgets\n");
+		return -ENOMEM;
+	}
+
+	for (i = 0; i < num_widgets; i++) {
+		int ret = of_property_read_string_index(np, propname,
+							2 * i, &template);
+		if (ret) {
+			dev_err(card->dev,
+				"ASoC: Property '%s' index %d read error:%d\n",
+				propname, 2 * i, ret);
+			return -EINVAL;
+		}
+
+		for (j = 0; j < ARRAY_SIZE(simple_widgets); j++) {
+			if (!strncmp(template, simple_widgets[j].name,
+				     strlen(simple_widgets[j].name))) {
+				widgets[i] = simple_widgets[j];
+				break;
+			}
+		}
+
+		if (j >= ARRAY_SIZE(simple_widgets)) {
+			dev_err(card->dev,
+				"ASoC: DAPM widget '%s' is not supported\n",
+				template);
+			return -EINVAL;
+		}
+
+		ret = of_property_read_string_index(np, propname,
+						    (2 * i) + 1,
+						    &wname);
+		if (ret) {
+			dev_err(card->dev,
+				"ASoC: Property '%s' index %d read error:%d\n",
+				propname, (2 * i) + 1, ret);
+			return -EINVAL;
+		}
+
+		widgets[i].name = wname;
+	}
+
+	card->of_dapm_widgets = widgets;
+	card->num_of_dapm_widgets = num_widgets;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_simple_widgets);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index b2a4f46c179f1..20899cf5357f4 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1332,92 +1332,6 @@ int snd_soc_of_parse_card_name(struct snd_soc_card *card,
 }
 EXPORT_SYMBOL_GPL(snd_soc_of_parse_card_name);
 
-static const struct snd_soc_dapm_widget simple_widgets[] = {
-	SND_SOC_DAPM_MIC("Microphone", NULL),
-	SND_SOC_DAPM_LINE("Line", NULL),
-	SND_SOC_DAPM_HP("Headphone", NULL),
-	SND_SOC_DAPM_SPK("Speaker", NULL),
-};
-
-int snd_soc_of_parse_audio_simple_widgets(struct snd_soc_card *card,
-					  const char *propname)
-{
-	struct device_node *np = card->dev->of_node;
-	struct snd_soc_dapm_widget *widgets;
-	const char *template, *wname;
-	int i, j, num_widgets;
-
-	num_widgets = of_property_count_strings(np, propname);
-	if (num_widgets < 0) {
-		dev_err(card->dev,
-			"ASoC: Property '%s' does not exist\n",	propname);
-		return -EINVAL;
-	}
-	if (!num_widgets) {
-		dev_err(card->dev, "ASoC: Property '%s's length is zero\n",
-			propname);
-		return -EINVAL;
-	}
-	if (num_widgets & 1) {
-		dev_err(card->dev,
-			"ASoC: Property '%s' length is not even\n", propname);
-		return -EINVAL;
-	}
-
-	num_widgets /= 2;
-
-	widgets = devm_kzalloc_objs(card->dev, *widgets, num_widgets);
-	if (!widgets) {
-		dev_err(card->dev,
-			"ASoC: Could not allocate memory for widgets\n");
-		return -ENOMEM;
-	}
-
-	for (i = 0; i < num_widgets; i++) {
-		int ret = of_property_read_string_index(np, propname,
-							2 * i, &template);
-		if (ret) {
-			dev_err(card->dev,
-				"ASoC: Property '%s' index %d read error:%d\n",
-				propname, 2 * i, ret);
-			return -EINVAL;
-		}
-
-		for (j = 0; j < ARRAY_SIZE(simple_widgets); j++) {
-			if (!strncmp(template, simple_widgets[j].name,
-				     strlen(simple_widgets[j].name))) {
-				widgets[i] = simple_widgets[j];
-				break;
-			}
-		}
-
-		if (j >= ARRAY_SIZE(simple_widgets)) {
-			dev_err(card->dev,
-				"ASoC: DAPM widget '%s' is not supported\n",
-				template);
-			return -EINVAL;
-		}
-
-		ret = of_property_read_string_index(np, propname,
-						    (2 * i) + 1,
-						    &wname);
-		if (ret) {
-			dev_err(card->dev,
-				"ASoC: Property '%s' index %d read error:%d\n",
-				propname, (2 * i) + 1, ret);
-			return -EINVAL;
-		}
-
-		widgets[i].name = wname;
-	}
-
-	card->of_dapm_widgets = widgets;
-	card->num_of_dapm_widgets = num_widgets;
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(snd_soc_of_parse_audio_simple_widgets);
-
 int snd_soc_of_parse_pin_switches(struct snd_soc_card *card, const char *prop)
 {
 	const unsigned int nb_controls_max = 16;
-- 
2.53.0

