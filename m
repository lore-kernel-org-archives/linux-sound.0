Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880804;
	b=mpSZM1a4WGBKmSqnUbRlUrbR1GwWO+2t3+2QUoi0RvLQdp7mUNoLKruSG6UWg5vsv+ro
	 i/4LzXKEwq/M75g5ERI+y28cVtiYk+fi9Hb8MDda8oQtFxnw8qYAeRJ5zT1JBIvnq2HYP
	 SFy3L9Qifq9b2HskY7RUH/bgweJ6ENJvh0HN/o2Lbh6uVpxsDiYeDhdLQ8MupziNgayrZ
	 mcV7fbbPtvv1O18ec66m82Ew/8RlQeJJI0fZa7yNNALKbY3XUWLgXjXa6wlMe9zveiR3L
	 Y5fWj14ufp/IKnSWi69f002lCstQZnX9rjwL4ib/d684PX0rwq0veGJy7wBbKrq7VkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880804;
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
	bh=UFAi1kBHJhiOPYOyBw87b07Ns47WFRn97/Ek8BplamU=;
	b=kCRj6IAbx0QVlu0EPxNRDSOhhqt71yMXiRzhtm3nDtvOZUGavGZ+JhQVRhKu+fOZP4Z8
	 G6RIepLKxrI5CjHTHou3WTv34QL4eCQIkexZhm5neHcu5cScKpWeOz8BZIvrLlGFNkmkj
	 KMNdQtTwGPSyFFIXD+NGdONtqisbgiZWCxTJgQYm0QNol18xrmEd6qZ8G3nD2NjWt3qns
	 y8IphAxsxzgpxysfa04JcEHrJINc8Mqb/b6nS3lvPdJhk05x2pgb7L/NVVZRq5afoPD97
	 TQ2R9P3T1ShRRnJ2kmjV+fzZVM0rVy+M/1O70IP6fYPlulfZZLU5zv9lHmzxHqg+oEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GCTV1aT5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.42
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010042.outbound.protection.outlook.com [52.101.229.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C6F606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GCTV1aT5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cSH5WzWloGE+5j03BPM91E5AhxQj3+wGRSGEDG1ozZT29ZE47C8npmUp82FuYjN5ezimBmZQcRit5LHqcg1KSPnLQCIZam427QJChE14/oYw0KeETXMUiB4r6hp0vIpud/1QRgffFCn6quvB7zMQ8HA9Vf9S2U14wcnaLyHiYJTa1/S3jlQYQYSOUh2SBjYhQzj/3p01GX3WcTfWqMYmdKXjhf4jQHAwpdQVLVbKc0pxzIZdJFczdryrpiHLesKTy5HVerVmsOYGIY40XfUR+eoDMtAR6+K3ZiXvPUxhEekAInF0PhpB9pEvEBHtMHVXAsiumoXpnwo833y2yYOiFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UFAi1kBHJhiOPYOyBw87b07Ns47WFRn97/Ek8BplamU=;
 b=ynofn8eiPUXfZxLmOXNFXZkywKTtZ+SE6zGR86w8hZhlWOtjluSDyCttIwazvA3cHq6D51eR6bdaxk/F8UKqI+YtJWtv3A+TF932hrOTlIinHx91HvmEVjUYB/8P+d6Xni2gZj6HChWnAsB/OInK/Y7QVBEOicrTkAYtRhP6CD4MA8ChWydf0MbaDcK4T5jpn8/lXv4K09UuoWUF9JFInvlwJooiR/jBMQHN3NtE2mRFt+U/Hu+2WvumspDNDBI4QQIoz+PVWgEVpGjd5wxAZGF3Ua0EitS8t5PFqAD875+uJw5YyQiQETdhliDVjuHHrWC3AqOl8eyecq0Rbjes0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UFAi1kBHJhiOPYOyBw87b07Ns47WFRn97/Ek8BplamU=;
 b=GCTV1aT5SuuZ5pcnvIvzqP12FPfvgtU8PAcJyDM/l0QCut5s3zSzAI0pACGWdrsHG9l8lTYvKvjlHVJ8CQ89WX1/7ae1W8fyzLq39LFKZnPaur4gx8wUw7ZEdSyOjxaUx8XyKZSoln3rPt/nCjQCkTRck3o0nZ5KpVifnlA+yLE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS3PR01MB9607.jpnprd01.prod.outlook.com
 (2603:1096:604:1cc::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 05:33:21 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:33:19 +0000
Message-ID: <875wx14s4h.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 19/23] ASoC: soc-card: move snd_soc_of_parse_ignore_suspend_widgets() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:33:18 +0000
X-ClientProxiedBy: TY4P301CA0020.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2b1::12) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS3PR01MB9607:EE_
X-MS-Office365-Filtering-Correlation-Id: bf93f88e-2271-4936-1a04-08df567f18f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|52116014|1800799024|56012099006|11063799006|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261009223027099003|261021123027099003|261022105027099003|261102130727099003|261102123227099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	JPx+6isfML2T6Tv39DPv9soJ16+XuDxi9q6agnK8rq4I40MucTIXMeJiKRIGl75XnubliuMPximNluTs0IYt/+yl+AJE2ZWXs5HHsCp7pYpsvJ9P/+dydUhvJHcWUa+oF9d/axPBHjGMCLJuflxV0bWEPAzjR7q7DASiYy3fx3V6UJL31xAD+SSfWneQAHIt7U9E0r6Lkp104BPk0CSWVTWBo8XBeZOzHZ35+GzfIu2vmiPt+TbIaKlMmfMxXD0MT+IHhKfPaXibzptaWRRc+8+WR0rm/PxfZMp179BwyVBH6SMG3ygMFfsb6Ta2xogEo6hnNJfwBrlsVoN+7oJ7qbl00COqHSAUk3KxdjoDy4m0U/o5qTZrHfcxbmCooIkHvktbtSV2lJNbsWliA19eXYtTm9YeBl9YUsEJyzgDg088t96KYt/VOgqRtLmG4Z+8XSkq7Mvpi+Y3SpGtXO0ezWJyvv2MLtc/I9A0yzvlwKmFgyd994D8Pz/glAS/9oLUlYeflfotTiRBTrZp7gYjaEq2DU8ajy5vxKa6f5qvgCJKGg7uUsHOHNclM5H5GlvAT9L+IY0wGmaIan9PHcBIML2kyhaDyE3oUujlkUbeisPFFfLeHSVGjT6K5TvIcAdI5rYpFv7U+LixlqlpciWd7OET1Qbn0K1q3dXK5YkSY+R/rSjC2d0fAq6+Wse0iYImJmrk8608iZwvLca5el8OqrkzmobVywmN0ZE788waCSk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(52116014)(1800799024)(56012099006)(11063799006)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022105027099003)(261102130727099003)(261102123227099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/kF5RJjD9AcLC9769+B+f/QEM3hDhJtxFkPnYLNXzMEdAgzxywn/zUnoFe87?=
 =?us-ascii?Q?jD49RTlScsUxdjgsjmPto4XfEgja98TlP0tNoGLkY0CTKQ1+3UsmqivYmfxf?=
 =?us-ascii?Q?HGgFm5fktcV/zGHjTSJBw5layVs5fp5MZlm8ZagBIAWURKaH+Qm5+E5IqZmK?=
 =?us-ascii?Q?LQBwf72Ay17xwyGdazkiogOmKLXeFO1eqlIoTabrjKxHLGXfKQverTkJesAL?=
 =?us-ascii?Q?YWmA1J9qBlER6i04tda8QwmDodAQo2k3sHXy3UoqHylc7QBXITj72Jf4SAzt?=
 =?us-ascii?Q?uPfx9FsZQichH1t0Wayxl6YOTcqEPBmljPx97ZTs8Rk5LzE3q3tptpsneEIl?=
 =?us-ascii?Q?sqmDyCZ6qbkD6OVssGXPEhWYzmt7/d1YcMhLH07DguaSkjKGR8YgNK+VsdSU?=
 =?us-ascii?Q?LHrbhLtSXFg67grQQD+KnH03Inw14DI/ckGXMEdiKz1pPSGEg5bEGmJNUWyi?=
 =?us-ascii?Q?26dZUCmjieqG2d/eTTJIgER4Gw84tQhuh+qigTLf1JrUvNoKpk8NxeZKOC15?=
 =?us-ascii?Q?V54vzzi6gZC4sZ1L19B2im15HxN8FzLTiCa2mFphxFzWje/ulpgCQKOUMDFh?=
 =?us-ascii?Q?0HgjDELR20AfvOPqbkjGKlLTTadQFtLnEkux8K3eUY7kBgfecDQEuvvVVYLl?=
 =?us-ascii?Q?+fQzkl8ITXNNfvOsmvE8dc6Q4ss3Bt2ey06EBTjSlwW8BXLjdEV3a429vdfQ?=
 =?us-ascii?Q?u8H2bmBxCYXlFAOwMNC/+kjg6wy1OeiQt0IMMVqUImlHNFHEvhs0ZmKZ/YOu?=
 =?us-ascii?Q?vBB6mTxW/M2aKUWaXqUqdOsShSx4bl0GHXZ6/j3vh+y0lAAmWIvsADrunHaT?=
 =?us-ascii?Q?bfGv0qb+3PKew07fP9ZDzIsrrCVVRLO5XO4DxtalYqhtgm07wXtG4VBwa2Dd?=
 =?us-ascii?Q?fwdCzExNOR48PexUliUqIy0y9wLiU0oPo7Mpa8PB8p7sl2eK7lr1mhT3MSGM?=
 =?us-ascii?Q?zQPP+asLkGUIkbKpzMpy3pn1V/Y21MqbqNiuDB5ezQUvXxSmCjb93Kke28y1?=
 =?us-ascii?Q?afL5g8wrmD57yHHKrxXnceOnzCxaJN7PuGH2xP+VDJq62Rxr0WBmCHLCTnIl?=
 =?us-ascii?Q?sloNc4yyZAuzLK6Q5zX6aRoVekyaNHkoU4Z3oX+fzn3GK9j5yZc31GGvMKyM?=
 =?us-ascii?Q?3AwZcDZb92h3kAE7JkodlV6kIat5liOzhj9ctnsHhfGuxi5XDLl7eY9SNJyW?=
 =?us-ascii?Q?hGjJZkexkTvNKrKP/uoll6maVnq++iEZSSvoEDt9o7CeBTNF3Af7H2QVzLW5?=
 =?us-ascii?Q?qAdKZlqav8W65EWe4Kfw9zn331ZV80dKnwuqkXrELLCgQnFf8ACHHw7+AJ1G?=
 =?us-ascii?Q?4NFMWuSxsb15xySuLcnYYEh4VCDz9A9/WzC+isdWtK5mbuIC5kVdRuakVm8U?=
 =?us-ascii?Q?2UdvNt23TWtTaQCBy751zQFSQAyDe7gT/ye5W5S8Qd2e+HpAr3Y1Jq9q0HR+?=
 =?us-ascii?Q?+Aad7pUGKzOfz2Ejjb08g7yP2riuabxHFsgChdaNL2ZhzM0tDlC5NcxDUUkh?=
 =?us-ascii?Q?rR7zyNu05aS/rpJfFYQ+zoTEG5wFkxh44YnHl4zlggsCfhx7p43NmJhXMzt1?=
 =?us-ascii?Q?M0xuENtbtq/TkffA7gRkSHgj4dF6NH8OSX3gHWw0b63elSppd3t82pvKvin8?=
 =?us-ascii?Q?QhIRzEtjmE3n/i4nKV5SrK1XGkHwoldDAyDPgooSbWvvYMfi8RbGGdRktQYi?=
 =?us-ascii?Q?GPDEPF3Fg7bM5SjAvL/2Sp9P0NhZNP/cengy4UFBtt7OFb4iUHw4q22IPi20?=
 =?us-ascii?Q?z9Tqz8kf57ugPGnmSoNnZkRgm5ZyMRbLl5CIMgOMjsk9XNXY2xmM?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf93f88e-2271-4936-1a04-08df567f18f6
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:33:19.0149
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yu2bLnXEeuFMR8Pgy3aGYcRN0gJQkNrAzKIw7s+yQQ/pyIZSPN67/DdszqZjNWrzrWxkGnSl0sxvCl9tWdLeTuDFwOpLCuxzB87lJ3I8EtSD/yDBi8XZs/Q6gOmu9q7f
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9607

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_of_parse_ignore_suspend_widgets() to soc-card.c

It renames function name
	- snd_soc_of_parse_ignore_suspend_widgets()
	+ snd_soc_card_of_parse_ignore_suspend_widgets()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  1 +
 include/sound/soc.h      |  3 +--
 sound/soc/soc-card.c     | 38 ++++++++++++++++++++++++++++++++++++++
 sound/soc/soc-core.c     | 39 ---------------------------------------
 4 files changed, 40 insertions(+), 41 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index b57f0de849256..bb373ae488eee 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -53,6 +53,7 @@ int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 01dbed8b9004c..63a0c90daf40c 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1287,8 +1287,6 @@ void snd_soc_of_parse_node_prefix(struct device_node *np,
 				   struct device_node *of_node,
 				   const char *propname);
 
-int snd_soc_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
-
 unsigned int snd_soc_daifmt_clock_provider_flipped(unsigned int dai_fmt);
 unsigned int snd_soc_daifmt_clock_provider_from_bitmap(unsigned int bit_frame);
 
@@ -1414,6 +1412,7 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_of_parse_pin_switches			snd_soc_card_of_parse_pin_switches
 #define snd_soc_of_parse_audio_routing			snd_soc_card_of_parse_audio_routing
 #define snd_soc_of_parse_aux_devs			snd_soc_card_of_parse_aux_devs
+#define snd_soc_of_parse_ignore_suspend_widgets		snd_soc_card_of_parse_ignore_suspend_widgets
 
 int snd_soc_register_card(struct snd_soc_card *card);
 void snd_soc_unregister_card(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 65128a7ca7617..9a7a78d00b05c 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1568,3 +1568,41 @@ int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propna
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_aux_devs);
+
+int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname)
+{
+	struct device_node *np = card->dev->of_node;
+	int num_widgets;
+	const char **widgets;
+	int i;
+
+	num_widgets = of_property_count_strings(np, propname);
+	if (num_widgets < 0) {
+		dev_err(card->dev,
+			"ASoC: Property '%s' does not exist\n", propname);
+		return -EINVAL;
+	}
+
+	widgets = devm_kcalloc(card->dev, num_widgets, sizeof(char *), GFP_KERNEL);
+	if (!widgets)
+		return -ENOMEM;
+
+	for (i = 0; i < num_widgets; i++) {
+		const char *name;
+		int ret = of_property_read_string_index(np, propname, i, &name);
+
+		if (ret) {
+			dev_err(card->dev,
+				"ASoC: Property '%s' could not be read: %d\n",
+				propname, ret);
+			return -EINVAL;
+		}
+		widgets[i] = name;
+	}
+
+	card->num_of_ignore_suspend_widgets = num_widgets;
+	card->of_ignore_suspend_widgets = widgets;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_ignore_suspend_widgets);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index a54fc7a1df0ed..31910fb7e65a9 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1377,45 +1377,6 @@ void snd_soc_of_parse_node_prefix(struct device_node *np,
 }
 EXPORT_SYMBOL_GPL(snd_soc_of_parse_node_prefix);
 
-int snd_soc_of_parse_ignore_suspend_widgets(struct snd_soc_card *card,
-					    const char *propname)
-{
-	struct device_node *np = card->dev->of_node;
-	int num_widgets;
-	const char **widgets;
-	int i;
-
-	num_widgets = of_property_count_strings(np, propname);
-	if (num_widgets < 0) {
-		dev_err(card->dev,
-			"ASoC: Property '%s' does not exist\n", propname);
-		return -EINVAL;
-	}
-
-	widgets = devm_kcalloc(card->dev, num_widgets, sizeof(char *), GFP_KERNEL);
-	if (!widgets)
-		return -ENOMEM;
-
-	for (i = 0; i < num_widgets; i++) {
-		const char *name;
-		int ret = of_property_read_string_index(np, propname, i, &name);
-
-		if (ret) {
-			dev_err(card->dev,
-				"ASoC: Property '%s' could not be read: %d\n",
-				propname, ret);
-			return -EINVAL;
-		}
-		widgets[i] = name;
-	}
-
-	card->num_of_ignore_suspend_widgets = num_widgets;
-	card->of_ignore_suspend_widgets = widgets;
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(snd_soc_of_parse_ignore_suspend_widgets);
-
 unsigned int snd_soc_daifmt_clock_provider_flipped(unsigned int dai_fmt)
 {
 	unsigned int inv_dai_fmt = dai_fmt & ~SND_SOC_DAIFMT_CLOCK_PROVIDER_MASK;
-- 
2.53.0

