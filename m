Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212089;
	b=vgnjqkPRePYFLW6Wefzue7mZ12PGaoOfJ1EhEnCLk1CzddxUzMKJnGUV6W/Xsk4tQChv
	 ZNHNRXzX8vSPZrWfcxEvUOT/QVpu1dm3vavzmdV1iDsJetjLlluCBNj2zacXBsOmxXzOI
	 Hf27ygNt9oHX2UlHnl99CveBUHWetb/Ia5je0uCEE6jZFWQZ4Uoj+5fzU78J1sSwcB5U4
	 qAohX8wXAqasxfsNMK+VPLvi02KzgTyNBqnc/kVWkuNISGlciD60PLnYBBvuw+DOTKRHo
	 oAQUNTb1ztg5DE/yu9rWBkRmQaRb5dKGVYjYcqrUWP4XASrBNnHiASYdM2RUVgs+Z4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212089;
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
	bh=RD+4ZIFXut5jF2slNbvUvMHYnHIqB6lrNU0Eet9Ndvs=;
	b=zADwkNboTcLU+7PI/eLGv5xpXMY+gdtP4RopP4zc4zdiF4wJIOHt5vfdjnXXSDsM3Yy2
	 oNhrUxWB/C000DbEGVvJadO4rM3AkYhNCOHhSFvpDi6KMUqmk6AWDdOWyZNOB5yla2PL5
	 dT+FwOwlUbWU6aVXh+Za2ugdaOErLUKJX2hNu3RVBGLis20wmxA9dBj2yOmWkXNwMFQIH
	 /hEZwiRDZZQ8i7HYG47pTmKzqUr+q9UZ0DZHPMxE00ZP0RMQnusbl4xDWR9vrOaC/TZ1b
	 6j5VH4+tsT8zX9hZKbxYRpuAjJQlj0hlDjXj7ufB6zeHb4zrwjgslqFTT60NBmY/i5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Ov+uhFmi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.37
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010037.outbound.protection.outlook.com [52.101.229.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E5D606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Ov+uhFmi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gF659yFxmk+ACr5eYUNHg6jNidyndr6DMG2d29qUiYsVN9dgSNEeL++A758Ps86b1SctKMNskxYzgtr/hoz+57JKAWgb0bSie2M4TCaJ97+emhON4D6UsSkfk5s0y7SNlGWV5F+6JZOlnpahDt7IVwYIUSR0hzIyaKlSD8wgdUClvbQPdxgBw6QO8Ib6cjyQZb9QXMTvc1ah4eZCgmPoKWmbekQaZaBhMhBTaxK/SQFreUEZD2ziWeXfk53Z9bNG7RBJritxa3HwlWr4te8Ftkzl3ibU0/PRYJ1aVMKXSGE8v0n2UzCusK7TJ9LzVhYiJNt5AT3HsXCHHAuy0fwamg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RD+4ZIFXut5jF2slNbvUvMHYnHIqB6lrNU0Eet9Ndvs=;
 b=XHTwbk0xuMYyg++ip0xUvtaQuyr9KFgCud8JPHyMMwvmQggTuAFa0y47vnMnLb2hg+8yUGfIZgSXISe8V48ebbA/CNbbLDrBxpXoTTHAr6Pwn4hxXscvodVzg06r8GSxdT6ZFGZGUGNVXVMOaiXgSt/9cKbdQZRolKCajlXRTn7xE1dLRQmjl0MgMycbR6In7XmCbmR4j0sJVZZohT0hPYvyfSwsTAbYZkfRQTzyD2K1TSrSvb1ogYKsLWRbqGWzBhoMrFXkdgFkRcgnymN62bJFmbzc4qTHhYEQROA+zH2XTmxmlV2ftxch7TsIst/BzoOfdDuN6VyvtV/dcM3Q2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RD+4ZIFXut5jF2slNbvUvMHYnHIqB6lrNU0Eet9Ndvs=;
 b=Ov+uhFmiKmD0jbYMyNbNlv3n9VhpWHhbLwtmJzWJelL+kgdWqXjHROlndOLfgMDdm8jNW3bZhRlKzn1+04mirmCGvGqtWJ1kavdyat4GmO2szcmdICxgRbKMEmaE3oZ6kQtOnE07eRp/EkYi27G5VkHkIVwBaRHVn4H+FqpsTCM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9290.jpnprd01.prod.outlook.com
 (2603:1096:400:196::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 01:34:46 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:34:46 +0000
Message-ID: <877bhcbq6h.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 20/23] ASoC: soc-card: move snd_soc_of_parse_ignore_suspend_widgets() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:34:46 +0000
X-ClientProxiedBy: TY6P286CA0029.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b7::19) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 48444087-d317-444c-0a11-08df59826fc0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261102130727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	WtMPnTlpbnVnzUqQJb47lCCABe8Be1WNcX1WxssnbRKG0dwk/Uh2pPHeCxNA5IQ6Qx+2w19Db00yZmFn7qb4CedzqBdHvdv7ddeIHMmLJcFazBxK8uxCmXNPM7YH9KvQMa5Ksy3tJIVVoYE7cVQV1PM7qbk0D0UvEmmLGHKdnHoOx90bW1JdZlidnOPsj603VKqVNZb+2MsSYRLYdulkupmMxKn33vVvw8XB7TfRksAO6N1kfwlWtN/bE03BZ2J20mfNHLdsdz0OaKRycrSRrxDdpXABdQXZW5yddBlMCF8gnQneKZ2Vi20KJcNP90sS98grhyIbuXlBQi4qIGoLTzfRyD9GNTQXDutRW7NAgxupJ8lMRxzd6K++cGiJXs3z7za/YSrC6TaHoK4E+eERW9e5YpPlGIe4RS4y62AQ+f36d5GTbxGvhMFnTW2Aq1QURzT4qlkMH4TZZ1T/33mD5kWViauCLAbKxTd2eaL0fQ6Fuy0DUCu4wWBBKuDXvlIcgXdasIjkTOj/vcvS0IWunIejT043PvGKpi4y0CDHZTWS1SxL7PI0bsp2SX01u3ksb+OfDa9yGzAQ5SgIE6MOKPJMRZCvcL488c/4Iy8NtXYftsGIzQfVTA6NE/RA5OeKERO+ZGljM6I2gDcO8W2UKi14OHo5mabQH6Sj4BOTdZvNAgqf8F4iFjhC1tsdhFa3B7pOmtrML/GYB1ak80bGkAP21A7q42WklSQ68dwKwe8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261102130727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OtlTFNnypnN+jY9jW5ekphZWzjlgmaFOZ/R2xByZbSdf4a+iUwsAyfGkm51i?=
 =?us-ascii?Q?ppoG+YX6G6ZQ8mhnMHRfY9QAzFJkRDEWVHp/8naPfmvWNkWG4qrx1JytRDBu?=
 =?us-ascii?Q?lajXkDAMEgbsm8vHiAAQz6uRjNco1UlovP8KP9G7z0/o6noVLHg/vaQNDo/c?=
 =?us-ascii?Q?O/7r5KBCNE1u0TjZY4ET4kieo8Jw4Zc3gFKXyaIp3dW6Ex5VY3tw102gN0/R?=
 =?us-ascii?Q?QiESdfRHawUaR0SgR5Jy9+saANQTztA/kzqdSCgmjpO5JRLtCFQZWb5wW0Jb?=
 =?us-ascii?Q?OtMbMR5vTB8RFLzfWr8PD2rbun8ylBLK6ZAM1E82cP13pmT4Yzrn7LJrQvPL?=
 =?us-ascii?Q?oMGAmKNjSuquNFaP4lsqIzHoFY5I2s1xd59Y9N0BGVNcIUJ6Dq5gIyvNJLDa?=
 =?us-ascii?Q?qXzDU1yfjdj31O2RNbDs7CjPTDKuIlh8eHa5dh1eDVQivNIj1gweh7iY9QLp?=
 =?us-ascii?Q?3+iQdoZULk0PiOd/IV0OhWgZ+3gF00t07wWMFtzMfG9EeFkfS1FNpHMyCY3s?=
 =?us-ascii?Q?KQvKA2qR2NKqScMiIvPD6j1+URqh5mF4dh33BPCLuw7/El46kfC8eIBFMV6X?=
 =?us-ascii?Q?Wh7U4m5CqjwT9jnvtL0AQfW8xKzT1efR/cXRYCFwtokk/soSJ+4MvrhaEGIp?=
 =?us-ascii?Q?N4KxE3H3yK7kyovQrdhsr22PhBWYAi3MjAC9qxUWQcc62Ko8Hfl++PXOh1Vt?=
 =?us-ascii?Q?wrGDZPnGmQKb5rP4i3F52AhqtRE24pvUpOlxNZiV6P3VQxCapKVrKGJsKcrA?=
 =?us-ascii?Q?qox1AXAyL8Y9FU4BsqqXVjm+aZTeewQNaU/VIAp4Plxcl3g4O8UImxv6qiDE?=
 =?us-ascii?Q?xxQHhzFf9waGTTIL9BFszq/SufE1pZ+u0edR+F4hydiuURbvN9IqRHnylj0j?=
 =?us-ascii?Q?b5pcL56WnUhNZKwwGsucMHAnRngNsexmDDQOnCDz4xFzzh386Vn2BqcNUMD0?=
 =?us-ascii?Q?m4v7ikijxOAChZebmvE1c1XUI5vJ2x0MiHEoYJKagFtIGvJnn1p+r/KKjgUb?=
 =?us-ascii?Q?uRwI7McQR19Tcl0JL4gk+zXfCEb/xlGkCXm5vvracOd/bpz6I3lnBt14X4ET?=
 =?us-ascii?Q?KRXc7v0iOT8hfzIu4TvEoRP3c1rY2alXrg5ube9EKYTXpXdt9mfA3QCanNVu?=
 =?us-ascii?Q?z24M8k/f+CZwHCuzQVN/Xgzvwy6ijgDWZAMmNG+Li6YNbGhw2tBAb/EHpxQC?=
 =?us-ascii?Q?GAcezM9wJpTiH+k+kAdAP5Oe8In+w9QyQNvNS0zIPKV8N96uCj8sxXxGv+6f?=
 =?us-ascii?Q?5RL1szOJK8bOE1AcjT+9Rgt/oIr2q/1pykgrlWv7vCbu4aiZqzKx4aKFY4Pk?=
 =?us-ascii?Q?HEBPRZ6SsfChDm3HdCdqZjjZX6Yg9tP/V2m2hbb0Rw6uvaIR9vBPLz6whajs?=
 =?us-ascii?Q?DW1MRNU9XzVqLcuq7DF6PBs5p8vSVsK6U2D3MQeNHx4aX92dG7cqOsIwlhqg?=
 =?us-ascii?Q?5psLF4hkrtsWE8WFQVnKEaTUFjLzjqUi+FG9ETJC0gy947ytazSh0h+wmzO/?=
 =?us-ascii?Q?G8vzg8fbvBZeEFvZmRq6RMg6ef2XO2sKOLHTxcbVk4s+52GD7yNicaM9h+v4?=
 =?us-ascii?Q?eRbo0+IyJHEoWwU2Kw64EnPaF98uR6F5PX8r3bZkXf5fH0l3wt46p3LmoR3O?=
 =?us-ascii?Q?oMCUSfYgsXlgp6wAqA5Em7syTEz/igfwg9r7eIqKy1YZk+vAxnKoJeU2/Feo?=
 =?us-ascii?Q?Z0RxfQ9UPoEYJF9BW2TfZEkzLZAJAH9qRjm35jdIkoBCQqKYkW8C5Ibq4BtF?=
 =?us-ascii?Q?1/cj7VO1hMLh5l9mUCIksTKRwiETloyprEV6JYppO7xljeCsspL8?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48444087-d317-444c-0a11-08df59826fc0
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:34:46.6168
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vk3xAiX8I7vI2LDWv2gplvvKHLPRqpGZiCGqD+/2OR/tE+ZbTfB6kGGa5UAk3sC/tsFtCqqVwQeOWHEjc1BPwNAqBbw4V7J659ORCZjb8t+FoG4ST5CL5NSi9gvzmdle
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9290

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_of_parse_ignore_suspend_widgets() to soc-card.c

It renames function name
	- snd_soc_of_parse_ignore_suspend_widgets()
	+ snd_soc_card_of_parse_ignore_suspend_widgets()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  1 +
 include/sound/soc.h      |  3 +--
 sound/soc/soc-card.c     | 38 ++++++++++++++++++++++++++++++++++++++
 sound/soc/soc-core.c     | 39 ---------------------------------------
 4 files changed, 40 insertions(+), 41 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index b57f0de849256..bb373ae488eee 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -53,6 +53,7 @@ int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 01dbed8b9004c..63a0c90daf40c 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1287,8 +1287,6 @@ void snd_soc_of_parse_node_prefix(struct device_node *np,
 				   struct device_node *of_node,
 				   const char *propname);
 
-int snd_soc_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
-
 unsigned int snd_soc_daifmt_clock_provider_flipped(unsigned int dai_fmt);
 unsigned int snd_soc_daifmt_clock_provider_from_bitmap(unsigned int bit_frame);
 
@@ -1414,6 +1412,7 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_of_parse_pin_switches			snd_soc_card_of_parse_pin_switches
 #define snd_soc_of_parse_audio_routing			snd_soc_card_of_parse_audio_routing
 #define snd_soc_of_parse_aux_devs			snd_soc_card_of_parse_aux_devs
+#define snd_soc_of_parse_ignore_suspend_widgets		snd_soc_card_of_parse_ignore_suspend_widgets
 
 int snd_soc_register_card(struct snd_soc_card *card);
 void snd_soc_unregister_card(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 9c1ade7aa4d32..751b2dd44b768 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1568,3 +1568,41 @@ int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propna
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_aux_devs);
+
+int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname)
+{
+	struct device_node *np = card->dev->of_node;
+	int num_widgets;
+	const char **widgets;
+	int i;
+
+	num_widgets = of_property_count_strings(np, propname);
+	if (num_widgets < 0) {
+		dev_err(card->dev,
+			"ASoC: Property '%s' does not exist\n", propname);
+		return -EINVAL;
+	}
+
+	widgets = devm_kcalloc(card->dev, num_widgets, sizeof(char *), GFP_KERNEL);
+	if (!widgets)
+		return -ENOMEM;
+
+	for (i = 0; i < num_widgets; i++) {
+		const char *name;
+		int ret = of_property_read_string_index(np, propname, i, &name);
+
+		if (ret) {
+			dev_err(card->dev,
+				"ASoC: Property '%s' could not be read: %d\n",
+				propname, ret);
+			return -EINVAL;
+		}
+		widgets[i] = name;
+	}
+
+	card->num_of_ignore_suspend_widgets = num_widgets;
+	card->of_ignore_suspend_widgets = widgets;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_ignore_suspend_widgets);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index a54fc7a1df0ed..31910fb7e65a9 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1377,45 +1377,6 @@ void snd_soc_of_parse_node_prefix(struct device_node *np,
 }
 EXPORT_SYMBOL_GPL(snd_soc_of_parse_node_prefix);
 
-int snd_soc_of_parse_ignore_suspend_widgets(struct snd_soc_card *card,
-					    const char *propname)
-{
-	struct device_node *np = card->dev->of_node;
-	int num_widgets;
-	const char **widgets;
-	int i;
-
-	num_widgets = of_property_count_strings(np, propname);
-	if (num_widgets < 0) {
-		dev_err(card->dev,
-			"ASoC: Property '%s' does not exist\n", propname);
-		return -EINVAL;
-	}
-
-	widgets = devm_kcalloc(card->dev, num_widgets, sizeof(char *), GFP_KERNEL);
-	if (!widgets)
-		return -ENOMEM;
-
-	for (i = 0; i < num_widgets; i++) {
-		const char *name;
-		int ret = of_property_read_string_index(np, propname, i, &name);
-
-		if (ret) {
-			dev_err(card->dev,
-				"ASoC: Property '%s' could not be read: %d\n",
-				propname, ret);
-			return -EINVAL;
-		}
-		widgets[i] = name;
-	}
-
-	card->num_of_ignore_suspend_widgets = num_widgets;
-	card->of_ignore_suspend_widgets = widgets;
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(snd_soc_of_parse_ignore_suspend_widgets);
-
 unsigned int snd_soc_daifmt_clock_provider_flipped(unsigned int dai_fmt)
 {
 	unsigned int inv_dai_fmt = dai_fmt & ~SND_SOC_DAIFMT_CLOCK_PROVIDER_MASK;
-- 
2.53.0

