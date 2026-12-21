Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813300;
	b=VxmrVfDAw7KNxWctpvrH/8PCzbIrYWlyrcYol0vwxeiAKYAKe++1J1PcS3pTFvTZnbBm
	 bfm+O5VPPg9OB1W+yFvI1X0Vzb/i2xMAoBDiYde9fHXX85VNgfbxjZZy9chcoh6ynvbkt
	 fICsB/Ea0o73Lh1WSDpK7p9wUpCJYVt+pzbVORFrkMCGJAHggjTycJ+7IsZ6yqfLJRO2q
	 AzRT101RLYrMFsPQ06ul1FezF+RHzPtw8LAccWxL6v+ULWmasKW6HfVBfNlpZBZA5A7AO
	 P2b2p3KGGU/J30qvms7dNDwh5lGdE1Wx7GJc+Om7kBtzImHPHFY1U+uAVnl+fMlK8wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813300;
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
	bh=UIKIH/k6BhYg4fRQUQPsMggMFUW9FoE9CxaPk0ZTYvg=;
	b=D3vrIf35nHhoZG3DxOojBdBeYPt+IdkyftXE0HCVW7dHnf4bPfTI2xgnfgTX5mfHeJ0S
	 AQge2BFdg8Gj3EJzXVM7OAXLjFd7imaIPIi3OyQkbBFwwfgmfHXqXo0pf5iCIzIxh7WmU
	 sB+gcw9klmw52umpMJNeaXDAT5FQPCAJyut9g30EGQXG5RcGt15ZJWvGzDytPJTz/fO8l
	 J91j0asNFseUO3mvLCMUw4MgYOUPvp5pNu2OxJdbt3BMkwPw+sgH/0kQG6M4gkYFBlZpI
	 z2EN4nyWm4h4QC4OdslYdIWoQXhRdEIlpECzIRmz08+laiebt34xZ68AmR8d4qAA6Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=eYUxnybu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.15
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011015.outbound.protection.outlook.com [40.107.74.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC5960A2612
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC5960A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=eYUxnybu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wLcB65iDWFh/OFPlfgyykF6j8ytXqgsqqJgqrkvoHAm3K5ytIrw6oSBuRshHz2VTSnyZ2EqW07ChDmfVcdqqjG/xShkjZf3PELd02uuPMNDepTx9ECq8SoKwnaXVPoeCbJimaz4OoCr3H+iaxjbt+hsvEy7fCKzkhiWFWZUQX2Q+7elJRK+anjijTE9WfJwZjHxJkv2V6YDHDZSqn1ztJ6AaoZScTNyn3vN4MfvIy2I01T16ZG2d5Eh8OYE9cPkCgBNJwGaoVTtLiUAalX5h0hUYaPcHJpnvMd4jj6+e5+AWMpxRUPdObCdiFwACR/yfZgfa6ZmdaHKUnDQj7m5bZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UIKIH/k6BhYg4fRQUQPsMggMFUW9FoE9CxaPk0ZTYvg=;
 b=RtgiqU64v5AefboAbaw/WmU650c828+z4duFBVzO7xBGjv50UsPEFHqL1FnA/cg3WPsNCjtzXRhBKoXFPDdrY6tqAIKbVGQDlQoQxFVJxm+01lrg2W/YlxYpRYI1UujtV/CLgYQYq3Z6QE90yiF0BL0/480TGwo6hDFBbyG6+c/ZGQwp7BDfn3AcWuGzdTH5+ERICESBeEeCIjFXIUCwNoXAF6EduchrtR2I7NSxCopZG69jwltTTIZc+jbpbO/3ydUiynXMnD1qpQo4jFEZLfXv7BasnK1ET2StmPMDa6+wzezehgq0L/5vfbUH0mTN5qf6mWWkuRUpshVlHZJjqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UIKIH/k6BhYg4fRQUQPsMggMFUW9FoE9CxaPk0ZTYvg=;
 b=eYUxnybuD6Owwf02wGI1j28c26+lmR3LZ6DcJ4yhtbAkJ/35fiQKRllH5GiKYw2x+6rzWiK4cVPVeYD82j0cjcn10R7xYRhqNsSpoZYyyJzD3xR7klm/NLSCsNJrhZEhCriWI+5Rcwvp2taSaMHzmGdkW2Xoqk8hrsehgWPfKOs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB18099.jpnprd01.prod.outlook.com
 (2603:1096:604:4aa::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 00:34:57 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:57 +0000
Message-ID: <87cxqvbhe6.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 16/26] ASoC: soc-card: add snd_soc_card_driver_of_parse_simple_widgets()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:34:57 +0000
X-ClientProxiedBy: TYWPR01CA0002.jpnprd01.prod.outlook.com
 (2603:1096:400:a9::7) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS9PR01MB18099:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ec4475c-763b-490c-68e9-08df5efa3d78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|18002099003|22082099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261102130727099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	czhVMOdJtmceHV8l3YtW13HNAVkz05oXpOllUqu/sOmO3jy8pG+QBS+3iRtXbqzZqEWDybE+fhv2+3S9Anu0gsCiYlxk7g9nxU/K9u2DXBU4Vktp9HyLPwLYG+R8Asyf/rNgRsDMINBIr7JrkASxrsnrpRLuSBCkW/ragWJPBOImAzu3Go6eQ/yZvT8zWUIwshTI5QJTw4H92W5gqF+2lJ7c7/iZ194S847dA0kWt8z0QFdjNR0c55zUoacRLTO7ccB9f/QqShi9t1WIkk/Ah2cRC32tF+Ks7EJViutnwY1xL07N9hr4PwDSyEKxbbSri5ZHuUoiuseAeGWxcqblAx8Ihys2q0HJkXzw0ZXDu72CQsMMxXNhiYsYxhQOIMRq8dNYBprKaVSABKWQekSn29jVK2zLwdlTuJ6mt7ccSpqKfUEH4zgSdlSloTTTtJPUdNgdEz41z7nBnXVhXWaieIxgVQPNs5T0CWS+pYHoY9UuWWvy0tOR9aJ3SA8tWyhBFb5dk9bBMHqL6Bm2n65Ya11NytkSveEf73toKb73emnCfNF2/zHijo79wPIQJM7tVmQcYgGz9sTBurYdqDWmtbpt5578vHLcn4YRNQree2vRYaho7jSMeFWz1wYSJNNlogBcM3WRJasWgmRf4DJMF1cP5A6/L8GUbNc64ND0z7s9LpKklXH62HcumM9oVlGyz+79s4L9G1GBGspGIApRWkZBPEgEJ6NDcsH1FqULxgw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wIp7SOmwluV5RNkaMz09pqMTLsubp8RtB7iQlZTDyrVxdwCEeAGTffPwRgsX?=
 =?us-ascii?Q?W7lW9HE+RWfL0sX4ZOtO2Bsr/ta+FCuMvOXqyONgj1sJQlenxxVbNpNGPa4D?=
 =?us-ascii?Q?rF2aUj5rdpo3X48vefCbC3fIiPqWt13xV61dHq6aezGEaxsJXR8o28ZZh3Cd?=
 =?us-ascii?Q?xF4wSRCeRtETkBtUMNWdAuIvFQNQCOBc7IkZkTauuNwK4eUoUPisEAcjaaj4?=
 =?us-ascii?Q?ceskZ0DynXqazJcoVIFoktdsUnMm6W02sEhLwloUINSylb48jHB63P8BmU10?=
 =?us-ascii?Q?ER2vUM+cvaez5jN0gRWMEbGY8Xyt5RCHgwYg7pqIdya4gaZhvw0o0yBoRnDd?=
 =?us-ascii?Q?bvISehn/gtTubPuZ9ObCWcYaVNMb3clu63L+lNO4wEp/CPlP0woG0Ha86uxC?=
 =?us-ascii?Q?ZVN5cYRohfM7HX5FG4mkeaCTdjtbP2OMqBAEecJB0S4vNTL813n0tBz0cvns?=
 =?us-ascii?Q?ab+xeFFlbMVjBkCjJsQyYCExcdjhmqAMfAT9UUhgI4V4yvMxWynQkDdftD+N?=
 =?us-ascii?Q?6t22Fns5nrTQo4vjkkOpeyw44CWaqC154nv3YQblgmu3p9U9tOO3cr3riMxF?=
 =?us-ascii?Q?/R/qwFRvVIPu6GhnbK0UvNi+75xGkmk3pp/MRBdtD6vYf1Zo70gBu1vOWoiq?=
 =?us-ascii?Q?HKAhwOmX/G9Y1xgFLUDL8K+9c2Ftvx2DeGf2xguifBXzojOopGnoUcYda3Av?=
 =?us-ascii?Q?9LiEhEnPVLuX3gMNASjwIhWoClAH/coW0PDqvsteI5VQHTvxg/5e7pOJo3bL?=
 =?us-ascii?Q?khY4JYyXRQ2Y46QqI/S/zD7OGM6W3S0YDQpO1/LTD0enYQJUPOnfF/92BCNe?=
 =?us-ascii?Q?RzLaiuFz8H1nFsMl8iqXoxANceJbEiLn1HYXNzWOLdeKLFlD9akrOP7N9mJh?=
 =?us-ascii?Q?uAPpE2+BDguo9q7xBqEHrdnueG1YQczkyceA9Xi6foA+rGrSGbPqFyLzoou7?=
 =?us-ascii?Q?UpPBcdfwq7yFluh3AnhlfdIDsxkaJ5ERYPWZkLFw3jwhpeNzuk9A29mLxSX0?=
 =?us-ascii?Q?kvFYU1KMz03qbrXC1KQsh3xcn6gZFS/RTEAtr5nvHf8vMhG3W5lRO6V1QiiJ?=
 =?us-ascii?Q?VbAYqHBDnlPSvGPiBVdVOO+U1LGfIKmvYyz0Mq9dqBwiH+IL2v73FeGRi4Qg?=
 =?us-ascii?Q?N3HBi4MjlbtNHiMeWudpoPM2vMYjELnZf/YG+KMWffrPFJVFdcINW2wCkNjm?=
 =?us-ascii?Q?GdyNEtWNwq//RnPw4ddsCm/oyckr0k0Dfb3f8GKTmxRDSBM5y2DQq4d1NROZ?=
 =?us-ascii?Q?jm5aPtdMLuTqd3fO3mVZa7uwV+WQ4uJfoqYvszOFsbJsPBKTlUXLSVI73+y1?=
 =?us-ascii?Q?EfbQWunPyMhTZidGsM4V5fEUgaF8yj3FhYWSNPu8mZwV345JtPJdk580KUgi?=
 =?us-ascii?Q?9oLoUxnZg1qoo2gZjrwiliUDPskdp6a87crkMM9cM16gCaNAirByOA2zUmbG?=
 =?us-ascii?Q?i4SIh4oEPPSsjIKdOH1njozCegXSaLQqw2Rl7gHDo81RlME9AQpvib92EFk8?=
 =?us-ascii?Q?aeNq6JzPSGpEpRTavwp4o+zagA9t1tNe77/mQPdF2dfcYgpTzaisJMrmxtYU?=
 =?us-ascii?Q?CHW98rw3UDl8m+iDM/B/naLpP6+UO74Etf59SOlNFCYjtodXfUQowf06AIHE?=
 =?us-ascii?Q?nvoKx4tXNXH6hiG0++twoDzb18tNk6Ay0dRKhDoH2oEZQNtuNiga5GBgzYjA?=
 =?us-ascii?Q?fXktsRj/FFc0C/bdkRdHLJpPuVAtD0AjfC9MaNcMz9jItyMNMpLGGNveBHA3?=
 =?us-ascii?Q?6pFDiQ1+HFWQnjjr5M5C21BN6J2mjIcE8yoaSqGYiq877C4GyT/9?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ec4475c-763b-490c-68e9-08df5efa3d78
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:57.7222
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DRYT1jI/Y8IjxJxedr2jMfj1+U56zx20Tfr376twrMbsfiA1RrxI96zkogfiJ7V0Z+XYBCqPvZcUHOhEwh0j5MmE1Hn9gLXIybBIhfj63SZDJ2FFHWfFGMxwVqVoa5jM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB18099

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

soc-card already have (A) for Card, but card->xxx will be removed.
make same function for Card driver (B). (A) will be removed when
all drivers were switched to (B).

(A)	snd_soc_card_of_parse_simple_widgets()
(B)     snd_soc_card_driver_of_parse_simple_widgets()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  6 +++-
 sound/soc/soc-card.c     | 73 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 78 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 469f143154dfe..d8a4413b09eae 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -140,7 +140,6 @@ int snd_soc_card_add_dai_link(struct snd_soc_card *card,
 void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
-int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
@@ -150,6 +149,10 @@ int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, cons
 int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
 					       const char *platform_name);
 
+int snd_soc_card_driver_of_parse_simple_widgets(struct device *dev,
+						struct snd_soc_card_driver *card_driver,
+						const char *propname);
+
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
 			       unsigned short vendor,
@@ -258,5 +261,6 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 #define snd_soc_get_pcm_runtime		snd_soc_card_to_rtd
 
 int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
+int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
 
 #endif /* __SOC_CARD_H */
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index e3d09c62309d4..0d706bdee47bb 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1549,6 +1549,79 @@ static const struct snd_soc_dapm_widget simple_widgets[] = {
 	SND_SOC_DAPM_SPK("Speaker", NULL),
 };
 
+int snd_soc_card_driver_of_parse_simple_widgets(struct device *dev,
+						struct snd_soc_card_driver *card_driver,
+						const char *propname)
+{
+	struct device_node *np = dev->of_node;
+	struct snd_soc_dapm_widget *widgets;
+	const char *template, *wname;
+	int i, j, num_widgets;
+
+	num_widgets = of_property_count_strings(np, propname);
+	if (num_widgets < 0) {
+		dev_err(dev, "ASoC: Property '%s' does not exist\n",	propname);
+		return -EINVAL;
+	}
+	if (!num_widgets) {
+		dev_err(dev, "ASoC: Property '%s's length is zero\n", propname);
+		return -EINVAL;
+	}
+	if (num_widgets & 1) {
+		dev_err(dev, "ASoC: Property '%s' length is not even\n", propname);
+		return -EINVAL;
+	}
+
+	num_widgets /= 2;
+
+	widgets = devm_kzalloc_objs(dev, *widgets, num_widgets);
+	if (!widgets) {
+		dev_err(dev, "ASoC: Could not allocate memory for widgets\n");
+		return -ENOMEM;
+	}
+
+	for (i = 0; i < num_widgets; i++) {
+		int ret = of_property_read_string_index(np, propname,
+							2 * i, &template);
+		if (ret) {
+			dev_err(dev, "ASoC: Property '%s' index %d read error:%d\n",
+				propname, 2 * i, ret);
+			return -EINVAL;
+		}
+
+		for (j = 0; j < ARRAY_SIZE(simple_widgets); j++) {
+			if (!strncmp(template, simple_widgets[j].name,
+				     strlen(simple_widgets[j].name))) {
+				widgets[i] = simple_widgets[j];
+				break;
+			}
+		}
+
+		if (j >= ARRAY_SIZE(simple_widgets)) {
+			dev_err(dev, "ASoC: DAPM widget '%s' is not supported\n", template);
+			return -EINVAL;
+		}
+
+		ret = of_property_read_string_index(np, propname,
+						    (2 * i) + 1,
+						    &wname);
+		if (ret) {
+			dev_err(dev, "ASoC: Property '%s' index %d read error:%d\n",
+				propname, (2 * i) + 1, ret);
+			return -EINVAL;
+		}
+
+		widgets[i].name = wname;
+	}
+
+	card_driver->of_dapm_widgets		= widgets;
+	card_driver->num_of_dapm_widgets	= num_widgets;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_simple_widgets);
+
+/* REMOVE ME */
 int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname)
 {
 	struct device_node *np = card->dev->of_node;
-- 
2.53.0

