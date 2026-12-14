Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212085;
	b=pFdQyzjNPsr71upntEnhh8YLNZ5a6XD3KLa9EnzT9lj5JugAlwkZsmYUqDHzX4GdlcmN
	 wqCUzKZMOrE4R1X9veW51CiUCc0z02NZdR3xjJrFT0gT8I7UVsvUlSWWJjLJZpdBifeI3
	 iG95mNb4OaIFXpJgZhMWUXbRXtmvFTLMm+yNkv59h0Y2hWMSsjvpo17GR75EE4v6qSvaQ
	 Y/dl7pQxVAUiJLXvjT5h4uAyZ4esHeiCi34C9tUFk2jBhQGRHB1oceCRW0BK0OJDJM6Zo
	 7Q+K7UQQ2Zp1DFiYvoDiBvWrijLvce5YhKyzLeFzgFdg9rxPG5Njp+lQ4NFKgCpNBrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212085;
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
	bh=MEOkWIAHi90rvI65AVhuaDNfpsBoJ4fdZYTLM0E6+bA=;
	b=DOwK6cIRfZAYzlXvEHjCoLM3e3818A4hUeerK8YMcUZq84V7WB68tMN3Hc9xkC/jqyqM
	 VlzCDZCdzQ6tpHwOC8LAESqTtGyooTxse4WY6jelo4iAYX8R4/9acU8dsWTXRx6DGY78a
	 zgA8+kzNLMwMgLqKAoA+d6SmmybGFNo/znOLQzLOSOOA03TfQ4fxb2T4AEawseXQSEd7Y
	 QtkLQ+Y/RHB7Fm5LKfC2rWOpUhEaGDneZWvYY+FgOb6KL29kdxOh0Q2GqBdKwCncXqU+f
	 bp2itTksEGtbKDfbru6TGU/OJ0ZWpBItARqg9K/nUhza1X8aX/n858oAxxMfo55SJ2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=IPSNYoU8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.64
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011064.outbound.protection.outlook.com [40.107.74.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9E7606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD9E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=IPSNYoU8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tYuKmyWqwrFelgvPyGHJlSBsuDal9VostRzFotewEDl2NXpXj1OivrkocFK2p0sBwqkwcrv/L0vRbfawFl7S8HQ7XDWkgGQ8jl/IhkbyE0VycFHAZz2j1COA0RC8Ha+bA5ppJR6UzAlCnz4ZIJDtAIxs0wXewW+nKN55/q/H2AFT/kFNAezmEKwPLjqSAIQI0voeWJMsVZ8S58bmzoPuyPUfJljFQaVRmMVgxTLKjnYbXSdp95Ks3dGVnzmnQUE5mw5IVE6sYiXbyibZjoyhnZpYdg3K/31zNYwyRQxzBmXvf++t+UA9V/PH0Q1vTCWNlka/I9R8T1K9SdlWdioZCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MEOkWIAHi90rvI65AVhuaDNfpsBoJ4fdZYTLM0E6+bA=;
 b=ePJ5wbBvT++sbsg43wcnAoHAavksvfiktt1Goi3R9s8Yj4HEkB9gfI1Wt7/3X1OJJFpQUws475l9y6wE9yg53xnWZ+T4YKCo0zvTOipc+JCFJes4SK9k7UJX+9aYjhmsKfG0Z6Xh3wn/yQaPo3o8soorttLEQv07MOS63r7wvz6kiD3edh1iRnTKqoQddwdTDZqwyGtyDiVpaWwxsIgQbMiBechD5Xie9DeDZj9QUptyYaHRE7mZOESmqxwhYfEf+fDV8eIZEgaGjjNPDut2W2M+8qTdByrObDx7f/MzT+Oq2YzNQ2lpUxYQWJO7bz52ca172lgLYN46fFS3M4vfjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MEOkWIAHi90rvI65AVhuaDNfpsBoJ4fdZYTLM0E6+bA=;
 b=IPSNYoU8DaMWnDpINiafk7+lMaTHu1yWxskt1xBR9LVR2eW/4aKd48qIVHARJQhHBqd1CtK+SODBENNHGxhFvANL9HXZoP8N5KCICLxS15TllJmoEhQ+vX2QMDMVsZXOojYv82DhVthBgKsOd1MgSEEwga6KamRnhDVeSLdxr7c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9290.jpnprd01.prod.outlook.com
 (2603:1096:400:196::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 01:34:42 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:34:42 +0000
Message-ID: <878q1sbq6m.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 19/23] ASoC: soc-card: move snd_soc_of_parse_aux_devs() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:34:41 +0000
X-ClientProxiedBy: TY4P286CA0140.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37f::7) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 166a56aa-dae7-40fe-e836-08df59826d09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261102130727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	MG6FjAZ1JPVR2TtfJNVhqASsEQG4H0ebZt1eRx0N22lKn+hUfIMIzg1L3p4E0wrQnQLOHIJpnZ1CJE5TCwMQceQWY7YqxTzzShtWwpMbnCm3ZXz2cj+VBkQOXGgwizmpJtgxJWVo7/W7d+9Ym34UgmtzFfY0z5iQAQnJy/kTEGy3PT5rBeD478zhT5CjnpZ//jK3gYowMEZHnWaxpsHeNN9k/cFZ3bDkfujDW7wRCl1NXF56SQdTV94dXsxpBmIAyaXCelCkKNtLDo02OcC6hvUz43ot3LUabGdK+n80/9yO0MHEkRwxjmZVY4MejOk0zbW86bPv+X5wi2W7E+dMQ/YvCTXoGRHFnz9fwHFbazYjZ/umJO43UzcsdFCqDlwUZJDvEnaLQ7iYQt6E5Nk7qNWDKCwb7WDm88s0vDDLWQgTKzTGbCSmAVA+ZFiv014oc9FGuAMi6zGtCvajockBtS/ObvzBYdKuOj4WHgJY1DwB2YGUHWfpsSYV8i0195A4yOAq8mhC46LRWUMPaEWmKDioe5wfsgXA8ADWehWWckQstTPnzE+90O7+B8sjS7oAsf9KgLscF0aHqqa0XdlL2ZdDj8CcHDeOatKqw9zK1l6BEK1xtkolVOwFMio3ZJ24rg4QfogD3n5cP6atJqQLPAhXgPJ4cqPbd0ZFyfkmW3AWfDkBR9jYeQcpOb+9/E4sfyH4BsKzZraRt5ifGvbhclEdr5NdLmAWKnD7jEZNXK4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261102130727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2aNt+k5CGuKR2LSNe/ozxq6BKUIt3A7/yJhVqAyNYZS+VfLwul6g6t8qNJtl?=
 =?us-ascii?Q?Wm4D2M1pVZzd9Ty/wvp3Lm/oDhkdpU8MHSlVVeZQBUpQrMsTjFAO013im/eV?=
 =?us-ascii?Q?Sq7/v9MzLDn3sTes1q72sgcm7O3CkqerVgm3zkCk0njTFMq/iJIZWrpXnmwa?=
 =?us-ascii?Q?avyrD5xQgU7QUjY3eikg2Bmb6ST2m3FSgH2xRNAofzneZLk8gXrVRdomlfwz?=
 =?us-ascii?Q?maHhbFFtiTTzDg3JoCUnX04+VuXy/56NGaiteTvEEeNc4DZLplW88gxkCX9Z?=
 =?us-ascii?Q?Db1Zn2ygxRixIhHzQXH2YedndpeQ4bevJt4uWCQbsxzolgV4NUPHrbjch8Dd?=
 =?us-ascii?Q?R4y/rgUxST677oUmkIA55UzCbwm/AhlogdFG+wsSNAg4mn2ZOVn0ZMQYa2pV?=
 =?us-ascii?Q?Xf48sdh1C/yPFo9t4r/vtHQew8tx2bDKN29D5OlMjgOsO/+GRyd57PqnXbPu?=
 =?us-ascii?Q?hGYCqLQpZCaMu7mUGGUKBC9ahzUHw7xrOYpUGmmYqIC5K1+/KFlumL4YDePf?=
 =?us-ascii?Q?tB6SXreQxr3XkSdxppwd8RJ+1iN96WIiADzWxcHkIKEcQNJlz87W7/MWI//u?=
 =?us-ascii?Q?iDEvYvzcqicCPBZNedx+XEt5GeYjbfA3ud1GImt01pEyXAuR2961VsCoTlkj?=
 =?us-ascii?Q?vZy7IujFTJNi9Rrhrt5vaSj0D089K3Ju7i9L3EUSK7WVrv14wYmFnjt+4e4h?=
 =?us-ascii?Q?TqYP9/RcqqLjVKjMaBLNia+HiC+LpuxSoIAjoAfIkxL0y9H8OthvJQaF8PS+?=
 =?us-ascii?Q?R1bnLeeh2LZcLPUZeXNm1tw+tkLFr2/yAP4870RI7UHpNxV3cjB56KEHNQ1E?=
 =?us-ascii?Q?FqkyQx96l2acUQlNnH8P3A9p4/GFbpiaE18x4yNKb+PrXDcfuJC+6k7vUBZl?=
 =?us-ascii?Q?oNi0nFBVHz6bQS0WqDpXJ8pBpw4CI+EqNUPLJXcfVoy1vK/dw9ayFi2gvxY2?=
 =?us-ascii?Q?huJgD5sRR2QI9l13+YwnZQMiScos5EqD1px7Pir2IMIwYayc4fIN2CxgJJUT?=
 =?us-ascii?Q?rzGUQU7tNR8DP7yFJKBC1fq9dFs8rLiZgJtK37XgTxgWSdhkyiS7RfzGWhbM?=
 =?us-ascii?Q?Pj6IXPBZc7BvlU8H24PtNDm2JMIJ3MjK2ydiLYVuzRU/BAOaOPR418duCmFW?=
 =?us-ascii?Q?J5sAE3TpSW2y8olWmBVvEn+GsDoXxg1QSslrID0HIoV7S24jyhYI/TlsaPS3?=
 =?us-ascii?Q?J8ww3pjgjZCB1I/CmJOf57I2bxkiW65zy+NyyjsymLojJ3dclpWgwAPfPhpD?=
 =?us-ascii?Q?qRWq9GMuCQtC62tHK8cmAdy7mfXXxVHi0pBxHU3GI5dGGWNXX9k4oBEVP4ga?=
 =?us-ascii?Q?4IHkwJUOAY7X0DuZIa/4SpOkDxMmw+A6Mmrl0ht+FNPSnJFKGe7t7cbkkcKv?=
 =?us-ascii?Q?NaYxkobehb+wjBnszBlK1kRt78xGgvhC9Ej8ltmnrTx/7VtuYk86SASy4a94?=
 =?us-ascii?Q?t68/3399dKoAttFJ61XiybZ7o5KWoM9PL6XjXKr9UR9eSDZHWjlby834GL/s?=
 =?us-ascii?Q?jA1DjlU6I6CxNKFj0Jo8RodjkzAG7a6bhwOxnkgkoopWDQXG0T75qErfkArC?=
 =?us-ascii?Q?1WwTM3Ca6RRLpi/1PWU0Q08686nUaASK+B5SLRJAxkQzwDDrVI9h90AhXOdD?=
 =?us-ascii?Q?iHm3Hqb3kOtSRK64UwTXkQ/7KqA7X051qdl/zyWlC/ZWgSYQVW1xc3M4Yj8I?=
 =?us-ascii?Q?l9Oen+cfvtS+0vsGCAKP4ol69+c47T0tZ4kEnNSRAYAfw/+jOqGWTEva0YA7?=
 =?us-ascii?Q?ULiihk9F+x1vH4zKTb542AX1B+yI4GixDd7cz6JHgQ0qDJ5BPKgP?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 166a56aa-dae7-40fe-e836-08df59826d09
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:34:42.0546
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aMVvIV7998ZLZlS5WrCwCCDf7u3dxds996vsGW3QtNafBts2eHWrkv8Jc8CVUaSlDVbQAHDUyp0xA5EHjI3ThvovTMjLLEuTIj7VkipDV+ccNvoNO5dc+jomYcg1d43C
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9290

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_of_parse_aux_devs() to soc-card.c

It renames function name
	- snd_soc_of_parse_aux_devs()
	+ snd_soc_card_of_parse_aux_devs()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  1 +
 include/sound/soc.h      |  2 +-
 sound/soc/soc-card.c     | 31 +++++++++++++++++++++++++++++++
 sound/soc/soc-core.c     | 31 -------------------------------
 4 files changed, 33 insertions(+), 32 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 7218e455f23f1..b57f0de849256 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -52,6 +52,7 @@ int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 1c47811e4be19..01dbed8b9004c 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1287,7 +1287,6 @@ void snd_soc_of_parse_node_prefix(struct device_node *np,
 				   struct device_node *of_node,
 				   const char *propname);
 
-int snd_soc_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
 int snd_soc_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
 
 unsigned int snd_soc_daifmt_clock_provider_flipped(unsigned int dai_fmt);
@@ -1414,6 +1413,7 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_of_parse_card_name			snd_soc_card_of_parse_name
 #define snd_soc_of_parse_pin_switches			snd_soc_card_of_parse_pin_switches
 #define snd_soc_of_parse_audio_routing			snd_soc_card_of_parse_audio_routing
+#define snd_soc_of_parse_aux_devs			snd_soc_card_of_parse_aux_devs
 
 int snd_soc_register_card(struct snd_soc_card *card);
 void snd_soc_unregister_card(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5f9b2c40198f3..9c1ade7aa4d32 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1537,3 +1537,34 @@ int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *p
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_audio_routing);
+
+int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname)
+{
+	struct device_node *node = card->dev->of_node;
+	struct snd_soc_aux_dev *aux;
+	int num, i;
+
+	num = of_count_phandle_with_args(node, propname, NULL);
+	if (num == -ENOENT) {
+		return 0;
+	} else if (num < 0) {
+		dev_err(card->dev, "ASOC: Property '%s' could not be read: %d\n",
+			propname, num);
+		return num;
+	}
+
+	aux = devm_kzalloc_objs(card->dev, *aux, num);
+	if (!aux)
+		return -ENOMEM;
+	card->aux_dev = aux;
+	card->num_aux_devs = num;
+
+	for_each_card_pre_auxs(card, i, aux) {
+		aux->dlc.of_node = of_parse_phandle(node, propname, i);
+		if (!aux->dlc.of_node)
+			return -EINVAL;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_aux_devs);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index b969deb50b7f6..a54fc7a1df0ed 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1377,37 +1377,6 @@ void snd_soc_of_parse_node_prefix(struct device_node *np,
 }
 EXPORT_SYMBOL_GPL(snd_soc_of_parse_node_prefix);
 
-int snd_soc_of_parse_aux_devs(struct snd_soc_card *card, const char *propname)
-{
-	struct device_node *node = card->dev->of_node;
-	struct snd_soc_aux_dev *aux;
-	int num, i;
-
-	num = of_count_phandle_with_args(node, propname, NULL);
-	if (num == -ENOENT) {
-		return 0;
-	} else if (num < 0) {
-		dev_err(card->dev, "ASOC: Property '%s' could not be read: %d\n",
-			propname, num);
-		return num;
-	}
-
-	aux = devm_kzalloc_objs(card->dev, *aux, num);
-	if (!aux)
-		return -ENOMEM;
-	card->aux_dev = aux;
-	card->num_aux_devs = num;
-
-	for_each_card_pre_auxs(card, i, aux) {
-		aux->dlc.of_node = of_parse_phandle(node, propname, i);
-		if (!aux->dlc.of_node)
-			return -EINVAL;
-	}
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(snd_soc_of_parse_aux_devs);
-
 int snd_soc_of_parse_ignore_suspend_widgets(struct snd_soc_card *card,
 					    const char *propname)
 {
-- 
2.53.0

