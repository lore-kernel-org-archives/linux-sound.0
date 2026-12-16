Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394835;
	b=kBlBSL9+QqULVqjDmZvwUQAC//lRENajcm/1OnbNlZ/JvnCiLBgUOsr1gDODPj31J6Oq
	 zr0DpcttJ/63y73rX9xVoOJLGjOHhMXGDDbHjBNM7/xDBHI32C0L6D8f2Bs5ezUj+xDAH
	 7OTOLI3Mt7kvDI8YirnOHlVGNtASAcqzNHiIlnYg1r0DJfxxdGPIvjnp8D6p+yg5W90x/
	 oNcpPMmB9sWWDMlf1IShFnR/o+ZLMEqyPTrcu8xKC/1IVeh+tlcMI9qqsyGmdv21qxtC7
	 fXynyfJ9Y76DFiZjtWNynXRpxkd3Vuc0d1r/DOsDhCEValBGv4OFmEA4CPLbG5RmqHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394835;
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
	bh=0DwJxe4zqmbt1UtkiyTRJ9PNLWbSysexUXLQ1QrROic=;
	b=Q3AkoIsq0L3kwSthXl65HvHHaUTU6pe/FcnSbn4rW5kLBeJpXchpWkjkf8yzBLbWcxNH
	 ulbAdaPQ4ybBTjL2Dx8hnRumFd5HV3WXie4/YY2FHjmQlrmaBYQX/bs7XYs7h43kl1dlK
	 mxLNZpJaR9n02w5bJqe94JVsywW9MWWPa6bsssNSYBgtaNezGlvb3vKZRUNikCuBI9Dng
	 fudPZY1ODWjE65qWa2QPHg/cC+AVzKqMpyRLNnp4FxEHm7Xfz9U7p06y4axPRp6ttNL/K
	 x76zrf+FqPVZzJGdmIQWxoGFv4E302VdhAdREe0nxszaq3QYYycTdGzW0Mx0AJNH8NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=epLeBR1G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.50
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010050.outbound.protection.outlook.com [52.101.229.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01342606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01342606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=epLeBR1G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=meyGVG7efAUuvXvOljdU0zzMs1XMnvIzuIgGdarXBdujTDCRL5SlGH2AmUw1Ttw+6pSxZjBChvuvPfAvLDpsDL4Eia+BQ+w/RhHYWBXGb1roT9EyDFWrrXCgEGYjQ62Q8rzll/MOckKSIgz3GL/LCV2zNVTzdC/4m7l35oMT3W6wwCwMGjVsQ28tBCdQXSAgtDtFg5wm2xF2nqJJJx5Bui2WsI3MlPfmulx1q1HsE6u8YfNtdPiNr3dX7TXcpYUVeIRxJnSQkfwb4UeqWdD1zQTu7ugwHZBIs9ZwknX+fBF5L7Gx8m7nzjNTSEINZJ229mVKXMCYHN3rwsYdRM56/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0DwJxe4zqmbt1UtkiyTRJ9PNLWbSysexUXLQ1QrROic=;
 b=eiKV8KVwwb3Mt2aQctv0yR6XVBBwASDP0ioHC5K/md2uYQUBkf9sxG8jkWx8cv6qk6Bf0D+xW5TK/0D43bimiNj/W8DbGeERQBHDzX29h4Zl/Dkp0m5tdbv2rihhAy8RvcyB2wWVjqFpZ6ZrHILDYJ99ZrV171u1JeNNP3sfPGbmXNhRWgcekmL+29ShX8xUes5dkYO5c4rTOUzY+znZt2QKBbOU1F0phjENwu9ePEIz0IDqfc6xXsklbHlFrK00zHjtLbz+oA0bPLtihowIdrDlqrq+sV3mR2/Sd+e8Xy9DI+gN6HraTne36XVxlqZz/6DBgVnw1ws0vLuIfcxa1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0DwJxe4zqmbt1UtkiyTRJ9PNLWbSysexUXLQ1QrROic=;
 b=epLeBR1G8vhsjqoBoVpkYUJpSBuMDxleq+UK1bmKu24p5zC+lCDLBFIQX3sTsMiUSzXoFXn2NPz/6IjAliuuLd/iInbic2JEUlqohkMzEfY+y2yuslrLH82e4GIhOnVLOIpIus2zs6eEdO6At+lcoFbhTcce8WnAF8zZRVjd5es=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB16925.jpnprd01.prod.outlook.com
 (2603:1096:604:420::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:20:32 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:20:32 +0000
Message-ID: <87sdzxzwj3.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 02/26] ASoC: soc-card: add soc_card_{to/from}_member()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:20:32 +0000
X-ClientProxiedBy: TY4P301CA0057.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36a::15) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS7PR01MB16925:EE_
X-MS-Office365-Filtering-Correlation-Id: d979a4a7-7032-4015-a41f-08df5b2becf2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|18002099003|22082099003|38350700014|10067099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261102130727099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	JBFQDsOS+1G7XtIkMTzd3BmHkaOp0rVMfxI647C+B7UYDoP9BaZlVQSgXyXt/e0zHZwfDlaWNglaH09zHGb0JAWCTlUCWZCtfKKGuAXVcr0Su4Fvct06bxP71EynWDccvLIflA6abwPhxPUqt7IKsUNqf/0s0HUxR0GmHgVuTxbUEpr7C7ripg3XE9VFUID0KYPWsYc60CxQLjg/VOPLR3kgbcS+7WYl8a5mlCzZdg0yzwLFRoaeCEUOyokbi0Jl31qSOMZ011VXmBHm3Q3lOt/+iF2v2fUtX+BlqFBZEWO96AjiqQa/gHwKbiAwP+3gzguN7LnZdR81KLvvVDLkPtI13j1Qz+UN1ncwySsdKOf+jlTH8BSaEG1LeXS47+vohxGzzRYra2U06oSkqMJ+prWvkgKIIc0TR8twxelPb6RSZbUCjNrUnHQJ84Rrjb6Z1lST+Ffy2/pE9k7sQ+HDaFypGtwAYDGPNG/UvwZ368onZr3jCPrklB4IG6xIel7Vp4YKegxPrQz+nvMOXQzWmN7WAq+yRPiTbBo5hx1SEnCbP6gF/8g410AohWXZSHxqjpN304EEUK9UVMuEZUksxAVQjyZZrGaSZTf4CmIwUSCtECYHJ48dXx3nVQDvMDN313LDhxBgYD555nabTCoYUUp+al8ofAvZnkZAOBFSpjWRnHFXnM/oKXUK4whkuwE2y3c5xnaelv5pSovMvWuwUvkHkBpIt9X+EhnT4Zo1SBo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261102130727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UUkkVBNJQH17P5CCCV7dIklftNy3dloI0dMVaS/UyDW5ccEH507LtVmCWfqH?=
 =?us-ascii?Q?/YVqjXt3tx7cELen+bDhBlCI2VjIEqUxJebhnl1pxRnMBTBEY7zB5vX9jEv0?=
 =?us-ascii?Q?Qc8PGLT4OdBGr+IIb5+ghFUL2OhnQ6+cFbUcOJUOasW5zbvSGZ8pU+22JgS1?=
 =?us-ascii?Q?wcjfjFQfly71BoPUa0hdr/23R+Qa1xCrQcz2Pu8Itpk7x3Ms0U12nCSjTjH5?=
 =?us-ascii?Q?zaf0xhSLg13zLJAAy/yAil9f+/KD+Qk1K0HoVSGysmWwura0yV1Ql+K5BjXy?=
 =?us-ascii?Q?goV0WrmsXQoofUH5r3bG/61P071k+gLxDfoXuIFO9rRZBoyxsVVymul2jDDB?=
 =?us-ascii?Q?w/bEYeVicfLNIuSdOe5lwxE/NG7pkZx9Otu1UlzgcPyV5DZDtJkiFDdKy/or?=
 =?us-ascii?Q?ebzJ9ox2TAHsn9/XWDmuAH+J6XCT/Km6Us9+QbttS4UVcI1n9MDnJEYuUqOR?=
 =?us-ascii?Q?igXeOnyPtqWQDTG+8IW8WJIGPhLXYp9sIQa6fStqTEPp9tkbTnwnPFTPKUH7?=
 =?us-ascii?Q?18AETRZcTUWDWKjUoUvueKRqtcz+tRjUYSYK3Ega3DYZrFi1sYVE4GA0L4rm?=
 =?us-ascii?Q?7Cvv96++X7O/tEoOD29CeqGabGwolR/DgqZsOWQr0HImoz7S/0DMmH6xydbN?=
 =?us-ascii?Q?568LDaC34BVgQDViPLk1X2xn8xxZ2zbVv3UNm3/c/1VKvs/OzcSFgMdhcJNu?=
 =?us-ascii?Q?jgtpyU2wcWBPgkHKOQYw49lRM4AsiwWBYDPDdjJPNU2sQEZ4HdvEqz88pgLE?=
 =?us-ascii?Q?JTayVKKSV9j21pPKzzz2qmdi1t3MFdW5VShiP1Dk2DjMvYsDdDDO0TkhNWRn?=
 =?us-ascii?Q?FnfRub+EObwmFxwCGdahSwU5zsa51Mf5wy/NtXrrK/sEkhegMsozgyBhaw34?=
 =?us-ascii?Q?FnExcqzZ+bFxUsw5UBQj2ztu7Teoc7srWztrEja769g09TJMDdKnmplFBt1y?=
 =?us-ascii?Q?+BZlgtI4CGC+5dhkVcKonSlIXxiITf6q7F30cNbn+KCaXBaHg/96gEOaxRpd?=
 =?us-ascii?Q?vVucQtRqUhjj1hFn3hFquTK1v35UXmCNY1u6GI0X+CzgtfaFCffIkGCPPpMH?=
 =?us-ascii?Q?UY4GU54Nji3csbpceD9H2iVazHeuBRkzyG2P2S9jfECCJNpC6OO9dOSWSV3i?=
 =?us-ascii?Q?QY+9GfT3NTXR40gqRr6IJNdPFyw1sXiNMFJul0nfgMLwbEmsaojAU9mwvPSY?=
 =?us-ascii?Q?c7SIGZMSV1IQgmXkWS9tq3Hp4ZNPVLU3i+UlERMZNgMUI+PWcRtiUns6uYJh?=
 =?us-ascii?Q?0+Mg97KYamTSk8nahfpTSq3Piz9y7PR9C+uIlYmh6NMxHug4Cst+ms7z+m+6?=
 =?us-ascii?Q?ljWuBtBRlIaGuYJrZVrdSLqAJHYNi71KVQrEGeR5P7TUWoXNR59JB54VJ6sV?=
 =?us-ascii?Q?LO4WCqi1eq9mF6ap2+ko2nRVDbC32nsaKdUsvaCsKV2XwD/9S/UgMlRcXRkP?=
 =?us-ascii?Q?00kFM8OLVpdSdrQKA2p6xU3ns+y++Jtva59FPC/QWxLpxfZfnsCyFnjhHXcS?=
 =?us-ascii?Q?8h0lbPcIH+qbD8mt/xJeLFo+/RHgsuSfA3ZWVC12oiw/P3wNMcQugKZVe6bl?=
 =?us-ascii?Q?s5IkieIVmeNhZPl1D2xZ3plnxK4+VPAaOjrx9lRmCOglFNUsy3fTiSGdnv8c?=
 =?us-ascii?Q?MfnT/HtACwSwWBYm+0Q8wCpDtqfQlGvWBUb3dCm5VHc9T+BcZMjT6deZ9oF6?=
 =?us-ascii?Q?BxfBoh2V+esuSbDoSAjkDAuNbq95cKplNyEVstO2wVw1FDRUHv0dhKDkWaDF?=
 =?us-ascii?Q?3HIuXGgNIc3LRlgT0w78hTXRu/M9H18=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d979a4a7-7032-4015-a41f-08df5b2becf2
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:20:32.7591
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SpvpkGMfyfNHCJDhYRhw3P+hMCGiM2RpEHFag5CwfXxTjZ7NRL+5A20eZ1NCabFTWPNJXP9kb9gQwLi8c8ag5xiqFP0LyZEw11TAMZ04E89VRb9Wv4rBVBGEn6IXqqBY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB16925

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

snd_soc_card has many list_head.

	struct snd_soc_card {
		...
		struct list_head rtd_list_head;
		struct list_head aux_list_head;
		struct list_head component_list_head;
		struct list_head widget_list_head;
		struct list_head path_list_head;
		struct list_head dapm_list_head;
		struct list_head dapm_dirty_list_head;
		struct list_head unbound_list;
		...
	}

list_head macro uses container_of() which expand a macro.
The "member" here is the list_head name.

	#define list_entry(ptr, type, member) \
=>		container_of(ptr, type, member)

Thus, we need to prepare each list head function to access them.
This patch uses macro to prepare snd_soc_card_{to/from}_memebr()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 18 ++++++++++++++++
 sound/soc/soc-card.c     | 44 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 62 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index c8d0cacbee731..5f31b33dba5ed 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -97,6 +97,24 @@ void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
 struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
 						 struct snd_soc_dai_link *dai_link);
 
+#define SOC_CARD_LIST_DEFINE(member) \
+struct list_head *snd_soc_card_to_##member##_list(struct snd_soc_card *card); \
+struct snd_soc_card *snd_soc_card_from_##member##_list(struct list_head *list)
+
+#define SOC_CARD_LIST_HEAD_DEFINE(member) \
+struct list_head *snd_soc_card_to_##member##_list_head(struct snd_soc_card *card)
+
+/* see with SOC_CARD_LIST_ENTRY() in soc-component.c */
+SOC_CARD_LIST_DEFINE(unbound);
+
+SOC_CARD_LIST_HEAD_DEFINE(rtd);
+SOC_CARD_LIST_HEAD_DEFINE(aux);
+SOC_CARD_LIST_HEAD_DEFINE(component);
+SOC_CARD_LIST_HEAD_DEFINE(widget);
+SOC_CARD_LIST_HEAD_DEFINE(path);
+SOC_CARD_LIST_HEAD_DEFINE(dapm);
+SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
+
 #define for_each_card_prelinks(card, i, link)				\
 	for ((i) = 0;							\
 	     ((i) < (card)->num_links) && ((link) = &(card)->dai_link[i]); \
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 0cffef9c1c7b1..b7dd669151459 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1652,3 +1652,47 @@ int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_fixup_dai_links_platform_name);
+
+#define SOC_CARD_LIST_ENTRY(member)						\
+struct list_head *snd_soc_card_to_##member##_list(struct snd_soc_card *card)	\
+{										\
+	return &card->member##_list;						\
+}										\
+EXPORT_SYMBOL_GPL(snd_soc_card_to_##member##_list);				\
+										\
+struct snd_soc_card *snd_soc_card_from_##member##_list(struct list_head *list)	\
+{										\
+	return list_entry(list, typeof(struct snd_soc_card), member##_list);	\
+}										\
+EXPORT_SYMBOL_GPL(snd_soc_card_from_##member##_list)
+
+#define SOC_CARD_LIST_HEAD_ENTRY(member)					\
+struct list_head *snd_soc_card_to_##member##_list_head(struct snd_soc_card *card)\
+{										\
+	return &card->member##_list_head;					\
+}										\
+EXPORT_SYMBOL_GPL(snd_soc_card_to_##member##_list_head)
+
+/* for git grep */
+/*
+ * snd_soc_card_to_unbound_list()
+ * snd_soc_card_from_unbound_list()
+ */
+SOC_CARD_LIST_ENTRY(unbound);
+
+/*
+ * snd_soc_card_to_rtd_list_head()
+ * snd_soc_card_to_aux_list_head()
+ * snd_soc_card_to_component_list_head()
+ * snd_soc_card_to_widget_list_head()
+ * snd_soc_card_to_path_list_head()
+ * snd_soc_card_to_dapm_list_head()
+ * snd_soc_card_to_dapm_dirty_list_head()
+ */
+SOC_CARD_LIST_HEAD_ENTRY(rtd);
+SOC_CARD_LIST_HEAD_ENTRY(aux);
+SOC_CARD_LIST_HEAD_ENTRY(component);
+SOC_CARD_LIST_HEAD_ENTRY(widget);
+SOC_CARD_LIST_HEAD_ENTRY(path);
+SOC_CARD_LIST_HEAD_ENTRY(dapm);
+SOC_CARD_LIST_HEAD_ENTRY(dapm_dirty);
-- 
2.53.0

