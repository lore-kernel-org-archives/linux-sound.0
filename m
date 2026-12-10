Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880739;
	b=gMa3EvVlHoQdLJH0pJkWXRjSDLFeuhab8XbFVDykFfJ9gfKExfy6PitxJNk38x1eZe+M
	 CDwDP2eIJHGxZlGSkMZlaJjMVLqXQCis5jP6Gby/BEpSWaNgrnyam1f6a2FB6kayNOOxz
	 Ilqa3bWBK1yhmtFxOIG19CH5V0LFO1dLN6bGQclyRt2XuUmS9RUYA0Cwh6v806Ph5vFS8
	 7xR3d+MEwSkVDUcWGHN4pdxB6ezLU0EMnsBxIYbZKDmx3NoNT+OmyAECYctM2sjuqYoZA
	 GoFHkzGWwvVeYGRwUYdWYGOcMESQgDbn3SZnOkqJmwXgKiKRA2wxif+kK57hI8XWpCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880739;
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
	bh=RGEYFokmHO++99sli6A48rYZgT92H3j+I6ji3k6xWvM=;
	b=A29P77yZWFpitKrVNW0xCbqLRQscsk//cqkLYnom5lhx9T5GfN9S6VbAA4/ZLppqy42t
	 2yWO9wKhNMD6du7FpBVHGjy7vdweMs4qPJKWc36RHGFBJqE6rcnGymN59BRrgpLNPaPHK
	 6T38g84zuOodBKwZ/Ib8rDQQvyGM6e547qiU5KLbuYzAJICTJe+w4IrEs9wktUHJJvqHQ
	 aW3pBcNZEoyDlhrmxGx7vPuhswPZziOuXk5jPyUUcP8WcHsWpoR8WSdCp2blHKP3560w3
	 +dQxwxfaleog5UMDazEKEov4lZyboWYB2zUeTJt52/iXww+m9bpXzBfeBDYCXIzFOzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FJVMbmAi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.49
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010049.outbound.protection.outlook.com [52.101.228.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F64606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FJVMbmAi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jbmIFGypls6gOczUciv0ojxzv6ots70uDGr2AktwAnLMVjKlBqbXWKjYhbvkPuWoYFEl40YZwGy1Kg8S+4jGbmrwhE4/n9L9Aqcdn5envKm2D5RklJle9pHpsx7IV6uKRZFQHbY0IUUkE+QPYEjIw6cfVbzgZ9MPVk2vdfOKOic+5GD6His5nXPjUVq3J+ThWhacaBdZt2jrOJ7YQJFSU99XqoiMmDt/IEVH+VjchPin5VXx6FcKpwRBlbTd6xqyhs9uuehqgJWtqXMHz9F0ffdK0qMAMrV2PI3hAuuoiHs3+w5HVdEfX6/ukrX7vIS2UCXc5RjiUCWly8G13gzaQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RGEYFokmHO++99sli6A48rYZgT92H3j+I6ji3k6xWvM=;
 b=ZxErAJSPeOxsoholCPwfI4ReGETAst2aW29r9yXuJx7kwNc4HcIiWw814kM4FTxdOpjCLxuqjXSZOiJfKfc4/MUQgnjGUcldZeaTF8gBAMGktF1IHqePPBOdzPacgMrVtw0P8lepHbEbNln8zcWXMwMHQQrfMnr9vSL4UdWWjBpTFZdo8iYBejXmeiuQxOgUv99ZP+QqYTovSqZY+uIPBv7mAhJgTvR9nKmHamY0eFewLLSnFRSqdVhyGXljfisTMSAmD/Q8/RUB0MojSq0qP1K9lAAV4O/jsphOAE3dSRn3XZyzKeXJQX0FG2/3mOnr4wURiDnMTlOxfhRfMqj2+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RGEYFokmHO++99sli6A48rYZgT92H3j+I6ji3k6xWvM=;
 b=FJVMbmAinyFmDBWDDPj8DpqXjZ8MueYKZIUXohjESci6b7O5x9s3BfJJmu06EkMtlM4mc/nxuHIqQoR5f6iaSHHPB44ifKk7XZv3JCG50amifO9U6tTe84iS1Fe3t0qf7Fxe7Ljka6IZySeDG4hd7f6ZKhI8a2izrsUUnetMcTg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB11743.jpnprd01.prod.outlook.com
 (2603:1096:604:23d::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 05:32:16 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:32:16 +0000
Message-ID: <87v7514s68.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 01/23] ASoC: soc-component: add soc_component_{to/from}_member()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:32:16 +0000
X-ClientProxiedBy: TYCP286CA0216.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c5::12) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 6bbac3cc-7a91-426a-81bb-08df567ef3a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|52116014|376014|1800799024|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|38350700014|56012099006|261028144727099003|261102123227099003|261102130727099003|11063799006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	iYwfecD4Uo9HHr7I+JB/SvdgkpNQf7fVjgaPMgrRZm1qcMAEL3NSntYpST+tTcCs1YtN8xP2Q3Qd5dGZ6juVZsxI2WxgjA1fK23WKyO3g4fkIXaWn0q2mRGRUtocBCgplYgElynYlMgcKiVdyRsdzHt8Hr7wKe1m+trB5HB97LgCH8kRIWETl2ewvB57Z4+b2AlvUVCckhzGp+i3ldg8xAIBUzAy6Qs5PDgIz/TbanAUxtJ8TgHJMrOjQH9+TIwwsWTKdMja/cFOQb6ZH9l0uXHTjOaw8XiHUTaRahqSp42YXqL7UBZsYDKs431aTC+xxuzuDTZ/LLQuCsrqejd+1AfPfBIE1AetnaRtxote3uJju1jY8wYxuX9wk13bu+CFMuug+1K8s5WRn7P80WrH4Zz/JoyQ1qoYRV7OH0wnCipLxPRGeLHEB4fX0d73974QzESi57AA0IhPPxa87vkDgny7Y7nrim+Hfv7CODkEa7f6lWK4E61suZjBX7jGOP0V33TuaWFfApqI2W9hoogb3SZvzmBCeOpUA9cTX/EuWxAZDbyZWmvCFILwQ2yWsyhh7qAmWK9VjSPh/2Gl/rzlJcMC1s2h+IQZs0EH6ji2r3QkhaVnfXw+M9DXgckVnYg75V+XLujD9NPW8DsSkTGxJ33jp4G3l2iVcovgJ0pYOe2hOGfloKPZwBMuXpBlvrC7kMF461Ma/gQpyO1P3pMOMg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(38350700014)(56012099006)(261028144727099003)(261102123227099003)(261102130727099003)(11063799006)(10067099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GYJWeLgqixTiqMuqC17AI9SEOT/CptHLzIfZMGX8VH1QbHejAq5ILQb8Cyom?=
 =?us-ascii?Q?1SHayp6Cw7NGDOu1t0PzzScGfdFlkKSOa2on2K0f4UlB5V49pysCBwSOA9AJ?=
 =?us-ascii?Q?RtAZ4cRzuMrrzDxlk9T5ivZlH9b4qVbCEmQhJTJOa45skqT9AUUjLYX8rmEL?=
 =?us-ascii?Q?6kAPVg+OSzo4l70ItnAkcn3If/IAVWnhUOYw+KKnSM4mvv7y571i5Mzr7D7A?=
 =?us-ascii?Q?Nn6cwTf8hB/3TdyllokFebiOftliL78V4DZBptmDMS9/u+/5SmFqXbDBDnEz?=
 =?us-ascii?Q?+fYCoxtFqQzu48E6f455zikqIJKGpxcqmNce1Gq3C9HrtktKAq8XZq37HCAl?=
 =?us-ascii?Q?sCUnZpvwV6KMTWHG5GpNVPywj4ZlZzPr71GGXneiuMgfkAumIova1mi0uxU2?=
 =?us-ascii?Q?REJSlp7xlBmTvO7Doy658zrgt1sTjnRMMdyJzxMuR5MuSd6A2Zvw1ezH2JyZ?=
 =?us-ascii?Q?slVdMsdoVQYJXOhsigdecBz9NP4hqEyvLJutsE5HjoZQzp7jR8kVY3FqmpJK?=
 =?us-ascii?Q?4slBcam4jLbJ8ADzEjqSEigSDi/55urTUCBBWv6mGECnafDGci56Df7oqORa?=
 =?us-ascii?Q?Bie47y2kIa8FdABgkpf6DCCbO1vTXApWGjaT6aeEGyhHtK0W25ZnSsmyZ3Lm?=
 =?us-ascii?Q?vfIl4KitXmVOY6FItWzZy1SGv947rPXjTnhWlnWBLE4ubxPFIL3Fpqu/gHTq?=
 =?us-ascii?Q?Z1sWdUDk/CozoZA98I04pbROUOg0H/JLFLZ0tbiGWsNSZKS/e+NISNH3SFMk?=
 =?us-ascii?Q?TOt9c09D7ogAfb7AXJQlibSk53Zl7JvFlA/czUP0X1zUP6j1PEjP7+3TE6lb?=
 =?us-ascii?Q?5x24xtr9rrl89G34quvNc+vvoxRa+CqXPvPY8BRPR7LX76wKT0iDB8dQDTcZ?=
 =?us-ascii?Q?43fweB8v4b54rk0rzKoQ/j+C9cDhtWzE4YC3u1b0Ho4SDwSckYKTKM082g/V?=
 =?us-ascii?Q?ft8C+dduMtGjSVKH4mpFMUurVc+Iaj7wLk3gefpl9SFX3HW4l1R1gAnS27dX?=
 =?us-ascii?Q?DoWkyip5XyG+awG0oT/+XAHFFDM8WK+YXOuGNAh3caFdBguZx/fbmr3OeZaS?=
 =?us-ascii?Q?YGFGeyn9jjEZlRSqf0io27nllVOYX1Q+LAOcbjCElCYo8gseeaJ8e/zbE9hp?=
 =?us-ascii?Q?SXU9zB2/i4gyWMeQ34xD1m/4L/Ex2Zs1Cd+qO9m/KfByl3SvDRx+hYByxqEd?=
 =?us-ascii?Q?F2X6Vfas+RDk8oqnafnOoPfetRT5DY7Ryl91h/lA2YJh6dXqlRGyLUtQllnD?=
 =?us-ascii?Q?qR0KVajxzRxldJBu6zunuybyUtYtkaaE7NoVpSqOWExRvSi+fWVMlehm8TH1?=
 =?us-ascii?Q?vgvsHi0yePtsE/0NI2YhFX8rkWdVp/1e4RGIVk7suZr3byF71XXt2qxkjyr9?=
 =?us-ascii?Q?4lovIlIgn1X+hU07h5P7Yz44YO5QjKj53nJMekE5+8me3SolNG1y9jQvuRWG?=
 =?us-ascii?Q?Oas9t0UoOQTVxfS2eQO7dC8dL+1WT8BSVzuFHHJDH42h6sLrLtO5hiDUvEJg?=
 =?us-ascii?Q?PhrRoZyAtbp+lgQnlyksnIeMLaRgxm75I8OZBbE35SODglsHdxTDEVFpV4T4?=
 =?us-ascii?Q?e6ZV08OQoFXyKMNfErvqv/fOz4jGuQk48IMrszGFuHs83wkGjrf7Ta8uRhcT?=
 =?us-ascii?Q?hkt4jVY7/7KgW9XgGHIYNFbra8D6d0cSjcuwB8/IEHXkND9eYX3dzZwP5vLx?=
 =?us-ascii?Q?bWMG24ZCm+aiN5EeMRnd9OKZCi/cFeoIOOJGhqYCcveeYwyEj9i4VXOO26w+?=
 =?us-ascii?Q?m5SGvNDXYrKWaG4DFWjB5b1DSaJKmQ0=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6bbac3cc-7a91-426a-81bb-08df567ef3a0
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:32:16.3761
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q6MZqyxd58iUngHKAlPmQXRLXBbe/6V9HM0JQYb6NSOwJYHcovbk2htCkSSVrbkcN1wsRk5hvP7/KcCwHcDddON8nwtSXqpcrOptywD40eFMFJSljW1TOD9iMwPMrsig
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB11743

struct snd_soc_component will be capsuled soon, its member will not be
able to access from non soc-component.c.

snd_soc_component has many list_head.

	struct snd_soc_component {
		...
		struct list_head component_total_list;
		struct list_head component_list;
		struct list_head aux_list;
		struct list_head dobj_list_head;
		struct list_head dai_list_head;
		...
	}

list_head macro uses container_of() which expand a macro.
The "member" here is the list_head name.

	#define list_entry(ptr, type, member) \
=>		container_of(ptr, type, member)

Thus, we need to prepare each list head function to access them.
This patch uses macro to prepare snd_soc_component_{to/from}_memebr()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-component.h | 24 +++++++++++++----
 sound/soc/soc-component.c     | 49 +++++++++++++++++++++++++++++++++++
 sound/soc/soc-dai.c           |  1 +
 sound/soc/soc-internal.h      |  6 +++--
 sound/soc/soc-topology.c      | 20 +++++++-------
 5 files changed, 83 insertions(+), 17 deletions(-)

diff --git a/include/sound/soc-component.h b/include/sound/soc-component.h
index cba4657b0882c..e01b83724f3c7 100644
--- a/include/sound/soc-component.h
+++ b/include/sound/soc-component.h
@@ -260,14 +260,14 @@ struct snd_soc_component {
 };
 
 #define for_each_component_dais(component, dai)					\
-	for (dai = snd_soc_dai_from_dai_list((component)->dai_list_head.next);	\
-	     snd_soc_dai_to_dai_list(dai) != &(component)->dai_list_head;	\
+	for (dai = snd_soc_dai_from_dai_list(snd_soc_component_to_dai_list_head(component)->next);\
+	     snd_soc_dai_to_dai_list(dai) != snd_soc_component_to_dai_list_head(component);	\
 	     dai = snd_soc_dai_from_dai_list(snd_soc_dai_to_dai_list(dai)->next))
 
 #define for_each_component_dais_safe(component, dai, _dai)				\
-	for (dai = snd_soc_dai_from_dai_list((component)->dai_list_head.next),		\
-	     _dai = snd_soc_dai_from_dai_list(snd_soc_dai_to_dai_list(dai)->next);	\
-	     snd_soc_dai_to_dai_list(dai) != &(component)->dai_list_head;		\
+	for (dai = snd_soc_dai_from_dai_list(snd_soc_component_to_dai_list_head(component)->next),\
+	     _dai = snd_soc_dai_from_dai_list(snd_soc_dai_to_dai_list(dai)->next);		\
+	     snd_soc_dai_to_dai_list(dai) != snd_soc_component_to_dai_list_head(component);	\
 	     dai = _dai, _dai = snd_soc_dai_from_dai_list(snd_soc_dai_to_dai_list(_dai)->next))
 
 struct device *snd_soc_component_to_dev(struct snd_soc_component *component);
@@ -308,6 +308,20 @@ struct snd_soc_component *snd_soc_component_lookup_nolock(struct device *dev,
 struct snd_soc_component *snd_soc_component_lookup(struct device *dev, const char *driver_name);
 struct snd_soc_component *snd_soc_component_lookup_by_name(const char *component_name);
 
+#define SOC_COMPOENT_LIST_DEFINE(member)				\
+struct list_head *snd_soc_component_to_##member##_list(struct snd_soc_component *component);\
+struct snd_soc_component *snd_soc_component_from_##member##_list(struct list_head *list)
+
+#define SOC_COMPOENT_LIST_HEAD_DEFINE(member)				\
+struct list_head *snd_soc_component_to_##member##_list_head(struct snd_soc_component *component)
+
+/* see with SOC_COMPOENT_LIST_ENTRY() in soc-component.c */
+SOC_COMPOENT_LIST_DEFINE(component_total);
+SOC_COMPOENT_LIST_DEFINE(component);
+SOC_COMPOENT_LIST_DEFINE(aux);
+SOC_COMPOENT_LIST_HEAD_DEFINE(dobj);
+SOC_COMPOENT_LIST_HEAD_DEFINE(dai);
+
 /* component IO */
 unsigned int snd_soc_component_read(struct snd_soc_component *component,
 				      unsigned int reg);
diff --git a/sound/soc/soc-component.c b/sound/soc/soc-component.c
index 5dce8af9e7553..1a90a1832b0e1 100644
--- a/sound/soc/soc-component.c
+++ b/sound/soc/soc-component.c
@@ -150,6 +150,55 @@ int snd_soc_component_device_link_add(struct snd_soc_component *component)
 	return 0;
 }
 
+#define SOC_COMPOENT_LIST_ENTRY(member)				\
+struct list_head *snd_soc_component_to_##member##_list(struct snd_soc_component *component)\
+{									\
+	return &component->member##_list;				\
+}									\
+EXPORT_SYMBOL_GPL(snd_soc_component_to_##member##_list);		\
+									\
+struct snd_soc_component *snd_soc_component_from_##member##_list(struct list_head *list)\
+{									\
+	return list_entry(list, typeof(struct snd_soc_component), member##_list);		\
+}									\
+EXPORT_SYMBOL_GPL(snd_soc_component_from_##member##_list)
+
+#define SOC_COMPOENT_LIST_HEAD_ENTRY(member)				\
+struct list_head *snd_soc_component_to_##member##_list_head(struct snd_soc_component *component) \
+{								\
+	return &component->member##_list_head;			\
+}								\
+EXPORT_SYMBOL_GPL(snd_soc_component_to_##member##_list_head)
+
+/* for git grep */
+/*
+ * snd_soc_component_to_component_total_list()
+ * snd_soc_component_from_component_total_list()
+ */
+SOC_COMPOENT_LIST_ENTRY(component_total);
+
+/*
+ * snd_soc_component_to_component_list()
+ * snd_soc_component_from_component_list()
+ */
+SOC_COMPOENT_LIST_ENTRY(component);
+
+/*
+ * snd_soc_component_to_aux_list()
+ * snd_soc_component_from_aux_list()
+ */
+SOC_COMPOENT_LIST_ENTRY(aux);
+
+/*
+ * snd_soc_component_to_dobj_list_head()
+ */
+SOC_COMPOENT_LIST_HEAD_ENTRY(dobj);
+
+/*
+ * snd_soc_component_to_dai_list_head()
+ */
+SOC_COMPOENT_LIST_HEAD_ENTRY(dai);
+
 /*
  * We might want to check substream by using list.
  * In such case, we can update these macros.
diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 6db677df91b60..412e9f1aa2f02 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -10,6 +10,7 @@
 #include <sound/soc.h>
 #include <sound/soc-dai.h>
 #include <sound/soc-link.h>
+#include <sound/soc-component.h>
 #include "soc-internal.h"
 
 #define soc_dai_ret(dai, ret) _soc_dai_ret(dai, __func__, ret)
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index b6226af38f6d9..a3957c43e744a 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -74,7 +74,9 @@ void snd_soc_component_active_update(struct snd_soc_component *component, int ac
 void snd_soc_component_device_link_del(struct snd_soc_component *component);
 int snd_soc_component_device_link_add(struct snd_soc_component *component);
 
-#define for_each_component(component)					\
-	list_for_each_entry(component, snd_soc_component_total_list_head(), component_total_list)
+#define for_each_component(component)							\
+	for (component = snd_soc_component_from_component_total_list(snd_soc_component_total_list_head()->next);	\
+	     snd_soc_component_to_component_total_list(component) != snd_soc_component_total_list_head();	\
+	     component = snd_soc_component_from_component_total_list(snd_soc_component_to_component_total_list(component)->next))
 
 #endif /* __SOC_INTERNAL_H */
diff --git a/sound/soc/soc-topology.c b/sound/soc/soc-topology.c
index 8440438bea80a..65d9e3b3be4f8 100644
--- a/sound/soc/soc-topology.c
+++ b/sound/soc/soc-topology.c
@@ -901,7 +901,7 @@ static int soc_tplg_dbytes_create(struct soc_tplg *tplg, size_t size)
 	if (ret < 0)
 		return ret;
 
-	list_add(&sbe->dobj.dobj_list, &tplg->comp->dobj_list_head);
+	list_add(&sbe->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 	return ret;
 }
@@ -935,7 +935,7 @@ static int soc_tplg_dmixer_create(struct soc_tplg *tplg, size_t size)
 	if (ret < 0)
 		return ret;
 
-	list_add(&sm->dobj.dobj_list, &tplg->comp->dobj_list_head);
+	list_add(&sm->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 	return ret;
 }
@@ -969,7 +969,7 @@ static int soc_tplg_denum_create(struct soc_tplg *tplg, size_t size)
 	if (ret < 0)
 		return ret;
 
-	list_add(&se->dobj.dobj_list, &tplg->comp->dobj_list_head);
+	list_add(&se->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 	return ret;
 }
@@ -1082,7 +1082,7 @@ static int soc_tplg_dapm_graph_elems_load(struct soc_tplg *tplg,
 		if (tplg->ops)
 			route->dobj.unload = tplg->ops->dapm_route_unload;
 		route->dobj.index = tplg->index;
-		list_add(&route->dobj.dobj_list, &tplg->comp->dobj_list_head);
+		list_add(&route->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 		ret = soc_tplg_add_route(tplg, route);
 		if (ret < 0) {
@@ -1238,7 +1238,7 @@ static int soc_tplg_dapm_widget_create(struct soc_tplg *tplg,
 	if (tplg->ops)
 		widget->dobj.unload = tplg->ops->widget_unload;
 	widget->dobj.index = tplg->index;
-	list_add(&widget->dobj.dobj_list, &tplg->comp->dobj_list_head);
+	list_add(&widget->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 	ret = soc_tplg_widget_ready(tplg, widget, w);
 	if (ret < 0)
@@ -1438,7 +1438,7 @@ static int soc_tplg_dai_create(struct soc_tplg *tplg,
 	dai_drv->dobj.type = SND_SOC_DOBJ_PCM;
 	if (tplg->ops)
 		dai_drv->dobj.unload = tplg->ops->dai_unload;
-	list_add(&dai_drv->dobj.dobj_list, &tplg->comp->dobj_list_head);
+	list_add(&dai_drv->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 	/* register the DAI to the component */
 	dai = snd_soc_register_dai(tplg->comp, dai_drv, false);
@@ -1569,7 +1569,7 @@ static int soc_tplg_fe_link_create(struct soc_tplg *tplg,
 		goto err;
 	}
 
-	list_add(&link->dobj.dobj_list, &tplg->comp->dobj_list_head);
+	list_add(&link->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 	return 0;
 err:
@@ -1804,7 +1804,7 @@ static int soc_tplg_link_config(struct soc_tplg *tplg,
 	link->dobj.type = SND_SOC_DOBJ_BACKEND_LINK;
 	if (tplg->ops)
 		link->dobj.unload = tplg->ops->link_unload;
-	list_add(&link->dobj.dobj_list, &tplg->comp->dobj_list_head);
+	list_add(&link->dobj.dobj_list, snd_soc_component_to_dobj_list_head(tplg->comp));
 
 	return 0;
 }
@@ -2205,7 +2205,7 @@ int snd_soc_tplg_component_remove(struct snd_soc_component *comp)
 	for (pass = SOC_TPLG_PASS_END; pass >= SOC_TPLG_PASS_START; pass--) {
 
 		/* remove mixer controls */
-		list_for_each_entry_safe(dobj, next_dobj, &comp->dobj_list_head,
+		list_for_each_entry_safe(dobj, next_dobj, snd_soc_component_to_dobj_list_head(comp),
 			dobj_list) {
 
 			switch (dobj->type) {
@@ -2242,7 +2242,7 @@ int snd_soc_tplg_component_remove(struct snd_soc_component *comp)
 	}
 
 	/* let caller know if FW can be freed when no objects are left */
-	return !list_empty(&comp->dobj_list_head);
+	return !list_empty(snd_soc_component_to_dobj_list_head(comp));
 }
 EXPORT_SYMBOL_GPL(snd_soc_tplg_component_remove);
 
-- 
2.53.0

