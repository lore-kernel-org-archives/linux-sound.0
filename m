Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880778;
	b=lOH48NV6xAWrl9NERftTxviE7v3Mqn1smM+wv0epDc+QvWQl/4ojpoOSH2saQbKmzd7m
	 cBrGh0W+KUgC6J2IPiRqy7+QrXrADKJZxeylEqlG15lWVcaXZfWurGDcVb13AaiY465nu
	 rKOsPu2wx2sDspNe7Lbu+H71fPwdCvOLqIYxW3ON1ijoSJCRsawNfFAZTXkVYP3alCDKg
	 s5OplsoV1aRCb4r2JZisf4OdPYfs7w7Caq6IfAyZ+e7/btVcLhXn25NUgaFGbe6077MSP
	 rb5cyhf1kSaRDaeSTXDU976upCu/SZlLKUm6FqUfoUCtKiSRyAf/nngEY8yxGJ8c6eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880778;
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
	bh=NRo9DEQ8OYn8M1TBvCsaqMOXSV63mkv+GWlHVcHqw44=;
	b=Mn/IFZID1sbyRggaGjWWFYXDOJzA0mDrmZNxSvfEVlO32/vNimth65fP/U6GTlqF5/xD
	 x6wcVopdfQcgjEDyUOKTSTQDcJ+qdaayXI8niGkm1C8DslFtjGzIQhwI7FbgWFlc9Of3T
	 NGkm58Riv544tkLorJmFaTZUOztHPTRwRx9si+C15I/8MW/24A5xV3RIYBcOz5lIn1Luo
	 rn86Wm+FU8NmV1Qq+zaHebgwTo58CdTqwaLNLJQA2L3QFS5Zn/mMlpKfjtWZBtug3UWmy
	 CPBDJRVSkbY4gpyfO9FW+8XCwNEx12nFcWwmjPGqeMu8I92uxprZSwOGa5JCR8S7xmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GwGwai26;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.67
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010067.outbound.protection.outlook.com [52.101.228.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216B2606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GwGwai26
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kWBYwy9Vnd/t+qB5n/sp+uIGJPF91OfvfS//17+kautdVQC6LyXXmjeEUngSPFS638mqH7Pz8pbCMxONU4w7GbNcv/h1lJPCMEzejxnw9oUNZlFB6TWnxssjwQnAkczYq60+3A7sAwk5zqolmUxaohtLMN0/UMUOhZBhchV7BRF1x4bcBaVuTNIm5FLcndVfsst9PEYbKZuRmILt+b9VRyYIZ3ccOb+vS0qXUTI8AT4GJ0BEQ7HWBIvu1G+tJHKG7XRq+sJGGJKrZP/VMnM9N3YpVBrGa30n1V+tzfuMvzSoPxlh4XccQNd3g8OJdHlMWlpRvVjbkG3y/35xrNPpwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NRo9DEQ8OYn8M1TBvCsaqMOXSV63mkv+GWlHVcHqw44=;
 b=S+reMzifRbmik6WU8KHEPJqJDqr2us3/DKM80NapI6Ta74gOwX/OIsMAB7zLoRrV9eAM4A51HJhB8Ks5cHcGZFPe38YWLlDmenGbXQqvfTf0E2XAEdsOs/HKnpMoALUaeOtv38OesE9zz6NR/g5WSAM7QW59zuCznATCJ9PADhLR4N5RhHjqy5rSmOe8K85P+uFyq53cNJ7dNtBSyoEV5s5C5fbNR5TPLKlHohPyvWnScgC5/x/um+XSgk+qbG8QjEm/y6lLxzlRQgFUdc751jINaB7nu510MLNxcEwFqJVp3wbe01VBRuDKCnvcqkdYP0iE+cL+L6T3do/WbzDd8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NRo9DEQ8OYn8M1TBvCsaqMOXSV63mkv+GWlHVcHqw44=;
 b=GwGwai26XvOW6BwOBLGbrjeVelVZ/CMDvo/FfXTWFqzJ77N8ddarJfh5XS2kRWSVgMieB1iQ69yCDrGsGofKpELj1Bw6zk1ExmxtoIxjQHLBjAFcQHM3WcacI2yhP1XluQ4u79uTpGpXEFkv3GOKemMOhE2o0te9sJM9G9ZkIj8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB15469.jpnprd01.prod.outlook.com
 (2603:1096:405:284::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:32:54 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:32:54 +0000
Message-ID: <87fqw54s56.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 12/23] ASoC: soc-card: move soc_flush_all_delayed_work() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:32:53 +0000
X-ClientProxiedBy: TYCP286CA0372.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:79::20) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYRPR01MB15469:EE_
X-MS-Office365-Filtering-Correlation-Id: a70cb6ee-0fee-4b19-e17b-08df567f0a1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|52116014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|38350700014|22082099003|18002099003|261102130727099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cmdPLF7CcIdizowsEF9zAAztAD76x/PtVVz9iJ3IcXaGeSjdNzeYH2KIoNWX//ESDcIVFTZAvp9RkReEsQDPTTW6oloeTe6892s30SLtcPmOjO4S5jiNTpyc6FXHYKEbpuNRg68/wWQqm0en4DWeKGXdsMKU7YAYX+1TcehFRMNsUQgwHBSiyPLrwClQshZayVgmB/ZyPx1hC2/fGmMGGS2+yE+oD3yhabL7cONv7GsEzBa/3SJyTLvedNYnWDVLxqUMGdIg8hF+eCsViQNN0JMS9gohKDKQLZZO9uV4tiKN93s6upTKB5HanfiAtS6n2n2wXqV8Zf1WrG+LSg6CaDK58k609iGUZwXI3sBZQC1BCn0agmqnPU26c/rlSIqZtqiG2N0pKnIV9wzgvXhAKh1gWsBdk8X7Yte5bDIlfVg8oS3uMG8WGLj1Ac0iXTy+FrHyzjoXZ1mqsYwd10ZK1kPkv4EG69BNaHl6n0AFceaO97h2u0GVQOkBJcIh4fQAk6hqWaozOJVPraztXCoMMkSFAf6Jbbb5czJN0AtYXs7+L0RI2dHU47/dqL2f3SgX52Ix6AwCkYTKKbSFcQxw1v8VyhiBJL7v/biNClz44FwBXG9dKj7b1S1fzTvyzluPBWsnpDG0KdNcTnFcyNaFTNiomedtGZd+7tEkiR4doCsLr6SGnFcXaXA6H6FvTm5nCfEXgiX9vpMe8NRylh7Qrd0mYo0ekgoAg3FEhFcRIwA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(52116014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(38350700014)(22082099003)(18002099003)(261102130727099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IDNBCjarNhSP8eZ5pEZ8ikK82ARc+HMxHfmU4ZKo6anMxqrzQwgTvuvrEi5u?=
 =?us-ascii?Q?N/WvHnUE9iCuNfMIvHw95QDoDA0xXC/VUwhXakbWj8b5bwaPE1Jqils751Po?=
 =?us-ascii?Q?uClEHvbAsHi2rEu5bFzkIFMdv04j185TMSmQFbsrfU5dCwrLrPVdG+GzaDLH?=
 =?us-ascii?Q?FPZOlfyXXvF9FJcUDke/IbfQ6CYJGVD9E9nH44kiB6ZNUOMMoS0U/koPKwCc?=
 =?us-ascii?Q?gJXvhy0+Bbn4/Ii/fWi9vYg+CRZ/elhPney8TxlS22N1f9PkqIVe7VpugyLD?=
 =?us-ascii?Q?qcG3DRdqENX9H8kWKfHVOXs4yqP/rNgFgj+FjWzlimhRGlcC51k9nINFnd0N?=
 =?us-ascii?Q?CPnMUbxIaB/vHD8SwffIoxDcP2kdNYzL2ZDcE674X3uWW0Gvg39Hzzs6QPR2?=
 =?us-ascii?Q?TtokdvC4EXPwS99GaJLPwmw1xerAFeosJ8kmzc7cPkYbBZXa9J3E2+mhNpPH?=
 =?us-ascii?Q?xrwW68ArgGowJHVVNiKlVHqyHnPEshEo8zDJM3tiUdOLDw44saks+f62u58r?=
 =?us-ascii?Q?agCfDIgllImnx1qm6MQoYVQa/SO7AXTkABbGWLuzd303adNGRL4u6XZEOuPU?=
 =?us-ascii?Q?9a3jK/OZhPvZj9DxNefX7ShUv9FXzlbDhdwSN+40THoA5TySPVHW3AMJ1J91?=
 =?us-ascii?Q?G/zwl9dGF9pyGQ6pux4V7DUSeNO4AJioxupso45Za87i+OX+ifJWDwr6+Hxm?=
 =?us-ascii?Q?ZfzP4sN1fQ0VBEJmuPiBtrHuOHde1BE5KW1wN2aPN3z4HAPEOPBJnoeb5CZJ?=
 =?us-ascii?Q?jzKcIZaxOEEeEVCHO21InWZQQ9dCuTo2R6eXKDKbLAdF22rOWgTdwKrCxdTp?=
 =?us-ascii?Q?fRE9KjJAhKgX7Z+9KMWRAQ/Gas9xwit0odyTkKJ8SNJK11ULyyowMNVEZwFn?=
 =?us-ascii?Q?mQpKSt5A0AuJHU0fc7CgmzRnU4SqjNxo+ERwOj1LckfdOiWqjd4Ba2TxnKpA?=
 =?us-ascii?Q?GQq/16k9C6mPMLtTivAMmuCMJHUdrplZgtMKCXBnUR0tIKYcF3rinkCvmQ6P?=
 =?us-ascii?Q?PXihraIdBgPzXdGnDZIxWS6+M+xhjm1dxF6M1DKT8REE6GOuuwdItx3AvOn1?=
 =?us-ascii?Q?aMGsmweV5mnQyDuVP1/eXqKScb8NawBN4S06nx316zcx3sL5xH0b7cMztax9?=
 =?us-ascii?Q?R1BFtIjPknuLEM6A+roawnPI+M/zeo7tI87z63dN0JJPDn+vQ/pm4MGYMGo/?=
 =?us-ascii?Q?oDonPeYJla9euju8XoM/bBz794LjQnYV0+gO70KvU/X+jty0SZmlD9n6XBA5?=
 =?us-ascii?Q?TV41El368cdh43AjlZ2KfpqCoXwa198vw5D5OQzKaX7H2Ii5r5Y4IWXYSmus?=
 =?us-ascii?Q?FtHcGVGdf6gEA2U9uJSHbmg+bM0rsk7ojqp4/vQ3htGmG7xBOg0tHsALZJV2?=
 =?us-ascii?Q?CobVRSXOWKDtuDYQokfk1uFhuE/VU7bz1hspwdy24I+1w+FVp7BTbMe78hdy?=
 =?us-ascii?Q?KdBcxtEg762hrNVkEts2xsb3KTxZJh7l7uomITUU/VkhihFpix7D132K+na1?=
 =?us-ascii?Q?zmAKDkIStkvSNEmzzOGWOco1CC7sdE7Yryo42LOw+TmrPjAWEoXHz06eLAQM?=
 =?us-ascii?Q?TPPQhh4hyaBDuxhXs8oMiwJyb2ARSG9dmaSZnZDm3iXER1SB+JFBTf3uR8IF?=
 =?us-ascii?Q?1H1AGba9GxHaE6iOrb6UCcmp1az8CRvxFhk4X/xQakxxocs+rTamAw8m83ns?=
 =?us-ascii?Q?MCT9IFcjqzQtQmI9J4Rde6EEO3Fv/fgJ6RKhp/AKrS5E9vmKtr/YDI2T14Ju?=
 =?us-ascii?Q?r3MXR99msxR0WaBJ8G2v6l74JEyAnZKwI2Ahy/W+4UE/EN0yuYVe?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a70cb6ee-0fee-4b19-e17b-08df567f0a1f
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:32:54.1488
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4nxiGfXG/t3Vpmps2ag3ofH4BwJN/C6T27IiW8zESuEKrGP0nelcJ1bTMGi/IOIG95cZOTtrUFgesfJEl1fQ7xGHrDHPMmDZlgVSQ6utHIMOBrKeAs727mfQ6pJfFctu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15469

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
 sound/soc/soc-internal.h |  1 +
 3 files changed, 12 insertions(+), 11 deletions(-)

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
index 86a107c1af4f5..21308bb322681 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -43,6 +43,7 @@ void snd_soc_card_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dpcm_mutex_lock(struct snd_soc_card *card);
 void snd_soc_card_dpcm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card);
+void snd_soc_card_flush_all_delayed_work(struct snd_soc_card *card);
 
 /*
  * In soc-ops
-- 
2.53.0

