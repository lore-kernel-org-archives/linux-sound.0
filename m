Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880811;
	b=Skflb3j1JHCefldDk2db0eG1Nu7ZOYxLlucBWtVd2t+r/U1Bltovk0nD/lVZaHX5C5sw
	 nhqspZx0Au5hcQM96a+WGnXMTBUVjNZB0n8RUXC0S2EWFdwej6jkcTzoWvWDdySWCscaL
	 vI3dkpT88dshATpdijsR93Zbhy8gmbRRJqAe9uyKa7O9rpe8Di/A8kc1fHOXrtoo8l1or
	 vh/Uc/ez4fI+UoX6hTvtO0C50GL+fldrhl81k+470JseZOLkXPWTxGOI7ckjIDSu7vsRc
	 dWcJjgHcn0zVJP4ZIIwR9aex+K5zuwmeoMjeo/MImDiE3iZZhVseia6Ln8Ni21u0ofQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880811;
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
	bh=CCkhek7xEqH0mo37ETtFrY6TluJEbnjnP7Zqi2GjeLc=;
	b=0vEsZ/z765T3EWsaHVyrVMHpk91c2ErMjcZ8+JK4DS95KzPW9X+smlQUDbqz+7sZwOop
	 eInmvi8lcekGPk6f0KBC7McYHyklY5dT1PKGuXsfQNUXCjgdfH7BWrTVwIx8vQqL9T9qq
	 r3MMhB8kTHsthXqZc2/YR4oRAlMbgKehxU1uX+FK9zf2NWAuWuEQLw4laJgIh2FULINi6
	 joW8YTHT2zWdVyeEHp9lF1OSOfwoU+BifEaYgbVCvpOWlV0NRPs5OtqqcL9t9TkzIi/gt
	 W4XydOOiQqN6HXimj1EqOSyC5jbZk+X33+nh/CE2hWr58bed9j+NWgtE7mEYq2pStSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="T/1roG7u";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.13
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010013.outbound.protection.outlook.com [52.101.229.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357BD606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=T/1roG7u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kMSfCDlyIjgJ25SV49zo6azqfdM2JvBr4UdnYdWilO4MxPmkvx/xrAqy8ANVjae3kDuMp9P2v9DsAiOVuf8fg6ylRhjLvzcBnqZqHWfzBEnquxnzqH0J2NRNPdiEiPDLRSTcg7fE6GuJ+JDqCeUYhgT+w4h9sDzJMXFSrdYZfLqCoD0UFxGF2ojTXQeeiiuqFQv/jsI2YVTc16XHIkJBZUcslzlLJXgvpHBNUBWcXFIwXip9XKhL+x+dCVK6MLfyQz7A65kmLHlg1fEiPgmyPw4WpM958QTCPWRXvQlVz2YvIlZwdIdiMyDc9zz4I/3qABRMRGpdmrAjYq5u7pugvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CCkhek7xEqH0mo37ETtFrY6TluJEbnjnP7Zqi2GjeLc=;
 b=exbZIxVcYpHWiGD9J5JWlbLujW7H+7CRBzZ+Hr2Zl3JNyCokyEr3js3UJOrwUDjX2wYyRd+K67xrcpwKLGlDafPgZ+SBuJArNRi0cUrZz5y1O8Me/8fhsCAbnhju948tO+JLuEaltY2uStABJga8tqJW0c6uJ/Z/1raMEhra6SICPGIUsDOytcIoqELB7Udu4SPjCLE3IVPt4XJmcM7G02UgVcazuR9MRF/SEprTNyFhEcgOrrW4kkRttjzBsFUEsHeMTu7Jp/VaSuIaTCySAu52dJwOey++gGbJRCwoWV0/oXRn0XzgRHgWd7pEld9L/0K9GC2eX1MfJTnp8VpQRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CCkhek7xEqH0mo37ETtFrY6TluJEbnjnP7Zqi2GjeLc=;
 b=T/1roG7uD91ubOKu9HrvWEX16fCMhhDQZiY8z51PmjsC+y2rhtRXOCx1BXP4haamQ2eWyI+N7QdWyKclrgffQ8Q52g62iz6IYh0U1SKbBEnBLzHJR+lhrfmAORDWKwuGoUSoUkgQ3EImYJUJuAPWVP1bspkQtV94bXvtxkWrUeY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS3PR01MB9607.jpnprd01.prod.outlook.com
 (2603:1096:604:1cc::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 05:33:28 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:33:28 +0000
Message-ID: <871p7p4s47.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 22/23] ASoC: soc-card: move devm_snd_soc_register_card()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:33:28 +0000
X-ClientProxiedBy: TYCP286CA0133.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b6::20) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: bfa888f0-ae36-4fdf-dbcb-08df567f1eb7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|52116014|1800799024|56012099006|11063799006|6133799003|18002099003|22082099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261009223027099003|261021123027099003|261022105027099003|261102130727099003|261102123227099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	PmmidoARzIWrhvzprNDoZ1nRvRc+8cGf59NS6g07W0Uwn7OD//bcySopF2KUMPoUcIx/JU4w20yo+Mfp3qNNRdKzIx/mMMGX5r/q380IHxPpV+AZjTINJ4WJYUatmKUF0XzpBfvWvY9VexhpY4PvUbljls8oOcrwUzzvvhlzdj8KyBYIp67IJsie4tjOPo2H7m+/RdWTabXanra4CZkjCD3hPTCYTLCPKmyRchbSfeqKr38hOtB4bt/c8oyKPBSpVfnE9+NAgIh3oqJFkNqbS/0EgU7jTl6RTesIZ2kt6hLnQHB5+u4y2gVxszBC6Fj8hlMmK9OhC/X6hoEjI10qM9xV0IygeTcLBZz22MFDerGTuuYLBxrChRNnJNPLTxoXi3KupL3CJZLRrrxvRi/1WAgBFcPx6Uux3goJ1JQR43fpuKRlnOqu1LlDBzdzAHQ7eUEWIkF80fVz4tHsiUYsVlcqy1YgDUTc0PAvSkkyUdnOoa5/Z3Rep0xh53n1MNggD0y3YMlpBDhbE5DBIRHgqlvY1zvURPKbD1e0UZaOUxUarYiPtZZWzL6F799BmUsCyhHzoaiBTqqvslmgoiT9bRjav9jQ5HNDCDRVrd8A6PSl8hlfitrG3KBbSYSLcmJst5fN2b8XDnPc+Z0uAiSqo3e1aGK04NoTXZCFQpf46ub8Kr/NkinmNhan5/flexe4WbpalfxONWwM4D/Wrn2RTY3k6UNEORZwU5sDSOkPsdo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(52116014)(1800799024)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022105027099003)(261102130727099003)(261102123227099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3KXk/12DNsW1BvqgCPh1v2ZL+idQk8LJRBXwrfeaGn5tkZquEITPg48ikH/E?=
 =?us-ascii?Q?NwxWMXtjGJqTblTt8uplKAC4asotxRP5QEjpsmLHvxbLG7E81xs6t0jWTiRz?=
 =?us-ascii?Q?aHnOuNGyt09S9O7KoWhc7XCTFlM7mYHX6GmlNodzGpf/QJ4BaxWWjlpZiy5S?=
 =?us-ascii?Q?flYzC0KOkZX4MHhofgZ8WkMurzvRfeyFJ+4+Kf+/iQ29TSvbuSwKwwOSt9Zg?=
 =?us-ascii?Q?nMz3kfdSNd4qupVrfGGAjoEknRYJpBaEFAhiNUydhMILeJt2PPp4lUibEOl9?=
 =?us-ascii?Q?HITcXl7I1iArIkoqu+RvWz/o3vExzKJ7kXMc/uHIxs38H9dYFIuLoiZmyFow?=
 =?us-ascii?Q?VPxwegK2q5Csvdv0CMmo/HOZTjoLxeCRagT2I8/OBWBv08JQxZb1JDg/mvYX?=
 =?us-ascii?Q?bhRnQVNjs8ZO8DexaiUFXa+rEhjQbOEy9PIGE9VSixnzEz0eqbs7iZq5A+Sf?=
 =?us-ascii?Q?H4oKzSZ0xrRF9j4uD/Kik2Vdr9ZpkNwnSgqkQc/tYCoEGPqsO8ahWa0+ehKI?=
 =?us-ascii?Q?piLKHarJcZUn3Ihv9wBcIbgClW4Q0b1t02j8mhzg72/oFALFUyYqHfQcjsUL?=
 =?us-ascii?Q?uXfKhadK5Sz8zv4l0pYjWTDVJSs/w/BCHS5q9FbGRPIsaiavAdb1DndB17gf?=
 =?us-ascii?Q?+ONQXULTSLACmsA90GyrrgirP+Ho8l2gexjnnePi8A7qyQDwSffPn+S1xDrs?=
 =?us-ascii?Q?jMoGsAtQnuWh8wWq1Jl9mZDrJgxzG1XUFX5YMTZXh9isqwHQHSKrHvp6/HDB?=
 =?us-ascii?Q?T/hOH7qehEOqvKdjoj8E+Ns9Y+rlimZ6yA+X388SaaSfFDQiLVX+SK/QC8k6?=
 =?us-ascii?Q?65LKZPzR+XRDKj+Cw7O3avPcSM1fU/fu9wd2abQ82nufh0koZhQ62ekwxyhz?=
 =?us-ascii?Q?Aeu4lSvTmcD5Wwo2sk2c2qPPUiyatUFb0rSVIYPDsCcrJfwkMrleAQM2xAm7?=
 =?us-ascii?Q?6inXwge9r0h8OBAy6NwVdJLWkUfT9u/3vffnljMeDEjWhaeCwMkwi04VXqVQ?=
 =?us-ascii?Q?LRyuOvDdUP1TZM1CqSnCQ/+8wxUwZr6f+tM36PXwpXMwbeJZ3mtUEO9Ej4Oj?=
 =?us-ascii?Q?9n1FOmGEPowHxDce63Lcs5BUSZy4icqz+bUsuMlgGZHsIJgK1xuo01hOiK8u?=
 =?us-ascii?Q?0cELPK3/DJcoDdm+NKAExDi8Ir6CgQpwbWnjz70kMUJQB3k/TXrryQc/cMw3?=
 =?us-ascii?Q?8AhsV8myKQE5IRNLd+fWIjaQ/8wP4mWwTESOak4huuKSYntIUzM6hUBdZKR7?=
 =?us-ascii?Q?oZ0nVtbuZiYOLUdnsB1HKVb0jjSezEm0gmQpt8USwmFWakdhYLTPYK1rQpaG?=
 =?us-ascii?Q?/zXAOfOylKAF077cMfgQ+KWAHXNV2gTUwE2W3YHamQ47ddpLHmvLKZglWDrQ?=
 =?us-ascii?Q?tQupsRwzPHUA1kXsAAsqbBADgKBZeTGYN78legh+fEOn/bmGGJft1Sg4CK0o?=
 =?us-ascii?Q?AAMbkKl0DCnZ8ZJ7+ZrJnb9i4vbQqLnW3NuTzFVeW3E2CBgaeGbiiYMMiTyE?=
 =?us-ascii?Q?CPhNp4wPZQ5OswXFSpBtGors0U9KwczwF6XYkqlufjuaYdHWTxAtk2OuWbAx?=
 =?us-ascii?Q?N7lPTsOz755RAqhtexRshslWsRn5rjvhxTZnrtSBAKbsLqg/LoBSZYprI5te?=
 =?us-ascii?Q?P5VVe4sPTrCU5QXZd8VDnhR5HeT6e/KyeMen+8/nU36YFsZhXftseAfUk40Q?=
 =?us-ascii?Q?cXlWyKV31EBULq5yrqJfaBNfbwyh6+b5PUAK0BlZQGjpt4Tmntz8qslQHp9T?=
 =?us-ascii?Q?7M6rUAm5JlYNjGtpz4od1CDulQepD4Xwn1Jo1lHqCHOCWTRprHCG?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfa888f0-ae36-4fdf-dbcb-08df567f1eb7
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:33:28.6800
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b/KqLeS4GUyI349YPOsevVcng/PfHpPzCink9D/tV334IqFk1a08eMUj2yILoAla1zmCejTs6Smy5iAjjVyz7QItamyNn+DXz+QcuremPCBlcbr9xhRHrLNZn/KmPFUG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9607

We don't need to have card related function in soc-devres.c.
Let's move it.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  2 ++
 include/sound/soc.h      |  1 -
 sound/soc/Makefile       |  2 +-
 sound/soc/soc-card.c     | 15 +++++++++++++++
 sound/soc/soc-devres.c   | 25 -------------------------
 5 files changed, 18 insertions(+), 27 deletions(-)
 delete mode 100644 sound/soc/soc-devres.c

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 711495ada8b64..c8d0cacbee731 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -13,6 +13,8 @@ enum snd_soc_card_subclass {
 	SND_SOC_CARD_CLASS_RUNTIME	= 1,
 };
 
+int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
+
 int snd_soc_card_add_controls(struct snd_soc_card *soc_card,
 			      const struct snd_kcontrol_new *controls, int num_controls);
 struct snd_kcontrol *snd_soc_card_get_kcontrol(struct snd_soc_card *soc_card,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 7bc117d3fbbde..b8703e4ee66bf 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -428,7 +428,6 @@ struct snd_soc_jack_pin;
 #include <sound/soc-dpcm.h>
 #include <sound/soc-topology.h>
 
-int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
 #ifdef CONFIG_PM_SLEEP
 int snd_soc_suspend(struct device *dev);
 int snd_soc_resume(struct device *dev);
diff --git a/sound/soc/Makefile b/sound/soc/Makefile
index 0126272811b80..4ba92278b80f8 100644
--- a/sound/soc/Makefile
+++ b/sound/soc/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 snd-soc-core-y := soc-core.o soc-dapm.o soc-jack.o soc-utils.o soc-dai.o soc-component.o
-snd-soc-core-y += soc-pcm.o soc-devres.o soc-ops.o soc-link.o soc-card.o
+snd-soc-core-y += soc-pcm.o soc-ops.o soc-link.o soc-card.o
 snd-soc-core-$(CONFIG_SND_SOC_COMPRESS) += soc-compress.o
 
 ifneq ($(CONFIG_SND_SOC_TOPOLOGY),)
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 067454e53ab54..dc696b0eb0016 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1326,6 +1326,21 @@ void snd_soc_unregister_card(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_unregister_card);
 
+/**
+ * devm_snd_soc_register_card - resource managed card registration
+ * @dev: Device used to manage card
+ * @card: Card to register
+ *
+ * Register a card with automatic unregistration when the device is
+ * unregistered.
+ */
+int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card)
+{
+	card->devres_dev = dev;
+	return snd_soc_register_card(card);
+}
+EXPORT_SYMBOL_GPL(devm_snd_soc_register_card);
+
 static const struct snd_soc_dapm_widget simple_widgets[] = {
 	SND_SOC_DAPM_MIC("Microphone", NULL),
 	SND_SOC_DAPM_LINE("Line", NULL),
diff --git a/sound/soc/soc-devres.c b/sound/soc/soc-devres.c
deleted file mode 100644
index 431bb366468ac..0000000000000
--- a/sound/soc/soc-devres.c
+++ /dev/null
@@ -1,25 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0+
-//
-// soc-devres.c  --  ALSA SoC Audio Layer devres functions
-//
-// Copyright (C) 2013 Linaro Ltd
-
-#include <linux/module.h>
-#include <linux/moduleparam.h>
-#include <sound/soc.h>
-#include <sound/dmaengine_pcm.h>
-
-/**
- * devm_snd_soc_register_card - resource managed card registration
- * @dev: Device used to manage card
- * @card: Card to register
- *
- * Register a card with automatic unregistration when the device is
- * unregistered.
- */
-int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card)
-{
-	card->devres_dev = dev;
-	return snd_soc_register_card(card);
-}
-EXPORT_SYMBOL_GPL(devm_snd_soc_register_card);
-- 
2.53.0

