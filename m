Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394959;
	b=1wyZD4ah4a2ih9OYXYk6t5rFLGlwCfjOM6hvnR0wbIdeF9RctHk+pcg4CiXPegVABxYO
	 3ONhjoSC5dTn50qbDP+Sv22MsAAfaugv9ywI7YmfRhCF5rp+e9UQcQj6OSoGlqhA1xYcf
	 zkyJSstQR1FKs+pd6/OMxwgrLqIkrYQ2Z3ecu9CjU3iZwYxuQ5SqUiimPD/CR86ccgpAJ
	 ckgycZgwndxRvsfjWNq94bs0qfbsa/AvsPrXRrLcqInt/aNLHP7SNfLKbaPx894IJGAbM
	 4nEUk+Hy5TbgcYkqrpQFj2wIIQ7nRRVnnnoKC/xMiLIW6K3R7QkTT3hzNltJ5VLae4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394959;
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
	bh=Y6Kwsx4EnYUG66VxUyjbBCBz6jeOa4/zBPeftJAHq1s=;
	b=Ur23JBqxxuiL6tuKl9lh/QkQSydCB9NfZEy+hLFuQGHD5yTKVCIFOTq6qNiKcq9EdS5g
	 8x5uOVA57sQWuZHFXFEBdhAXXrlQD1TgqqxzRIdELjuRhkF7JvbaNvWbLoINnduGbGF6L
	 sbW2wK+t7LgVPIfvylMl6W4r1je8+f8vZpl+q3uSRCiI/XDvs7Yu1xFAHnsDyfVS7PTE8
	 raxQ7JRrmWbNL3U48qmYlfU/MFVDPoQDBXvIG0ClCzolYDYztriBAZla3sOtv9sWAKr/X
	 54vr6X6sVqxzWYZ0YgRZabbp6wYgLp5BoV/AS6QhJ8fJ1OAma1TZr6aKqsOaVnJlwXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=JGVWzEhT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.26
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010026.outbound.protection.outlook.com [52.101.229.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6839B606A321
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6839B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=JGVWzEhT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Uh3GtBXjbYmFJHfzbN9iVGXGtC0WS7lD9L3PR3BC+2OZ5WK55tgYkcQvhBqgkEuTu9v+rLrezLPDVFQmP6o2yKlhctU9X60rH3AQJLgBcKQ0AUQszc9UbbaTE8x9EtDGp7+MhZCzV28rYLPKeYmrbLbDig5yEMmBj7geBs3x5qESPnbJSE4JUqXFSEbWp7jgmsziYEW37m0obooeyJiEu8BeBKXeQ8XuqOQf2dahCA/jseJZOjhp10zuEuePOEcJmaQHd02tza9+R6JYgPiRJF+7tczTYusT/VB1ecJHj1EcP+gpINpPTg8OLk5Tzy3TCwdaXRT6cayyM1kA89dUJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y6Kwsx4EnYUG66VxUyjbBCBz6jeOa4/zBPeftJAHq1s=;
 b=n+JjbAaOd3494TbZZCrIjeOktaobLUX+vqImVjKmjf2KlEstzhwQwfK1xM3ygDGN17q8Z5DWZELTlSXnlh1u8DGvOo8MGbSUlOa0mztzZi+DsuHcw/shF4CDTSZq/FR7flRwzp4CxL+5L3MWtHdx8ermQeeew8tUBQSFoY1YkirUu2UAace2RLti3vhME3AasADxVJTGkUlNaYNQUYbHg7WU0iOfGTuUieS9SYiBqJ0fiTQw2bb8u9OnH1r2+tGCecplpk8CcR6CUkQBdnFjAY/2+ILytuiAoc4AU9owsoAZQLAfF7RSfyj2Xsi59D/k1UatMnx+7fKBnX9cTaNNvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y6Kwsx4EnYUG66VxUyjbBCBz6jeOa4/zBPeftJAHq1s=;
 b=JGVWzEhTdbx3IW7LblUOUWzrN6+kAWzXjINVzDwvEBz0ClSpVlr3W8jz4+/0uBxHLMjBONppd67E4rDwZNwIEyKiHlBT6C78J+2mO9OGbCeec82addDswNJyuvCsSG1aKzT17GxKHPd3meU6B0od0rx486PCJ9CjbPDbnphT2cI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:22:37 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:22:37 +0000
Message-ID: <871p7hzwfm.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 21/26] ASoC: soc-card: add snd_soc_card_driver_fixup_dai_links_platform_name()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:22:37 +0000
X-ClientProxiedBy: OS3P286CA0079.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:1f6::6) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYRPR01MB16862:EE_
X-MS-Office365-Filtering-Correlation-Id: 82b3c173-ce89-4acd-d190-08df5b2c3784
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|5023799004|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|261021123027099003|261102123227099003|38350700014|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	uhnsUTpIngkHuget9NBXJLJ00HWAcPJzhlSx940rMOowK13fh+LPhpyCrxd9OV3PES0IfEMjMFbfhgh+apqR5ntUNjFrw7XSyz4X3VccuJZ9LlK9Jvn9VNS4pTZVSAxZHlYoEW8kTD2e8Y5a9UQ0e0D2ra/i7LOZe3OYHV2kXJxQYOQdxDwau2nmTXkF5kTJhV7WLUgMP5BeyhHjorKPHOSaVUfb5CA5Desg5UHEJnVdvFqM7oG54Ym56ju5N7dBUcx43XYk0wpQwh7ajBaY7YbvIKPht6PSYNt/EQYyHt3iSTbGk6/SwJ5Ws1kzEKJFQPsjawrI2y3YBsUWr7LClauUQCyQts+5I8Lvr3XQP0mXO74RRjTjoOtHJCZ8IwXohO0o3mj4hm+O6EhbfbsyyT1RI/tsb/EjEIFqnZUgW0HHSynFzdDViYo0lCieOGvc46d+srBTZurKZQ3/H4QpE1Gh6yCvb8i/Vp0oiq8vvXsdzVw6blMyQZP1UwlW4bIP6GtkfnjSoSq+fH6VAwpYX1aGZIsHOImVO72U4h6pu0O/KJ6yzeK23NHeOUcIdKzULyF6q8WpCy2oYI0AcmO9f8z8fd2iOuCI9dUeSYURF9qDceTxPYuNZomUwoLp4gs7VCGeZa2lue7JxQRI1dqCdr5Qu/DrMc2AKn96uZwV/ORR8xx38zIjzB86nIfqW9kOW1QcGIyGKT+0bSuQOqqb6gomc36v2XtTCpnE4LbuOlA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(5023799004)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(38350700014)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7BVSIfM0Jq6FK4aOuLQ+JeQd1gk0DAQEmg9EdK1K6tOfmd7ZI3jhrCFofmdl?=
 =?us-ascii?Q?sCM9RP2Q8+5TFYT1U9bOKWdJ5BUEnWrSN6estvVtbX8nWH+vJ3Tocj/QdwmA?=
 =?us-ascii?Q?MKqzhK3M+ciPOyepSgR73Jeey3pP1NL49xOnDnmDCWQznCQg6FFAaVCo/KOz?=
 =?us-ascii?Q?tdWLQgQ7SUwjvnIRVVnz/th0mhpkPU1shZ1eXS0ysn+IBUBV2H2ocITSR6ql?=
 =?us-ascii?Q?ra1KchxTLsiKqveerDOAp4OrViIFm5uUySVCTknB/JCbSt3PkvG+JpDJZtav?=
 =?us-ascii?Q?JdK3/VSafhfA2+pae79b++irsg74wOm6MJ8UaD2KjRyJOIQO3dNQkAP5s7dX?=
 =?us-ascii?Q?aENBtz6xp0xPnrcC/gipdQAqct5MGteX1Y23CBxxqtZqvEMX7q1ux3CqUATH?=
 =?us-ascii?Q?ZN8sUd32w2JcJLUMQgKWK8AjMBejBjUAUgsh47xW9LMzrzT09m8d6f2vG+8e?=
 =?us-ascii?Q?pEaymLn+ASspGyw6+hdMWezvCqsxluHmDae6mQSX+MTnfXaaqKbWngbaqyon?=
 =?us-ascii?Q?YrJziI6Y4v8SiocPjnYZ5w/F1Lgm3f1i5mpnsvacWkOmNKcZg195RMhSBttl?=
 =?us-ascii?Q?hkwNTZPn9o31OllEWzyGo4kesX+fuPV5d3vw06Y/Y2wRYATP68XR0M9p9ECD?=
 =?us-ascii?Q?myhYPBT7ew07iR85eWnJZaNj1QPil6e2uw4wDUbzqf0Vlo1w+eAN6vqkBaX7?=
 =?us-ascii?Q?3nqCkl0CXEOTDVuIF1zGavFw+Q4MRc9RWFvojmq2lGuYAw3YbB22MQ2h3NDn?=
 =?us-ascii?Q?9d4a4UoO7JG/liqYuvBfZj5W7xZ3YcqDBiqLlunEkIoENBt93nfgEH76yB6i?=
 =?us-ascii?Q?NHi3TFoD/551KcfKhJORqViMs4bK1UEp+gVqYIoGtyd+dWdf3xSXsGLaGCCE?=
 =?us-ascii?Q?LlWlVOgG0rLzDaZpFeZkQaqPhleDWNxwenX5da0KukzZCYi2LnRzCh6ursrX?=
 =?us-ascii?Q?UGo9IqU6dvsWQvUdhkwRGRIyYJh49UrtldFyrH/VP9T+nV5Wh+hQgGQcQKUy?=
 =?us-ascii?Q?mDBrwplYUe9cvIzuGcO4+pCRAi12Jzxy5bIMMnuSaDFfUiatnJu++Oh3zw5j?=
 =?us-ascii?Q?9XG2CDE8QlYTSWCRe8sFhRhvjYyPBjKY8BXoNU7oE6kSpi34oWANCwUTKhGF?=
 =?us-ascii?Q?98zEPaKG2phFC8V127rq3nfwazBkS66d+qQ8Pn0KoaLbNrYnEFGNfUU4GzHL?=
 =?us-ascii?Q?HFexORlH9uJl19flD57694wsvc/0yx/ovxuN3YsMwE3YdFNB69mkTdGi7xZC?=
 =?us-ascii?Q?4rvhFNprnIu8RKOqKPrahslGxrm65qa8dd5I9nq+kDuSmHXz+fJK3CGLQKAT?=
 =?us-ascii?Q?pJpDwgXgvEF8wFM8u7Q9s3pPyGKGLcje2ClIHABR5CoCveLrlDdCueHPxE6e?=
 =?us-ascii?Q?ZKHiNJK71zSLQr3QRpOwDzoUpLhOugNBTjw7rdQM2qeAYOM+HQkKm11EQhGe?=
 =?us-ascii?Q?+/uNYg3sojnvV72A+Dwosz0IBczqNO2KzGduUcLikJWHIwqbicmDehLj/sAg?=
 =?us-ascii?Q?dLrYldGNtPFqFEm2IdlsqMXGL83tw3yKKlMaYdJMznOXr6wQdGVFg4Tk8DEK?=
 =?us-ascii?Q?SiIKc3CywdsKCALtyo9tRclKKgI6n0+qy17lVaFtgy4umyT8GYuNhghp941r?=
 =?us-ascii?Q?Jpud+BYf0kCrofSVJlEoosS3mAOjb+1ypLqu/yBhjRWq1KR+dZZy6vD+XcTw?=
 =?us-ascii?Q?L0DweLzXUUBnDrMAPiaGRWNKyTGIgyNEMi64WMzRJ7yzFkcCdNOtH6/jGY0s?=
 =?us-ascii?Q?j90o1SdhuYwsAuQJqZTrGWWkE7XYOaN0rGhg47Z7BQ5FFdjHu58/?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82b3c173-ce89-4acd-d190-08df5b2c3784
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:22:37.8789
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lqM3yCmRerqvmAwX7la5RQat655VAX15aCFeo7frV+TE4qwTzVnOinKQ1wEyYAYz8xQhRTPUQqglWPok6lu8hi5WUp1WQW+AwPpa6UCScj7rLRo8y0aT+gIMXefPQAiU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

soc-card already have (A) for Card, but card->xxx will be removed.
make same function for Card driver (B).

(A)	snd_soc_card_fixup_dai_links_platform_name()
(B)	snd_soc_card_driver_fixup_dai_links_platform_name()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  8 ++++----
 sound/soc/soc-card.c     | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 27eaf05ebb146..9618db3c7349e 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -141,10 +141,6 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
-
-int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
-					       const char *platform_name);
-
 int snd_soc_card_driver_of_parse_simple_widgets(struct device *dev,
 						struct snd_soc_card_driver *card_driver,
 						const char *propname);
@@ -160,6 +156,9 @@ int snd_soc_card_driver_of_parse_aux_devs(struct device *dev,
 int snd_soc_card_driver_of_parse_ignore_suspend_widgets(struct device *dev,
 							struct snd_soc_card_driver *card_driver,
 							const char *propname);
+int snd_soc_card_driver_fixup_dai_links_platform_name(struct device *dev,
+						      struct snd_soc_card_driver *card_driver,
+						      const char *platform_name);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
@@ -274,5 +273,6 @@ int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *pr
 int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card, const char *platform_name);
 
 #endif /* __SOC_CARD_H */
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 572c86a38fb65..a3aec43aa8a10 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -2032,6 +2032,39 @@ int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, cons
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_ignore_suspend_widgets);
 
+int snd_soc_card_driver_fixup_dai_links_platform_name(struct device *dev,
+						      struct snd_soc_card_driver *card_driver,
+						      const char *platform_name)
+{
+	struct snd_soc_dai_link *dai_link;
+	const char *name;
+	int i;
+
+	if (!platform_name) /* nothing to do */
+		return 0;
+
+	/* set platform name for each dailink */
+	for_each_card_driver_prelinks(card_driver, i, dai_link) {
+		/* only single platform is supported for now */
+		if (dai_link->num_platforms != 1)
+			return -EINVAL;
+
+		if (!dai_link->platforms)
+			return -EINVAL;
+
+		name = devm_kstrdup(dev, platform_name, GFP_KERNEL);
+		if (!name)
+			return -ENOMEM;
+
+		/* only single platform is supported for now */
+		dai_link->platforms->name = name;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_driver_fixup_dai_links_platform_name);
+
+/* REMOVE ME */
 int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
 					       const char *platform_name)
 {
-- 
2.53.0

