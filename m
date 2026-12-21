Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813263;
	b=rZF1dKfLPvxdVCvyN563BDLmhbX+JTD0QDpDYHqIrUnXwRx172kkM6Th/wilPv6YoVNL
	 hjoXT1nAQObYYuF5NB0EHpch0Foef7vW/jbEkEDiJkxkIEcfZ57+bgaUWN3vXBBzmrCbz
	 ygO+SS1xjQX4UdmexjPINMkHzbx77ixwUiIuF7Toa0yqGnLvRJCzXJCDzNqOOKYDbUCz5
	 Xdr0iEU6zMuf1vIOav5ojd4Kjc20cYL7nUzHawsrBy0qxTryJ9GFTb0uogDTEPn0UYznK
	 D+WKcBxB6R813YYnYeuX34S5n9bCMgNY5kk1Eds/XENm++4BxOaaW1FVUWcSaeIQyZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813263;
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
	bh=P6tCOpxTRVl4DXGdE0d48VtscgYl/WxKgfXz32l6Mlk=;
	b=UOSttwJyWxdfx2vT3ViFa3/50/FsZ0/RgZVB1JLgHI5E+tvOVF30LmFv4Q/qFUr8i6gl
	 E9jPzZeO4ol/AUYD27HbJoCdSQcdqd5muVYHcLaKofrq4OsQ4JV2l4yaIkcgVvzSuJ69Q
	 AJ0UXPiy8/W89YddhQT7jxWRJl2RfU4z+z3xezP6ij21N8wbdzNpYbuKXwKWQjpk80wVS
	 lSyyoT/6L4YV8C8lWt7SCxnZj+VvL7RfP3Udt6kYe7KK7Ida4ho0otNstTvqQUlbExp9+
	 X2F3P1o0dv+cxpU9uAjum1Sp7RuMB/U1li+DsJlJyNnP9ELpVZR40d+fAh3ojpwJfEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Eh8gVYVV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.0
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011000.outbound.protection.outlook.com [40.107.74.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A14606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Eh8gVYVV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sbuDDiTTh403vVrbh+pjnbReGDtYzSTs4QW0oUlu18z0dH/Jkt4ojv9d68WgPeWJE7MO7AhBqLlJBk1l1ZT8hH8GrZUfaILKjODP6ccUFc+5tCGbEnwhja+PLm2tevgJCvhyioKsJm6jHgQZiRjoZN6GH+ukcgGKhF2/LgKH0JrFZM4Ca/nj5pRuvN1MM8n+ffrmfAQ5TbInJM0VwWOgD4ez1D1kdlcv7iPcJTttxIKZQTgBqW/+ltRkLNoGSD+tssIHbO5OMu6qFKuIN9J3F/lfnFz8hUFlPJ0nZya/K4lCSPckMGOYVKJQIhYAQv4QnEj0yitTTfp1BneXB3t6Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P6tCOpxTRVl4DXGdE0d48VtscgYl/WxKgfXz32l6Mlk=;
 b=D4vV38W9kLiEnIcBzDdwK4B2SewPHtwIAv3mrRVU4EsjOs5kIg5LUMe+zNgnl0LRBW406kauvUaG1Q/+n7a1gCEC6iLHeLV07lCst/gEsojaE3P0eL1dbb4HbUorSRy32C57e125Py6iPqPK7FJtWtOXM3saFvtDR0Pj4rTQffwtibHVK9CtzmsRjWT4uM+hc3Etx8e6Ua9RETzvaBS/aFMq3LHMaR5Yhd6FUkFsA1QV2iek3se+1EHA9nFK4pm1fZmDr0QCQdSBprJiFB52uyzYs/DWmdnaRElARb7slm6ucIu8in8ygnJlnzLKTFYvDk+Apwa65oa8VQScAuqP8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P6tCOpxTRVl4DXGdE0d48VtscgYl/WxKgfXz32l6Mlk=;
 b=Eh8gVYVVI4+JNlgqjoHaMph8dFR//R22lqyiDbSZPMIPxMmJfI/gYIPA2J3gvl4SdT/7Y9rBlJXkSNna/OyYqhm6liiEJHQIkXEmWJD9xRYYXv+Ku0wG3DoTP7rUjKiecNayimThiZLlQ8cHYAtndHeGOuhIxlKtPWFLgii/mhg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYWPR01MB9678.jpnprd01.prod.outlook.com
 (2603:1096:400:230::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:34:19 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:19 +0000
Message-ID: <87qzfbbhf9.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 06/26] ASoC: soc-card: add snd_soc_card_to_dev()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:34:19 +0000
X-ClientProxiedBy: TYCP301CA0027.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:381::9) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYWPR01MB9678:EE_
X-MS-Office365-Filtering-Correlation-Id: f6a503af-117c-47dc-d1a4-08df5efa26a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|261102130727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GIVVzUgybxPLaTJfnnCIeu44pUVsHoh3tAhNtVQ0iAC3qBdbnqaY0u416Ugbkji8LrWlxtxEi/8Up+UWTFHXT6bDPH5JWVkYY3WRtxr70ydE1eKdZ3+vyH8vhsHxI1klRKwgKgzq0XebP0uqbdqW2nFmo3bU+NLChLIAW+mZZtNbUzVwJd/sGm1MBYarhD0CTvslunmCY15AymgHpJC+c+hZB47xPQqsCSg+qxF5iODTWSTlqhum50/a8E3BLF2aRfs37hs/9qQ4IAIdBukl7gjX6BOlMlBH7qW+istN72BDzbVoA8MNhaYne0745OBOL4DBsQvYE/j0qXdEdZWepl5in+rHWdNEi0YbRtOtT1RxeJ9PGsGg0KiGVkB8W4ng9UU6OQWnW3DxIjkxB348k9+Aw/PeFDXLsuzlaBNIA7d3RsWLzrcZ7yQPlNUz2KDgyrBSBhnZcld7tsXurBd9BNnKurInyi77DfZoVhypNpGPyQ10I/D4yortnRRfVaaCfoR1Cawv700XvfJvTqWZ4O/EZ1daXfWgEaAdrd5AZuXg08H9DHOlvjThtFsoaOMiTxF1sgJQvpJvi6kYv21nMD3zRFZgf3HBNoxlc+d8P9jy20rb/4RD64U31o1uY86Li82vuvI/VX/M2nSIDalFUuDc+bH2OEaDlxE2gecWloX5+eJWF644bBIiSw0kVG+fWGBLsyLIIrlwMNvo2dm6e/XTFrp2T73IInlUoPZPEIk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261102130727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QvYE4FQb03vookQ2fGPCwDl/NGtjWOrFm0v6OgcnzkAIS0CawZjvZcC6iAiD?=
 =?us-ascii?Q?joTSrLPE3NDaH8khA4WyzoBjQh1UMLaG93MWrcSb7hj0roKTUYmt3+GxE1fZ?=
 =?us-ascii?Q?FgWN1QDGczbNvQK0tVGbnCDR1hsF7TeWSCbCNWaC2aX6sBWnuZIOP1XutNqp?=
 =?us-ascii?Q?C3U6ipTrVGs9BL7ctWlps+uSwqwMbovIALKxtrmUgN3Cl9ULVL7GavcR9YUU?=
 =?us-ascii?Q?k+FwfBjwNRYn7hereFrh3w3/dxOXLzG2uh/MqWZrqo0mNheIhQWZ5KGTPLrs?=
 =?us-ascii?Q?iq6541U/SnnkXVmXu3hTACBO8C4yfoVlpVO9EouqMV/dc+E4ed2jLaOZo2lD?=
 =?us-ascii?Q?c2r65hfOwJ4PtmuzwGYkpIxFKzTDxOxik6/EiOJUnEnD1BR2zEuWSd1//Gzy?=
 =?us-ascii?Q?dCMwOikb4/fzkCNLOW58b62ufbG6dq3or7XqX38NxFXAMFVeuRDOZOQQzofl?=
 =?us-ascii?Q?aCNtQGRO1AnibvsvWP3C1Wq+iQmfleWwq/tFEefCEElC+CGITH88ZvFaLRx8?=
 =?us-ascii?Q?IUNaLLfYCOdDFhv7KqdzKf/FCmlL2qxwkln+gCIzVuLTdZtRf7LGlvZa4Mz4?=
 =?us-ascii?Q?21FrPnkkRubrJUW/5oaUTvP21tQzRv8NcMumIDlB9Sc4wM2fNIF2z7chYpDX?=
 =?us-ascii?Q?9v10YmfAB/Qq0KVU2TuhjtEKYZ0c+kiEFKeOVlAxpytwKkksrokM+7HqVwow?=
 =?us-ascii?Q?eiNODmmoy07LlpUjsElNXN84IoC7D6wx5l+78wJfKsvdheng89q0s0WkbHY+?=
 =?us-ascii?Q?9DcZcovojnFhpVkARoSeIF0+sVSNmNZqabrn6jhCUDDG5VbzqiP0UAthX/L1?=
 =?us-ascii?Q?AkOEfbTUJR3c2+Ljjw5WMYu4NVHM4OtUrlpTyNOImurHLJmqbRQGnT4La4Ez?=
 =?us-ascii?Q?Q0yvVw+GZhXWJ7YRL2Sor8LyIPA6ULLGClLSJwQ2dCp/4B8oC4dB693eE+X6?=
 =?us-ascii?Q?ww8/HI0FmJKu2tVkH4TsCho6kzAmQS3KAZqfJHyqPmPuu7s/LrHduTEtIKut?=
 =?us-ascii?Q?fqf7o52+nkhHdSRdPzbVvBY0sodjGPdlCx9CyzkJQBwJwJiTmKoBAEBprzD+?=
 =?us-ascii?Q?g+0u/9ZBTHvaDf9TG9XjMIAMbc3PujcSceJD6fS72bTyv6NkN/CQ7ny/1Bsq?=
 =?us-ascii?Q?vn9606wEQvxLck5I6mwES1t5Q4QdkbqpC/GogxLAM8OU/OJ8r4fEo6l+CI+n?=
 =?us-ascii?Q?+myXxC26ok9/pbXYty7V5/I+rrzNQdSPi8niQRZLDppmbGDhldzLMlNnztTO?=
 =?us-ascii?Q?jFpfMvyCVMSkxvjmvYlxFWeyVkesa0EHWvS4EHx8b/AurO8f91CTgm2PmyzD?=
 =?us-ascii?Q?49i8pjq8AOFsmeSn6tnS0r1q5C62q8KiN1Ol66ohBlITzH2xU4A6zGjRMhWl?=
 =?us-ascii?Q?pms7nqkgqYZsv9alBa+CtaSQ/NK3LK3mJuZBBRi32afTPRvCZdD3E+XiguYG?=
 =?us-ascii?Q?95GGYQZZr9eIa32ZMbFByfmVKgk91X3QpsdavKdaeF5q9OINo0fI6VOX/sc7?=
 =?us-ascii?Q?iU4/FVF8VkD5F+nTnauVrpxQ8nWTSWZpNrCKoqZM+i+NZh2FmoFQ7VDXMNwb?=
 =?us-ascii?Q?qw9euZrUFk6iwmVfnbg8OIRJ4mxHzT4NNTa/NX7sUsbcJDwMl8mf+lDgMolN?=
 =?us-ascii?Q?rq5nWIw8GOwWzXCMCh78UqOhCz892jmZasCTzIsIBaxZr69EtzEpZAwXGrqw?=
 =?us-ascii?Q?vXPV4kl29xCHgQuDkkfH9J4Vd6MXQ6s/aeuCjMqae+6i23TVYTC9alIrHpZB?=
 =?us-ascii?Q?VF4p/fupoQokmOtB1qwk/DBGQXBUbV1+OsS3Lsp4Lza0w35tFWtE?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f6a503af-117c-47dc-d1a4-08df5efa26a9
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:19.4844
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Of/VLmS1cQm2NW8B7CIJ4MIILNV35+ev4lTw1uBZH27xmHTn/q1B8vTMjyMYXsLPjtHWurDiZjV5lk5Tv99Xk4F1woTonLxmxTUkESeXHVJsX9LZ7rqp8EEgceLu35jI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9678

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

This patch adds snd_soc_card_to_dev() to get card->dev.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 1 +
 sound/soc/soc-card.c     | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 27289b869ecc8..f725f6d709a56 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -91,6 +91,7 @@ void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
 int snd_soc_card_to_num_rtd(struct snd_soc_card *card);
+struct device *snd_soc_card_to_dev(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index b89bc349bed29..fc8e39919cf6e 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -45,6 +45,12 @@ void *snd_soc_card_to_priv(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_priv);
 
+struct device *snd_soc_card_to_dev(struct snd_soc_card *card)
+{
+	return card->dev;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_to_dev);
+
 struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
 						struct snd_soc_dai_link *dai_link)
 {
-- 
2.53.0

