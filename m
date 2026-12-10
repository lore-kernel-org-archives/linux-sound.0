Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880818;
	b=gi+TOZQdWpvC7GA79TRPmjYJSvUWYF/fCaAmFLkbXPaL9AYgewq40O5PAngCR2Ecxh4y
	 eo2xyoyl5JuRCfe/I6eOm0xHmpb6TbGecdRmQiOqL4eLE3gY670b8nTzDQhCaPo7cPP/p
	 9+MBwIxwZxYjuo2vh7hkY3HHTad37JJ7l0ughtjc/HVsXVguBS6dGQnb0qpHKX+TfQ9T+
	 zKXTkj0RrbnOIp7U25M6NtnExaIYETuyEJta093MZdl5UelvxDM82KN2tasy1CEPgUQy1
	 d2ZNmC87EDb7elL2aoy4pqF3spb/fYrro++4mQjZjvaJT8xiIZ79aIOohhUxejWwm/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880818;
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
	bh=CVaUgyAHsBgslWca4f6ArX5nrx3Ab0da5MlEALuVp60=;
	b=dT0ZKhvyzp6t0pSacQ0ARgMgXoASxmBorIfPkvrydrDa29ifIcggMmP/gcG7SNiy9I1i
	 bLZge6bvOwR5dF0IKfQdVR8k8OaENsuAZZoFyRN3lkA1hB/SmqBq/j39ZFfT2dLS8MUQP
	 GUcqN4t7EksGv7x6dVn26n2f8wEV0lTsRd5xCdhz/4MvPb/a8NdQvGxF6CGFvdy+MkWh/
	 C8hn4b5zh30YfkHlRzI6ac1Dti7YnPZO+Xj2NEpSgIrv1VAsqDscXoc170mqL5tVRqvq0
	 YbvhJLazaZNa86ui23tq7b3L0Cl7hC39UMMIfKEo5VxPBli8K54O/D1AQ5bbykhXvOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=OLaq27UB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.8
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011008.outbound.protection.outlook.com [52.101.125.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF847606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF847606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=OLaq27UB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lq5cJyfs1LFVKOKnISfvE/60DHV6UQmQadi/kyUB3tvJext2zcMSW+t5uU983wNbtnUfa4fwwbSUjx0N1TLPqgPN8Hq7i9BiDrX6QPj9t7tY98XTDa+rbP3iezh8Sy8wto4/kaMDCGUh6rTf/I2OxoWOMJDjzKpxd3qTci9FbVI8EnnWvj3PD5MW0tgajw3Dooo2VW7dcNjv8tL3ZDeyQNJog4IzPuKl9J4NODwN/T8banXhMvOgmfZ0TN5jpVlMs2RkmY87RrqBKyABRP5/g9V8wxWRIaIa9VN+olSze6WNOUuxd12B1Vvmrocn1Jx+8Sv0BpKMbdgaAdZA9CyuYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CVaUgyAHsBgslWca4f6ArX5nrx3Ab0da5MlEALuVp60=;
 b=Hxz+xfSxIh9KIM3F6K8oBVz994MmqmO1Wrn77nbRkFaqEg9ummpw8Mo0SOIKkoFCyWaVKtUAp5jYxc9pHV1sT9wIt90B1Wx1NczsB72yRAi9JzXTmr5pg29VG/1/08JpUjbJ7hbCciZwAnQZ0rGvBjBLirSaPajS7HMPZesc0UXnXcMYtOT07rlzI354Qk9X7WWQaakdX/cyhQPWqUCK9267C8GWJB/LIz7uohWlVXTDHtpbkw0gEZmFoT16V4QStNqYA9Ue3GNsBJzDW+S+r1hScSqtpusFj/9zYupJbEXssFNgJcvC6tLLK5XYKsqNI0PEtf6tES9Drtg6bwKCkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CVaUgyAHsBgslWca4f6ArX5nrx3Ab0da5MlEALuVp60=;
 b=OLaq27UBW5R+Z40Z3OxWBFnozL635CGBzucxaLdSNjHNNVDaMFRXeIDdN5wbi0bKne+kNoARtIBBywXauQz1gxd83R/n+bgmsDajxKRN1uaoGZRZpWJhBfwNZZNXUF9h2WxX1GZyzEfqtFrqE6FGqeN8SKJ5A1vQCQ0eKDBCgXM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS3PR01MB9607.jpnprd01.prod.outlook.com
 (2603:1096:604:1cc::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 05:33:32 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:33:32 +0000
Message-ID: <87zeud3djo.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 23/23] ASoC: soc-card: move guard() for snd_soc_card_bind_call()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:33:32 +0000
X-ClientProxiedBy: TYCPR01CA0161.jpnprd01.prod.outlook.com
 (2603:1096:400:2b1::11) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 84bebf4d-1867-469d-4a1e-08df567f20d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|52116014|1800799024|56012099006|11063799006|18002099003|22082099003|10067099003|261026121527099003|261021121427099003|261009223027099003|261021123027099003|261102130727099003|261102123227099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	TFdWqCQV0PAyF2XsekwFLot9l0HO9ro5RYEdPTYRC0E/4JR5M+UU1mxBFpfJtDP7s1BQcerNWqAtw9nJoL1OzKzOowBYMGwij2icq1K/xERRrvUnGcNmLOPGIAptxc1gjQY7PgUm3oJzJbO6b1Zo6EoW5YbGtSYFpNFgrkMMliYv8wcpt4JeD0rpD+ClCbziyLI0b9s01fKRTNSLGbWGHgv6hbch9d5ck/4Rs5EdQASjlAKQ7di1/VXownB2SLIcfBTivSLNAyIMbM47Xt1gVugZ3i87shivKF1Xg4n+GteAZgzrh2QzpLoL2TNDRG2Uxum/pDBSrA+Pr41uaUpY+sh1xxKXuTvenbTTaOnCSjJCTHQ60QmiNPik3gLfPyADvUEyyYIQK3a+h0PLsYmpItsMRFiaYDApBZu6/GSuOy7crq62xxniIqqX41382/8vf7s1FhsFs7hZTt+r3ObEqLxyem36YnsFD4xk7p8AkWxn9m7xsV46PbaV5q/gA9O9jl1X/8SgBRXVNpEx+8S/RlWQpzBrEgN5Iwho82X4BUxbDTfoovGFHIlEVBgh6YiVs4LWlclkBRbea6uL3Ur7QOvr2SmQooMKsfyXYjHPagOpsRqJ26j0SiRniFBK5RDjk27gH5qND6bXrwlFMkJ7qDdlPBbcjndbXkRpUzRxXefTpznWPHSkOzcI7pFJ3nqVX5xYjthFzZICVBNjA8yW8EVY41Cf9YU7/nP7LJW8n8o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(52116014)(1800799024)(56012099006)(11063799006)(18002099003)(22082099003)(10067099003)(261026121527099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102130727099003)(261102123227099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8cOuKoPUAOvPjd7QRP+EjaBCWv5M9i9dDKxXzUmav3a8u2KCWHCt9nX5IGI2?=
 =?us-ascii?Q?gXH6+R8RqpW2CfoPzVWyLGlI63i5mKiQt4YdxA619c/0H1MYNoauS8YfMhHs?=
 =?us-ascii?Q?6f30Kx5F23yUzvvOHI605BDWagpBeSrbNUeq6T0p/y2UIoYTPR6gWnaFN0xL?=
 =?us-ascii?Q?HSAhS28zj2h+bJngido+MNUcqApLQSYmtKfL0HYNpnbyPRLhPfvPWuQgAP1l?=
 =?us-ascii?Q?C0i+BdLJpEXIpvK+70X/y3AWCNsURnzKkmJPDMSM1nYrPA6C+RCWMiPW3EaW?=
 =?us-ascii?Q?FaFksglqZeyy9Uo+B8ZG39v1vsYwLeLH0fYWBRaaB/N7sV8JQB9FV+10hJ4l?=
 =?us-ascii?Q?PkPjk6/QaXzvn0bQxuVix3+yHvETaVpC3aDRYxA35w3KBiundyp0GlS3ZGnp?=
 =?us-ascii?Q?TEdvWAtQNILX2/T7DFf2rgr2xFqq4/KG6U+nbMbQTLI6BFz6da+JUfgAV9zv?=
 =?us-ascii?Q?QnhhwMuzC68BxHER7LffPn+wsw+RHn56qEmMtxCEbycWDPflSzjCj13xnItV?=
 =?us-ascii?Q?ZEbNl8hv+yv4HJ6IbNumjZGsPVjGuBWeftPUyoUxziBlbLg29xxchot2sRGY?=
 =?us-ascii?Q?6kPDIAUiFnu02hqEO16+t7RDI8CbvAjVSyI3ut9hV3ibCx1c2oZ0YStKUpsZ?=
 =?us-ascii?Q?qh2UWmiFTSmltxL1X8kqK+u2XVkG1HEGYO0dcRM3XqS3U80IPxPuqLG68w+r?=
 =?us-ascii?Q?Pt9ii/UK9Om2Q/jpmVmoWf51AsiZeKSFG0JVesHTzFxl3hgG2Wa/Ujq5g8kl?=
 =?us-ascii?Q?pyJlVPdwUE3rqmQIrgp53fbgm4xSKYshUs7Yw1CwW25KvTCLNHLcn0Vf93Rm?=
 =?us-ascii?Q?YZ60loRxLOtAq6Bq0oFHh4tTTmjtTlu4+PHASH0ag/W/9/+UZE5uCUQ9ePUJ?=
 =?us-ascii?Q?ctwb241kVl0khvEIQn+XvBBQU/N3QfpvKUm9jLl5njDoNokbMDb+RofyL0Ou?=
 =?us-ascii?Q?30mhENlAKN2gcDNYjb61L1lRWTeEkyPSsJdxBW5+SoHBSYYE2R7QHPsjqyfS?=
 =?us-ascii?Q?25Ewm6CJLlLNWKPTmEDSUsFKnf47tBfiNgG5jWonWXY5OGu64ggw5Hfbg7Qh?=
 =?us-ascii?Q?X/mNPkDuyP08QL7mIFEq9OEF6JlY4rTtgJS7JA95g7/f7PWc8x1cHzP2xxfh?=
 =?us-ascii?Q?9vMqnLLmffpHQ41jSq1yocgJHPC47MKzWnlkGrUEVe2mcfKnytEdUvwmAV3U?=
 =?us-ascii?Q?GplOBuAp8oEJHl0TOjjx99e02fdpjtEug53IEcn4nVibyKqABtNoH/8Lgii2?=
 =?us-ascii?Q?vCAZiRp//yiWWcl4Zg7CB4ev5tPlgiZ3tGnIHbgbl1dEM6s+0r0UngVjI+DV?=
 =?us-ascii?Q?3BaFjlzyhyqm7wI17j818zzLAlRvQaUdO/SCgHD40tns7WJcPy+ra4VJuojf?=
 =?us-ascii?Q?frOu3WuHHwn634Xek2A9IT+9zPMHDYIoUZ37sWfByi6DZFsBMqNKBFRsPjwC?=
 =?us-ascii?Q?COu6pb9Ww0mJUKO3Q0ke/7Q6wDIAeQtUiIV5Pz9iVfcpq7SddTEUZSPVgH7Q?=
 =?us-ascii?Q?SH46mhW0DTjMp5PZ9ubTHYWHVsXm5UGZOfR+zs+oWNmT/vDDpsWikWMMFJ60?=
 =?us-ascii?Q?VzlWmLxWH+3s+tTAEuyUjg65CqP5NP3ZY+7hTQPj1YeEhd4B0Q8aR+C0Ac4h?=
 =?us-ascii?Q?vV4TBGEBsxPcKYWa5cMwISTQnPm82zu75pYLdPTdeFFEgoNTvVvoGFJIaL9d?=
 =?us-ascii?Q?NjINYpTfYIdBD95JUWbLmOTFn/5uNYy0RsEOhO5RUKec+Vtk62yJ7hR85p39?=
 =?us-ascii?Q?3WblzxSkU9T7+svXE3d5p43/Gf+4Fa1qzIu5vvp/tCDk/3me614V?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 84bebf4d-1867-469d-4a1e-08df567f20d8
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:33:32.2447
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cpfRBJDFGjUm/VYtwG6CA/vIL9G7gpPsPZ32sFyNgFi8v1i0jaA6IZXJgfrqbGQfschkFhg22OmHlUwTYv3n+MW0vwjKx77jzTPVDgBSCMIuRWOze0AUftRnHMsp9pjO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9607

soc-card.c is using guard() for snd_soc_card_bind/unbind() (x)

	void snd_soc_unregister_card(...)
	{
=>		guard(mutex)(&client_mutex);

(x)		snd_soc_card_unbind(...);
		...
	}

(A)	int snd_soc_register_card(...)
	{
(a)		...

=>		guard(mutex)(&client_mutex);

(x)		return snd_soc_card_bind_call(...);
	}

We have 2 concerns.
1. We are doing extra things (= a) before calling guard() in
   snd_soc_register_card() (= A). It might be issue if we use
   goto around there.
2. We are using snd_soc_card_bind_call() (= x) in snd_soc_card_rebind()
   (= B), but is not using guard()

(B)	void snd_soc_card_rebind(void)
	{
		...
		list_for_each_entry_safe(...)
(x)			snd_soc_card_bind_call(...);
	}

Let's use guard() in snd_soc_card_bind_call() (= x) which calls
raw snd_soc_card_bind()

(x)	int snd_soc_card_bind_call(...)
	{
		if (card->devres_dev)
			return devm_snd_soc_card_bind(...);
		return snd_soc_card_bind(...);
	}

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-card.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index dc696b0eb0016..437177a831bc1 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1160,6 +1160,8 @@ static int devm_snd_soc_card_bind(struct device *dev, struct snd_soc_card *card)
 
 int snd_soc_card_bind_call(struct snd_soc_card *card)
 {
+	guard(mutex)(&client_mutex);
+
 	if (card->devres_dev)
 		return devm_snd_soc_card_bind(card->devres_dev, card);
 	return snd_soc_card_bind(card);
@@ -1304,8 +1306,6 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	mutex_init(&card->dapm_mutex);
 	mutex_init(&card->pcm_mutex);
 
-	guard(mutex)(&client_mutex);
-
 	return snd_soc_card_bind_call(card);
 }
 EXPORT_SYMBOL_GPL(snd_soc_register_card);
-- 
2.53.0

