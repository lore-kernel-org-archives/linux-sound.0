Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211984;
	b=oiaHOqXfv82arwZkVvGxRM5ff3Mg+sRwLTEF8AYzr5FdeS1ibRXDsiWgIIpfL9gmDRbd
	 8rj43UWEPrsmHq8se5JeH6okCZUci1JsNKp75RYnfHaiY6ljEUmMAoautScCqbs0VXb5t
	 VthKURwPs7OqQGeux2jAZ8H/MO/YJ3XNSJyrVk7pONIuV9+7UOeoSDrtIji7Qv6HPh8UU
	 4JI3LZuUOmNs7Cf30NLKAv/7J/iyxMZQLogJqWLc8VdwU+++wy6h/IznW3h3tSQYO6MzS
	 kx5opq3bHJoAzWeUYxCsWaeZZFsQKSOSL2nImef/cR3blecuKKpI0cHaisq1yuW6PzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211984;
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
	bh=YRc+gzUtT1PIfm0dh+BvNhYDP35h1DIl+xPIPrSMJZk=;
	b=VxmdDQNnDHlv+2cGb9psSLXijM4GmgdkWdcALh8LJVSYG8BFvW18J6RDxpIie74jZHlk
	 8YGc5zn8nlIiYJ2M7wCJ6Ri50ouHzbqWOGdofyZN3R53jxPR7FFQJRAjyCes99w9gtcmf
	 cnF4LIOQqZN+sw0HgOVn7bKWOBZc+R4jOL9fyHYV4J9oksjujQZZ+fqciBCvN2yaAO+hr
	 x4waE4awwNCyOfAX4XVZGE1AsMV5U3SeEfiEOVZ1zrLWC34n+L5Jr42yjdBDwzdgL/50P
	 Qd6RODbs0InPaGC885m0MO0sJin4XxhoG+PBt+Y6m5AyuF8lwM3fLf2hZlzeYGmGtWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=MQfouuIN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.71
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010071.outbound.protection.outlook.com [52.101.229.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424EF606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 424EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=MQfouuIN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NQEdsmCKzeXbZG0jDS8vxQs6oOT20hq4xS3p+gtBkYhsZoSB5sxX5WevNL2VQzkhJDs3R2E7RPmwXOo+zTbFCp7jiPnjo2/6yZ1s1enhQkKOUM8l2pB3gsqSsXxTCJypTMkDZvV/GMsHKheiex2+dWPSf7wddBQnHKCl4hIzHwX1dnCF6p5rx7bc96obG09E6dMRB4kOnm6JFzYjET7rP+/t+saYr3y3Gx5/vRiDD5kzIzm4YXpLNYHeJ3g8K/j8jdqf7fKl4L9tNnzJapF58osSZw9cHmKHBCKbPQVwk7B9OD6TSg5i06VXPRQS/xN06wNwbW16zOXxHMkASJL5Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YRc+gzUtT1PIfm0dh+BvNhYDP35h1DIl+xPIPrSMJZk=;
 b=NDKyy9lUbyKcF6PBqv3ANMOSmCB7dwRPaBmpBcLDvFXnK0roVXPH40ao8IqBPwDQOGlFxbuum7/Y5feiK8LybjHWEaKbyknbsDrb5stA++0nylVSun/3W4pIyCmN084rbilTg10Cqu/P/QllrMeY7TzECkgJlJvgVYHVDQpPGqf0yeKkU/hgWLo71EmAL4ijrM17QRi3enm1NAHhTA7Xtx01VFsEYLo4Oe9lsSd3hmXg80EGen4ykDYQma8Epcic0hfiH0QDNmo60rOrIu2Z/6WyS3FgjTASa51llspIyzNcoA2BGJofJ5oRX/2+P0adItVLpYSJxPgvBNJM5frXRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YRc+gzUtT1PIfm0dh+BvNhYDP35h1DIl+xPIPrSMJZk=;
 b=MQfouuINkqoaS4xzF/5MeWsbtm0hX4QZxhmUHGmy+TDhFqdta0aDoMtzkecsw58CoIelvkxddWsB07PuwNLDpEtKxhjtTrfKANu3zj1uhiaxh/NS/vI7sS4in3mZcfJ0cvxhSLMfzst+vQP/PFvCpSZkTeXfMJEKqpXbHzvkdkc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB402449.jpnprd01.prod.outlook.com
 (2603:1096:604:547::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 01:33:02 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:33:02 +0000
Message-ID: <87se00bq9j.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 05/23] ASoC: soc-card: move snd_soc_card_dapm_mutex_xxx() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:33:01 +0000
X-ClientProxiedBy: MW4PR04CA0236.namprd04.prod.outlook.com
 (2603:10b6:303:87::31) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 29c7f2fd-0b00-49d8-84d1-08df5982318b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|52116014|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261028144727099003|261102130727099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	kV24DZvZavG32jDcwsHcDA4SRQ6Yy2ECo/QYnlppep6Aivcvn3Minc1SgGDqH6yq7C15sRi+s9h7xX8LyNfm9uUkFzQXyXhJ638XuA+TRqCukOrrmWGjaUqiGfzQGAuCI1k4j/OC+VjE23Yy4jQ7Y/s6NAnNCu4WF9TUjQ2hbWsWZYDRiYzXP+UpvZCPq0N/XpHj3Fk/phBWfePHJPGdwqGstS3a3SGLzuZ35WCsJuuWxWPQIrOg6K5CrmUZbG3UFm3I/NH0khc4GdFT9lKJSmZuAVIIUIshjcxeZc0OPsX0vDSu3upLhZGnAcTjnnb9e6LE2F59pCyhGy6QwR5PuHX7wSgExmFVurOIlRJQ0Tgz3pxhLx2QBR5+iBYJL0Phv5ApV73iB9rzBX/aOj32J38+1EsiIrzLUOs+f49OaFsRpDB4702yQblxOxmVaDs66mLHhtmhzE9+OIMcqozdUDRXnwMSQW8ggP12NOCFra6nnU7K+WNB7xN9XiFmADQDOIhNIyxE3PW4sN1P2XQ+2/+O8LawZb8m7Zvn0f982+Rte1lb8P+66N4IRMfd09vxj6ARmmGmMbek9FNzsuMHFRpqoc4gXGatynGCmnHVXaCpiI6A4YmmId8vk/ERMejfcG8BZsqU0DxByDInXGP9+B+hX8krQ2wfJlxyf20GKA4zcAgmUIPGrl0dpUByNvafAsOftjuoVZUpihtS2DPrHCjxvV97BCJ/Wt5S3Tay4ig=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261102130727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gQ+y+BQuO+mpEmliPCfl0v0i2tM/6rhDHEfYxMT6xfSskmSu5hfnTLhqbVfu?=
 =?us-ascii?Q?fufiK0itQPg87cVdJ9bFpK7us4Md6S/s/J57Evx9S6XFL3rOq57AWKCkIWf1?=
 =?us-ascii?Q?6mcItfEShSXZxLk9UDzObLuLvb7IHYD5CT5scdpc7Qc+OiH8Sol1T/dKTuwk?=
 =?us-ascii?Q?JinXm98e4mn6htMVy+elnuVzQDh+vRjaBW/mAwVxXy/HA4qGLZ1EBfDsR8BP?=
 =?us-ascii?Q?YZrLTdj57vNsoSQxgG2qqkACqI6Jwd2hlmBmg0ewnjhvzL2ss3R//hztpA3A?=
 =?us-ascii?Q?Qxagg4GOt3aFhQ5qvyNBBt2q6Fv2NLR88WKOC7lUiQOmk5mTudaNmfLmbrmy?=
 =?us-ascii?Q?K+53jO3cY+3LW1QMTkk4rhyKGY2Ex2qhLgbb/wuSB7hVgIwX5xP3YUR66WaB?=
 =?us-ascii?Q?IOqyfE07uOjQw0lp/ad0Wu3mDHxPTtrRL1I/7gVphbUOiXuTLDXCRYojIh4m?=
 =?us-ascii?Q?5KXu5Cvf2JHOCxjsZChrU0jCEhQfYkW/P3ss99kgjk+xJudyA0TiXDUoyY70?=
 =?us-ascii?Q?lngR62nWR0ft/yg5HQr152sR1BogZt/kud++u86ix1rNysRSB9ArfABzwEc+?=
 =?us-ascii?Q?7BPtbFduhKF7D0xVH8MlWJ1azDWBW/56kNsgOyOulPHZTU8qJ4fGl7pB903g?=
 =?us-ascii?Q?xm1HTuYAaxTR1yh9RFCL9ZMkLUzkJnaz86Fqu2l5L0CqogEozDeTDlsaeIXG?=
 =?us-ascii?Q?hXhAkhoIWCe/1Bb0Y4VeUbDqupc2Z0PQvPArZlujsew7LV4Cu9wLr5NVOWFV?=
 =?us-ascii?Q?IggoFhwarSKpEbYH2YF+hLIrtYd+8YAOtOcARv+evWbB3Iwh6JS987qJiMYq?=
 =?us-ascii?Q?nCNwutPPdhynOPxUYQvahYSyJJUELdvdifbKw+sxNxKJzOwMjcEc30FZEFwU?=
 =?us-ascii?Q?Jj00g5oq5ylrhH0JYq+KrVgUNiKcu8Ayd0yUpcw/nBHsS3fHZIZTQchIhNWc?=
 =?us-ascii?Q?y1qguW6B9QRzla+HobcnxXO5XekyEXLEFQgvBZQ16MfRfp8xVKN3WqM5YRra?=
 =?us-ascii?Q?IREvkqLrPN695S6fTZQnT0b5vqYE25FO5xRPwyNtZYGfWTXEz0WlyZx2K1eU?=
 =?us-ascii?Q?C0V1SYKLiO2gisLoy3CNlHPU3fjt87em6wFFXun1t/ttNpbKShCi+OLl7V9A?=
 =?us-ascii?Q?fAs02KbQd8XDhW62h8W2NC/GxmHYfcOvABreJzjkObauDyn2hq1Yl8DZ00ds?=
 =?us-ascii?Q?yWVpIrFGv07t2OCC1OSDmp8ZDackhH4st1BycfqCpash8tRcp2yqMrG112X9?=
 =?us-ascii?Q?UG0VOMCCYDv1hnZgyY4dBM7A399DsLSK7eSXW2xu++86co0iUXVcrp28nwSh?=
 =?us-ascii?Q?5tbE5gzCh654rFaaKgfqI+/IIotHT7bSUX3XeQQZtyEQgamLEH6w9DOhqoQE?=
 =?us-ascii?Q?hYMUGsAOBh27vrnys/Sj8Q6Wz0Pd7hwF7OG+tnp7Wa9xjm+rm3OpIw0mfzha?=
 =?us-ascii?Q?1I6TTLYkn4TfTY+NYMadvjNREoOmWPDFTUt6DBw3jrsgcSwop4N+2W7BiJ/m?=
 =?us-ascii?Q?K85NSjg8OS7xABMupLp297ur7xqG0FX7kXNKn7kFzrqX9ARHfbJBSzNUwMvJ?=
 =?us-ascii?Q?faQ/p/tLq9P4OKghQWrpraWL+Q4+owhceRYImkJdn/5J6SL/xaDJrtW/lbeQ?=
 =?us-ascii?Q?dcoJv/haZZa4CgTnzf3nOhzd4ynkudGhUWqNAi7jlxz6aD5kTii9d74xaGvV?=
 =?us-ascii?Q?Q4CgZWDo+MQa+roxWCCS7oUHw8a37+T9kW2dw4PXGDjaDpeEWqgPOz5KimfT?=
 =?us-ascii?Q?PNvlMWX/17/BOErBq9l+XaoQjD/FDf0=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29c7f2fd-0b00-49d8-84d1-08df5982318b
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:33:02.2602
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 70K3bGl67V9Xm54ofCCNj2FgarRnANxGdHhcn+c8bSy0nJqNzS40QWhcz9lnQbd5O7xw6y+3IU7VUysB6ShEyCRkkgOVmv974hnXGevieSV7CY1zrZUrbijVua1fKDNx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB402449

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_dapm_mutex_xxx() to soc-card.c

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  5 +++++
 include/sound/soc.h      | 37 +++++++++----------------------------
 sound/soc/soc-card.c     | 24 ++++++++++++++++++++++++
 3 files changed, 38 insertions(+), 28 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 8dd1abcca8016..ed65663b274a7 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -111,4 +111,9 @@ struct snd_soc_dai *snd_soc_card_get_codec_dai(struct snd_soc_card *card,
 	return NULL;
 }
 
+void snd_soc_card_dapm_mutex_lock_root(struct snd_soc_card *card);
+void snd_soc_card_dapm_mutex_lock(struct snd_soc_card *card);
+void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
+void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
+
 #endif /* __SOC_CARD_H */
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 21c14df1dad7c..d33c19bc404c5 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1386,57 +1386,39 @@ enum snd_soc_dapm_subclass {
 	SND_SOC_DAPM_CLASS_RUNTIME	= 1,
 };
 
-static inline void _snd_soc_dapm_mutex_lock_root_c(struct snd_soc_card *card)
-{
-	mutex_lock_nested(&card->dapm_mutex, SND_SOC_DAPM_CLASS_ROOT);
-}
-
-static inline void _snd_soc_dapm_mutex_lock_c(struct snd_soc_card *card)
-{
-	mutex_lock_nested(&card->dapm_mutex, SND_SOC_DAPM_CLASS_RUNTIME);
-}
-
-static inline void _snd_soc_dapm_mutex_unlock_c(struct snd_soc_card *card)
-{
-	mutex_unlock(&card->dapm_mutex);
-}
-
-static inline void _snd_soc_dapm_mutex_assert_held_c(struct snd_soc_card *card)
-{
-	lockdep_assert_held(&card->dapm_mutex);
-}
+#include <sound/soc-card.h>
 
 static inline void _snd_soc_dapm_mutex_lock_root_d(struct snd_soc_dapm_context *dapm)
 {
-	_snd_soc_dapm_mutex_lock_root_c(snd_soc_dapm_to_card(dapm));
+	snd_soc_card_dapm_mutex_lock_root(snd_soc_dapm_to_card(dapm));
 }
 
 static inline void _snd_soc_dapm_mutex_lock_d(struct snd_soc_dapm_context *dapm)
 {
-	_snd_soc_dapm_mutex_lock_c(snd_soc_dapm_to_card(dapm));
+	snd_soc_card_dapm_mutex_lock(snd_soc_dapm_to_card(dapm));
 }
 
 static inline void _snd_soc_dapm_mutex_unlock_d(struct snd_soc_dapm_context *dapm)
 {
-	_snd_soc_dapm_mutex_unlock_c(snd_soc_dapm_to_card(dapm));
+	snd_soc_card_dapm_mutex_unlock(snd_soc_dapm_to_card(dapm));
 }
 
 static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context *dapm)
 {
-	_snd_soc_dapm_mutex_assert_held_c(snd_soc_dapm_to_card(dapm));
+	snd_soc_card_dapm_mutex_assert_held(snd_soc_dapm_to_card(dapm));
 }
 
 #define snd_soc_dapm_mutex_lock_root(x) _Generic((x),			\
-	struct snd_soc_card * :		_snd_soc_dapm_mutex_lock_root_c, \
+	struct snd_soc_card * :		snd_soc_card_dapm_mutex_lock_root, \
 	struct snd_soc_dapm_context * :	_snd_soc_dapm_mutex_lock_root_d)(x)
 #define snd_soc_dapm_mutex_lock(x) _Generic((x),			\
-	struct snd_soc_card * :		_snd_soc_dapm_mutex_lock_c,	\
+	struct snd_soc_card * :		snd_soc_card_dapm_mutex_lock,	\
 	struct snd_soc_dapm_context * :	_snd_soc_dapm_mutex_lock_d)(x)
 #define snd_soc_dapm_mutex_unlock(x) _Generic((x),			\
-	struct snd_soc_card * :		_snd_soc_dapm_mutex_unlock_c,	\
+	struct snd_soc_card * :		snd_soc_card_dapm_mutex_unlock,	\
 	struct snd_soc_dapm_context * :	_snd_soc_dapm_mutex_unlock_d)(x)
 #define snd_soc_dapm_mutex_assert_held(x) _Generic((x),			\
-	struct snd_soc_card * :		_snd_soc_dapm_mutex_assert_held_c, \
+	struct snd_soc_card * :		snd_soc_card_dapm_mutex_assert_held, \
 	struct snd_soc_dapm_context * :	_snd_soc_dapm_mutex_assert_held_d)(x)
 
 /*
@@ -1485,7 +1467,6 @@ static inline void _snd_soc_dpcm_mutex_assert_held_r(struct snd_soc_pcm_runtime
 	struct snd_soc_pcm_runtime * :	_snd_soc_dpcm_mutex_assert_held_r)(x)
 
 #include <sound/soc-component.h>
-#include <sound/soc-card.h>
 #include <sound/soc-jack.h>
 
 /*
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 80e70823383cf..3c9b9e652e62d 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1146,3 +1146,27 @@ void snd_soc_card_mutex_unlock(struct snd_soc_card *card)
 {
 	mutex_unlock(&card->mutex);
 }
+
+void snd_soc_card_dapm_mutex_lock_root(struct snd_soc_card *card)
+{
+	mutex_lock_nested(&card->dapm_mutex, SND_SOC_DAPM_CLASS_ROOT);
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_dapm_mutex_lock_root);
+
+void snd_soc_card_dapm_mutex_lock(struct snd_soc_card *card)
+{
+	mutex_lock_nested(&card->dapm_mutex, SND_SOC_DAPM_CLASS_RUNTIME);
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_dapm_mutex_lock);
+
+void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card)
+{
+	mutex_unlock(&card->dapm_mutex);
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_dapm_mutex_unlock);
+
+void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card)
+{
+	lockdep_assert_held(&card->dapm_mutex);
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_dapm_mutex_assert_held);
-- 
2.53.0

