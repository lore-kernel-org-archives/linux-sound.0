Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394937;
	b=MRfmMWWcFPeHAHUhx/erzN4R3+xUr3BbTqs5KSTSSaWIZQXqRRIt3eGOrmt+T95G1H6m
	 8mT5s2cWvCbm/7hhK9qxRHjyeTw39e3+MijNC5JrPLC1Q83o+uAV1lTgtkSqYcRXCoCN7
	 0r/uM48u3wJW9POsAIkJJ0M8oDdp2Rguwiwh7LQzYPm7pwEgdONr0O9y46XSXQgqMNax0
	 0m3qd19iNSpsFWmccMMg8MKz5vrpZbE05Dw9UvC6aaBczUVpBTxp/HSdCU897ibNouvkF
	 RmMPmnj92BXcK6ktnft4SRK9gsmEqtrYVwJRkfRmlaCd7O7iAHSW5VjboDJ9Os029Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394937;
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
	bh=NM5ZQEfG+yoevSSIKNDU4EvpPk3RooBHdR8tVvLOvAI=;
	b=o01UHPcDktRJ7adeE4Dg6OREnSMQKWlgWQZXAdSfe47JFgkWCrqS3fAKyzxzq9tIB/S+
	 Ko10L/8TAynNaVx50bR+E3bHV/g0a1NiuIIoAS2GxoDZ0Z2rUyTUslSJyKwYo3Tbm1NOw
	 DOfBnWDtRE1r/RY+LiS0VY8jm6wt1n0G7nNJuCzamibr1YwdvqkBxp0i3mIiL9Qo9GtCA
	 iDv8wzUTxe7vgXwjCNSGAgVtmqOT0wYhlEyFSV81w4QmYLOoFD3tn1CGrA45proDCZkMJ
	 VmnrhflAsLwtVteG8e641h/bYsNx3mmSUmRjjgIk7ZLXYgWseDRn3uJykmTO9ArpN6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EBvvTjFk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.8
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011008.outbound.protection.outlook.com [52.101.125.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B797606A31F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B797606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EBvvTjFk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hyztfKN5eoSAVTH4NuEs8dTbe4zPc4EVZuqVHOYYkCu0ljQQyg3wliBUOCt7KfjrxizTnQm8yfR1t/MKu0ri7ky4xzgdp7NCMLuzF77JcKxrnux0CsTkFfLl5iyM+RnmztxC/vivh8tTV4OzMzcccdN/KEo3tXlsqfJTaQYJeClD7DjCgpOrhL8sVaPhec7Vxre/GcwQPHpItVnJTyI16g3jRFUX91iOom3vmsVQ9axxzWazh+HiUp5ybJm5XNWzU7OpmPf50k2WSEt/uP+yEwOSlRhaYja+nrrC/fnJMq6ahwMQBEES5C756Q0hoEOJKjwKsppq82yy2wZ5pFrfPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NM5ZQEfG+yoevSSIKNDU4EvpPk3RooBHdR8tVvLOvAI=;
 b=Dy6+Bp9+qC8pzxKJcvRV6Z+q1fVEGK/YF7eeQy+HHdywYCbVtexd8vTIuvtkk9f6hzPkuj9Af/17sLaIvBmH5eeLRCBiwQQT5B80aaCz39ZRZtb0G4DE6G81A2TyG9aFgo76anGcLgIg5PYkmSGw0XvAwEoq788H0+zau4k8R3wFaheKXlImfTywNuIj9OX7x/01oW8wdhhbwp863VDWuP4qZCthUjbwF5w4sjY/DLNR/vkTUZxJYUJkmTj9GA0MQvtBy4USgcPW5kjKPO1TBzZEPGG6HIBgrhvomvrGXgwdbhU5uyfKMsIIxFjq/vMLONkUMg24Raz4mwP80IZ7Sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NM5ZQEfG+yoevSSIKNDU4EvpPk3RooBHdR8tVvLOvAI=;
 b=EBvvTjFkjssuT2DyFT6zeTj9wBdB019S8KvnSa4UoxAuFBQhxCACm+GLSf6j8tbeAt65fcUSEoOrczzw8dE+xMtkbTOK7e0gEA3LShjfmvkh8h1B3UkNB2Y8OYsqHPsV3ULjKrrw7hcvgRIb1z5K2mYxGG4NuM03C9kPCr+Ecq0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:22:15 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:22:15 +0000
Message-ID: <877bh9zwg9.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 17/26] ASoC: soc-card: add snd_soc_card_driver_of_parse_pin_switches()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:22:15 +0000
X-ClientProxiedBy: OS3P301CA0026.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:604:21f::10) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 93df3542-b7b8-472f-01f8-08df5b2c29fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261102123227099003|38350700014|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	P1qRB8bUh8PjEqzVs973oWbH8F3DRoNXKenyMQAjmwrTQHEsr3EurerCUFGXFUquCk/MdGMIci8Pud9hD1MZeu4oG1OwenOq4HXunO7wSVE1g6zINVpwlUhFf/aqBw1zqkbQuDMsZTj3QHUzZ16ggsFbpCyJ5afY/1rPBklXtKhG74vUC3Tb+DNjGdupkpfkBSU21TAh9mXSD/W2t0oc4DVUI5CCSKVzPgQfri6yo670GdNHp290gEQTPBWz8UqUT4Gv0idRxg2YtExH8ksyO5yoJa+1UpMbVElVtSsmobvHM8/AMSoUuf4a9wKXPMvRdJlubxflQuqVVzFfm9cCv/u5dw/A9JmJMtn/3Uh0QSQuKI+uX3YkRM8txrt1wUDIK8YLuxrk/ZF2VR6+R6Vo6QcR53ApTL+cTxEU7Es2hOuDzKiRR1YBDBW9MHFpGFO++VYRcTeIsvhQjHhDguKmdKx4pQss/OVN7lFcnnVefdAjruKYT/LGdq+VyLNQGrRQ4YsTCisi12AopPJQsO/3Wr7MnlJ44DeY66vPHEyd7xhJpHIKmwM22Y49Utxfw41xmAlgB3Z3zLouOXnS9azTjLs51euCFYnpAt0euu+QwSNOWhekc/SjOHzhbJCFBjwSVktv6GiTTGk5DCwnzvnJ7zmyST366z9H/t2G1D7ET4Hcl7x75gVNX0ymsK1wmszh8W9fU5J+Dmim0ASosPligGDUm5aAHXOeL/O+/15iupk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(38350700014)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FP0KASt7TXy+55h7v3sDv3qT8uPvAOEuBhOmMCWvfsjZuT5qY89iVnjB6AYJ?=
 =?us-ascii?Q?MnbDhWb2xeyCm/4VH+zo4Z/2RZYR1NT3zuA/viFbzUH1XkHEH4qL8JblpscB?=
 =?us-ascii?Q?/ms2PVCKgfi5sjKzp7CLZZPaR4UKZB4k/pNZ6i8O2ilYyHNCFOQnhwn7718f?=
 =?us-ascii?Q?KHjrv2lsVloyho2jlrg6Y3XaNrAHUyU3kZI9vMftcIKt5T9Z7eObqh2/YRTv?=
 =?us-ascii?Q?CxEbnlfDAhPUkof+EtYgqrAloCixAIo/L6rKAHseT2rYyh2O2hHCExnz0ajm?=
 =?us-ascii?Q?OsGhjeKwlRs4gGGY5JYGvMdXTbHCs6wqxcRxiztnBT8YGobM1RoAmNLIzIem?=
 =?us-ascii?Q?2Jg2uJQ1NPkOgQVZ3kr4aHDvUR0TyW17YRFD3qHSd1MGp1Pr2ZnpJ2uBRu29?=
 =?us-ascii?Q?YSd5R/PTtE3vE09Bexr+1011Y2nZzgIyFbc8o1VzqH4+5V3i/Y9iT/JAwlRQ?=
 =?us-ascii?Q?Cehg5OL7dwMIrgqzb7gb+Ni3CtV5kC39eB1/U7kpQFbt6KNROQ2KaKZbvz/c?=
 =?us-ascii?Q?VSgmO0mhUAd8+4XUD12gf98EUgn/eY0QN9LEPdgvWQBkcQ7gXPXk4g2bKWcb?=
 =?us-ascii?Q?R2uUMEzaHseT3bIEUtdQNp44LxK5oxal58PNyef+fM9uOduPUKTD4/W/f4z3?=
 =?us-ascii?Q?IjZVFb/BApMoeKK+K/AzRa9b9ZilOJ+hO/EvQq3tBSSGxRyBwyktV4Pfah1k?=
 =?us-ascii?Q?Vc12nxQqeEORPEKWOjbs7vkIUZ4hhlnwKaS/Z3i99eqZyTV1YrfAOz0s5uhB?=
 =?us-ascii?Q?z/Z+vMovFka8dY4jbM65vjwLYrmoo8kdkGx7r+xLrNzd+yLQF63mayH1z6g6?=
 =?us-ascii?Q?0Ojb494tCC0SN9eHta1hEwUIS/jzv5SDNFCOWxeP6vPxSZZVaAzqOxzg3ZPc?=
 =?us-ascii?Q?8kaHymHyt4+rEe/33XVMD4R2Z5bmE2DrL3BNsIROst/HRO7usq7QGOOciidu?=
 =?us-ascii?Q?Zz5C5qzwivA3L0cFzdCqZOFatGeNlXBclOItFNwTVU0oGovbcSOWwx8/zY+K?=
 =?us-ascii?Q?e4u7ZVdRQD0ymA//0kkz+THpZUlr8Ln37aSo7MbaY7p0aWi0ZfU1NT2yTc2j?=
 =?us-ascii?Q?r0CMmUXV3O0O0wnA/z8wwOaop1bvc5qWSakBLQTKUkl+unfSCA/AA8zXVx5H?=
 =?us-ascii?Q?W9OqZsQv17Al/HYIJbOETxlEyF4Z/Iua+MDqojl4cJ8wnjuEFhtwlNtdwSmZ?=
 =?us-ascii?Q?jRIDzc7h+9uv/bPWEI2PrZ55I++xVT1k+PV/VmUzXbUt3awpB4A8hSHpWCda?=
 =?us-ascii?Q?JJxNH9IwA2KX5c06oA3KD7jM3b7iNoaD6Hk1HkaBbvlLvcV5pzWZt3ZM7bHO?=
 =?us-ascii?Q?GGA3JmQChVu4C7cs6mU5YiJLz6Nxj8Y61t89oxt2Q0gdhu3cMOsjmOkhEO2a?=
 =?us-ascii?Q?YboSJot10TLEDRMXwr0sBmLlxCEB4stniDlxAsJmUUO6lFZ8Q/QcdfPNMRUB?=
 =?us-ascii?Q?25KX4fu+IG3aicfhyyZRoZayH2cQWd4+wj4XqsyzKdgK6dBOJDkLU6tzHL0T?=
 =?us-ascii?Q?TMqDQf7zoR1LzR9LHkRdW3VEtVNVakfaD0rdYtQOos7W4ZwPoTwFtB5OrLXG?=
 =?us-ascii?Q?PiW5eU6+CiYqjelbIqLr3Ruu4GSi26aGEc5YyYD/tyMvxQKxDvsVxv6fMT0w?=
 =?us-ascii?Q?1i1trzXUAvljoU10t5Im/A/ne491Bis29THHLCAFFr3Qi6VNZlip3/+eHOUM?=
 =?us-ascii?Q?4y5OsdTFlbhr6bKRQ37N4SrpEgZ7lIQ6FuNs/qcSDAZ4jdYZ3+XJsAugChEa?=
 =?us-ascii?Q?dC+z/NVoYqUm/icyAlgJbhvU+LzxLo5DbV5xdZgX4iOwtyhl4+VB?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93df3542-b7b8-472f-01f8-08df5b2c29fd
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:22:15.1708
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W7MewkCS2H8XhB19xBEa2R+twT+cfDAeCmU8I6W7yg1n1QnDp6TEUqBRkj2gr0n6M11VzUBov4aDfMWIc62e5kzkWp07PLEDMA2vkPRtZyE2vG6++K4GdczEcQPWjFzF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

soc-card already have (A) for Card, but card->xxx will be removed.
make same function for Card driver (B).

(A)	snd_soc_card_of_parse_pin_switches()
(B)	snd_soc_card_driver_of_parse_pin_switches()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  5 +++-
 sound/soc/soc-card.c     | 50 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 54 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index a3d11c9710aaa..48ade85f6ff97 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -141,7 +141,6 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
-int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
@@ -152,6 +151,9 @@ int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
 int snd_soc_card_driver_of_parse_simple_widgets(struct device *dev,
 						struct snd_soc_card_driver *card_driver,
 						const char *propname);
+int snd_soc_card_driver_of_parse_pin_switches(struct device *dev,
+					      struct snd_soc_card_driver *card_driver,
+					      const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
@@ -262,5 +264,6 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 
 int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
 int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
 
 #endif /* __SOC_CARD_H */
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 8ebc68304b654..ee3d3464beafc 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1694,6 +1694,56 @@ int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_name);
 
+int snd_soc_card_driver_of_parse_pin_switches(struct device *dev,
+					      struct snd_soc_card_driver *card_driver,
+					      const char *propname)
+{
+	const unsigned int nb_controls_max = 16;
+	const char **strings, *control_name;
+	struct snd_kcontrol_new *controls;
+	unsigned int i, nb_controls;
+	int ret;
+
+	if (!of_property_present(dev->of_node, propname))
+		return 0;
+
+	strings = devm_kzalloc_objs(dev, *strings, nb_controls_max);
+	if (!strings)
+		return -ENOMEM;
+
+	ret = of_property_read_string_array(dev->of_node, propname,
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
+	card_driver->controls		= controls;
+	card_driver->num_controls	= nb_controls;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_pin_switches);
+
+/* REMOVE ME */
 int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *prop)
 {
 	const unsigned int nb_controls_max = 16;
-- 
2.53.0

