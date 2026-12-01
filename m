Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092242;
	b=ofAROkoPjnnbfu9nI7snKZL/WcVy0bu1aXDXQGdKea+ny1/Y4nO3AihmgjuH+NoRrRkv
	 w/8mmiht3QSGy1Ld/Rvw1DjB8TPbpGgFQwsF6AmmVAIt8gPogUWCPVLyN6963Cvifo4rH
	 D0kGu/hg7Bnhjxd2VKyB4CdA9gtuFRlZjwb7vUPWvL6SiEhlnZSMgmZdq64bOTIwtamJs
	 bhlWXHyximIu9QRtQ3wwdgmaj6sjCIFWOHkS1CTB3GK9vVgZw8P6GEZ4MIjn52KREeTtm
	 49494KzkBOMsPZfHij0GQz6cAzZT/SJw38op7wC3JOujMLpr8xK1PC/+aFEdmAQJFxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092242;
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
	bh=4Sm2pg8gkCxMcBikFGYjgv16PJORVOBAvp6QNPuA9T0=;
	b=JwQPQ+/5KNwJwBwuHcIH1OuEGKiV619Pt0ki3NL7cwyjuOH01+Hp86yHgvLiwME6iOl/
	 uq5XJrMe2j80ZSBd2JhZvNL5j0QgRUgP7sIpg5TkGZU9XThs7MkeoHydB7/cpL282WjP5
	 oBEBCIpAgR1RbPaG9ON9pq6vF5ed5KdLY32qJw7jsF40o3eOSOOqfWzBR401bm4JQY1qq
	 xEbBUsA9nutoZvTlslDFLyd1C1qLokseDYhCgOukj6ZAyrGlnb2AJoxJbeVmcaDz2LYx0
	 ty7Q6VdBo//nhDc4qeBkiengx01iEqGaVjG6VCZBhn7kJU04JiEVFAm/YgQ2+HSYQ5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YOYJeXZg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.41
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010041.outbound.protection.outlook.com [52.101.229.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733C5606A329
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733C5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YOYJeXZg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fo4Da1onPwNeP2jxn9u/KzeKB41hfJ9sfb2Zv9VIDke0x9YfV/eat+29OZCEzfHd6d1j0/BtWqrrkMwi8g8+B2LqIjj1MSFZwmdAggxbwPbQo4oDUr0Vam1zd9qSqY/c2dcntCrv9+RZEn7s3KdYZNlN9w/aoOHMbAOU99bhIH3N+s+ydw5jx+lI5N9hZK/z4bsFm94hy2OZGODfClMZeEvdUUMte4N+8CA/I6BsPqax3SkmCp0gI7TLRmhIbfFiXZCJ8R+H7Ju6V8V5TVboDYoRJDNcxVorGwfttp/a2LXYq7871CgPLorb4ppbyBVrZoW+vBjNytQW+lN+DSUv7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Sm2pg8gkCxMcBikFGYjgv16PJORVOBAvp6QNPuA9T0=;
 b=Btd9XX72D8fLjvgbFOqXerOz8bI9Y1rwRCIV3MR+Z4HwFqmGSKVdkwcXdpt2QBpFuQ+bFRJEwxOwp454hmq3ZwkiYMPR+TZNpD7FNxsTzcdZw+YXeOiJoKLQhMVcEt8tSdj+O26B5hjoT8EXu0ox5yV2xRoCZB8sGX1x90pOkUInf+Mt1iJpsPIxSrjcTdUSaTS9QxEwxmeZ5MiKkFvSqQpozo8MQ/F5dDwZX3uWNujCV4u5sn2A7d6VxsCWo/Vh6gBDNU3ykGfEuVyGuSQsa0wXbkegb/Ece9HiihQLSEMiS5EwavQkZaATv0V4lmxO6lEYa2E1dvsWbj+0+r0pNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4Sm2pg8gkCxMcBikFGYjgv16PJORVOBAvp6QNPuA9T0=;
 b=YOYJeXZgc4JdsUbePfAy7paNdatzqJm84p+ZWUdM90/zAP1omD4bU5pOsU9E0vdfk0EAnfNETCi9kEuaRedTt3CAxk9sUbz3e9oCe8bpX8sZXJJ/3ZKr18DRsbGN2k4ey9PDQI0SOypdMcDfvCG928sw1LHcp8D+Wh9R8DeDxR4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OSOPR01MB899393.jpnprd01.prod.outlook.com
 (2603:1096:604:519::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:30:40 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:30:40 +0000
Message-ID: <87ld69pwa7.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 04/11] ASoC: soc-component: rename card_list to component_list
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
References: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 02:30:40 +0000
X-ClientProxiedBy: TYCP286CA0188.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:382::17) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OSOPR01MB899393:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a8f4d61-e31b-42af-2c3a-08df4f53179c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|366016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	qkzxGVLucVhpkZc+yHZg+yc2/5e5DBrxzHnVmtmVoksg3hst8i9+fTnybR7da4dUUYBJWmB3xmzqEX+Ic+cYXtVgrth22cIJaQFsXHIEXzqC6YEJ+boTifv4b71rbCAyi16b5vQsDodFOf81dQi1wEbDzu2FfA5eItC+7ieXl55Od4EGzusk1m/N+Y1gI7j70/BEZ+Nv1mj1jKwtfCEA0fdwq18rwKhkTvvPv/nrhLHc/Sgs1c3QyRo9Cl95NQJsH9PhAYE/Z/nXmoP1N1K3PAVsYMNez5awOyrQkNBm5iZJCxLnCL10Zo40U/RM67ZaHYr0qhTpgna0FMpezSUjQ9ko151wzsWSqRh9x4yBnNxN2tFb16mOpolSGeb+bo3be4VlvtmR6EsSSHNw+ww7cVE7YpzOZHbcEOlI0pfqRpvyc6zaKpa//gkigajhiXiogw9vMrYWtsLG60vl9kmaBJ3BVJD5ZycPhzZ+g5IR6VDM3VyibHI647aKgViiuwkadHskdLStcbzhTN9vGfhuZL7pT6VprmwuRVnaSz/34ic4YmBgUVqbNVM2/TfKEs98RgIWE3j7wC7g3tUYg8/ZF4jH/veTVDem6JFvYSpgIv8+0A3+oFbt7V3PngSt0BSERpkQMrGhskLFxAcXwLymEAVXoop7VDqzSK6xcIgVXdVWR/BSXGi4gGFj7FXw6vnUCzf1ksTWU7STAYcvZDmW6ByugdYl2Q/obnpkJfQ27QU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?ynguZEx9EgGg9nxGT52T9t4pn9204LGZPDJujyTx/gyegm5QaK5zg04GQT?=
 =?iso-8859-2?Q?lrles2aiCIYufNkVyZMuD6Je0xfneFvVejtmdMBFFG7aWZCyjXYvWRD8RE?=
 =?iso-8859-2?Q?Xmxlaf+0opblWvcs9+eX8fnbK1W3JdPvy9UC1H2l1nMG5cJ3DGj+f39Ywa?=
 =?iso-8859-2?Q?V0BxGS3gs8/rI9Qk2NvzA7ghnSsCVXzXc2ieFOSGZ/iH9h2HFxZJPWqJtV?=
 =?iso-8859-2?Q?UEKqkDRZXlSVHhGA1PgKa1oYbqaK9E4PVLRoLU81xhXqNFNY0GYGH2Ph2O?=
 =?iso-8859-2?Q?sYZH8I1le4aQKnBBEsBcqPavnX2NXKUVjmS1eTsH9vye04ifAUqkE2x5Js?=
 =?iso-8859-2?Q?jWoJX93XjFVEmQU/m06VW6xinDCC1/QYLSJuSNmlp/2jpU5fqNRsENvc6J?=
 =?iso-8859-2?Q?P/ob2jDUXfMKVHtJGfKkSTXUAk35HjBTHxvtK9/fpZulI7lxRHuX0XEt+x?=
 =?iso-8859-2?Q?3LW3S3Wwk5WSd4ojES6Y4gZGsLurbCTGlr5ofmHG1r+XhTTgoGXzhNusMj?=
 =?iso-8859-2?Q?0zN4/DHJSEM6z/SEXN5/1R25UAce9QT34J+AAvCTFRusHZg+DH9oYqlJGf?=
 =?iso-8859-2?Q?7WRMgtU9p0P8/bRArFBi3OZf50cw67TsXqPP4GGnBXR77FmBUcbZ9uNO89?=
 =?iso-8859-2?Q?JmYCsMU54kkzA8u0A8qhvauHa0sBsIifkRBMw+m4FbnhIabqP+Vj+P5d5e?=
 =?iso-8859-2?Q?HUtt44kzD1P5mbenz6UgM+ATm5M6ceGmxnVSDdTT57CDDm0/uRv5p8jP4R?=
 =?iso-8859-2?Q?bgYLuEMijPkvMs2MtRsr9TRkoKEACIVoVPIeowBFxVuGQCf7rcX3e9Aw2T?=
 =?iso-8859-2?Q?sd3fipXv6LAnYo2H+6vq1P146hnSE4RSzQ5gO5MFRW9V4JYShI8pgLSKhx?=
 =?iso-8859-2?Q?0MzsFnDeba74xixLCNSdH0vFpJjdFtrbOe/Zg75TFDEJ0y8zPLGpaRVRiy?=
 =?iso-8859-2?Q?W1cDK433G1wLJ6cpUeHNXdXnlXUajzIIV62VUUor3EbafPf7ZoVBbaD68T?=
 =?iso-8859-2?Q?mk52+wRgLD/gH8fC5le12Wju+B9koPFmEqZ4XCmqrNVXC+gYolrLcE0t/0?=
 =?iso-8859-2?Q?OmsqyA/Y1U0YlyvcgBoRFXrF4dflBG2I7U+3wy5hKpOz6lXqWJpyPUwLmm?=
 =?iso-8859-2?Q?H4N7lUhBs4nTd4ZNpdV6WS2Z75dH2xjlFt5k8svuUABxC8Yt+eDXbxZxg1?=
 =?iso-8859-2?Q?MLu3sKIabeZe9xU76SQYlao0hHxBt12HEqEb5s5y6gfprGt9rYWEyltx3m?=
 =?iso-8859-2?Q?sB1sKNcxgxlhVV8rXAtIb/Xot8NaWuzxLx8gGbiGwHqD9isb0tvQMYG4EN?=
 =?iso-8859-2?Q?vxzG5kGFyfwnptVCMTxPAxRXkgF9buUh86RKEjKEucNy73sVEfviB2If5a?=
 =?iso-8859-2?Q?dwSbYjVyoO1+xJG0WPGjUHzPAsBWdOxFXhpWewyT2uzhz0D8j7NO/vrHlH?=
 =?iso-8859-2?Q?omFp/82ZqPEb2RkEHiI5k5tB7MFnUF0VfAEUUfiYRCz1okBz3qPyuOokf+?=
 =?iso-8859-2?Q?WGpxX6xvqIe96KCxZ7o2meXyCFUeUn3O+50sT4p9d0c9WuZmK6T4w8Ruhn?=
 =?iso-8859-2?Q?VYWoBeJ0h+adtsQx2CvuJCR3JKje/hxGUpGKRA1o2i2dtWdfNsfVCikQl4?=
 =?iso-8859-2?Q?VB/N5p/31CuFuMLYaRuGqYh+Tlhwleh/gz6mZuJ9XxjySExvFq45/ebwG7?=
 =?iso-8859-2?Q?7JPogeChyDUh+OcEzLDTPFNlEFwo4BijvHctCmhBbWU+YVcHfzVN9PIUjc?=
 =?iso-8859-2?Q?NmVPWPqrJ7oB3m75Kf5+06Y8RBRV0aED06/FfaMQyiHkAoxeewn76I6A/s?=
 =?iso-8859-2?Q?5AEeCg0rjYsYYC5LcQLoNOJG/37M3DG8qYakjImi/nR3XD7x0IrP?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a8f4d61-e31b-42af-2c3a-08df4f53179c
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:30:40.7609
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ufjcr9eh4y7xrnE31//EZNIY2QFy7MtDAX9D7jBQ8cg0naxWqEsDGqsvBzFY0V5DPAhXkWGMNYng2o/Gt7QAkamMNUK3qUc3zFcTNcJLWm4y1uIsO6lzLaBrRhoRtlOE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB899393

Current Component is using "card_list" to connecting to "component_dev_list=
".
But it is for Card connected Component list.

It is unclear and confusable naming. Let's rename it as
"component_list" and "component_list_head".

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 include/sound/soc-component.h | 2 +-
 include/sound/soc.h           | 4 ++--
 sound/soc/soc-component.c     | 6 +++---
 sound/soc/soc-core.c          | 2 +-
 4 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/sound/soc-component.h b/include/sound/soc-component.h
index cb7f5d6c6017e..875c532034652 100644
--- a/include/sound/soc-component.h
+++ b/include/sound/soc-component.h
@@ -219,8 +219,8 @@ struct snd_soc_component {
 	unsigned int suspended:1; /* is in suspend PM state */
=20
 	struct list_head component_total_list;
+	struct list_head component_list;
 	struct list_head aux_list;		/* for auxiliary bound components */
-	struct list_head card_list;
 	struct list_head dai_list_head;
 	int num_dai;
=20
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 0a184462763d5..a08c0e01cfd9a 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1038,7 +1038,7 @@ struct snd_soc_card {
 	int num_of_ignore_suspend_widgets;
=20
 	/* lists of probed devices belonging to this card */
-	struct list_head component_dev_list;
+	struct list_head component_list_head;
 	struct list_head list;
=20
 	struct list_head widgets;
@@ -1086,7 +1086,7 @@ struct snd_soc_card {
 				 &card->aux_list_head, aux_list)
=20
 #define for_each_card_components(card, component)			\
-	list_for_each_entry(component, &(card)->component_dev_list, card_list)
+	list_for_each_entry(component, &(card)->component_list_head, component_li=
st)
=20
 #define for_each_card_dapms(card, dapm)					\
 	list_for_each_entry(dapm, &card->dapm_list, list)
diff --git a/sound/soc/soc-component.c b/sound/soc/soc-component.c
index 06e14f368ceb3..10f9b61fef656 100644
--- a/sound/soc/soc-component.c
+++ b/sound/soc/soc-component.c
@@ -1529,7 +1529,7 @@ void snd_soc_component_remove(struct snd_soc_componen=
t *component, int probed)
 	if (probed && component->driver->remove)
 		component->driver->remove(component);
=20
-	list_del_init(&component->card_list);
+	list_del_init(&component->component_list);
 	snd_soc_dapm_free(snd_soc_component_to_dapm(component));
 	snd_soc_component_debugfs_cleanup(component);
 	component->card =3D NULL;
@@ -1620,7 +1620,7 @@ int snd_soc_component_probe(struct snd_soc_component =
*component, struct snd_soc_
 		goto err_probe;
=20
 	/* see for_each_card_components */
-	list_add(&component->card_list, &card->component_dev_list);
+	list_add(&component->component_list, &card->component_list_head);
=20
 err_probe:
 	if (ret < 0)
@@ -1784,7 +1784,7 @@ struct snd_soc_component *snd_soc_component_new(struc=
t device *dev, const char *
=20
 	INIT_LIST_HEAD(&component->dai_list_head);
 	INIT_LIST_HEAD(&component->dobj_list);
-	INIT_LIST_HEAD(&component->card_list);
+	INIT_LIST_HEAD(&component->component_list);
 	INIT_LIST_HEAD(&component->aux_list);
 	INIT_LIST_HEAD(&component->component_total_list);
 	mutex_init(&component->io_mutex);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 47a5d71da0fcc..2b95a905c711c 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1280,7 +1280,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	INIT_LIST_HEAD(&card->paths);
 	INIT_LIST_HEAD(&card->dapm_list);
 	INIT_LIST_HEAD(&card->aux_list_head);
-	INIT_LIST_HEAD(&card->component_dev_list);
+	INIT_LIST_HEAD(&card->component_list_head);
 	INIT_LIST_HEAD(&card->list);
 	INIT_LIST_HEAD(&card->rtd_list);
 	INIT_LIST_HEAD(&card->dapm_dirty);
--=20
2.53.0

