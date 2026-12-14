Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212041;
	b=gLPLcsoxdXl0UUIFOgF4JGG3x1fVZBpky3vXDlnW1wqa1FqnP0ifGANnpN8hXoDU02ge
	 eQw4ANLyNObprqZi2KemhuDRd1jkajdIzzLDQD+ree3fb2pPY3faYOZNVFZ6nYU9hvBu5
	 fvLZfMQHake5zXgopzhoyYyU+Aag5NOvJsxC7fE0XJkDjEcSzKLO5Nro3WKxRlWlodukr
	 hPXU++nvtWCHGCc/o/80AslSJPkiuzr2ivFffv8Mo83CmInTjUHxzjb+MknUosM3N4PlO
	 3eKXKZPmXL6VA2YeVKV/rAEXgNjXnwY1Txn8zVmMMilYyOA8EPvUFwA4OUmcH1UscnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212041;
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
	bh=8epydPyneV/oF7mqqH83UOkGMtQLo7SRzwRzEkYO5xw=;
	b=LD90mdw75ohUTDw5wbgQuInS+yOX2f4CJltde2nVM2h1Gzod9RcW+XufTHLAglW7KFi9
	 sEPUQ7uVNH63WZgulvn8L4G0MYvsYEBQT5IKG4rKfyoB/6TQGJcUGrazRSYf7ccyznaDv
	 H55h2a3CExz0eG7hO1xkHN+oDGG0X3+YH05GRi6nsyNlI1KE0wRpbhvBSbcj1QBtfhpNd
	 lKTH0KPQOOUd8E88ey7OrEwBOFdJRgX1tPg6O3K8JeKzx2aYqr6MuVHlYyyArQQNgGJcX
	 Ws1H1nqe/9YRPuJNfH2OztR6IBsicwmOygW9tj8T78TY2QimX18lhnVRWDBItU9F/Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=DpDtqcEV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.22
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011022.outbound.protection.outlook.com [52.101.125.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F7C606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F7C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=DpDtqcEV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l0LWxyXDMNWxTfWAUh7TyxjYv1CQIgzUqZArSO2LcRJ+VHVPuKB74HFFZLy1M8qvjYRlejq0/TsI33MsiCXLuukZnUJP7ey6MTpviAxyISkKZNQNie0X9wxzKzNCSalikWYECDx3LGcUREyPR8TlCLi+4kO8dk3wMsXoLHfAKPq9l5uQZ72dyjGHWG2r0dLK10oBnp4L1aI8wO67zNxUbFtszFKy2D85TOLAdcv5ExzkKVXEQgZHfAkVKEErX0p1CcJ9EX9A+7THp3x/kQRj55Y3iuCwi4sMIlo7ffT5mnMRu0qNG5JUjVRQv7652RFGPrtKwoNMSqrgnNd72iOVeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8epydPyneV/oF7mqqH83UOkGMtQLo7SRzwRzEkYO5xw=;
 b=P/nMS/IfAKjBBGEhJ+ipoQSr/Pj+CmoSghI6qjDqYxW3rdOeQ9nvAB4Jw2Fcgxf1Ckes/ciGpH8Dbit5iXvBw6INsUwMFwhsgUqYVUDjOHEnrhwntforuaaU8fPiiax3xvalL2kwRnYnOtergWiyBufYjbDow3jS9k+xRQiGR1CDkSCIfM20kqofNUaoH5Nhqto7wR0tAS+c0ndZpdqJxASwP4nc2eM1L5Zs8IBNV9Z/NxS027oc41wMs47yrZXO6Ub6W/YL+SlFm2R7vvRlp3WZdxPwaGbfneFhzE64rWcx6q3aN8NWyYUG9YuNIC+RA4Od+9Bi1hR3K4OQn5RPOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8epydPyneV/oF7mqqH83UOkGMtQLo7SRzwRzEkYO5xw=;
 b=DpDtqcEViCrgtfLQdBuRABZjB39EnWEurCyGJ9uuEjtqU5X9EIvUhZgnUt7fJeV1U5DR37uCF5RiVIVmdNAZlIGPIfKbSFJlEc+Bx6W80IInzQd35BYMAINle2snAd+OHuKc9rQqbZ+568MYR1tzkqVyRHqiAEj3k0j9cnnLUew=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9290.jpnprd01.prod.outlook.com
 (2603:1096:400:196::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 01:33:56 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:33:56 +0000
Message-ID: <87ld5sbq81.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 10/23] ASoC: soc-card: move snd_soc_card_{set/get}_pci_ssid() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:33:55 +0000
X-ClientProxiedBy: MW4P223CA0028.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:303:80::33) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB9290:EE_
X-MS-Office365-Filtering-Correlation-Id: a513fa78-e0c6-42dd-bd43-08df598251cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261102130727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	mihAiwERbhdld0BCdyDo6ODkpymQtBKVIw3KGRQJE8IzY1YhjjBL0o93jFHUL6XiooKpIG82oYsYZR2/78kmxGu+312rHj0mh2MvdLObEPRnjgLtYZoVZxKtH81/Ov5JoUC8ZIwxpca3p55JZspQpKCW1a71Fs6iBK21TPrM6YosKwzEg/QWQ07OCg/296OFVhoLyUsE0t7PC+fBmWdRxg59o2MxEhFOe2eg1Hr6sZwiZ6bk8xuvCNT8Kp+KUwZi9fu9k8Xhx0hX44BEKYzZIMH5KYfZMiLr6l6KmCo2TIe2CW7pdzQzJP3TId/xuE6V5kqmUXBnsPIJxBINDTYL/0tXqx1nfbRlxJj5RMP00fYlbxN1rKU3KQCKqCEhoVeIxNTGoBoE/TOsuM63vdpFpGZerqiLoD1wUOWtWLwsk7WE0SU5JJnOrE4Qfua4TK3ortbQ1oPnhS3X2La6U70yLLLm46+4ybq/+uZCIQMKwJb/GkxMdc2eiDNyvhLz2+DssOty/QN5ZFsQCB+STsLoZNB+45FSoLUmtI3ZX7Qzf/TmlenLN7UVbuMV6yu+qTql4WJJe6k2H9q7S5zM3gpMBcL84M+sireXe5aZY7IffxxkM0qXi1QHISraDul1q2bHaQnTaLKSjf4p9lm5Fu1o6znoPveGqdNJtoCilLHrcBwff/UDm/S75YeYnwq+zSKM+f/gD5fjouvg0cuhi7lQFXd8C4/bjk+UU6pEYoTBIOk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261102130727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ypqHRfXEQ7iyJGuFTLZpAJkfXnHd0SWNOfHnvNVQYcklySGn1V4sEv4WEh5m?=
 =?us-ascii?Q?Ja+MJebSoqnjEeWxo7ddaA34YUNQ9w7XHqimhdvaX/UjHZbuxaZslZi/Y6bZ?=
 =?us-ascii?Q?QcJ/8MeqGGrsdDkgpsNk/oUSdmiFByVejZphMcdQ+CPIBH6ERYBDSsHM4bmH?=
 =?us-ascii?Q?Vt/nEO520hIu/VNXX7jMLp8D2ce5aWkYMuTOBiVrYGaJwiEpDaHCL2LicSPn?=
 =?us-ascii?Q?JYG8hoybLIz5HBgQTJJUI2v1q5QOEpoJxny7Z+W0bND7FokjWS/diGtAZhrw?=
 =?us-ascii?Q?zDPQ5Vhxqz3Cl6jshfnboK5DlrhyDnB+tJ/WiynZKB+ANRABh+OQJpwEEcY7?=
 =?us-ascii?Q?jAZYWtb172xoN6C0ORoASn0Hkw0UfOdnVd+Eh/h4qvAHJY7vsWwwxn1EJfiS?=
 =?us-ascii?Q?bmI+Rsj49yLYc2TOReeCkbWa6IX6u8bWHNm/8OsfNgUCT5HAJZp85ILAqb1n?=
 =?us-ascii?Q?G5rWxxcBqWt0XB0/lRHxtrwXVw9jt5twv4ye2YwYVa2KceZJDebB1YNB5Q3p?=
 =?us-ascii?Q?mYB1a9djJDqN7+MxSUH6MnsdV4JjfSt8N1kTOdSj34VVxpkGTVTmn8cIcvAF?=
 =?us-ascii?Q?9m28G8PoOLmXnCGFFf+iCW/FEIyIJ/x3AXh2/HtwlZTqCF69QQziAKxzVc+z?=
 =?us-ascii?Q?WZsfEtj0sXsVBay648m4gD3B/2BJm8kj3nDicvtViPu+BwIQuuLF2loRzIZ3?=
 =?us-ascii?Q?QDfloHIPBhFn1jIbW8ntlfo1q5t6HT83HqEKWe3Un9XMNYC3aU3whPyAnr82?=
 =?us-ascii?Q?4xyV7IktEj4wHWpQuSI3DOd1p2cxKzyKE5Xo53mr1ku2kgX+djCp7Qot7wKa?=
 =?us-ascii?Q?q/hqyDnKJWuh1fCfZocKDNMCEGtnTR+u3udqwqXOxlODnO4fKn1EIYuxQNaC?=
 =?us-ascii?Q?rOcJwPKJG7S5tTHS7TB/FzwY8qk2kJKy0EfuWEn2j1fF6w/2DfJb5URu24y1?=
 =?us-ascii?Q?hSQ0vT0LP7obfEcWGFcpwsuwpwS5Un0+zCcYvR2dWGyM2643RXoW8PYTu9hM?=
 =?us-ascii?Q?uqHVQ8wfKdhb83Q5l+lXe0xrA4T+PIK4WS4sF1zTSHirxIW1yF1lUMqfLGy+?=
 =?us-ascii?Q?KHCzGhTeo8KGpS8t83JmO85yHLAzipdhanJ/TjNQHtR9NFOBj5I9j+G4DaKE?=
 =?us-ascii?Q?u2smX0xYMfLQZ2lyqD87T+ohYqWhW+Xidk9sskZGyPcwLYGufF307jZPmcBS?=
 =?us-ascii?Q?Mj9+iiBFXuW5cc8ks08qhMY889FJ6tRk7f8qeZNFnjoowBvCJ1/HxCdoEqlD?=
 =?us-ascii?Q?NJasaC6OQX4crwx43hmhWuDJH3Q9TBqNpRSTvGTz6QANQPSR7lAwRcI556r6?=
 =?us-ascii?Q?Aj7PmStCEPf0PpjNGP4yvjnC4R3H8cLTB9nmw8ku6upn8Y1xHpLHfMeo+WYf?=
 =?us-ascii?Q?C/7vTyRdTaAZ0LutH2bLZwUptbec/SqFBnwV3dn5gTepm3WsRFW2RmsENsN0?=
 =?us-ascii?Q?iWEkHwb656omr5wcPqi2DwNHB6gIs8QYTWAarHiXJzaRFMGgLMaTH0vQbdcL?=
 =?us-ascii?Q?MaEEzRNXC7/VtHVBWX0xLz1WEehhHS2qxi1Nh9V+1bZYBVdFJTLX2Oxc4pCH?=
 =?us-ascii?Q?yrBjjrHVGgLurFrV6e5OpD2zGguXgEhe+MGpOSId4rta/oLAZQLm0A0amDrd?=
 =?us-ascii?Q?Z3J1kRR8iKi7pqriSCkpz3gRUilwHnp1RuumGD0chMbvouYZV0g5GLGYUXcn?=
 =?us-ascii?Q?Jdy6BDTGv1axlGv0WybZcHvFmsIu/1CY/tLbA2Xs7uQi5JJXnOP3pIwC24rY?=
 =?us-ascii?Q?WAoXZPv+HGzm5LntKq36xABAcxJIhvQVxuKRua6+zWJvBXVInec9?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a513fa78-e0c6-42dd-bd43-08df598251cb
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:33:56.3630
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GlUAtBUKYZs6L5YU9mfWWN69Waqgsr7oy+6B8jCHnuWx5bGRG2fMLjfmTcxnPqbG8CoI3Nfx0bHsQbLPhA7UBxTvgneBD7j8CqWjId7IPx5W4AQHRnfW1yLwdXXG8ToJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9290

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_{set/get}_pci_ssid() to soc-card.c

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 27 ++++++---------------------
 sound/soc/soc-card.c     | 26 ++++++++++++++++++++++++++
 2 files changed, 32 insertions(+), 21 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 0a681c115edce..b9233e5dd37b5 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -49,27 +49,12 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
 #ifdef CONFIG_PCI
-static inline void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
-					     unsigned short vendor,
-					     unsigned short device)
-{
-	card->pci_subsystem_vendor = vendor;
-	card->pci_subsystem_device = device;
-	card->pci_subsystem_set = true;
-}
-
-static inline int snd_soc_card_get_pci_ssid(struct snd_soc_card *card,
-					    unsigned short *vendor,
-					    unsigned short *device)
-{
-	if (!card->pci_subsystem_set)
-		return -ENOENT;
-
-	*vendor = card->pci_subsystem_vendor;
-	*device = card->pci_subsystem_device;
-
-	return 0;
-}
+void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
+			       unsigned short vendor,
+			       unsigned short device);
+int snd_soc_card_get_pci_ssid(struct snd_soc_card *card,
+			      unsigned short *vendor,
+			      unsigned short *device);
 #else /* !CONFIG_PCI */
 static inline void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
 					     unsigned short vendor,
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 1c2665801b752..e79e8e61a60ab 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1209,3 +1209,29 @@ int snd_soc_card_is_instantiated(struct snd_soc_card *card)
 	return card && card->instantiated;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_is_instantiated);
+
+#ifdef CONFIG_PCI
+void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
+			       unsigned short vendor,
+			       unsigned short device)
+{
+	card->pci_subsystem_vendor = vendor;
+	card->pci_subsystem_device = device;
+	card->pci_subsystem_set = true;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_set_pci_ssid);
+
+int snd_soc_card_get_pci_ssid(struct snd_soc_card *card,
+			      unsigned short *vendor,
+			      unsigned short *device)
+{
+	if (!card->pci_subsystem_set)
+		return -ENOENT;
+
+	*vendor = card->pci_subsystem_vendor;
+	*device = card->pci_subsystem_device;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_get_pci_ssid);
+#endif /* CONFIG_PCI */
-- 
2.53.0

