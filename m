Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212016;
	b=2NrpN7ng6YeUudgb8O568kKx6ol3dk4mIVCWj32a0PB+8+0NQGEkuBkQHKjdQHrlWbfN
	 1Xbhyv/FOLaxesJLIzCVNQf6aUHNZ6ubcxL6j0PvckAhvb1DB8ZWFFbl9BzXZp4hM/b1V
	 3cGRq+4inlMTLdKQDTN3X1X6w+YEZ7wy69DdsCoipKHgL4LL2WaFA6Pj/ezrTTwz7qBnk
	 qpwPxhRwimDYBH5S8IUzlpFcBXGXp8kZgx/vBcGCliNhyPWIa+xLV6z1l1gbtvn/RhZhS
	 x9ole9lzEw0crQNMf2K0o2/Gq+atzV1cyg66g9abmdt1cGzQJb36CG44onl/ZRdCfdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212016;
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
	bh=SP3ViG5VoA2HoLB0PbGcPKp/ZC3GO7zcmlGeuhZ32Tk=;
	b=Yyp+1RZxMTksrmhdTziXygFtrMEsVffSmGl+Cq5JivVxJHzNqOLCKFBc5vJdcRvE1uqr
	 /gn3pprfXWbxYFtxLTOSwpxNfFF7nxI0bKBQ0ON4iycqwYclFIdhktK9JZy3BFiiO28e1
	 5Dn+laBCiWYZ1SLsMqBDpfh7zzi/Xb5aMkPmFznkDtm0Ssy6RfMtI2LGmLxwZ9zgjhcb3
	 jqElTo4EJDU8fa0dVpIL8LApge1xQqW7r5toSSLWDy5Lf0STt1zuB9RZbklTPasfGQDb1
	 VxIe2wMq9LXpvsqXLRhaLV59oUCRKzNOgRtdTwj1r1PBPMJjHMJlhLBknGdyoVXU13g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=nfiaMGNZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.51
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010051.outbound.protection.outlook.com [52.101.229.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35E1606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E35E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=nfiaMGNZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tSuqpQmoDMsKMX3zgD/PzxNSm7jG3Jheb7+WCmixbZRd6ekz4uDaeg7Ux6cPnHtpgGJjGs/M/sOxqdk4tfc3zkSMerLYRmQ6tuKBtfY4ZQ+5v4cRV7z68wVsHtG8wK/CzBijIDmRPTxRBO/7aKf5+/N/Js0gihMr8buTIqYdPQd60PnRa875uGhT2TLCRBU7F1BoqqzVhKsj2O8YMG4MrvDYBa9DLEJBQsz8KPUzwzaoy39udpwXATWphi2iibOFYC3UK5ErlFDSx1pHJFj0DLoJKL2aSrAMJXSS6WMmy6Xhvjl+wEY1fCU2kEnvwcR7196S9K6xMHRfUM+1sas14Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SP3ViG5VoA2HoLB0PbGcPKp/ZC3GO7zcmlGeuhZ32Tk=;
 b=semNuuoQRinwBS40LtCjUbBj+SaaVjiYz3FWP1xfwjxF6DqAwd22CqqNXV9rfvNQZwdJjR0lMTmlPadYzSNe/bHLVmPzycnd9GTPDvRlNkDQhF3hjZchnPn9TIbmxIABO1gLxGf11eAozHixuH15JhN1gxFv0jkUY/eF+WbgrW2ctZtM09Rm+5hcNORYl0ucLjGZL0HR4oUO552ZSl9fEiEFzCOsrh22hIdudq/x6BDEP5Tcl/rIX+tE2M8HeQC7BE3TcLSk4PkkuDZmfccOjAdFltuuy5obzfD1kBvh2Nj5j1M8MH/PxGTK027azkgXogr7/wj5RizVJ6mt5mzXTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SP3ViG5VoA2HoLB0PbGcPKp/ZC3GO7zcmlGeuhZ32Tk=;
 b=nfiaMGNZo3upGcYKot7EmDQgZYJWRTi2PMO+YJE8vqcedw6WWips0PftTij3/WWU1LxFH8HVtdZbRiaoY4AfkR8WJTfwwwh16FhT7Bcq1X/2oBJ935Dqg/PPykQGD9JBEHUiSsNW8cLIhhpq0dBGv2LzEpDFFjzuED7Lk2YTMLg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB402449.jpnprd01.prod.outlook.com
 (2603:1096:604:547::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 01:33:34 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:33:34 +0000
Message-ID: <87o6aobq8n.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 08/23] ASoC: soc-card: move snd_soc_card_to_dapm() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:33:32 +0000
X-ClientProxiedBy: MW4PR03CA0301.namprd03.prod.outlook.com
 (2603:10b6:303:dd::6) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b760f6c4-ab26-433a-81b0-08df5982447d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|52116014|376014|1800799024|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|260925021911599003|260925022911599003|260925021311599003|261028144727099003|261102130727099003|261102123227099003|261021121427099003|261022075727099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	DdFJYAvskGPhCsqtfDBCJb+ON68Sr48DgzeRnleYfqCY91SedNpt3qdiC2PCHKyg8r4p3iDtcJ9fz/wnGPC8dRnjRG1YXGGGDPV9kf6SoH73MV4lMVg4h3/T9IKqEbcuFY/A+95vL6BFVzu6KgaUKtnIqaO32BVPnZ27tUzPhc4N5c3HzfpX9myzTc82ZCp76ssyXS0pc2SoQZr3P34HkUs7S/CR1RIwKxA0WsPYYqq2sQrhDCIwFNOyrFwQEWsX+82+6Gq/hazZP63Tq2nDUa7dhLVcv7m3Ae3RCvQWYtfHin2Xm4k8QGiGKnZ3KFUJWPRhTGZIjctZJXjQhIDJ8IDUrdjKI6+AjkCN3MFwxJNF7NEtWLSzQ0nhozwwG8PzYB2ovBATDzN9orE0LF3/kdDGsbHHXkSlisp+AK2ToND3Px0dF3ARXp2+QSz8i/8iUYA+4gIY4+HIAi6buubJUEjQDg6xbd41BNks60xbgJoD8zlExmfb/arZ6oawnGidt1PX1izPO1VsvIDaOkvvG+1FiE4FWUGsSSlJQfVumI5B0DGURT8YQ8tCx5OnSpM8dU2/s2rV/64nOwQ0YTziBlutfxotD6t8ZjhUFBPmtaeGb7N0k6SMurHLD52Y9mkp3TIFiMswNjQbCPM5of4cZPx2WBZm1JmU29FDqjEl5lA1KNrKPvAGAHlr0F5an623hMIqjakZgpKOz1WbY/3bLy7Z8V305N1jW9wv1ggDnfc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(260925021911599003)(260925022911599003)(260925021311599003)(261028144727099003)(261102130727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9E+UL0rM1ebI8Njcu2T45++SAyScluXMQXA7d2387P4b0ErRVuXJF8mL4HAE?=
 =?us-ascii?Q?T89NFuzpE/SN4wiKqk1odvZey0cfsrspwOCYi7oWfqEJjVAHdf7NFbg8QP8Z?=
 =?us-ascii?Q?Seea0UIwvaFkeYeiT1aEwCVs5xcOmY/ln0ypzxN3EJE/KLG9bZCuEQ3xy5so?=
 =?us-ascii?Q?1VKf2mbWSHd5BE90Nu3BformHVzjVRODpQeFUspUycmgbZ2/dHQUvZervBLt?=
 =?us-ascii?Q?LWxvTnOZdrDSv+ccVXeHwQwdorjb/ax3Lnn+imPCYzFf5BO51GqIRewti9rC?=
 =?us-ascii?Q?XsJhOsNe0F6U7PMIzL7DPDRmMMfav06UBw7MR0XuvJfZP+e7jt3GNPpn93zv?=
 =?us-ascii?Q?3XAEI1WLg9OyMlaqTSroQKV7LtrGw/DwbyoiMN8ml3t1GYsnJrP7/dAEawJs?=
 =?us-ascii?Q?i+nrqDJnqdZye0sqj1g50ulQvKGFKACyycw03KCWPUEZfpr9KyWBY+/Mw394?=
 =?us-ascii?Q?IY8qNNajxIJG/UE/RXqo1GPdbQJXRiwWonUiJAt7uLNrPbf9PYfa1jZhxPSr?=
 =?us-ascii?Q?am13XPqReaESLvCEy+9a/l5aN7ZJw3kGrxFBemhyTyN8UrN9rcN1o5lNIVkc?=
 =?us-ascii?Q?PayOw9mG8xYWUc3KAUw41IQr/Wr0KpGF92cHjGZuObn10ZFH2L0d7Cev5+FZ?=
 =?us-ascii?Q?oEt23KmDoWUfjY8Wg2IgcTGMvVIuX0EsBmYDP2lhXnz7Beck4GhsvUi2FfnS?=
 =?us-ascii?Q?aoVxpsZMpTLCkYWOIgsJMYwoRnJsjqssBbszlymrjow614HEABmHL1gbtlkF?=
 =?us-ascii?Q?pEBe3cxOAC2Ez4TdNFGvXthnPdwTvd7AWxdIGOtaoAZrUBy+QrRiEhMSSzfd?=
 =?us-ascii?Q?iykUulLZbsEpyR+Ek0R78LiP2YxKIkMcAoLanBiZR6xUsISnNTYh/7J/YbUk?=
 =?us-ascii?Q?Y/1t/yTYIct5cw3yX+Ifdue0iYxAgZiCA2IZWD3y/50adYPmSjIUG+FjgLOf?=
 =?us-ascii?Q?871Gh7MAmPzllPKy3WDdDmV54q2wqDhi19s2ngA0S/QhkFkxzIARwZa5C7mH?=
 =?us-ascii?Q?Llfw47GTdKcTFi3TcBAeoFVzh2srZdIeTStxb322V7SBeOFURYwtn04+L7vw?=
 =?us-ascii?Q?xX2H3qcT0hL5PCL0SAsY4TMTd4Z1GfLb+1eOLVnP5JarFnmgPW1sH09eJWZG?=
 =?us-ascii?Q?665oF0vN04CTqqeSB3UoH/+OAwPBRxHwNP4Dv76hy0R/PWm+jvJEXTI63XXF?=
 =?us-ascii?Q?9cIB6ytubrUyOTwTHAilA1pneO90yXpHq6AeVKiiuaVbJ5RfzlKCgXqpO0a0?=
 =?us-ascii?Q?ZRzIz0EoqewzvcRxiGmJHrAUAKDUS/FSWSwLyylfoXkvTYI7NbhbzVdXuSOZ?=
 =?us-ascii?Q?zA6ev7GT9p3uMxIFiHQKd0xzyg5tvMjYNaAWPU3HjUgAeBvO3g935KYH3EmH?=
 =?us-ascii?Q?jxdlWH6Nf3k0Wf3hq+IZSxM6rZb5dVUgH/4cRvkKIXbShFO4TQp+uYoFBGo5?=
 =?us-ascii?Q?TB1SOPJWcryjL59E+vAEgcGL/DD06aPQRrh2dE19MLUCanw8rtyoJH/o1Il5?=
 =?us-ascii?Q?pUCKhgrDCj/6N/J9arz500bfiPUZf8bKB9+3HjZ6UM4sOiZ6QaviDUpuGNcR?=
 =?us-ascii?Q?jGAm3LPr6jDzZIGH1BL6k7I7iz4YRNB1Ll7lezvhQEWpU8LtIW/dAHqedrCR?=
 =?us-ascii?Q?DIfEuIKwU+CZ/fveNZbq2u5G+p3PghKBiAPJUuqtBeZKcw1Bk7Ng3LhqZKc6?=
 =?us-ascii?Q?9m266PBri1y+BeNuqPVbtjR763PIUfSO4hUTHSWKloaeKG7A3ESXdESacWOg?=
 =?us-ascii?Q?bpTRzL1c3/9ZIW9lFUM7604LfVlZHsqUns5OOepqywHweFGaHknx?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b760f6c4-ab26-433a-81b0-08df5982447d
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:33:34.1433
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VzyzvAel5xdNcaWDqJHFkcElEdgwUDiGhiYwPHVI/Jr7lE/ZEaLyheWpRbzG/RTiXU6i9xHvBuwFdSV1fdCxDrKrSYy42Galh02TPXqiFdDzD/9u2ohTlNuNRgYjrZtu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB402449

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_to_dapm() to soc-card.c

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 1 +
 include/sound/soc.h      | 5 -----
 sound/soc/soc-card.c     | 7 +++++++
 3 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 08b4422934312..a4452009d414a 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -117,5 +117,6 @@ void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
+struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
 
 #endif /* __SOC_CARD_H */
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 2dec156448cc8..a6439871c229e 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1097,11 +1097,6 @@ struct snd_soc_card {
 	list_for_each_entry_safe(w, _w, &card->widget_list_head, widget_list)
 
 
-static inline struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card)
-{
-	return card->dapm;
-}
-
 /* SoC machine DAI configuration, glues a codec and cpu DAI together */
 struct snd_soc_pcm_runtime {
 	struct device *dev;
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 9e7ec7abf34e4..7b61ff2b14fd1 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -27,6 +27,13 @@ static inline int _soc_card_ret(struct snd_soc_card *card,
 			   "at %s() on %s\n", func, card->name);
 }
 
+struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card)
+{
+	return card->dapm;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_to_dapm);
+
+
 #ifdef CONFIG_DEBUG_FS
 static void snd_soc_card_debugfs_init(struct snd_soc_card *card)
 {
-- 
2.53.0

