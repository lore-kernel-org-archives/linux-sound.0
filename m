Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092248;
	b=B2HNzMypN3Jsbn76mj/KGh6t1NRN6OxBGCgrGVYEKurYfQRRA7jMR8YLMh2krx4juEJb
	 6uSEL0uVz4tDL3WiwritzNG11383ltfpIIHPLvj4AlHtzyYfOdeA9EcGsgfuV7G9AT2tk
	 XgGjptKerRBu7WWpQDCJtxTdTjouoCmHYzAAn5SvyFhAizKA2vSivVXmtMzo0G0zNZv3j
	 KWdnWoNtje+dPt/m7I4l5G1yl+aCJzGd1poZdcHttt7+QimjYFQGEobYDnTC+1pg7uGyE
	 03YssGh+rYg7r+RY4/kpn6ud0jwfbDxaQyL8LfL57rW3BR4eNBw6nj23acnXSrZq/kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092248;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:
	 Subject:User-Agent:To:Cc:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:Date:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=cJzReKtdavm2VpQzIB4i2ivbhanEEpLjir+mko5/tDI=;
	b=vnOl9PxGB/VD/vXsN0bGx8p/Cf4irvgbfKFCpENgK9h5ajBT2XxX0TQwu/3gOudL4zze
	 Vd9/OommAJjtZw1DpfOifnbtSOwoaXG2hSbTvDqx6d73Ui7CWDdS8Mho5LLz4rni/gwuR
	 BEFd8z2gX53+ys3P9PgZrahCMedb4H9r+iKzN/N8oPLzMfHVMAfKDlE0Mu5B/fWcT/SN2
	 2V/4MkjEdrkV9X5UJFs4dkosdbDO/TE1GiF1DhzU420YeQM1V7VxtJoSu500xGZMR3R/O
	 zZkm1Buz9Y2l68ktPuL05uid4YjhY549rnHUYLW4rkvQbJE5Kp0vsphjj9XyGv5m0Dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=JsjBO129;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.56
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010056.outbound.protection.outlook.com [52.101.229.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AD9606A331
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29AD9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=JsjBO129
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YYEsZHidWXDrM9ZBu5NlbVsirlLmVfLcrj17pNuJhNdVvo34DlHGNUb+3kNdpgLh+ALkjxqqJji1kREpzG63hfPZQ5PhGfbJ1fRmNQDIlMCy9mX4/9ySP45fpzALKc1Qr+xspLuvwaGae9Zr7ARBVNnQurthECEO6Th7lX0xisUSrA4Zd+9ejOxGWoiyj3MPoLblfwFaiJOuOz1CgGmo/PSKCaZZ2nY7FRf0nFMsDHLNEeRXq8V1VPGIn1ZsWet/pKaI7Ux5dRFUMGb82G9vCj5FPRh2JiGg0LQjj5zyjBPw/r+XjvZ+0xXgg2e70OxYQ5x5bblS5cGLT2uV4VX90w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cJzReKtdavm2VpQzIB4i2ivbhanEEpLjir+mko5/tDI=;
 b=RDCS3ZPE8DFCb7CsA2w2mrYRcy4WiL2JygDc5MR5Ba5p0Sm+40MMSZIwAfJOKdFpFn8lh372FhKrDF/3Jyxoj89x3D4vJWTkhlMV4ingLqJ8NRKJnWdIYa+Oz3BsTWsSy6hFa5lSCS0WX+KmANQ6m0MzhHHZ1uFFXhp6TqRvyiJqts6FxGX3PGYvSl2gV0WnRUEJZocXhjoexJ9C4EE4beullJCfszgEiyC8Z6aW1hxSDVUmhEZLkBJi/uQxYud7nV5VV6rJRp5C8oHrqdwA4sG3ZfbZVM6FDjloCIDiluHiVaXh0BtNrEytJRW2mhAE616sgxoyVy0gj7e7Us69ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cJzReKtdavm2VpQzIB4i2ivbhanEEpLjir+mko5/tDI=;
 b=JsjBO129LzOlu1/YExOCaY4SlUvpNQ+8GropTqOOL0o2G4vZm+m1nqf9B+RJmyUG/URjnYQm+8TToTkfVRa7szpjQprQo7nLxfJwb1+9FehyPUhxhbAEIVrYnPt0N1Kl36JNMC9MwezCVPEhZoCnDbQVhKXYXQjiyRtYbVWEChA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OSOPR01MB899393.jpnprd01.prod.outlook.com
 (2603:1096:604:519::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:30:46 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:30:46 +0000
Message-ID: <87jyltpwa2.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 05/11] ASoC: soc-core: rename list to rtd_list
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
References: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 02:30:46 +0000
X-ClientProxiedBy: TYCPR01CA0155.jpnprd01.prod.outlook.com
 (2603:1096:400:2b1::17) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OSOPR01MB899393:EE_
X-MS-Office365-Filtering-Correlation-Id: 38e79f38-4cf3-490d-0d92-08df4f531ad8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|261022075727099003|261021135927099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	OEajzjCdkzBINx6qPwu8+CzBp9JXViGDgTvs/8yKceTWmNBQ+wx22pe9mDsRhZzQOrffJBcceKuCWWBR+uoxLkuDovPUoMv8m+8x2/xbRfXaJJ3OIN3/u9tCKUkzOFs5EzQZ7PhR1HwY/d7PxaONmOWYtbgEzyRzwTpvoKH9IO5G58wZ5eMhEFVMn3ZO0n93b+PkHUnUCZEJTJ9R39qrhqtighaAcHCXLM9TXuIyTV+rKjU64FhAsv+vWpdWDNyZO3pir6le1N/ZpDDe84lUp59vblEHNtRTzprbikHyAZRlnCXoHVTvBEt5OPMPMUaTrnWKzljS5MAmRNVRDdIS9TzQCOfaXaFJXnBtkbm6TH6qAzyys8RUV5CZk4mc+Fe7H2I13aUMpiYhqdX5HqDlcwhptP9sXprYxYq8zVu5YheDI54XFdmsp5d2HTjdpb2isCIanZeYqn9iBJgcl6XD5UwAMcWc5Emy9HwjkVqjkPGHDu826pl3ekrqOgzgaG9Hj+EvT2om9HSM09arpW0CSfTX1yDT9u3sMjZQ/ZvLaBQe9tRExTLxkIMebETRa1GUw5Lv8DnqyFgIHogEloMPZmwSi1QiQylDSFIJfu0Jeo0MULHh0mCeQAB0XVcDPPFGc9DDPnXJbdtQ8km/q2ba14fHJ+1P+v4oHQpm0dEn1+Oi8O3WIkJ7fGzgTaKvxuSgBPafH8CR1/D3qsekuqWa2e7RhoQ2DpGqvg4XCZ15qB8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(261022075727099003)(261021135927099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?YPcrrnFw9d1QTGvbYuJoqSZxAxTATTY3gwSOGsqYBl9IDsoVujEpvn01k1?=
 =?iso-8859-2?Q?TR1GQp+CwZDaAkjezHpVHVHacSop/6/yChK1D6EFczNGE93irGcMqaybas?=
 =?iso-8859-2?Q?j58hAnYgGH359fFFT1XuzAk+9Nn7Q4PXJS6wuTThA7RVr4SY7sbUNpOSKB?=
 =?iso-8859-2?Q?JR6pM8BMJS3VYgqkc8pYDRe0bNBRp+lT6ZJ/L5rWdL/4iGYccH45/DN5ky?=
 =?iso-8859-2?Q?ymP9P8gZF65oGuCKAZpO3famVXtCDCQrQNrR+Eiy+pY/wQg2kwIeJlJmEc?=
 =?iso-8859-2?Q?/ovy8D1WL6riMnUqasxKAd6LjoxcAkXkkb9vQpZdxnv2BMaei0se6ZDneU?=
 =?iso-8859-2?Q?lb8c3IyC51qYwmsFJcgBniYZ6ucXDJwznkFatSr9fESXm+jZQy3S8jQwE5?=
 =?iso-8859-2?Q?waG00JNRHUKe380kVpm0AlPoZPUhrES1Al4iNx6yELVOgcv0aozy0VCvw4?=
 =?iso-8859-2?Q?yTXnORjz2lJReDlgIg43xiuQSuZAE/FHvBIdqpDc46BBZoIdgqHjc50f3o?=
 =?iso-8859-2?Q?fo2FCBbGG2ugq7i9E4YCA34v1lX7wi3FNlZZw8cz+hzDtP6I2AUFcAMakh?=
 =?iso-8859-2?Q?W8kGAJj6p8dUDXDPw1cPNhqIIDFvAJ9SWSXpuikxkKON4EXw7ARrJ8LlWw?=
 =?iso-8859-2?Q?GAiAyW0m1R1/3O+Ylsj5ZwwF0/QraBZIIMc9lIulKpYNkjGpOivZ4x8Ra4?=
 =?iso-8859-2?Q?3+1+oWYtZ3qCoJBBPBEgtPDtEXwju4pa+gh7iI8MlrQZ9Or1prVGcpGaLX?=
 =?iso-8859-2?Q?tdHNxSaY7NtGr/DPZbCOhIs9/fLwgDKtC2KGZ1akGB9yoJ28ZioXOBbk/u?=
 =?iso-8859-2?Q?KN4wF3zCyidtnqd1x17IQwa4Y2XnFiJtRVd9OzrmybmbTaUJ+hrHXjFtUH?=
 =?iso-8859-2?Q?PFbZo3jRNNdqRIS8v0CaH9WiauotJr4DFkBmMS/ixf5byZeO3DYIjI6SAk?=
 =?iso-8859-2?Q?NoXJTGBa8SGn600+KpI6NIUkBiRed4Cf8no2dDAb6/vutmN958I8CNWa5s?=
 =?iso-8859-2?Q?McZYTYHJNTvsNAWD9xI9+wykbcK8cdRtHADrz+Q+hjLqxG54Ii3hnrOnjq?=
 =?iso-8859-2?Q?WuXCUCo6pPf1cS7NPnl/Ce+m9lYoMdYANVBv5HJvPQPie6/X5s+F9688fO?=
 =?iso-8859-2?Q?6jPyLqmur51ZYQrQ9U7tXfP+M73WNWqzlb7z5xXlI0zDHh3CPXnwLeFuPa?=
 =?iso-8859-2?Q?TeKEMZzBI1ZtbX+mE7jve5ASHrxdUVtnLKARzNEX2t+aXNhu7NAsmfxQgV?=
 =?iso-8859-2?Q?cP0z27ROQdX+fr6XQn1FprKOhyhnZVMtrbBGl2hcqpV19WMkKkQLwdpN/C?=
 =?iso-8859-2?Q?e/CGePdrRg8LkWHE96pZr5y/IqZAnaJ+wEjldkQ2+TTdEF+TsAzRJY2VQB?=
 =?iso-8859-2?Q?OqLofqz3P4FCBZ0oUg7BITaMDy+19MIVUpbDtTx5pBI6D132R07270KUjI?=
 =?iso-8859-2?Q?UYoIIpzaoahsmNDImRsSbVmaWoLoqnEou0rXZSFXJoaEAnB9eCremKa4iB?=
 =?iso-8859-2?Q?YmPJ4N66TNhE69EeSBywy4K0sGYq8RENTtoojXIjpr6MMvGebBxeiDLGn8?=
 =?iso-8859-2?Q?cbVejXERP1jbwPhiSNAvNi1r9mRP+F7IC/Wll2rNROQ/bDV/Wa5Oq7y8NL?=
 =?iso-8859-2?Q?nXXsOtPtYE2SEbLbds/cFT6+oxZzZKNBHV5IMrLVo9DSSlXoYbhLswLWBN?=
 =?iso-8859-2?Q?bGodqQTAdjtx9oYGGSf03frwy0tUwJ0nXVsXOOxculn20lK38DbrepsqD4?=
 =?iso-8859-2?Q?jLvRbkecW4rdW9GtjJNhKFadBwa0O54znwyuobHWzjwKciAIBoEyDTICYl?=
 =?iso-8859-2?Q?lj8f/1DIRvt9aRVtZoBhTmw2/E7foHSq5Y5h3ze4+TMFI6I3VmrD?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38e79f38-4cf3-490d-0d92-08df4f531ad8
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:30:46.1759
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CAQeI2A+hfrSStuJKb97o/OOHOWbZrB8lbYNwwZenDdMMYqCX7pOQcWFJpHJ9rmXFlsDVlzpmP0tcIwiCdg521k6G7LClnvaKakXWO4H1iJkMgiWP4dqTH3d5aIzsNjv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB899393

Current rtd is using "list" to connecting to "rtd_list".

It is unclear and confusable naming. Let's rename it as
"rtd_list" and "rtd_list_head".

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 include/sound/soc.h           | 8 ++++----
 sound/soc/fsl/fsl-asoc-card.c | 4 ++--
 sound/soc/fsl/imx-rpmsg.c     | 4 ++--
 sound/soc/soc-core.c          | 8 ++++----
 4 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/include/sound/soc.h b/include/sound/soc.h
index a08c0e01cfd9a..290be882ecab7 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1002,7 +1002,7 @@ struct snd_soc_card {
 	struct snd_soc_dai_link *dai_link;  /* predefined links only */
 	int num_links;  /* predefined links only */
=20
-	struct list_head rtd_list;
+	struct list_head rtd_list_head;
 	int num_rtd;
=20
 	/* optional codec specific configuration */
@@ -1075,9 +1075,9 @@ struct snd_soc_card {
 	     (i)++)
=20
 #define for_each_card_rtds(card, rtd)			\
-	list_for_each_entry(rtd, &(card)->rtd_list, list)
+	list_for_each_entry(rtd, &(card)->rtd_list_head, rtd_list)
 #define for_each_card_rtds_safe(card, rtd, _rtd)	\
-	list_for_each_entry_safe(rtd, _rtd, &(card)->rtd_list, list)
+	list_for_each_entry_safe(rtd, _rtd, &(card)->rtd_list_head, rtd_list)
=20
 #define for_each_card_auxs(card, component)			\
 	list_for_each_entry(component, &card->aux_list_head, aux_list)
@@ -1142,7 +1142,7 @@ struct snd_soc_pcm_runtime {
 #endif
=20
 	unsigned int id; /* 0-based and monotonic increasing */
-	struct list_head list; /* rtd list of the soc card */
+	struct list_head rtd_list; /* rtd list of the soc card */
=20
 	/* function mark */
 	struct snd_pcm_substream *mark_startup;
diff --git a/sound/soc/fsl/fsl-asoc-card.c b/sound/soc/fsl/fsl-asoc-card.c
index c2a112506d701..c21bd0da145a2 100644
--- a/sound/soc/fsl/fsl-asoc-card.c
+++ b/sound/soc/fsl/fsl-asoc-card.c
@@ -1030,8 +1030,8 @@ static int fsl_asoc_card_late_probe(struct snd_soc_ca=
rd *card)
 	int ret;
=20
 	/* Use the first rtd which carries the CPU+codec DAIs */
-	rtd =3D list_first_entry(&card->rtd_list,
-			       struct snd_soc_pcm_runtime, list);
+	rtd =3D list_first_entry(&card->rtd_list_head,
+			       struct snd_soc_pcm_runtime, rtd_list);
=20
 	ret =3D fsl_asoc_card_init_jack(card);
 	if (ret)
diff --git a/sound/soc/fsl/imx-rpmsg.c b/sound/soc/fsl/imx-rpmsg.c
index f6a2633bb812d..31ae8e9feb785 100644
--- a/sound/soc/fsl/imx-rpmsg.c
+++ b/sound/soc/fsl/imx-rpmsg.c
@@ -82,8 +82,8 @@ static const struct snd_soc_ops imx_rpmsg_ops =3D {
 static int imx_rpmsg_late_probe(struct snd_soc_card *card)
 {
 	struct imx_rpmsg *data =3D snd_soc_card_get_drvdata(card);
-	struct snd_soc_pcm_runtime *rtd =3D list_first_entry(&card->rtd_list,
-							   struct snd_soc_pcm_runtime, list);
+	struct snd_soc_pcm_runtime *rtd =3D list_first_entry(&card->rtd_list_head=
,
+							   struct snd_soc_pcm_runtime, rtd_list);
 	struct snd_soc_dai *codec_dai =3D snd_soc_rtd_to_codec(rtd, 0);
 	struct device *dev =3D card->dev;
 	int ret;
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 2b95a905c711c..00d50ef50a3b0 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -297,7 +297,7 @@ static void soc_free_pcm_runtime(struct snd_soc_pcm_run=
time *rtd)
 	if (!rtd)
 		return;
=20
-	list_del(&rtd->list);
+	list_del(&rtd->rtd_list);
=20
 	flush_delayed_work(&rtd->delayed_work);
 	snd_soc_pcm_component_free(rtd);
@@ -375,7 +375,7 @@ static struct snd_soc_pcm_runtime *soc_new_pcm_runtime(
 	rtd->num_components =3D 0;
=20
 	rtd->dev =3D dev;
-	INIT_LIST_HEAD(&rtd->list);
+	INIT_LIST_HEAD(&rtd->rtd_list);
 	for_each_pcm_streams(stream) {
 		INIT_LIST_HEAD(&rtd->dpcm[stream].be_clients);
 		INIT_LIST_HEAD(&rtd->dpcm[stream].fe_clients);
@@ -410,7 +410,7 @@ static struct snd_soc_pcm_runtime *soc_new_pcm_runtime(
 	rtd->pmdown_time =3D pmdown_time;			/* default power off timeout */
=20
 	/* see for_each_card_rtds */
-	list_add_tail(&rtd->list, &card->rtd_list);
+	list_add_tail(&rtd->rtd_list, &card->rtd_list_head);
=20
 	ret =3D device_add_groups(dev, soc_dev_attr_groups);
 	if (ret < 0)
@@ -1282,7 +1282,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	INIT_LIST_HEAD(&card->aux_list_head);
 	INIT_LIST_HEAD(&card->component_list_head);
 	INIT_LIST_HEAD(&card->list);
-	INIT_LIST_HEAD(&card->rtd_list);
+	INIT_LIST_HEAD(&card->rtd_list_head);
 	INIT_LIST_HEAD(&card->dapm_dirty);
=20
 	card->instantiated =3D 0;
--=20
2.53.0

