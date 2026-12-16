Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394950;
	b=5FhQLSKEzC+uO1KTNT8dgJu+20KjqLL+73QohaH9vl3fHveig92PSqszuezZkYxuetA2
	 6M/R23jGHnKWpb8vB9BFPCeJI0KnYQxrk8y7ydaIt8ish6msPgxlmAPpb6lUWPz/rSqOe
	 mZ57/cezxquGhVNdawuVXc/r3zcmBXSI+YpcbaRxcaC0hLU781DwbVNX8xZeaEbSOrPnW
	 cYZK/Olp5fy39S5S+P8SpTApsk3YvZB0DIfUu4ULp4hrRYPapyMlXK+bqcqNzqh+rtn1N
	 YemoAqbeYU9Mc4U+4GBepJQCIZ5VVJMt3tR3Qn++RfG3Xqr0QAA+rumF08+eabHp1EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394950;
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
	bh=7kB6GtZA354PFp/KvyyUOAnxn1VlSA8yJHCD7lv44HE=;
	b=EBofQdy1mS6/GX0AzhdmpPWkg4b3lQJkgSbdCgBrMWqspI1XopNG9WjEyqo5NHv8SZtQ
	 6CSlU4+5G7i3nVWyb8HAASC+38NWGqNPSM17SKF2PUAD8xZJ459NbpmZ66fxcnnn9aC8F
	 h2tab5XFvtRpvvzSUd31D54P5GWl3UZSWJDIICDCl+TPOFihlrCPocbzBQC0TR8WYAU22
	 8rXa3REAOrZDcJet2ik0/ApmUHARisck7GlEN9xsAa1Me13876/xAQCdBZbHs8F1k/PXY
	 Ni0isv8SbwPpnjnUqTAN6qG1y1eHayeahNJZgBOBaFviWuvJQDEvdUBzlfPDf+jif9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="i/HxKkur";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.16
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010016.outbound.protection.outlook.com [52.101.229.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B2E606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=i/HxKkur
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TsDRwBphmilJ4KIr0qi+difYf2Ou7U2v/Hb67FbPZpLQ9d8sk8a2AxLsvKqgrH/ynfhXnjxwuSWCCKx+G9LBWNsx0Uyyz7d7L4ifpCz/BMJzdDZW0GpBcZRGQbLJFMmBAGiM1XQoNHY/qRtdTvld7wiQ6X3qi4c/oWqfrMBBrVvbYKY+Oe5G9jsZs3VAZmiguBVId7Yg/WMYscYftiuzbcFHTZCpOkzPKLU1uoF3dE9thlGj2gKZ4XSQ9z2NW7BT3d37Ej3Y1W0m4j5i2xwKApSp8Ffdq79b9XyGcar8PgteXAQ03g5pzy04lRhOcgBgsJfcg95++UO2m8GLWovHQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7kB6GtZA354PFp/KvyyUOAnxn1VlSA8yJHCD7lv44HE=;
 b=ktySNQnwjkLB++0Gqbid6YUJp5KLkw0KlF13BYlXe9Wbh6AkAhF1X4L93dZZukJJCbleyVculeWcRKPxJOZc731AF7OSOeakwZ0mO20TfqLTJoVA7Oxh2ehvEoX2bFZcWO+h3K6/eQDYundvvVsluqoBrW8EEE6D7qbFitxWsZCaUsA/jJTNMQ7cck02cnrxXdKPuUtNzGs0shjmZBArGhi+36uoo26iEvtd6VvSrT8HX927CArWq8fNizsOC6aH1ALkKiBROR7KWQqwX2S9/DQm+XwaAIgk88M9UTNgvx804YJqbEXl28N/auTglJXQacjoYcEEDWVLHoqTIld/LA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7kB6GtZA354PFp/KvyyUOAnxn1VlSA8yJHCD7lv44HE=;
 b=i/HxKkurscf6XJnw6CvgS8gsZbLMu2ND8c3KdV5dSJ+yTaYx2MC4rxLLe6OctbQRKff8KHMcMPDWkOm96M1WbD93F4c3kC0WLY7IlLrC+GC/Gz3oLB5kjcGEqPAiWOow+6cozstK3fcST4LVQlOQTTDDY5HTunR4rzbpiSOAvSk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:22:28 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:22:27 +0000
Message-ID: <874icdzwfx.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 19/26] ASoC: soc-card: add snd_soc_card_driver_of_parse_aux_devs()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:22:26 +0000
X-ClientProxiedBy: OS7P301CA0004.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:604:26e::15) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 1acb798a-a031-407f-543c-08df5b2c311b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261102123227099003|38350700014|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	KzkQl5rlQa3OkGa7Lsw0OyjJdyJpY06WGOY0Kd1kpYRA42q+iq6t7/z6gbaok2BPaTpcI5ihNf099vKnf4fiLRXl+ctJNRTA71vkuRYpJYBftC3oTUVBN5pZZzY90iiL/F2ZozNi6GdwIexPsvnaPJpgCYpI+EluBbPQnpmkvvOlAsghtejo849fFxKrHOZ4zOfJfdfMj6/5N5/R9ylPo+kyEBBNKiKgNQmKXwv6WOseUYg/VxGK58rEXwngszLHMoZpe5ZS2bqZtrsNol1tCHQvx4R4hCSHAWmdczGliNvFAR6ZdYhYOyfd2v2cSTGnAAhoujJaUrKJQ5pvREqEbObUiyq0dmoM7JOy9fyWxrMhBfJrvC7GJysoyq/CVmLudj4C15QKvNoe559A3QGoi0gomohszUnQ3197+7NQjqyZH4Bka2DcAmQJn7FfyUzEqSmxpylBAm04bWPHRY0QZw+2J7ak1IxwyNkld6W6DrDqEmNssCr8g4O1LVLYajLqEdy9xNXZRs8n5eCTq1/5p8pLzJTGKSiitvbPgcq4hA9tdm7XDTmQJEdAAIg3GL2yJcu1AAimD6kyYpZcr1tssOljgEWZWv5jfcUWOIeaAnck5mePQ4py+iQ3M4ZNQoPCJRjEHlbLQoHtbuiDvHKYddpCO8cpUhavVnqU57o+DM3+Lrc5WRIZQtxtxHK8w+WoHGLVoW6dTF4unV0Ve/sb12vLD4HdWf0tZj2X0uGu78M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(38350700014)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8DbTL8vbGVjccdcg78uJDlqjblVMtyIhNBfnX0VfFCl4+pmL9+BQ77fnuuhw?=
 =?us-ascii?Q?BZRWSPB8Rw08cWV1WBM9soqbkWouqlK5tfiZkneKjGJJpLKCsGN2hv1aCi0x?=
 =?us-ascii?Q?ROtgOH9hv3h/tS3em0CLVCAvBqyO54LVQT5ntKblZTj+MSt2omrbkJLzd26V?=
 =?us-ascii?Q?uLgUbqFzBJpUxZtfJ1j8xpeZlYLmsBVTYsSEOFrxxiuzlAL3ioQzaNgYIcqP?=
 =?us-ascii?Q?gSyhkDbjl4y55Q2uxjlLUF+UABuGOOktLIRBbnjHKMnIDwyPQYzvrzXEGEIf?=
 =?us-ascii?Q?Zc03YDGlEcxq12+jTka0vA0LwWOawBkvImo5P4dN6huFfTvI7xLZrzhR8Pmz?=
 =?us-ascii?Q?riHLyRMlXTBVOzLtVMOPQDSCA4QsX+ADfOz0dNmFwYcflsNIUTcbHc8jpv0o?=
 =?us-ascii?Q?AoJIKs/rH4aDJL9lKtgfRxcRRoL3dM3f5w5/xpCPe5EaVPemUrqMTmtioCoi?=
 =?us-ascii?Q?mi22XjQOic8VGSqoq9GGMvha0HfBzUfyjWF9KbKADgt2whrE6zdUGidB3qDu?=
 =?us-ascii?Q?EmOTjN4XWO9XMeTNMih1auNu/zzUqwKr1vAAkuEMHQ/4gSOEflniF14qXRoK?=
 =?us-ascii?Q?h3dvJ+uENHLuxXkdXtvqkEoAAZZeYCfYeE/nfjRnrn+s+e5ZuR5mJWSN4OSD?=
 =?us-ascii?Q?oNZ7SUQm1s+hNEBk2eEzrSjxR/X7K+gtIaQMvmhEAlAYOYhUnetIIVoHLhpq?=
 =?us-ascii?Q?vt1GARWECifw1en/ZNBcqPabP7KJP4LC3AYf+Y9YerpNWvhCTJg4nRHOmTic?=
 =?us-ascii?Q?kNOfkRlBVcI8U6kX+HV6BR9kpWSpD+MDqwA2HFUIAczfK15jnnTFocY0Lpec?=
 =?us-ascii?Q?jWAcOWL9undPSHcexM4Dnn3OVPWHg2BYEl6umnTHXrUV9o1KoPYCGAB3Ju6S?=
 =?us-ascii?Q?/hJD0chUo456J4gYalWcfSsjS2TirfC8nzg7HYDrI3dTDAXNQJ2MUjeUuW8X?=
 =?us-ascii?Q?H7wM/AaonYNeZFs3AIsb0McIzBZwFEKgxo0K/au4kUBOyEO6s6YsOlNOAsfs?=
 =?us-ascii?Q?TVXic0rHcsOPqy8F5qXI71rNEmLXYjpcodgDZumN4USQfVSCMy0Q8Z6GQLIV?=
 =?us-ascii?Q?PXsVwhBsCNJaSgaBctnXpmB0tOPMeohHx1Y/dS730oPzntr3sPDxUmMv7XU2?=
 =?us-ascii?Q?l9Nb496lIcPU8l5MfIgBtdm1CXsnLlBzW54ubFqNYlcppEUSD9mdNxI+HEBD?=
 =?us-ascii?Q?zdrk3Wy61pk0e9mCg6iba1nICLgrKRl5jydsVUZYjsKBkVzBXN0xtlLspPBx?=
 =?us-ascii?Q?V02Rjq1Rud6kcDgMSJZ49oiQpS7Ox4LaKUZtGGNImx25ZcvlG+//T/kT2t08?=
 =?us-ascii?Q?ctN1YkiA9WSR/90ZmuXhoIFG3+0ycDo8IDaxEVcpt+McbBQm7VlUXot3k//j?=
 =?us-ascii?Q?8XNrRT1DsKlRDYudBBmk4kGFZEZqish9eyYS70WaLqfxqijgc9rZgsDWxQ1E?=
 =?us-ascii?Q?g+QvHVV6GoGLY4nek9rVcruRu8Ee7cx8lVw+/limXI7o1CXlRbAmLCF5txX4?=
 =?us-ascii?Q?Nx6yPLz9LdUFyP9LTXIoTrWGMxcL/c3MTVak1lz4cMccjtMI0mELx4tYp2IU?=
 =?us-ascii?Q?zzL1FBpGUV4KHRNlekeo3t64r9OLXCyFKgDvmhZcKcM2dbU6bQ/4aaxNl8Bp?=
 =?us-ascii?Q?TU4VPcOb/mVR/0nuntPsTol/IOj2P4Thox02FHiPJ6+NZYKuiX1kGHwtuTpL?=
 =?us-ascii?Q?YRwcXuE8Qp2/D7NAgggAWXz1ZpWlSyVWejhM9/CUZ2zycL3Z23JtPEEsHawv?=
 =?us-ascii?Q?UsaCMDqyBt3ESB9S+DDwu0ywh79F6oWY1bxA6z6ADYrLh8IPyHdM?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1acb798a-a031-407f-543c-08df5b2c311b
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:22:27.1143
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P/PY30bsR6+VAb+3884Ob6ceNRvAScu8keGkBXeqammd+sbsNVndYgAtyAf4XPUqabm7RLReMJBQPm21FU0NF1MTRBqaZIxju9sOpR/+KpckantIFzIUqV71FTZxhS6z
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

soc-card already have (A) for Card, but card->xxx will be removed.
make same function for Card driver (B).

(A)	snd_soc_card_of_parse_aux_devs()
(B)	snd_soc_card_driver_of_parse_aux_devs()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  5 ++++-
 sound/soc/soc-card.c     | 35 +++++++++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 9c6bd84ac694e..d300e299111c3 100644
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
index 92c5d7329007b..a31f5e7934c75 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1889,6 +1889,41 @@ int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *p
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
+			return -EINVAL;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_aux_devs);
+
+/* REMOVE ME */
 int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname)
 {
 	struct device_node *node = card->dev->of_node;
-- 
2.53.0

