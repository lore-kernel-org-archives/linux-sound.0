Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212005;
	b=4S4lH4NosRWcwd8GgQvavlTfvIZyZgTYRVmxbYpGo51cIrXVeMzdrSwMA9rF9AbimxTE
	 7/q5MkHHy+3S99vsL2yBnDTyUrEOKP6tiH86OzOvGtf+Na4riZG/XrCjOaPxP5rKpsxq7
	 KIOkPD4yWL7enpMkXZwcTugmwatAoSzN9kY8y6UgfMXi//oeInpfowXi+hzrQ6t9Zlqml
	 SLt0c2sBbZdW5xnutjOjFGlIMjuN9ZQIjTR7wN3HCX3p6FIwjAqLLQ1ylVOy3W43vCob+
	 bdzRU7bKx8mOQjVbfFpvUeR3CpPjDeARvPU8A/vUDbUsZ4UIIG5XM66oGEGvVkK52Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212005;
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
	bh=oI5hDs5ONWOtUa7KbG0hbZ9KU7MdCi/IdgJOGU47jsQ=;
	b=FzuECgR8spKIgZavCWNqv9OCCXYMoPayfKJs0Hc9AWTu6ASZKO39o4vlfPdCLPLCCyuL
	 wVALCmK5+0zXWvVfLIWyB2VPvZ79WUjBLXqwVNhx5zHWe/2ZUcNCveCxqwifKn/313YNe
	 ePNrLW9EKtFN7cSP9i6g382nS57eDw3ZAEljeC2slabjGazBDA1Osv2iHf5YHcD5SWC1R
	 uoEnVWQ1KYSkijq6Sesca8BN0332t3G1CzTuN5yjWBkXfwerXFstfROkwn93t+KusFkoE
	 t1WzR7oCQvIwoPLW/+jqa92kFWwpafUk8tOk4jKjAqxRub6cQjYfO4NbS9IAFm+RwvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ZSjCoYJR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.65
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010065.outbound.protection.outlook.com [52.101.229.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F75606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ZSjCoYJR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YLLpkb/8VIAFU7mEFBRB5SrptbC5eyueu6hWpu795frhmskmXwNoyztnRrdBiS8QssbPp8vEyt4ExvZcmD8Lz8ducQqsxLBNgmx1XZ8hvb1BfeauBFY2ShmR5sh+uCwl9kd6S1aA8QbULmjubc+A68o83CKe10Ir2qMyO4TLiBOHhHRi7UCJzyBqsoK8fX4KEIIMWgtttL8S1oubqmU/4z3SyU9sDbgNeFszxZwpUIQMDwGdTGrB/1Z02X39CqkHyF7lffUQCjhxsgU4G0mIdJGKpIMsAkjsa0tYas6NH6BUJ6nsulIEvfhfAKqw6VbdSbgxZ1rUi1QMov3+oFsddQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oI5hDs5ONWOtUa7KbG0hbZ9KU7MdCi/IdgJOGU47jsQ=;
 b=TXe+ZGel1VgF6DZMsnkPl/SmJ51OLO7gqiO4LyLEI2g9WPrQ3Om7Bmru7rshxeGnSO5GFVLoatKnqJb/hZozSOMI59qLFU185al3ElPJ1ei8Yhu1Fdyx8d8EYxq12ZKZeuGkcCrLX43+R7tci3AFVbs4nnc0HicG11j9IzhKkml5XkElJlZwfbXUXanCeAA4NoRZIFEKTOm9kkjQj+6FYImSqAueuuSulFr40heqjMDFNufWrRGDpiwoRNJpk48XmVjahaF5dqlP+9j6wkkUo4ffOifgeVIdEvZrU0EvQ+IOr9HD7n6Lz8TNheIcmrydTloS/B47j+eB+dhJjqv2sQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oI5hDs5ONWOtUa7KbG0hbZ9KU7MdCi/IdgJOGU47jsQ=;
 b=ZSjCoYJROP/r6MoTR7HJ0TGzYcBbf9YSxTq6twOBwPklY0ClH0E3hD92qqFtchg+1s4xiZ+5EdIbjY9q/+swPo5Ls/tiUMO4YnVKyRKaEcDuhZPxUIHJAFgdKcaH8pCEqS40LVvZI/BE82U75s0aqq9PDY+kMoutvQ/WP+/b6Cs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB402449.jpnprd01.prod.outlook.com
 (2603:1096:604:547::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 01:33:23 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:33:23 +0000
Message-ID: <87pkv4bq8x.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 07/23] ASoC: soc-card: move snd_soc_card_is_instantiated() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:33:22 +0000
X-ClientProxiedBy: MW4PR03CA0344.namprd03.prod.outlook.com
 (2603:10b6:303:dc::19) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS9PR01MB402449:EE_
X-MS-Office365-Filtering-Correlation-Id: ec692006-a311-414e-21b6-08df59823e42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|52116014|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|260925021911599003|260925022911599003|260925021311599003|261102130727099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	YQhsgiKvEpT2liBHQi7dun00a8KDVuCvhFDbpgUfJVLFXIWd7ajb8Vd2jsZo5CkZ2Rsuou5t/Vz8p2+hzX54YKVu0KGzuXU5F7n6iTyVL3eLc6z+KaQ293FqhHo8l4qulmzLcbkHwxdEUFzKIOq+EzZFX2sQ8VluVxXhS8d6qB/ZJUuiwOFPb5jP5IJeqv0gQAxoSD1OxIKO+GCQMIDjkMDVcARtPdNeJlG64paxx+pFOkXMj6qEZWFgw3kyISXlQlbcp+JHg20J2pW/fyPl1Cb+X/w1j7nu85LIdGi+8nquIIPUc/JRcbmFLRHHSqNTqHjX3PNlJhRWS8VOdrI3sgFQqV0uhl7x3/Rdia6R4tVNl6ic1sgr+aX8MMUQHDNVIIu1CndGG9RfaGcpSnlCVXqf9fNlWiiJGE2KhRyTifL6U3gtagyedneNnRYJZWfCM+nLA97O9MHvvaxag4tg0oNaPqJyQcKUkyTh5y3s2M3TWRJo1qpiZ2QmJ/QscooLt71D5aVnsVe+Vi/lJ0kzNRGjzfayAOOeyb5x5L5K8e4Bvd2IEU2nheAkdW6Zx5k1FC3qkiPQCfHMuxMKgQW1z76kc7E241tp976LdoSiAUxVKFuYLJoBU2lZY8l2b8EES2WZMSNTVPV53QN5IVXPeQif1Me8lWeBPZBwKEoEra8fmAxIs3NCJUHu3IOKw42FSzruGmoa/eHdyCujZeeS1MWvUn0Nx14CYiiaiMEir30=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102130727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1i5Ha4MRnBZwwAQ4a1ecHUgztYXvlrCCherKqV/jtjb4oCOAAk2UFO5KbLVR?=
 =?us-ascii?Q?xzVS8f5GXc8eR3fMwQewQKFGDcl1zY10lzA/vVkQrDXf18XsjHYB1HbmeQFq?=
 =?us-ascii?Q?Oa6u5+9Z/My1rz91dcLAO8rGimVgTSowcPTUsA4N6GoXmmUCkxw3X7OFdH9D?=
 =?us-ascii?Q?B7HeUz75rBgM2SKohiZ6KSc06kSV+krQIQ3ippIqr91U6X26+qjcMvGOnbtg?=
 =?us-ascii?Q?MkG6VyZSR7gAMKcqb4vrq7mMmpEWF+Z0D1CuenvtCbqS9TZHyNEr5F6UpOKU?=
 =?us-ascii?Q?c9Wbt2HYK8srep4oYvKuLnSIh2mF0QrBFYv+FVFT+n7Pb7QnuP5+tM4MtUBM?=
 =?us-ascii?Q?5+y0bCd5zQ2F8vymA9B9IncOw+m2PLb6gZfp+4HBBOLLTep335N//fTEEPJr?=
 =?us-ascii?Q?7IcyKzUxY/diSPRZ0CFPPd/PhVwtT+4QaT+vmzTllaelVjGS5QoNzoMmxPSv?=
 =?us-ascii?Q?oCx/sc0M1eHULOJPTyP9DizYL58VW4VQLlIq97jfssuGBUC9o7DH5Ed+GTtc?=
 =?us-ascii?Q?ZHXYe8YVGmgTTN9hSCm8G4x5qIuGzsx+ThhwXnimjhCdiSqNB+kqx/0tMLpu?=
 =?us-ascii?Q?bqsvac6VpvvH9gz2EgA6bFAazqH61OsoQmVQfyIdwFeIUg+7t7179Rum0mGT?=
 =?us-ascii?Q?Rl4/SOzWlC5q0kSdA7F/vUZFE9jZjxaOsmZzsTTSbNSJ01dfM+c8JH91Ofsq?=
 =?us-ascii?Q?itnJM8fBZ0DSlDU0pfIB/HrQSdVb6e1YjFobZCWFOCtM6GVuGrA8MkEJ8KYn?=
 =?us-ascii?Q?4APtUXjKR/bZvlXhw67ps/hH5DCGcZp1O2DE8H9x9kdsbgCjn/yA+jjL3AfF?=
 =?us-ascii?Q?faGb6yoVZgq31aRaWsGUvwLStEHS8kiBkaksYkg0mfEThCBuZaohPLbWryLl?=
 =?us-ascii?Q?CbPsbxnX/Y17o2iS/WvtEyfky/kNURO2/rPnhjOHIzMbT9sLtyNhOgmnp4ry?=
 =?us-ascii?Q?Ez4YZa5VggbZS/CbaDfsrvKzeT0e7H9t+hGWXMlxDUX/g/ZcEjtr7ZdWaqSx?=
 =?us-ascii?Q?ixKYX1NrD6ep/5rdWxm49WSF2oF47i8p0tpKBraf1+6otUYxxD+bR2UiKmfZ?=
 =?us-ascii?Q?D1d2zHFzQb39Qye9OqFpV7h1zI8NyQTHEeXgVKpgW8DAQybCSJgHPHVmWU0I?=
 =?us-ascii?Q?K8BdEWENaWPm1BDcQZ7K/nGcJI8b3qPJD/QrKkH6Dc2y1GTc+DkVqQjZWZjY?=
 =?us-ascii?Q?+7mKEK0STQHMmZBwMkYwmJ3NP7/tjcHu8z5dZxY5zGozomYa7RPqXa0fDVfW?=
 =?us-ascii?Q?MhuWgm3RkufyyaDPxSeKsmDT0O18zMyjrw90X0X7VAyPL5pDp5513kPibprb?=
 =?us-ascii?Q?fr9Lr/YAyQlFKlL4YIfSQ4kmnPNNvQeLi45iL0dSOWphiwrZYC7HPyDB7XKQ?=
 =?us-ascii?Q?85zqeum6dV2tqjVSu2fxg9vX0QYHUn2N7Izy84CAYvwen/dxrTSEITjgBQmP?=
 =?us-ascii?Q?f0+R3nDuYeZ2iZFiJA+/v7Cq7MM1sWIjXg2cpY2qYy8USfuDSFwLRM8s8Qis?=
 =?us-ascii?Q?fybCau8F6MAxwATAcGXg4qOrexta1AJcKhl1i5VGlejGbWWxQdwfjFB4koa5?=
 =?us-ascii?Q?kMtTNkfXxHUhjMT+a4qn7zUuexzgJi1d6E6LR4QVvv0B207OuCZP5VTDttEI?=
 =?us-ascii?Q?owPaaI9OAeYhGqxvR2bxgL5BPrrFfmOqCBvp71GLpLOAIVGB3bybp56aR57z?=
 =?us-ascii?Q?A1uvRiwkUMLuXHCloVePv8bpXncX7IbXk+xgSi839c2g3oZ61lM1kIKRzYT/?=
 =?us-ascii?Q?aWqUvvvuFsk30NU+KYejoShJ15dyYys=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec692006-a311-414e-21b6-08df59823e42
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:33:23.6799
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7+HWE+t9lMt2jLaX2XO3ZQNlFLMurz5MTuxBT2V9lREUuKjP4CP98FUBdBOmB+nH/XvTiQmbktE2c2UtrnPERIDMXAUQw7dUChNIZHQ9KjmYhlkIBCe+WUiwLvr1Tavx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB402449

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_is_instantiated() to soc-card.c

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 2 ++
 include/sound/soc.h      | 5 -----
 sound/soc/soc-card.c     | 6 ++++++
 3 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index ed65663b274a7..08b4422934312 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -116,4 +116,6 @@ void snd_soc_card_dapm_mutex_lock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
+int snd_soc_card_is_instantiated(struct snd_soc_card *card);
+
 #endif /* __SOC_CARD_H */
diff --git a/include/sound/soc.h b/include/sound/soc.h
index d30f7ac61b7d5..2dec156448cc8 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1097,11 +1097,6 @@ struct snd_soc_card {
 	list_for_each_entry_safe(w, _w, &card->widget_list_head, widget_list)
 
 
-static inline int snd_soc_card_is_instantiated(struct snd_soc_card *card)
-{
-	return card && card->instantiated;
-}
-
 static inline struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card)
 {
 	return card->dapm;
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 99eef2187c949..9e7ec7abf34e4 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1185,3 +1185,9 @@ void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card)
 {
 	lockdep_assert_held(&card->pcm_mutex);
 }
+
+int snd_soc_card_is_instantiated(struct snd_soc_card *card)
+{
+	return card && card->instantiated;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_is_instantiated);
-- 
2.53.0

