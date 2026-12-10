Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880790;
	b=hwwpewnptl6lLbTy0dFe93CKb+CB0AWgeVJxuuwHyg1SfaeinDJGjv98ddmpW1dIGCX/
	 1fU01a5F3LG19YCH3y9lz2b6SJR6G+gB3W2zEwqhTxsp1JKlIaagBQJnJK0xI0TbG4jAd
	 9uhg5kyPcqCRaBH5etROE5vzBIqmV6Fu7Lnc66MJzCoiZukiUXDJp/doN1fy9wJ/TXhVZ
	 AzLI4Q1G1opETCSC2ykvPRaGEvKX0qEpVXlpNJfwWiH0Zutrt5B040PD5Iw0Jp3n2DBTj
	 OUi1F+ofITBQth+xFcYJsHFKPrbgeZmBH3ncxu9fk5BsetFlbKyLN6cFCFOi6uB7JzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880790;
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
	bh=8mb+NAfKhjPqBWrkYzEsmAeZ+1RMrCvX6MtMgO81L7M=;
	b=kCqENk1zf9h2o+IseSMR2F4ELuRyM6tdHquOBeIHKqE/GXM2zz4hhfo/RwR3cr/TwiD+
	 AsTcF7cpBk5z31Kf/DOK55Cp/UT+b2vuvj5INJmWSEm9eOD3DH+g0XFKVyVxe4J5Ty8JF
	 YRzfxE0cHVI7OoPg6C/0AnBFG8Wdi5MumFmoTWqkCuHzeelCXrgKvYuCXOOrHkoN5UN2P
	 VG+Qx4Yg6H0rFyp3AxtToALdG5I5vpFWCJYG+L0Ae7Ga6Y27Z4yKn+q76QljXfQeTr1pX
	 9q9kCZsUYYyS/iu66ynXUWniV1zzRlL/Lxtp9GutI8+cBpkX549lnp1SXGCqWtGUpuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ew3OEg1H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.31
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011031.outbound.protection.outlook.com [52.101.125.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4FF606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A4FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ew3OEg1H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l2WFxvpQPlNosvWss29aSNdn/bjlWse3NcEuk+i4KZwpL51wKo7MqqBBqqAN5V9VwV2sn3lzF5PdCTxMDs5+FwdLAUXQbotvikAAhs0NRZ8B+2IAPQznKYJ92YCgPV+TfSDP713V/rTLmHlr2ZbfaBBZUFAMqJwUjEmQYSwQIrUce7Sv0pvCKpmfVpvUkLgPAnkdJnND59jOVwonLTAVMFPsYBcoCFJ9znVJ/jh8zlXzyvp5/chBO+h+fiHAYUSkR6b9hW+zged8A+SESI4x4JqLhXgE0A6dw+CK1qDbLofnsxMdjAWnnPdzf5zy0DtrsBjjZQW2jCNU2FZnSLswtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8mb+NAfKhjPqBWrkYzEsmAeZ+1RMrCvX6MtMgO81L7M=;
 b=mNYM531dYDojqf4IGqEbz680gh1wW+K7yOLspJGVgrUCCXp1xCV/iN6r9BHtENQyzRG8jujqYjhW9yiW+C2o7slGnqDisYim7JwIJV5/UOiWzucDD0C0GJ5O5OlEmkg2jUkAQW5iTObY5ZqhNqquwY0y8fx5zuOH6mBpXNRftudNs+3R9pEmesJp41TfIOgrnTC9ygr9wJYXw3I8bDmn9nysICga6by+ZeN+1DMd+giV0pREtlm2X8TtIqWFOEzVO3MJ5pcbpuIIANsYdbNWtdUsH4Fxp3V0sz4bzn7V0z/LNdNLNNZKWL79ao+RHrP7gvcJxCq5S2yS8j2psYlqzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8mb+NAfKhjPqBWrkYzEsmAeZ+1RMrCvX6MtMgO81L7M=;
 b=ew3OEg1H9ej8tQ8FnKpkDySTo+1iozxlNPeNlX0HMQtnuemxzfRXI0/dqqvzfkAdmiu/p3a6SfeOxpjdhi90vcpkYwVTadyvsj+ikCuaQjIVIGKpOqUmfflRKpNro39iYWYo4BWecfVdXXP41nBXKuwD6LCNpQU5kwAMA0hzNVc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB15469.jpnprd01.prod.outlook.com
 (2603:1096:405:284::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:33:08 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:33:08 +0000
Message-ID: <87a4md4s4s.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 16/23] ASoC: soc-card: move snd_soc_of_parse_pin_switches() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:33:08 +0000
X-ClientProxiedBy: TY6PR01CA0033.jpnprd01.prod.outlook.com
 (2603:1096:405:3bd::14) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 0f27d71e-9dbd-49ce-f38c-08df567f129c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|52116014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|38350700014|22082099003|18002099003|261102130727099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	71/tDaYJRxRbg6Hbv1IU6plyiP9YgwUneiYS1p9MrmYjcUCse1UuXV1C8HeiEOHGnuT00roW6LBtOGdNn6mLWABwE5BAacIwIMvl3wQfwc93AESXaiwlRIPVDiODiX7HbyeIbY6C+D0kqU9eKZDxs23fxckuMfXdFEcucL8/+LoYtqPNlyGGJmf4DN/yjh6+usG4DU6W+g/1KRXOM7jigr1oDUpHOjhVWAWaB+jZN/0Kf4mioyunKLAZkoJw5tGxR9vQNrj3Hy8QS+8OPx4GHRrIVQ1aJV0n6eHI3wxMXPXIQsOWw+CAgJCcl19BYgx18sQTckIWfSoznQniEKlmHMAUM6LYVfEZzKspeOBn+6wgedkyLE8uzWx9d/r6soy42ohmwTtWvPh3YfqavWQT/TJIjgwYN1IO9RMmXD8/A5eXLZPq5qiniHsU/EDafohNAyihtql1PeN3xLYWjew5awAUe+iopOPCWAlWpwFhzmJORiO7MqJoPi2kwMr5VL5pS1HOrILJFzRM+iR21zCEZdtdKeVVbQpAK0FoN65SjLdGNlbriHqSXqFSgWL+LwhNp19fGbrEeVbkTb7Va4tugYXU1pF6IIczL/ricf1rriCLvV955RsZrUoyZNhEx6WFJ+ZO2EZCpkpdqCXS5Qvf2aq7KV4JlXXg0zfgDnFcjjFqLrEI+ni5guvffK+JxjlK0mPua2phy6FOLyuIPnZmr9NsE8HAEvSELMysHSme3jA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(52116014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(38350700014)(22082099003)(18002099003)(261102130727099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hrI1LQPEETijVeZfa7UmcTMY+yPZBDmxAZEwCRsM1M2jeX9r1+CtHyyEd8Id?=
 =?us-ascii?Q?6ZBWzUG6Vv9dZm98OJlYS5T4qKJwVtrosRhHsVSBphBFe28rqonQ4s5N59dI?=
 =?us-ascii?Q?guWU2HgvEutIo/lFZ+XAnxz7UQC9z1ZtRWfv70LEFtmYFVTtIDzVm0SM4UnW?=
 =?us-ascii?Q?vC5onWszStSTD6fWwpY8+J4A6jnEtNgO62ril+wjOz64rv1fVc7Y5RK64ufq?=
 =?us-ascii?Q?67QzERb6JTJMJQovUpsNpwsCXH2DTWB7HS5Lu4Qvev8IiFrVUtvSK3TH4P2M?=
 =?us-ascii?Q?fwwSRBnuHzFxKpncrS9sCix68xAdntD1hxPX9hH5s7vUFRCC3X5w1MOcLMcY?=
 =?us-ascii?Q?oxTNu6KuTAafRPPOAQpjpdo23lPrLM0iYYm/l3K7X1eQXZFfeAykE6Oz1xxi?=
 =?us-ascii?Q?200pfc7NQZIrap0IWSGVPxDN8tOBlwDI6x18H7qNOjiR+Pv87IHs8RD339Kk?=
 =?us-ascii?Q?yd2QjJ52veIa5MlL+/reJwZGbG+uqFO2IvMdmhS5TVqr9jh3rgdBuy4ntsZh?=
 =?us-ascii?Q?4dfFbCvBwTM+tp88TNUAW0diz35kN8sQZQCYxjcc9HDncRN0dj6lZXnQvipt?=
 =?us-ascii?Q?qDh6VUGev96XNHNwIPyQ/k5Q2PqXuQr8r3Lu0w4s6uzRT/8jkOVLwVfQNay2?=
 =?us-ascii?Q?PQni4zlhliqtzL9qC5PK60idM+JlF8cH4f2zk6nGBl1N85RzPuJtPA+jLpep?=
 =?us-ascii?Q?nKHqlJ+wI9sVnKC1YePwCqVa/6hSFHiN6fqgqWQENbQ/knMszFr/TgoEmEiq?=
 =?us-ascii?Q?vN3vQKez5BXbb10PJsqEPbECM3xbswSkasftKZkivvuor4cxtZHZ+sCTWwv0?=
 =?us-ascii?Q?KoSukBAF+oVfkxdw5SQ6qBzEx1E6C3rjiDYC+Gdgk/MsKnmYCaBk+PCzEazt?=
 =?us-ascii?Q?mB9eW9xIzH0v2BNi/Excr9C46ij1ktGWXsFPRuOZUOYtZoVDzP0fe2BfmaxI?=
 =?us-ascii?Q?q3V9GweDlptPfoGf0n7RsZcs7GSH6bBTQZPEcco2NBEU0yj6uAtUomqPd+YI?=
 =?us-ascii?Q?ZssTKOIpOQhkxTF14Yr4un2yKCjxB9pn4aDsUu49lSDg5R82G3sQYQ8uzImz?=
 =?us-ascii?Q?ncifVSvQjNDfjEQns3iR+HIi/5PTG9H9hl0dVsO3F4Afi30ZEXSukWJngYNh?=
 =?us-ascii?Q?bYFUCFOYEv/edNVJpqDwC+XJKMwaVRB7Bl3nG652HTjXaVOCtsOuTko2OUnI?=
 =?us-ascii?Q?ky7bPIe4iXaoibPTS889H9LVlViidQpe3NpMuiHPe/Uv7jS8GYw7dU+x0lrW?=
 =?us-ascii?Q?j1q2zsKYI/SWm+Vu4XcX9PHF5BIB6DBs5xfKtCcHAODuucqkSu9E6UOce4uK?=
 =?us-ascii?Q?2mrzDwgUEKqny3ZVieFT1Y2RYyDPhX8RIo2cqTydIjDDb9FklGMMx9ivO2pW?=
 =?us-ascii?Q?1utgll5eW5choT/XqJ7iavJEaiulr1zVfRFbL86Ix70oMad2dP7JgE4qMwiL?=
 =?us-ascii?Q?ERzz37A2KIda8kr3ODL5dL/dDtP0XGYoa2+S534ofuVq1XPRc0R0T1k3zBfO?=
 =?us-ascii?Q?at6+JP49nJl9ca7pBvzFW2WIV92jVIe2lNT0xTO75paGnqccQ8eopF90nGC7?=
 =?us-ascii?Q?6ZJjo43Hd4omCszjGdtdK6M7upv/n++ba/3dnu+cjuObBNjXTQiyjiTH88HK?=
 =?us-ascii?Q?ZLogZBfqS8NTHIW3+EhliZgDBc00ha8xmPJ8ge4jP/3NeJ0KyrXYPwGzuHUt?=
 =?us-ascii?Q?IoMjpToZ3+Ku5SAeALCVm4ovtgOFKrdKYsjqa5D1VUCqxL/o+KOnFrwv3Y1i?=
 =?us-ascii?Q?x5LwMBzynSeO1nJc8WDRniHifVvP4ZZBMSL4qjnpiefW2BInYEsl?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f27d71e-9dbd-49ce-f38c-08df567f129c
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:33:08.3626
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qcFCuWfyt4Q8opcTmwqEQTVYZlvOyH7lDjEK9rXKuAwZh9gFDluRH3A3XdwNvs1jh+9DVIQKaTLtoyyHnEtmAkf/8SJxSGyqld/Gwpfb0AX0v3hVmmOq0wWddBCMS6Tj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15469

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_of_parse_pin_switches() to soc-card.c

It renames function name
	- snd_soc_of_parse_pin_switches()
	+ snd_soc_card_of_parse_pin_switches()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  1 +
 include/sound/soc.h      |  2 +-
 sound/soc/soc-card.c     | 48 ++++++++++++++++++++++++++++++++++++++++
 sound/soc/soc-core.c     | 48 ----------------------------------------
 4 files changed, 50 insertions(+), 49 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 029bca841ead5..9ba94c0b4f78f 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -50,6 +50,7 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 
 int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index a9c2748e90c92..3fd6d34568f4b 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1274,7 +1274,6 @@ static inline unsigned int snd_soc_enum_item_to_val(const struct soc_enum *e,
 int snd_soc_util_init(void);
 void snd_soc_util_exit(void);
 
-int snd_soc_of_parse_pin_switches(struct snd_soc_card *card, const char *prop);
 int snd_soc_of_get_slot_mask(struct device_node *np,
 			     const char *prop_name,
 			     unsigned int *mask);
@@ -1415,6 +1414,7 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define devm_snd_soc_register_deferrable_card		devm_snd_soc_register_card
 #define snd_soc_of_parse_audio_simple_widgets		snd_soc_card_of_parse_simple_widgets
 #define snd_soc_of_parse_card_name			snd_soc_card_of_parse_name
+#define snd_soc_of_parse_pin_switches			snd_soc_card_of_parse_pin_switches
 
 int snd_soc_register_card(struct snd_soc_card *card);
 void snd_soc_unregister_card(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5da74e65b6851..a8bef362c3d1f 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1440,3 +1440,51 @@ int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname)
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_name);
+
+int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *prop)
+{
+	const unsigned int nb_controls_max = 16;
+	const char **strings, *control_name;
+	struct snd_kcontrol_new *controls;
+	struct device *dev = card->dev;
+	unsigned int i, nb_controls;
+	int ret;
+
+	if (!of_property_present(dev->of_node, prop))
+		return 0;
+
+	strings = devm_kzalloc_objs(dev, *strings, nb_controls_max);
+	if (!strings)
+		return -ENOMEM;
+
+	ret = of_property_read_string_array(dev->of_node, prop,
+					    strings, nb_controls_max);
+	if (ret < 0)
+		return ret;
+
+	nb_controls = (unsigned int)ret;
+
+	controls = devm_kzalloc_objs(dev, *controls, nb_controls);
+	if (!controls)
+		return -ENOMEM;
+
+	for (i = 0; i < nb_controls; i++) {
+		control_name = devm_kasprintf(dev, GFP_KERNEL,
+					      "%s Switch", strings[i]);
+		if (!control_name)
+			return -ENOMEM;
+
+		controls[i].iface = SNDRV_CTL_ELEM_IFACE_MIXER;
+		controls[i].name = control_name;
+		controls[i].info = snd_soc_dapm_info_pin_switch;
+		controls[i].get = snd_soc_dapm_get_pin_switch;
+		controls[i].put = snd_soc_dapm_put_pin_switch;
+		controls[i].private_value = (unsigned long)strings[i];
+	}
+
+	card->controls = controls;
+	card->num_controls = nb_controls;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_pin_switches);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 3c74756e46d6f..8b41d9225b122 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1301,54 +1301,6 @@ char *snd_soc_fmt_multiple_name(struct device *dev, struct snd_soc_dai_driver *d
 	return devm_kstrdup(dev, dai_drv->name, GFP_KERNEL);
 }
 
-int snd_soc_of_parse_pin_switches(struct snd_soc_card *card, const char *prop)
-{
-	const unsigned int nb_controls_max = 16;
-	const char **strings, *control_name;
-	struct snd_kcontrol_new *controls;
-	struct device *dev = card->dev;
-	unsigned int i, nb_controls;
-	int ret;
-
-	if (!of_property_present(dev->of_node, prop))
-		return 0;
-
-	strings = devm_kzalloc_objs(dev, *strings, nb_controls_max);
-	if (!strings)
-		return -ENOMEM;
-
-	ret = of_property_read_string_array(dev->of_node, prop,
-					    strings, nb_controls_max);
-	if (ret < 0)
-		return ret;
-
-	nb_controls = (unsigned int)ret;
-
-	controls = devm_kzalloc_objs(dev, *controls, nb_controls);
-	if (!controls)
-		return -ENOMEM;
-
-	for (i = 0; i < nb_controls; i++) {
-		control_name = devm_kasprintf(dev, GFP_KERNEL,
-					      "%s Switch", strings[i]);
-		if (!control_name)
-			return -ENOMEM;
-
-		controls[i].iface = SNDRV_CTL_ELEM_IFACE_MIXER;
-		controls[i].name = control_name;
-		controls[i].info = snd_soc_dapm_info_pin_switch;
-		controls[i].get = snd_soc_dapm_get_pin_switch;
-		controls[i].put = snd_soc_dapm_put_pin_switch;
-		controls[i].private_value = (unsigned long)strings[i];
-	}
-
-	card->controls = controls;
-	card->num_controls = nb_controls;
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(snd_soc_of_parse_pin_switches);
-
 int snd_soc_of_get_slot_mask(struct device_node *np,
 			     const char *prop_name,
 			     unsigned int *mask)
-- 
2.53.0

