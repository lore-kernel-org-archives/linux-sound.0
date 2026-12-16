Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394885;
	b=44TdgKeOZ5BYpzogkIPMuUQPwtGMHfnxEJGqO/M+EyzcIqHlp/sARchjsYzHUmn63Rr+
	 t1cETugssPeVxog//Zqthsxr6PQNIBdrir8SMhORiM/csCPq9yW5maPvwVjJ34BED2/pp
	 YYkIAHxuG8gQld01nKUZpmFRFS3UyN1azpQQU5CRcD+nRwoROuKSHzBJhxxNr/P2+GcFt
	 jV3QW91Lrx3iuOns052hoBkG6D6bLlHdmR11EemXF0+awo/h2VklssNjpzTJqs96x8n7B
	 EFRXQvX0wUoJTfONHJLGsdh5WNZMRv0FM+thDNzTTRrBqoRM+/gEc2JsM/SiirKdvCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394885;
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
	bh=LBSRGbTIX4pCRyx8eM+ch65aNylEBgiDnKC4iD3fvSA=;
	b=aQjKU7K2RoHm5J7uG3zlpHl2tJkmwZXhCz4UXQNjWQvJrIsVHdmFzbRvWT/ZOsS/kD6I
	 iy8qWXcQ2WSoWR8YJ0BHxY9J13QJ2+jdPOYD8doQeAUDQTioJLDqwOEC3refuUosS7AAr
	 BimtNURxVCHJogBDpBaZC4ZcQ9UyAMf98VhQmWsiUItMmB6IjnoE2h9K+3udZrwAH1GZx
	 BivvBQ/+xRy2ZiKi/Blas/qcmhG5QyO7T5p4/+0vrKzg5sOk3hUROldr7IxsaFjrqV5Og
	 0QJVacT87Ipm70hN9cLjMTuK+IO0cm88NVqXAheov8BAb4ZaMeqH+0l7joey7SeHTJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=THuVNKW6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.65
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011065.outbound.protection.outlook.com [52.101.125.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003BA606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 003BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=THuVNKW6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RUR0PEwBMZ7tmCkB55fdgYxJ+2XFM78CcQ+KSUsCzinRkNyo6IlKEjv0AIxVpZ3PDPSllockO7Cko4F9FNRLUFWr8JF0tKLh9C6R2w4Bi5YFOfG3qQtFbbCQhiLUOOCfexshXyZNcmwAj3G2Wh7xuDeZbiyEhOayyV6jZDlIbg+cCwYtc7v+zRyc7SzVwFcD6Qe6BciJ3istX4hCWQybcO5UdvVvgEnBWLnGcWPxaphww9c4gQvxPQ5tBZpK3QU+Lci+KhrXfdp/3qgBHeL1N5UcuV/tzvTmqepX2ZjhgJwH0d7jGw5GidXR+Uurqae7O+PRTpJueTkYmr/z3WOvPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LBSRGbTIX4pCRyx8eM+ch65aNylEBgiDnKC4iD3fvSA=;
 b=G3h1H4ITFIlJ+V3/h29yVhZm7uXYR+JVQmyVPGkE1ZrRa+t14tHS7PIpW4bXP6bSTjYneJgzbARwtIJla5GfKQsLA9s7q3jOsg0JIUvqkdqO30S8DUutmGT2DTb/xg04i9Nz7hvzvsy6PAcCyagR5lbsn0tqWJzH4scTsuO0cFXVmIDgXycm5dbbdXXK529xfh5/aZG/7ZvPIvHjoic+K7CtbjsKxKgNgqgHyeS9uhRRwq6f1s7j84+UhPXIC9ZH9AoaxJWv+JYN8xfakFbSOcO5kBA+/BpyZUMzJCeNEoLwEBzZngThXg9AGpA8e/AqLn3Gpx/vwcEn1OjYzuwVmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LBSRGbTIX4pCRyx8eM+ch65aNylEBgiDnKC4iD3fvSA=;
 b=THuVNKW6ldjDjiWWSv/vyPPZBlta4SiNpnGBXJnc89lPP5+f9m6B04pDORy/ESRZY4gSC5vIapE300AIXe2dsGaEZoLxzQlANawXLa5IqIrdElWzTnpSTpbChWRYIl9F1bpAHa39jvJABJLNtzs750X8ZscfIoEvdNkDCmLdjXs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:21:23 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:21:23 +0000
Message-ID: <87bj6lzwhp.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 14/26] ASoC: soc-card: add devm_snd_soc_card_[un]register()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:21:23 +0000
X-ClientProxiedBy: TY4PR01CA0022.jpnprd01.prod.outlook.com
 (2603:1096:405:2bf::8) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c68422e0-2d2b-498b-eceb-08df5b2c0b08
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261102123227099003|38350700014|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dhXmY4XyiVPQCuIfI71vLEF5fIt/8w5NpAbkPcj5EElkhjA5I9tCoS1GTC9E0eGTo7AX6sg1GMRoPm/dbCoWhwt22bBjCD8HAGN0lvx6DED6CJ5Lx0eB5Y/D1DC3blfmzH1wJhJmwFpMiWnYNMfNC6pKFWg85Y0v39G7BF+f/dxDlDzfuCnTQe+V+5vm0dtDLvftMOQPPq77jRyapOUlykCQLxQmv4kzMZAnl9OK49TbxyQQvsDY3BCkegSjrNHWGmELNWFFPaC+LioLMZDZXy+2ALX7D9Z72rPzhqIhHKvxAp1HhpFMM5RtCRdYlIGBYydRTVI+R2DqeChd3/4KYcZtlaRzDFqxEP366uESs2dZm4lH3DSYA9+axnrtD94BREBKCyPr+ZHabeC0sG2MsWx+odgafrr0nH9eJkB3HWfR+WmcMLE9yVC25Kwi4lJRsT63Gs2aRzDLG+OqPWbOxHKlDJpNbH5KeXF69NAjZtbJhU46QHcxyLu0yGCIV6dF2oUwUaPHzsdjjqYcljskXXB+7z8i7IC81xxE8KqXKfXjmhCYpE+Caf/CClk2imDp+1++tIS1suZ0Ih0/8c2M3gf/W8IGDRIsx2QiZrJjE3yWI5KtA+bTlYwBzWK18pWqRBcqxeYrak+j1aJP7wi+sE3wdCsXiHibTGFMKGhtaC0PU+6p2kwQ68LZnmsHYUm32scfdpeU6BQJefw/vozxpz8WZAYbnduLvuT267mynR4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(38350700014)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VEU1llY6/8KAqbkuZXkW9jGPCiyAdHcWMysNwbH6fdRLQizY+zn5zvfvlD/G?=
 =?us-ascii?Q?0NNSQMyczm4YGHnSxV9gXCJTBrSU/0qoj2gMDZmfe5M2BC9FT5rjkE50m719?=
 =?us-ascii?Q?qXAQYwp+rJO5NKVPh6yIN2XRnG3TsscxBxqs7eX3Ls5WkF2vt5ZqElmQhDRJ?=
 =?us-ascii?Q?1/XPoyzQyiBLWmeRprN09y4DS/81jXeZf0PGTt8XIRLrMezzo1CrugMVuDpj?=
 =?us-ascii?Q?25vKOITfmDpft0Gw3GcIzlG6nRBecQshTbtgGh27DW0FUn08Ntq7dxsq8vKy?=
 =?us-ascii?Q?ZA4nqXSt8mzZ9iynOZIYwvpZCCQ4DVAiTsgsoSekwrhRBXZ0MMFrMZEzS9V4?=
 =?us-ascii?Q?9Mf7d1D/1cYQbYzG1xD99iME9b18WE4cpAUig5Xf+AVUOgg3AA9O2ov4WCXi?=
 =?us-ascii?Q?bfvoI7oa9vDJm7w6vTrIxJAALnTCdntn3kju4Bqy/3n5B5/0FXjMLumOSduI?=
 =?us-ascii?Q?o4a6+rssHzbt8lOvi7oO8GKja6PVzOLNaRnl1eQ203O999Ef2jHt/JxaeNPz?=
 =?us-ascii?Q?aHjzKjW6sl4KgPS9OGCe6omAK/63WPZR9RaZjhy1stUo6tAQdHUCFGuZCvgc?=
 =?us-ascii?Q?fuq+YBLHthU94YbAzfZYzN3HlMr60ETqbrcesYxKi9rWMSTjhf52eWK4O1XH?=
 =?us-ascii?Q?HvGKjj+e3H8HcVJGXMlh3STwanBLYT6quZyfFZLyCh6CLa2Nb0ON+2sp9ShQ?=
 =?us-ascii?Q?nLDGbB3WPtPT4+81t4lzZG9qsBJFkBpV5HQwOU8XLD6njJYI3juTOWQnOMZX?=
 =?us-ascii?Q?4TFqsTCdNJGSwZuETxdzTNyeXvo48kWb+afN0Q2uD+isOs25olPs6T+XduDj?=
 =?us-ascii?Q?1TyiVwmSQtP+iI1tMn5Cw8S5GOX3j7uFiG8ZU2ubSNRlmtpDiMvZ93ZH7f+o?=
 =?us-ascii?Q?GibK86b2aj0ldn51+AO8JX9oRv+NIIJsyghEl3yQT/F9zAe5GIHLfVRY8ifo?=
 =?us-ascii?Q?d11C5xJrA0OpEJN8zXY0+Tix6A3W7BOamx7/lrMrTXwDLNlWMSgPEBFXbHbR?=
 =?us-ascii?Q?sTvvjnhFo9zgHkJQdoF6vLuUZWsuXff8RdXboCNeroIVuS+H/l5SGQ0kF93y?=
 =?us-ascii?Q?YzWhNEWG4JuBpEYkyr9oySrZXBMO/d+YLgaRqaumlJmV5WQ6f343STflv4aw?=
 =?us-ascii?Q?Obu5VXws6c4SUK5EBXInxIQe1Dwjka5ylncLw7ziMPr2qxFJtxDvmzvWo4ya?=
 =?us-ascii?Q?ocMiyFlKmHbxwDQH22zj5XU412lKdteZ1Q+ZG5H8R2rqZUeAOqT7tOGIgknl?=
 =?us-ascii?Q?F4ENLmIezkf/CU3BMIwmBjGoIJOdZMmFTuJzN02AgONycnz133ZZzpOxu1IT?=
 =?us-ascii?Q?TKSHLhc6IeXWnjYi6Yw4VaHfdd9MHfxPvaNvb+U/3qseJaL1n80NKrdwv47H?=
 =?us-ascii?Q?6n0O5XdlEPVTRL1JIEtVRROQuwHPQLCkGGoKiPiN449OwvCE/9af/8AdZuZM?=
 =?us-ascii?Q?NP784BcgWurAha3SQ4x3gRy5ZfKRw3MF8uk+3DUfY0B28/apr+1ni0NGXINi?=
 =?us-ascii?Q?E//5fmVExQw/Qq65GPM5H1wri3kjYTye8fYswjlAzPto/A04j5/a40NpwgBz?=
 =?us-ascii?Q?8Vsv7BknrKN95PCWF7fpQgUz2EslFqd+49quQbhUwYOScfpHLIs1GzD5QcJo?=
 =?us-ascii?Q?ww55nDVhvCOZEyABW2darkdQC8N88KH2mjwMDqkw8Rla4GgV7IbSmmzT6GJt?=
 =?us-ascii?Q?XYKGVEbs2Vmo8JSwTxOPw+2rVC8IksyfNoEbXoWun7hXo0D5hbP6vHx0pYhc?=
 =?us-ascii?Q?gl5pv5gYfG6kHrkBvX0irL6Zd+vIyoNAnT/V1dp3wghUF6v/7T3L?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c68422e0-2d2b-498b-eceb-08df5b2c0b08
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:21:23.2449
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /w/lvy1jLSa985+/dXHPj3N+so+QTrW6bDTz8whuO931gKi+x5PWxxY3hwu20dPYDvG3oscCL2xHPTwN/VYiTi24sZ4cwHui+Sv0mjG8b1kNNtVA97+tWRNr0dWuyMBj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Component/DAI has driver, but Card doesn't. We uses Card driver
when register it in new style. Adds new devm_snd_soc_card_[un]register().

Because we will confilict old/new devm_snd_soc_register_card(),
it uses devm_snd_soc_register_card2() for now. It will be replaced.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  6 +++++-
 sound/soc/soc-card.c     | 22 ++++++++++++++++++++++
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 03fea7a01d3b9..7608cc2c10c8c 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -100,8 +100,10 @@ struct snd_soc_card *snd_soc_card_alloc(struct device *dev);
 int snd_soc_card_register(struct snd_soc_card *card, struct snd_soc_card_driver *driver);
 /* RENAME ME */
 int snd_soc_register_card2(struct device *dev, struct snd_soc_card_driver *driver);
+int devm_snd_soc_card_register(struct snd_soc_card *card, struct snd_soc_card_driver *driver);
+/* RENAME ME */
+int devm_snd_soc_register_card2(struct device *dev, struct snd_soc_card_driver *driver);
 void snd_soc_card_unregister(struct snd_soc_card *card);
-int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
 
 int snd_soc_card_add_controls(struct snd_soc_card *soc_card,
 			      const struct snd_kcontrol_new *controls, int num_controls);
@@ -254,4 +256,6 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 #define snd_soc_card_get_drvdata	snd_soc_card_to_priv
 #define snd_soc_get_pcm_runtime		snd_soc_card_to_rtd
 
+int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
+
 #endif /* __SOC_CARD_H */
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 7160e3b0151a2..8739d026ed67d 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1463,6 +1463,7 @@ void snd_soc_card_unregister(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_unregister);
 
+/* REMOVE ME */
 /**
  * devm_snd_soc_register_card - resource managed card registration
  * @dev: Device used to manage card
@@ -1478,6 +1479,27 @@ int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(devm_snd_soc_register_card);
 
+int devm_snd_soc_card_register(struct snd_soc_card *card, struct snd_soc_card_driver *driver)
+{
+	card->devres_dev = card->dev;
+	return snd_soc_card_register(card, driver);
+}
+EXPORT_SYMBOL_GPL(devm_snd_soc_card_register);
+
+int devm_snd_soc_register_card2(struct device *dev, struct snd_soc_card_driver *driver)
+{
+	struct snd_soc_card *card;
+
+	card = snd_soc_card_alloc(dev);
+	if (!card)
+		return -ENOMEM;
+
+	snd_soc_card_set_name(card, driver->default_name);
+
+	return devm_snd_soc_card_register(card, driver);
+}
+EXPORT_SYMBOL_GPL(devm_snd_soc_register_card2);
+
 static const struct snd_soc_dapm_widget simple_widgets[] = {
 	SND_SOC_DAPM_MIC("Microphone", NULL),
 	SND_SOC_DAPM_LINE("Line", NULL),
-- 
2.53.0

