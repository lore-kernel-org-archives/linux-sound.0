Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813312;
	b=pJsLX+FMYB5K3uGX+kF5hTVLC/lEjo5h3IVl4v7WICO1cU+utICdPK9FfmSyVk3fyPjh
	 qm8Bd8C7S9HS8nJ/L33mHj8wczspuhf2TzsqLrppU64LAntH5t0zoBQ1WZTb8K3UBiyRG
	 Er+Qau5xr9ZPoUTm5vGB28WC+5N2uXra670WESoDjZLRyD/o1RUXIIVCQltAEiDzAoG3C
	 5kJWRW6zvH0s9cVLkfozVQUlokxfWGTt7y4h1Gb5a0ldWF3zXdn4qK2DQCTcI7LwFiLoi
	 Z3oyky5Vo23HOVzDez2yW49O5wAnPQtiYa/sjOU4aeEFaAqi7USpvQjxqofmEcP4MOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813312;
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
	bh=z0DRJJSCVz1WkaK1TY6ipRTdSRJUrnRmNp5fEDSF02Q=;
	b=ZVTzmq8CSSKM0eCl19el2dX9Svonlqjoa1p6SYYqYbROZx7pDZnkJQWcTUeIu4ckA8s6
	 7BYsXNvXEvo0hao2aIFZagd8MGQUJAQ0ybm738DJjBA0fkVs0bnTWy0xCpnnDyV72kK2u
	 qdblFQfid0uE2FQ2RsT0FFq/hIUFKoifDd7LBVkr8IcbHQE3u73AQ2p6NKKzr94XAT+A5
	 6aldtnWsU79C9SyQW4CFa+DC5W06x1ijdT1ZdNrRT9Yfpxr8gnNegCSwEqNL3xI+o9I3R
	 j3ydb+R2+vVs+aEO0VR62STxM++Y62yNS5oinvZOALyc1/di3Spv8dPLXvX1vZg35UA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=WiD2se4f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.15
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011015.outbound.protection.outlook.com [52.101.125.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9BA60A6F51
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF9BA60A6F51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=WiD2se4f
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ue0hYzSEECG4ZyEkUdKas1r0bFy3AEqZxL1rD9e4to1A8pw1OLpJYHgTuQtg+8G8wG4tn/ZZaWxbDFHg1oriogNIE6HLy2RQbdfn/z2boX82KFu29tZgpNYCNFqRGNWGOXfzGIfA0Ssvai2izEDunpilD+dzEXaGbjE5+3vMIGPrSWLhjwY0wTHvghNoOf7RwCrZpWtCAmYPoSgd/UB+3GYUaFCbxpe4qemeBxFZDUNdra6KaoAskcW209aYqCWXoqpzaJ5xtxMwfBgWzaN7iNRB8/SN5pC73KjfzTWrwrokhc+NA8D7GFZ/VzCjKa4YGFBGHd97FDrg8SWa24G/GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z0DRJJSCVz1WkaK1TY6ipRTdSRJUrnRmNp5fEDSF02Q=;
 b=HlCkokSnrrikOq3yfRjREwLReklNq+JnTCLI1PMNw9B3riPDIbul1ZZiMAx1EQwSrruDWILqey0yXOGiFxvUP1QZ1DV02/V23NkUzMzpirbWbukDp6P1dODGxHoMZdL2O1Oap7Zhe6rmU5hmCFpLVFe+CzAHdC026AMhBwfPAtB7PWyo7W3mtO9lNDgYnPWBFVE0aMRKRaGolmych2C1q2BCwYVx4YGguC8RmGPmFWx9fnSO3PoVfv/d7t26G+fUFOWb/Bec81L+5QsicnwYBDlBGSaTscmX5Mup2zAkR3Zmgzn00eIwO5SXH7BGAedQOAekDSVJw6BbNM75G/oHmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z0DRJJSCVz1WkaK1TY6ipRTdSRJUrnRmNp5fEDSF02Q=;
 b=WiD2se4fg+dHiB2lZLck7JA/GLzTRpG7GloviCPW965UZFyYFNbHlc9xBMbW6tF4kcF4DSBvkLhK4sRuwkBT9UWwosOliQxqbsDYaAQmWS8WCrAtyL+5zqmjqDlkKVbRI8MgiqfmbQDthcW5cXua5lYNI8HTkLw1oLnYprIR7tc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB18099.jpnprd01.prod.outlook.com
 (2603:1096:604:4aa::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 00:35:09 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:35:09 +0000
Message-ID: <878q1jbhdu.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 19/26] ASoC: soc-card: add snd_soc_card_driver_of_parse_aux_devs()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:35:09 +0000
X-ClientProxiedBy: TYCP286CA0263.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:455::11) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e3421a93-18b6-475d-24a4-08df5efa44bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|18002099003|22082099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261102130727099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dhzzFRzESBIoMAwZO3dDHSb+lTgymXb3p6coeZ087rl8kytVqKnhFZ2A3cMe+Pbgq4j1cdXHwO3lcYPJt57igSNnG2nRgJwLqwf1K+jPGc5u1ub4h31p9lABq95+PmREWDpY1/b5ZBE2RoJzKpa9/n9szR5Rcf/TPr0+kBLz7gbHrj6HW2YjXPOUJl0JxdUwLTew57xXlYQ+IVncHDv8bYpzJfcKwh04snJgOQ0ZkZPfKPg48S6HWq+gVHm6tM/YpmPmjh4tIlxs5FD/J3jD12+od3jpTxnh08Zfkn09q4zXHBmeF7egBhf6NWdm555EMOOh2N7ouCB9rFySyG99YRzBlkIqveGaKszXqdYo8Rc6gOu32qijuJg19DlLpyb6A1O1RohvPtX9t+EBIV7MTFz0lQBfUpn3P2gi7bHRkn2cLXKhN4X3e4Bq658qmY9+NUCQnNX26Wro+x0V/aJWvi+GvYBT7zpfKJYpWv2IgnrMAk+xhZJn/1+yugHydc5aw3zvLUEgIxprd3d3SCe6VUbuebnWN44S5EW3VA8VwLJOjeMM4Fm9Kb0fm3mGJooNuY232P4KDjmxbJiQh3k3EVwCWQmdcJr6HFtUOEi1Z2OHJR1LmZihgesvR+hfS2gKz4i+Rl2R+zt3oVWP39YvCCLC+8YQJjj3y1acOnpCh+pinVgFRpqjKTRDLbvaDRpZVfvPr5K3/nkPDQKRjzyNeLfliyktP4r/Kj6HWLez6cI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?H9pMSvQThzmgUSfN5B5RZo0yb483QunfPeijs4+cC/SY+gHgxicmKT+VBKy8?=
 =?us-ascii?Q?sasbb/I6BWbK8PU95vm4OtFzynWDHDhwIn1zpmoqo6fIyr1bVsGdZAHG6j8z?=
 =?us-ascii?Q?MkII2Vwo90ESXcim/3UrZvTS4pGzHhJY32rKKIKEQ6fsPvx0rv9UuJATFZEm?=
 =?us-ascii?Q?wtjqWUyK9zJrzUwqGPsgqtbTduPtafJwF7cv6dLXcFGwjBV5/EdsAw4HDwhj?=
 =?us-ascii?Q?NWDfvVb4jpkKZJtGmJzofxxcqq9bAU4EdTKQJKEPo1fGyrNrj9l15DNxB6iw?=
 =?us-ascii?Q?LCr2OtplNdZDqT60GUjo5dx+YgUuqwiUE2jNKtjbkLXkasBJ4fWaRcPIrDfO?=
 =?us-ascii?Q?dLLmU3kBgJNbk4jNK3DDPLihgyYGxsFVr52ZiU22ORuMBqW0w4zMMfXGfs9P?=
 =?us-ascii?Q?/ME1+BQHXUascAhmj57/yPobRAKAUeH+Y/PQcXwT0KQWcTevIJpvEqcXIhqt?=
 =?us-ascii?Q?Kfj9ZT9Wdx5Gb3XQymuD2QdV+qvCoE1UUJ13xKIpRaAuz0H2dBpPg02bPIsh?=
 =?us-ascii?Q?gVQAlh9FUPccy4vUIXwnXMkR6hFM3h9wdOIILmDq7V7DSuQIhrDWlSrts0ug?=
 =?us-ascii?Q?UmPkVEMwzwn39Fl9pJIP4osTtalxinnjhN6k/nUzSFsCN3xBSscCGwIF7ure?=
 =?us-ascii?Q?mpZfC+sk47ZjCNZkbgzJ1MKqLQN1yR1qYgmw1qEPQ0Ouyps5BneEVxRwGaj+?=
 =?us-ascii?Q?g3Ahg0UJMVLJSV5DQlgQBHJecoRq8ZjM2zACaidndiuKibyZ8kjXMSaQiAJL?=
 =?us-ascii?Q?X4ngNoat0WGdLjgRu9eSws0IrkylTrCKmDiond5/FIDmxDFLVgMkcGH9sHNB?=
 =?us-ascii?Q?Yc80bRZfDwrxI0VR1D1z64ZWHGWK0GVeEi0D95FfqmiXGrqQaUEu6Hv5Ozs2?=
 =?us-ascii?Q?C5Up63KQ2H2sNqOvoF/mfexoL+x65tpc1SeBzYgp6KUSKFFdT1X70+J30QOq?=
 =?us-ascii?Q?h5PEQ9dI54Zz91gojQm6F9WVpPzORgQU1WlXYWIx6tMqzLzvJkwqdbhq0cPg?=
 =?us-ascii?Q?xLV75kK0UCefBPbsy9e5NXcEoN4LGQBFhSN0JkzX29uSBcNZaHWrHN3zB47q?=
 =?us-ascii?Q?QT7kg1p+4yUeHGQx1mY8doksQsfkTQEtzDKMwUesXrOL8ZvIVfnXQ6nmKPE0?=
 =?us-ascii?Q?rLZ0QQBmibP69jzu36qEb3CvLhodzL9xmICYYQdSzUKXtjh2qvddnsDaxQ9d?=
 =?us-ascii?Q?QQMBsL8ymrwLryxzM4y8ZlzMAdvyWLMsScZDzpGwonCJDX7OlQPS0QL51Pg3?=
 =?us-ascii?Q?qQHutZj7DaM/ZBM2rIn5OHMwNbJdFqRjFjRGjTOV1+ieq+mzTM2zt3lz/28w?=
 =?us-ascii?Q?rtFEqDx1iICvlnofL54oSc9u5hmMjNtGg5Al5g4MQOguoBMQ+WccmYiOayYF?=
 =?us-ascii?Q?eYx3X5st6iJ6LFhSWmm9xUUbLrm2O/+aOreuDWvk/2ARQwoJyu8iUYLsPIog?=
 =?us-ascii?Q?S/DNnKXQ6VfXExBw8Z3tqLaV4EJuH7xvhYm6QAXkYvCBVZ3iHtfwmSSogLTF?=
 =?us-ascii?Q?NiCvTJYPItHmi4Nvy4n9Ee1csQg52cHx4L4zXlvX+yZHGa9002QZwdQUmGKU?=
 =?us-ascii?Q?CFqySr/fWPkcHsAuI6qYspJAaHzo0BEbmAhmO/BlJE+lLWBG0/WJONiy5ogk?=
 =?us-ascii?Q?7YfIOr4Obvp49N3wAf1KlAUhMxv3NGxxzhF65A4pN6zJsXy2KkY5Gyj1UIOl?=
 =?us-ascii?Q?Dn1jCtRDxnhVrNGk0iKgZAptmoOcbaxVyQJihJXktDMB39o9yKXL0CkjyfOW?=
 =?us-ascii?Q?nMC3UyERKugSxd+v/oJpJftePmkksiNGAi0IPSVAVez7WyrtXxr6?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3421a93-18b6-475d-24a4-08df5efa44bb
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:35:09.8640
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +YCXil+vT+4X5tAewloPgYbM9VTk0p+Ao6ZkBWZOC3x8sNf9CwE9yXqYcPSwUhnqFzwiS2lcIqtPh2DtFRrhUU7k8FNLsYQ7gGTd3PLcQ9+/t5UfwN4HYaGWSe5eQcsE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB18099

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

soc-card already have (A) for Card, but card->xxx will be removed.
make same function for Card driver (B). (A) will be removed when
all drivers were switched to (B).

(A)	snd_soc_card_of_parse_aux_devs()
(B)	snd_soc_card_driver_of_parse_aux_devs()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  5 ++++-
 sound/soc/soc-card.c     | 42 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index fd650c7d9aed7..7770202dd3086 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -141,7 +141,6 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
-int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
 
 int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
@@ -156,6 +155,9 @@ int snd_soc_card_driver_of_parse_pin_switches(struct device *dev,
 int snd_soc_card_driver_of_parse_audio_routing(struct device *dev,
 					       struct snd_soc_card_driver *card_driver,
 					       const char *propname);
+int snd_soc_card_driver_of_parse_aux_devs(struct device *dev,
+					  struct snd_soc_card_driver *card_driver,
+					  const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
@@ -268,5 +270,6 @@ int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
 int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
 
 #endif /* __SOC_CARD_H */
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 4ffdd5e3ec1a9..407b7719a192a 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1925,6 +1925,48 @@ int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *p
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_audio_routing);
 
+int snd_soc_card_driver_of_parse_aux_devs(struct device *dev,
+					  struct snd_soc_card_driver *card_driver,
+					  const char *propname)
+{
+	struct device_node *node = dev->of_node;
+	struct snd_soc_aux_dev *aux;
+	int num, i;
+
+	num = of_count_phandle_with_args(node, propname, NULL);
+	if (num == -ENOENT) {
+		return 0;
+	} else if (num < 0) {
+		dev_err(dev, "ASOC: Property '%s' could not be read: %d\n",
+			propname, num);
+		return num;
+	}
+
+	aux = devm_kzalloc_objs(dev, *aux, num);
+	if (!aux)
+		return -ENOMEM;
+
+	card_driver->aux_dev		= aux;
+	card_driver->num_aux_devs	= num;
+
+	for_each_card_driver_pre_auxs(card_driver, i, aux) {
+		aux->dlc.of_node = of_parse_phandle(node, propname, i);
+		if (!aux->dlc.of_node)
+			goto roll_back;
+	}
+
+	return 0;
+
+roll_back:
+	for_each_card_driver_pre_auxs(card_driver, i, aux) {
+		if (aux->dlc.of_node)
+			of_node_put(aux->dlc.of_node);
+	}
+	return -EINVAL;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_aux_devs);
+
+/* REMOVE ME */
 int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname)
 {
 	struct device_node *node = card->dev->of_node;
-- 
2.53.0

