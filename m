Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212106;
	b=kbmxCm2gMv43Un9q+/0cNGlQZqeamTg5ROPFL2EbJnkvmWRMLMZgBkb29reG7f5DdiHC
	 JlxAbh4ouZSHoKLlGWFuqNehDjFmgWnDAdz04NIuViE5MuXjTC+oQ81/OExoNKcNuWqp8
	 ZrqzyAeyjn54xIU4dYlVimw3S+oIIhuzo1ZuXPoYejiQ2JhsfLBFYMzJ8Qr9+7FblAh1+
	 bdxZ+L5Hzo7dZWtGVBixtg/48Q/VMRdkPVEmL35OvlEUxA88bSsm4HGgF+ICNyiwL/J3h
	 pFLU2MAUbGffiNoY8HSM6t711vNBG6MBs8pQuF3a3FlxMZD3bOw/b4YJTpXcxB2STUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212106;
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
	bh=iyCccXs07o2TV1+rM0jAUG6adMHwEgepIOkHOl6B9AU=;
	b=siED6XlVdurHnKyJwSZrh3PWrGSGftrro8jtjeEvE0B19XSkp/5QI8H8M2+O4Dx8w8Hx
	 zIwsRAtpTCd8AOUDUuAx/szMr3AmwqfkIL9HIrt7xpyW5bF73nxEAYejnSxRVy4UJHGvl
	 B7+Nngyp4+Z+uq5in+rMBupB8jMwRmhxyFhvejSsOo50GvPYGBwBu568hjbL4PX+12oYk
	 Ci7iEYYzgBGf1g5TN1gkPV5ZdgeWx4guLhsAitZXDYfVC0pRoSOHW1ttQXlbD+9ggY/OE
	 /jm51vcz8b7fPjgr8SxS39M24YS0bS5LovFXSNpr9KR40nrNHqtfkAaoxKqiFpLr+1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YHJCWIRb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.22
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011022.outbound.protection.outlook.com [52.101.125.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C681606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C681606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YHJCWIRb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gWHxmwZAAmHM5ud4x9su2ndUWA5kcRq0vR//BiXtbp5TOlw+YH76a/+J9XgMUPoMGoSyG+GoZYY58aR7Gj+4FfdKNJIQv0z5hY4AWggMu4xj0Zjn2KU7u5b34NHOXU6OObT2a/0jFrDFkWonb/nhy022vl4dFxsBW+n3NjeD7K3ME1XgKXTlM5dZchTMU+eRjekM9oJZOsacCemPLIACEDmY7i/8a8a4GquvW2QV4LPjVtgbSc4xrlNat945pzP6tjqlUB05+e9A58E6yKJ/n/JtB9jBGz34Pkz95zfT0Aig6Jb9U1Wpkvpi8iarqi0xeSyvoLT4/TPzkxsszod7tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iyCccXs07o2TV1+rM0jAUG6adMHwEgepIOkHOl6B9AU=;
 b=kUQ8En0bvcIgvWwV99IdKw9G1wMxLTkK/PdzeLRM+ftW5UixQGYRfF/XVtSO0GmqP3FTP2PWlWQSmzrjhCFSyrtMFt7+1eeFIPLPGN0zOON6/58b4BfbMyhPM6RH2GOQZ85kmCpBJHs7iEBZTEXy3SRCchbtfg2+hdBjV76SK5Rgh4zn7N5WBVQOdy1ZR0xzg7Befc+lzLWZLBcH5LyhxlASFM8gEeftHF6h6jLJI04TxznUziakBV2hb0CXNLreYDlBSY4ftzmDb11HvnrDfCl0zy/vBjmirMOPtj5XztjNEA1Wzu7D2uXKBPAP6VXwKK70lECIoRobxCRfWrje0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iyCccXs07o2TV1+rM0jAUG6adMHwEgepIOkHOl6B9AU=;
 b=YHJCWIRb3LhalqSF5T5sMfxasGYsCZVY0Qonx08xx7CEeYnP88xKPhiCa3Ekqy+bkDljiYNZOiIhJS5pI3hly5iajlU35yuXIYhigLP6QsQndPj1ex8X2NXEQZnZg5oWxhxVB8b7k0a+n4cuPqXPZ4eljKvy01tuH1/N/E6feX0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9290.jpnprd01.prod.outlook.com
 (2603:1096:400:196::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 01:35:02 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:35:02 +0000
Message-ID: <8733s0bq62.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 23/23] ASoC: soc-card: move devm_snd_soc_register_card()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:35:02 +0000
X-ClientProxiedBy: TYCP286CA0203.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:385::16) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 4e656785-5e4b-49e3-8ac0-08df5982790f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|260925022911599003|260925021911599003|260925021311599003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261102130727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	ZD/6vLZ8C7KHJ4KYdFo5GoA7q6hP5//pro6Gw30vOeT0zCB1uCaoFff2+HkNmQxqI7/0wz6KXFvauS15eaafOW2NdckxpfTCfCnpbkH/NK4FZt/uVVYfU2IQBJdIl5WuhCj1VUCETWhUmayERhn4ol9vHWM+Da4b74ZAkW33g6YaXse1hJ2KxNzx7ax3ZIxE6tFKT1cSGU0YHnTDJOjdRYW9jpLolJf/kj1WM4Z3MuPXpAgMnbMCrNoa1wVANe8wCH9L6/QND7L4dAcQHVmb0VZpCBJkDXb0dZSjX88k8CjhWS2UlcLqGMrlEcRkB9VYDjas+Z0uXwsQa7UwC6qftB8AJVKmewm2PcGwX/a2DLcPHLam1J7BmTk4vvzJBzFgmdNqCzVb84XMgOjfTmtN7QGPuVnHt2n3LIrCnAKeepeoJaaqEh7LMc+fgDReO1jI6sBLgHR7A4GO7/AkH9UZYlvpkUfuoy74bUYaTnqPFRfnwzOhvCBIp5zC09pu/2kC095yzv/uxuit9NMBw8uKVaOBJtirOBzQOJCL/Rd6/GtJhc1kX3eH5uGlPqe6u7oGzyMzFZSEFIGru+ba/6Z3jDLibLUKhB+Ma7ozPSyFP6B0afdse0shZyqUrrO/DhEO+9awRGvUca307RCBigPUL/SKFKvHgopOOk8sYi5UGWWMEOx7sLimyG7s3iXVzlddLSgkSeLZ7/wncUPyq1htOg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261102130727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nfZ+ngYPwBzBZI1Cn+7mDsl1euZcy4Bk48z4I8cTKNmWaloLwrRXF6egNKtl?=
 =?us-ascii?Q?E5lbMuXXNklKEJ1Lu9e0Ff5BRJyTOt7SzhDRgFZZ3OUAXBWTIj/2vv/lhSnJ?=
 =?us-ascii?Q?25bIqobni5RDGZKnJQx1AKRG8KtGIwRlsRb+JMMr91eSaMZdnphGrlGELhmP?=
 =?us-ascii?Q?La2L6XD4dNJP82oXstZQcX13dfd7+CeqSlX8nToP6cu0hxYc7hmlvfplGLOZ?=
 =?us-ascii?Q?0YuyPxHzoN7yf5K7axzEhXVpN+JeOI3TTVPka+tid2mscVruCtkJvPpvRuD5?=
 =?us-ascii?Q?oTOe/AdZSKKFocXhWyollUrN3h1XJVW8kfCjc27U/SmmRIxmdT12C6z5pGPB?=
 =?us-ascii?Q?IQxR24l+RrySX/dmyP6k1q0Z+N4zbnuejL8XjOa0+QoRAAm7Ni69SD3insSM?=
 =?us-ascii?Q?0H98jJ5DaQSX7JGvvteOd3zDO/tB3tyB72B4O0PDRZpq5zGVJlKGkZy4tl4w?=
 =?us-ascii?Q?8WsDT7a2xvV0t8tNJguq65ybgcBPYZ+o7CZyPaaRdeOErJBQahlS6X25c+9M?=
 =?us-ascii?Q?qLYJkVIQYEk9kNQOpCJSdg1hKfBEcTggUwA8JOOo99ybNKrvu6JQPE5GiHWS?=
 =?us-ascii?Q?ujFkiZmRhmrVSFHCAA7Sp4rT4AdDwNEUdmSn/FVEee7rH2aOUdKOVFTYwokk?=
 =?us-ascii?Q?xxxVc4quFCd89F1gaE4Z9UVCh0irtT2+A+jrOCIGYOYzXdIPClDZGJBxaveB?=
 =?us-ascii?Q?nMqBhzexyrCLPLVptJoOdPmCI/aTIwuS9yF5aWpcP7HMtWlIdZBJluQItbna?=
 =?us-ascii?Q?+VZamrS3nBlYhOI8verFkY+yL3jyik6Y0zX/R/dlRrQb8OMvOJyfgP/JhKUS?=
 =?us-ascii?Q?Y2CPOhlYJ9evTefbiKTyMNxvnwcoFefnBJ8MeLZasrFf4imvbGr57+YwgHDJ?=
 =?us-ascii?Q?QwO+PzxvBfYNT5AonNYoqsoIUUbGX8UlgWE6Oi1RYrXic8I2ZpABFar2VLcZ?=
 =?us-ascii?Q?2CI1qMl2PMsnEyrlEGWjWR3FHbpZtyg7sTdO7/rJH0Y/lU5mG2A9h4y3nck/?=
 =?us-ascii?Q?Ta1U7r5D1GUlKFXTMBNl06TDuAvLHoouqPPQn5lSyWel43PwfUgyW2jfOX7j?=
 =?us-ascii?Q?KzuaSMEeJ03ybJiLnj87+zd691FCs/chpTHa7Wj0adW/bPA2ZwSTPm1GyfAS?=
 =?us-ascii?Q?naPRQjB5COWebNFuKna0HaMxjeOocf3kxi85/MG8KdhC7nrJBDg00RV0pT6g?=
 =?us-ascii?Q?c8rAX8cRMg8nHDlX5PUAdZ5KQ9rbZsPgLA0txxuGq5KjvQZZHSpjfL6LrWVL?=
 =?us-ascii?Q?F7KKGOPB5ElhSvlA9q6GX0oYsqwl0tQW3KJVa0gUPO7odkPdxxbJAb1iXbZ9?=
 =?us-ascii?Q?4FXAwlsqYGTnjW6Lzgy+24bqX2TbZL4lgYtEc23Rw1ZrSKe81JdFPry7pjRb?=
 =?us-ascii?Q?idOEYfpEj43BTMEiC5NZ31IPyKZGG/g5+4xZqSjclfU94e6T/f5X3JqgzT3N?=
 =?us-ascii?Q?RqcCFJm3BJkOEm4CC7GuPZgkhl7dmIdSPbjpHSg998CF04Lm6fH4vSVBXiTg?=
 =?us-ascii?Q?m2lFQUTUNoPPdvZ9Z/FDxhsDE531Gc3yyLEnuw1Dc1QNjK6idgeB3XfvojMr?=
 =?us-ascii?Q?1HdKOXLAY/CLnIANPYHwJ8R/jauJ8URmk5jDRMo7i8H5P2AnHQz/+6WzSC5W?=
 =?us-ascii?Q?4xkf2zItI3gq13u1eOM4NLGepMHq+BfCeE8ppB/egbWojtT8yzbXmZLKqORd?=
 =?us-ascii?Q?NIGZTEOVIQOldnZgMo6HRVbKSaquYMYepPTkcGXMTJqL4j+ZnEgAajk3L7eU?=
 =?us-ascii?Q?AkjT2r3XUC7VtciVA/ih071Mwv2s3DLUwTXMMYBdofVC1ThzgTab?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e656785-5e4b-49e3-8ac0-08df5982790f
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:35:02.2288
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q4mSH+fFnXtAas1tTFZbKP2uaLT2jR0Rkk5UQ8YDQQ3qaw1Hv9BKP+jEodxpo6xCC11XO76rMxdbn8Es72Ku6wdkWuIug2ClWWZhr9cXcs1kGk/2oaUwPTaT34i8Gzer
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9290

We don't need to have card related function in soc-devres.c.
Let's move it.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 .../sound/kernel-api/alsa-driver-api.rst      |  1 -
 include/sound/soc-card.h                      |  2 ++
 include/sound/soc.h                           |  1 -
 sound/soc/Makefile                            |  2 +-
 sound/soc/soc-card.c                          | 15 +++++++++++
 sound/soc/soc-devres.c                        | 25 -------------------
 6 files changed, 18 insertions(+), 28 deletions(-)
 delete mode 100644 sound/soc/soc-devres.c

diff --git a/Documentation/sound/kernel-api/alsa-driver-api.rst b/Documentation/sound/kernel-api/alsa-driver-api.rst
index d24c64df7069a..e08ec002a6f74 100644
--- a/Documentation/sound/kernel-api/alsa-driver-api.rst
+++ b/Documentation/sound/kernel-api/alsa-driver-api.rst
@@ -98,7 +98,6 @@ ASoC Core API
 -------------
 .. kernel-doc:: include/sound/soc.h
 .. kernel-doc:: sound/soc/soc-core.c
-.. kernel-doc:: sound/soc/soc-devres.c
 .. kernel-doc:: sound/soc/soc-component.c
 .. kernel-doc:: sound/soc/soc-pcm.c
 .. kernel-doc:: sound/soc/soc-ops.c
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
index 82da56de558fe..5cb6d11ce60ca 100644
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

