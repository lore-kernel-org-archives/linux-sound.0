Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880787;
	b=ltmTU2JIy7Pkad3MPsKZCQPGNRyFvic6gaI4uaa8HOSpDmiS/JNHkIOMBUi2ttGDvx4h
	 OOgWkjqyMa3znTqKSnPA4tYL083Hki+/dCgRHmtr54OoftJfwWuBVtvzE/+oUwGlcxKtI
	 JxbW7iaRqMrj1usHQdU3115PyqlS6gWWUzCteo/991Q/wAYkj+LySBA/UNluyGwFDFP7m
	 N6t4cqa3aiJ5YN0Z582x8P9VraTDEjAHutQZFYX5fsmA6+ZwV/MetpSWQ8jRsALWsPSlG
	 vMnbQ4o278GEmbqw82FCloV5jADYjMC5hOwEzcqfX6bFvNwIvfUvC9ZmxKdZNMLL29Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880787;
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
	bh=wxd3QV+5KAhsheJwXb+X6qtVgBfecXZz4nkCxhOunu4=;
	b=Jy4Cy2eFhRPgq6G/t7DoSvWS30oqeHp+lFW2wCLbccchYICSZLWlgyH27fh56TksiekN
	 LmoErj/s9mOadYryofBsae+dStmD4N4kOnBNQnkX5Fqv+y4LpAP07XCg3IzL+G8ShCGM6
	 eBH91HaA+u0qef/u4uhbVXOay3fa5+r6KYf7ko1+rcXnPvnkBr87/zP8TETn8bxHhAPYe
	 yxLyh4EDygAnEXyU9JEbzOPphZm28VD20PWNTL4Q1kOCdRKHWMJDGGxDLw+HJf9kxy/rC
	 +96xsBBIayl1BrJXzMjvligL+9BHJt7s17YM0QJU+hhcA8eUtlycp9lKujxSTj9qsCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ilsuHCbn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.7
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010007.outbound.protection.outlook.com [52.101.228.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66D7606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D66D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ilsuHCbn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aeSMPAeut9Bq9KDGCF16Fz4da9oLbSrvE3cvUiE+QKzJgOBNw8MvghI8C1bmrp/fg6Zi3lmow0XLW54EvYIV3/uSXisV93aEtoPBLhUMCZcHNDUiwuKhWm8CJX6oylDFeAJ14/bqQqdyq+LPUNAZWxeZdHRfmTariyyuZNvUqE5T9CMfnRLM+hJip10cgSJiEWZchv7YjchDjS4vmCkquoy/ub2dAYtmFfqBxXCWlXG1bDZcPKtkSdMJJfVgz0Vv5qrD7ywlokw0r7D1nJ4UjrGAbq+8Ffo/YlGZlLRTE9fx8AnCzSiyFTk06aUeyGsM73Iw3S6XoUk0t+yZFDvedA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wxd3QV+5KAhsheJwXb+X6qtVgBfecXZz4nkCxhOunu4=;
 b=YmmpTcpxBdwiGB+IiZBuGJfcOeuFwM/DpRE5TghXpg1YKrdgKQTKNyCbWRD3kJjxNuI88h3AFYCnPgm3nkn1cf/e9Xt0vY5HaaBi0WcYX7mDUqyOFDPBslgjmzmUd+bmTp/YY9USL2/qjXuXxtuXa74DvImk24JRHwb0eKeWBqDY1bY7or99nfokCSDCR45cTK/ciD12g8Tk9/xz0iOjk6abD8N/ZXqQ6OvemE6xmzEmeZ+MSuFm4T0i210TQgwEMHE1ePqRM8C2h0Knphlnxt2mSnBgD/xNeRJCfFeQxdgTAhmS/Q/AOZxF9XNPxMwUM52ojVGI6HFcgdktKkBEfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wxd3QV+5KAhsheJwXb+X6qtVgBfecXZz4nkCxhOunu4=;
 b=ilsuHCbne550AFtwZcF/RE1d5N02QjYYFwJdT0M8oAPCZpeN+t2zG6W1eqzTWgv8O7UjloeHVK4Bim1EtQsJYF+Y/NHUI22bEqghQFFB0zie2gicJQS+DOJAoz8Ut6MwpqRbi89YMZutKqYXnsrM9KGRaxgtP2hs1QbMWrv0yDg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB15469.jpnprd01.prod.outlook.com
 (2603:1096:405:284::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:33:05 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:33:05 +0000
Message-ID: <87bj6t4s4v.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 15/23] ASoC: soc-card: move snd_soc_of_parse_card_name() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:33:04 +0000
X-ClientProxiedBy: TYZPR01CA0005.apcprd01.prod.exchangelabs.com
 (2603:1096:400:361::13) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b325c24f-8198-4ad2-631e-08df567f1095
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|52116014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|38350700014|22082099003|18002099003|261102130727099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0X8Zx4Jtq7XNYnw9UofPUT6r34z6vExgchZfgicffKHBfqHGOOHaepBJpAjp6ujid+ZjP1Ld/PN2NtQQcjyjqqF7IbK3aXgnbK9kT2vnF/zGAliRw1kOdmwA/syq6H0+xFwdzOi0GMyNnytGX1pzdrmDOTHYyEOaOwP4nU5QlM95E+g60oOITNenHOMVqG7yIfYjZEg7n5ZTZ6rnpZT9dmSPC4zi3fepvwv6m/mxWEo3Xra7CIAIYrwIDGCjWWuLLhbiV64kxKRK5t6N0ALMKw7xT7zq1mDMmPPGHV/VAvGjs+x26ep61iPe7Vg38FSef+yyke9NL0pVEDie/P4xQN02qIlctDQ0cSP/c1hDC2fO9k4usJn9W/xH0A1lUMQM1HlQGSF13FUqT64InnEMksWf1fQXYYOa8iFaqV7zGB9gHP5xmj2KN/KKGpMk3uaRaEyhGndsi9F4bEy/ae0ltfpTjoh3LXELuIadTvsIAuZL3Woud1UMV0kxhwEaOQEyoSYdlg5YaYL1uaT0VvLVn6o7s7zO9Zu+AOEVY4lBn7fdSUhCvFRDUOLdABh+O0z8mEEOU3HwqseOsc/Dv3cFNEee3NtFMORto22m5uoQEpFCVz2fk/Prp4R9rhWm39hng6540I6NL7ItDJzmR6m/xN5gy7bKLG70RIhW0LPaRVFJPZdgsO/1wyRQpwSS7O5PvjN28ai9LpbzPRUlkVfxvM8qmml7GgrEY/C75KE3sso=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(52116014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(38350700014)(22082099003)(18002099003)(261102130727099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1xSqCJDYsdsLSysUzrY2upK4cHNMCoxd5I3J84Si7aLpfz3aHAyqulUkwpYP?=
 =?us-ascii?Q?yeFjuSmLmiX8wpoQuFrR/fp87NWXkxuByNF0ly5eiig/Rh2nfqmB1onj6j37?=
 =?us-ascii?Q?o0em8FjEDzioLNQkaHDp47cWgy7ylO2RyEPgDsxMRIqJors3RHwB+jEajBF8?=
 =?us-ascii?Q?6AzYv7SZIiPze8ox4K8xVjrdD33gpVM6N1Z9cuDPYLhgM5TmS73oQeWluwVn?=
 =?us-ascii?Q?N5EtROUtS7MWPsVA0s43aU1rEUCaFgsLNKbZF4l71HrfkKZv4WkwwLnxtZ0Z?=
 =?us-ascii?Q?H2GTVLJ8yBUhmCb/O73Z3izdhv7lzDnqPvzlpYdEq0T0j0pkNB9NbjxbndmU?=
 =?us-ascii?Q?ZiEv1zoJG7cnYPK/rTOzEKdYPVIXGZYW3Rc65XDGN0BjeTlbmWho4CVvIgIr?=
 =?us-ascii?Q?DaSqdJECuJ9Q7WVoyxgTW/xQuSIGelpkgtFplBfb3l2aTp+T+6oUix9B8ZHI?=
 =?us-ascii?Q?spyYNflfF+A/plgRHSMPmqc84VapPylyp1dgQJuKGYqbtsuqyhBhyp2IkoMY?=
 =?us-ascii?Q?bNvmapIRjB1RTWXzge1zrfKZP5z2BCUSPTLQ6Fy/eKvR7ZQ26jrEPQjIzSi9?=
 =?us-ascii?Q?wXxitDm1eMwyIXN2urVhiLte1j1PjVMv6VKMxs2tS1oqtsIkT1knagOfGOoa?=
 =?us-ascii?Q?NZe21BD0NhKb8Q28dCFRdkw967+/HgU4unRr7ivjZDr+WZ0/MB17aQFylgaL?=
 =?us-ascii?Q?NoL+cWSC/mIFnSsScwwrPqgH9U2wU9RPtZrAmv9aqw8cIF7CA/hT07oeFd3Q?=
 =?us-ascii?Q?6IvB4IcmndgnXPrSKowpfqERbYh23KW5LyGVmeAomCH4WmZXa4cELij22ZH5?=
 =?us-ascii?Q?tQvjeDujaVrCOpRgRbGtHLCSrx5Po0eX11EUz5BqJyBi1RqeHHTPx89Ckkft?=
 =?us-ascii?Q?x5Ngsg1uRn3AHX4OmPzLqM15E6gA/5YEkpUnIiEgWIVgN5zt3zt3a6Pqgg7q?=
 =?us-ascii?Q?4lYMfU8H8pxQMfNHD/P9wDA4hRJJIJwX9aC3c7m5hc/x2zCLmx0N/xykN+EA?=
 =?us-ascii?Q?LvIaAQZiDr0be85blRznYDCqne1P/B0UJrI7+PU3GoEy07ZhQOAbmlsTSykr?=
 =?us-ascii?Q?+eRVh0vZD2x1MUmg/VfNjjt+PZ0kYnBphjBRp1VG1aezAdR6QtM4a4q1Y2jI?=
 =?us-ascii?Q?EyXv9T9OKGXLpBhrAgvvxeglAHj5+FX8htIHmo8zYrSEQ7/BLffNJwpneGS7?=
 =?us-ascii?Q?kETt0/CL7XE2k2HWAakLbMYAHNEa5zJN5JnT+QRAB/fcBwErXJZxvfnkvgbe?=
 =?us-ascii?Q?SBbZi7QdOU3yWppAwob6JJWNcpzFp4LB2gzSsMOE8brboZImwHuqLrv+gti6?=
 =?us-ascii?Q?lJhJMvQ/vjy3eZLbM35ND/jx92zdC2zJ9k7O5nZU26x7rKFNfm5ycepmccwN?=
 =?us-ascii?Q?WkuMZqFSws5IlXm2Mn+dfGMa5pE4cRJ9SIaMLjsFzpULyKh4tX8654Iu6Mom?=
 =?us-ascii?Q?HuHO5X2Z1MvZw6hWIi35GhCAO1PQ2Sw+a9zIumo3jqVFJdQZeqkdV7mHHYQ8?=
 =?us-ascii?Q?bfO5mgRkJKde/rW1wNObZrW2Wo9Ef+0HnzAX0Khy49vnZfOHKU//dzS0ctdN?=
 =?us-ascii?Q?Kub8HKOWisKlvFZI9q65a7+atwUYQFieW5+VDq+6TxIAnEzPdpE8J6QCd/Q7?=
 =?us-ascii?Q?tAzdoo0gaezFfX7P9qjOzu//KX9Mdu1LCqu99JZq/RP3ecA4wNVLVuX2ypDe?=
 =?us-ascii?Q?8zQkW/DwYFu0swb5kixR+wV2Zgm42j77wo33Umm8x2OG5G0HkOHkiZNErMqE?=
 =?us-ascii?Q?D2Gqv/2rOTypoZA8QawbIsG8rRTeKoBhhnVRfV7fWVi07D6vKHgP?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b325c24f-8198-4ad2-631e-08df567f1095
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:33:04.9601
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UUU/XX0cBMHM5TERSy2ZLhsOhcA0xVGTy/oq/y72PgqAYdnxxLHVv0D2Buf0xrsHfsGI5gQLp9kKh19MPd9Tuij/o/kjBE9a2wSvXOHInd6pkLfnhVzvxWVWOwB6ITE6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15469

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_of_parse_card_name() to soc-card.c

It renames function name
	- snd_soc_of_parse_card_name()
	+ snd_soc_card_of_parse_name()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  1 +
 include/sound/soc.h      |  3 +--
 sound/soc/soc-card.c     | 30 ++++++++++++++++++++++++++++++
 sound/soc/soc-core.c     | 31 -------------------------------
 4 files changed, 32 insertions(+), 33 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 177f7f58659b0..029bca841ead5 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -49,6 +49,7 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
 int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 7bcf4ba86d520..a9c2748e90c92 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1274,8 +1274,6 @@ static inline unsigned int snd_soc_enum_item_to_val(const struct soc_enum *e,
 int snd_soc_util_init(void);
 void snd_soc_util_exit(void);
 
-int snd_soc_of_parse_card_name(struct snd_soc_card *card,
-			       const char *propname);
 int snd_soc_of_parse_pin_switches(struct snd_soc_card *card, const char *prop);
 int snd_soc_of_get_slot_mask(struct device_node *np,
 			     const char *prop_name,
@@ -1416,6 +1414,7 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_add_card_controls			snd_soc_card_add_controls
 #define devm_snd_soc_register_deferrable_card		devm_snd_soc_register_card
 #define snd_soc_of_parse_audio_simple_widgets		snd_soc_card_of_parse_simple_widgets
+#define snd_soc_of_parse_card_name			snd_soc_card_of_parse_name
 
 int snd_soc_register_card(struct snd_soc_card *card);
 void snd_soc_unregister_card(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index d87285655dad5..5da74e65b6851 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1410,3 +1410,33 @@ int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_simple_widgets);
+
+/* Retrieve a card's name from device tree */
+int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname)
+{
+	struct device_node *np;
+	int ret;
+
+	if (!card->dev) {
+		pr_err("card->dev is not set before calling %s\n", __func__);
+		return -EINVAL;
+	}
+
+	np = card->dev->of_node;
+
+	ret = of_property_read_string_index(np, propname, 0, &card->name);
+	/*
+	 * EINVAL means the property does not exist. This is fine providing
+	 * card->name was previously set, which is checked later in
+	 * snd_soc_card_register().
+	 */
+	if (ret < 0 && ret != -EINVAL) {
+		dev_err(card->dev,
+			"ASoC: Property '%s' could not be read: %d\n",
+			propname, ret);
+		return ret;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_name);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 20899cf5357f4..3c74756e46d6f 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1301,37 +1301,6 @@ char *snd_soc_fmt_multiple_name(struct device *dev, struct snd_soc_dai_driver *d
 	return devm_kstrdup(dev, dai_drv->name, GFP_KERNEL);
 }
 
-/* Retrieve a card's name from device tree */
-int snd_soc_of_parse_card_name(struct snd_soc_card *card,
-			       const char *propname)
-{
-	struct device_node *np;
-	int ret;
-
-	if (!card->dev) {
-		pr_err("card->dev is not set before calling %s\n", __func__);
-		return -EINVAL;
-	}
-
-	np = card->dev->of_node;
-
-	ret = of_property_read_string_index(np, propname, 0, &card->name);
-	/*
-	 * EINVAL means the property does not exist. This is fine providing
-	 * card->name was previously set, which is checked later in
-	 * snd_soc_register_card.
-	 */
-	if (ret < 0 && ret != -EINVAL) {
-		dev_err(card->dev,
-			"ASoC: Property '%s' could not be read: %d\n",
-			propname, ret);
-		return ret;
-	}
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(snd_soc_of_parse_card_name);
-
 int snd_soc_of_parse_pin_switches(struct snd_soc_card *card, const char *prop)
 {
 	const unsigned int nb_controls_max = 16;
-- 
2.53.0

