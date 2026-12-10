Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880762;
	b=COIH7fKKR9UCh1IhXSDWkt/PAJBadBypDSrHTPbmR1M+Sp8DfBpngOb2oTWSBybmG0+F
	 CMRzNFrZogA/5gDrvSPFIMaQezJpM1pwOS+ly+xUSCHKsy+k1m7FcPMNwInkBVgpOU6nb
	 fqTJdxWP7v6ly2IjtLbFE6+xYkrQtKub5fsG0i92nrUphYP0ylNnC7sdodbtYT7z+cmJ5
	 5dT6SyitZK6ZyJIknFl+tNSezJMZUZNsys+ZYv7DDBXQg3hp8PF0to9DnUO+YQUQNcKKt
	 7cqlVc0g59zNIahlAIQ9yA/7y39ZZ6Led5phPou69RfFcTmZ96ZxSIH8CDWDAmgZPDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880762;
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
	bh=PME+rCHfU/t86Xig8IL621exTFN+IrmXQ208AgQ6EEA=;
	b=cCd28+ApE+CkOuU5X8c0ElctUXE7+xwr53P3+QcU+J2JH+ZHzFWGltaTITESIFZNt25m
	 QVwcJCr2GKMDPNAfiBRNFurS9DFbT30shnnQUAKMNc1Hsxo4toRA4P4Kt6CR1kD5EESJq
	 Jp8lTfSlSydeWGjFiRGn5A9RRVtIPXM4bNJ/d+gGRRNEvxpSGrSNdpNpaJ8kdoRNl4MUS
	 hi7MwWdSon827bUq0HBBnzbu1VFUDhegYC6BXWCt9BDY58vmT/93PguoUJ5OcwSVydVuH
	 J3+nKos9I/Vld7xw4QzZ316zfrdIw4zyVISGqG0oGLm6ETonXm01vl4T4hzVpjIcW4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=iVYhNRWB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.28
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010028.outbound.protection.outlook.com [52.101.229.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D737606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D737606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=iVYhNRWB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WjVQDFiIUMnN2i+EHaPI5VB0jsqWdWl55RaK/b/vYVGSw2Nw1OIHmwDXVCanxyq1OK4BPanNqDrt0N6+ZdiR36w7Y4KGTluxbKTSaLDuNoeK2NvkSOQqe1s7QrbAqls8hLAPIQT6QwF/apkw3yTRUeASeu71gAdHB1wm/KW4rhZ0h4GpSxvtgBu89ThN0A2cdyeoMIrfbQk0YX+RAXpYgR36VBRKWuX5+W0G1iDpy3Ffnudc42O0EaATORjTRKTIsfYqzNiuS7WcwSy7Wvm/PvDOreLKLGnzV2D6QqMdg2Ovi59MOubnwKlqvLIm8tvog4IvBJqbT1aUqW5pIRwNbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PME+rCHfU/t86Xig8IL621exTFN+IrmXQ208AgQ6EEA=;
 b=lnf+G8nZ0m8NSr60BqYWaJR0LgV0vbWyW+vsfGZ5GaXU5D7QlPNb6nzj6cB4VxawkuEEBCEi7rsUkby6DTu1bSVIJ4C0SAd1e4r+evWstynWc6EEGXr2qyGRQj0Px4HlmPLSPVcvhLlIbVMurWssED0g64XfO8suhykM9L9oJ4CGZ2OtwvAaJ3th0DRv9Pau6IIuDinQoU8SaWx0VqsJHNYM1eEabSQjZObsJIBISh6xIzW9nxYDMqpujwDevpWk2YdE+EuZg2Eu8XWdeaVZzGPY/1WKtRyu52DEejUeq0xfZPuhT37TeqRuvOg/PFuFzOicm0KI0yaSIqqupGTDog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PME+rCHfU/t86Xig8IL621exTFN+IrmXQ208AgQ6EEA=;
 b=iVYhNRWBVwI092Ig8l8PNJbg39apqk6lZ77CvjiVysSsHk1Je0nqfa8P8L3LBsfzkbHH4MV9aP3Y9qdeQxXdXze4LTDv34VWpzPJ/Xz5BgpK03zAG0lmFisLVQxW+iS0Fpv6wMgL1RcoJxszZKt7bPHXpjUVgtUfIT4xcrqxVjA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB15469.jpnprd01.prod.outlook.com
 (2603:1096:405:284::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:32:40 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:32:40 +0000
Message-ID: <87ld5x4s5k.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 08/23] ASoC: soc-card: move snd_soc_card_{set/get}_drvdata() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:32:40 +0000
X-ClientProxiedBy: TY4P286CA0123.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37c::13) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: dfee6554-9ab9-4675-b2a9-08df567f01ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|52116014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|38350700014|22082099003|18002099003|261102130727099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	wrv6cDrtJTs9rlkYfh75n1rVa6q4cBh57gM69n7zoh5oNBnyxWxXmEXFQlNvjE7wuDR9Y6aUGKPX5n0zv48CK/YZdl7VP1qrUDJ+5QUsFXEvXU4Isqxb0lusGDQ1NTy0Y/OSmC9MFBEo+hTWpLtzYXLgAAiEfdwkWyzojS4v8NTwNiez32a/UTiKwdA58PaezRCvHtkTA2+RBOiZwMS8s3hubYPVz71zFiQaw1+rJyBe/9BlWRbswWn9Trs3N9WT6nsu0zI5BR6/ib8CsfMOKEwv6gcTyrN1W8gayfp8k6G3Q07O4z7bm7meIDyk1PKdrkDqKfUQwqMh1pefhiWaKiVlcRj5aeqOKYyaHxgIFhOlBwDERdUeZsXYxK+yQJMdCP8S9h9vcoH9dRWs19whOVrZ4LHK2BtRVB7pLxANm3mCEw46t2dOl7bXZuQLdhUMvMwaZlh9o5iQAFY5iScP+kHGeCNJIWn7gMZwtWlFj2y248jK4IuFOVxWcetqLwZAtBUPiYl4ZtNIxIHzdbIDSUBGpZBUsZNSAhmGsRXR1SnOmKEtVObQkWosTwzzGvv7rf1y7EL1EAOnU9CXXeWj5ms+rqVGsWEFjeSmGdUdHEVtTTXsUV0UeiImWICsFtRJtRpiHOZWtnkGz3L+6zGIRK3WdqGNd0mxG31jHW45Kph6ID+kOcb0UaVhM6xAcrCgY1GcL6y8c52tdGc7cj0ET5/SE+pTCGTS6tGF+FWG/S4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(52116014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(38350700014)(22082099003)(18002099003)(261102130727099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?S5Ig+dyKxTOjsvEhX16da/aHTbpCgz5fs2WCyD3KZxqmfimQQDDDonUD8C1A?=
 =?us-ascii?Q?8oUd0ekryaTTKVRkMGQ7MU+exv9L5a6HyXmUt2YT9TR4xAjcVH3YzxCupOuY?=
 =?us-ascii?Q?op/EWKpS9Cfl5CP7MaY+j9LbXzWqpctgdlwgbodM6ouxsn4oQfvZr1nxzroQ?=
 =?us-ascii?Q?E+XJmq0jRbWpa36Tu62Wu/1voI+1xIk6uwfd8lZ5IfrnlTubM658yODD6TOM?=
 =?us-ascii?Q?S4H1Lm1op95pS7FK9vlQQQPkb3c1xHnf0oNBe136aTR6rTQkNgVZiJu5PVMH?=
 =?us-ascii?Q?XXAkdpmBU5/QxbjQD9IKXO5XiO3+/Iay1fZsffUzcFGZLEHd51CP4U4/IZAn?=
 =?us-ascii?Q?+/d8lFovaYevPMiI4duZ2uLoT8ZjztvYKMmVY2yJV0fzz/8a6bsa1gYbYQeP?=
 =?us-ascii?Q?syApRGdBh8QIG6t1WZrQ2cG28GHbkWQ6YdrB5nhC8WZNW4EYCVaGJA2wBOOk?=
 =?us-ascii?Q?j5efxojc2LL3ZlVUN4/+aTpv0FPdNPSMrpImyp3L9Xtq01pCQ9cQ+FMnIQ0K?=
 =?us-ascii?Q?BYpkH3Du8Gb9cnU150LXOkLT5FhHXPTmkVdsUiWSS+Yas6legw0joKxqnXhN?=
 =?us-ascii?Q?ERPXOzBDkNJOQzwslaBLmvGfUYeiUrOvb0753H3wlcTfCQKEVeJFRnPZ9EIX?=
 =?us-ascii?Q?/90uTtzLk1lTqAiphLMzGjVzls4AOD4gC3i01kjuIFZbLBPhsNARjIgyAqIZ?=
 =?us-ascii?Q?sDhAfrAHPbqcqefgZXqpkFYoW/LlC9BnVBX4iRUS0zwmRlqRcoGsKOlZX9pV?=
 =?us-ascii?Q?4giMRgS4kOOV+adpHlqETS8LN0DeMlj3BuzeCSiH20OalqVXd9wvpc5+Ktxj?=
 =?us-ascii?Q?e9QgCh3Uex6v1/k2Ay8NYa/gnEWl9zMY5CcPsQeyhl3+XX/NQfEGZ/DyrtjV?=
 =?us-ascii?Q?oEvLQjSjYdEOMQvXBLZ8RtwEFrzMci6Wxvs68o1udCSVvYK4uKTEtp+gKT0n?=
 =?us-ascii?Q?PS3ESPoFmFR7WcY+vax8DVJyX5hXTwaZ8wrvnS+UvEk51MqPWrbPC6VF/tDo?=
 =?us-ascii?Q?0Cnf9lKTOnr+vQF2sDLlsXD1vNPVQ9Yhg8hGu2c+JgaV6HK3UsiTWn5njTaC?=
 =?us-ascii?Q?4t7gZrN7BoBZPfsh875F4Ip7022XrhIa0yl5DghMc2BAsPFEeK+ldu4nh8Yw?=
 =?us-ascii?Q?WquPudEtG7FWMzR7gf6S7NC/h0JVYZ+TKHvRoi5J24+BU+QUbRuANhfq5zkj?=
 =?us-ascii?Q?xCuVboQk+Fn+OIFZlyi4BuGWp4bNhm8YWWs4EycHhQBZuylgJ4ifZD8Ox10h?=
 =?us-ascii?Q?V0AGHtjeQwc2La0cckSHiUx9iW8b3ArDYYJ8BiLD5N01KwrKBBZk4HOjPCRz?=
 =?us-ascii?Q?LmEvBK2ZTCj1ssZw/IlyKeR/5EEvRuB0ONWt/ZtrR7yMa0MhIEeXSyn9BZNr?=
 =?us-ascii?Q?ujxGVPP8C6n3zfYoTdpV3XuNCb03WQOMs1aLbZQClZx70lb7gp4PCq12VEa+?=
 =?us-ascii?Q?dGgT1eGOBFnh5LjX8nBaJ8FPbiDwr81QWLWqBD3RdrI/Yy0/5FgeN5B8VpxM?=
 =?us-ascii?Q?KGfFlBTMAJY6aKTkM9xv8xWoEMwCdItsjanGfMh0K84iwcnFR7yOhdE/7HVJ?=
 =?us-ascii?Q?1r9lnxe3V/CZu03OqaSHCnaVYd/oTUHJkWZA6wpDqEpvxC7TDNp8bMLYCAxB?=
 =?us-ascii?Q?VFGAyoFMpXHIJjsXmNLADeYwM10WSw1uwouuRaRIZgQilugC7BwnfpEUeAQl?=
 =?us-ascii?Q?7MqVW5aWQgrV5eev06hQRhfgTD00XtirJ8YKU4RVENP+blVao0GR4Zhs74Ck?=
 =?us-ascii?Q?3ijzSQFttMVsS9g4b/f3GYBSOY/pt0ch65X7CFZv6gdb6NGvnv3E?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dfee6554-9ab9-4675-b2a9-08df567f01ed
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:32:40.3881
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QZS3Mo2Jt2Dc2sx5Y97bBBx4WYPIaek4Hx1aVJ7Wz2eFhLvz3ft7fco1shJ48qvS1GZ1ocsH6j+tp4cyk88syNOS4v0gqehhaWA6J6+WZbOGfo3Ewy5RPIrtiRJ+pYjr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15469

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_{set/get}_drvdata() to soc-card.c

Because it is not drvdata, the naming is confusable.
Let's rename it to priv instead.

It renames function name
	- snd_soc_card_{set/get}_drvdata()
	+ snd_soc_card_{to/attach}_priv()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h                      | 18 ++++------
 include/sound/soc.h                           |  2 +-
 sound/soc/amd/acp/acp-legacy-mach.c           |  7 ++--
 sound/soc/amd/acp/acp-mach-common.c           | 35 ++++++++++---------
 sound/soc/amd/acp/acp-mach.h                  |  2 +-
 sound/soc/amd/acp/acp-sof-mach.c              |  4 +--
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c |  2 +-
 sound/soc/atmel/sam9x5_wm8731.c               |  2 +-
 sound/soc/samsung/bells.c                     | 12 +++----
 sound/soc/soc-card.c                          | 11 ++++++
 10 files changed, 51 insertions(+), 44 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index a4452009d414a..0a681c115edce 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -85,18 +85,6 @@ static inline int snd_soc_card_get_pci_ssid(struct snd_soc_card *card,
 }
 #endif /* CONFIG_PCI */
 
-/* device driver data */
-static inline void snd_soc_card_set_drvdata(struct snd_soc_card *card,
-					    void *data)
-{
-	card->drvdata = data;
-}
-
-static inline void *snd_soc_card_get_drvdata(struct snd_soc_card *card)
-{
-	return card->drvdata;
-}
-
 static inline
 struct snd_soc_dai *snd_soc_card_get_codec_dai(struct snd_soc_card *card,
 					       const char *dai_name)
@@ -118,5 +106,11 @@ void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
+void *snd_soc_card_to_priv(struct snd_soc_card *card);
+void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
+
+/* REMOVE ME */
+#define snd_soc_card_set_drvdata	snd_soc_card_set_priv
+#define snd_soc_card_get_drvdata	snd_soc_card_to_priv
 
 #endif /* __SOC_CARD_H */
diff --git a/include/sound/soc.h b/include/sound/soc.h
index a6439871c229e..bdd9085b213a3 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1063,7 +1063,7 @@ struct snd_soc_card {
 	unsigned int component_chaining:1;
 	struct device *devres_dev;
 
-	void *drvdata;
+	void *priv;
 };
 #define for_each_card_prelinks(card, i, link)				\
 	for ((i) = 0;							\
diff --git a/sound/soc/amd/acp/acp-legacy-mach.c b/sound/soc/amd/acp/acp-legacy-mach.c
index 731608c4c0bc2..064e24760ce00 100644
--- a/sound/soc/amd/acp/acp-legacy-mach.c
+++ b/sound/soc/amd/acp/acp-legacy-mach.c
@@ -139,14 +139,15 @@ static int acp_asoc_probe(struct platform_device *pdev)
 		goto out;
 	}
 
-	card->drvdata = (struct acp_card_drvdata *)pdev->id_entry->driver_data;
-	acp_card_drvdata = card->drvdata;
+	acp_card_drvdata = (struct acp_card_drvdata *)pdev->id_entry->driver_data;
 	acp_card_drvdata->acpi_mach = (struct snd_soc_acpi_mach *)pdev->dev.platform_data;
+
+	snd_soc_card_set_priv(card, acp_card_drvdata);
 	card->dev = dev;
 	card->owner = THIS_MODULE;
 	card->name = pdev->id_entry->name;
 
-	acp_asoc_init_ops(card->drvdata);
+	acp_asoc_init_ops(acp_card_drvdata);
 
 	/* If widgets and controls are not set in specific callback,
 	 * they will be added per-codec in acp-mach-common.c
diff --git a/sound/soc/amd/acp/acp-mach-common.c b/sound/soc/amd/acp/acp-mach-common.c
index 529f792e27c3c..3c89436c0c0b7 100644
--- a/sound/soc/amd/acp/acp-mach-common.c
+++ b/sound/soc/amd/acp/acp-mach-common.c
@@ -124,7 +124,7 @@ static int acp_card_rt5682_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_component *component = codec_dai->component;
 	int ret;
@@ -187,7 +187,7 @@ static int acp_card_hs_startup(struct snd_pcm_substream *substream)
 	struct snd_pcm_runtime *runtime = substream->runtime;
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	int ret;
 	unsigned int fmt;
@@ -221,7 +221,7 @@ static void acp_card_shutdown(struct snd_pcm_substream *substream)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 
 	if (!drvdata->soc_mclk)
 		clk_disable_unprepare(drvdata->wclk);
@@ -232,7 +232,7 @@ static int acp_card_rt5682_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	int ret;
@@ -371,7 +371,7 @@ static int acp_card_rt5682s_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_component *component = codec_dai->component;
 	int ret;
@@ -436,7 +436,7 @@ static int acp_card_rt5682s_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = substream->private_data;
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	int ret;
@@ -601,7 +601,7 @@ static int acp_card_rt1019_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	int ret;
 
 	if (drvdata->amp_codec_id != RT1019)
@@ -630,7 +630,7 @@ static int acp_card_rt1019_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = substream->private_data;
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai;
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	int i, ret = 0;
@@ -767,7 +767,7 @@ static int acp_card_maxim_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	int ret;
 
 	if (drvdata->amp_codec_id != MAX98360A)
@@ -796,7 +796,7 @@ static int acp_card_maxim_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = substream->private_data;
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	unsigned int fmt, srate, ch, format;
 	int ret;
@@ -904,7 +904,7 @@ static int acp_card_max98388_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	int ret;
 
 	if (drvdata->amp_codec_id != MAX98388)
@@ -984,7 +984,7 @@ static int acp_card_nau8825_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_component *component = codec_dai->component;
 	int ret;
@@ -1039,7 +1039,7 @@ static int acp_nau8825_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	int ret;
@@ -1263,7 +1263,7 @@ static int acp_nau8821_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	int ret;
 	unsigned int fmt;
@@ -1359,7 +1359,7 @@ static int acp_rtk_set_bias_level(struct snd_soc_card *card,
 				  enum snd_soc_bias_level level)
 {
 	struct snd_soc_component *component = snd_soc_dapm_to_component(dapm);
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	int ret = 0;
 
 	if (!component)
@@ -1402,8 +1402,9 @@ int acp_sofdsp_dai_links_create(struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link *links;
 	struct device *dev = card->dev;
-	struct acp_card_drvdata *drv_data = card->drvdata;
+	struct acp_card_drvdata *drv_data = snd_soc_card_to_priv(card);
 	const struct dmi_system_id *dmi_id = dmi_first_match(acp_quirk_table);
+
 	int i = 0, num_links = 0;
 
 	if (drv_data->hs_cpu_id)
@@ -1612,7 +1613,7 @@ int acp_legacy_dai_links_create(struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link *links;
 	struct device *dev = card->dev;
-	struct acp_card_drvdata *drv_data = card->drvdata;
+	struct acp_card_drvdata *drv_data = snd_soc_card_to_priv(card);
 	int i = 0, num_links = 0;
 	int rc;
 
diff --git a/sound/soc/amd/acp/acp-mach.h b/sound/soc/amd/acp/acp-mach.h
index 7177d3fd96192..db7cc20b262f4 100644
--- a/sound/soc/amd/acp/acp-mach.h
+++ b/sound/soc/amd/acp/acp-mach.h
@@ -24,7 +24,7 @@
 
 #define ACP_OPS(priv, cb)	((priv)->ops.cb)
 
-#define acp_get_drvdata(card) ((struct acp_card_drvdata *)(card)->drvdata)
+#define acp_get_drvdata(card)	((struct acp_card_drvdata *)snd_soc_card_to_priv(card))
 
 /* List of DMI quirks - check acp-mach-common.c for usage. */
 #define QUIRK_TDM_MODE_ENABLE 1
diff --git a/sound/soc/amd/acp/acp-sof-mach.c b/sound/soc/amd/acp/acp-sof-mach.c
index 1e80294ce3231..bebf9aa97a998 100644
--- a/sound/soc/amd/acp/acp-sof-mach.c
+++ b/sound/soc/amd/acp/acp-sof-mach.c
@@ -105,10 +105,10 @@ static int acp_sof_probe(struct platform_device *pdev)
 	card->dev = dev;
 	card->owner = THIS_MODULE;
 	card->name = pdev->id_entry->name;
-	card->drvdata = (struct acp_card_drvdata *)pdev->id_entry->driver_data;
+	snd_soc_card_set_priv(card, (void *)pdev->id_entry->driver_data);
 	/* Widgets and controls added per-codec in acp-mach-common.c */
 
-	acp_card_drvdata = card->drvdata;
+	acp_card_drvdata = snd_soc_card_to_priv(card);
 	dmi_id = dmi_first_match(acp_quirk_table);
 	if (dmi_id && dmi_id->driver_data == (void *)QUIRK_TDM_MODE_ENABLE)
 		acp_card_drvdata->tdm_mode = dmi_id->driver_data;
diff --git a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
index d0ba8418252b9..63803ae033473 100644
--- a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
+++ b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
@@ -434,7 +434,7 @@ static int acp3x_es83xx_probe(struct snd_soc_card *card)
 		struct acpi_device *adev;
 		struct device *codec_dev;
 
-		acp_drvdata = (struct acp_card_drvdata *)card->drvdata;
+		acp_drvdata = snd_soc_card_to_priv(card);
 
 		dev_info(dev, "matched DMI table with this system, trying to register sound card\n");
 
diff --git a/sound/soc/atmel/sam9x5_wm8731.c b/sound/soc/atmel/sam9x5_wm8731.c
index 9d168f408faba..1ba7ea712b486 100644
--- a/sound/soc/atmel/sam9x5_wm8731.c
+++ b/sound/soc/atmel/sam9x5_wm8731.c
@@ -178,7 +178,7 @@ static int sam9x5_wm8731_driver_probe(struct platform_device *pdev)
 static void sam9x5_wm8731_driver_remove(struct platform_device *pdev)
 {
 	struct snd_soc_card *card = platform_get_drvdata(pdev);
-	struct sam9x5_drvdata *priv = card->drvdata;
+	struct sam9x5_drvdata *priv = snd_soc_card_to_priv(card);
 
 	atmel_ssc_put_audio(priv->ssc_id);
 }
diff --git a/sound/soc/samsung/bells.c b/sound/soc/samsung/bells.c
index fc4963d3b99bf..c0c5b8edc795a 100644
--- a/sound/soc/samsung/bells.c
+++ b/sound/soc/samsung/bells.c
@@ -55,7 +55,7 @@ static int bells_set_bias_level(struct snd_soc_card *card,
 	struct snd_soc_pcm_runtime *rtd;
 	struct snd_soc_dai *codec_dai;
 	struct snd_soc_component *component;
-	struct bells_drvdata *bells = card->drvdata;
+	struct bells_drvdata *bells = snd_soc_card_to_priv(card);
 	int ret;
 
 	rtd = snd_soc_get_pcm_runtime(card, &card->dai_link[DAI_DSP_CODEC]);
@@ -101,7 +101,7 @@ static int bells_set_bias_level_post(struct snd_soc_card *card,
 	struct snd_soc_pcm_runtime *rtd;
 	struct snd_soc_dai *codec_dai;
 	struct snd_soc_component *component;
-	struct bells_drvdata *bells = card->drvdata;
+	struct bells_drvdata *bells = snd_soc_card_to_priv(card);
 	int ret;
 
 	rtd = snd_soc_get_pcm_runtime(card, &card->dai_link[DAI_DSP_CODEC]);
@@ -138,7 +138,7 @@ static int bells_set_bias_level_post(struct snd_soc_card *card,
 
 static int bells_late_probe(struct snd_soc_card *card)
 {
-	struct bells_drvdata *bells = card->drvdata;
+	struct bells_drvdata *bells = snd_soc_card_to_priv(card);
 	struct snd_soc_pcm_runtime *rtd;
 	struct snd_soc_component *wm0010;
 	struct snd_soc_component *component;
@@ -422,7 +422,7 @@ static struct snd_soc_card bells_cards[] = {
 		.set_bias_level = bells_set_bias_level,
 		.set_bias_level_post = bells_set_bias_level_post,
 
-		.drvdata = &wm2200_drvdata,
+		.priv = &wm2200_drvdata,
 	},
 	{
 		.name = "Bells WM5102",
@@ -442,7 +442,7 @@ static struct snd_soc_card bells_cards[] = {
 		.set_bias_level = bells_set_bias_level,
 		.set_bias_level_post = bells_set_bias_level_post,
 
-		.drvdata = &wm5102_drvdata,
+		.priv = &wm5102_drvdata,
 	},
 	{
 		.name = "Bells WM5110",
@@ -462,7 +462,7 @@ static struct snd_soc_card bells_cards[] = {
 		.set_bias_level = bells_set_bias_level,
 		.set_bias_level_post = bells_set_bias_level_post,
 
-		.drvdata = &wm5110_drvdata,
+		.priv = &wm5110_drvdata,
 	},
 };
 
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 7b61ff2b14fd1..1c2665801b752 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -33,6 +33,17 @@ struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_dapm);
 
+void snd_soc_card_set_priv(struct snd_soc_card *card, void *data)
+{
+	card->priv = data;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_set_priv);
+
+void *snd_soc_card_to_priv(struct snd_soc_card *card)
+{
+	return card->priv;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_to_priv);
 
 #ifdef CONFIG_DEBUG_FS
 static void snd_soc_card_debugfs_init(struct snd_soc_card *card)
-- 
2.53.0

