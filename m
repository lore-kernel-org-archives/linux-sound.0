Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813292;
	b=rZXKPTzf4f5j8HWBzJ8VATHdLGXrnz/g3uJMOohYNJHGwop+qUMqxDwrpa5eVWvNq4oG
	 c6Hq7zGsofl3+yURSF2J0Z4QyafAvQMBIn+z9RQz35p5mQi0jWvR4uU9t/tWvQ3tUoqOE
	 F7ULRTj6sfvX/9QEL8V271MM/Ni1mvUbD1Jxl0r8Gskm0cnsisiY4Ahe9uInQ6DM/g4pY
	 bF8YOtVR5ViZGRTA5xsBkHQtduFqM7io64eF2SKzLUs8gQplGseEEwa/jhyp9fqwJcqar
	 ZhNYsobdcs2I0fyeNPtS1papfYkYGMXp/W+zhR+i51kUjfMELJIpIMGpDFxmVDq/xxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813292;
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
	bh=AU107RKc2sA8EF5xFtMIqnhm50EvIkv/iahgUQuf56Y=;
	b=FgO0x0d54G0+mix+KehimYm2UBVYb60XNjwhQg+9/0SyvT15sN4JdLHkaj1Yql24gPTy
	 IzPgBhW2HzcOdkc4cbNBn6l9BAhmoumpw2P8HMoNrh4tbGR7C/f8BJNLN7lnLZVRpJCKK
	 fVILX6MkvNZI+t2xpSAa9tA16HkSX+BWFFsiiWqNpj3MUkonAPC1CFCJEFVpu3yjgnhb+
	 4kKjZ2NNBTixM95y/YHUmW9BwI+IYHEpKLsCQjVMvl/JyHhYy+fNeXbZ+AgK4yJ325iXn
	 tIbrfRS6MP0737I1LRo071C+eo/5Dfvu7u3Te0JKB776B/0jLjynAltjh5vPh+dNeRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gYq0Gfwd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.24
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010024.outbound.protection.outlook.com [52.101.229.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D33606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gYq0Gfwd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QfeBoPuHcxNw1Kl5ErV5qjpxisTM9SL5s19Fbm5763WFcf+D6leSbO+uK5UKLJ8n5a3kwors+1Ax83c9sr3HwT9MQl8BCfEGFpfh5LbTgRR8b7nSJLsoqT+71rguprDRzesw6BS4AxtZB8tZSeclNHeC/+QC2gKXeZLEdyRmo0S6ZQS4YoX0IlBY5o4vM9erFTh9Ld5LBjRRtI6ZvZGaIptCbZQquz8mxiQ4LQ/ti6Z6TlM7e0RBJybNbxm9AYuT5PniZZjSwvYY5+E89+c7bpxBBN9qxcFK8ra2IkA30bvJ9vcMNcl6bcTdsxKD1QMWZ8MNcAatnYga/6Wf/+A1ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AU107RKc2sA8EF5xFtMIqnhm50EvIkv/iahgUQuf56Y=;
 b=RC8U8D197+ahQvG/VPESaNswzdmSsgprlqgVCP6ZjO/AYrP2fZhhC8x64FFNxNYmhy/e9EuE24eSk+hRzE3xwvnlnBYO1KyF5IuxDuw9KsWto1KrrZvQeisVzDauER71PXpc5r/Gtmqsc8Ra7RUFfU3xOsGBeE/8tmgGzk0wVcU0FaZvPJyNREER4QYGOkdlEPA8I3YB/bdaYnMk+gYVL11v8+4E3o09wkdjOJLIBmNC7ooxIeWPI+PMZXkdzJF61QjC1iXKoYBmB/yno2MeTvDHKjCOAtklgfKRLI1ujhe3yEkodz9zQ/r8RfOlTzm/dQLn6CGBexsIB5UXbOjeGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AU107RKc2sA8EF5xFtMIqnhm50EvIkv/iahgUQuf56Y=;
 b=gYq0GfwdalCUV9kbbYVbo7aEY9//0AxJlaVdJLK011Xa27JKVkcdi71e23UFPf5d/LvbHqWdwZQW1ElACrRAZVSfCQAPCOmSBmsQ3XRueGjebthmty/CJFew/811dD04xcUwv2suRs+jn9vZWWUn83DWZKY/UwEhnMu54B3Pmhk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYWPR01MB9678.jpnprd01.prod.outlook.com
 (2603:1096:400:230::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:34:50 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:50 +0000
Message-ID: <87fqvrbhee.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 14/26] ASoC: soc-card: add devm_snd_soc_card_register()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:34:49 +0000
X-ClientProxiedBy: TY4P286CA0130.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37f::8) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 86869c7b-288f-4368-99c4-08df5efa38df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|261102130727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sDM2IlvsbmbykYAGpZ5S0IVGPSQzQJKIPX6TdjoEKfOehvI0sX9CkkJlD7C3oolDdB7cNWuyJoXGembNc1yVJ0TzSQMxwrdoGP3TXBx0cSl+E0DRacuoWwnGUHz3hz4rTvWcxuU3N/YihJRFEZpPbzqiH6nogJPwsDSS0f/IhxtPNsHoeu2EDgHnq9bzc5y79hZlcMCDZj/yNCUTKz/vUCqjMrIrtpIKvvRe06W/Hrb046NVLZ0JW8iDgL+DAYHoqkk2dOhJbWh/iKtFCtbwETgfdD/O7UJFfEzoFtlO5cROqOQXoAbP1O4/sOm2aISBttRnMeF+Hm/HQQ17oit39FTvNgJta7HWkWEOL61UtWfvfXFlc6wGCoI3iP02496BlN0zkEGxgo39Wk7CJqE5s2qP0xQCDP3EgS0VTOW2TJs7sGxugq0KUb2RbS2Q/pUVr4hQmCSVBpsdtZ0y7l58EHtIGCbeRvbMEByozckXMZhxAbKV44qFXfiP1HHwwUPo8UhDX7pyOKv5VqS1bNIaLBDaBI6F0KJaqBPNZRBgwDtkfmNUDeLsaonywy3edKYB1rKkaLTeozOzWu35Bg0mu4L+VtzrJRt0HblXmxBN2gaO2j/UaunLPuoL9VQsG3/DnQ/kCDd6+qBjTAO3JuZb/YvnmXpVFmEZWld3UON7kQP80O0SYzBfOWpIrg/+HULN3cG/WScLbRw0qyUnqamaoy7gsZNRj8Z8TWnBtfKILWY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261102130727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nRLwQuCYLWjDW7jyIjYsg0TEysZPLtIxrSzNTWnaoODEP917MOcQYt9mLp/c?=
 =?us-ascii?Q?4WFbej003iO50Zwq+Hd3pfJlNArZGAo/NckaqCKCUfq1OWZfgsSfFAEN0LUX?=
 =?us-ascii?Q?WfK9pVeHH+zJOprgDdmVmrrhB59u8gataY+2iPoyaqJwZJi4z8BiguGIIjSj?=
 =?us-ascii?Q?gbU0AZjp5ZbvI3lEwK5neKDZOvzhQin5gK7ABFneUkX9W9TqXT+oopb8gcKu?=
 =?us-ascii?Q?pbgG/daUzz1tYirzQRFdrxLOLwbjOd54WaoqBS2eUfbA//TKZ36AqebffbD/?=
 =?us-ascii?Q?OjH4BwSFbMlGFqUanJmWJN1+yC7aWmXNQCi5GbXdzQjoB7dUM0pDma2h+nGi?=
 =?us-ascii?Q?1c0Aq9BrHEHoC3g599VQ0IY8TACsQz6yDHigSY9XLgI34K+oiGSkt9jNSnAp?=
 =?us-ascii?Q?0BiRuF/cKzPyUEx6ZTrquHax4E20cP+jA9OXoiZPcXpHRuxMdbHedVyhL5Pb?=
 =?us-ascii?Q?dAqPlz1yA5rg2/i494PFWSrqTzJQMfxOFd6tz2Q1cNy24jU+Dxj2Hp2vhYYk?=
 =?us-ascii?Q?z1FJ1vtVagVq6v1nKr2B+v+sI9NXgwcRRV6weS0dI+bjv1kDbFvYubDy5FzF?=
 =?us-ascii?Q?xC2IILsQsfoX9zd+4Xw1zJ2l3wDnjjpUtVWx97l0cIqpwaIE9A2iKOAZnKeK?=
 =?us-ascii?Q?8zlphm/iBenaqmCayuss1AGe2wG4b7ygzbcPZ8bbM2nIlggcDmPP4YAtMboL?=
 =?us-ascii?Q?GHvS8Ukr2gG3pp01cys7iZsmOjjsl+EOy7ciLebIKxV/DP/9VCiTL1ZSO9My?=
 =?us-ascii?Q?fYzRdWhWmUV2uDTyj9AzJXyIbEXijvd5+c11WSFOAr5aC56b6zC3dAWk5ym1?=
 =?us-ascii?Q?m9ZhBh1B7dTbm8WhpUymuw0tYaQ9EpP+1b1ERuraVhq9gnMXUgYACuReIf64?=
 =?us-ascii?Q?Y5JhDPOX7eNyY1jJJoNeCcavlQOClEPGRGLU8PiN8We7xDrfN7Y3Kkd8rRYv?=
 =?us-ascii?Q?L4H8MSuDv9ceZqSXKXSbLxkTs5amE3/3q/I+h5RdxT/gmPBQRVGJ+ir926XI?=
 =?us-ascii?Q?Q/f07okhncUwxsK8lBN0eS4AO3do0DL531W22v6V5zbOGAdAmcZmhiw6l2lG?=
 =?us-ascii?Q?FHm2P+Bs8ZMTYlNsKUP6xWp4sO2zpw2HgXZSk3VGmr5WYvbProt96GbLRofF?=
 =?us-ascii?Q?4UkpLiaRovbbzou3nc5jSKQuECty55oPCK3DzX/+w7t/pVZwKr8mcaQTfIo/?=
 =?us-ascii?Q?i6dbf09RSVhUzXJd7tbeSUz26JGU7w0UxoLPzw77XlQJiMOC50mQIWVI8cfn?=
 =?us-ascii?Q?ev4IiB3vWMFCcUz2mpDZ8yElwn4IkCetW1dWQRo0wwVWJ0DJX9IPTMpnjOZv?=
 =?us-ascii?Q?NOHeBoqt25O677G9BkkFD5B1z428PKXBz/7I65Ualu1lMc0kfaR0NpJja4nB?=
 =?us-ascii?Q?+3zdLeH8nXwdX8chaqCH1kvXmCNtZrsRmGwbkqL7TydN7qIfzmSK0CyRvU1n?=
 =?us-ascii?Q?oy5WxsdQy+t8Gc7pAETSHuse9Wa2sntbaVVsdSMSw4/hBFGRbJBTiH+K99Xq?=
 =?us-ascii?Q?NAifVnhywhuOMJxCoMZYAki/++zS6ST0QRDkbRrUTicsDltecUzXYXAbL88f?=
 =?us-ascii?Q?2RH6O4SD6hpV9sZ33zryjM8TQ6+E+32D0oQiIU9O7M0otC1F3wHWNojRk8fS?=
 =?us-ascii?Q?4Sn7NIphTDrEmmU/aV67DT+ip/dxDhWHfc4mJFuqo2ydtTUZifaZV1+Md1Dq?=
 =?us-ascii?Q?Qe2ZkvocNdc8UlgikrWxvNMHVh/8hVvCONFcLTMGM4o/axOE+L+wNIRlWuRk?=
 =?us-ascii?Q?5h7NJCi2BBO6f3Sn6tuHDnweT/hIJO9SOfQZWreaARbyD8aL4aJq?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86869c7b-288f-4368-99c4-08df5efa38df
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:49.9723
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cISwxaiueb7FqGcI35eyTg8mQ/pxqgEPPtDFGQoSJ6pj5df1qNcj2ViGzG+tLwcQPO2WBP7la5GPZo9q/JtH43Iv+ENMh9LhiRHHuWStJ8BFORtx6ilRNjEyHQHyxcGb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9678

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Component/DAI has driver, but Card doesn't. We uses Card driver
when register it in new style. Adds new devm_snd_soc_card_[un]register().

Because we will confilict old/new devm_snd_soc_register_card(),
it uses devm_snd_soc_register_card2() for now. It will be replaced.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  6 +++++-
 sound/soc/soc-card.c     | 20 ++++++++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 6156618a298b0..f5fed98cd3e45 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -100,8 +100,10 @@ struct snd_soc_card *snd_soc_card_alloc(struct device *dev);
 int snd_soc_card_register(struct snd_soc_card *card, struct snd_soc_card_driver *driver);
 /* RENAME ME */
 int snd_soc_register_card2(struct device *dev, struct snd_soc_card_driver *driver);
+int devm_snd_soc_card_register(struct snd_soc_card *card, struct snd_soc_card_driver *driver);
+/* RENAME ME */
+int devm_snd_soc_register_card2(struct device *dev, struct snd_soc_card_driver *driver);
 void snd_soc_card_unregister(struct snd_soc_card *card);
-int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
 
 int snd_soc_card_add_controls(struct snd_soc_card *soc_card,
 			      const struct snd_kcontrol_new *controls, int num_controls);
@@ -254,4 +256,6 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 #define snd_soc_card_get_drvdata	snd_soc_card_to_priv
 #define snd_soc_get_pcm_runtime		snd_soc_card_to_rtd
 
+int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
+
 #endif /* __SOC_CARD_H */
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 94f78a6c8bc31..cd4c640f82476 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1501,6 +1501,7 @@ void snd_soc_card_unregister(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_unregister);
 
+/* REMOVE ME */
 /**
  * devm_snd_soc_register_card - resource managed card registration
  * @dev: Device used to manage card
@@ -1516,6 +1517,25 @@ int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(devm_snd_soc_register_card);
 
+int devm_snd_soc_card_register(struct snd_soc_card *card, struct snd_soc_card_driver *driver)
+{
+	card->devres_dev = card->dev;
+	return snd_soc_card_register(card, driver);
+}
+EXPORT_SYMBOL_GPL(devm_snd_soc_card_register);
+
+int devm_snd_soc_register_card2(struct device *dev, struct snd_soc_card_driver *driver)
+{
+	struct snd_soc_card *card;
+
+	card = snd_soc_card_alloc(dev);
+	if (!card)
+		return -ENOMEM;
+
+	return devm_snd_soc_card_register(card, driver);
+}
+EXPORT_SYMBOL_GPL(devm_snd_soc_register_card2);
+
 static const struct snd_soc_dapm_widget simple_widgets[] = {
 	SND_SOC_DAPM_MIC("Microphone", NULL),
 	SND_SOC_DAPM_LINE("Line", NULL),
-- 
2.53.0

