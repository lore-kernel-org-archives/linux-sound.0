Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813327;
	b=RrDUlq3T909Zkxfi9SL9PCz0k73uC5e223HJJq0Hr8CwK+p1ARYd81pqUFajKuDFxV4H
	 9lZmeq9/0c8w6JbUNNDHs6imAZsqfKZrkSwuBEboVYKertV+uXHOWJ3XX5fGdRQh3i8cP
	 CSJy89Inbenr87711VsTQoySEXWdnPy1gg84soTZZQrfGwTGa4j1s6RGvSZqJIetwxtRC
	 QPqRK0BGhGzz7HayfFzgqGg3HtFOq1Go6bjOn5EVhiFsGl3kxi6mdVYx1U7vnxn8Hvv7M
	 DziRJa9PIguFbBxV4mFe/aoT576KQTsBpn8PvQNaaxcZcN1KWflC1SeD5h2+32+qM/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813327;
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
	bh=mSi8w+v3s1XiHfjRtAG2jTjxtGrt21aG5h/juoWpYV0=;
	b=kyhtLsDtQFxtQKX8esSYhUkjjTkya6r4PbCRRE9T2OgJMK2W0M45auSEY/52J3tTBJmg
	 UwyhQ9gZcHLC9pRUDMHJOGWYKfQ4XpQXKXELkomUEYG2cQM1zfLPfFtM4bOPS9EZqnTu5
	 NYwWo8bdzg5VWmVOJvnI2tQC5QbdS4LRjdwOUYk16wF5+XU4ugB+vG7wDSuARxmquSazl
	 pUXl+fVQ72Ejq9uVO6EipURP7lFoITUD49/623Gy8mI56zcI+scYJ/uSrFbdus2yBZrT1
	 iHpArBvYoGl5DXlZlG9iOIsoITxGylvpspz+oZPy/dbnr88rlWcBrozcLdeba0w4EFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=H0uxnDWC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.17
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010017.outbound.protection.outlook.com [52.101.228.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E17606C1E5
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E17606C1E5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=H0uxnDWC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F2ibflpaOwnT4Vgv0QSBDZq3UD9wiDv6+RS8PjmTrkEOijv1pvUQkU8PGmdZcA6dKP3SltGaAEjh/HHmZjuyJ2sdm+EHO3bWx5c91+0pteupdCkPWRdPDjnO2ZmacFnv5qVbYD1YHpJ99Gxn2FU5YobtvWXgIgXZRaaAxCyPGb7FZpRY4unWRvX/xDSOrOnqbh1mXdsPgFB4u+UAd/rroYGWMrKlfszgFSzJxz2IVMXYWBmikkwf7hTn6NSIjkHSZbUETZIpD92meOr1ym95t6X6RWIJNV5xbGtIwrpvoohfCp2ountD/Y+tm+XBTrfEd0RGqFb69w+4MDYj7vzThg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mSi8w+v3s1XiHfjRtAG2jTjxtGrt21aG5h/juoWpYV0=;
 b=VZ2gHrlIMOipr7004GTjYT7g5DqccrxZJcpWaNfilfUY+RJ4XP+0skesz1jvxx8KA56FC5eIwTPvnKzrnl2lM1UYH2x2CRx3rhJpkLxPNaMlzgVXWTNZptAkjlwcAvBbn6s06RH36dtNkWbaZGYusSpL7uiuWeLJ5rV0MuUCwK8jQuHKt5Q1oflN70oeAASZrlM8USWlyEy71TULB8bcvqdykl69iM/xZ3UnpPZN9hVvtL0Tz7Yx3x0RR+kQj8aSZGUp9XaRf7VOUxbkuGZQcDuO0Bl5M8RBaZfJ5SfCEmzvclcsoM/uI22OrAgPy46lwN1lh/zpkmJy2LHUnqr0kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mSi8w+v3s1XiHfjRtAG2jTjxtGrt21aG5h/juoWpYV0=;
 b=H0uxnDWC4PZsdpOL3hKZWgSk6XI4r1d43h8O+AO+JfpBLQGCvh+dfjT+yKRbWR5jJWH4DuAKEGxKwYCRj6XcHPFxrY8QGTe9LJD4NKRrqr8EWFFnZf+1P3sp/SmfOjUl4sKbIWyFQHfDqrVbxnxW97ei4UCaqVc600To34JHtjs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB311074.jpnprd01.prod.outlook.com
 (2603:1096:604:547::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 00:35:24 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:35:24 +0000
Message-ID: <8733rrbhdf.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 23/26] ASoC: soc-card: tidyup for_each_card_auxs()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 00:35:24 +0000
X-ClientProxiedBy: TYCP286CA0268.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:455::13) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 289f191c-f587-407b-6d69-08df5efa4d80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|366016|23010399003|1800799024|22082099003|38350700014|18002099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	n5wGhPtS1r2jo4pFdxHVeQVrfgX8WCA3eQr3Tyrr6q6Rbz8mZQuetsyq2k3EMkZgPbsDcyqEQ99dIZh5MDIT615PcoLxa704VcUS7jKzd6ZuNSj+HkxUDkBZzjr1q2pUofWB3zT4CvHWBeOCCSUvvpFEWw5AhjQcHuk8o3AF3kOQeoFX5ci8odx8U3Z2M5GLXD6v2hL7yldugVR4c3XSk3lUa7AaQZbXudlGa/qG8Yc4hFoG2zKjxamnRHkJEu7KJPXFEIBfE7C1gC/ZQSbMAJzVcuzHuMaQGEZ7mV1TT9dIycQIaZ/SvOc6r7igDzpn5G1KOBWBU5/L0jdbWihs7Wrr9Bpztx0R7HQVJOYVZs2nLoh8F/pMtvUCC2fB9Cy3TLHdks+OZklMhFrh98ojraLrROT1+CW9irfMwTUD7+gSJ0ZtafsfxdBUac9mDZPC1ScRw2jWsmIL+YFPbpRmpGS96WwAFRrvPmnjOsg9ikp/UVVNiOCWQAPNiJ+kvPKCLmDEqB1ig8mCNb2FsNyTZyls444Hzb7v1RuBTXqxy1GPrpsaB08JgbEuDZI5U112MQjpom5NL/A9iae/idUD0XTqVZdXmmqknqBjqaXAR428F8RoUh9ZBBcjwXuq1DCRoj/FYsBIr3aFehJ4jA+PL6nX3z7+XDuVBgc6BRPewvwclp3leA1Wu8Bhi6oMKeFrTcbiS9oxVk5nVBEOciXmBhlRnKxnFhuUbD2NLqIf9Rg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(366016)(23010399003)(1800799024)(22082099003)(38350700014)(18002099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?Fn6gQoR8bGz9YOveXJpgnSjWNL3npcxJ3nZXa5lfw0/G/lFgCXfdoRUf0O?=
 =?iso-8859-2?Q?U78am8D50evxvPBrMRdTijxa3WHClk8RYhJbulSG4U5N0OixbdRPBh4RHJ?=
 =?iso-8859-2?Q?L6CmgJtiJPUDV9EQtELd7Y2XAuoX0Sk15EjkPUX1xUKpsLssXmr73q5VQV?=
 =?iso-8859-2?Q?L18WBXzgF++HgzmRVCPXyAEhwgC+0EuZa2zn744LVkYOYI5WTb8ouXcLe6?=
 =?iso-8859-2?Q?/AK0QCIrWpvUzMG+s/ORQiZKGmHGpnhryn4ZZRkxd6FxfXfvifON3ty6Zc?=
 =?iso-8859-2?Q?DtkRS1MSWtmKHhIDWjUInh+ykhpLb50flBma6v1Y2UG5/gPYNFgSMauX2Q?=
 =?iso-8859-2?Q?EjaPSagQlVObBM2myiVNJb/AFdi+tvPoYgOo277MLBeNL10ipGE5m3VO5u?=
 =?iso-8859-2?Q?nW9EceQwPSHJoRNlye14AjZm4y0jS2nZ8D2GjGmTWaXQOAAw7i6yNFbcnw?=
 =?iso-8859-2?Q?ykNLgxcz8Uki1pRO0E5bRQ77e2sDuA8/XmGON5deU96FKWLwaOIUIVdmug?=
 =?iso-8859-2?Q?qkX3xT6Rmglg+xUYy4k38f6FFSMdoi1TIcKcxELDczKp9hq9kyhcofMDYU?=
 =?iso-8859-2?Q?pFRzBRtvVsdMn57zbXfHNfdf8W7yTn2QCcKkC7AucfOQ49AJQn4zZZ8VdD?=
 =?iso-8859-2?Q?g7I1wk0Zr/dyQDF6M+utHtsY5K2zOgz1iPCeBu0vnQqzyU0C9lKFU+AQZE?=
 =?iso-8859-2?Q?7wHIVok+zkGxLnmm4vbPzYb51koshGEWP59sYtg5lRjHHxlKtDSu4ruHvV?=
 =?iso-8859-2?Q?HxEDkkHRz8Fv0stLhNzIq0IHHBzGXe8HV/b99nc88C7ommBIILhBcffqoM?=
 =?iso-8859-2?Q?xZuRFe2fTXVVbV2iubCKX3YdfcSL8V7z0odlLwwhMvU1sTwYeIIwjVBzfq?=
 =?iso-8859-2?Q?nySjUYNYL6paWkrEEF9FPjwszW4X/sRsCkjWwQDsBUByaiZOsVGuXiYown?=
 =?iso-8859-2?Q?X+SC6i4RpSe7yGBRbFtEY7zdfwSD0XhNYM5IBKW74TSTqTO4kM8y6wuXjc?=
 =?iso-8859-2?Q?i1wo7pWazJNDiNG425w/alcMqdH+5+FgswIZpQnqwvxxgGjWpZpZy06Wmj?=
 =?iso-8859-2?Q?stp0ofTdXh3PXSYWXIJTae/jBgdVk0nygw09m3AfoI+IWe+e5oBVWiwYmn?=
 =?iso-8859-2?Q?CIhJs5bC4uh++yo4nSx+U6cwjBQjNpLFEto+M9z9rxWf31waLOiEhbe0yO?=
 =?iso-8859-2?Q?zEvJvYrov4y4rLOVGdHKS+bEzq4LRA+odt+DVu8GPOQdh43nlw8GXDu6Tb?=
 =?iso-8859-2?Q?Iq6qNadSBYQTO2ZDOLE6pYugiO/WQDvQ8FZpH2f2eeYj63k1U4Tto+WVW9?=
 =?iso-8859-2?Q?VS2N9jTPjChEsDJghDeOxL/W2ALzVVmbGHflT7NGaD0dh5E67+aiaEkPQn?=
 =?iso-8859-2?Q?7OqLI4yNU870qddGTSQEdR1wBdlYannRz2wInqI8OQOLkgkYeR139tk75i?=
 =?iso-8859-2?Q?8+8P8/nVAWILwt/tNRmHa6QmGBrDZIrG4lDPyFVFBDIwOaomIF+ix7jC3m?=
 =?iso-8859-2?Q?qoj0r5ciKEfQpXpP0OXEmutUXO9FNznpwLCa9ClghgEUqGWLP6p4++ZDcw?=
 =?iso-8859-2?Q?z4pr44t56v3eTULHAYLUqwGf7HUhFK9A/bUvUpLZm5F1+FPJh+aq2La8Ab?=
 =?iso-8859-2?Q?bqk7cfKpSs3OJwTMS8BWfNG7p2l7WVLgC5mTRfiDeXnCUk+f7DfYYcM8Uu?=
 =?iso-8859-2?Q?u6mv3H22JzZuQ3Zp/w9bMXuW22fv7F+iBZcVxRAv6UrONjH/oxMtB29Dow?=
 =?iso-8859-2?Q?TGssBggaN14q2hsnZ9TgTwGbffJ3Zy8Nck0yjLHX0vmyt01dT5vLZnoqOR?=
 =?iso-8859-2?Q?/jnjA9avUJ2C6Pxk0VYtXbkwVD9khNaImxro/a0DZp1hILYTZhwV?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 289f191c-f587-407b-6d69-08df5efa4d80
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:35:24.5897
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3nipMPiKcnh56X8d/jlbZe9R/1yOXwFex2t1t4QExep3OZ/fzH8dIqZ1ETnIiMdhgNDdnCaH3YdM2FhJB14lkaI7NEX7aV/xOBZWDJx/pY+pFz8WdW1+rQLrVil8Xlox
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB311074

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Don't use card->xxx_list_head

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 include/sound/soc-card.h | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 21acb1ee06887..27ee7d0e38272 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -246,10 +246,14 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 	list_for_each_entry_safe(rtd, _rtd, snd_soc_card_to_rtd_list_head(card), =
rtd_list)
=20
 #define for_each_card_auxs(card, component)				\
-	list_for_each_entry(component, &card->aux_list_head, aux_list)
+	for (component =3D snd_soc_component_from_aux_list(snd_soc_card_to_aux_li=
st_head(card)->next); \
+	     snd_soc_component_to_aux_list(component) !=3D snd_soc_card_to_aux_li=
st_head(card); \
+	     component =3D snd_soc_component_from_aux_list(snd_soc_component_to_a=
ux_list(component)->next))
 #define for_each_card_auxs_safe(card, component, _comp)			\
-	list_for_each_entry_safe(component, _comp,			\
-				 &card->aux_list_head, aux_list)
+	for (component =3D snd_soc_component_from_aux_list(snd_soc_card_to_aux_li=
st_head(card)->next), \
+	     _comp =3D snd_soc_component_from_aux_list(snd_soc_component_to_aux_l=
ist(component)->next); \
+	     snd_soc_component_to_aux_list(component) !=3D snd_soc_card_to_aux_li=
st_head(card); \
+	     component =3D _comp, _comp =3D snd_soc_component_from_aux_list(snd_s=
oc_component_to_aux_list(component)->next))
=20
 #define for_each_card_components(card, component)			\
 	list_for_each_entry(component, &(card)->component_list_head, component_li=
st)
--=20
2.53.0

