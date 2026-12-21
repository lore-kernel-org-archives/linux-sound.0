Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813283;
	b=r2dG8IniSBbRQAl/g4bkZgGGhzAMIPM+0oTHHh7BEq6ABtaDuWlX+dzcS8DyfpttN76D
	 wuGqYXbhiJ8FpLM2OjbkgKl3YPk1lV5IMW9hM6Bkz5xwHF2uD65cD5XpvQXmV5ZQ8E69S
	 oeUNgpCRYsVmj91khsjN2f/7DzGHLwN0/Ee7hEmYRXINYOxbEwZNGwvy0CgAf+ymrK66z
	 /DLaeAhCZiW+4KQ9/vBZeoSlIvt7TrjldRjzbS2iIT1Sl6k5vZ+4XXts3iycvevIljDbS
	 3WQIIGUS2wmlmaMoL773eEknbIhr3ppL9tgrW0c9oTgXxZP4HZp9IbyO/xFTv+nsSdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813283;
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
	bh=p5dciV4lSmzG83daqDx8Qv8Krydc3dEfC+Lkpkgq0QQ=;
	b=jsc/KQig/qYXf13s3yoRt35AIbQsKje0vStN1kAhnWreIJJeM//UZ+Rzu6k6GRdbMHCq
	 qHp2xKSfxp4u7VCTk2ED48+2w6HcqCV+odMplpV/pMXynZVBCK9QD1IDk9BFwM79OpNTs
	 2JPUkP/0IqWdtoISzOITQHUUe4DepXB4W1Wjv7W0aiTiEFUnTHwfYc8hg5Y9I2brdBO1/
	 zp4bXFGYzJ00Yg84JREduV1eINxELzIHkbUwOrKC0r2YlwaD/hORZ8GTFOPhEVt6nVa08
	 BTMTa+gGP2ARRJslw+CHWLtJUxAz+ZXKQBYRLGcZ2oz+aC5es0jCSVlsruHvS2ogk6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=pXBAkz1r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.29
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010029.outbound.protection.outlook.com [52.101.229.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB959606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB959606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=pXBAkz1r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OzrmTgP0Csj3AQYTzNtrFoBIArT0/fETJd0dhYfbRPN8tOCL+LcvcJpurpu6xrHhloNr4NarIdlZlhep9l0RUMLl8PUTbIadpWgfHJ7mU27/Wh36Iu1ODoaYe7WJl8pZdmFRa5hduxxpvFqwYvLtMGMOsTkQQrP4Fbc/G73nV2shjGgEVL/hIOi40H40Rxw1SEvkQu9PlQDIcTDKn1eisfEn+yMRC4wE77nWaIk6wrnRcLxdp7bBbwudWsE7b0mnIKLPDk+pC1ptJcFnzBxFENapqNLdi11nX3wI2iCXBY39f48DIw0Nq28wOHXz6sDTirjIwk2K9hFEw/BQ2dBwlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p5dciV4lSmzG83daqDx8Qv8Krydc3dEfC+Lkpkgq0QQ=;
 b=OCy4QF4H8CXVpXILGRpJRLrp83TABuj8BowkPtUMIe5ysYTyb/lNzyvPonDApBsFUNlKP3aEbYXHTqMiqFo3M3dpwxuq8vvX2fzL/EwqJEdwuDhuq7vQUWKvN4S1ssLJ/jXbDMDtrOJfF0II2JE4aGtZ1INVPX01NYvQ2LhD/ZmWF75z2098TQs6UEeu5hKMtVcrAMvIC7mnJdykzmVvSpA3KZ9oV6P04YNXs7KgCGrkUO5UTB7bBbYownMwudrU+c175+eGy6BATp/QRjLl90no/LdhLkYOBDw7YqkioEjk3+p27+N4AQFNbk/Xy0vCFslZihzXLBN6EIU5jqgYxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p5dciV4lSmzG83daqDx8Qv8Krydc3dEfC+Lkpkgq0QQ=;
 b=pXBAkz1rNNMQgjyXBL+mZCr2W2rFFwQufAMfRXbLLLSGGP2QAfIUUqfm24R/OWkzv2PYq0dptWgmHMJGU22eXPmG+tVUsy3EUbW+LII5uwvuUs6Vp1qeKVPm5AcGv+llfnKfYeKqrpbkFj/h5g2ihUImACZ5NHFaE18NWtDo+Fc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYWPR01MB9678.jpnprd01.prod.outlook.com
 (2603:1096:400:230::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:34:40 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:38 +0000
Message-ID: <87jyl3bhep.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 11/26] ASoC: soc-card: add struct snd_soc_card_driver
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:34:38 +0000
X-ClientProxiedBy: TY4P301CA0059.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36a::12) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 32f37730-7cff-4c02-7b73-08df5efa322e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|6133799003|38350700014|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	COoThDzomSRP1ughFIQYIr7wZIJsOe3yiKDK1iJovKJFf8EXxoPhlAvkOuHwjUXJmpKZgw3zgdzYysONkmdBG6z76lUMKcqBwiQzHRzhYctpxG5auupne0O9SKYPpigJtZ7D4tt6E0gyFelykiwZ/OQkZD4i5b9yjajfbiR/68H7KIZ2mTmChM68Fpk8Ha9SA+elZkodb3UguLOlTKBM1KY9EcNXPnYmLXtzMioNNXY4heCAJQm+D+73s+6xMaN3Zdqgexhemh4dZuYWDGSmaVntPDkzLs4PPYD4si4nQo7sGuU3nvVahjxB0Z9ZyW+SfYE0qocxEEYGi+JQEFpPwTGjNPWejnLc3krKqTMVsWVtroEvBYNUyaiN1vKa/DqA/Uc61LUV8L/D1+tfJG2tJGLTsSIgtpDiLHSHYIaTR5BcIqfWERjlW+bl5b8/4KiURB5mgEXjPSsOgU6bDf1QJe3pycRMdEoRGDiO3xlXhmO7aHBpi1dflJYVGlIlBByNGKqHaL6RjdwLy4LoMkybLcNHequ8GsOQcYgT8ZFXFb/pHyN0o/wa649mcqzEBBWcuYoyipwdBqMKookzlee5o7U+3FUACUaMhwoujzYeZMvtEP7sExoGGT1W8B2QH2h78vDSRTeKnxyJBvMarmtgV0KSvNPEC3218CdBIbXtZr46SRMioW+hab2teSHsVsMq6453rdeoxV/BsfKDSncewBtw2o/t8jwGjPCuIyRR+yg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(6133799003)(38350700014)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Mjna3OZ62WzuXcZOwF8Zm3AdjVoNijALFrpLY3NCbEdTKi60m3z4xgT1Nfni?=
 =?us-ascii?Q?KQ2GvvyYFqJoDK24GvmPVho/VXRYd/a7vrKiGMWzieR249I4jlTWBc3NOEMo?=
 =?us-ascii?Q?iJOe8nxQI0KJN33A7erVcg9YSwsDjk0J2s8Hd82DZUnE5XFdqEs0rMvQNxZH?=
 =?us-ascii?Q?r1utgjlJiVxdWsvQT+Gw3mp+bJeb14YbBpL1mlroXMDyl6yu9jFcMq925SH4?=
 =?us-ascii?Q?hXoj52FvB2jLxQ+UwtVm+Dzi2Sv3Y37wi+5q/NeMNJN+QvEg3iSGTtlVuWIS?=
 =?us-ascii?Q?JQLAxHX9+l2dF+vG4VDrGfitoPmhbhFzRA/m1dkPQYHRp/yvSxYlt4VJQ0wY?=
 =?us-ascii?Q?VY9CmB8n/3GyswykZlMATkjBg/DOQ8lH7VDj6e0DY8r1+dI6/aC3e/9lEM2y?=
 =?us-ascii?Q?EyUauknolhCTzC9Ur4EQNt5sqyX5M2YyKigSosz9gD0YgIKOAJnd1x9WmWgu?=
 =?us-ascii?Q?dQpLKEPQKs8yhjAnzS44gcE19/EkEvKMtZJl1Cm4/t35cFlk75+DLcmxkhEg?=
 =?us-ascii?Q?zCOjFxNBbSZ+T8Q7BB5cp+YnWbG5c90KrrowatJb8qiVTJcw7rnUrKKmvQfO?=
 =?us-ascii?Q?rX35vhu8rz0E8VI0oFaYe77FVmdOUw4QHXw1MnI8mPkrFUh4gpJVFZ6z2yqA?=
 =?us-ascii?Q?une2GUni6fmVJrBVIyjbxrCVqWi5IAFfPqExF0jRRzxLZtoOcRJBOeUU+dj5?=
 =?us-ascii?Q?KGs8W29eCxQud5h5eshFU0BWlb51K/xmCPfxW3tUpaRqOdRS0p9/pY9I6svI?=
 =?us-ascii?Q?JqiHhJisF2O0WwXJh4w4Pd7cicN2qXjaWciewpOOvToSEvSlIPvt7DFgkrrs?=
 =?us-ascii?Q?5IznSKhjQcuz+wXANGKg/EN0lvkFyuOlPF/qjEkZ0d3Mv5g/0HqwfEJu337n?=
 =?us-ascii?Q?a/w2hixt/BmlcTiWhw9vHhYByhfLxe+TTbOA9fJm+jkDOJJS63eAA8KpQR3n?=
 =?us-ascii?Q?dYUW8UNWvgb/vWBjK9FpQuBNQnIGG3fKmcGfFi3Sn0cYfcDVt0jZJYk+/fgt?=
 =?us-ascii?Q?lEqvsSfKb+EOig/M5Ygw88rddzaFqenmrrlByeeUi2fcLos9zS0m3TMp8gR9?=
 =?us-ascii?Q?N3iSS8GSRTLfo1ze5ifdToeQBD7Z6MO2owf5x164SSkmbNxUjLJik28EsytI?=
 =?us-ascii?Q?pqGm3+QWvsDvhyRrzO+/uI3bS5zWmjHy7rklyVsV4wVdZibFLB3XN3l5htLI?=
 =?us-ascii?Q?I1Ebztlndg4Kk3SjkbRcZ3UB2V39s2csIBMko1Mjp0SW2lqSTnZE3VlLnUZn?=
 =?us-ascii?Q?oy1fL8UVKkTzbwZRL75zZDJiky47djz2Vdlf1JAvP5mNMR8QfIrbqiv566ZE?=
 =?us-ascii?Q?nbSSf+2bV8Yi+YHeOdhzudy7hyFxLk1QoHDZA9Gr7sWGB1oBwMxHafo8J/ON?=
 =?us-ascii?Q?NLVLH05AQ6MK/EiSgJ7gqAch3Q9fUmLq8eHpexLm0cqQ54B0CwdZ4b1VFTGy?=
 =?us-ascii?Q?5/8HsnvnGLeqEB3v7iUZDt/p1z8KY/n2NsKurzg7sxmEpq1IzagduZU93Qb7?=
 =?us-ascii?Q?0j1MERvf1bmNxkeDAOBoA48vjMNWEhemDi3TLpfwh4uVA3D9FvoJPf5OyU54?=
 =?us-ascii?Q?ZpGl5/EL2aAtv592rIGpXDZDxYmDikgcDtqeXx2a1O+xk6DkvSK51OdtxcF/?=
 =?us-ascii?Q?rpRDWQ1XvCKJe0jdC2e3xn945rFw4jEq+s9rsXH4wn7G2G4DI/2zdYkM1sLy?=
 =?us-ascii?Q?injHzbyVhJei7M2hl0dIC8iRuUV61rlhK9erSjktLjrH8sHJ/LWTfGJwnxTV?=
 =?us-ascii?Q?h+FmfEJDhUFQpCWcIYDlGQlQl4Ze7ET5emrnAedzv5OkDZihEcv/?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 32f37730-7cff-4c02-7b73-08df5efa322e
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:38.7406
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FYBVQ3lGKT6MwSLPw5c973DtFHapeHpFo5VPIPs+jmTCLs4Lrv4bSEcIQXma442zTVRGQgVEmtlWnfcVElv+qwwpczHc+dChP/LYdykf9tSKb++4NdezEzSUFeXzTtBN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9678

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
index 2452ff9dc194f..4366781a97c9a 100644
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

