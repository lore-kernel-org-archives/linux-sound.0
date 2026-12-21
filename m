Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813303;
	b=CZUhS1mCIeH7wMdPls5g2r0/XSZEtF4gq75Alkd5FgjKPghE5/vN7IYbetPHyprGWQge
	 0X0zOQO/xILun/UiRrUrFsZU4T4uRmWkKJ5A3NPYIqAD2mJWBSZxT95SmWjlkfgp+u6bd
	 WcAO9Gko7WthVy/zmkgH0EjclS9MOLWhuwJMoGi/yAb+tjD6u+dTtgociMQbI6Bq6x95Y
	 UJvn1cvIHaCEy738zLuOKvc4gz5IWiQ7HDzSsWmIyjxxTVTer1R7P/vAuwBbP3NvrFbr1
	 vCAmogB2Z5/ENX9SRE0SExPQ+e+IKGS8Cq8Fzcq/dJiQffDVVDzB/UrPY4IE0F3V6yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813303;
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
	bh=Q0XN84jB5TAGHTBs5jstHbQ/Be1vb37Fs6CJTGIp/60=;
	b=AR66Q2+Qpj4xFgLmZ0pFzGZG1V8ubSi9FsdGfCi9VPg1A2ZLgIxTY75N060evQ91fTsZ
	 Xk5ahA/22bl3Qeo9bAI5jd1HJG9PJ55ZJqoeRGFX9qTSCyE1vFhCHN/ziiJZ+1MgiuhYa
	 bJycKUM0TOp3pkIDiRLNPz4PlNwT8bYAan1+1wkqBipAP0iJ7j4EId0GBwAPEcSBjbj+B
	 KF4ZV9byxTqmAG1g+8j3M9p41ocCQNJQXiXebsmu50VNTuTSALbg1s/YHhY9WnNptr0qX
	 n27aJvMCEanOI8uGchjq6b/89kiKfI/PMjJy+PzGGyDD9gdKhVh5bYKQ2xyRC0CGk7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=bULLYFD8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.62
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011062.outbound.protection.outlook.com [40.107.74.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 375CF606A699
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 375CF606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=bULLYFD8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dJxN/zGGNhfHZB4SfMbSH2Q5Fb1F/jRhKDYcFUdF4U1VK8jLWFMK94+ITeM+GK2OmKThKEELlIQd0zO9sPP4sFz6HYDfjaJTVR3LCACTfY2SLsBT+xNE3Y88s0264YBZ+6Tlc1iqYuKichRBKVXedrC+tXDAcpCeH8vUWevyfW8NccCidOoQLbC/W9QOzrl4tfEiARIgDKY/hwvq5BrhOypwPRiugxvtN22+WA95JNGV5V2TFwH4hL2MUGuaqCjWUUHD5TmxULsZsQ3Y7T0f4J1CoiUVAdTs9lcMznNTeZw6Rnb2qfisdudivYbh5ybQC6iWoTczxZGGwIuFNmxCZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q0XN84jB5TAGHTBs5jstHbQ/Be1vb37Fs6CJTGIp/60=;
 b=j/Ju7VPrvs4KZBfxJemJTh4QSTsuR06YGC/nX9lxs4iWenFirs0ojzpDn0qzbNiOVQccgoM8XSPjS1uo+oNaEtODwOiEbaiuzvSZwRMKkInr2GEjwd3XGYgTqQ7tyQjExPlUlS5ZbbNK1tY0p9PWAccrVSsRfWnR5tcddPZ9IAOb4JQN+YUOceTt4VseTV1rSfHRqKHyiWrbk59VPjf6VOfViMQBsSgB/Iq4xWRMyE0Su+Ow61UQeOtZZoTyIi0pakF1PllJMk6+ltKpYzrvVhMDSu/27Aczzs6Uov1qzdfXkc1qf/QxvaRBmVQ03ifFsJ8Pmd1/k9LoWdo6quT2Hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q0XN84jB5TAGHTBs5jstHbQ/Be1vb37Fs6CJTGIp/60=;
 b=bULLYFD8gJMy6SYWt5r7oAwMp6P4qc6p1hWPCXthQKeG+JsU0Nbyh0uAHP2T22ZSpgMusVUwnY8gxsf35rojKQd3GjSzHNYdSNzP1a3qt+4nVQn/bIedorHX2oY+YlXe8AoRBA4XNSvABscIXqsT1BRc7bkzrsAV/ilYFxQqf1A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB18099.jpnprd01.prod.outlook.com
 (2603:1096:604:4aa::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 00:35:01 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:35:01 +0000
Message-ID: <87bj6fbhe3.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 17/26] ASoC: soc-card: add snd_soc_card_driver_of_parse_pin_switches()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:35:01 +0000
X-ClientProxiedBy: TYCP286CA0319.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3b7::18) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS9PR01MB18099:EE_
X-MS-Office365-Filtering-Correlation-Id: 3806af47-94f0-47a2-3448-08df5efa3fa2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|18002099003|22082099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261102130727099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Iq153/RjxpHSdePQc5Sj0H7BEkZF2lQGgfbyfFp6wWLMaDdtxhl60JD7K45dI/SG25FbG+TlcXXS8n9YOq4qVAlqH7te0Bt+QOHqMK/WSI4qKxqlOifmQ7GNKPmk4zfLUWMK1yoHKMqOiqowztlIn25kmy265DsOboDLetwDRM98eMGuAR33xioFe9k0WIWR76S4fRJpoI1PuPb2+p110/Td5OrpXtYhpxxGxJy4llUTA2A1JVSQZqDd/5lPi22sUHHJc+ppSZxk03k3xOqu3GODrlfZ7M/Z2N3mtX1InfJ568+l/OwSjf5eS0OLg17ADYuXCZokbZuhG6ZgFq49rEzqVjKh+NH9n803kv+pm1+4k7gRlSNQrqUc4/30ORP3lEp9mhpUNfh8cNKU9c57i6f1rbbiz4iQ5ft9nEPXiS73iTAV2Lo1wDC9l05XMibwOb7aQYctetwgLmNllgiCG6ctI4PemNiuxpmcA6V9wtfy/XSNIoO5YH+t6MPQlmWSemD7LNUwcWUEuXUknpmnTUjiZFws314RTlRDDZ4fC+/ZvHMUJXi5RuKAnGru7N5vZ52BBm5Eye8rj5HsjWi8egvAnREaCq+1vi+y0ScaX78o+rEC/JOEgGBP1zxvOgmIbDkZRPVZqJm7uj8llVhkB5SEKyfjK0Anvn7DGbO2FAsxfLLUMYFg/3opUBUQ4jNCjQxuY9FV8lqxytf3DoDOThETla8KiHbgTFw6/BoHvtU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2sLFJ/9WLzoMxheTwNjXyx3gphNMT42128XK8DBGjtCwKSxTjsjnw2atdrxb?=
 =?us-ascii?Q?NqoRWLOhk7W4LCtg8oBH79qCjFrtCUOoLtWr4PQW4uKwJetnJHbqlCG/PKsa?=
 =?us-ascii?Q?c2z2xdFTDHpKQJCTxlR1RJFU2P3IdvSKb1pQnmQoVqGrybiWkCovp1tAKnPy?=
 =?us-ascii?Q?76cBc8pchAnmTZjWTqO+p1k9nqNbtWqSoH1t+xLK7XKIA/DDehBLvz4WwKuD?=
 =?us-ascii?Q?tnB/8NbXGLLM8d5LHzePjnOCxp0YejVi9zodO+OqJpPzpTTUq5wBau2rDIvk?=
 =?us-ascii?Q?6JIfgvMaSvQWV9COoj7OW6AH7FYsxtPNNfpAUK1N8gSv0s/TaErBEtBZBYMy?=
 =?us-ascii?Q?yJlogA2q9TqScbgssoYYKKV9Uj2ps26lGoOrYHsfsoV5xx31t0q85/YEZIuf?=
 =?us-ascii?Q?Ooai3srNbrarkupTIHhKaf2Vza9G/x4e1mflQv3YEeLvy4oXr0rbGxNDprd0?=
 =?us-ascii?Q?3J9JwftL0uaxKdCVwOphgZxR/VAFmHxMCf+FQEZ8MHn/69RnaBibUTXbXkgD?=
 =?us-ascii?Q?0mgX9xZPRdUIUBz4gI7dQ7b/ySv2lNcLgfwlAaHZ5lGO49rXgRfM7GIyOETE?=
 =?us-ascii?Q?UF2ORGbml93IQ49wpfT0Y6Du+AWUXonL0xgnKN1BzZ6LwZhIjFznIsci7cqC?=
 =?us-ascii?Q?EZY+GWPXdXBdGtowM4FGrqyOr5GURyIDAHhDkJ+fU3PTXKUQtxXU5AYgw4G2?=
 =?us-ascii?Q?fJpSvCO8h5lhw5UUO08FBioLHwW0n29fls1XY96fX3fkxXtPQpTyaEG82RbS?=
 =?us-ascii?Q?Z2dtoSO9eZUaGWwEMWpYi8OpRZZlNGqqTXkEk12+S4dwzNXeMP57+UJsyfzb?=
 =?us-ascii?Q?HHVIkf07QmmZY7x6tcDQkmHQ7pIwRqsHRSTTFgTvarOgYdOW9W3dn7tMsrbu?=
 =?us-ascii?Q?xvcmUs3qilDxXVANlopuX4xXWu9O0/6knK/pdWELZHKLjx1Z6Qh7rt52sWZr?=
 =?us-ascii?Q?yOi83nY8Mq4XQd9N/Q9ztt40O2SHVcl6T8OPcUKkR7JynvAuxmP+XnrMuU2N?=
 =?us-ascii?Q?kIc/xfGvzYqtM7JRfdj2hucs9DHE+JakKki+BdjFSAlytCEpfc0DDuHY6VjY?=
 =?us-ascii?Q?SDW7Zp9guaT8vCxvGSiAgnM7Y4F1yickpR/yGKBg326P6KEraTpcPek5XGuk?=
 =?us-ascii?Q?jfTm71zLPedtBATRAJgkrU2/fUhabs8hSBLeUUq+MGKPab8B40scdmCCPao8?=
 =?us-ascii?Q?GZDzQrCXB5WLb7CA38Rb/JVNiLi4oaUUU6VNxdkIO5sm/DyrdZt3N43hxwHi?=
 =?us-ascii?Q?csmY5ZCLcUcBcodAUZBHShQ8EETxZp+B93o8V4iMaQVRRfRtuMCZHRYoBM2Y?=
 =?us-ascii?Q?jeZ/6XFr3BtVgZRIitoKty5KuYwVgS9tyh025KL5XjD1B+/1jf7oTJMnPHxZ?=
 =?us-ascii?Q?vLl4dF6iAR4/WnrJMlPOw/PZ5e6YoFHgMyAE/g6+eU25WVV7CTSEBQMNsWAv?=
 =?us-ascii?Q?JB1xVi2RvQCOkMGLbVQd8qlHD4twXylE0Bn/wHkXh4MUvqkT6vkPA+AN5YEv?=
 =?us-ascii?Q?GxKIbQ9IxHPGOLKKGFpEPdrqM3LJexO0JsdCiop0D3zPQVX6uJI0/pTnIWU6?=
 =?us-ascii?Q?kVFfqJpLbhZuUtP8YUxn88tvpqDwbMbNsKad+MH+QEG/soHE51UCNXdXi0gx?=
 =?us-ascii?Q?Rx08Fu7avc3YXS4FrPouzjra/Gn/5rbcKb5UkDFYc/lb4IQTrmjoGFzociH5?=
 =?us-ascii?Q?Ub/fRh04R44tk3Q1bJpMf1TLkZb20d7SGyrquCRMbxKZpi3pzXcf/DnYyImz?=
 =?us-ascii?Q?kGaji6J7FtHxvpAJe93zZ5/hAq5yzMB6Ot9lQnT7YLBDdZ1l+v1X?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3806af47-94f0-47a2-3448-08df5efa3fa2
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:35:01.3133
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o4AIig7zQg0wLAXe3fft2RKdA6bJK9MHwesMKUHaZhpMLzXaHSehONqNCC1ZzUxxpkjlb8LI5K8eFcIr6bLqRbhsc7M1bX0dLSjX1r4eHdkEXaNWv5pIfSbepHuJHtp/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB18099

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

soc-card already have (A) for Card, but card->xxx will be removed.
make same function for Card driver (B). (A) will be removed when
all drivers were switched to (B).

(A)	snd_soc_card_of_parse_pin_switches()
(B)	snd_soc_card_driver_of_parse_pin_switches()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  5 +++-
 sound/soc/soc-card.c     | 50 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 54 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index d8a4413b09eae..8a3ffbf42b3ca 100644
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
index 0d706bdee47bb..f6e09c29b121a 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1730,6 +1730,56 @@ int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname)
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

