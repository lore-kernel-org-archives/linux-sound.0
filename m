Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813252;
	b=QtzhOtSzzfwpa8GBIg8qNJt88sj4/PsegX2TwKKqr+O0PfXHyDoXmI/tQadvvrkcztQG
	 wX3VZK4l7BrP28iCgwr3le7LkZm7qTVqv9keU6xVf9iLhaDwojRCRBw2HStmkdqiy5S9s
	 epYR9K2sj4Z7R+Acy5rXLEH30F60qgVXKlQ7oHj98Oj5GohxceetX8aevKExLZL187+ym
	 82VveKOzwZMKbtYDkjkZwHiNCwABaCo12SfPhxCDypO6U+Kpv7gliy/62z52ROFetwNJY
	 pgKiYyv/jmrSy7w6R+Y4nrx5VGvivTHUegrAJRWlSQwqZSONQcZQKV3LXkKg3KFyCUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813252;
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
	bh=CzF87AXZAbgwZ0n7+h1DhXdy++wYHAarvugmfYBwS0E=;
	b=4Bo8qTOaZKp1nOjDhIB1ywp2wQ+cAimWdSkvi8H91GEUPv8N4lzdfG2fHDBCq3EEKsh9
	 x9hIujct5OSGGGZbRjrQjrI8+/IyjZz1vqz6mF75AbVkIUnzPITf/NzmGVcDR3MhpFzbX
	 0fxc/vz4xNu7LRdr5h62D1N9FxIV6H9POCVklBY7L0PLAvQxoEs2Zk/1Y/R8FqQrDDpt8
	 zHoguTsmwR06UulIjhBv+OCztd3Gpgzdhw3fMUiIabKN60YVuOGkBEa6VQOI4ofpzLRO9
	 FVCpbvfM1q6WOTbtiEHgVMmpHaFuM8LQzqJInKwGaHjvmALHTm3F3Jeq3ky1abTI3JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=j8YXDR01;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.4
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010004.outbound.protection.outlook.com [52.101.228.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF26606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=j8YXDR01
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jw7NrLD+EYcH/i5TziwnUYsfssmNKO+F/23U4V6FTsVkDbtD5wb3h+rC1G36ksqB1Tibdgsb6elE63SOsbxOoyl+SAE7yOHlFZdFNG+eKYrTM/xSiM439KEC8OPXKIJNJD/KDWrtaDzN2AoziA0XlfK8RHilj7BgtV2KJIohztHF51FHSB7IEe9wbbhPVdkSTSMwJOCN2swVjrPEJM8uqiJm39fGex4FtwWyhmaAY+KpWvR98SZy4X/fye19/3s+HZBPTOUV49XDYaFUZRXwuabTi2QvhYMOJVSSCo/kVgfncX8MklF9jkvMmGjz7fAHhmnC6NXfIvhz/BMQotJgEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CzF87AXZAbgwZ0n7+h1DhXdy++wYHAarvugmfYBwS0E=;
 b=E1dQcdVhwRMJuINhPsKmTl7/KImGLdEoXBAD+fzKFse1HkCYdtsAaORBa10aKaRJgHDCqwdgfE7QctSPTrNAqNB7C63VVwjAOHwLM07zGyoWGcbE8X65ucA5XDoRlI/SsbJ3qvNWxbvkVL36HT3lirxvzLZ+pbV4BrLQkH5ll1ImIiwrJO89kRAF7+V3pweeW+ygMB2mVd9Ik0KsOBd31jN0MybJfECkvJgqh+0NUyzBnYwF/EFiec7e2ZJRBYIsx9DiUvdVGHkzcNawoKVHChnk42LTr+0uo5fIhjfrTk+mBfvnIGrOpNuL1ci+fuCQLLO4n+2FxXQIu9xT3Y7nVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CzF87AXZAbgwZ0n7+h1DhXdy++wYHAarvugmfYBwS0E=;
 b=j8YXDR01LFSZKN0l2Q1NOQMU0gI281sbW2m6/WZ0hudTdL2O/ls7JuQdwLGMzvVufq2LDAwlp59h08ROcIy/tRxhMzNjJGFFpE9HqW9L6eiHFT+ldbRRgRvaPlNU0F2/BjUx1UaOS3CIO1F1rKoz4tE7m80F/e2JRwNP+t4Z3ho=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYWPR01MB9678.jpnprd01.prod.outlook.com
 (2603:1096:400:230::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:34:10 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:10 +0000
Message-ID: <87tsk7bhfi.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 04/26] ASoC: soc-card: add snd_soc_card_connect_rtd()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:34:10 +0000
X-ClientProxiedBy: TY4PR01CA0052.jpnprd01.prod.outlook.com
 (2603:1096:405:372::10) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: d4686ed1-9abf-4853-246c-08df5efa2127
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|261102130727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zSzT7cn+/Df95Ln0S7WutVaFQdP6rIuVRb92EEnBe+Jfy9sHaJg0d6Bbc/gLMBDJowkfK7/8Pm8BGaofP/UIViktNl7Ih8VtwX5nqhsOl7pUc+jTh6XLKSIX+wHY4vE4H7nsYVSPmSyHWfVlQ7/MC3SV0PbP473qXg0ONyUUMDOR6Oh/omeXJhDpGyG6GWns0wp6wV/dPvCcV8fdb3roaijWfS5ETQcL+Vk8tJm9o/vw9aBbprqDYTG3KWzLrKXfNSaZcbVD/mt5priMC2Xswt63qPxnNob5yajdOUr6gu8plEwqIIwuOrNUUScklVUdg8pcgcNOAQSiWHelPs19e7/Ruqsgj6V3JGpJIkhsNlNPdfv/XrDux8Sg1VCScX2hE2On82kmML0t5hB8cUTWeDf07XJ3ubOiqP06DvGgyHXHN65HnLSoUpqWoOAWaKHehgVx9pIyAHux6DMvpq4M5N+fQFxt1i0oUelD/w6g+2C5OQ7L2eOelMs8OaNaD5HEQFs9aehkFyB0MXQzWNHnCrN7Fis53AFiVu/GH6ZZdEYXJeFrWk3M8SId2au1EJVo2953nB6tsJdqNytkOPgqqhO7fJXw+lQ60L9YsuNVRrCJMvbCXaVpdWvMvnD6f/kVFUm1V7ettnqQ/ofa4ENhgpTsHU0saMJBlwip4V/fQOTY18XBzHG4bCIlv66ATBNLZus+wtYBdHkJCIz6VUMrprrW+CgH1IOPg1ZgKGQ4FEg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261102130727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jpYUrJh2DLCFC3pqI+CZ51Pz67K5bnPrP2Hybh+KuYiRWdy9KmolCyDD4+xa?=
 =?us-ascii?Q?HsiEJ+2v3JP7ulQuyHbP60pNCIeOM9eifTkeIcIDpCD2EIy2yZ0+7ByMWOIW?=
 =?us-ascii?Q?uVZoysW3rwiRG88OkSXTcVejsvrhnidJ+WKU+GkjPiXvb89GLuen04Hl5cQR?=
 =?us-ascii?Q?53ZZ1Mu8sEwI0iqz5/gE75w+DCRWPY9kBirTuHpX+Dh69A3E61v2IOWqVKRM?=
 =?us-ascii?Q?/Jv52XbfoPeMrK0r3HdfK2MkJjO+HyAGLGENJdLxwfIXC20Nrv34yY47ZxtT?=
 =?us-ascii?Q?Mu4VIpL2RyLf57oiFAXMjnA4xhAVG0otBCHmdXrEl0gfAZSI56SYwPz13yxY?=
 =?us-ascii?Q?CeHFnubxP7W+Sm8zcR21fMfJzRI3lo3f3DpltIwNtz9TnbrR78JDRMYuh/9f?=
 =?us-ascii?Q?k6j+chsot7UojGpduZRVs6S6oOUme8rBGY2BbWLwlZjkAInHpA1K5otNGssY?=
 =?us-ascii?Q?AXbUym9NTB0MQGIso+GeYn59Uxh+S7juYn9aVpiZnNteVwqN4G+Os9+mPZAf?=
 =?us-ascii?Q?pzj9Cky3GXeiyL5PAo13zFrKD+i1Oh+MZpo/VnXZpl3wqOcuNCxt5cLoFFki?=
 =?us-ascii?Q?nudLSw33TO2qQf0ipd1JJqwhqw5oPxfril9I0V175kJLVYnFa4OdGDYSZEN6?=
 =?us-ascii?Q?hO2LjQEWtZ52gz/Mr/r1Unf5O86T2chxMJFEAG4mgmoi2OkmRLPHyEJ8ub1J?=
 =?us-ascii?Q?Iq1Tq2H/QmiZAbYvEIhdjEw5aQBL6Z+BFGslZQqfdW+kfyQfj89rWZpUf2yS?=
 =?us-ascii?Q?N/13Sa+9H/svZX72okVDBUNx1lT5/b64xsmA5mWnBGxaggycIzb4s3/3TNJL?=
 =?us-ascii?Q?ZvdE0XXF/arcsAQu5SiW0IbGvp+ZHxWQSvA5jM3+F0OfNyrQ+JU2tquEyTcM?=
 =?us-ascii?Q?r8zwEoaazRws25JQvgPTS4/jgYlaTshGZktwmfiTp0cR6APPHYJLmYWMfiTb?=
 =?us-ascii?Q?mIVMDuFdEpW9eTOi6xETMglc0dLgTG9FwA690MDZGV68ewbfeGaLeCkbHwfq?=
 =?us-ascii?Q?OaoYSeUmAY1ASYyw1xifmYyb4gXmwkuY7tTPrlEZtama2mmcw7wSuotXj4tO?=
 =?us-ascii?Q?2z7nkm4m5VyKAGmabs2ZiPss8XPIs7wV3kygMiHJHPHpKicECAehAUNs17R+?=
 =?us-ascii?Q?ozvIQ8NmFSgF0z7+kwLw1SaZnF2BOOsWgLBRQCe+jdcxSJxywNyQ4/iug7cV?=
 =?us-ascii?Q?CHsjecnDvWZCoeKaZtZvMcnEsoXknBrhwrpncm8DSzOVITyoy824wtYaHdVT?=
 =?us-ascii?Q?8thIkKTH8ciraA4eyUllPYvFu74gYnVLkc7xCk5okET4Ho0SI6046nsxRrNA?=
 =?us-ascii?Q?TaXj5c7FqLSzICaf61j5IX/lPGUyiZW+Onl1QP9AKJ5NOO9wZy/Mt62rlKU/?=
 =?us-ascii?Q?iAfvITjt8oRz4VFZwi3rvBqFgZgCVRDU3oJaLDNmSX/ocfyf7REfX73zk9MU?=
 =?us-ascii?Q?J0MWXgD50Y3vgdlfBfPc2+a4MDRt7Fz80azwYTapDiIXLv3cMuXS5c5opsCV?=
 =?us-ascii?Q?WKqmixKxJhja1D7qP/iyXFv5qAJYwONJN3K2HBv34yayrCKhNjuJqCgYL5+n?=
 =?us-ascii?Q?TluMsiW011fPVl1P+cRrEFd1y8/3W02KUHGoJvuOEKwZODrRF/Cv5k0Mmbkd?=
 =?us-ascii?Q?sep2EyDvlUmjWUVH4Q4lQM2UHzWVXKcoLvnm9acbRmBuZ++vVZ90CqpDb2h+?=
 =?us-ascii?Q?nh/TI2qy1nVx+XKyjNNqLAxI4OrPVystjQDcRgTVD2UgMsRxC/eOjzoAr2x8?=
 =?us-ascii?Q?hShO7Ka7ZI0fumpOjaeO/HO6vekBcMloHd0h7U3jcLdGwXTzrNxK?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4686ed1-9abf-4853-246c-08df5efa2127
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:10.1750
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xx+TUfZdYjQHXm2rIg121S8dLio/sVI+ttoSLluI1uo++BWdf184CCaZnv6ga+msawvsgGS47GpqGlB6n2Z4Fc9eBCilKqSKKq3wisq3jJ76oOcq+v9CUe7S9f65ztMr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9678

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

rtd will be connected to card. We need to have such function.
Adds snd_soc_card_connect_rtd() for it.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-card.c     | 7 +++++++
 sound/soc/soc-core.c     | 5 +----
 sound/soc/soc-internal.h | 1 +
 3 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index c42fe8cc5af95..9276cbffc367f 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -60,6 +60,13 @@ struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_rtd);
 
+int snd_soc_card_connect_rtd(struct snd_soc_card *card, struct snd_soc_pcm_runtime *rtd)
+{
+	list_add_tail(&rtd->rtd_list, &card->rtd_list_head);
+
+	return card->num_rtd++; /* return rtd ID */
+}
+
 #ifdef CONFIG_DEBUG_FS
 static void snd_soc_card_debugfs_init(struct snd_soc_card *card)
 {
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 45f9585812c40..1432cc815f401 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -391,12 +391,9 @@ static struct snd_soc_pcm_runtime *soc_new_pcm_runtime(
 	 */
 	rtd->card	= card;
 	rtd->dai_link	= dai_link;
-	rtd->id		= card->num_rtd++;
+	rtd->id		= snd_soc_card_connect_rtd(card, rtd);
 	rtd->pmdown_time = pmdown_time;			/* default power off timeout */
 
-	/* see for_each_card_rtds */
-	list_add_tail(&rtd->rtd_list, &card->rtd_list_head);
-
 	ret = device_add_groups(dev, soc_dev_attr_groups);
 	if (ret < 0)
 		goto free_rtd;
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index 4d25a7ea74c2d..0e1785d8d3eb8 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -42,6 +42,7 @@ void snd_soc_card_dpcm_mutex_lock(struct snd_soc_card *card);
 void snd_soc_card_dpcm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card);
 void snd_soc_card_flush_all_delayed_work(struct snd_soc_card *card);
+int snd_soc_card_connect_rtd(struct snd_soc_card *card, struct snd_soc_pcm_runtime *rtd);
 #ifdef CONFIG_PM_SLEEP
 int snd_soc_card_deferred_resume(struct snd_soc_card *card);
 #endif
-- 
2.53.0

