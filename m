Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212061;
	b=oo1gniiSjEk9r6SbIeZSt2/W+S7bLgQmsWsEI74VmdXYt5YU9OAJJQfedBlvinavTfT8
	 mHWUq5b/QlOMmFGGqnNbxKzDTS9Librd4mgsYanQbv7TQLH9XheGEdHYI9GtvEkKYx/kw
	 llBkS6efRxGQKhfctLgVbEB77SOz9fhhroLleM+91faDrNsRiaBCE7nAgQLChWl6szGxz
	 7oHzv6eqg8g9tC5fNmicpO/C18ldAetMl/lgi+s+zpXBJ/fxyTiAzHWTtaJVvD3WoJ2VO
	 NXnPQn5TMjdvLjOsvu2+bXMdU7GxuEO+QxwHfETf/bW7+qUmwpuZBHwLTQL99HAyveQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212061;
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
	bh=9kKvd71AFZ24kxkHudk/xBFFXnMpzV9TPGEuopggvEo=;
	b=huBYb48tlcrXg960xob0M4KTvOmdOwnIMm92Hf9S4ShNVEeo6a6neT8rY9a9o0jnaHLG
	 Eu1ONmjIpam0Hp+jq8mZj7YqA52KaUVLQFuI5pvwGmaLyU2CpLfSvqKOVznMm/oCV3CJZ
	 BwQxSVx8LZruLQqrVtVN6jahZQfwgnuEQs0vQOduKIrWNZnDXac/g9ebIbGX9taZ0Cz0V
	 Icvdp+iLtEeADqQAmZ5IqZcCjiomD0gMvfDGI86WiR2jjZcVagRm5MD2xGu/wt/m6kyIp
	 nl677LZjIkmbcpr0F0oVHbeyuTN+OAAq7dVjUO2Edlp5wxpojaQ/EGdY01baWosIUJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CsuNWraI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.43
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011043.outbound.protection.outlook.com [40.107.74.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1A4606A682
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D1A4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CsuNWraI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d8JHNQxGZEjbl7SyiqRnIjFVwVGxVB016pTsVIpFvPoiHyTpfrM/60HT8PCLLQliEsTRKjMeRSko8xmjYbjaBTAwoQGJ//iWW5GcNInPjy+fbrcg3oEpHtzFCAaru6yByEd6kWx8PoBSSO2kCbNeQfDz1wCWEFaPvB5pCOOuKNphtp510ggTtHcr9xqhDnjTZDPuF7/xAuA0ASh1t5Sh93M6dmu1T89WyMi5ldvPytjqDs4CnkQXF0rASdKC9nfldm01Ap2WgS4gQ1awfaM/qpz7bPi75FR/dhgi6uQritcUsFfqDJc6uVM5Z75FcPE8zctqXQQztOj1XadKnjRUsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9kKvd71AFZ24kxkHudk/xBFFXnMpzV9TPGEuopggvEo=;
 b=cpwbhAO+z57EwYbvSrVUBMeYdCDXrbAI7FbbOqnYudiayI8Cebtwd8a7OmY0bzgN2FO6WEL0yP9V5WH2scswjm92ff4u6oXhEfkX/tkTJYd8ZZyaCkEfs7LFJlXQ0+O+cRv2B+zcp+ApM7+iGbooUA3IRhmBSw9/4RhYn2IZwgwLep5E4kzHhpCUYsUxi9wrALXybQJM1yHuW/zji9v4tJ0uVV3SqejOUJ9GjzD7JvZRwT9by/A2N/A7YSkfS54fd30m8SlUQsdNGHzoO043yQeqgJ/58sSX/cJB5zxf4Om/TjMnm3/+GCG40Qxgje724IjlzkxtMmIOcUxKnTsUXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9kKvd71AFZ24kxkHudk/xBFFXnMpzV9TPGEuopggvEo=;
 b=CsuNWraIp45ua4Vo8NtULoYDj3GL6LfUX75HgKYrvhsrI6ZPi3RMumwSoO2Z1wdwV7ZnQfOGbMP+89g+YOsf+Q4xtd+f/aPX3w4uS9lrZi6tmreUD45xNdkxPR51OIXsQZZu/csIccGWGxkO4+T1vC9XN6FnUaJeOdRi8r/KHAc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9290.jpnprd01.prod.outlook.com
 (2603:1096:400:196::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 01:34:17 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:34:17 +0000
Message-ID: <87fqw0bq7a.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 14/23] ASoC: soc-card: move snd_soc_[un]register_card() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:34:17 +0000
X-ClientProxiedBy: OS7PR01CA0280.jpnprd01.prod.outlook.com
 (2603:1096:604:259::14) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB9290:EE_
X-MS-Office365-Filtering-Correlation-Id: f4685f65-2c90-48e6-1f0d-08df59825e81
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261102130727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	7CWntbv7NvIwKMprEZ9YvXdrYZmqOXJKFxYNZWOay3cI6YEoMS1gbXXyABZtN4oYm9tdrxoyZ2YSkRn27Yq43JexfYgwALHo1RQ4uroHiA9DR4xAy6mdeotOiOlauwqNLUsQTnxMPpHogmqaVR1mxY4vh3VRSjIE1qKYVkvQ+yMcdtSy9js16n5cQ3TRd5u6nFXSd2GLaa/y4/ZzIrjmDm/djP30gb8g9J4V97ViE4oGWMkXEQSPLGLAr7bMx9vUPRzBM2me2rlsZXUYA/9FNjqABUw98cprDLTcIwDW8MjglNcPQAiiFtq6YM061VIPUbZuus55DCbe5lmnSeBS1Oj0tGQpTwE8SDvNIyr0JmRbAly/g/8fy88OW0b0yjt457LYX2ikpjsf7oFj37EVxvz9ZjFqdY1IxvbDUIq/A5KfOTFeDWraTQJaWKID5ilIOZdYN6doXYnlbPbv+dT50EXkCx1IforLhOQ1YPkdrRis9/0q3kKKbB734uDV8fAvRrWfMFf6H4q9p6qE74fryh2OGabAkwxpTF9EgDHXp7UAp7BQSCXyHxzoSlM4ZrUWIHL0hbyoHhAb6EkxWjahI3ylm/LEL4vMIvzaQksvUbeU+efvyIgbk9I96bNuNdJfYL9mi0ihKVlbS1tFiXTalbF3innoJITNu9G7Rvw4isnI7YG9JEREibbSxP8fTSySuGUOzjNQLr2v05qBu1SLgqU6Yw5wooM2wgV6BfJOmjc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261102130727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?K31FartZU5kWB/dt/kYaHUD4YvuGKYWojsnRq3+KIeUnqvFRStGOHyph5xou?=
 =?us-ascii?Q?vq5YnakQzVC9EszkpFDciCXrvfN8pFmHNHhVzehEoRpVc12LE3yl/GVoNtzV?=
 =?us-ascii?Q?CsqXtAQy+LYTA7IQtjlcDx3H3F73oTPFV9aUTlW8lTZWqtHm7qHDG/K+Q8p6?=
 =?us-ascii?Q?Z/Khsk6ljkDxNuL2BHWypACuJenoC+K2wz4gJ6bZxZ/TehKXARzhsKL0qnMd?=
 =?us-ascii?Q?RHekF+guK5BffnOdFcK3shiPbmUm/kxzMuOeMeeO1g90inyDXOqYFWOlP2LV?=
 =?us-ascii?Q?TYnwa9waQqs+H9DEeKwLi4rHbIEQqBJ/vKtmi4JrsCfDqBh01q1LyEAmnJgr?=
 =?us-ascii?Q?t1URHHM1H9lM/FMB/gu0Nu5XDa6J4uJq6oFUOdAlUFtdlK883opt2xw8jVzC?=
 =?us-ascii?Q?KQFJF3q0n0H6URkacRCGuvjsrgQcC9SGcSguyLMmzr/e7fuF4p6Uf/Z7ap+V?=
 =?us-ascii?Q?ceUBui9bG/uUvJZfOOjdoIn4Uc5OlKm4INWV48sSi7B8ZRW9z9iVRE+z/UAs?=
 =?us-ascii?Q?GlXn2+dKp/SJWHrty0sBPwBhoNzTv26xLQPBGJS/wIlqvBicf7LIcg5Ab3Ja?=
 =?us-ascii?Q?Ge4NZ4I14WNYL/2RDNF4f8U+8Dqf/vuvNwuWrXZ96FlyotuETNdQqI+SVXO9?=
 =?us-ascii?Q?gqG1fvhF90P9M6Y+Rud0MJcdQO2X7s1c2iWX3I9AQFKbhkQPzxVJbSm7+azx?=
 =?us-ascii?Q?uxIZ9cddsrJuYX11e9P05z/SE349lTlOUMwahne20xAwMkIuzaRpLZxLtI5V?=
 =?us-ascii?Q?irY5OT67pJbHzDf512Bgwu+OxY7F3hIGQ50fNAzDq5Y1nWCKGG2wVA/QluIm?=
 =?us-ascii?Q?6iGQMk1+uzlBvX3uPEGNc0ZcTreg2s43czIWBmB1PC2rpu2MQqZzmTa/WKME?=
 =?us-ascii?Q?FYTyeyCSENuUmh9calHQisfxSFUi8EdKw+ndtZmADQ8H8iauN95agkf0lPvX?=
 =?us-ascii?Q?dQGYl0xqUuz+VkFyY5S/J22H0gY12gD4qwofe5OJGFuhpX4D4R/22aIPlH5U?=
 =?us-ascii?Q?Vm7pNetUscYnnFn9JbvU1HcrqvU3lfL3xmilTWK3QQfV3zedXpI/BpddcNg9?=
 =?us-ascii?Q?YtQyZHE2s1Bdya4VwYrzzgJKKjlVpYDVipYfg7q/TY3Nd4oiSu/UCGaSu42p?=
 =?us-ascii?Q?cjENBxNTCIelgbDFYpZs78GJrWw1o42dErBFr7qP9Kvd8BIlcVs49EE/48Zr?=
 =?us-ascii?Q?WPBDuIXDTW3YoS5JgaRrVigGd00P1ejg0y1DDWsHDURMmQcjoDAFcfEo+LaK?=
 =?us-ascii?Q?DmD9PZ0mXhPZ9M7ok3IfjXl0Ug/e2X52JYnT5NFjLSH/WUaLo+EYz6GrCcFd?=
 =?us-ascii?Q?U75AX3Z4uzErwkszDnlv9gizqgHsTxazWHBuNFvsA8s3FFPt7WKfx7X2pm+c?=
 =?us-ascii?Q?pNgGjiqihBhQzz9BLkTRn4PHP7FcpVYLRlselaSCr1UQyubAC6UYod1sOcMf?=
 =?us-ascii?Q?8y53FqQZdbND4USveQcGjGv7Jv+EpILEKjQ3GWqAog3b6gfWuql671SzmRP8?=
 =?us-ascii?Q?Z/sUQFspPYclVNJO/IXcABmSlAx5CW8l7MC/otCvzKLpsPY6I4gw8EQRT0Oo?=
 =?us-ascii?Q?2MUmXTHj5Kgye3gPORDHGDCJE9NsNJfAY/EIkGpPKhzN9PrjoL7tdihdGt1V?=
 =?us-ascii?Q?ZTF9wwAU084x3DotmT8mjgUBVWqMcxohMgMAZK62Ob8uyuIIcKUi7HozMNac?=
 =?us-ascii?Q?aMxQ5x5oVKG+5IuVWfxHnYWC3v1tTnS3Z+dAgkgs4d/fV8Gh6iji+YlwYFgj?=
 =?us-ascii?Q?6G5jeRwb/tXOlLYctoNmQtfEgva+30KMp4kpOyPl3Yekk675zCYh?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4685f65-2c90-48e6-1f0d-08df59825e81
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:34:17.7144
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RV38TJqUMx0aklKuRuK2zy2YFSBkvWhTSJnxq0ucXCRP+nQnQAwOI0FuUubXJ0q7yr7YtwqmhbRFQQY6LvffFpBYRDD4wkM+1o57QdGIX93sMJ7nPsp4S60oDpPXOiBX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9290

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_[un]register_card() to soc-card.c

Because register/unregister function will be updated later,
it will keep current function name for now.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc.h  |  7 +++---
 sound/soc/soc-card.c | 53 ++++++++++++++++++++++++++++++++++++++++++++
 sound/soc/soc-core.c | 53 --------------------------------------------
 3 files changed, 57 insertions(+), 56 deletions(-)

diff --git a/include/sound/soc.h b/include/sound/soc.h
index 0c70f48117516..61373e672f1fe 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -428,10 +428,7 @@ struct snd_soc_jack_pin;
 #include <sound/soc-dpcm.h>
 #include <sound/soc-topology.h>
 
-int snd_soc_register_card(struct snd_soc_card *card);
-void snd_soc_unregister_card(struct snd_soc_card *card);
 int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
-#define devm_snd_soc_register_deferrable_card(d, c) devm_snd_soc_register_card(d, c)
 #ifdef CONFIG_PM_SLEEP
 int snd_soc_suspend(struct device *dev);
 int snd_soc_resume(struct device *dev);
@@ -1419,5 +1416,9 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_unregister_dai				snd_soc_dai_unregister
 #define snd_soc_add_component_controls			snd_soc_component_add_controls
 #define snd_soc_add_card_controls			snd_soc_card_add_controls
+#define devm_snd_soc_register_deferrable_card		devm_snd_soc_register_card
+
+int snd_soc_register_card(struct snd_soc_card *card);
+void snd_soc_unregister_card(struct snd_soc_card *card);
 
 #endif
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 30d457c770584..365393d3e6386 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1272,3 +1272,56 @@ void snd_soc_card_flush_all_delayed_work(struct snd_soc_card *card)
 	for_each_card_rtds(card, rtd)
 		flush_delayed_work(&rtd->delayed_work);
 }
+
+/**
+ * snd_soc_register_card - Register a card with the ASoC core
+ *
+ * @card: Card to register
+ *
+ */
+int snd_soc_register_card(struct snd_soc_card *card)
+{
+	if (!card->name || !card->dev)
+		return -EINVAL;
+
+	card->dapm = snd_soc_dapm_alloc(card->dev);
+	if (!card->dapm)
+		return -ENOMEM;
+
+	dev_set_drvdata(card->dev, card);
+
+	INIT_LIST_HEAD(&card->widget_list_head);
+	INIT_LIST_HEAD(&card->path_list_head);
+	INIT_LIST_HEAD(&card->dapm_list_head);
+	INIT_LIST_HEAD(&card->dapm_dirty_list_head);
+	INIT_LIST_HEAD(&card->aux_list_head);
+	INIT_LIST_HEAD(&card->component_list_head);
+	INIT_LIST_HEAD(&card->unbound_list);
+	INIT_LIST_HEAD(&card->rtd_list_head);
+
+	card->instantiated = 0;
+	mutex_init(&card->mutex);
+	mutex_init(&card->dapm_mutex);
+	mutex_init(&card->pcm_mutex);
+
+	guard(mutex)(&client_mutex);
+
+	return snd_soc_card_bind_call(card);
+}
+EXPORT_SYMBOL_GPL(snd_soc_register_card);
+
+/**
+ * snd_soc_unregister_card - Unregister a card with the ASoC core
+ *
+ * @card: Card to unregister
+ *
+ */
+void snd_soc_unregister_card(struct snd_soc_card *card)
+{
+	guard(mutex)(&client_mutex);
+
+	snd_soc_card_unbind(card, false);
+
+	dev_dbg(card->dev, "ASoC: Unregistered card '%s'\n", card->name);
+}
+EXPORT_SYMBOL_GPL(snd_soc_unregister_card);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index ca2b37ad4bff2..b2a4f46c179f1 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1236,59 +1236,6 @@ int snd_soc_add_controls(struct snd_card *card, struct device *dev,
 	return 0;
 }
 
-/**
- * snd_soc_register_card - Register a card with the ASoC core
- *
- * @card: Card to register
- *
- */
-int snd_soc_register_card(struct snd_soc_card *card)
-{
-	if (!card->name || !card->dev)
-		return -EINVAL;
-
-	card->dapm = snd_soc_dapm_alloc(card->dev);
-	if (!card->dapm)
-		return -ENOMEM;
-
-	dev_set_drvdata(card->dev, card);
-
-	INIT_LIST_HEAD(&card->widget_list_head);
-	INIT_LIST_HEAD(&card->path_list_head);
-	INIT_LIST_HEAD(&card->dapm_list_head);
-	INIT_LIST_HEAD(&card->dapm_dirty_list_head);
-	INIT_LIST_HEAD(&card->aux_list_head);
-	INIT_LIST_HEAD(&card->component_list_head);
-	INIT_LIST_HEAD(&card->unbound_list);
-	INIT_LIST_HEAD(&card->rtd_list_head);
-
-	card->instantiated = 0;
-	mutex_init(&card->mutex);
-	mutex_init(&card->dapm_mutex);
-	mutex_init(&card->pcm_mutex);
-
-	guard(mutex)(&client_mutex);
-
-	return snd_soc_card_bind_call(card);
-}
-EXPORT_SYMBOL_GPL(snd_soc_register_card);
-
-/**
- * snd_soc_unregister_card - Unregister a card with the ASoC core
- *
- * @card: Card to unregister
- *
- */
-void snd_soc_unregister_card(struct snd_soc_card *card)
-{
-	guard(mutex)(&client_mutex);
-
-	snd_soc_card_unbind(card, false);
-
-	dev_dbg(card->dev, "ASoC: Unregistered card '%s'\n", card->name);
-}
-EXPORT_SYMBOL_GPL(snd_soc_unregister_card);
-
 /*
  * Simplify DAI link configuration by removing ".-1" from device names
  * and sanitizing names.
-- 
2.53.0

