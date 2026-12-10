Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880805;
	b=oEwq4f2XfNNy7H+ujRmtcZ+ZYdqT1BjVUTo7NNKrEGQIsHIy8OEAohHuWktCG0UHM8zZ
	 zeWLS7+qffeM6Pey1iQq8mrZiByIb+ILo48qh1EbjPoKUvymBPEzO6fhnY/HcYbXYGNco
	 oxR4aKIz9e6DnPK66Ypdj7KK1+h/jWPZGzWmLFvDMquNqs2oV9UoiU8ystKrQE6klwDz5
	 NWTIgd2TLkwS+Bq6HsVNVUTIdLUN6muoLMcXxKcIVwE54Kqs61xmLLQrnFhwTn3wxAAKb
	 lqin35Iu8WghG+iFhMRnyO0R7D2GvKtPQ+D8q8MqLh4ORwPs+A933zBrQ6vhPOR//WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880805;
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
	bh=c00v6nExa51OqzxoIXQ+bySb3mKMsRR0uBySFzlThek=;
	b=eid7EtYCtpPVVKEJOfkX9o+UKvysVlJuWL1vhNoXqSWYLgijh/JnegGhRKVEPNUWF+1P
	 ByyMWVUg0MycrJ38uz7zZWVNzwsC5H46P5CgzEkPn9KB4ibinXS8EQYfYb0E9SBhPKHet
	 +evgbUr5EJ99eK6hu0U/3TFJ3iC++2s9TKEXqCmnJbZmK4zE6miMLqUPqBpmeClI22Vvw
	 JCYhFmUerStEQDIk73xpeMlakB96yiRzfrSOv/7pz9WTFsi4ISWHLiNhvgUs3UgAUmdI2
	 E8c0jzK7v8NApgYRTrNeFI857/it+CBTOK/0vodv8/RHwTAc3j9UDnBjYjmaeT46KLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Wpo0xtXh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.42
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010042.outbound.protection.outlook.com [52.101.229.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6AA606A323
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE6AA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Wpo0xtXh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QGJTZEzzos8fblJkioU6LIzp0UVYgNZmVyTsi5rFnx7yNOhb9IKa4BgR0Ic8xSI+08phB+P0cEFAdH13RC3TD0S3IPZlXW3Cw6PBt5bCD2rkSp+seRqu/nPOIqkEG/75k35Bx73LWkkTmFhvTwDET/jCSrxb/y96cL/WfsCS4BHRJnVtvl99JDfF/NZJ3WzvUO0/ySCcXGNFnKDtJiRHOagspCeL883Bt56bx7Lvc1EVtjho2wLa4Mru8vHFtfh097wDS556tnOCrhF4n1xefYZ3u6BW4zW4JxvDBo7HSNH3B1yT0+ScfOL6gf0K/taXhlVGtXQixqM0te8H5cvp8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c00v6nExa51OqzxoIXQ+bySb3mKMsRR0uBySFzlThek=;
 b=YutlPdUF4mwUNc+tn7oApo1Zc6IFTtp6iCwn9EkBTmKIFuurlTSqvgcvotVm2eoXVG7KQJKva2pFTFMTKa4Os2kEj0YBVS9ooaBsQ8RfpI3/O2eV6WvMD+3lj6FeoYsBfdYuzYSw7c7K0qSusq2biH2oWBfrj84/eB/rIkeHM/kB3WiAIIq9xAVrMTnEEogFRWx4a+huzG6pvAAgaPejn+Ob2IMd9mnTbDKgVjg4BhgYdq7mPMzdY9UhqUPQzvFMgPSizXN5wFhGTQW5LQpMAaD89TBdi3IXFXh6yiCBcsKg0qRKaRjKb8oAxnTJ80GQuuUyTGHvGIjtNrNCrhJtWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c00v6nExa51OqzxoIXQ+bySb3mKMsRR0uBySFzlThek=;
 b=Wpo0xtXhIvqKzzoOVB0ZyvFqyMB5cIizLr5AKveOPNUb9U7awEazCY386V1tVzhBvW7U1tQ9mQaHYbW0B0dsidgEfGtjEhBV0ReThj4x40yFRCxirIJ8tRPiVU+ZZnJb6+EZzCz5/w3QDJLvALP+gnBqgb8Xqs0TzkZAH/eTrhk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS3PR01MB9607.jpnprd01.prod.outlook.com
 (2603:1096:604:1cc::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 05:33:22 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:33:22 +0000
Message-ID: <874icl4s4e.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 20/23] ASoC: soc-card: move snd_soc_fixup_dai_links_platform_name() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:33:22 +0000
X-ClientProxiedBy: TY4P301CA0082.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36f::14) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 6a5aa5fd-d8f1-43cf-e089-08df567f1af9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|52116014|1800799024|56012099006|5023799004|11063799006|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261009223027099003|261021123027099003|261022105027099003|261102130727099003|261102123227099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	hw5GN4eMvL4fFblQN4rnVzZBjxyJcVtzWIBQCmKBm3XgF01NmAvNqydcq0eLBYHbzPs6o9cgg1S/ADTx7mBBh+FiDdsa3hxGLyJ5wra4L0AUMEnKYux7UjWmyFKe5lUJhgYwPddY/lq4pN8oOPKuoRmRu+zzqQ+6KlRTeG5em4mgMRyT06If8MP6gbr7O1hlqqefuu2jV9nEDroOYuQf6yLvQDB8xQtz2DgWw9fvmpAjNowP1zI+90GyFCjMpE3MGqu/bFDi52tfzHgDTdVVlY6PMi14TLUJRoum2FDJF9yb5cSjceNAbdZ8tBJZ29q0IcU4XIHQ+yJQs+XM4bEeyrIZ8/YW/BrEpXEUk2ggepuF8gDBEpG3Gohl7qN4NKQRS6jAS81q3bkoWn8XxDCW8jjCoHpWv6gU7kFS5El7eNyJvMn13V46JND8tBXoUNd6jdKKedoyW7QZWy8iD6Hw5nTeYrG0EUTAgMBfaEg2CeFkKtIYmtUTU5MC1kpSA3QCvCaDVfDiofvW8kiHix+GmwEw460OMGcESKedvPEUoL4t+LX0zKj7EvEI4mY05dtKc6ikGJ+2gfh6SC1CmLu+2S3tGlRvyUIal6pbgtc2Vxj/aFUCeT0r/jPCOr2pYo1XrrJsuzFtRq7Diec5z+IfWxqOJaO65ZzzHerajFNMtTedPJuJbcTjfF7dnxWT0HhCQXomSapgpC+m5kIqrj6xSAhNtcNQ0gl4uglPoYk6+r0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(52116014)(1800799024)(56012099006)(5023799004)(11063799006)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022105027099003)(261102130727099003)(261102123227099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SJGBgS66UtMg4uD8Y8ZaJFyMja/y4VsCyXgnXddwG5jOnDSlwJoNQxsPj0zN?=
 =?us-ascii?Q?uimyiRYW2vs0pnBshgMpa/Gvw+fbMgEJwgfn1NN0RMAIOx+NMZaeaaR+AZzU?=
 =?us-ascii?Q?GRgbX4dFcVvP1ThiwZakAlp86aZVxR1vaPnXm3Q8WBwieI2hyrRJ07zvuJU0?=
 =?us-ascii?Q?mOdYKvsMlIHt5854aecaUNr+EBawEZMtKKhdpeaC9UYr+2nNmrJyYWX4/VyY?=
 =?us-ascii?Q?Wn/ApUYNBG1SXAidzIboO7UPHGATyaAUgm7Vd0v+KTibgQFOBcNy7htiw4jE?=
 =?us-ascii?Q?oHvr8DHH582wPGhF2ZL4u9qApUYcXj9c8XTbvFsWL79iMi8RD83yOjGqUIhb?=
 =?us-ascii?Q?CKhOUj5C70A68cH03dK0GA0e9spxBgYTq0SIKg1Jt60ayyrC0xTKxwhMMBIN?=
 =?us-ascii?Q?VEmTar3U5cXMT3WWW+PhDkacpbOSa9wZIE5DZwvRQ6ftxTHMu9z6sRK/nZIE?=
 =?us-ascii?Q?xYy+wnmLMHJ/yaM6alS7L0tkMXci13Y73XsOVW2gnZYi8JpLRYY0Y/WU1KQe?=
 =?us-ascii?Q?Rzh88MQviX/w3JQZMu1oVGGVikGUx5mDpAdj9l7cL7y7rf2sFTghXXK/2lV0?=
 =?us-ascii?Q?MyviVfhZBOn+3RK4eLwRzW1gq5V2A34IUM763UICm9ooOza04MxDRMsFhrFg?=
 =?us-ascii?Q?z4bhyEADToVAdki1X9KJ+kK6ExaY0KhwWSgH0xeUMx88g9gGO7gojUDS3LYK?=
 =?us-ascii?Q?xpmYcLY9oAjJlgWby1+5HM/mVRTb/B/g8Tsk5c0yb3/A0sK0T8ETGZKu5y5B?=
 =?us-ascii?Q?PZ1ifnflf47LQ/h1d1zM/cBlTJzGPfusL0kEDgzUi7snyw8F2MZYkFrv97Vy?=
 =?us-ascii?Q?6op3hqknWWrV8UETyLxFHq3sio3wfbk//p5lDBg2GXE+kcNRyD2BDoRfnlpx?=
 =?us-ascii?Q?Fupmxovfmd5n0/nqKBAyezLX4CHhL4AgeGQ23AvOOCchbjcl1p5xhsHnRFsg?=
 =?us-ascii?Q?OtwCyZzNZbvFuwFCjyl55fJXyicR5luV9pRBjHdMBGmYOj1HwcNvIG1t5xDu?=
 =?us-ascii?Q?dhRPh/09bX65rfwrGKfpqGHjZSKTTaO34w2B5OXadIhJqFzVS3ZZx+o9uSEF?=
 =?us-ascii?Q?f66rEEJcnc6O4OjMY8f0saZ5ybkCAObSW6LrhTk3lWOyW0RUJHQNVEreoNvC?=
 =?us-ascii?Q?QL6WmgQv4prxD3QrCABL23I7mMZpm4SU587by5bpw0CSU36CVat3ZV4V7/b7?=
 =?us-ascii?Q?fbDclWQgXh7Z06IkpJHup977N6SH3yzC46ev6pMR/uMekzUjQDHZ4IUW/2gU?=
 =?us-ascii?Q?SdSpi9wC8GFxZywvUBvX+aPF2eBbgCre/ItrThivL5c2nUU8j/oBAPP7+7iS?=
 =?us-ascii?Q?zNZ90njFaEMEhjnwI/lpBkXCO7zRcH481au+Xc8wGI5pLL8D653nlCxm/PTP?=
 =?us-ascii?Q?Xv1wwDc7/kolT7MIUZVmN0WcSlyMkV9tbH7dksyFZ4JGmZ8GnrVmSAFv2j5Q?=
 =?us-ascii?Q?Ai2LX9Frw142o0sAd3G12paItKLkxb7vBzRpo062dbu7ke+5nDJZiD6FfDNi?=
 =?us-ascii?Q?GI6uVt66WFEhVix4ON6M+DVeyR4O3QSxVScaOFrNBaws00qMeld5a2ufxS4T?=
 =?us-ascii?Q?S4EETvGgLSYaiS4723dYyEL+7viQw3974yhXnxNF4hOecjnPVWpkWKdnLGI+?=
 =?us-ascii?Q?ej7ltQIv39FGRa8rQsAHY1jqVr6aK3IFl6KVOmSHlvIjv9MsxOM32dkm1P/H?=
 =?us-ascii?Q?xsK7Csu9jheRR066HtbWSSv8TUL1u1CO+U3YwNxL3Z289iMYr7XVBIjgTVUg?=
 =?us-ascii?Q?hxdqNjNem/5KE57r+qogibc9mKcQ+mIJAycfWnjamcN6gQwhPf2H?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a5aa5fd-d8f1-43cf-e089-08df567f1af9
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:33:22.4105
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ou+jYuJf3sVhgEhIbDpYOf31yXiaCgwEVSRd5WyNqRUmuOPqBAX17N+l+y/SVzCrmw2AXV04B9vVe1O2Ox4wsFz+2kZUeXuG/rmbaL0AO7WHm+TzyCjd9ljBGIoR94bp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9607

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_fixup_dai_links_platform_name() to soc-card.c

It renames function name
	- snd_soc_fixup_dai_links_platform_name()
	+ snd_soc_card_fixup_dai_links_platform_name()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  3 +++
 include/sound/soc.h      |  4 +---
 sound/soc/soc-card.c     | 31 +++++++++++++++++++++++++++++++
 sound/soc/soc-core.c     | 31 -------------------------------
 4 files changed, 35 insertions(+), 34 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index bb373ae488eee..be1ae37336d77 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -55,6 +55,9 @@ int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *p
 int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
 
+int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
+					       const char *platform_name);
+
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
 			       unsigned short vendor,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 63a0c90daf40c..b747da7da0bca 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1343,9 +1343,6 @@ struct snd_soc_dai *snd_soc_find_dai_with_mutex(
 
 #include <sound/soc-dai.h>
 
-int snd_soc_fixup_dai_links_platform_name(struct snd_soc_card *card,
-					  const char *platform_name);
-
 #ifdef CONFIG_DEBUG_FS
 extern struct dentry *snd_soc_debugfs_root;
 #endif
@@ -1413,6 +1410,7 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_of_parse_audio_routing			snd_soc_card_of_parse_audio_routing
 #define snd_soc_of_parse_aux_devs			snd_soc_card_of_parse_aux_devs
 #define snd_soc_of_parse_ignore_suspend_widgets		snd_soc_card_of_parse_ignore_suspend_widgets
+#define snd_soc_fixup_dai_links_platform_name		snd_soc_card_fixup_dai_links_platform_name
 
 int snd_soc_register_card(struct snd_soc_card *card);
 void snd_soc_unregister_card(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 9a7a78d00b05c..067454e53ab54 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1606,3 +1606,34 @@ int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, cons
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_ignore_suspend_widgets);
+
+int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
+					       const char *platform_name)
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
+EXPORT_SYMBOL_GPL(snd_soc_card_fixup_dai_links_platform_name);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 31910fb7e65a9..3f1330e9749ac 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1906,37 +1906,6 @@ int snd_soc_of_get_dai_link_cpus(struct device *dev,
 }
 EXPORT_SYMBOL_GPL(snd_soc_of_get_dai_link_cpus);
 
-int snd_soc_fixup_dai_links_platform_name(struct snd_soc_card *card,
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
-EXPORT_SYMBOL_GPL(snd_soc_fixup_dai_links_platform_name);
-
 static int __init snd_soc_init(void)
 {
 	int ret;
-- 
2.53.0

