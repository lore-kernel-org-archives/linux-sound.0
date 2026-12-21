Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813244;
	b=5F00o7KAEO2+EySDmw6nyvOALGTLYtEZvDnVtldI9zCvWZN0ihpAs/wqAQ71ywfY3+Ik
	 f8HS1q1ZYyEn+zyD4NHubw5ExkjA56kGqgktylV95wPF3vMrXAIUAlBqUvyx25/4c1Ksp
	 jfvo31gpbRAMJH3ji3wNWseCrKyPP6rLpFyxgfbvceSAQ5FxcFhyDXj3hTjbFGiblOpmw
	 ur1KDfxaE8CeayWt0tCFFd6fqnuQMraYDQdc+uTJvetFgAhoQz1pB/hqJdVL574BpxJ7Z
	 UgY7ez1ZutkbddK5dcaG1FT3cScpvEhQNdSTBGK/dZ0A+raFIG7edD02y0ZBsyzjdaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813244;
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
	bh=mi2hT7UCAQM9bBrsFoUOD8YicNYBF78DonYsXcr8y0M=;
	b=mwQ7S/cHqMDTpKBcNdyUTyN48hkLAjMFShi41c9eOLaLkWdFoe0SUJagoyV62O5XH5ov
	 V3i3Y/YtwWaBZeqyhRftpnC1vl3N1rYiTVykiVv1o/4rSqrqaZniGE0hnQAPGs9wV5ciA
	 WMsSaana53a9bpKzcGXDaMml9uJcn7WJYvUED3fjPo/tf6Iu/lKqhKs015MYnZNu1Xe0e
	 VGyme2udvCgzxGzpiyPBNZXO1AmHCujBirdJzPd6zoXXSyxUt/u1pRsX0OF9WZbcnfz6z
	 Hcet3hixuDjDe54FjTgtlUUhQXoA6XSlM2JzzWQTsETuOi66EobV1/8+H2aYWN2Bijw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Ys41iW4X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.12
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010012.outbound.protection.outlook.com [52.101.229.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E73F606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E73F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Ys41iW4X
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l8em/WWKM73jqNxS0lmoyapvPTJOUgFZoyvdIcxwJD8v3KpuqAGHSEya61Eo2Ya9qD3CZyk+hpI5kziqBOtsAjv+9CTBYgcXiZbCJdUEUEKFrI6ul8SbOslYhxyjwMcF4+axr7uheujdsiA5RpaEJ3hDYPEVvv9coTlx0FyO34EOfaPWMFWEYA33Lw6NfzzEFZ4pim9qTDQYtSqLfe92EpYL+1BhFBLdL6H0kt7Fu5mAITU/6WPJaA7/8iGlYBMtFWAW9bsiOri4fxY0YnzVzn2sFSi1aAROA5tW63BMCoPF+5gRWB6OnKK6MW4dVMvho2w1w8ri3ABbAwi8eGi6Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mi2hT7UCAQM9bBrsFoUOD8YicNYBF78DonYsXcr8y0M=;
 b=TRu8uOmENiYah8gW7xD7K53ZJL/qp92kUNn8E6VPji39m76ADWG26AXv6NNDiKSDEJO2JBEJ/IsIAW9S0YdEtPZ+P1YkO0WXwGeHiKgVqr8g1tOYkeQo1fjHbO2pbW2i4zi47KWO7AbW6uFqJIcOx6nol/YdQEU43eBf9jlRJKRRQZkHpC+y2u5edmGJiVwXU079B8kXb91u6i3Kxb4FiFpqTnNOaLuGhegzakrw/arxfXqrPCWhAlfwCZgz2cunGMJGrzz5uhWo8fdOhDtRa+ERlpdLSc13SQ7aNjv2XOM/tzPDUfujcVYdY3t6T3VJWt96+VpO4pZnC0/WIFA3Hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mi2hT7UCAQM9bBrsFoUOD8YicNYBF78DonYsXcr8y0M=;
 b=Ys41iW4XzSuiC8q2p/ua631vQt8Nk5ZQ4Juu+Q57/Ui/6UDtKkwg4+mpcFqsTZUqmXax7xWdw1WeE1qA5iWpqFpsbgC7IFB3jcZ3oYd0N2IcohjLBWSmBSkBfXsANgrqIg2emQ1GKeoDdVGujT5dB0ZLV1pR0H3fvvW5BaKFySs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYWPR01MB9678.jpnprd01.prod.outlook.com
 (2603:1096:400:230::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:34:01 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:01 +0000
Message-ID: <87wlp3bhfr.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 02/26] ASoC: soc-card: add soc_card_{to/from}_member()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:34:01 +0000
X-ClientProxiedBy: TY4P301CA0065.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36a::14) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 6183ea23-20a5-4820-2cdc-08df5efa1bed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|261102130727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9x3+b62fmqFnLqMEzkR2aj87QacXH3p4P63FeRveXfWvJqmwpmKhPrZrP8Q3eRDVFtnmvd+7+A4pO3vlf8tPsP098vNLE4aq3Sc0BLUXrTZMokJecQuc7f36ImYDw2bO7tcKTQA3kc8pBsgd6YiImcNP1kwFXeFLnrdnnbweOvdVrVW6E7/nb/Gb5AOGZo/VqbDBN2lR7YGvIpoTsOUq+W+J3wsQv6L+drBgoPjBdCHD+6Jh536rXJRY1crJxPuxM66n5O6SY8AErJDeqU1UAShSvhL6METXFh+sbik5TAb10qsPq2kBRG1jru+1k/rh9zHkznU2ALplzu5JCasmHxulTTLiJLAqmFVC7PYOiEyEN6lzFl/zptgf19DdTjVE6OIJ0bqTzRPtM1q5fT3rJPILTcWmbHdOgTIM3L1+x5/F3DJilN3JXvJfYrzYzocwScc4HKDZU2KpwV2E63JTWZVigy5AoOZ/ehMZB87z1QSPE7jHC0lNkeqRQdEhAk1yUyTnlVIEhtsbHGauAWMWS0YeMgEy7V1tY074JYPwbtG6DAXKtYEFEo75uOlwvPOFVrA0EGnFJ0z/xfJeKcm4JDPExwBwVDIldA9yOGbBEkF8q0AQGSDiHCr411eZK++uQt92VcpcQkFv5/NmC2hUR11ZVcazL/uJnXYaa3tU/ynkExyHrk78GbM42zqomHc/aX9pUgiI+VFxPQd/YD6rnQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261102130727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vnEjBozPA1IdPYuL6EIJywrB6e2p53fiMiuaotTDmMtjDT1nfWVZTsS8W9cQ?=
 =?us-ascii?Q?jAgRrRUrrk1tNK/w9m9LZSEZZhyD9rrHz8sn8aYmESKFP0eNTuPj+hdJDPNk?=
 =?us-ascii?Q?tE1NPQLcm8cuxA1ERc/liuDASZNW+jhsaQpE+f7xU16n3weAHMFlAJYSvn+F?=
 =?us-ascii?Q?I0qiFap18tbsEzmyPJzubi0nVljwI5F8R5xlL8YhZn3qCUPPqsLnKQ8qjBIk?=
 =?us-ascii?Q?zz/EeutO5SsFnPYiwkOoajaTGEmwwRjfytqGIePVtPdMj5k4RbDMnCJYYqLs?=
 =?us-ascii?Q?n1/4+yF4XqfuulsbwkQMk8+HXSaG4Q1HbdvTcoBZeU3elLsBhqMNRmmV9ilX?=
 =?us-ascii?Q?zCZY9USD/uorGXuCjA+uWeFZ9L4sPhRZoOlKvOSZb0XzeOEPb40llmr8xvTo?=
 =?us-ascii?Q?PTS7AfluDLE3NCrqgNtP6u3Ufv3hB6dQpEs3rM33GnlLgzlOdGAZ/dbxDOq7?=
 =?us-ascii?Q?t4yTZ+t18+KCUsWfKYALQ+ZJo2bFNm8JiIrBW+zrNkUmWxCUGQrFbWt9ssLE?=
 =?us-ascii?Q?zsCJaJRefEjRztQw42dCWQfwJABLOF0ke8FfEmYTnpseDsU0jh5gWB3Z9qk5?=
 =?us-ascii?Q?JuY23v9ZWQMHGTSWiGEmHZwEYOaq9WzSrPuvJKzV0lPQD25yD7hzwhc7f77r?=
 =?us-ascii?Q?038JOJIKgxloigJ7HK/xAFH+1Laf2qgC4Zr9fnisRrD4taxKQRV6jhntYvvx?=
 =?us-ascii?Q?dgx3sjPyombIr32m2z80TxnvPAFWhiqMSH6Dgf2Oc4gNlFeVS3E2/ruZm9ry?=
 =?us-ascii?Q?tLg7trWrhJTqGJZCjbT2isGCSQfrC4sITjhfqKKmvMu95k0uZrP8TTBwH3LT?=
 =?us-ascii?Q?56dR2v/lL2pl8gASNGBqZuB/5fbcMlWpMJOXihJJHZ5VKkwQNOZM2zZ7VBsH?=
 =?us-ascii?Q?3MYhIYu6ba8hxnKtX49TdDd2C1y2qleaIjYAABoFopVkxpPkYAlppLP0+x0/?=
 =?us-ascii?Q?JUYsw171zI8MTkOw418OMq5+A4NrRc4a95th4Pf7swn8SFl9ct1KtcVjpQgy?=
 =?us-ascii?Q?iDXR7tLnCVSykwqTbCqAVLJpVz4AFr0maqI08+x9pAr0TW5gnJxkTlg6FOoG?=
 =?us-ascii?Q?+WFmFdl8BufT3lqVoJWwnpHNA6v9E2koRAw30FhYp14S4vveud5J7MhFv48s?=
 =?us-ascii?Q?AL0XzYMpJCNdjc9sejInNS6MUJlEZ09udVJVkwfARstv8kkpA1gZs0mWTCEr?=
 =?us-ascii?Q?dlHp1lvjC7D9004E3Bp38g9XvBIY3SuoT+NR0yR9H8Z9pz53xFSMbd6uzqZB?=
 =?us-ascii?Q?lbqg3ElF8GK8D74m35m+SAg2EQ4WSKm5dOcgMBlVKGMhMqnAWleO5dl7tdb5?=
 =?us-ascii?Q?sUoKel0NKjbXXQyERCvipAoMiiwvS5eBn1rhhpOw7AYx8nTgTz7q0EmfT1WY?=
 =?us-ascii?Q?UvFgr5qJtFIVlvN5GNF3uIraD6HN5uncxMLyWxluPgvjtvXnb62xlmMvoAYV?=
 =?us-ascii?Q?LQkm9siEs4g0vJcc8sw8MzdoYpQ872RoxL9/UB60rSVZWnpOp5crTCovMCBg?=
 =?us-ascii?Q?BL70jkkcHeVvhNwTdotppCPSg6EVhiVbeAbStUIZXiqco4p4oQWs1q8AguOh?=
 =?us-ascii?Q?HGXpbUnCDf4/uXL7aJwD2uOt6Baxm3ivkqlf7fZO6vDX8igKlU2nwip8gy3t?=
 =?us-ascii?Q?1pk/C1K2wk29pca+1fCYqfpTKDq+usZPNNqbAKv7nzKOb43bdXGfISX8E0FU?=
 =?us-ascii?Q?y0SLaSHRixY7ua4TfYP3UWvfNZF1taoPzvDY9RwKXUT7VbDIuDWNauYUYZDC?=
 =?us-ascii?Q?gh4nx8hH5zfL0fVqi7hicMyLK/t5Us8=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6183ea23-20a5-4820-2cdc-08df5efa1bed
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:01.4113
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vYIKJQ4leY+LuivBIANsyFHHbAEvX04xp0/srQWNi0ILVPO3WtZM1bLPAwnYY2HI5ifnT6pF52RBLxfVrHwI9GUmqdtZEP2rFPFq1reLQ9uW0C8pI1PD7VnKV3W/OwK3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9678

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

snd_soc_card has many list_head.

	struct snd_soc_card {
		...
		struct list_head rtd_list_head;
		struct list_head aux_list_head;
		struct list_head component_list_head;
		struct list_head widget_list_head;
		struct list_head path_list_head;
		struct list_head dapm_list_head;
		struct list_head dapm_dirty_list_head;
		struct list_head unbound_list;
		...
	}

list_head macro uses container_of() which expand a macro.
The "member" here is the list_head name.

	#define list_entry(ptr, type, member) \
=>		container_of(ptr, type, member)

Thus, we need to prepare each list head function to access them.
This patch uses macro to prepare snd_soc_card_{to/from}_memebr()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 18 ++++++++++++++++
 sound/soc/soc-card.c     | 44 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 62 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index c8d0cacbee731..8940763071187 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -97,6 +97,24 @@ void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
 struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
 						 struct snd_soc_dai_link *dai_link);
 
+#define SOC_CARD_LIST_DEFINE(member) \
+struct list_head *snd_soc_card_to_##member##_list(struct snd_soc_card *card); \
+struct snd_soc_card *snd_soc_card_from_##member##_list(struct list_head *list)
+
+#define SOC_CARD_LIST_HEAD_DEFINE(member) \
+struct list_head *snd_soc_card_to_##member##_list_head(struct snd_soc_card *card)
+
+/* see with SOC_CARD_LIST_ENTRY() in soc-card.c */
+SOC_CARD_LIST_DEFINE(unbound);
+
+SOC_CARD_LIST_HEAD_DEFINE(rtd);
+SOC_CARD_LIST_HEAD_DEFINE(aux);
+SOC_CARD_LIST_HEAD_DEFINE(component);
+SOC_CARD_LIST_HEAD_DEFINE(widget);
+SOC_CARD_LIST_HEAD_DEFINE(path);
+SOC_CARD_LIST_HEAD_DEFINE(dapm);
+SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
+
 #define for_each_card_prelinks(card, i, link)				\
 	for ((i) = 0;							\
 	     ((i) < (card)->num_links) && ((link) = &(card)->dai_link[i]); \
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 0cffef9c1c7b1..b7dd669151459 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1652,3 +1652,47 @@ int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_fixup_dai_links_platform_name);
+
+#define SOC_CARD_LIST_ENTRY(member)						\
+struct list_head *snd_soc_card_to_##member##_list(struct snd_soc_card *card)	\
+{										\
+	return &card->member##_list;						\
+}										\
+EXPORT_SYMBOL_GPL(snd_soc_card_to_##member##_list);				\
+										\
+struct snd_soc_card *snd_soc_card_from_##member##_list(struct list_head *list)	\
+{										\
+	return list_entry(list, typeof(struct snd_soc_card), member##_list);	\
+}										\
+EXPORT_SYMBOL_GPL(snd_soc_card_from_##member##_list)
+
+#define SOC_CARD_LIST_HEAD_ENTRY(member)					\
+struct list_head *snd_soc_card_to_##member##_list_head(struct snd_soc_card *card)\
+{										\
+	return &card->member##_list_head;					\
+}										\
+EXPORT_SYMBOL_GPL(snd_soc_card_to_##member##_list_head)
+
+/* for git grep */
+/*
+ * snd_soc_card_to_unbound_list()
+ * snd_soc_card_from_unbound_list()
+ */
+SOC_CARD_LIST_ENTRY(unbound);
+
+/*
+ * snd_soc_card_to_rtd_list_head()
+ * snd_soc_card_to_aux_list_head()
+ * snd_soc_card_to_component_list_head()
+ * snd_soc_card_to_widget_list_head()
+ * snd_soc_card_to_path_list_head()
+ * snd_soc_card_to_dapm_list_head()
+ * snd_soc_card_to_dapm_dirty_list_head()
+ */
+SOC_CARD_LIST_HEAD_ENTRY(rtd);
+SOC_CARD_LIST_HEAD_ENTRY(aux);
+SOC_CARD_LIST_HEAD_ENTRY(component);
+SOC_CARD_LIST_HEAD_ENTRY(widget);
+SOC_CARD_LIST_HEAD_ENTRY(path);
+SOC_CARD_LIST_HEAD_ENTRY(dapm);
+SOC_CARD_LIST_HEAD_ENTRY(dapm_dirty);
-- 
2.53.0

