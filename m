Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880808;
	b=vKY7XbzgAy0iK5r5VGDqSr99zh/N/WqJe9iOcKPxmSZIx4RD2nCS/BHibv8pMvGeF7Zy
	 OyLjiEntRZZLisoizydeRkgKmYG0IKZniKG57B/P67mnLsfPYF2nAI7Na+KQJZnfBxcR1
	 hVUDRn1I3Pqs/mrenTgthQmsUyoTTG1JQlu32uxv5hFoLUbtXWQAslO90dgNakbOAbfSe
	 tnCiHqknPEOVfxR5AbPxbnnCOft90I3RQSerU9rloWa50iNcCASV/ulYH24NeE8rPtQEm
	 e9kxuuyj+XNGwiGw/20xJ0ai4QJCn56Xq3DWkWfDh6BaBTcG2aDVwnJ/GisPDypOlLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880808;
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
	bh=Lehlz6jKDHDYCdxj+dspBJwWNzpuVSXpaEBB5Lrfqls=;
	b=nwWfneIFjIUz/DP6nMRy4v8xxCx3AN70aZRrw5HDSqao7Q9swQw8BlmFtwr7Lqkn+qH/
	 xTrlHZW33+aRAgPo+maZ6rLqWb8o+e3ObZTn71tdo0zKhMA4TdIQnNz8EZuN+Z4yeWCdJ
	 9KLqhMceQJ5jrA0LmXA0hXcSx0a9OuoVDb7eXRwbgH9GwJyP/HoPLA1HNBQh44BaIEXce
	 HM+j1Kq7WhKXETiNpu3wGL1tE0YKbJehBgcMJ93rjTHu4Yy4vqext+5sAl/UM9wfE0Vy6
	 zN+zO5KT4Lgevfl35SrYfGEt+A9nGgFiXPx96e7qooZjOp4NsI6q4610Tcc/jpd1pZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=bKwHFWZ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.49
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011049.outbound.protection.outlook.com [52.101.125.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849B5606A323
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 849B5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=bKwHFWZ0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XNtPZRM5zksIZ7AxnNStKre6vJiDGIF9X8/sRMQ0evg+78ob++zANwOFRBl04siXwl+M61F6e3uYXRt4Zy5MzuSeNuVIR0S9YDxo4pmQXoKPNFpNykorAT7n6NupvZ/xwvy5anDckGDcqFEbXQq8KM/ns7CYo22zdSg5j3uxOZEcaY79URHvrLQj4gNH0JYa43f30nW4KQJbLQwd164iTfjDFCBIuAtrO5ZfW1PXQ7FgoaCGhqvbJjDH75N+EINCSPVclFhN8hPZduZ7RcVc7rpz72M+Q6ho5D/D6mRETHYHZDbfguLtcypP2m1Yl6dd9ucVzGVoE0sQIYjkRpGlgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lehlz6jKDHDYCdxj+dspBJwWNzpuVSXpaEBB5Lrfqls=;
 b=kGKiOlWIjf68qe7xwm2QrX198s8fh4pnc8pBk7BXsSWWDLfX0aInEaarEb3t4ZAiSgIefsJc9qF6pzIzEOMgPI1b9YCCFYAV7pe9sJ9eA0yofaEieVtvPGCzpNHIg45wcFYJsVS5vDFgrsiRvR6BowxyLEj+MlTwd0jTTTMDX9+PMrpPBWPtUy9dj0sqGqLCjFZWTEFsiox8k8MiBkjbLxtfNOXcz38wqNDrat0Cft2zZgt4CrkLUBJ2aEcPEsVlrlZpI8yvMPQjmY4xEb4Nkk+4VReeZoyPCdJCfu3zInljMvdzAD7F1bjAlTYmJIWkMRLB1XddOizpOaIggp7XQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lehlz6jKDHDYCdxj+dspBJwWNzpuVSXpaEBB5Lrfqls=;
 b=bKwHFWZ0L/X2BxZhyivuuEorTlR1J1uSCqhDV49j5k3m7cTXid8MHY9HklLNReP4vE24sLb8tc+Nr/+bY9DRw/Zp5JvyYB7a7kYROWVSqzmnARZ+RuEUem7zwuTqYXxW+vzNZMh2I8IyUhkp63tcbpDxzKK03kta6VxCJAf030E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS3PR01MB9607.jpnprd01.prod.outlook.com
 (2603:1096:604:1cc::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 05:33:25 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:33:25 +0000
Message-ID: <8733s54s4a.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 21/23] ASoC: soc-card: move for_each_card_xxx() to soc-card.h
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:33:25 +0000
X-ClientProxiedBy: TY4P301CA0072.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36f::19) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 1999154c-bcae-4969-e4f9-08df567f1cd5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|52116014|1800799024|56012099006|11063799006|6133799003|18002099003|22082099003|10067099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261009223027099003|261021123027099003|261022105027099003|261102123227099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	OT7QIoUSTdbhkjdYU2yE6Qa5c4zxJGTq8W62NuPnuZz/w+gFFX0I4sD07uHlUXhJJVUpuQgiIOYIIDStB3eBHPHDFEUiJijPR14hPDkcjgUiONIa/P6dDVlpqincERiiQ//evwFJUVgbk0JVjtg/Y+diTSOAKAE52BUtMnsE2N2EcaN9NUzIP5PN313KQs0s7847HEMHg/Pwu6YZp+3XWOo55QPsxbJ5TLtg9S0HVRHnEpnqB/b8SQWYICU0uWWdNGY6jJ9QnvSxzC3IpK7VSNgcO9psPoG0G4QMhuKWbi+LpeikVyd1UN0KGT/+kmFmvaHvqb1DlwXqsX9V/6v9mCXPjJFW7bkvsc30H9atzbtk0PE1vNKPvd1kGKPwZCwaY2jTP7LyTE9dCh4fJX2oBsu/arJWA9i+nXb/wDU/7bzsKLUhw4l74zkwtCGuWokfXZm1dc6jDkBNDyqUYIt/KikmNV93SASQyC7kyYPBRf5CsnQ4GdvIDAjQVwqz6nThOsMGIQ/ek9XM6kV+L3x2sQwsRXJKmE63GyGZR8LGTh6zpaarlYCGtwJAhIEAuv9fm2A/p/aS5P8SUhUWJG8thdK58pcx9Lg2iTj8QabfYz+s2zdP24Jl6S99R+NxPLI5vQuVD+PbQ56BUpTZjH8mAwPqvMARMy0iAlOzJpu3Q6vPzl0o3VSE1bSXzIXtN/I816j3HoL9MR6pJcEJLvwvIBQehvhJosjIQQ6GF+W4mys=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(52116014)(1800799024)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022105027099003)(261102123227099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Uf3CmI7RmJ7jFmEHLuWAGrPZ+MYUSPn2ldUYsnwT304FV65M1ZlW+le6K4zl?=
 =?us-ascii?Q?SbRhkkc5En4BOt0C9/8EZZRoJ1hsH7Mgnka/aUxRUdjoYAWOR2OU/DEl4En3?=
 =?us-ascii?Q?Na6DBj7p2EznpgVzcIN862SUWCqXpE12vXuw4m2An1F7MobdOxckiMfoblVa?=
 =?us-ascii?Q?KFXaUkyQ8PVMxKbRJ785JwelK9Mpoc3tOw+9O99O7VXjZFacyrcO2VIlLopk?=
 =?us-ascii?Q?wbKuYTUUrl4aZh9fTvlSh7+VwluStB50OnMtCKVccR+cQ75Gr0gNa1aN7DGV?=
 =?us-ascii?Q?1IMkZI9TSObAuUvbi9FOJmSG62RCJwEdkH5XXyP08jJFiuPAEc72bSIB49Jm?=
 =?us-ascii?Q?R5X8GC+AIvQux42wSe/Fe0qZ4BkTo1PjH+7bKg+rzKXLpo5rcRKfpv+L2SdC?=
 =?us-ascii?Q?5EuXGYmVrZHvXCgkBGRwVV50pqw1eoUU1TTP1gFMQ40BgyQfE0bFoMWQidVI?=
 =?us-ascii?Q?fxGGQsTiHnmnFaZ/E16456XVL2DR+G+iGV3Urrbswi9lYImpt5axQdVF6lv+?=
 =?us-ascii?Q?d/j5Lk96Cb/NYH7k6PdLuFYKJzsp0qBvWyyoPpx0TMr1XHph4dapRKxQAPrp?=
 =?us-ascii?Q?oA/10+5QkAr8pECWoUrs4C1CUhmw5uyIGt0HpXLM9fUIYBxa8SpVW748w8GG?=
 =?us-ascii?Q?Y7/+eHpezXi18MuuZgx8Bc49JArNUGOZ03zrxVVobFgSQ+141d90DgV5AZTW?=
 =?us-ascii?Q?J+9nh0bNfLw178YUzZqqxUwtbYEsV1wmpx8RjCtGXbZimaQH3Mtt/GsAEkpF?=
 =?us-ascii?Q?nyQqvZExWZV9m+RI3YYTXeZd6+D6Yn167Yya/oSJEp0zBdXsIhstEa82571h?=
 =?us-ascii?Q?PpCCz2MDtoUOEI4Wv0Hh8c8/td4uZwb+2S601BacDGjCxZ02wYiNlTW+SpyO?=
 =?us-ascii?Q?9tPF1Ao0VfHzBUjd2IMvhPK+XaWwxZFtk/2cH513nCJcw+qW6JLRa7bm0+mU?=
 =?us-ascii?Q?y5y1PFqvd5a+RvlHUYhctJvS12KG/3b7nrVzMW6E7HutAID25SYtm3MF2kuJ?=
 =?us-ascii?Q?N8aI4r8MAC8RQevW0AddfeIq+JjYnMciNWhuoGPX4x6rtXlLwZ+IcwpOY5bg?=
 =?us-ascii?Q?r1BWbqyQx1Vo6aSwFMi7pQlcbxKv7AKpv02hGZ8z0RoeSJ+vf7ue7BVwNqBQ?=
 =?us-ascii?Q?vv2ShkdDHQAQT8FJclbPPbO38bA+xNqYFlZRul8G8ooSSWRmN8RbIcMwOTng?=
 =?us-ascii?Q?5CmCv19n5f2bdYxLOxkfwP72GMHojIwa8dTIPkm4xsGlP7CzLMzR8dZ2M5/A?=
 =?us-ascii?Q?Gxd35qPS9hM9iGOmJFCnvw0dsu1aAFOsrRiuME7m4suUXAmK9X3KlwvsMZfl?=
 =?us-ascii?Q?IFjnSrc7mD7l5M3CSlbONJnaq6QpNhfCWeBxkn9UNUr+4q+Cjw9hWvsbL2LZ?=
 =?us-ascii?Q?MJGoEIlRv/sZCqDLABpG2D/doymLF0mLC8la7baeAm6ahzVlis8hxbf7o3vd?=
 =?us-ascii?Q?bMjkTxN5fPhOpxwIGEVfYOx452kuMrly9+v5FGRELrRVICMcx2H0oIKBFW5d?=
 =?us-ascii?Q?ty//B8KqdtzU1dCM1uyyq27bm7VrlLoTSyOEZjPdwsvdwWSXEeShYM6OaBD/?=
 =?us-ascii?Q?p0eyE/WbvsbwQPM0MHn+hPHf3FjS6785/5uJR6FMBB9IlrtIP6nHb8EnUNuy?=
 =?us-ascii?Q?MCVrrEiE15uJjsFzAnMHTVGeyVuHZALSpu+Ovhlo15flWNNA6PnSOmrm8hvQ?=
 =?us-ascii?Q?48ZWgcYjlwEZTMZN7TGKcV2N8sM+HwNb9Fxav/FX5yWxqnH+oLRqn45HZW0f?=
 =?us-ascii?Q?FLCp9rJG5NE6DLVcRB9UTMlL6pqyRTA2vQmjCYRhZqJB7gAaqDak?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1999154c-bcae-4969-e4f9-08df567f1cd5
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:33:25.5235
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hXJpeS8PRm/KkYocCD6FPoxxxym7TxJUB6aNnhDjmk/1+iZphYL+BAonf9G9uGOlTPAP/xalirPcL3S2AFJ6H2oLrMkpL1oY31ps0fypgGuhjHaiWWCegfAIRILBwCe7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9607

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move for_each_card_xxx() to soc-card.h

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 31 +++++++++++++++++++++++++++++++
 include/sound/soc.h      | 31 -------------------------------
 2 files changed, 31 insertions(+), 31 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index be1ae37336d77..711495ada8b64 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -95,6 +95,37 @@ void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
 struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
 						 struct snd_soc_dai_link *dai_link);
 
+#define for_each_card_prelinks(card, i, link)				\
+	for ((i) = 0;							\
+	     ((i) < (card)->num_links) && ((link) = &(card)->dai_link[i]); \
+	     (i)++)
+#define for_each_card_pre_auxs(card, i, aux)				\
+	for ((i) = 0;							\
+	     ((i) < (card)->num_aux_devs) && ((aux) = &(card)->aux_dev[i]); \
+	     (i)++)
+
+#define for_each_card_rtds(card, rtd)					\
+	list_for_each_entry(rtd, &(card)->rtd_list_head, rtd_list)
+#define for_each_card_rtds_safe(card, rtd, _rtd)			\
+	list_for_each_entry_safe(rtd, _rtd, &(card)->rtd_list_head, rtd_list)
+
+#define for_each_card_auxs(card, component)				\
+	list_for_each_entry(component, &card->aux_list_head, aux_list)
+#define for_each_card_auxs_safe(card, component, _comp)			\
+	list_for_each_entry_safe(component, _comp,			\
+				 &card->aux_list_head, aux_list)
+
+#define for_each_card_components(card, component)			\
+	list_for_each_entry(component, &(card)->component_list_head, component_list)
+
+#define for_each_card_dapms(card, dapm)					\
+	list_for_each_entry(dapm, &card->dapm_list_head, dapm_list)
+
+#define for_each_card_widgets(card, w)					\
+	list_for_each_entry(w, &card->widget_list_head, widget_list)
+#define for_each_card_widgets_safe(card, w, _w)				\
+	list_for_each_entry_safe(w, _w, &card->widget_list_head, widget_list)
+
 /* REMOVE ME */
 #define snd_soc_card_set_drvdata	snd_soc_card_set_priv
 #define snd_soc_card_get_drvdata	snd_soc_card_to_priv
diff --git a/include/sound/soc.h b/include/sound/soc.h
index b747da7da0bca..7bc117d3fbbde 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1059,37 +1059,6 @@ struct snd_soc_card {
 
 	void *priv;
 };
-#define for_each_card_prelinks(card, i, link)				\
-	for ((i) = 0;							\
-	     ((i) < (card)->num_links) && ((link) = &(card)->dai_link[i]); \
-	     (i)++)
-#define for_each_card_pre_auxs(card, i, aux)				\
-	for ((i) = 0;							\
-	     ((i) < (card)->num_aux_devs) && ((aux) = &(card)->aux_dev[i]); \
-	     (i)++)
-
-#define for_each_card_rtds(card, rtd)			\
-	list_for_each_entry(rtd, &(card)->rtd_list_head, rtd_list)
-#define for_each_card_rtds_safe(card, rtd, _rtd)	\
-	list_for_each_entry_safe(rtd, _rtd, &(card)->rtd_list_head, rtd_list)
-
-#define for_each_card_auxs(card, component)			\
-	list_for_each_entry(component, &card->aux_list_head, aux_list)
-#define for_each_card_auxs_safe(card, component, _comp)	\
-	list_for_each_entry_safe(component, _comp,	\
-				 &card->aux_list_head, aux_list)
-
-#define for_each_card_components(card, component)			\
-	list_for_each_entry(component, &(card)->component_list_head, component_list)
-
-#define for_each_card_dapms(card, dapm)					\
-	list_for_each_entry(dapm, &card->dapm_list_head, dapm_list)
-
-#define for_each_card_widgets(card, w)\
-	list_for_each_entry(w, &card->widget_list_head, widget_list)
-#define for_each_card_widgets_safe(card, w, _w)	\
-	list_for_each_entry_safe(w, _w, &card->widget_list_head, widget_list)
-
 
 /* SoC machine DAI configuration, glues a codec and cpu DAI together */
 struct snd_soc_pcm_runtime {
-- 
2.53.0

