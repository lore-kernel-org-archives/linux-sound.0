Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394878;
	b=ZHBexyq8904Raxjy8F7RWEJcanam27DOXz2dIQCZMaWSLcgQINPFFGc7DjDm3Z6CH0ye
	 LsxWTql6F96L+S92xNe9RTLxJm/pyQjfXv+Tb4dZlbLN6e7LVILzFNuy03mKgbi/nQhUa
	 lHOmYKJp7B2jj0yIMKW3ZGAp2BsaNAXV8xfB4zi/M62qKsCi/y2U3W+1AUpYLt1caR7m8
	 JDSyO849nNFPgK6T0AdYfvruLyxRoxw/dTU5N8g3zoasc95vk5blnR8T/kpXa7qFKA26m
	 VCuFYluYz/XKJ5QP6D7kfzz5SABCFD1QmesKG4abvshJP6XKdEmqRtBlX+4ZF0/aiNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394878;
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
	bh=XhJkmexZkExd4Kc6edKSu0DY1w69wotPIA1TLVs56xk=;
	b=vRVV6AYblSCrNjGZEDEoeo8UmI0i+pXCmeCgE01p5Oz9yu4ALzqY061JwNW19gikkVDO
	 M7qBVnPyI5K+JInmpu2oGA0eUXtz5V8iim4qykcTsd8xZnbuTV4gECz11106BZHah1I+i
	 nLotkxS+MkyiGAq+AVqRznXVBpWXO9SSj7uKqMAiwTTMhP1hEJ8h0pxomr1bP3val7Ln2
	 PhMtfz60TX888eKCTaO6VB10IWrgJYqlaezGp+VzrUNz/EEOqvS1IZU+iWJVrz90vi81w
	 eMkT6B1QrUERWhk0dbXQz2DcrYEqG3Hvxy5bbrTvQ5i8EnhfYGlMNCEthtIdghQ01+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=PRJO2Y8U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.6
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010006.outbound.protection.outlook.com [52.101.229.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240B9606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=PRJO2Y8U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IJ5H2t0BkLvMmQadUBPjlWaenCAlEau5fCNND4XD9l19wXkTRhlbxJAj7n/jYNM0t4M3YRi0Xw1LE8nZolmVRHwiBdyRsPVFrRdScyir64tdR0N3uf6ZXiyoULmd+ybk9pNtFYtfSPHoF33ot6C624piOG9ws60WQ2nSoJohtzBv1jovPBOq+pBFm/tgMF6WBr8A8xxhfYsHJiNifObJliVfM+FusOlAXvxGryFyivRkVF+m+iJHyI6Es3GlzM5m2Dl+XH7EcfyZM6FCouvaB6EcYcg1dmH1aiFA4RkzTkkAPP2o2frMNhHcZ8Da3UOLq2bAvNI3fQXtNjMOMmKsww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XhJkmexZkExd4Kc6edKSu0DY1w69wotPIA1TLVs56xk=;
 b=xQxSpHygs3Zz0sPfnvKdi32z8s9Yd30WG+48itQd9HSFWTdsdgaK8vrDSn3fHXjLDw/geGG2FHNw610II5LQgZFeH5EURxYLM4F1zQkr90ZifsBL3cgoTDVYuj5SUlMgy30NoGIneaydeowgQl8NtmQzVCB6rrNlICkwszmobE7nb7YAJZd9HXep70x9K09SPOaUtwZ0oftDcCxbWeXfgnpAS+Di8DuqtjmSuqg3dv2sHeD6msvtrdbwCkNEmeBMMfLCSK1YH5BBB87nAWYAHuv6Daz+THLxmRMFXtOYO91MvCTCHjuqzepzJGwkoj3S21ukNzRZjNGO5U0bNEArHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XhJkmexZkExd4Kc6edKSu0DY1w69wotPIA1TLVs56xk=;
 b=PRJO2Y8UerVBqcuI2TnxWuBE5fwVzkK3XPJ0AmqgRDTonXRs+vyi0VKQmBvCQahNzca/GymiIh0hm5PFY2imZ8Yl+KGemSC1+UOtXk7LGbPx3XPOeOz0v0pljYg4N35smyX64dS9GdeaCWCbDJXygD5uHTxE2TLaYd4PtevlfOw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:21:16 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:21:16 +0000
Message-ID: <87ecbhzwhw.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 12/26] ASoC: soc-card: add struct snd_soc_card_alloc()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:21:15 +0000
X-ClientProxiedBy: TY4PR01CA0025.jpnprd01.prod.outlook.com
 (2603:1096:405:2bf::13) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 4f2ae13b-6cb2-46dc-20ff-08df5b2c06ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026121527099003|261021123027099003|261102123227099003|38350700014|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	5vjFwGgnV+jXpGyFs+aE7N4vQr3O4qAOkTXbalMYn1Wydr/QLYIp9KYmXsy2+VdsW3Rs6+IlIQEfO+wkPfPHUdehPvWaqpZhhuO2tBRKjPMMBgubPIkAhU2wnEipzqS9lght/O5H+tk7NsMYJxkPMWI8/v7P1yHKDYMaJArhNxAzdjkq39JXYLRPYQZhyS31Qr6a+/RvxlIXN0XCQofymauTzb2DqpBiRUflVplbE4vdjeKblXMlniCXqqHBR8E1BmlpEY3MXYIrJR93z/EK6ss8ax1onbTTRrNBdWx3+cxhueBPxoCvq7F1wDaEQiD7Dc/aH48vL93080uj2LlGmXSK0iROQZggn6n8uYhnm/EJ4/z0yITNumAM5hUuZxDefauKISuCW+8EUxfDqR+wZ//ozstZ6McwDDtTMaW7kibk1WxlCYSXuVstzoXa7r+M3MNXepfNhCsktKjSu/qNs46yGou/Xrh+gyvBBC4TUwzZlyOE7QsobleS6KWcnc22dm9UPE9JBZWI6DxsHjEAi6cYPlFG/WFaWy/wUWwn+OYNvaBzXNnzGQUXvwP2thuvD5L2v2NIJX7VUVHIPGR5JiXJPyHDr8jQBBERBT0cNmB5OTV4Y1YpEwGqVuf9vwvuUlSPKkrVUarduj/ewn5JGJKzfbHzZhvCB0fGbSU1CXX0yVuPoJs2R1R4gk2q5U5MJde819z+DNZLh1mbVFEsyAqc0YZgN9gm3TE6rvuXBek=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261021123027099003)(261102123227099003)(38350700014)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2ae4Sxt5UblGmeTMDvULCmGMs2DXbhHgiRgRUgnYLMg6w51icZJL1bpKBKSu?=
 =?us-ascii?Q?U4jBtA2iD9iF84jVqkz4LS79U6dQCW17YgJ2nc6A2U4aGYkfQsKe3LoIZbMX?=
 =?us-ascii?Q?D3VstMcCZ1GoAWP0Cq+dVjV4rQYSxx5FXl7Bx1d6dsiYQ7foBoM0ozhsfCnM?=
 =?us-ascii?Q?HZNR1/J0R8izJSAcq8nnDWn2npHpHwfeUOxBgDSlyw0OGqFD5/MblU9745sk?=
 =?us-ascii?Q?a0SLtmamQnOZSVvOl5dEsnA307eUNUsgkC2SjL55aFxZe7flQhxmuzyyHLhS?=
 =?us-ascii?Q?S5lZgvgSxmpWuRU7i4uJIlcsxAlY1M5+3unhfkco6JX3qNcpAQPn3vdYUMVr?=
 =?us-ascii?Q?E+TuxMwCB28UTC3EldG5VVZzjC1fINk8W/0/8Gt61JLycDsT3vPan/aykOwP?=
 =?us-ascii?Q?dA+LUPMsEaRNgPyAjFGyU5ha0+/nQn5hx4t0DLqcKPu6rexLj8hgHLvLBLQA?=
 =?us-ascii?Q?bBUocCBKGCNY86+afSsUfBxUGqrc61LY0dSneTA2ewHbZcO9PE232JDQguxw?=
 =?us-ascii?Q?BfHyg79r7Y920AN3QYnOzVizCMOlFNNkef/gDKDj+Xpub1CepB6B2HmjzcCm?=
 =?us-ascii?Q?9FVNBzfAkKhZAxLLIFOyrAqPn8Z7ONAvI6cTq2NNr6OTHf4kfdU315NyCbK5?=
 =?us-ascii?Q?ZNEN6umTTpQH22XolbWP7OAYzZU610L6qgvM5SMOPS3U2i2YPhj8yc6ipXZB?=
 =?us-ascii?Q?dVmr4ligN3CRxDe1bNHIpOoOys0AYX5Vci9hJ+p+bGbwv9cxbxO4Efg2+O3E?=
 =?us-ascii?Q?h0wDK+geREIqrNau7bja8WYZq9iQcX+YuywaONApDJcsEI/4vzvvK0w/R4EB?=
 =?us-ascii?Q?aH6eKz/lukkBcAfMYMyDodamm9jh01Il0lEBWwKHnlNHukklJaTcaDSzbDTX?=
 =?us-ascii?Q?6rzRshGeX8+LvIOgB0cAvtYZTYf7dNMpTgLw5YEP0XIN2ujSnTZNQQ2REVM7?=
 =?us-ascii?Q?vpBvXENJIf1Vfn82k57HiDAIB/s+o+pD4VhZNTtTldsXNRCoPh69GSGJ+LTA?=
 =?us-ascii?Q?Nxm5+uo9Hxcq+eZKU1na2H3UeLuwCfWoozAy8h9QHIqGcOJxbDyzvjNRGHmo?=
 =?us-ascii?Q?OgAfp+LEtiYKgI9x8xJ/1NjMYK/CJnzBiZDFDBhdo/2LMla4CokNEl2ZXFYj?=
 =?us-ascii?Q?WYTc44GMuKULwcN6N46Xrhhduta7Y+OtkxEdTCY2JHdXPXpfrkNgeppwdvnl?=
 =?us-ascii?Q?1t/H6gSoFSnFzBsliV6aBsV8PHYvM3C6t1mZSHsO7Cb80ciWKLFLN9tCurmO?=
 =?us-ascii?Q?zcPPIYrnlLmWBKxXHzV9KQ79dnOjxA/XYgjUIw1QDlqd7R6rEzhSIIFX8u+T?=
 =?us-ascii?Q?VUE/deA7wiZaOLY1Ir2OqaWaiSBAYs4f7jZwwG5xon1XzaYcpBaXUMo1l4yu?=
 =?us-ascii?Q?9QU0+4u9ooEGdEzU9/bgo2M0mqz5dAHNSFJW5LpV4mf5hAdv+z+r167Q5WkL?=
 =?us-ascii?Q?ArI71db+KJiIJ6G/UK381bQGvBoSkuol6E9x8rZsuFAWxkB9Tibf09NkP/bY?=
 =?us-ascii?Q?Px5ap6g2hAUs+47WVgIkOJluO1d5hwiJ/b4ibYYLEQriB5E6nglbwyUhRAef?=
 =?us-ascii?Q?KiJpnnKtDL9h2poAXbGiVxI/D/L3BIrLkZwf6pXvAIoID/UlxYVWnv427sjf?=
 =?us-ascii?Q?X6Z92skCP4cQlziA6/s1CKwggUmj9J6CqKvcwwUUNHYGbL2h/NLLeYYsyGWN?=
 =?us-ascii?Q?FTSx4ljW+wGl67L4Xmv/6vyLqYwnXhB0Ej9d4m+3CSBLCs9lmQ1oQwD+MW/q?=
 =?us-ascii?Q?rWj/fJyznIzyVuncjx7FJMZyTENmIuGwp6jlf3T0ISK8/g5ELkIT?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f2ae13b-6cb2-46dc-20ff-08df5b2c06ba
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:21:16.0120
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j9YAmL7dfVWeLeaZu/9e+TPnxUg6lv2aWZ302FG2GX5wQrbMWvoWDwCLVIdtgVA6taVpbThpcSUj5+OpxPdo77qO3R3lhWxGU+KcnUm7Bpg0x/bjpcR2KTh6gHwmb4CI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, then, we will can't alloc
it. Adds snd_soc_card_alloc() to alloc it.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  1 +
 sound/soc/soc-card.c     | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 6cb4317db146f..4f20a0452b4ca 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -93,6 +93,7 @@ void snd_soc_card_set_long_name(struct snd_soc_card *card, const char *long_name
 void snd_soc_card_set_components(struct snd_soc_card *card, const char *components);
 void snd_soc_card_set_topology_shortname(struct snd_soc_card *card, const char *topology_shortname);
 
+struct snd_soc_card *snd_soc_card_alloc(struct device *dev);
 int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
 
 int snd_soc_card_add_controls(struct snd_soc_card *soc_card,
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 0d82e176465ac..074ad16f127cd 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1339,6 +1339,20 @@ void snd_soc_card_flush_all_delayed_work(struct snd_soc_card *card)
 		flush_delayed_work(&rtd->delayed_work);
 }
 
+struct snd_soc_card *snd_soc_card_alloc(struct device *dev)
+{
+	struct snd_soc_card *card;
+
+	card = devm_kzalloc(dev, sizeof(*card), GFP_KERNEL);
+	if (!card)
+		return NULL;
+
+	card->dev	= dev;
+
+	return card;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_alloc);
+
 /**
  * snd_soc_register_card - Register a card with the ASoC core
  *
-- 
2.53.0

