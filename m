Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813315;
	b=x3W0t9CzDgLG/s8uMH9oBdl11Wj5grk1JLcMdNgO9fUR4YF1gUAc4U5SDlKbUFqjs3n0
	 2iiJFOkOp+bB9DebZKKi2xhfc41YUu0U4z6hCJQjsqPDOip7PcRrUymieAd8D1awLM1qO
	 rZHWyhS4uspyyCDNP0p4qRTl+jMWABI77fCx2VbPNs0kBNc7g5pYJGzOoHyafAuP1genZ
	 t6pDUU1dj/Z8p+q7P506z9JmDOqYLfm79hXtCCNH7WwQHOvrNzv1wjE20RkZXDupZn4YN
	 hOXlZ5NpzCSUuvxPOi7weEOqlGrdpzdBQzdw1wNEoMyMg3Ru0tAg0yGwyke0VEVrcjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813315;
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
	bh=4t94MuIFiDEjBJcTSxzeE5XVpZrhpmpLFfli12dNHpA=;
	b=kY6YW67fNUpzojUDpaP+0IuRTT3KiCEW7qHwjWRunlKt8wjr0XwyOaeePEigriEkihCC
	 2n/8O6wm5XmkK0EAtkXXbp064M7cDKoYAkiTBgpEHkDvLlG5kO34tbs17160CUNej6oEh
	 tDFL8QtUBcP5y31ikz3pyhwbbEXRmm/rIPvpyQMhJ5o0QmEQxOB9K05kibd9D82CRIH7V
	 rrMD5NsjCHXV2OFj2tGefrYHwHTpPbQsWM2Q4u1DTmtdntlPAbacy3ExR/oRsxbqP/17b
	 IOU09g9fk5w1jdFKCLc00QipXVCaLFbg3xXEG0/2LMpw8chdeIbdfzpIzpgvcfXM+VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=aYhTochQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.17
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010017.outbound.protection.outlook.com [52.101.229.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B82E606C1C5
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B82E606C1C5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=aYhTochQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SdJXHO80HfkWFEC/2oujxXqhm0ZjoJPhooYy89uFmU1f2Jd4gr1WiUpGltphpS43VAKyKycO8HrZ3kEFnm3padPt25ywffdlUPnzY0hG8B2WY1Vh2I9zBNkNs1oCBsZTBDn7KrdyyVtSUVM45bkOPQN7pjJn3Qu7NxwWynMajMiniCH0IxSCpQLJlPP4RjMu7OuKWKBlYwD5CdO12llEwSJKKM+Lc6vEVQVwVgKZcKKpqeFxZx/+nWtofAsM6HNdmvRjHK1yiQ7bKuBM5BDNfoIUK0XaU0+RD84Ob2VXLQTps/PFzRdmhMFVFuhpg2enmMhT2ZOk/hW7dndM4s17lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4t94MuIFiDEjBJcTSxzeE5XVpZrhpmpLFfli12dNHpA=;
 b=E0S8DrcNAyzqmzt3T97NH31gJEFqfEcZMhzQ73PO+HKAkWvwhL6UkgcFfG2hhG7BdPLKHmFY2oof0SCbT57U7gdNWwwgchTAv2ada36ecQfVMSA/Lqh5SP1B7F3V3XDbGzYexGIj4bHRZ9NrG8kMjvTF7EfpDc8WHsqwr0BAOJPZpU8GJxrlfz7fV2ERiiYlOO1g8QyOWOr/wWC7anvIFJl1G6V/PhKFno1IjTfqWgDC3UG6Dvtre2maNMRIwVlPzOgLIEWFIGUe+RyDrJ1RapKfw/2zjRBGrOKXoxZ4LvwtE1m9A8kEWC6W5JfvbtcOXR/x2y4sg2iHJ3eJFOgrqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4t94MuIFiDEjBJcTSxzeE5XVpZrhpmpLFfli12dNHpA=;
 b=aYhTochQDasK3sALKUb4bZakWbyYUdMle1yKlg52z36v2H6JBw5O1WlhuMUdinu01mYWl+hkxIFEEK3blfWiOC7cIsiqe2L55BPxkVgyAp0yU1blgVt1OmGUO0JAgkl1LcfCgeFoM+OqrKm0De/W3rZU0/RF7oIFiWmNVygwGxk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB311074.jpnprd01.prod.outlook.com
 (2603:1096:604:547::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 00:35:13 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:35:13 +0000
Message-ID: <877bh3bhdq.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 20/26] ASoC: soc-card: add snd_soc_card_driver_of_parse_ignore_suspend_widgets()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:35:13 +0000
X-ClientProxiedBy: TY4PR01CA0059.jpnprd01.prod.outlook.com
 (2603:1096:405:370::8) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS9PR01MB311074:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c4757c1-62ad-4eb4-2f46-08df5efa46ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|366016|23010399003|1800799024|22082099003|38350700014|18002099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|261102130727099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	zQz+bGEa+aLaUyfbzXEhoQrDliF9otnjnCTQDhBYjuWBMTLTZNC8K/j2PDB15lb03OXcJWW6aNsM8v65/Ko/eSKjqO8A5nuoikYxo/Olvjpoi03KyoZ40Axy+l6YTDalW8kEIITwaUqONPI9TBupdVaLwMIXHMb9lPT0FCo7ohA1cpeYyjWxr2DpStZ+fWfeLHbZ1dgDOb304T8N/WiO4p4L3o/I/tVJi4m1TC6bo3NP/sH8zXXcztnvFflNySTdpZAyUzhabbl9yB0HQAn2RbVEI4AYX+06aI02FNRW2TaaBR1QOBq5YdYzTDOOCWrz17Bz928gOTSwLMxqz2Hdf5X3ff9kPYkPKTLxHVITRb3jjBtTkb0qz66FGA3oWRzGCmrD7A68ATksN+r6XeesC3df00Ocdg/LV414VvHQ0k7nSffP6qttrJXGeGICzHjWdVOloUv5/wnuIdpA2prioNiCPGcI1Op9MQ+3F8E89rx/hNA8Op0LTGEVIbcJuk+mKoGgueD/BttjTnq7ovGO4pvLI7WwEdNEpTq8mpTnukEILHdousXCPypAg8pP94Ie5vx4YHhg5A6ZaOiVv3e3+oJMaGFjkj1tnuvn6w51g7B4GBIwWXAkh2/U+y6kaFHxQjCApez+4HDtETOp3RliZ/5FevD7o3WZOJ8SdQu+dvGM+dFpOJh3I3T6iEdBVsRH+g0OMD2wqGaogeBZSR89J+ZBLKwzEs3YykN0x+iEQpI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(366016)(23010399003)(1800799024)(22082099003)(38350700014)(18002099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(261102130727099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VfRRpU/H3Jg6fVrC1gqIITd8JKxHVEHlQ9+ZLEfRRDltHhOzNclfcJXEIXRD?=
 =?us-ascii?Q?xykYdL8p4vTPt4yojSwJJu0BTgUNjGbPuhihKEh86DIdOlJ/+A4rW54Zrp7W?=
 =?us-ascii?Q?MG4AOyv5mEr88T3S6+z4/FKDQ/H6Lah3TeXskgbAyhTbY8Js6RtqmsYLdCJv?=
 =?us-ascii?Q?2pEU+QN4xpkF0Jeot1oH1K0/rhR9fkKTI9uzvkdBC7LgexGq0ZIXvdd9RmIZ?=
 =?us-ascii?Q?M1dF3u9ETEkoXKmZQZHYA7sNYzBvRzZrjyjQkMdXBSydZ8ujkpVIQybAClue?=
 =?us-ascii?Q?J1lNSFxzPB1rRc1g9XOFEs9MKwBxO745PgErGgeTbU16h2HwGWbYp1mr10FW?=
 =?us-ascii?Q?CCxYs9JfkhselgrUgAXZNwz2HGk0uvhZjFDBQnExW3avnp2bknysNQ9EPy4x?=
 =?us-ascii?Q?H3CSfC7WXluC6QLv38q+RhZ4lQ69us1qvzYcqxA/dePfnieiaHhNvPUHylmu?=
 =?us-ascii?Q?eeT6o87+mjOUxNQESk6mfJHfF4NL7rv4b6BHNjJsprPXRp6Cl4+lqcn3p2V5?=
 =?us-ascii?Q?36kFqheXDR7s1HInaP/fNqFCsn79mk1xuRDcsNgSfApjjPb92aNaZa6bAHZf?=
 =?us-ascii?Q?2jmtiSiNS8KBk0UfAgFmDYmh48yJEgfo+RQ2je4xp4z5oJqJ1jqQvIg6QGK9?=
 =?us-ascii?Q?Lfr+i4Qy2LBPBlk0uz2WiDSOVEYkU5/iZZ+hPOx9Hk2jRFltKnr21qoW/wUB?=
 =?us-ascii?Q?/c7qCCnQwfaNHNa1/tNPc2dM+Um7cY3M3slbfvdnW7qjrl/Ohd9limBa1MOw?=
 =?us-ascii?Q?P79owtEHb4VVLYCU5pif68xUySd7hHmtlPtAY5o8NFGwi38QJwfXrZeKfp7k?=
 =?us-ascii?Q?CDQ+j51MfXPRwkV1VqYBA2oJKgXOpp9V+v04WXR7W4UULyHsQESaUwPdScWZ?=
 =?us-ascii?Q?cdIrb9728AscNkhyjYVHkoc/va0fK2wDShIhXAQJc1wg94x9kcwM/TQqOKfm?=
 =?us-ascii?Q?C8DeJU/8wZCLIlRaF+z6z2djIPVGsJ+sd433uUq0FKW3WIFThVDeZDUPIiTj?=
 =?us-ascii?Q?y4Ifl2UxcgH7zeeOn19bTl1TP3jGr5FhArmsLAqWtFd2WEhwUYO21IgXr1DM?=
 =?us-ascii?Q?azbtllz2SENG5Od2Xbw7jOt15uAuYjxCDH2ic52aVi6AZG+teV6GzHpq95kY?=
 =?us-ascii?Q?t68a+nhiHQwhV1L2QG+lnwnMyEvyIpMURubrwVrEgF2R4GHcdERF5FdYlVMV?=
 =?us-ascii?Q?AYcRvaXhRBHQdtUIwJlFpxpW0TDyXjxorX59RsKCPOtOJJPSqNteLgF1ZHuG?=
 =?us-ascii?Q?ThPmYLAig4/vpCYqAvHIgkCEssn3FrhxOWToWtctn+q30mD72Y9I6wmOTUV1?=
 =?us-ascii?Q?bCnw8FndLHQ3Ev5+xp0s6P5BgtPzSE+EdkAnG3uTGmIdnvh4dbIndaF67Evh?=
 =?us-ascii?Q?xGPQkbMke2RCb+EYZP6cEo016P6y28dSdBaJtA1TRRb4/9V8ALI11jm6QvmD?=
 =?us-ascii?Q?vRD+Pjb8wiAyAsNk//v0STjkr/QqleSwlY4jbIIPhmDXiDgB6YOD+7KF6Vxu?=
 =?us-ascii?Q?7lTwD/G8VKGBdHFSr+mYa0dTKUFeKZGPgEDfstHJA8Beh4PSyujloXfvOsaD?=
 =?us-ascii?Q?lgTVT0WkmIGotOt64PqUEXdRcjulF3z6ArKZ8gY1nhuDheFqKCVs3/Rppq+I?=
 =?us-ascii?Q?gdg1U1mKK1wlGOD9EXceKylYeru7ONsIeLn2Pkb6t7tvwxAeHx/t+XsZxJjI?=
 =?us-ascii?Q?CkCwYuciKYrl6an5SgaHQrmZSiycMkdflQu0v65rF31cOYou1nTcsU70n7Mg?=
 =?us-ascii?Q?04UPK1zezSg7KAIWZap+SntWB+UOTKx8xppvG3WCbbMPQbK2R5qk?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c4757c1-62ad-4eb4-2f46-08df5efa46ea
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:35:13.5526
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KHxZauosJ8vW7VuyfyMcyXl6irgi8WtiP1hMCFnuq6kvmn2Z29d0q8vb7HeaAzAj3uTgpkLsBR3kQBoB6y+Qco3nNlN254elN5U3ocJwJZ3P05nkCgf0JhpJoxcSOXm4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB311074

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

soc-card already have (A) for Card, but card->xxx will be removed.
make same function for Card driver (B). (A) will be removed when
all drivers were switched to (B).

(A)	snd_soc_card_of_parse_ignore_suspend_widgets()
(B)	snd_soc_card_driver_of_parse_ignore_suspend_widgets()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  5 ++++-
 sound/soc/soc-card.c     | 39 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 7770202dd3086..93dd3d44d2066 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -141,7 +141,6 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
-int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
 
 int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
 					       const char *platform_name);
@@ -158,6 +157,9 @@ int snd_soc_card_driver_of_parse_audio_routing(struct device *dev,
 int snd_soc_card_driver_of_parse_aux_devs(struct device *dev,
 					  struct snd_soc_card_driver *card_driver,
 					  const char *propname);
+int snd_soc_card_driver_of_parse_ignore_suspend_widgets(struct device *dev,
+							struct snd_soc_card_driver *card_driver,
+							const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
@@ -271,5 +273,6 @@ int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *
 int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
 
 #endif /* __SOC_CARD_H */
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 407b7719a192a..618be67374827 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1998,6 +1998,45 @@ int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propna
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_aux_devs);
 
+int snd_soc_card_driver_of_parse_ignore_suspend_widgets(struct device *dev,
+							struct snd_soc_card_driver *card_driver,
+							const char *propname)
+{
+	struct device_node *np = dev->of_node;
+	int num_widgets;
+	const char **widgets;
+	int i;
+
+	num_widgets = of_property_count_strings(np, propname);
+	if (num_widgets < 0) {
+		dev_err(dev, "ASoC: Property '%s' does not exist\n", propname);
+		return -EINVAL;
+	}
+
+	widgets = devm_kcalloc(dev, num_widgets, sizeof(char *), GFP_KERNEL);
+	if (!widgets)
+		return -ENOMEM;
+
+	for (i = 0; i < num_widgets; i++) {
+		const char *name;
+		int ret = of_property_read_string_index(np, propname, i, &name);
+
+		if (ret) {
+			dev_err(dev, "ASoC: Property '%s' could not be read: %d\n",
+				propname, ret);
+			return -EINVAL;
+		}
+		widgets[i] = name;
+	}
+
+	card_driver->num_of_ignore_suspend_widgets	= num_widgets;
+	card_driver->of_ignore_suspend_widgets		= widgets;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_ignore_suspend_widgets);
+
+/* REMOVE ME */
 int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname)
 {
 	struct device_node *np = card->dev->of_node;
-- 
2.53.0

