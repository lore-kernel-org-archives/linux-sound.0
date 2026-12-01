Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092253;
	b=xH0bnWvcpd3CrVE6BG9/2WrVFoFsVoK4so/uvpE+x0D+bIssSMfZF4+9FidylJbFCwng
	 LUybEBkfz2sF+kEgfnqvZCzq6XLJIrKVD9AJTWVnG6/zMA24BccxE01KdcbLp0DFpzvOX
	 O25RYOfooh4PXhPJTjJk0km68kAoyOlYyChiSAdCkQ+ybu62HB1tg/pZhfsBHZtjxyGm1
	 lmhTZ3Sf6Gpz84O50JvLeNvcLwBE5U7exSvqGUDQVUdio88bBPs3ZyGUZuCRW7EGdC10+
	 02PvP2M3lCrYLG6rR4sh0ceM1fH4M+U39iaGiyrV0IInPNIBgRpDBJ642E74NlX/Xbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092253;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:
	 Subject:User-Agent:To:Cc:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:Date:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Rt5Egk8izSNbkrxj59uFRU/AHu1uwKN5nX6zpSNiCMY=;
	b=0ptX1sMxvaM+m2o3SLuFSsMjooq9J0PTPGtJJOBCQksVah6J653jT3VA+yyqM+ptZQZ6
	 Kvtj8ZxCEuaYKyRV3X/gYjtvV5CpNXOxcEtJ5d4+s1AbZnKMSKEKFcCP92wqLzaAlXWFc
	 KFG45luj5Tp4/Xfa0LEOhNV6RS3938tefKcaRuHiN7EN3zky+wh1U+n08062a+hpxhiCS
	 cncqNXYkhC+dGO+L3aj3r/GUU+S0bkUilY5YcFFebya/jv1n+uZZwP41zWf/IHmhZzaOT
	 86M+1KhGa1mcFH6sK9dGR3KVlcRqcNbWYBOQF6hqq5jVOSS+3yjJ0rpcH/zItzQD3nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=my3yUFrh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.49
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010049.outbound.protection.outlook.com [52.101.228.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42456606A320
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42456606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=my3yUFrh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rN0GS28aCd148vU+BkJoabqmBhogR8u+NNfgDB95Kr8I8QEw+ocNXC63cF4+rNt+V2nUMHooZWTzbUMsiz8okIhYA4FYaIeS+3HqycX4CHWD+tazRdhwJOITavuUzlxTLLpMseCT6xb2PyqcPcwf8hyVFzE8YM3EK1/rIkYkKRa+et0JAvJzy6k3S4T+i5n3h3/btnV4Fnbk4xJVraLxro8MzngCes1lSVqE360xscfw1dMcwc0z/kczpy8SXvRp6jCRXDBZOh3vsuiqqCK5+JzdiC18RdsQ07HGcy51Q3ES/UAk587XGLX+UPsveTcrGSTbBoWgb5hRAFLp9pihWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rt5Egk8izSNbkrxj59uFRU/AHu1uwKN5nX6zpSNiCMY=;
 b=V212vVGKd5J/KO7jlralZAv3gD6+hKPJemV7n5Fb36lIPL7Hhjh6Xx6egGHJHAEErNBCuzHMwyU/4DbMbaphJITraq5BelHJuHVjtHNP740GLqtScPz/njn0dw6Y3cOA3nROs99etRmxRzYaU3v6OPSC9rSXyGH+VXIfG0NCwik5LPphJocHT8ONRPsqvpL7TBPJoh7vubkPvfAwMLF+xl/Xv49qFh6Ro2roUTcrdgvTLcvZgYqI/5IJhXGokyAWwU5SFuEtPO7N/sRdOFJV9Y5mSvYwDEbz+kotI14frCv/l1YE3eHcHbRRZLik88hQtZlBbxZcczOipziEkKJsGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rt5Egk8izSNbkrxj59uFRU/AHu1uwKN5nX6zpSNiCMY=;
 b=my3yUFrh7W6NnOML35hm48CCkX73puhC9i8ctx9URxgB6vSnNb4sWX8walhJIpE75ihrz8IOGYJKPQCZMWVade39SQnBySfI4+qpZMyRL7khfaUadVkBajaMQwlgv/SHwo4tDAc2uqe0pYdXrTb/iZzTPRvAGaGIYE0OmLFb//8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9618.jpnprd01.prod.outlook.com
 (2603:1096:400:193::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:30:51 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:30:51 +0000
Message-ID: <87ik1dpw9x.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 06/11] ASoC: soc-core: rename list to unbound_list
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
References: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 02:30:50 +0000
X-ClientProxiedBy: TYCPR01CA0162.jpnprd01.prod.outlook.com
 (2603:1096:400:2b1::20) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB9618:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e836e51-15ea-4e80-d1a2-08df4f531db9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|52116014|376014|38350700014|10067099003|56012099006|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	1tNlu5l3X4P+28GtiQc4B7B4ls7IHtFfucIGEyUyfBct1NyTpzqGpDV1ZB/rWUCzr4eSjKnGT2Od241evat/+hTgPJwJIBWr57yhJkivXY5vM0O9pxfVfjvmdQcHeV1fbgmilkA7KKMyKQf39UrBnyn3m3EdmbOE2wrFYGkxDnicUICDX4DgsFHhnIuaG9n2P0/bcpqXBQWAcqfgfJzFELci5b3bsoS9IwGrfgXpYkXH8I06BlgAyY7BUQi/yGxoT3xSWzfx/qhu+aWg9jX1QNfMbSj4ALNf3hAhcvkMJOJZ+5xH9UWg3dLKuj/mk+XkTjJVnDaTt0SGX6h8BQ6W7+jovYjK516+U/k6ScSwt7QB3cqMgECuXIyn14zjPnsH1tfXQqVgHHjsnX3YbaTN2O2YZRgl/emLN7HiiPQi0NAFlTF0AVVnJjGs76cig9F3qhdfE5oF+BY/wIlhytkvlU/8s1Wh+CWj65HO81TmpsVJPvh+pcgnt+Gtds/5kSXbO3Be31/dgIPnxk8TYfRLAsp0RNcudpKnb9wGgswHzzfjCe+YCK3PfT74fvzAyaAAIfkOxbFAvcP99IUg/H/plYyBtdIPFmPZO9AmowiWQBSrXsEmR3va9SsGiQfqPRnDPwG3B8VntKCDLyqTm7a91j5J5yWG+U5tT9wZ4JPuZ0bLaVTdL55srLcdKV4aY/s4u25JeCxBWdIRfc/hIsvP4NHWmiSlyErCkGtCI1ITxdE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(52116014)(376014)(38350700014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?MGscGy3FcgkFAipx/LIouR5C1QJ3EDW/jzdOYpQAFvuu0HDYS/5nuDtpCN?=
 =?iso-8859-2?Q?LkWnr3zvv6GURELkm+3mV2Ypty8wDcrATErpiP4RXC8V2ExtSUBYbA5DkH?=
 =?iso-8859-2?Q?KSYT1iYfU9et08krojFISH1rqcfBKMuwXfplrKRjNXlXlskpklup0V86P7?=
 =?iso-8859-2?Q?5YaC61SxURlbLiza+yyYvQ0MDqLRw5bMhFkZVG+T5epA+WHmh3mQV7hlVt?=
 =?iso-8859-2?Q?TRG7V2XlYZ+rqapbwNv3Tupd0edqjAtDBdWh0D7HytDa2L1LbDRe5bK1HO?=
 =?iso-8859-2?Q?ntGg2e2C4mEVPmtsIwVdFrdYuIzE1PUaihdbJH6Iy6+DeNpaHpgG7ChaBx?=
 =?iso-8859-2?Q?DWPxynYyGKV9yc8B5sK7Y/uX1NQOJtH5CZ/9MpoZwnzgkXvJ52RtD4BmVB?=
 =?iso-8859-2?Q?pie+j+CFffouBsaakwO17flEOBQFAxU/jsEcDab0FXTfsIeVuG8k3F6Ngd?=
 =?iso-8859-2?Q?jCTLuXgjP+7p2R5nu8zfeUBAnInVfyvblg3Srxf+TBt0iIlLei4y50AEbB?=
 =?iso-8859-2?Q?ZuPiscTPYoIfXXPILVKjJRtu/CPGXMzwKKDW++IJqKISNkWVc+dXAuUK0W?=
 =?iso-8859-2?Q?0RNiBztdUnDxc2Rv3aZFJPTwIyKj9yF5uPs2Rmk881LVKPqft21uDNOa57?=
 =?iso-8859-2?Q?1HxPzcrIIM79YdzRMuQpLcLRf/w1oI3kgTJsB2XOr7uNBoSioOLQ2zncmF?=
 =?iso-8859-2?Q?Zb0Cssxo5L+gPS0NKInlx3mQRQqoEu6ANABN1rLgOh6XfXp4D/UeJThK/t?=
 =?iso-8859-2?Q?XCoTxqoRJYco4uQO14AthhOMyDwmmP6di/1Utvhac7SU5UjM6kiG+gp1t3?=
 =?iso-8859-2?Q?gUuxzT//akMibSKaUDgVpPlfrN4FEKUL4Mlt1JCGyKEJvzH/riVgYeIrIc?=
 =?iso-8859-2?Q?KcO5481TwNfxEeAisug9YlduNMEkrglc55SmLIEyHMLfjJTfxmTwVmf5qL?=
 =?iso-8859-2?Q?3IO5xnCoxFtsuTfq4+xs4ZJHFZuVC5+LYmpxwJP1rBV4Be5g1mMDn3Py47?=
 =?iso-8859-2?Q?mNsdHktECiLtDOEKib37gWQh2EnKk+NX0SZAAAnlphQ6LUddqOG3z0EAVh?=
 =?iso-8859-2?Q?pLhspJuRR9w5UU2Si9AKB/wn6Ish0oIF2SoZ8XRXWEU6ikBTCPW01F8+ov?=
 =?iso-8859-2?Q?QbF38+X7EaEKRUjGGvOYWquNBl6hhrSf4Asd+Yqbghqg1E0abcNf5GB73l?=
 =?iso-8859-2?Q?QVSykSMsQWAK9BZ12+ivMDJTgpxH/OSrqLVMsg5T4Xj8co5EIPBxDyqJ6t?=
 =?iso-8859-2?Q?4L2+K9dBszPpSJ8lk2RtdpW7ViWNiGxtdmqm6oEX99LnJiC2I4NKJOFJOW?=
 =?iso-8859-2?Q?WA1+YqjN5LlSlTuB9CzVALZuQnJR+E2BnyIYVndcYFSvIi+Hfmz0WEICdD?=
 =?iso-8859-2?Q?5LZSWOZnK7aALQfXfFqVTbyPUpxRmjWFtzCIsLk9FYBQdDYak6scxLWdb3?=
 =?iso-8859-2?Q?sxtOfAWch0aB4eVrsS07dQsEFbd5rYidb8gnJrgJ/3vF/nU9aiv1TrH0AI?=
 =?iso-8859-2?Q?6SNXkbA7Y9mnxsJ6N9EXwGawhc0q+NrkfzSaVH4CCp4deNAAtc/jzIK59a?=
 =?iso-8859-2?Q?UFNw5XpTDjSDC/siZzb1XRRMT055d3r1rOkU291hZTWW4t7LMsRFqp1GrA?=
 =?iso-8859-2?Q?O77yOjW40d0u9zmVHN6P4ia19gbgLxvINkIozyXsETJmwj61FvrUCrOocP?=
 =?iso-8859-2?Q?RxGscqRorj0hyEVBGuE6HGjc0qkUKlfLMZmq1YS6BpyTsrktBTjfBCh9Tx?=
 =?iso-8859-2?Q?PsWOyxYXNHXQNyYkR8agp9bREjbMWwoZt5dZwmdcnLaIrJc1zQfIjMEg2W?=
 =?iso-8859-2?Q?age6mieu4QJFZyUS/YOyWCHCYT6pjyPJNOfbPc3mPIPDAAZYfPZD?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e836e51-15ea-4e80-d1a2-08df4f531db9
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:30:51.0255
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4lt6A62IyC89ehD3FH3qUEzJISOIMxwxNneUnds8Tp3xkh2sK8vMmult6FxbTM7TVVAwNY4la7c8EcsWXmU5S8o/9bkQz/h/znyIgn6sCTpZq8E5ldy/FLtC0/h1Snew
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9618

Current Card is using "list" to connecting to "unbind_card_list".

It is unclear and confusable naming. Let's rename it as
"unbound_list" and "unbound_list_head".

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 include/sound/soc.h  |  3 +--
 sound/soc/soc-card.c | 12 ++++++------
 sound/soc/soc-core.c |  2 +-
 3 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/include/sound/soc.h b/include/sound/soc.h
index 290be882ecab7..6ee6cad1acc0d 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1039,8 +1039,7 @@ struct snd_soc_card {
=20
 	/* lists of probed devices belonging to this card */
 	struct list_head component_list_head;
-	struct list_head list;
-
+	struct list_head unbound_list;
 	struct list_head widgets;
 	struct list_head paths;
 	struct list_head dapm_list;
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index e0f617077ee80..e858e91aee404 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -17,7 +17,7 @@
 #include <sound/jack.h>
 #include "soc-internal.h"
=20
-static LIST_HEAD(unbind_card_list);
+static LIST_HEAD(unbound_list_head);
=20
 #define soc_card_ret(dai, ret) _soc_card_ret(dai, __func__, ret)
 static inline int _soc_card_ret(struct snd_soc_card *card,
@@ -898,11 +898,11 @@ void snd_soc_card_unbind(struct snd_soc_card *card, b=
ool reuse)
 		snd_soc_card_cleanup_resources(card);
=20
 		if (reuse)
-			list_add(&card->list, &unbind_card_list);
+			list_add(&card->unbound_list, &unbound_list_head);
 	}
=20
 	if (!reuse)
-		list_del(&card->list);
+		list_del(&card->unbound_list);
 }
=20
 static int snd_soc_card_bind(struct snd_soc_card *card)
@@ -916,7 +916,7 @@ static int snd_soc_card_bind(struct snd_soc_card *card)
 	snd_soc_card_fill_dummy_dai(card);
=20
 	snd_soc_dapm_init(dapm, card, NULL);
-	list_del_init(&card->list);
+	list_del_init(&card->unbound_list);
=20
 	/* check whether any platform is ignore machine FE and using topology */
 	soc_card_check_tplg_fes(card);
@@ -1081,7 +1081,7 @@ static int snd_soc_card_bind(struct snd_soc_card *car=
d)
 	}
=20
 	if (ret =3D=3D -EPROBE_DEFER) {
-		list_add(&card->list, &unbind_card_list);
+		list_add(&card->unbound_list, &unbound_list_head);
 		ret =3D 0;
 	}
 	snd_soc_card_mutex_unlock(card);
@@ -1093,7 +1093,7 @@ void snd_soc_card_rebind(void)
 {
 	struct snd_soc_card *card, *c;
=20
-	list_for_each_entry_safe(card, c, &unbind_card_list, list)
+	list_for_each_entry_safe(card, c, &unbound_list_head, unbound_list)
 		snd_soc_card_bind_call(card);
 }
=20
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 00d50ef50a3b0..f4cce2f590100 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1281,7 +1281,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	INIT_LIST_HEAD(&card->dapm_list);
 	INIT_LIST_HEAD(&card->aux_list_head);
 	INIT_LIST_HEAD(&card->component_list_head);
-	INIT_LIST_HEAD(&card->list);
+	INIT_LIST_HEAD(&card->unbound_list);
 	INIT_LIST_HEAD(&card->rtd_list_head);
 	INIT_LIST_HEAD(&card->dapm_dirty);
=20
--=20
2.53.0

