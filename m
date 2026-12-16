Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394875;
	b=pAaA35IugB2K4Ij8T006CPpjpfxEEXzw6S8Jp9sE7tfQ9BNJz/rlErr+w0X6jRAM0yAw
	 swUvniAWL5EyuX5slG+mhcfJg1mNAtq2lv9ZVHrBgsFyNu5raauNhdeOgEry6kXBgosmG
	 /FFvrZFkwsJkvylgQZND4gfniMoHcYnAhYurZC1Hvsw+V/ZIs1R8RBUsf+ExlErM2zuIf
	 3/IIo85Goa08gIuoIwJvSCX5e2Jq8OZaV0KGM3SZmw1XhhgJ4NYf8Lof2DPjDFNI0UeAL
	 Rl2QFyrB0Mc3gD+6PWuu4cLLIFGPY1+G0T1UBBVek9LGVOov7o84fe0eDmamYGJi2nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394875;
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
	bh=BoJRwyhH5fQQLrMy+rHH3Xy5JhSfpJpH2UJJL1HpIl0=;
	b=CftDLx6v5xNxrCkGS0pLhBC6kySOWikKVrzdy/ykXux0pR0HNysosyJgXFNaaalNfAni
	 m7QWuu1r7tMe8CwKqY38U1C0XKQakG0PXlhNsy3JoY5Pz2fLsYLSSBD4pG0HIkf3VUB6z
	 YTM991qYGgieW9r//P2WSNwo8g+GQMxPdtdO+rmqDugTn8Oth+5YzDafEWdcyKg9lrm5Y
	 MRxam9kC7LTgAhDhR88IQYNx3qy8esmr2RkUEx9NwcwpO7HFTpG8ml9Spea2it7pXMmAZ
	 v3NeqKi+MEgAE0kMRaHnvs5XWKZsHLj/8Ra48ZnV2MYpCUD2bwo0UG2dmeNtha2CKcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NcRxWngn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.52
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010052.outbound.protection.outlook.com [52.101.229.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E412606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E412606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NcRxWngn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LOCByShq57a62ntLrKJ5eC2NPQ2pQxpRaWQN3Jjs7OnYikIVrz+ZQPBoEvqU1h5JEcOiU/gs/y7yxi8z9hD75UuHEnYN2/Zu9eMaDTFmVWL9gAP/1A7waZ0mV39EY3G+TtyCVJyAxq7BCfnHs1fhh9LyrJ81frtMeCqPrI13ToYdkC9XO0iScN+rl6vXVFB19LJROnOZTQCtoTlCdD0UqDgc448ImabATlAUKJCuKDbZ9ZhtKIbKIKSDXiZZ9qDwQO88nBbMj1ChlGoO9AVt6+anEFL9mIV8qgy1SXMXIeoOXL880p4Ar78aKlHf/PVCflRSbav+QRuebnXNDFUhBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BoJRwyhH5fQQLrMy+rHH3Xy5JhSfpJpH2UJJL1HpIl0=;
 b=LoGSQNrtqv+Ba9ac9ZX7w7hIM33VID7SZlFhhrlfitHsL89wJT3EKHeYqRFnEIOUcH9PTmZ7zIV9kF0arvjsEuiYQxCcRIfJpGEpfGaPJJC3vn2fK/Hh8bln9z87AF0DDsFoYBjYQ53NClRC/wAgt6adhTEwIY48whWCsTUEQufZwF9+/KHgGi02tbasv4D5mXL7lhQ+5pMVrg3HmibsFUwzpSjGpXLV7K9BavLPL2+YWQig5bSidcmAut81YgSMh9kY2o3yotsKeHwvsI8FtdibGqj8Iqi4Qn5/lNVfvsgcsPPAEDHRnJlZCmcJ4b2pZVqgW9k6Zx/sT2fr7eHykg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BoJRwyhH5fQQLrMy+rHH3Xy5JhSfpJpH2UJJL1HpIl0=;
 b=NcRxWngn8uyjEc4wFALkyqp/p3efJAqJ/b7ibRYS1TJF/BBuSwzcXGJ6QL45TZIw+a06Ngt7wcN35tfuGvt/prkvNdP9QVCa9tBFlDewELj3j1Xq2tXiuveJcu+VmYBoWWbjnDwrfUFLi3a4Mx8DP0FP86v4FFvfLUYb4qsYRH0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:21:12 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:21:12 +0000
Message-ID: <87fqvxzwhz.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 11/26] ASoC: soc-card: add struct snd_soc_card_driver
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:21:12 +0000
X-ClientProxiedBy: TY4P286CA0099.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:380::12) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYRPR01MB16862:EE_
X-MS-Office365-Filtering-Correlation-Id: 401d0496-470b-4649-20c8-08df5b2c04a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|11063799006|56012099006|261009223027099003|6133799003|22082099003|18002099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|261021123027099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	+dC5XILi/byqZtZyQRt28D9PMVqX1PjTvIH8jA15Y7nveAW7Obng9+twMOMG2Zo1FdW1tGrYrJTNNCDeTOt7WLG4I04O0IpPZzO1fS0/JlCUAEhId6bbcRIrIfQNBUE1PF/NaTMO7ODzP7OWjcpuYC80+VER1M+5IAsKIJFCyY+sEVMX0gLnyZU+gK5gUI4jdd3j1bHqCrxFEt7zvNHqUXbZ+qAJoxY7V4q5W46J6ZVGkTzq80T10AldvNEFOFdyZYgT9XUJNv+BeFABW9dGiqqR11gmSDN66/YjUQKFgNnMZ3q4BuLxzXf+5fawy/E0iY9wgbXKoHDkoRHIN3Uixd8tlhMk4dt1QRlEOYlJIvcytQsQwS0T0bKFXwndMXCZFMP3hjCwW4ISoD6r3tMPzZrNBqUAnuC+nxs2NV6HWWyvLmVzVpm7aZ+2MUXzGsCYC/WG3ur4qeawZgSVL0eEQ0G3J6eeecdURi48oVR6ONUIduvcwIau6cl8hapD/uzr3Q2cvJafGpHy99jlphu3x2AykJzKYVFtfLkuWOH1asl/V5TsSV3RKSN3gonK1C8g3Yw+WUiodWLU8xbyWdNGVRHDm2vg4n3yOZlsPcNl6PufrcYS5fNgk64zPVBp6fe+xyOHadtt0RjTTXP8Qj/9OC6E2PpTnkr7V3E9sKVAyB/GeuXVjeVr4wrdjcFJbCWCzImFVGewLmXcevc6sqoKLaOltvdVVMbZ6MToSjQOD/s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(11063799006)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9Zv3K2T/tJpM/U7SpusxsMNK6NUDTAXaXKR0RNOVYjNjMcRUXv0t7WIis2Yk?=
 =?us-ascii?Q?mCFdyNOdRlVdciTMgQZE08W1igcXijx6vaj2/3wI/qAI6pV+Cw2zSDcJUFpg?=
 =?us-ascii?Q?ZjqURpZn57SZBlzds8EOEYtqgbeQO84tKhwaaOAjS77WdXpRMLabLEcjDBYn?=
 =?us-ascii?Q?DfpvboTczbCLBYy6EuiyCJ2DAy1PX6E9NuoePy7fL85wjwIvIN/irVfK2Alt?=
 =?us-ascii?Q?Sh+R1ukRd4KzZOxXoBAgXAcgkLv0S9vA1W119rpMfkZntD8JFxrsCuJPyXrQ?=
 =?us-ascii?Q?hzEX+UvCkNe3KUjuO3+zMdH0DjJiAL7D1z5cJ+Qw9yfglqO4BrMXUibcxAYP?=
 =?us-ascii?Q?pujkQoTO+YaLsV2e/Tl5ruOBA6IC/dOJ9ZjNgdDk3AMekJCT1URAwi2cE9w/?=
 =?us-ascii?Q?3KrqyKfQ+SYMPJwcXuo7MsvkShjlNPP0PeV7WsQmEUju8IAlWhr/UYvLHHM6?=
 =?us-ascii?Q?v9kmRP28UJN2pkjer3Vie4CXxh5FHwYuPRow/cyZxc0Byvs2hdKgi5qN6vhf?=
 =?us-ascii?Q?64iy69exIvkJOuwpEk39wQHqGoCGxIBHVaCjlqQ8ar3+ifjB4tXO3BDkcxcP?=
 =?us-ascii?Q?+gGjbS0D7bevYhgGJ9JlN3UGnbK8tIeHxF+C4zH4d5omaDmpu3FUS+1Psvop?=
 =?us-ascii?Q?gXgILnGKPC0mH8MiMefOXXsmOqn0xQoSl7/eozPhGjUxktpr25qyeYMDnTMF?=
 =?us-ascii?Q?ISU8CMWGJQIsSJluF6XqqMiBGQhpTmRo/txeV4gC5aqCyybIGcagT4OjcutO?=
 =?us-ascii?Q?Pwr/XgZz7/R/ErSAJXYAVoQDT5IKuWVxHSIdkN/XG7gtzaFAiHtOC42rof0+?=
 =?us-ascii?Q?7fFgztAi709fpfY0fazHZuKJ/T4fBorJeWybES1qbRuv+a4C8P00oCZ+jhca?=
 =?us-ascii?Q?TWp9LCzDac24eNFHODtrHFs7mHJ9angGLH+JhkxvI/gsrbSDPpuWrKSmd/W0?=
 =?us-ascii?Q?8eTUFgNrJUx5tRWKaz6iuS2po4J/P1g3ZDMfTszOj7jiaBHbESbgwvp3mDiX?=
 =?us-ascii?Q?2A+33v8jemHdcPv2u5hU0fxY/CB1SgYvfko5p3zXJ/oG54pSpqtA4gX/lBbr?=
 =?us-ascii?Q?HmuJAWSZ40UWPB1uLjD0TElRv/2DDuZZgPdHEEm6j0Y4aPET7sllFFMuLazC?=
 =?us-ascii?Q?di7GsPt/1W6l+PtNZb19Y4aM0Wmsb79ui18mH/wTWQ9P1llAeMFAKByGDwwl?=
 =?us-ascii?Q?cIorkc7xKFjXywgUho4iZSFVHf36RUkilVmxIbsHbvbQwEh1AlyByIhmNoYR?=
 =?us-ascii?Q?kVP59b/VeJTNVeze1qKIxB/J/wS9Gv6aAVREZZad+iAEScNp3Dq30/oUJwV7?=
 =?us-ascii?Q?hNhM5xTUVEliZ2gwu9YYNy2C9ZjuW6gcCwLXG/K6HMx2p2R2q5RdhxVyGMPu?=
 =?us-ascii?Q?kjo0ul7282tzg1xBCXAWLkF+SpQ6HNA8clXR18ZR4Fo/L8C4nLaWuFkO8be7?=
 =?us-ascii?Q?Kqf+9kuMNapiTIBXlr+ST8+oZiODgVVa0nEO+qy1uSKDGznr7IfrFh9EcMSd?=
 =?us-ascii?Q?0HRyjSMGCQLf9kCJSHr0qk+f6WcEDH3uCNtrbHOYMLkiWqX5OtFOnH+0jbWj?=
 =?us-ascii?Q?yvDsk6mF5YLiOtBF9U3kRlJlMlBxcecEaR+aqkIdwTUJJQx/e/DEopRWabuo?=
 =?us-ascii?Q?OXCBwwmYXrAJ+RjFE8YOwq55g+qlX34yDT6qicQd27RTtgJKqPHUSyW6y12e?=
 =?us-ascii?Q?wwv9xGSRvI4hSyyuHCdUPoUdxZIL3NvJxbYYYF7+PItbHcQZJwq/E5WKNDDc?=
 =?us-ascii?Q?wZySeD2JRJ6SlPIwFH+kISRhLa6G7MVfqngYLzSPYV3PXRKeLLHK?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 401d0496-470b-4649-20c8-08df5b2c04a0
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:21:12.4759
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uLiLLjAAh/vXb8gowsXyAScpst8INZFrYxwHykmRHkoEwadorKE4rnoo96u85G7PQXUcxzzJ9pKRLeK5sdLlsTVBBmYPnGVlXZFqNTzAvFDzpzZVnvBDz9FMSUlyVWRt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Component/DAI has driver, but Card doesn't. Because of it,
capsuling will be difficult. Let's add new snd_soc_car_driver.

Each callback functions, names, links/configs/widgets/aux,
flags will be under driver.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 81 ++++++++++++++++++++++++++++++++++++
 include/sound/soc.h      | 90 +++++++++++++++++-----------------------
 2 files changed, 118 insertions(+), 53 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index ab5d2360b8cce..6cb4317db146f 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -8,6 +8,77 @@
 #ifndef __SOC_CARD_H
 #define __SOC_CARD_H
 
+struct snd_soc_card_driver {
+	const char *driver_name;
+
+	struct module *owner;
+
+	int (*probe)(struct snd_soc_card *card);
+	int (*late_probe)(struct snd_soc_card *card);
+	void (*fixup_controls)(struct snd_soc_card *card);
+	int (*remove)(struct snd_soc_card *card);
+
+	/*
+	 * the pre and post PM functions are used to do any PM work before and
+	 * after the codec and DAI's do any PM work.
+	 */
+	int (*suspend_pre)(struct snd_soc_card *card);
+	int (*suspend_post)(struct snd_soc_card *card);
+	int (*resume_pre)(struct snd_soc_card *card);
+	int (*resume_post)(struct snd_soc_card *card);
+
+	/* callbacks */
+	int (*set_bias_level)(struct snd_soc_card *card,
+			      struct snd_soc_dapm_context *dapm,
+			      enum snd_soc_bias_level level);
+	int (*set_bias_level_post)(struct snd_soc_card *card,
+				   struct snd_soc_dapm_context *dapm,
+				   enum snd_soc_bias_level level);
+
+	int (*add_dai_link)(struct snd_soc_card *card,
+			    struct snd_soc_dai_link *link);
+	void (*remove_dai_link)(struct snd_soc_card *card,
+				struct snd_soc_dai_link *link);
+
+	/* CPU <--> Codec DAI links  */
+	struct snd_soc_dai_link *dai_link;	/* predefined links only */
+	int num_links;				/* predefined links only */
+
+	/* optional codec specific configuration */
+	struct snd_soc_codec_conf *codec_conf;
+	int num_configs;
+
+	/*
+	 * optional auxiliary devices such as amplifiers or codecs with DAI
+	 * link unused
+	 */
+	struct snd_soc_aux_dev *aux_dev;
+	int num_aux_devs;
+
+	const struct snd_kcontrol_new *controls;
+	int num_controls;
+
+	/*
+	 * Card-specific routes and widgets.
+	 * Note: of_dapm_xxx for Device Tree; Otherwise for driver build-in.
+	 */
+	const struct snd_soc_dapm_widget *dapm_widgets;
+	int num_dapm_widgets;
+	const struct snd_soc_dapm_route *dapm_routes;
+	int num_dapm_routes;
+	const char **ignore_suspend_widgets;
+	int num_ignore_suspend_widgets;
+	const struct snd_soc_dapm_widget *of_dapm_widgets;
+	int num_of_dapm_widgets;
+	const struct snd_soc_dapm_route *of_dapm_routes;
+	int num_of_dapm_routes;
+	const char **of_ignore_suspend_widgets;
+	int num_of_ignore_suspend_widgets;
+
+	unsigned int fully_routed:1;
+	unsigned int component_chaining:1;
+};
+
 enum snd_soc_card_subclass {
 	SND_SOC_CARD_CLASS_ROOT		= 0,
 	SND_SOC_CARD_CLASS_RUNTIME	= 1,
@@ -129,6 +200,16 @@ SOC_CARD_LIST_HEAD_DEFINE(path);
 SOC_CARD_LIST_HEAD_DEFINE(dapm);
 SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 
+#define for_each_card_driver_prelinks(card_driver, i, link)		\
+	for ((i) = 0;							\
+	     ((i) < (card_driver)->num_links) && ((link) = &(card_driver)->dai_link[i]); \
+	     (i)++)
+#define for_each_card_driver_pre_auxs(card_driver, i, aux)		\
+	for ((i) = 0;							\
+	     ((i) < (card_driver)->num_aux_devs) && ((aux) = &(card_driver)->aux_dev[i]); \
+	     (i)++)
+
+/* REMOVE ME */
 #define for_each_card_prelinks(card, i, link)				\
 	for ((i) = 0;							\
 	     ((i) < (card)->num_links) && ((link) = &(card)->dai_link[i]); \
diff --git a/include/sound/soc.h b/include/sound/soc.h
index cad2e2675aeed..da7c2fc539b21 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -941,7 +941,7 @@ struct snd_soc_aux_dev {
 struct snd_soc_card {
 	const char *name;
 	const char *long_name;
-	const char *driver_name;
+	const char *driver_name;				/* REMOVE ME (goto driver) */
 	const char *components;
 	const char *topology_shortname;
 
@@ -957,7 +957,7 @@ struct snd_soc_card {
 
 	struct device *dev;
 	struct snd_card *snd_card;
-	struct module *owner;
+	struct module *owner;					/* REMOVE ME (goto driver) */
 
 	struct mutex mutex;
 	struct mutex dapm_mutex;
@@ -965,69 +965,53 @@ struct snd_soc_card {
 	/* Mutex for PCM operations */
 	struct mutex pcm_mutex;
 
-	int (*probe)(struct snd_soc_card *card);
-	int (*late_probe)(struct snd_soc_card *card);
-	void (*fixup_controls)(struct snd_soc_card *card);
-	int (*remove)(struct snd_soc_card *card);
-
-	/* the pre and post PM functions are used to do any PM work before and
-	 * after the codec and DAI's do any PM work. */
-	int (*suspend_pre)(struct snd_soc_card *card);
-	int (*suspend_post)(struct snd_soc_card *card);
-	int (*resume_pre)(struct snd_soc_card *card);
-	int (*resume_post)(struct snd_soc_card *card);
-
-	/* callbacks */
-	int (*set_bias_level)(struct snd_soc_card *,
+	int (*probe)(struct snd_soc_card *card);		/* REMOVE ME (goto driver) */
+	int (*late_probe)(struct snd_soc_card *card);		/* REMOVE ME (goto driver) */
+	void (*fixup_controls)(struct snd_soc_card *card);	/* REMOVE ME (goto driver) */
+	int (*remove)(struct snd_soc_card *card);		/* REMOVE ME (goto driver) */
+	int (*suspend_pre)(struct snd_soc_card *card);		/* REMOVE ME (goto driver) */
+	int (*suspend_post)(struct snd_soc_card *card);		/* REMOVE ME (goto driver) */
+	int (*resume_pre)(struct snd_soc_card *card);		/* REMOVE ME (goto driver) */
+	int (*resume_post)(struct snd_soc_card *card);		/* REMOVE ME (goto driver) */
+	int (*set_bias_level)(struct snd_soc_card *,		/* REMOVE ME (goto driver) */
 			      struct snd_soc_dapm_context *dapm,
 			      enum snd_soc_bias_level level);
-	int (*set_bias_level_post)(struct snd_soc_card *,
+	int (*set_bias_level_post)(struct snd_soc_card *,	/* REMOVE ME (goto driver) */
 				   struct snd_soc_dapm_context *dapm,
 				   enum snd_soc_bias_level level);
-
-	int (*add_dai_link)(struct snd_soc_card *,
+	int (*add_dai_link)(struct snd_soc_card *,		/* REMOVE ME (goto driver) */
 			    struct snd_soc_dai_link *link);
-	void (*remove_dai_link)(struct snd_soc_card *,
+	void (*remove_dai_link)(struct snd_soc_card *,		/* REMOVE ME (goto driver) */
 			    struct snd_soc_dai_link *link);
 
-	/* CPU <--> Codec DAI links  */
-	struct snd_soc_dai_link *dai_link;  /* predefined links only */
-	int num_links;  /* predefined links only */
+	struct snd_soc_dai_link *dai_link;			/* REMOVE ME (goto driver) */
+	int num_links;						/* REMOVE ME (goto driver) */
 
 	struct list_head rtd_list_head;
 	int num_rtd;
 
-	/* optional codec specific configuration */
-	struct snd_soc_codec_conf *codec_conf;
-	int num_configs;
+	struct snd_soc_codec_conf *codec_conf;			/* REMOVE ME (goto driver) */
+	int num_configs;					/* REMOVE ME (goto driver) */
 
-	/*
-	 * optional auxiliary devices such as amplifiers or codecs with DAI
-	 * link unused
-	 */
-	struct snd_soc_aux_dev *aux_dev;
-	int num_aux_devs;
+	struct snd_soc_aux_dev *aux_dev;			/* REMOVE ME (goto driver) */
+	int num_aux_devs;					/* REMOVE ME (goto driver) */
 	struct list_head aux_list_head;
 
-	const struct snd_kcontrol_new *controls;
-	int num_controls;
-
-	/*
-	 * Card-specific routes and widgets.
-	 * Note: of_dapm_xxx for Device Tree; Otherwise for driver build-in.
-	 */
-	const struct snd_soc_dapm_widget *dapm_widgets;
-	int num_dapm_widgets;
-	const struct snd_soc_dapm_route *dapm_routes;
-	int num_dapm_routes;
-	const char **ignore_suspend_widgets;
-	int num_ignore_suspend_widgets;
-	const struct snd_soc_dapm_widget *of_dapm_widgets;
-	int num_of_dapm_widgets;
-	const struct snd_soc_dapm_route *of_dapm_routes;
-	int num_of_dapm_routes;
-	const char **of_ignore_suspend_widgets;
-	int num_of_ignore_suspend_widgets;
+	const struct snd_kcontrol_new *controls;		/* REMOVE ME (goto driver) */
+	int num_controls;					/* REMOVE ME (goto driver) */
+
+	const struct snd_soc_dapm_widget *dapm_widgets;		/* REMOVE ME (goto driver) */
+	int num_dapm_widgets;					/* REMOVE ME (goto driver) */
+	const struct snd_soc_dapm_route *dapm_routes;		/* REMOVE ME (goto driver) */
+	int num_dapm_routes;					/* REMOVE ME (goto driver) */
+	const char **ignore_suspend_widgets;			/* REMOVE ME (goto driver) */
+	int num_ignore_suspend_widgets;				/* REMOVE ME (goto driver) */
+	const struct snd_soc_dapm_widget *of_dapm_widgets;	/* REMOVE ME (goto driver) */
+	int num_of_dapm_widgets;				/* REMOVE ME (goto driver) */
+	const struct snd_soc_dapm_route *of_dapm_routes;	/* REMOVE ME (goto driver) */
+	int num_of_dapm_routes;					/* REMOVE ME (goto driver) */
+	const char **of_ignore_suspend_widgets;			/* REMOVE ME (goto driver) */
+	int num_of_ignore_suspend_widgets;			/* REMOVE ME (goto driver) */
 
 	/* lists of probed devices belonging to this card */
 	struct list_head component_list_head;
@@ -1050,9 +1034,9 @@ struct snd_soc_card {
 #endif
 	/* bit field */
 	unsigned int instantiated:1;
-	unsigned int fully_routed:1;
+	unsigned int fully_routed:1;					/* REMOVE ME (goto driver) */
 	unsigned int probed:1;
-	unsigned int component_chaining:1;
+	unsigned int component_chaining:1;				/* REMOVE ME (goto driver) */
 	struct device *devres_dev;
 
 	void *priv;
-- 
2.53.0

