Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394926;
	b=kZwRkQWVdFTyvj+diRuZBYnT1h5vwVih42ri54ZNC7kTiUbSovvyz+3SY+L765ks87uR
	 2eWLg7Jm6rsInfMjNUnaenQYkH8+nrZcy3SzBVWeMgGQh28QEv80fQ4Qr6ySH0t5sYsTZ
	 2RaDvSOKStEeE1r5pVmahlZXXNn8cU7bljIorPl5ZpkoWcD72cEaooQc5g9e4bN/aR5x4
	 gC3D9eqNZqzKHguqTd1D41n/DAuZGheP9H1wpCV8P7NJ5kEXyViguj5P4GMkkh8uxvsdx
	 YU3Gse+Z9gRx0Kndi/OxIvy2VwECjE6QxS7s2GhCRII1MZjiBu69V7XB9k+I7b8UXrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394926;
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
	bh=0zoGTFFMHBiNi1TubvX66PfU06OWuonmdOZr2h+Ggqg=;
	b=jQt7tggp3+YB4l1s0HR8jaoKay5bDjabsieHocwpP9LTsCha6gqJHvTYmOlyRvHwAh0R
	 KlPsFFKrrATTfwua5sAzsKblRJiUhTtQBU13c8XePvzhn4SruuIeCZeerihfaAbcKEpcS
	 T811kJ4xu1KOtrJKm6q67E4liIsVDORaFy1KsV07HT/8EJXjhbT4zNeCDxi+Iifreabah
	 Du3wyC85SlleX06UvWO0cS8uoLBXdbaLi66aIRMegUk0S1wuwK7HesTon7CjbV9pl/dEQ
	 j8Y74pCu3Q5bE6E3zOQJ9luxHhj573CQ6kkBpt0SKs44IOwFBshIVQxOWl+46k7S/fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=UJEIUEc4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.61
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010061.outbound.protection.outlook.com [52.101.229.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C457606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C457606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=UJEIUEc4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f2D40TVKXL2WhWHTDLJXQtU5hvzYXDF1yB7XoKwmCHeveePsk3+UXfv39K3DEpf5iwyS0/F2WXbqjsKmeUlceStCUZ6DtV+crMKCuXROA9o6lGoUJ3R56AbI6KtFezfU7WwHaAg/S/gcXhC/SIpzc1kT5XmeaKuZ5q2PExQ3SEZVgdxzCS/3dZI11+dD/nx2TXKq8fIK7LxzUpoP5j/GsZqWiOU50xRdqUrjIPQ3MbIILmk3VUhm50ExwwVRv1kz8oVNenFeoWVBkhlMra4EBQCQEL+Gecl+NRhq8GQKKvVSS3VzV1SvMmDWpuwq5hilD+NUYHg0bOd0vqrCwb9xGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0zoGTFFMHBiNi1TubvX66PfU06OWuonmdOZr2h+Ggqg=;
 b=qnyQD4ZQIG90u/y7d5LWf2+I+lBNCLXTHJNjtqvY0wXaVQ983Js72WgRC4GjfCAS/wHHbF5SShGVx4HdH+cAFK1O/GejuR/e05ZTPoLYeZF3M7Rb7yZM9Fi/9SbygzGdDxIXraW+XiTv298E6nNg3DmmQAp2R2gpUbYqiKCZ6HUh/Jup2XxlEadFyJqL3RO98yIllNbWiWbQSyTAPpaB5/TEH/L/35lxEnSo03NbpDC+rJ8kdOeGWBtqE0imLuOIo5MCVbDZWsOgzyicTsukZEAXRCMhrt4SIjVA0NIcgezceNdXzUkAJwB0xicp6Ypx4FFkyzcPIjzvm9Sw8HtOgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0zoGTFFMHBiNi1TubvX66PfU06OWuonmdOZr2h+Ggqg=;
 b=UJEIUEc4gr2mcwJOY4zG6ePNFhkVQRTsYCKfLPnYPfzHlGo1eTHewyuDm2hTvyx6RtEkbRJ8bDU+wm2bn0vxQXS+8qlEXm0wIqzDGyN408Ord3PugiQv9OVjwf6PniTdC5gWcvi7v+wiHKtn576fYz0eVnYAW52dvfFXSaQqY68=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:22:04 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:22:04 +0000
Message-ID: <878q1pzwgj.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 16/26] ASoC: soc-card: add snd_soc_card_driver_of_parse_simple_widgets()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:22:04 +0000
X-ClientProxiedBy: OS3P301CA0042.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:604:21e::12) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c44eb126-ba28-431a-f078-08df5b2c239e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261102123227099003|38350700014|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xfjV0+KJTzIImcWCZMonmPIMFLDrhXPazq6nmcryj9gRCkrFz6IYsiSB575NGgXUzFiErDaVQ192tq4S4cmDL8mdReHsk8AvClPJpV0b+eoFCTuHebAWsvBIbOwL45kkLGGOEYl2I9OiEniNvdkmHEhqkDjD7yAQt0wp5SJ8MtzU4+OxjvpxRI70PVBOYCTLVUMmzU8TeTqL1Z3ayYn9Le1QvcRV5ah9bFZpKJ+MzvKmKiOVfsUedWxte860F6fRJUyZKcPVuX17kbYtsqOpdlZmQNxtc0KgfUPg21RJpbldf4mZpjaao5/EOyDEJUMSlgRtMZ4KmTvHCh+lCwK/Y2eT/bbfGaqI4965z9LPnP9i29keOQVuAUbN7d1nRwuVHc5Yx3XHLMjqjla885dbA7Dpiiy7UQ7Ist8CWPmaICogoOETmp3p4A/YOUvfCzoRcxMecktaC02z01dT/KNqt9jEP9I87dR9DrFe1eWT40XdHZMnjjMDi8ed8WRI/UoD9Oqm8OiwZOMQ/bRasElJU8GdSODsNOEKvRJy8ZyDDC/7t0GQSUgnIPKDZIypHnqVpzpdC22Ywt2SeuidbqDXrzhl3ZLh54O6uAFfhN4lUdOVdn+Z5gD2SBlU1LqxEbNwsA/injnUx1pb8iJzAPaCVYq0GRFEB0jH0yRI0Q+GGjde8szTLTmz8q2bpPt2Jk5Ev3+j0VHwA/EpelWZk/yFr5kNjRhANSlEqYdC5JSvisw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(38350700014)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Niy8a+Xeb525Z1UptxSIGcmQ9OSG2N/3j/5Y8LAqGTIp+vLBGXAdy55Dqd0j?=
 =?us-ascii?Q?yLRK8MyahlEbzCZdd8oAWjyJZkHQjHzIvXUS8BYfeRsm6d9AVvrN9KZ8Y7rF?=
 =?us-ascii?Q?kWlBKv3AkVXn9qTtfrtJaVlZHvza/Yt/TSkCD9z7asoH3JUKUBtvQ6Q7GHIw?=
 =?us-ascii?Q?dDOXENjdwau/z6VwGaEr6DRV+22ocJ4lDceI4TSHuyI96bX4cAvMjhzNvYi7?=
 =?us-ascii?Q?Uk9eQIfacEvZQJuft81D8u1T8hb3hfwuLvwFQXRTFia8gOQ1xwDwgY41IVNJ?=
 =?us-ascii?Q?W/qqcGo3uzpHxAJZb2bfZrCqgEaLQkNZHGlQybMDAlsGcPA9GaV8RqFTKgki?=
 =?us-ascii?Q?luf8HCAMpDgJBlGjgy7w/oyNUIkbfqAaRssy7hGwrqjQ505FjLy5E/gEe7ym?=
 =?us-ascii?Q?0vPhkNyJQB4y5ZTUM2numvJhCtl9JyeC8zunSqNrVJwnTtDllTrowQ1IT+m2?=
 =?us-ascii?Q?GTvNlkurKpzNAjRiVYsbllz3ce5tUpq9GcFH1G2b4RSen4dMzqwsG1SX65oh?=
 =?us-ascii?Q?ASsf7UwPZh5pee0KHZOmDcx2FSila9lKcCgF947H8fYs64tGtHUXiLxMtJZv?=
 =?us-ascii?Q?axz0Ywk2DvHj0+L77JdF/kVbUlT6jplJjYBmINLqA2lWQz9X89JUGnWh3NSL?=
 =?us-ascii?Q?sZ28EzibgKyxPmLjEPCaxmM6nUDeL3J4299zbM2ZBLtN4otNialyfJ358njW?=
 =?us-ascii?Q?cZgz8t/e2jA6NloGrCU1sJtkIfA520JDcRAuTVRe6RU9ZQRYqtnewFJiFh7P?=
 =?us-ascii?Q?I6WqoLplBHl1e/0Zo4R5Z9+uj1fdo/mwR6NM9iu1VO+scKrKnIsvOeWk+4xf?=
 =?us-ascii?Q?OZ/YRMRXFHzMuMgAWWIxa9d1m6urTDz9fqnFHERa7xaJqmPitf7OLQNuRo/a?=
 =?us-ascii?Q?CvPFPtK2RO+JEXWX89OjabxRN0qK1Lhe2+MSnce4vM6NGQLTwuYknrlYWyKC?=
 =?us-ascii?Q?VjAgebONyDgVXM0rZdN9+w1U6KDA/jHYh7CQ/2kHnxkObpMDc0smz1Hxxt9b?=
 =?us-ascii?Q?fglHL7tpoy0bjEggH3d1mYypinKjAlHfFKJcLQqD/esDmhSnipd26w8g8X94?=
 =?us-ascii?Q?Wn17N1l/TRF6lIxA/m3OmadPdBKIEdZSjCER3fr0RJiVOeRfnXs557Q2yVkB?=
 =?us-ascii?Q?Ec2EtIO9BsfWDNhoRdVn50A4FgQjyJX0NcsbPh3FpKqPi+ma81vNBohXsXz/?=
 =?us-ascii?Q?ZO7QAPvm/Q602M+2FNlLUqwaKKbPy9HMkfLFvDIMHTVioFPGcNu8yGN/ZPcK?=
 =?us-ascii?Q?/Qum34MlqvjzSt5WAP2oGv1kG9jZZVLUgx25L+Ch9xAlXO7ho4W6giY8a3ar?=
 =?us-ascii?Q?kxIHAsLE386J9ArLxrT56Z9vEfA7nFj38h5WKvZlUJin22yrF9R8/6IaSyRm?=
 =?us-ascii?Q?u6XizovD6Owpe0iq0YBu/pPo3o920tA72xUD3PlGp/sFwrqW0XRhb2XzCsHr?=
 =?us-ascii?Q?9D7JQ/8JaemJYdu3jz9N+cYnA83JvNspS1OfZV/s+LCIq9zWtI1Hcv8peVr7?=
 =?us-ascii?Q?mpSs0ZxtoN7MbWgTG7AV/p4qyOJU20gnOqymUlffW7gLMFzclIBMHjgGDdUl?=
 =?us-ascii?Q?zSRG9n3fvSpAWXU0EhGOTiRmz5Kex14ahxwiumytCCk2YxLJxQwbET5+YELF?=
 =?us-ascii?Q?FGDzDIbHtdt/i8eNPrsWIijL4zTWG/g7K6NXyzEIUebmU79eVLu3i9kE7Qfi?=
 =?us-ascii?Q?FCifOSCVy2eLp+IekkgorozoDJOdqkK3STuzPo0MVjzNHOdcl56xCMoTOCfa?=
 =?us-ascii?Q?eWpFibxGCqka5pkppGLaHjijEyol33YJib5skde0GrMtt+Ccbrzw?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c44eb126-ba28-431a-f078-08df5b2c239e
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:22:04.4988
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZITRjnG5ZnDE5QTNH5jYmGtEGsLjdjZ8xDC1QnEmKyKXf0AniqZD+KvAKbtzSZ3nhImE1qstV2aZL1LcZm/ZhZizX+nmutw0a1HGyrcDSnvPPGGZ5MT5bUo37RQrh3by
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

soc-card already have (A) for Card, but card->xxx will be removed.
make same function for Card driver (B).

(A)	snd_soc_card_of_parse_simple_widgets()
(B)     snd_soc_card_driver_of_parse_simple_widgets()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  6 +++-
 sound/soc/soc-card.c     | 73 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 78 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 6978fdd477599..a3d11c9710aaa 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -140,7 +140,6 @@ int snd_soc_card_add_dai_link(struct snd_soc_card *card,
 void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
-int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
@@ -150,6 +149,10 @@ int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, cons
 int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
 					       const char *platform_name);
 
+int snd_soc_card_driver_of_parse_simple_widgets(struct device *dev,
+						struct snd_soc_card_driver *card_driver,
+						const char *propname);
+
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
 			       unsigned short vendor,
@@ -258,5 +261,6 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 #define snd_soc_get_pcm_runtime		snd_soc_card_to_rtd
 
 int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
+int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
 
 #endif /* __SOC_CARD_H */
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 452813b388e02..8ebc68304b654 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1513,6 +1513,79 @@ static const struct snd_soc_dapm_widget simple_widgets[] = {
 	SND_SOC_DAPM_SPK("Speaker", NULL),
 };
 
+int snd_soc_card_driver_of_parse_simple_widgets(struct device *dev,
+						struct snd_soc_card_driver *card_driver,
+						const char *propname)
+{
+	struct device_node *np = dev->of_node;
+	struct snd_soc_dapm_widget *widgets;
+	const char *template, *wname;
+	int i, j, num_widgets;
+
+	num_widgets = of_property_count_strings(np, propname);
+	if (num_widgets < 0) {
+		dev_err(dev, "ASoC: Property '%s' does not exist\n",	propname);
+		return -EINVAL;
+	}
+	if (!num_widgets) {
+		dev_err(dev, "ASoC: Property '%s's length is zero\n", propname);
+		return -EINVAL;
+	}
+	if (num_widgets & 1) {
+		dev_err(dev, "ASoC: Property '%s' length is not even\n", propname);
+		return -EINVAL;
+	}
+
+	num_widgets /= 2;
+
+	widgets = devm_kzalloc_objs(dev, *widgets, num_widgets);
+	if (!widgets) {
+		dev_err(dev, "ASoC: Could not allocate memory for widgets\n");
+		return -ENOMEM;
+	}
+
+	for (i = 0; i < num_widgets; i++) {
+		int ret = of_property_read_string_index(np, propname,
+							2 * i, &template);
+		if (ret) {
+			dev_err(dev, "ASoC: Property '%s' index %d read error:%d\n",
+				propname, 2 * i, ret);
+			return -EINVAL;
+		}
+
+		for (j = 0; j < ARRAY_SIZE(simple_widgets); j++) {
+			if (!strncmp(template, simple_widgets[j].name,
+				     strlen(simple_widgets[j].name))) {
+				widgets[i] = simple_widgets[j];
+				break;
+			}
+		}
+
+		if (j >= ARRAY_SIZE(simple_widgets)) {
+			dev_err(dev, "ASoC: DAPM widget '%s' is not supported\n", template);
+			return -EINVAL;
+		}
+
+		ret = of_property_read_string_index(np, propname,
+						    (2 * i) + 1,
+						    &wname);
+		if (ret) {
+			dev_err(dev, "ASoC: Property '%s' index %d read error:%d\n",
+				propname, (2 * i) + 1, ret);
+			return -EINVAL;
+		}
+
+		widgets[i].name = wname;
+	}
+
+	card_driver->of_dapm_widgets		= widgets;
+	card_driver->num_of_dapm_widgets	= num_widgets;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_simple_widgets);
+
+/* REMOVE ME */
 int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname)
 {
 	struct device_node *np = card->dev->of_node;
-- 
2.53.0

