Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212055;
	b=ckBwyDjM6KQ2cU2WBGSZW12QbO+foIowo3wHe1CVbv+zEDEqBU3hmOgg6hVmCskJ4Rwh
	 YYowqEFeuBIyb3AsuMwIAXzwT5EkE60FTn/gVmdC1rkqs6xhgb13qySHr1UbMj+WGPRsc
	 +qAeZYZFdrn5JR8AyKPAE32JmWlDR6Hp7Rp4IVSi8YX6i0CTCPHxkOcd9zqqTtvm7f3dj
	 CIPVCQXq8gX0nsCmWUMaHwG0l8ytkiLpJyMz2xqUpwfly2I/G3v9zX02E6UQYdbAV3BNu
	 a/Jsr+/FGDV6F+4YffLJOXLoKMyauiTZcYR5ux/kK1wDUE3rjGNxOzpGcWLcGtU2ayg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212055;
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
	bh=lwCmuHziem9JVJYGwup9Q7zMtXTHUOmgvq9JMScpFcM=;
	b=czHut4nd6hHJTpdFcYXgh3wpHfp5ghbwUHyHUJIexd9A42HUVLzwU/XOk+8813aCgDog
	 QvAMIRXH+idd4bxqVz5rWf5zfX/itQHADZtSOqXuNYizv2xoNj6+KX2OWsWikE/oq+wi8
	 iHNv3nNakUsmp45kn2dI6Fz2wgQyIwb0kZEpvbiO9yXt4HYu9jsDOZZXHvKBD5Wzv3GoN
	 li5BmQ+pIgczifJAFUryIzAE41PgsuEbK/0NjDlvM+bL+RpkjQEun8k0Zvv+lfPGLpm69
	 viZaqMDdl2QfluZmbTF7WlhQUZphYABXk9VqxGMoQnigpmuU2TTTLH/I2lqjn8muHfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GZprH2e8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.20
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011020.outbound.protection.outlook.com [52.101.125.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9478E606A327
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9478E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GZprH2e8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NPTCL8Iv8uB3nvZGMyjr4lF9fVLFS+4xdKprZraP75drWRNRAdLRCaCBblCHXSYuUFCf2TQsoKEAqe0KnHr9lwVHOn7kA8NrEURw+TgtIPS7tWkjVV/e/dHcMvrTe7lbI21yS0pgQgt58JW2bgLMt+FKYbunggtMFE9/cpuKNqzFix04Pzbw5W5zNzCWGFWKiIeNaU4+/afecYJnAei4+6Yjejo7e0+S4FKURj9BULxXWto2jE0FcjBjX/pHCYZfKJ9LaIR69K0zX85OBemV7pHNLyWaMeROLrw7Bm4oPVuOM3ZyN+ubOO2/F0nRGdvEEIWbaivk4GRdtwJqDgag8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lwCmuHziem9JVJYGwup9Q7zMtXTHUOmgvq9JMScpFcM=;
 b=nGTbbEIly03xkCQDjTlyfKHlBFUol5r8E0iqYsjtErteyV9FvbAe/8Q8bd3lV5KodyJdVV4gp0+wvhDsZHRhqv6lnUGj2xr6Z4R5TIfvIUL6KK6ZVe+uYqeUMTDeACSMBccPE0ve6bYFgVLT0Pzx+U3sZc2PkNveelvErceUDH/n7ipHWn2pYGyNJGw2cJHH8fBTz3rNr6KE7j9eknHHg3v8Bgzy5/n73+3BRZalC5MA/1NnP2MZ5aCuXbapE8cKmDLMaRkDd80t6CFAINjuVR8vBuNviZF3v1FwmqeTYvXlOTsHiWHcK9Wqc/YF//uBqtCbn9CDvma0NHSXEuizVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lwCmuHziem9JVJYGwup9Q7zMtXTHUOmgvq9JMScpFcM=;
 b=GZprH2e8OTAJlmGJzckiWVfNscKqYuAHxZrESAVxCyMTbcXbWTaJwGU2RbUdmoxLzHYWiilxaENZJ90X/pvMVBEQoVlffKp9en5CUGufSxmT7lvjnRTBEuq9SkTiqeyEVXpgIGdIgPpad8AGMDkIfj496qesYb5fCOaKdKA6E4A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9290.jpnprd01.prod.outlook.com
 (2603:1096:400:196::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 01:34:12 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:34:12 +0000
Message-ID: <87h5ggbq7g.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 13/23] ASoC: soc-card: move soc_flush_all_delayed_work() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:34:12 +0000
X-ClientProxiedBy: OS7PR01CA0180.jpnprd01.prod.outlook.com
 (2603:1096:604:24c::10) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b6b07f10-168c-4475-2f65-08df59825b59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261102130727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	4pjw2tYoEQHp3Bt/FcX9Q5OqML3+f/juBkRy3246iCNE7ctNt4SofvDKwekGcogdNNbuF+YA6VQzMQPwU1DZybqHW14FDFNStZVjsM6mMSHjIFafTgwXPPZo3ilqkE9t6DFUxTSWBRQCWkaFGlYqq+3vGe/rKJKoFnYlwKXcD+Me/LQDIVAT546/swi6qdgIMgUmyK704irhE30Ka0ycnXZYDV3vCRVQO7dOCLms8LlBamDVcnQrhNnYIEWDyCUHHOMC1Vgxom34zSP730h4F75K30mtXzXKE6GLmPp1bUtmoOVDc/HvwIhli+GIZ6g/TDKS65kO0+ygZTslQf0TsUa63AdxZ1VaId42fN5RDM7SwvkfpVSI/f+p8NMFA+HHEBRrszZdPk1yNzCqOLkpijCb4T13d/XQDah0yFgMOp/fiNx3JG9Xoe48LHjgqVGUuFQMgwp0xoXZo7f4g0ulCsIHtS41C1SMzN0rW1Otmlc2PFgD7AI583L4wkoiAEAnsMvGvuT3hjpYf/nOdUyV59zIrS7N9RVmsBzoSoObcbw6oS8yz83Si037KHgRmKbJDgDCETbpqWe4uPGTnxbYmOKevaXvetoCKjQJQyf/CYIkUO5ytT43MNSB5F4qFth29eMRMVpwPABkRo94yvwSovT3KG9zXZTqNfTIvq2AL/NxnKY1MRj3zKkHJDaDDZJwr+3kzEs6cz3gWZYE4WFUe1Zotd7xk2kXfEXddWgHfwI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261102130727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bq1otg8qxZ75HZULRIPnRZxTNoc8LolsSYXZkchHp38rD16k2PtIjV+coRok?=
 =?us-ascii?Q?SEw73IjAXkTgAaFLtEf7ebTb+T5KOCrP2imz8467msgItTR0jgOHZt2/wqnj?=
 =?us-ascii?Q?YKCnf+7NGGbH1xGHJwM1sDGrHWv42BeLEtL5COcxxjbE6n903HHJGWWXHTPb?=
 =?us-ascii?Q?y3fvyQBdTglHyQmSpU0PylQt6olWLHMiLjXv92n3yOvRrTx5/4GK7nDl9TMM?=
 =?us-ascii?Q?TKJgPeGbDowubFQK6N8llh5DRdXs7C+dq9d63nCquCkP6FJPSNuscafoq4Nq?=
 =?us-ascii?Q?cyfocrG6Yk6gdiBahzM+mo/iUisP31svT/5oKMDLu/JGnlhxv7TcoG4P9o4V?=
 =?us-ascii?Q?4B+G2ESCE9gcH4crFJbghIMnmaC45rAInDXDhY19xCHfZ5oEnPg4FaI9ubBx?=
 =?us-ascii?Q?KFk2/fAqT3yVT7MtJHXKFblC2vzomWN2HxGhAMfD+abzW22jDPLEn79ZL8gf?=
 =?us-ascii?Q?pNRSgOGm0qc5gbLdjcsGWNgp5dt/+mWHdXEkzRjenVcXkbq5Dcv9eMgrX2e7?=
 =?us-ascii?Q?UP97IZi7fnobsDYlnkbL2nXVms/4ARcCZ1f3G32H97ZCjXj50ci9QeFHACp4?=
 =?us-ascii?Q?uV3sZ6wsgLBeSVCGu5j46Rp/pIuawFBvjAMdGCeIhGhnr+40H8xWyE4NCjCE?=
 =?us-ascii?Q?LpfJ0ggikBtZcr77W+mugb4gwnFyR7MDSX7fbSizTns0CjUo9iPubKe9Pa2b?=
 =?us-ascii?Q?43Mlwu2sVBKGn8ai3emU86ApG96u9/9sonarA3/6xU9aEzFwRDYMtsXLee2I?=
 =?us-ascii?Q?oB8DJNQvlBQbVwxNYNDlReFNoWPBUrWg+oGn7inB+SQ+xK+0bz3AeTtsz65Z?=
 =?us-ascii?Q?bpBXHog2m3oyRKGXqlSxg9AE0Z5NjLHWzveLuCZ6EC+iBMg6aLJlKU48PhKN?=
 =?us-ascii?Q?K8YhW2V7dRJemHSgIvIgm2Mw8Glfy30z2wkl6szyfTzibvd05jd3o7TJeHFc?=
 =?us-ascii?Q?vX5VrFpf2Ytt5PuA92rBzhP7bcvaPwjVcC38WWmEPZFmNVrTHBz6BVPnfdnn?=
 =?us-ascii?Q?g220+dPHb2EakyaTBGorhbQGpk/aJT3//HKpW1iq9EUEoT+mkX8NJCPOjSH1?=
 =?us-ascii?Q?TTcuq/odlX4hEiwikZAT05RvA8tUSwR+CbMGs94bxytheZpzQKnlrswGLMju?=
 =?us-ascii?Q?1CFwkR2+Y3X4b2X9EeQe+p6+bFuAiQgfCRE5oMMxv52QKaaiR0MKzeneii8D?=
 =?us-ascii?Q?ND661D2bylvZgqynr2/Fdubl7kNXm6Z58UTDe/HcGz0CdegyRjkRhnXyitXI?=
 =?us-ascii?Q?+Qj1xEHWOJhezm4QrBKJtDOiAogd8WFZT1LSGZ5zMT1zXIX/03qJlGSShVhk?=
 =?us-ascii?Q?6qCCCFERmGMt1ltm6oTrFb8HXBN/LHOJQzWLK5qT5AKrh7EAfnsJX1YGWJrJ?=
 =?us-ascii?Q?Kqi3uUqaB+w53EUsOEu976RtIeE1TOE8/VDbQlLG9OFRO4BQJju/9+tYvM6W?=
 =?us-ascii?Q?mDd7MYSPUxIpvKyEnX/+Y9wc2ZciUAZmNJHOQnTk+NaUS/9WuDBem3z+iaxf?=
 =?us-ascii?Q?AwlzPxqvVKXuEzdIiNnvVmwzvY3h4yVFiuqGHk0+7z3pICzo/Jnl6ya0Fo8V?=
 =?us-ascii?Q?ksVvCCydpMTSgoRD2FoOCqOlZFK0Vwc4hRuJ2DKUM5VIb0aOdMgwVIzwYac8?=
 =?us-ascii?Q?mHxX+iNtZBz+PBmDxJG/rlmsycA0ySw41by4RFSp9X5ues7Xx4vY8DjudbHM?=
 =?us-ascii?Q?ND+ZAF9/vU0d1Q41F8kehZ4V29Jmdtc0Ht9BJaLGoURT/VTMe5kJPqB7L7yo?=
 =?us-ascii?Q?6b4UxKBTfkUHsnZhTaQHGEmwcCxsS7yPxo5n+feB4otAcJY8AAOI?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6b07f10-168c-4475-2f65-08df59825b59
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:34:12.3760
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /E/3L8pwS9mf7hiP8UluDBeXz0kFgBzoL9XoRyWtU0bBSW6icr8/F+Nc76w2AG9J67B5hzvw8nGzluYoj8fstDhgLhEg2+z9pFSQ39VVuChKVKXzQxUneVZeQjkvczxn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9290

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move soc_flush_all_delayed_work() to soc-card.c

It renames function name
	- snd_soc_flush_all_delayed_work()
	+ snd_soc_card_flush_all_delayed_work()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-card.c     | 10 +++++++++-
 sound/soc/soc-core.c     | 12 ++----------
 sound/soc/soc-internal.h |  2 +-
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index b2beaca39bf51..30d457c770584 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -628,7 +628,7 @@ static void snd_soc_card_cleanup_resources(struct snd_soc_card *card)
 		if (rtd->initialized)
 			snd_soc_link_exit(rtd);
 	/* flush delayed work before removing DAIs and DAPM widgets */
-	snd_soc_flush_all_delayed_work(card);
+	snd_soc_card_flush_all_delayed_work(card);
 
 	/* remove and free each DAI */
 	snd_soc_card_link_dais_remove(card);
@@ -1264,3 +1264,11 @@ struct snd_soc_dai *snd_soc_card_get_codec_dai(struct snd_soc_card *card,
 	return NULL;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_get_codec_dai);
+
+void snd_soc_card_flush_all_delayed_work(struct snd_soc_card *card)
+{
+	struct snd_soc_pcm_runtime *rtd;
+
+	for_each_card_rtds(card, rtd)
+		flush_delayed_work(&rtd->delayed_work);
+}
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index d81723de80135..ca2b37ad4bff2 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -408,14 +408,6 @@ static struct snd_soc_pcm_runtime *soc_new_pcm_runtime(
 	return NULL;
 }
 
-void snd_soc_flush_all_delayed_work(struct snd_soc_card *card)
-{
-	struct snd_soc_pcm_runtime *rtd;
-
-	for_each_card_rtds(card, rtd)
-		flush_delayed_work(&rtd->delayed_work);
-}
-
 #ifdef CONFIG_PM_SLEEP
 void snd_soc_playback_digital_mute(struct snd_soc_card *card, int mute)
 {
@@ -486,7 +478,7 @@ int snd_soc_suspend(struct device *dev)
 	snd_soc_card_suspend_pre(card);
 
 	/* close any waiting streams */
-	snd_soc_flush_all_delayed_work(card);
+	snd_soc_card_flush_all_delayed_work(card);
 
 	snd_soc_dapm_suspend_resume(card, SND_SOC_DAPM_STREAM_SUSPEND);
 
@@ -1103,7 +1095,7 @@ int snd_soc_poweroff(struct device *dev)
 	 * Flush out pmdown_time work - we actually do want to run it
 	 * now, we're shutting down so no imminent restart.
 	 */
-	snd_soc_flush_all_delayed_work(card);
+	snd_soc_card_flush_all_delayed_work(card);
 
 	snd_soc_dapm_shutdown(card);
 
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index 86a107c1af4f5..3bfa4273d704f 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -23,7 +23,6 @@ char *snd_soc_fmt_multiple_name(struct device *dev, struct snd_soc_dai_driver *d
 int snd_soc_add_controls(struct snd_card *card, struct device *dev,
 			 const struct snd_kcontrol_new *controls, int num_controls,
 			 const char *prefix, void *data);
-void snd_soc_flush_all_delayed_work(struct snd_soc_card *card);
 struct snd_soc_component *snd_soc_find_component(const struct snd_soc_dai_link_component *dlc);
 #ifdef CONFIG_PM_SLEEP
 void snd_soc_playback_digital_mute(struct snd_soc_card *card, int mute);
@@ -43,6 +42,7 @@ void snd_soc_card_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dpcm_mutex_lock(struct snd_soc_card *card);
 void snd_soc_card_dpcm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card);
+void snd_soc_card_flush_all_delayed_work(struct snd_soc_card *card);
 
 /*
  * In soc-ops
-- 
2.53.0

