Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813331;
	b=ebBqUpHVZrNhwGCwNKWy46YC5b0xZBXllJGFIAWsQJNdonvtxn5TitPzvaztM2WIPvyr
	 5lJIrtqkzJQJAisGAs4w2evgKwqLA9G0QPrR4eROmx07khJP8m4S8vo7FiqQdcA2xBXIf
	 E6tFApoEGxjMiatTMqFlUC2V3dcsnH58eUOeFkDZgAHNmBTEjIPtenREl/ItjPoA39nWm
	 vRdtkllF0GfGWJ7BRW40FSd7VcuiDW4fpvpNe84h9AyN6Hz7UkB6Yl0kaheWhW6iBC2ut
	 HnGGCAEy/JiI4D0l9CZGIyLtrKH2SnR7LLvy2Za6Dy9x7X79APzEP19R5AdpJ2whYDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813331;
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
	bh=I70ImSly1pvz7oyHsYYZ7NAzSrJFABEX+9Lb74xj9Qo=;
	b=p093pvws+ztwGrjJ7bY83YkKsgvgAloX5Uz692YroxNRH0F9tF1FoeMTTtzMkE0wIFj0
	 GeCAql7AeXGGYOcZrfiKZIrTRo8P1f4TSFJP0PJiCvyXogADfFYUdmtsdB4icgbLyEpnv
	 BY/92QUJZDF649fe8k5GS1rDU4nl551KdxSbKUQJzP9kdxtxPMGzY+D8V0yPOWkHWegdY
	 inAB/89GONuIzs2IeDAfya+FoaIO7ev49Bhn1W/U5TbE6wfuVjAp9PmZHGiv8Rs+CQ3Oe
	 NtzaDx6asm11uKK8iRcwbbeM/EmuZJ2dHZ7eklgPhBs1hyQ60gZX6oMDFl+hfSmN2hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="MCiVy/pp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.30
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010030.outbound.protection.outlook.com [52.101.228.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2031A606A33C
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2031A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=MCiVy/pp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=poScrQ86NNtvv7nNe3Bq2OfDpDOoB7/RPBdtcvmYQEV0nnoZmWnAZ3TNJwq3MI/p6y92ihy8VK+eJpguyNEYXFyMlKioL4rVeihGxS2nQfdd1wOXcxZEOREQN/uMV4MRd3EHBdb3PPBJc9I9CpSp+rgRy27255BibGFGbnlZBttwSs9zYeQS7l4rWbuaKmGEGGhnKHwPpus0HxeQxM5wVDt5PoxnTwbLW6Jy7SbWVBC4iL9C5XdzKi5Aq/bKqSuo9N1qkQn8HwBrbaFZRXxA0KulVtjlEN79H6WTOkhmn90ewBFglgVfB5rEOx5S2MKKKDPmSZYj9Czlnd2r1FsxfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I70ImSly1pvz7oyHsYYZ7NAzSrJFABEX+9Lb74xj9Qo=;
 b=qy/JB0EyjR1amQDwcfucLttVeulPQwFNezFaQOcjmff/eGalX4JpZ94rLy5GEFi8830+s2h+u97DfzHHlP25I60ScqnhQcI1aDE3VzmAaT5QrwPE0xgm+7ZDUeCbTFVzQzEXBe6KmjlB0GwS2r800Yvf5DGTMeBCh3F2P+svcsv8mSQNTYGRrJDyfaAJeeVDehHZkvZY/bAvAYA6yB9WZqUs4U6e3AcMZCxEYFkB940QNpTe2mUUkgOtsdUcSySp7TAV7qxONxDwRYmVPIzXeK9PVqgUVfZ2rBV7pRe7elIcfwQCi69rz87s9IQeRE6iQ17tluMgq4u2rR3Jo7gjUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I70ImSly1pvz7oyHsYYZ7NAzSrJFABEX+9Lb74xj9Qo=;
 b=MCiVy/ppGVC9c4DH/UfIrB5oqTt3XjR++HIhJgwP31aHg5QeZMAmkjlqEJGyvVQ3srRQ8tMs2afgH2CaG+Y7w/3T1pe/crYMMFXNitcdSkbzjJI4/VdsC0NIeCKuw9B8Xm5AProCeS+AvnIT9Xfj/+IugJvtSXDc+AXCSUbA/78=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB311074.jpnprd01.prod.outlook.com
 (2603:1096:604:547::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 00:35:29 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:35:29 +0000
Message-ID: <871p7bbhdb.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 24/26] ASoC: soc-card: tidyup for_each_card_components()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 00:35:29 +0000
X-ClientProxiedBy: TYCP286CA0261.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:455::12) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS9PR01MB311074:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b5e03a8-d851-4d48-c4ba-08df5efa504b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|366016|23010399003|1800799024|22082099003|38350700014|18002099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	2FKvj2+Ko6zWxAhBuLjBW+KVN/BI71LFnntUJZmxDaf4WHNgO0GAUZ+nbxPd3I9cJW1N8I0qXMHWtNdqZ7gWtg5pbG80TI+rpI0uKMxN0sAsTYWRtjLAq2idSgIXVK5oTxyiZHxBTjghjcEsD+RFNtzE7XVSS3oTLkeCnys1LHxC7KQ+Rc46kDUY1XkCx+D4fj83CM/TXJOLwk5Hla8kdsDUERQQzRiVpHIGI6wJE2lDSPrKxQDQScq0g5HhCc0ckCPDhvfwVcv/HZZFAq93xT7QdXWRDHrx9A7XpqbMO0fBCM/qQRmEwCDdZKaD0Om+2EOf0dBsusGyyvbA/9pjPPz2g2hE+Hcz6t1SEsXO41FoSkJkwK2o2jtnba3eseQu7LctozV+fkBklquAlVBjjbFQmcA78tzG8v4iZ/6KTqFaPrvQfHuU/Jm7ag2Dew/oOHt2Ik7dsPJAnpYe2WOtybey/A6cYzbCqOF9xi9QjLDsx9MfNaY4COGps8/0hgcX9l0aivbnQXPRwGj5T+gLP2Lns9yvmlhAIePSqyzt5+HoNLoVCtsdrTgVYPewUMItyvQErDJYIosdEdDs1GuP8tItRVyQjmCWHTtumSzD4PTH5Lg8mecbFbgOPD2o8GA0KQE+ZkZejj0yZeMH9j+xebraAL3ZJB3QDDTh/GOY63VYXbMkz533/3xI8iPk8HUOELdqyV/uJ6wdiy+izBgplI2lqusyd6vbJoHmCibFZhM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(366016)(23010399003)(1800799024)(22082099003)(38350700014)(18002099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?sqIQ7Q6eINK/7qqI8JQwBAlGnGlhrqlmBYz7f678BUeuMw3z/CYjGR3iIv?=
 =?iso-8859-2?Q?4YZzNf72KHlwoT/dgeu4tDDv+3I7yVJxVWNBAHKxfR7nUo2t2+XoHBgZY+?=
 =?iso-8859-2?Q?yFsrHWx4wcTmay/g6r7JrOHVmWDAPKOy6+6Fx9EcSpNBC7QHShC2sw0HL6?=
 =?iso-8859-2?Q?U4P/HKro5OWmpHETFN5ZrSxsKBV+8cT28lzMWgiBl3011+fMHWEtBax/Yn?=
 =?iso-8859-2?Q?zk92tdTFHCJTrJRYYKv5MJotwh07FEifpx5gB6e+3SYhr02txe/rSnG6ki?=
 =?iso-8859-2?Q?XKaZoxYnV8N7lCL7bFgmUxNrAuI/JhBXMv0S7WYmQtKIMYRfTs0JJ7vNuj?=
 =?iso-8859-2?Q?v6BbjWhugfJ784cYuXUI6SaY4yLdB/OxL6H9Qqtqf+/c+1pTCjkx2Mr6ST?=
 =?iso-8859-2?Q?CTXW7aEJay7bG7lyRMsOwgOdNVBvkzyrmtEazZ+/0j0RuRERIhfNwysmaf?=
 =?iso-8859-2?Q?Ris178u+Bym2If6WI6HVIqoWcVrHyBVJ9D1RUsXJoDEIhisC+ImSQ9WnaZ?=
 =?iso-8859-2?Q?l0lUEn3mR59175OQWu1KgAdnd8XzlBSXHpPEmHb2wK5Ea5ZoiwnK6quUnf?=
 =?iso-8859-2?Q?CpVjJX+ef4xOUKPzBS8/CwjaF/1YO9+bzQqN5mIXBMwfdtUHiUAZneb3Eh?=
 =?iso-8859-2?Q?KEgc/lnMjOBt6mCzdnzEeuTGxTkvlYMm3VVSNcEsCSAhsU6Zm9fWv7K361?=
 =?iso-8859-2?Q?P04aZs0ty69P44fZJ+4sV/7WP2U99bYsg1sVs9+Oir6d2pWvD9E86Kh7OU?=
 =?iso-8859-2?Q?x+Hco/KphwkaCnnBozZ4z6l1HFsyvr8jP4A7EFT9o+fOH1FoLa8YS0yBJj?=
 =?iso-8859-2?Q?Qtm0LLR+m+CXxMAlMx+5UgTG4HAL5a2aaSbQuudy7tKatxCKbFuLN349+j?=
 =?iso-8859-2?Q?k1g1frNCEJ0DtUeEut/ic5ccAKFQIlYYSA8aEOrjP1uhg5g4Otq8zJPRQP?=
 =?iso-8859-2?Q?qhncdJzym8q8cevAl8C7jT6AWPBlLjlItpk5c5Sbu6vXgckv/fZbgzTf53?=
 =?iso-8859-2?Q?KUhBDLpDJbZVjUZNkwXSnc28hPMGk79Nm1vqrIF/g5VcBc+C3OL5SDotEG?=
 =?iso-8859-2?Q?Xgt0+YtTnrw8HZ4iTEqZ6Uhjk75Utp0kgVdve4cNkFCk0fBuLHJ4wGxfYN?=
 =?iso-8859-2?Q?p4GiXJwvifwDElPptNIYLhxJpf2ECKjZlrw0duvSe/m/tIf1OOA3zk1pzG?=
 =?iso-8859-2?Q?TuZRMMv/D1Nn7iqZ6BS6XS+KwmA/cMwHzrSA887+rd4HAayzL6EnRjCk67?=
 =?iso-8859-2?Q?PRZ5MFAM8IMv7YaASuRbZ/1XnS2o6p1e46DC1s12ZTcsM9ikgRcF/luK7n?=
 =?iso-8859-2?Q?yeOfwqBzarGNKbOttpjYyq7kwboyUuZHs5Um+MweUKbFWWI/g4pTVyGs5C?=
 =?iso-8859-2?Q?fDLpGmRk9Ls326zHumexRqjRmlQFTRDnmwhYt3zvG41kuV2XZNoW2+rdiK?=
 =?iso-8859-2?Q?/p6RW0J8opgM+uZmcuSbFp8fc0acKVu3zK1SxROCe0F6EWWUyUgn/Bv4zf?=
 =?iso-8859-2?Q?i4LISyzmcuKbdgPxNF/L4V89Vo7JtIqtWRzjpK/agua3NSgcaVw16Mh/2H?=
 =?iso-8859-2?Q?m9fS5lR0q+3LJeMPP4L5C8i9oRaQO5IdWSQDzJVvNCZYYGEOMcE0kCUlnd?=
 =?iso-8859-2?Q?hAMpilMWO/HweYAGvW7QCP33B0g14OVpIbU/XOWtwuf5E2x66uuGrnqQV7?=
 =?iso-8859-2?Q?ghzXZHLkOInvLzAvdlpJh6Dl/fMfQUx7Mf44u3MmRBX8CoagB/dtDNQU5o?=
 =?iso-8859-2?Q?BkoTpapM189Q58oudHcFg9EEDMpM4vYGYm4ZAEIiCYK0qMdx8d6gaFA3e9?=
 =?iso-8859-2?Q?QnxmsmlZnJriU9sr7/trGXjw0tjhA4sIdDPwA3Oo+lW6aAHSS1OO?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b5e03a8-d851-4d48-c4ba-08df5efa504b
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:35:29.2903
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fJPDVcPYe/i35DJawjTFjrq4Mm+Q3xY9OHYkiyAc8H7O2DW8fUFarJzmyw42qyFw0joHWqEaFZCiez3i+VTrO95dj/qukkk6bZrQbMiMjuhJp7rl4l7Dt1n3owumRgMW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB311074

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Don't use card->xxx_list_head

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 include/sound/soc-card.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 27ee7d0e38272..1c1b215643121 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -256,7 +256,9 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 	     component =3D _comp, _comp =3D snd_soc_component_from_aux_list(snd_s=
oc_component_to_aux_list(component)->next))
=20
 #define for_each_card_components(card, component)			\
-	list_for_each_entry(component, &(card)->component_list_head, component_li=
st)
+	for (component =3D snd_soc_component_from_component_list(snd_soc_card_to_=
component_list_head(card)->next); \
+	     snd_soc_component_to_component_list(component) !=3D snd_soc_card_to_=
component_list_head(card); \
+	     component =3D snd_soc_component_from_component_list(snd_soc_componen=
t_to_component_list(component)->next))
=20
 #define for_each_card_dapms(card, dapm)					\
 	list_for_each_entry(dapm, &card->dapm_list_head, dapm_list)
--=20
2.53.0

