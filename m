Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394943;
	b=z1LscWqXdknegb33ZWw3u42mLzARTJOmkHJE7hzNCvDpNc/nUunCQjiWUIhiwUYrBpb+
	 Yo+Gu13VH/3FI24MV2ERll44q6t/c3LUWCF/KW9lMa1u8YTzC0UzcS5hN2Kz4iVAIYvEj
	 8fZwyyVveh8CtoVlsPCRm8jEjFKXxXzIDq8eIHU0//a+rBqcHs36h6nYSuIkvkI8rx005
	 Q/+2PZZ5+M6AhWts4mX7f+y4fwYtkwFiB6F+vgXnpOLyvGHtEGUisbC0SFTy+JliHPbYK
	 V3TWjkTzFP8/G7lTObnTUAxGaX097SA2+ibeO5tPyJhE4rXp9/u9dfYwXl7D66fapUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394943;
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
	bh=MuqWIaDfns6TgM3izH4UcorGynFv6vsmbClO+z411GA=;
	b=Mz41FUeQ5okERMcVpQ5S1rrFYC2+S25w+24gLZ66y1R9lyASCFnhDCu60+kA0L7OpX5n
	 otvN+GmK5NKtnfLDcSTHcqkSV6Q3Fgs5oYGwSxkEiJ8cyEk1/y+rydlz8mhGnmnG40iWS
	 jQU8J2zYSTYlBv+eS6PQjLKr/HXK6gY8LQrBTBXP64Sm4uLQs7PrPJAk3bUvPKTD8pviS
	 SyLTuPlX19jde9CZ+ZoWXwwVQf4Z9dJhg+73LoFyfX1VOEkDE5/jmP/OBLJyUq4igzOfV
	 t51WwVMWDyetYKE/AzwOfy68oWNlDHOFQwYIGNIpw0Z5YCoHiLYeDTg+VQxOczLDYww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=oyWezNP1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.41
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010041.outbound.protection.outlook.com [52.101.229.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0FA606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=oyWezNP1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ooU0C1St3TY95+gAyd/algNCpA3D8/1FvYSgtN9wW0iyQyiCxD9nI8tCgn6oanX5NiQt9q6q422LxMUuN8+nbzXRsPLvpB66EjU1Mnrx6f/CuELqajaYrZGgMHFccT4KU9oWanmmQCruq4leyGme5/tpjTr+mNoolJ0ViUavaOB03q7AYDmHCtzxsWhPncx8evJtVC2N5WEWvxO3I/TY+t1uUG+0lfTW8U6ohrZkWDvnU2YWbet11k6j/xkvSjRVbnyevi0tr0k3ljTwNkYGSfTQWKfi0EQUqKSJl4yeYFZ7YTTTfFLwQnlqX6kMyhL4oKYHTN9Plm7yUG7WiI92rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MuqWIaDfns6TgM3izH4UcorGynFv6vsmbClO+z411GA=;
 b=v7wc7LAzaFyySrz3mRV/AO5MDt2GYwrYcIx1BddJII/0XniOclDuBT4aIP3ORnO3VpbxLcuoZUtqoi46H3ZAk+4OzZ7pfBzqYd5G5+JXNEgXXhCTFtCD2RjLVSG8psGswEVQobVZQI9nv8DHbAye5GQphRa9ESp0l/JTwHuzFhiF5rK4AWPN1DKf6FKUjxyf3imAfsFvrSaEFJhSWdAnqcJhaPJAVd+yH/5pbJsT70RPlId/igXU+VGNnQVaKu77gFPVTs4u1YVzYirIfqHOzdNM3mpy2a1vi8ty9L+S25QQb40bpbV3f3qMuAc6NWljjtExyUJhLMPYMyqqjno0MA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MuqWIaDfns6TgM3izH4UcorGynFv6vsmbClO+z411GA=;
 b=oyWezNP103iOgOwYPaN0tvugJXpxseEnCRiVm+nYHO522m8VYRK+9Rv4Yy6sdDx0CuvOg+T6VTZKDUTXmyo8rnCpMM5+nFENY/TlvJUsUKJoYHbGX/mPeTuHcIPOkowbOQhXCnrRClLFLwzJzis3NkDqeb9hPyKfSNizR5kRJvY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:22:21 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:22:21 +0000
Message-ID: <875wwtzwg3.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 18/26] ASoC: soc-card: add snd_soc_card_driver_of_parse_audio_routing()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:22:20 +0000
X-ClientProxiedBy: OS3P301CA0050.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:604:21c::20) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 435ca364-41bc-4312-4f7f-08df5b2c2d6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261102123227099003|38350700014|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	VxNDdJB44dacvi047xHzqiPzQB6SzkNDqxTknBI424bwKDcPyY+xmfx2PePaXvmf+HqrulKd6XMtvAC4g9iNqrqGIEtZt+OeiPKmCwnN4xioGnwN5encR5fk8tN2QBSkev2FnoYKi+6GrQ96IdTmMI0ZcbsomZ+yYO1muC61h4vUGI5fsZttC+54eZMmBCn9XRc2YoU2BCIzd3ulIV5qN2o9rZDZMvdkdtiN+zvPv6UTATQVKZ4QvMdoS99Poz9/BWdPPM1AkooOzmZ/KepMsi59aZZsxZFodd443VXAUC/yqWCmvTXNl50wHgo6pPylMq2l6N/MMfip0pkcXtiEj9BGOy5Zmn9QNVvkOYrywq5hMU1bkSPFujYc9JaXBdlJpALhwdR0WJBp6zgTkTrsTccva1JVHHDaXEXbFsbBKLQx5hm4Ewx7xXGS1UxCZvYKHcfiwoy4xR4OnVKU+pF2Hbtb5JUJU3sEF9XXqjTSrv8/4AQGjP/2cHr2ZuwZdSOQn59Ps4Wat7Xu2dinIS/DszLQ1kIUyqw2gqIaMB0xB5eyxerdBqhNiKyMtNDhfNEhD72+P76zlGwV3gIA8b1KswhMfGmtBT3NZq63UXz+3hJpvikxi5Yo1XwDMuRr5waM4IvSP+FsezExWJIGVVV7cUZ+hiU1nkmrdIUEXuXirfesPMRaY21Ha8pNQSmdzOpo7stEGx2pXwPtDslIlDCk54QoRw8hqDyP9CyIh3HSS+8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(38350700014)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tCSI7GXUfRtwiDDxxjpNLbG7YTqu7Aevaq8K4f6BEmbMEjsaJ5W3+dK9kKRs?=
 =?us-ascii?Q?1Yp/baORONjiym8gcAo6GPINDKfvN2YJIpyvbHV/n8/5yUmbOrDXlqnY5L8c?=
 =?us-ascii?Q?4fMmb74hqwrzstfNp8G+Y4GbFLAURqop/vC2UarYUg1GWh1ZGlhjrQS+YWTq?=
 =?us-ascii?Q?2oX9TC6A+zCK6uoH9An6z4Yhs5t5CovlPvx7xneXwd7z2nbMmwheajA5O92O?=
 =?us-ascii?Q?2OT3fsDZw/ZvIxlXXYrXEMIAETnOPYIhUeqQsdWKnQ0x2ocysWRXAoIhqB/a?=
 =?us-ascii?Q?sKec0mauieAj5ugzVDhSdRBEXahRlDuRzuE3cTbuhtXs6SVXttQ07oGC5kNZ?=
 =?us-ascii?Q?W4ScjGZrMYQzLHQY/NRkpRB3a4q/n/b0f9K2RiPxkTZUB4HFETnMwP+mogaO?=
 =?us-ascii?Q?B/2XLsR+DtEh+pkJymYdRp1nk3B3WjiIQZgImrsat977/tevidT5SaLgE/9u?=
 =?us-ascii?Q?0iFxbXdPGIvur4UWn4niOfNHUPr9F1fywhOneAwJ+EXJ8OdbN1eZVZAsRSwg?=
 =?us-ascii?Q?/6Q9ZEzMgC+BJ8/65Dn9N8eDIjJFO7wJtj9WFh4YiWmfPLfYM9h0uunyjUcH?=
 =?us-ascii?Q?nE35bZYn6UUO4NbGwkDdG2oYia0HjsnwuVYRXGnfyZznwdhvWrhKteVUQPqr?=
 =?us-ascii?Q?9x4p2ofra5m9h0oTVHFmngK3QHt27KXbzlRA6bHDFH9qRAZG3IFBcIR4ipln?=
 =?us-ascii?Q?3/aNd1wH0hDtSdHfOxNPy/WHo5nFCBo9vAoLeVgBM43co+EeBMKFVY81Do4Q?=
 =?us-ascii?Q?BB1FJXWiYn5SA4AB30FbYCO6Ae28EhZlAUP8GgmP4F8iGbwLEyJMAN/4xiWS?=
 =?us-ascii?Q?bpxx30kcT8KxzTiuoUEVz4v+a4svDloh8pexGbvRtlup3+5bxuqlCd5EwZeb?=
 =?us-ascii?Q?4M6VZnspzIQy+QuIgHjvhcrGx36eoDAqq2Wdrgi7fOFKSpvdX3aoV1MUnY4K?=
 =?us-ascii?Q?TOdJUACFIZuVE+4unhk8A6A5hqzOEdmvRaJ5TFbT2U8BMojbkNhJ2f9jIBP2?=
 =?us-ascii?Q?pVsmuF+6A9M5t7aq3sbOVRDqfwcItBzanIYsFTW0ZlUURnEP27HItM5+eIr8?=
 =?us-ascii?Q?nTzqwOdYECog4vhaA23fWkkVXnNH3VLy3rnwUYw+rZkBi6kM+DTzbxfrjmHW?=
 =?us-ascii?Q?rUo1YWmFs6WqM7tqHXdNT4/ua1BIWwgKdDO7TTUC6eJ4P7ZWcP1T07aJgABx?=
 =?us-ascii?Q?8zKtaefp3U9Woyvg0rBFUYoDh3O93ATbfmtfDFZu2ZEO38qkf8aOnxwc+tUr?=
 =?us-ascii?Q?6iobtMUG/3gO1Ec7oawsB+iOfPu55HLi6wCcETiO2FN2M7bnbVAa1AbUhsX0?=
 =?us-ascii?Q?iHwWoT5QthZGeQbvWabCSHdqaZGedu4cJVyA3q5pC8algAwVdQEJv/uHMRcB?=
 =?us-ascii?Q?9pTADNND1MKRMlpxKJyOU2RZG5V4AXmOGb66m3hfpEclDJWBYBFwezBykRbC?=
 =?us-ascii?Q?rNThqAAwMBrys12EunKXKUP29bUP2spHYPgEBJkdWjz9q/GqY5lz6A2Ow4lh?=
 =?us-ascii?Q?kQ0SaIDxyyUS3FUdkVwSfDHD3Pe3GSeFGmfRN44nQhvuSsS3E7ajMYgSdnTQ?=
 =?us-ascii?Q?GxgoKeCYLRL7r2SiT7t7peOqchPHs5i9ywPu9sdeMc1Udjsv8irqEOFAOrp6?=
 =?us-ascii?Q?uITG508egT5x7qZoTRk0bfppJa9x+Qr6NAdhZvaXEM5i44g4gVmeofPCTSI/?=
 =?us-ascii?Q?I8o7QtBY9H3yevID52WJWemrwZUqvTodqCA6X0pKPsyCvSdIDvv7nnpCpDvQ?=
 =?us-ascii?Q?UPAbLcRjHx2m3JKpyzOzFaeeHgvsFk6NmU5RxWdF9iOsOjoQZzy/?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 435ca364-41bc-4312-4f7f-08df5b2c2d6e
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:22:20.9627
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h/bfX3HGArDfUFge+LGqou0stc5VGlXwUthJV71Bh4FE5HnQhL5ug1wYYgZJaXKUpFbFNp+/r4YBDPxjxTNUcMU95qvgrhee5NQb33p4gaehTv/X+nXVRcbu7bBKVNFk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

soc-card already have (A) for Card, but card->xxx will be removed.
make same function for Card driver (B).

(A)	snd_soc_card_of_parse_audio_routing()
(B)	snd_soc_card_driver_of_parse_audio_routing()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  5 ++++-
 sound/soc/soc-card.c     | 48 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 52 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 48ade85f6ff97..9c6bd84ac694e 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -141,7 +141,6 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
-int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
 
@@ -154,6 +153,9 @@ int snd_soc_card_driver_of_parse_simple_widgets(struct device *dev,
 int snd_soc_card_driver_of_parse_pin_switches(struct device *dev,
 					      struct snd_soc_card_driver *card_driver,
 					      const char *propname);
+int snd_soc_card_driver_of_parse_audio_routing(struct device *dev,
+					       struct snd_soc_card_driver *card_driver,
+					       const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
@@ -265,5 +267,6 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
 int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
 
 #endif /* __SOC_CARD_H */
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index ee3d3464beafc..92c5d7329007b 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1792,6 +1792,54 @@ int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *pr
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_pin_switches);
 
+int snd_soc_card_driver_of_parse_audio_routing(struct device *dev,
+					       struct snd_soc_card_driver *card_driver,
+					       const char *propname)
+{
+	struct device_node *np = dev->of_node;
+	int num_routes;
+	struct snd_soc_dapm_route *routes;
+	int i;
+
+	num_routes = of_property_count_strings(np, propname);
+	if (num_routes < 0 || num_routes & 1) {
+		dev_err(dev, "ASoC: Property '%s' does not exist or its length is not even\n",
+			propname);
+		return -EINVAL;
+	}
+	num_routes /= 2;
+
+	routes = devm_kzalloc_objs(dev, *routes, num_routes);
+	if (!routes) {
+		dev_err(dev, "ASoC: Could not allocate DAPM route table\n");
+		return -ENOMEM;
+	}
+
+	for (i = 0; i < num_routes; i++) {
+		int ret = of_property_read_string_index(np, propname,
+							2 * i, &routes[i].sink);
+		if (ret) {
+			dev_err(dev, "ASoC: Property '%s' index %d could not be read: %d\n",
+				propname, 2 * i, ret);
+			return -EINVAL;
+		}
+		ret = of_property_read_string_index(np, propname,
+						    (2 * i) + 1, &routes[i].source);
+		if (ret) {
+			dev_err(dev, "ASoC: Property '%s' index %d could not be read: %d\n",
+				propname, (2 * i) + 1, ret);
+			return -EINVAL;
+		}
+	}
+
+	card_driver->of_dapm_routes	= routes;
+	card_driver->num_of_dapm_routes	= num_routes;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_audio_routing);
+
+/* REMOVE ME */
 int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname)
 {
 	struct device_node *np = card->dev->of_node;
-- 
2.53.0

