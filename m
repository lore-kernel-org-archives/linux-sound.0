Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880779;
	b=DrEArsS+3rbDrN0nSTmWbmmVsgQfQzs9sKeHhA40QwWxsAHA+KOdXMQ3OkQlEOFJqoS1
	 TkJtYXtT1hq7FhPQ+Ga2uZXzp6NfkDuDlag72BdC8PrmaNx/HCpHd4HncBgPR+a/EYwdR
	 8qq/g4xSUiIbMl5HRRcxLO9aqmlZ6Cf0gXttdjWEfdSs9yvGrugkzJeRiVyjY1gfrY1/5
	 w/4b7/G27YIEoSdrkx1cT61o+CBoB3MehWoQj4R88wzN0kCH1zNyuWCQ9AKPDTKUWtMaJ
	 bIEmIfb7ylxLCSuar1YfyQjHR84hOvWThbCz6GpVfq7OeXF5VNkYjD0BSCC2uE7OUOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880779;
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
	bh=9kKvd71AFZ24kxkHudk/xBFFXnMpzV9TPGEuopggvEo=;
	b=Csm+yYxvugdN+gV8kLlI0npec8zfuYiuXz0csafvmiGKNjTRlTrm4zvJynkZu7VvMtZz
	 OFWtVfHTs2dKokQ3v9T6cwHn0DpMsIsqteGn8nuWYy3WHVprbMDgslTBPuTE2/oFqZz2/
	 lYr1UXDtvxutF3/ygcAhutmoETOOL/98jXCeemqVxq0HG6dHM0oNuEBu+jRPSwkUJsXu0
	 UI6/piFsMyR62oIBf/PcdOCwOZ6b8JR3g12l7scH+a0kjH6gU1y+Gg8m6+zYj6tPPRCXj
	 lXTtPoGxUhI1YZeJsZrfZLBwITmz/X09LLU85aYXUzMhgBaH8l4mJxWoTxbeAmxSRUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GIZvnpJK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.67
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010067.outbound.protection.outlook.com [52.101.228.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D751D606A323
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D751D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GIZvnpJK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FidMbL9et96TZ+AXL/Gzbc8ptfG4RLrlnU9evpf4ptxBZx72GpwoN/GYrzKNrZ6OTO6nhRn2ZiiHiLIyl2/Sv32XPV99BcAM/sZ7cu1YJqDsaLENoWnXuZWLtRtS0dlWgT5YUeMv9iQtgx95l+8viEdX2tP8PYpfKAaMd3zqszqrW9Z3lbHmuIkhYibQVxcdu3Mto/Bf6XFRij0V/5f4Eq81IadeIcT412DFSqkEas/JL8CaozdVzf1bXycJhQAdPFAH9elWYnTs9kBfpxF3RxH2wdF9s57FESMqXzJIaXXFxVqQs7YR8XVZH0u2SUI7ucqTRxcmPrZVWGAquFbbXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9kKvd71AFZ24kxkHudk/xBFFXnMpzV9TPGEuopggvEo=;
 b=SB1AZAZUpMPmm8gSuBb9lTdIB4Xf7uE2px5XFC9BF4jSPAFN+N1FCIs92T5SddfozOEqkbCuWcrjPGdLlE5K3gwpWpBAzjyOo7jvQds66OBv9qoqu1Ipa07f/WZiD5XV2HwLPPcI+anm4jowmVA2yBeLcboTINOsW8v+Q5TCcOUHYGsf7/RCGuf89leDg1DI6k4nt7J971x6jphNxIr9XtLVrMCQatcmsJIFC2cbmxLeC5owItln0I+bXZKQqcQGbfAiRW4Ubj8HbEP/dNpCf4oOslkBlq5d1Y1O19zmT9M0Wy35Gl5FNQBH2j+yLskKPAgNwjpxOOBBtm/INsS2JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9kKvd71AFZ24kxkHudk/xBFFXnMpzV9TPGEuopggvEo=;
 b=GIZvnpJKeOnfLzRgO1HVb4qZX+eBG6eh4hVDeMf0VZaLpjz1VNmjnrXnvAi9fDWdJT7Ufr19+d+1NSS9lZwqd71FBxsxI56Fl+uWFWo6P2zjJo75PTyiNMfaoZwuD6cewgxbPU3nfoAElDPNlmWChZ5vWslUVtivrCHKXjW/up8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB15469.jpnprd01.prod.outlook.com
 (2603:1096:405:284::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:32:57 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:32:57 +0000
Message-ID: <87ecbp4s52.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 13/23] ASoC: soc-card: move snd_soc_[un]register_card() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:32:57 +0000
X-ClientProxiedBy: TYCP286CA0346.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::14) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 9164b9e6-68ed-4d7c-77d8-08df567f0c35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|52116014|23010399003|1800799024|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|38350700014|22082099003|18002099003|261102130727099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	KTMx/Jkj0vtRDI7C002lPBb+QUO6FwxMXoDMTkhwM2czPAKmvhB58sBZzRP8VrHf8cSBAgYiETGFFKSBv79lECbryVztauaoAGyHP17FKCusLniRb85PsgAlwYbV9p6wmVoYHmRa+lxnVwym/N/lYttA96ynhaEoYuReEX+DOk1c9TRTtrQqJiPDMp0cvXp6byz9gob0BguaC3sX+THandG7Gt9b41ogzf+2kOdJykfQordquEuVb3nkMm3W4LNG+yLsx57DOTZM34ZYxMcxXPXJTQ7AeSuDKP6i/o2O64YZhzRhMdvWGebueh3VH5rhHzTyx6PNg9lPaOnrJNZmhJmu+ow0WmBDeBuH8VnhrsMoP062d1FV1fz19jg0daielb2/La7YEkWsexIGWNI7Wuz3431oUZsP6fX9wQ6b7ZSKTyjND555AqXNvubLVcmHgKj43tNpXAR6KcwscKZFF4wB9OXSP7+qaZib5HKD38iKmn/1+GWp8orpULNrnLK0vlHn/xd4yxqP035P17nzxKAemA4gnwGse+Yx7RburgnuOuDh3Jzn3vCrScXuGzoMgQbG5akoaLgG9wL2Z6xu7xtG9UZL13A4SrYwpDYssSnHn7qIiJSZzAdsMkH6tZoy01hs8yFtV1j/2d8jADDr76qLmA0vjRsO9C3UrX95X0NCYsCMyZSg9glka+jvBGIT5sa852I3jFjZkIuvEUUfK1A0ovab7cpUNLsF2vebg2I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(52116014)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(38350700014)(22082099003)(18002099003)(261102130727099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Cq6OZzsSKnagfBgKOn0E01H6GSxx7fWMnMaqrxfv7wbJmQLPp0aAVtKBFs7w?=
 =?us-ascii?Q?7loROt+Z0H+V1EbhQpVscg4noHKg95VebkdSyTUadU+gWV7zo12pM7gPKWbW?=
 =?us-ascii?Q?4V2N2B0BIhjLXSnK4X53yckGQi7Y+xQlX8YaIiyYeboOQVDXHd4WkxqxCKX1?=
 =?us-ascii?Q?oQdo/jp5Wudvbh8owhUsYP67VS6JVZYHlOBW4buL73aAcvqkowjhRaVsDtmL?=
 =?us-ascii?Q?rnMAxIFu2IIV0A+eJf+pQX5pSWLIiMedtCLanTeeWyyM1XtE3VpqeA8/Rcpd?=
 =?us-ascii?Q?tpnIlRd6XIFTGsGgysotZqkB5y4eFzLiv4Q2cI+fEKqnUrJPnwauIqgRjuX7?=
 =?us-ascii?Q?QbQZDjOPt64bYabf3Q9sSdqbumHduLJ37YFLpymPlRLGSaN/IEtWdQusTTDL?=
 =?us-ascii?Q?eQC+1++gNNGxPxYW1tTNJxOc8szR/r2yqKvwKfe6mUtEkEUbpL2QYhUKZX4B?=
 =?us-ascii?Q?JgYCtykOb84lyQiEwd26pJUuPVZPBQktVzwwbsLQBSH+NQ5CiHPgBJ4KDWo+?=
 =?us-ascii?Q?CR9ulWi6nxt8crw/fWu2seKZFcFuQlcWfepv/Sxkm0cFiOFwX+dKOecFjcOM?=
 =?us-ascii?Q?LJAKMwYpL4WkQLg4slWc6d6PqzkcwZX1QDST1KIiD9XkO1gIWUxV7rV1eA0+?=
 =?us-ascii?Q?0A9DTOQJil2B+8YqG1M/Xo9AIhsFI4HBbK7rk4+e4T1x4f3eFDepRzkcJH0Q?=
 =?us-ascii?Q?wBu1itx5OkQXTcTS6WUSWQrq1o8dRISsjJ2s19NE/4dW3h/RciA6jSfmGN7o?=
 =?us-ascii?Q?N6UFJ/iZqxNoAfWF+CSACK3CylXBFN51PTPfse4X3P5UdNjU5GHIj1nL9KiX?=
 =?us-ascii?Q?HgPi8fPsj3aivb+4Z+mbYxdaD/WcRJkznAo0tLQTKD74fT6w27DAcgSMtBu0?=
 =?us-ascii?Q?ILivqZ3k/BN1ky+GCat3o9eTatDSIHQaorwJoUNaC4irAW06xi011W2Ib3Lk?=
 =?us-ascii?Q?bpoZS9URXyC35vfgowcE5DeeXtMekxdfxt0sEgB+SWfdQejS897/IceyGX+D?=
 =?us-ascii?Q?xj1FDQ5QCn4WWtQtTD/3lpfEWJXr3W9dkPKrs/12fiK9XZrSf1lsjhW2VBqa?=
 =?us-ascii?Q?9u8kWTsoULWRT22a6T3lO44XsdZcO9AI6o6/4FqRPyIXa1sh0Iix5xuLl9+n?=
 =?us-ascii?Q?XKWA6XzCnsszCgqbC6H964frTbxgJKyrqoiY+P/wRaeSc54pnRBTWl3DMXLZ?=
 =?us-ascii?Q?eJpMm9caJtnaYh0pX0RwleLWcaJwLcri93BAXOs6RaeO8UXmm2EWBGYwv+zd?=
 =?us-ascii?Q?Nx7DAxuEPaMKEIbqEEyLCKm0Z9kMxDRStkvx9fxzYaZWkDD+taBSTJZv5Cz6?=
 =?us-ascii?Q?vbZahJGtuAu8umDZJCsUToTdyGFsRW1HaecpDFfRrRRGwhbJoNTZWJtqeqFt?=
 =?us-ascii?Q?hazNind6b7g6aAIKq7HbwfRwUfB/9Ip8OAKSf3YGeFUDSuKHBh30lqbrVeE1?=
 =?us-ascii?Q?LWeO88YwH9Npx9Tb7dZZuhEkGPdZAepQCd3sF5X3a3tRt2Jy3rl7obhjiemb?=
 =?us-ascii?Q?VFtIc/kmAG6uuOwvRE/D7r/wxzmHIVdFn3xMrNkoHarnq461Zo6zNAvuQpSJ?=
 =?us-ascii?Q?kKH8Wq36gEQxLxFrxpAO/kt6BinPDF3SytMWryvlgc7ZJvsq9bwV9xPfduEl?=
 =?us-ascii?Q?ifE0SlWeMhQWkWx8Gx5YKnsBpgM28vaf5W/Z78lBQEzUpIfHqVdqZDmDUBYh?=
 =?us-ascii?Q?T7l8iXm0d1XVQPsbJoKsDDhF7lqBhg2wQta0sEjQ2Z5MM4sP1GI7g9BXcTwz?=
 =?us-ascii?Q?kxTtqv0MX0Qg8Pc894twUAYl2qSuqBjm2jp1PVR9u5xxI17ZGoTo?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9164b9e6-68ed-4d7c-77d8-08df567f0c35
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:32:57.6579
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cJ5OZoMjv9jIO3CvXW4FfMFqLVoYtt1MX6/dwy85CycCnXekKjnf0nklbg/RWkknZ0qhuxL5RRVslF0bLqSC3R6VTULAS2nyrGAUnNnsJk7zaDI/REkZPmwQJZVjHixs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15469

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_[un]register_card() to soc-card.c

Because register/unregister function will be updated later,
it will keep current function name for now.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc.h  |  7 +++---
 sound/soc/soc-card.c | 53 ++++++++++++++++++++++++++++++++++++++++++++
 sound/soc/soc-core.c | 53 --------------------------------------------
 3 files changed, 57 insertions(+), 56 deletions(-)

diff --git a/include/sound/soc.h b/include/sound/soc.h
index 0c70f48117516..61373e672f1fe 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -428,10 +428,7 @@ struct snd_soc_jack_pin;
 #include <sound/soc-dpcm.h>
 #include <sound/soc-topology.h>
 
-int snd_soc_register_card(struct snd_soc_card *card);
-void snd_soc_unregister_card(struct snd_soc_card *card);
 int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
-#define devm_snd_soc_register_deferrable_card(d, c) devm_snd_soc_register_card(d, c)
 #ifdef CONFIG_PM_SLEEP
 int snd_soc_suspend(struct device *dev);
 int snd_soc_resume(struct device *dev);
@@ -1419,5 +1416,9 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_unregister_dai				snd_soc_dai_unregister
 #define snd_soc_add_component_controls			snd_soc_component_add_controls
 #define snd_soc_add_card_controls			snd_soc_card_add_controls
+#define devm_snd_soc_register_deferrable_card		devm_snd_soc_register_card
+
+int snd_soc_register_card(struct snd_soc_card *card);
+void snd_soc_unregister_card(struct snd_soc_card *card);
 
 #endif
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 30d457c770584..365393d3e6386 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1272,3 +1272,56 @@ void snd_soc_card_flush_all_delayed_work(struct snd_soc_card *card)
 	for_each_card_rtds(card, rtd)
 		flush_delayed_work(&rtd->delayed_work);
 }
+
+/**
+ * snd_soc_register_card - Register a card with the ASoC core
+ *
+ * @card: Card to register
+ *
+ */
+int snd_soc_register_card(struct snd_soc_card *card)
+{
+	if (!card->name || !card->dev)
+		return -EINVAL;
+
+	card->dapm = snd_soc_dapm_alloc(card->dev);
+	if (!card->dapm)
+		return -ENOMEM;
+
+	dev_set_drvdata(card->dev, card);
+
+	INIT_LIST_HEAD(&card->widget_list_head);
+	INIT_LIST_HEAD(&card->path_list_head);
+	INIT_LIST_HEAD(&card->dapm_list_head);
+	INIT_LIST_HEAD(&card->dapm_dirty_list_head);
+	INIT_LIST_HEAD(&card->aux_list_head);
+	INIT_LIST_HEAD(&card->component_list_head);
+	INIT_LIST_HEAD(&card->unbound_list);
+	INIT_LIST_HEAD(&card->rtd_list_head);
+
+	card->instantiated = 0;
+	mutex_init(&card->mutex);
+	mutex_init(&card->dapm_mutex);
+	mutex_init(&card->pcm_mutex);
+
+	guard(mutex)(&client_mutex);
+
+	return snd_soc_card_bind_call(card);
+}
+EXPORT_SYMBOL_GPL(snd_soc_register_card);
+
+/**
+ * snd_soc_unregister_card - Unregister a card with the ASoC core
+ *
+ * @card: Card to unregister
+ *
+ */
+void snd_soc_unregister_card(struct snd_soc_card *card)
+{
+	guard(mutex)(&client_mutex);
+
+	snd_soc_card_unbind(card, false);
+
+	dev_dbg(card->dev, "ASoC: Unregistered card '%s'\n", card->name);
+}
+EXPORT_SYMBOL_GPL(snd_soc_unregister_card);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index ca2b37ad4bff2..b2a4f46c179f1 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1236,59 +1236,6 @@ int snd_soc_add_controls(struct snd_card *card, struct device *dev,
 	return 0;
 }
 
-/**
- * snd_soc_register_card - Register a card with the ASoC core
- *
- * @card: Card to register
- *
- */
-int snd_soc_register_card(struct snd_soc_card *card)
-{
-	if (!card->name || !card->dev)
-		return -EINVAL;
-
-	card->dapm = snd_soc_dapm_alloc(card->dev);
-	if (!card->dapm)
-		return -ENOMEM;
-
-	dev_set_drvdata(card->dev, card);
-
-	INIT_LIST_HEAD(&card->widget_list_head);
-	INIT_LIST_HEAD(&card->path_list_head);
-	INIT_LIST_HEAD(&card->dapm_list_head);
-	INIT_LIST_HEAD(&card->dapm_dirty_list_head);
-	INIT_LIST_HEAD(&card->aux_list_head);
-	INIT_LIST_HEAD(&card->component_list_head);
-	INIT_LIST_HEAD(&card->unbound_list);
-	INIT_LIST_HEAD(&card->rtd_list_head);
-
-	card->instantiated = 0;
-	mutex_init(&card->mutex);
-	mutex_init(&card->dapm_mutex);
-	mutex_init(&card->pcm_mutex);
-
-	guard(mutex)(&client_mutex);
-
-	return snd_soc_card_bind_call(card);
-}
-EXPORT_SYMBOL_GPL(snd_soc_register_card);
-
-/**
- * snd_soc_unregister_card - Unregister a card with the ASoC core
- *
- * @card: Card to unregister
- *
- */
-void snd_soc_unregister_card(struct snd_soc_card *card)
-{
-	guard(mutex)(&client_mutex);
-
-	snd_soc_card_unbind(card, false);
-
-	dev_dbg(card->dev, "ASoC: Unregistered card '%s'\n", card->name);
-}
-EXPORT_SYMBOL_GPL(snd_soc_unregister_card);
-
 /*
  * Simplify DAI link configuration by removing ".-1" from device names
  * and sanitizing names.
-- 
2.53.0

