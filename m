Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880742;
	b=IAA0eZy+GewZ85ANcotSesbhlPS8vOriEhsMFAPe0QwDSc1Xm3ieFRCBNRrIaxnSrLdC
	 Oaaas3g1mF7f/iqUecs7QIke1s24GAfgt+PYvWrsOrXQbo00aDdSIMZFsG6wZXHNrt5l2
	 L50eV8OXkstg6CoO60dyRy3inbgZOEK0VysFqURVH4YLITH2G4786JGVQgfli75RinJUb
	 163B7Ei8RKocGW5iC9VlNkHkzygywsn21DkZ2bDvsTLvWmJTlcbGxUPRz7BdID7YmJ+dB
	 KH0Z+T1+3r6FZe82QBpcFTt0YK1GALQ2bflukAQMboG1Nkop8wxCRebhjLAGYiSvxmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880742;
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
	b=1lfWvWHBcXkt6F9qf23OH96Pc7aeyYsOvhN97B93BiSB+SME6ImCCkaToXPMYfkdYx/e
	 g9d3lxJjp/ByTAYcwzrJD8wnDMWbZzCztw38jx9cezA+A8bHNnRvwDp5Qjr0dW+ORhV1E
	 QuoHwKqelfKjRKAYIFePznedAwhIYKqfpjDsk0VQzulduqNPXnaydsktZEia3tokie3zd
	 pzcU0VferTLK0pPUHJTK0mImgZziuKS4WGNrcNI53j18uLW4hG/XLN/Tb5W6Z4FVUvIpU
	 ikRQG5aYA2bXjeYbIEE91STtgcTNC2L8VLaDUQVbZHfx1h0521zSJBOWjkvWaijie2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=QkMkjzs7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.58
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010058.outbound.protection.outlook.com [52.101.228.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B76606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=QkMkjzs7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qO81aVe3oof9yTyMfgT493+9qaiW2I46jfPVyWnrPiog4WBEiyqYPXrXUlFHadfXcdgHib9mAgzihO1OtDuJc60uqBNgVX8Qa7shkflK+7nLvLKqF9ihR8HM2OFeFKiy+lTQw4fbdZe9b/rdTXue8EhPwJxnpENDhS2MUq8CTxe8+yVXsYvSV2MT33QOhBhAMma4M3bsixF9u7DQSPJzITXpdz1tLN0WDLn1tWmWFoIPx9x8fACOsYmlUviSBPRtNgnUAEHX6XG7ebGsr3YuF+zPUC4zvOjOJAKdedIAgGNG7XjZCsHagkcPYI+hgb3duUPy5oEMbukSgQ+7qm8cEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zEbxttudYdY+11mb5D19hzqnUlbKiBucVraV51+j8L8=;
 b=vj0deOkvlqNkTAu80Eq6R/s+K1XSCUMmbZSCr24Tqdym8SZe/rZYSaGnITRMdg5mUvQCSA3zuzxz9oTM8eRbtnROTnbCXsLDBMKwp9qi/zuGK6t63rpxm9XTXGNpaPCEWZGxvGX7cphmno1ae4XUC+vLdSMFnNDBygKv+39cQg20CNTMc6EZAz5JJRBsP67i3JPjJpVbDL/qoU97pttysYk1AWXe972jDIRmeybSAdmvNvaQktP56knWSGuJDVDWE82loCakceGGFlwzDUMUBhftJjn18Cy6wNhUpoudfR/3YnSRKW2QWE8WvtEwunRi6nhNDSoM0pQlj9zOQxoZ9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zEbxttudYdY+11mb5D19hzqnUlbKiBucVraV51+j8L8=;
 b=QkMkjzs7+00nO/SdXn/bbGjyxRFlwqO4Pq+yg5NixJQVORVcExxHvoyYyOzg8Zq2yKN8WG0eob1xur2SD7KvHXnPu5uflDMFGy1N36xCNy/vstgdokuYip17gW9lxNT/dIT6qVgkPdv9uozYBww/dSNCLeKuIqJ23JZdqKhtlW4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB11743.jpnprd01.prod.outlook.com
 (2603:1096:604:23d::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 05:32:20 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:32:20 +0000
Message-ID: <87tskl4s64.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 02/23] ASoC: soc-core: move snd_soc_fixup_dai_links_platform_name() to soc-core.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:32:19 +0000
X-ClientProxiedBy: TYCPR01CA0180.jpnprd01.prod.outlook.com
 (2603:1096:400:2b2::20) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS7PR01MB11743:EE_
X-MS-Office365-Filtering-Correlation-Id: 220babc0-7204-4634-6597-08df567ef5d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|52116014|376014|1800799024|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|38350700014|56012099006|261028144727099003|261102123227099003|261102130727099003|11063799006|5023799004|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	tII/f3m+pm/0aE2GXfDMTPiv0VwVuhUxOvTvex4wBVWBxq89VWm8ZoqSQYipt6Wlj3pCAqM+3uRZa5J7ChtP+6EkSeEXasRuGrW8heFnSiqi9bxko9ndKxsdeCzOCjgxOvjz6Zb/FccQhJF00zkp9x2wIUzhBOjDlgl6x9FDuuboVwbkIG9au0XXnM4OsUbsqmbyfofu9MUxqrzSw1Kyw2TeWV1fN3fqT5mYwZrWY33I9VOqzFOXVdLWPUEqSCY6IsnmkHsA0xeQ7xqfqksiCE2ngGmscRKL9nNJBPXC763q8w32zvgTl1qUkH0E2NOhgZaJS//wYk5JOUb0/NFso90YObTB0mUlBlkjpSxEz5d5pNzDDhOoP3DzBMflAsAqR6I3twGLHMa+aVBBhELnGstsRTJytIE7ZL6kwpYd8iR/fbkqjXYc+rpp6vrvDu4iTDYEjrdaCehIG9BKEYGNv324EQX6ewCfKF+NqLvLZ3HBH++GvfFzAWCwh5LjCUKY3rys8TvIbyk2/lPO4aur8Whj1BUn+XXuxL7jaXDMTDdSmnXhsQVF92hUowj3ILTAFjU3/moeY9Cl83zJxF5B3+vPKwU9CCMRqffb535LYxKR/EheYjPHkzgs1MNFJZSrQqcUSfHjBBbsjRE3NSkv4wXNWscVcvnEtNy9Or0ZhI3WQDn908wEcTG29QQGtItntJzzW5l40ulyFNh7DvXKTXgwxLhCEwuEWmPx9QGMkCw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(38350700014)(56012099006)(261028144727099003)(261102123227099003)(261102130727099003)(11063799006)(5023799004)(10067099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?isB+ky4qvp+6pHjziH1mH59eHnX8TwLuzAo2FZpUv/gvbCFB28bv9N02nRej?=
 =?us-ascii?Q?+Z4NSo/9fwqfWGCi0cecFOdGsXLKKEZxne8FC3pwFBk5vWX+wk1Zg013rM0s?=
 =?us-ascii?Q?Xmlm3ScxN3O8GFIIADCvJeRyU9/w2aBXi04nlrMVIWKsaLnWnPpxOsJkYTLe?=
 =?us-ascii?Q?b/p4ERJXtTNVLEU1t7AQmPR02obJt7hbTj/+tNf5uN79vj3gLQhpzM1OLdyv?=
 =?us-ascii?Q?DDafvPrAiTJb59HwMqYQko5vhfiURMcbJ2CcA7REpMckm90649ezRuE+kteU?=
 =?us-ascii?Q?jSw6YMNuaeaGh4mjsvlvIGy+rdI+Zauqpw29sIB6hYR+J65YiT7ETmwSsqB4?=
 =?us-ascii?Q?srz6ZWYIxp3d7d6DmcixZSEvbkwZpw+7wl7kWjCncOkjNmw8NS6dhrE0aI+i?=
 =?us-ascii?Q?S0ru9ulrngnI2wZF0MogbirrSU2w3mzk5yhHfnkNmJ108F3LvL8QoZOGATtW?=
 =?us-ascii?Q?a+7uXU3qzkxOoJ72YG/5hyRZTwx1y46Kjbpm+idPnkJOqQ8U5L1WGUxnVk1j?=
 =?us-ascii?Q?j9ruhFb3r89LfA3oxErBvx2egk+yqf9NP1FNT5VOEdEf+33ke6PT1SDkiNzi?=
 =?us-ascii?Q?lbwu553zBo0hvA3KmR35F4ojjOQxz25irvbvt7gdp+wAFhC/udu5QwAiOHBP?=
 =?us-ascii?Q?I5Cab8PMm6XF90G5zpDXt9OzgzCByhBTHlFpZB9h0XITYbLjo7TYvShIY4Xc?=
 =?us-ascii?Q?KbXc5Wjmwq/SgMeCGOec477WToBMk5EDE7oKUJ+29st/97hxMAvZ1wqN3btO?=
 =?us-ascii?Q?t8QMXVXny8e/hgWSWO6aqyKaGUhH1+hXDcDQQvPSXpT6ILfaBTwIth0geivg?=
 =?us-ascii?Q?0VgvZ+Fv0hWtqWzW253HC2JVsbpLOQrulY0Viofk6/ZHggbXkWufuyY1WRM/?=
 =?us-ascii?Q?ZkJ2qNKGEDPNwdWJH3xU7X+y/DhX2qA3av+CwZABNttAYBxlH15YmTaQb5lr?=
 =?us-ascii?Q?Kq5mm5C/LNpbFolPOKvEXWXvh8vvxIA/frJeXharWHoiaMuUPO3Mkx9ZUzu4?=
 =?us-ascii?Q?Q8rM+2EKrihW9uqpPdfijKNUBEO4du1wWX3iCYH5R217H4raUIc+swVORczD?=
 =?us-ascii?Q?DKc6atdzhFzrq75fOrV1HU7IMOxKqaa+14pu2MHWkWzTVB6/G21WZkbd4PJ1?=
 =?us-ascii?Q?rElA67plRYvaDtk+PZ3HPm/PUdVylcEhPYZMfOC70g6NGTxnpdAUwauUtxxv?=
 =?us-ascii?Q?MD2uRdeRQKJsj+TEdTun3TBHGBMVh44oegnT563rwsNikqiBf5angyt/dQcc?=
 =?us-ascii?Q?8ea3tZIzXJXAxrF6mQUeVC0FEAq9/2XpfBY7KlCuu+/5PQ/an+7Q4FWifKGt?=
 =?us-ascii?Q?rGL290V+ZTNLFhSLMGB2Om3Gew3fFjR+ohAGfzAzlVWhUukveqQ8W5JqpY/S?=
 =?us-ascii?Q?Mf1H1RE5AknjCficWAhZjvPvOLj5uZVxMDJLbOHzzNTnvjfqWQ/LEW1reTwI?=
 =?us-ascii?Q?aMMq49fzUvl+K4ReuufZt0d5h2BqYkfgUMjDZCFs1WS4PWIXFLuq46LX/DJR?=
 =?us-ascii?Q?Xz7UZQYQmKSDnMf1BzsJmnGWISpbQlDA0cmbF98mc2FNWezKMkyO7RYHdHHY?=
 =?us-ascii?Q?d+5ACiRqbMKfH+QuOcm5QwK3MAdd0OMRJ+FpprPHgmLbaZoGTzROyD1qk74M?=
 =?us-ascii?Q?yqEgRakYkLnidNDvQWvNjpoMxv4GTlrzCHwijDRCGUEopWPRx9AICUl/C6JV?=
 =?us-ascii?Q?fArOFaF70Cv1Jz4R+THN0puIT2EQexaRS4ultnCK0Q54JeYOM7PCcGoxul81?=
 =?us-ascii?Q?TnvMOMcUHzh3C2g59bfzI80CQuM6yqemZ8fJzxhxsCeZw1e9pe2h?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 220babc0-7204-4634-6597-08df567ef5d5
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:32:20.0742
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sXvW2lrqlDwIWvJr9GyAmsiDFsU16mL5QQ0zVDNUnM9W3AlRjWYCOYh30n5G9fRE1wiIlBdVtOe2/S3R5igHv4hyDJ88+GTQ2rdOBzTc4FLteSJb0gnk/9ImA7KtfsX2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB11743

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

