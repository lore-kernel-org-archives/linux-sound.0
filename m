Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211964;
	b=BalhE/tavCEwLKYitPI+1psYPPAwY1atJf/4O5JuZ4tR217ca+zaBm6itkDIxPI6HDYG
	 dQCATBeIaRgqxHUh+8YD8l3z+B45Z7aGjM8+oLpg7bsFJ+YuXbyJe41SGHRyu0KJu25vg
	 gf1Tl2IRoFFhFeBvQt4xwoHKi8vdtUYOlvpTvf99nlxTatkYEhMKnkjC4Szv/PUCbZVrR
	 UVOc8Adfy8k74srjGHy69dCTSYTrN3Y2Ax8v46h8h84jII2bgcu/74oJCrZDJ7ynxxgWr
	 vr7en87Ph1/Wn+UtZUjqWAHTSOQRw9yTJU+Bi5T/6Mb3SrJei9kKtTgUg1V0vihiHvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211964;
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
	bh=zEbxttudYdY+11mb5D19hzqnUlbKiBucVraV51+j8L8=;
	b=1RxIWcsvCQPe9NyklBJXibH+hiv0K+T40vWjLn6HGCODgdkv6GXsPQbPAN00imHHuVgF
	 k8ttgUga94EZWWknSysxFmJGzz+Ft0GTEAVtN4MrOzpqtGmbTyv7VTsjxhbTwIKrzZYpq
	 VZlpyd3PkrBnUPjChYDEI/81TI4Q5LyVCEuy+E3NVPf0kIYdg9D2cs52ASIAkKDnsPyGz
	 d3sef0sihzCS3BHQIMUi3GmsX3JbSkHFi41WcR5ax0vK99msWoy4VOYNc+tJB9eg02WG1
	 +Nko4lunp2Wt+pAnRVFhJ3LBUSFJ1sq615d4Ug/Ks48lJf4USf9IoKiYZrqYYpNsIsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=TjAGEAUh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.28
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011028.outbound.protection.outlook.com [52.101.125.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCEA606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFCEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=TjAGEAUh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X+jsf/q/tA4OKz9HOsWqGnRkWdB+5ZW2N8CJlqc3c0b3u0Uejj0HvgAMQ42hkiIr4xGpLlTgQuvbVCY/xxfBTcHdDBTAgYE5zzm06gYB+pmn2lEZSSkWB18nKbh6f/tTuNGSOVp/By2iw7F/JQ9g8I9n4YlLpNCYxOtoRlyd5gPy63/Xrk1ksyzcOZucKpgdefvaFZnQMGWCQ208egHwI7wXoo69o/0omtYBSJKorZo0e+gLjjGuSpnSuMHxldX2ymftb1E6knNw/GxJqv96VY2o15PMWG16nJO5n3Inu1a2Yq5KJDSbAFL+HrMjT8nX9l/jo7e9POHlEa2+xANexQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zEbxttudYdY+11mb5D19hzqnUlbKiBucVraV51+j8L8=;
 b=dmzWmRgnmSDJSzvU7jKFcd4YLzFdzjH+kIOXQS1eUcFpPCewgP2jjJbaHN8hgJ7FJkl5oZ377A5xv/zdGmVLAC3IBeWhZBXdPzkVCTwaESeCimanZWQSEO0NXqIIoUNII3k7nCa9goQi711yLKaDpRXldZp/xt8jVEMOQPTN32pawiUrAEqFyTg/wuPjgogEsctIVkZaSfMELx/Yz4ucfGvX4ibVBmTZHqTvVfJzY4dPPelt9lZr/4eqHPQfeMC4jkL9pzmIcUCEAIAXwPx7POeQybPGF0RLOIvKOGYlKj+NA9XUkFtL94l5ipAtP7d9oTcooNR9Ou1+0XGl7NTUIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zEbxttudYdY+11mb5D19hzqnUlbKiBucVraV51+j8L8=;
 b=TjAGEAUhvN8/k6i2hnKSD/GEgX+N4byJ6fhfRTDeRUp1wcRCdy/ZHqhcYXt2cWnO8FpaaSioytFSNaMOHzVazJC6dLWm5LU3yW7rev9GuU0HC6Pj/2X6Z8Kr3UvSQbIABJSNYjmVWMR9q+uvQ3lD3uSu9/UyHZtYuVrHfeuRQO4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB402449.jpnprd01.prod.outlook.com
 (2603:1096:604:547::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 01:32:40 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:32:40 +0000
Message-ID: <87v74wbqa5.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 03/23] ASoC: soc-core: move snd_soc_fixup_dai_links_platform_name() to soc-core.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:32:38 +0000
X-ClientProxiedBy: MW3PR05CA0024.namprd05.prod.outlook.com
 (2603:10b6:303:2b::29) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS9PR01MB402449:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f216539-743c-4d3e-a1e4-08df59822464
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|52116014|376014|1800799024|11063799006|56012099006|5023799004|261009223027099003|18002099003|22082099003|261028144727099003|261102130727099003|261102123227099003|261021121427099003|261022075727099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	eQRcZYNJUHIEIdETd6Kp8SiCtCIXmi9lyhrYZKM/mdlb+PywiXKZK3qLQFnBZeinEv0PHmSHKk+obFL+WHB0pK2VTEOCeh3oB1adnL4ls2ZV6wcvCTL+HO6nCUSiTxstse1NiUvmPirgHAn9U+TslU4zp+PtN2mYFqYxnl0WpQNsJsee9ECEJaT2tdWttxcEcZ2I+VECejiOPCREtkwYIPG5o8uo3h7iG/Cq3wiKOJRH9dQQqO3VOhRuchnU1w/7doOpqeyLRlBZpfPJvG9qTJiiJTdOLujSnbZ7tpsVReQgFvRLp/axJbTdj5c4EU5fG+k+OMbvmDWltlvHEUsBpk5tXVwur4N7G1iwCpvYrAZufAfCnSavLgecKAfUtZf1dqoLuHbAkuWimrbdBFfF1xos5gfjgdJp0Ww9B0iavmsTPgwWhtDeFUFyAbxVjrgIXF6QyzfVtAvNrp6VUoJEhpwl0iCSOowk6nhDSguboeSSmSD8xGBerSaLKrcGOYnK1zXdotgapSrwbuCfqtTaPBthYffnsDbYqUwVnTe653mnjWAd6Mm4jZaa9BrOtX2gaLpaIzlEBZ0eTHCY52pKkwVcjQXfGuPa3MK2O24y/a7JtDebrmvwZGWQWqCEwrHq11ojmceXEavqYj52qL4I1tcX0PsFTu3iiUFKzO/01/DOi+JjsLIuNJw6HpFAVH3i+xPNRFPv17DRscvFNjcfodu/fISlIRGHc1jWE6OcVns=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(11063799006)(56012099006)(5023799004)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261102130727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lJST2dnOpLPCxrIIOTO+e9DFkmzxZs2TXJCDbuLNWNtImKF8+fjy8kO8DlOK?=
 =?us-ascii?Q?TWd45V7PDgANU3es96/GjNapLye4QmTKYXb4tgiXkiQI8MBuUoLwh/G//s8L?=
 =?us-ascii?Q?lhhNi7z/4s7nLAZTEoDH0wgjb7bD1BXnuhXilS5rT1bkYrYBJ9sDDA+NfyEO?=
 =?us-ascii?Q?PWAVceiOp61rFFrQBYl4c2ulidBmC4SAZjASuIxk89hpmOLEB2vCjWpsE2VN?=
 =?us-ascii?Q?yuW7Td+pttOHmAOYcWnfKMMNRP3VVbEmP7t/zkRv0KE4/ROFWw5dS41QrSOH?=
 =?us-ascii?Q?R5ceW0IVWdO79msvu78CaZv1/6Tt8s9gqZ5PU64dO3JJLogWDQidH1ifiVNW?=
 =?us-ascii?Q?MBMq+Q3rR+isF0FIb39EuVso5gmp7OVnwYaVUeiRyavoDGCq9Jccxhcii2r9?=
 =?us-ascii?Q?hIE3BAAJmqwYb0xvm6FkJ0pp3hAmNy7QxIsTwF2fR8wYHH31jjwAheBHd2B2?=
 =?us-ascii?Q?MhrqgIk2+ruEg5YlmVsr0vN9PGAgKMX+hYvwXLvu3SgeSP45YTAB/6ccxHFa?=
 =?us-ascii?Q?CDtSrEosBq8SW1cWq+dtjK3aNu/wSaeGEece7534zRSSJ/3vWGMppyTPMPY3?=
 =?us-ascii?Q?4M9S5NeBP4mbP7LJfXtg0XsNpZQE5bcSwfH/aIq2M/WD2Wtb130pS9vIzuTd?=
 =?us-ascii?Q?DzKH/yvQ2QPXeZ3OmGE9fPmvk2rAudgPMncXexUl854ax3fFn700oQo158UW?=
 =?us-ascii?Q?OaFTURpWoN+R1YqrPug0XixXY82tGYzjDSRN6CdiXMjgBm/4SDGgQqRC+2r1?=
 =?us-ascii?Q?ZlXf3fk8heDy/fKj4zvnT+z65iYOWG6nXO1mlwQbEktdta4KZGmTO6wm7K7x?=
 =?us-ascii?Q?i01U8blPXyD4ieLZhYg6g1fPwosm0CLrhWBrw0AKE3gkDoIDOB0ZSnR02WRa?=
 =?us-ascii?Q?OHwLHHb/nI6S/jESxFmT442AMwy2PkcyV/uhNUVc7xEDQW3HbWC2DmVEbBP0?=
 =?us-ascii?Q?Hc+kH8GG8fjIkI0ADYXCADzJZMPctCz6Cyt3bhdG9hCAKeEloBRtmVJb1Fzc?=
 =?us-ascii?Q?qSSZrBIO61qh075dpQ41fNsp1C+c24GDg9ACfAAGR4h84QyRe07gF/2EkdDP?=
 =?us-ascii?Q?V6lMOm6drwqaemDBXAd31enXtmg9dh1D210KNEcrAGRZRKO8Sos2nUXEhI32?=
 =?us-ascii?Q?4iAkuCpOC1QHHMXK1nfbhPcNAl53Gpr9bYk1JktizFSV+WyFumEwCYUFZVR/?=
 =?us-ascii?Q?zQD0rDFqLjNk9WTDtKoWhmmSqs6FKtGfGwc2lkGjSXDDueIe082bkWX//pTe?=
 =?us-ascii?Q?88vdZkCzR43W6ASd4cn3pksMn63OOPn108LROFxkx9RvvH+T2SXw7qtrbbnd?=
 =?us-ascii?Q?J+IjlqvoCy6ABwQgBUxZiQAo1zwsbjKxJOJAdatd9+X20iOSZ9iPuPP3bf2Y?=
 =?us-ascii?Q?BBeKArtQ7zEo2hqDuaUb1HdJEC0kt7VoKKH4MmT+suVepBYiBazyuTOtWOAV?=
 =?us-ascii?Q?zpqPTweJUbwVC3TpdtRvUs10eVJXjw/LZSPfdVQlS4zBY2Pj9MAdU9ZcTh6L?=
 =?us-ascii?Q?0oXnIZJVm+tkWqfT2lJFh33yM+ZrQkzEY3798fYj0NWTT37b95m1fPjLdU/R?=
 =?us-ascii?Q?Xb/5iiTh6a2UHstTwvly/SFETrftBzt4ydPv9KjuTKEkrIv/0QGfLdgwAd7D?=
 =?us-ascii?Q?JBZGGiJSfA4+bpN0Hgoy2fZqJnO45syuVZLRMvPUz3QmXw24lgXm0elTNybt?=
 =?us-ascii?Q?lTbUY0zvt+r15gSuCLI7RHFIHeDdxvF11RIYsIYO453GlQpcKfda6UiqdKUh?=
 =?us-ascii?Q?2vC3HV2d480smnMnFzL+4Lu3l7BglTQ=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f216539-743c-4d3e-a1e4-08df59822464
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:32:40.1746
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kUiNUmjsAz8HTb2PNnsatA5hH4Tywx50S64v+zwnc6AlXZM8wuv8xLZA6BIETqT8RpH/15No2eyK4wH2x3LI+HFWAqwNp21qbKs/Ch2LlnWQbWY2jW2FpQmYI+bp/a6z
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB402449

snd_soc_fixup_dai_links_platform_name() is proper funciton, and is
using for_each_card_xxx() inside. Move it to soc-core.c.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc.h  | 30 +-----------------------------
 sound/soc/soc-core.c | 31 +++++++++++++++++++++++++++++++
 2 files changed, 32 insertions(+), 29 deletions(-)

diff --git a/include/sound/soc.h b/include/sound/soc.h
index a0652c9db03ac..21c14df1dad7c 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1369,36 +1369,8 @@ struct snd_soc_dai *snd_soc_find_dai_with_mutex(
 
 #include <sound/soc-dai.h>
 
-static inline
 int snd_soc_fixup_dai_links_platform_name(struct snd_soc_card *card,
-					  const char *platform_name)
-{
-	struct snd_soc_dai_link *dai_link;
-	const char *name;
-	int i;
-
-	if (!platform_name) /* nothing to do */
-		return 0;
-
-	/* set platform name for each dailink */
-	for_each_card_prelinks(card, i, dai_link) {
-		/* only single platform is supported for now */
-		if (dai_link->num_platforms != 1)
-			return -EINVAL;
-
-		if (!dai_link->platforms)
-			return -EINVAL;
-
-		name = devm_kstrdup(card->dev, platform_name, GFP_KERNEL);
-		if (!name)
-			return -ENOMEM;
-
-		/* only single platform is supported for now */
-		dai_link->platforms->name = name;
-	}
-
-	return 0;
-}
+					  const char *platform_name);
 
 #ifdef CONFIG_DEBUG_FS
 extern struct dentry *snd_soc_debugfs_root;
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index f9223f74b0015..976cdf4777826 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -2267,6 +2267,37 @@ int snd_soc_of_get_dai_link_cpus(struct device *dev,
 }
 EXPORT_SYMBOL_GPL(snd_soc_of_get_dai_link_cpus);
 
+int snd_soc_fixup_dai_links_platform_name(struct snd_soc_card *card,
+					  const char *platform_name)
+{
+	struct snd_soc_dai_link *dai_link;
+	const char *name;
+	int i;
+
+	if (!platform_name) /* nothing to do */
+		return 0;
+
+	/* set platform name for each dailink */
+	for_each_card_prelinks(card, i, dai_link) {
+		/* only single platform is supported for now */
+		if (dai_link->num_platforms != 1)
+			return -EINVAL;
+
+		if (!dai_link->platforms)
+			return -EINVAL;
+
+		name = devm_kstrdup(card->dev, platform_name, GFP_KERNEL);
+		if (!name)
+			return -ENOMEM;
+
+		/* only single platform is supported for now */
+		dai_link->platforms->name = name;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_fixup_dai_links_platform_name);
+
 static int __init snd_soc_init(void)
 {
 	int ret;
-- 
2.53.0

