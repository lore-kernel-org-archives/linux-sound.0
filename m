Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092232;
	b=z/Pf3gFmfTsJj0McH0DbwEf1+7uQNidHQ3xHWYxA4Jxlg2XvlduniDmkU/+h/4KuYZBX
	 2OlNQeygtZeytO0pW6YdV37iBaRfAvSLUjfVANVe1UqzpXO4DDEagFMceabLAZgMcr+nv
	 r1AvzP4pk74XCF33+CiJEfBT9G+xF2BoQi+OZu1hKyRTBzeDltcXN/8j0qvVT2umplpvw
	 AnmQ3XWoEy9y6ZGxxV7v47m9fEpU57CbkA1AqJgfhxHCsTYB2Cl6734JqxKCICpcU9cuE
	 SoewINMeCObQgjGE/hsICS06FYqHXXLAOe7uXtMm3vmPxr0Qffp0Oqv8/5hGh5C1/pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092232;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:
	 Subject:User-Agent:To:Cc:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:Date:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ukLmmirid6HdBhSzPjg+D4zjkIfHbMKWcK5YC0dRols=;
	b=ogRil2ZB+gOHqHZUb+Z6W5y9jepPjPHiKi4aR/KB48cslXx+HK0DRZ/dlS1jhNJvEOyY
	 4wRmw5dQIZDpr5WIoUU1imNoG3lXPSvCE1z1kPLETnuncwEYGpIgUit9CLYEUEfzPzNFu
	 0MdzFGaVNYqkj9yMRhH1TETQgpImu4vpS3vfovD/Q8MhRQov8cWkFpkB+4s/3NOOTxUCv
	 ajBAMHIs2U3yOnFzpo8Q5sI/bwfe6PKOnzU9hxP/x/AzsYT8ogvu4PMWiDlw0ULh7w0gM
	 tDD9LK665t75a1QxG8BT1vTP50gpIkrGh9QmaLDln0sSkeVw1z2x4lkQ/Q+SbdqWTEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=irYKexmY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.64
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010064.outbound.protection.outlook.com [52.101.229.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ABA606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03ABA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=irYKexmY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HBavH8Y4NqvTA5t8rAz/EDsczaGIiZl7JV/iBm3lp/4P1evSo4QKyVBUA7bO4nICEHqYz9CmeepjU0Rr8HrgAF02fUYphMGbUga99SnVIfW3VSxnvS+lLE0OqR+ok+9RaZq/hfurWfpTD38N541JlWQaMEaWi7G/NBcpY58SUiQVT2ZlKeklt/KTPUpIvMpwo3ARecqxhIhAKlpp1NHWjG1+rDG138xs7erdzdg/B4000KZ8S2VzjX3GmpKd6Z5AHO1bUXJrIA5yDUB37vxZAMXT+uRyq9F5kxRtIVlNu3HN/Dg0eHk2IsWCYCTYMCXsYhJMIQzQUioHFcpYp2mcXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ukLmmirid6HdBhSzPjg+D4zjkIfHbMKWcK5YC0dRols=;
 b=E0wLVb1MKeRTp78ZbpQ2kmpL1X49/nLMkFy5owe+K3lbaogNp56lO9liDpwJ8hh4g9TV96tPWmCNobJG2FAxPL5ji+o4ZKk7YzJ93uyQ9i2Esoosixj3JLjlthZ1mcoUhJhy0kDeYQ3HoCqfFcoXrG3B0fZ8eMT7XQd5lbXTxsCLfA2Hea5phVW+eagy25LrrLcb4HSnYQQlzuLynKD30Gb/nr/A6GUwbolPgT3gDbLUZY7PYVsjHDjyXQBlLie8z/Y9LcIu7MkYjQClPe1eOV0B2fjOepvglOkGS6fKoRc2mcgydRsu5ofq/sceYT6xDEPB2YZSED/5LTWNF2+FrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ukLmmirid6HdBhSzPjg+D4zjkIfHbMKWcK5YC0dRols=;
 b=irYKexmYZLh8/2z1kVq0hL/orpbD6EqZkFg7Me88yOrMN7SEKQTMtEAYDa9Jhxuj94Nz2SqkG8j0nvI7kETIYBkIRhNEeDuV50Svi5ewudoHFvhLBjXsScCSpVgTF2fLerGDFQ9H/N8mr0yug2BIx0EAlIE2/TK+K/IakQESKbc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OSOPR01MB899393.jpnprd01.prod.outlook.com
 (2603:1096:604:519::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:30:30 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:30:30 +0000
Message-ID: <87o6b5pwai.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 02/11] ASoC: soc-component: rename card_aux_list to aux_list
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
References: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 02:30:29 +0000
X-ClientProxiedBy: TY4P301CA0116.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37e::19) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OSOPR01MB899393:EE_
X-MS-Office365-Filtering-Correlation-Id: 749d66c1-32c8-4499-3df6-08df4f531134
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|366016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	N13ba5FvoCKecJfoWuCCBiiG5fMFFLs5hjrs8AkGP6dS3oW41K1Vp1u749hGF0w+0H0ZsfwYmIbptaklgijC++En9x1IwYdVSizYrBwwVhHLKD8ZFJFhXgwnR+++bGrXWkyG8zn9rfE+qb5jd2CSG+LlNnb8FkN8pgC5bn1W6iI8dlRINsDNCpFyous0bDW6xmw0Im/xSxtTzQsLcK6UZyjr2dBI8W9SDywGzYXFo5BhgG870AmSRstosnXerdgsk6sVuaH4Kdr0wNIM0TRQvCTCn/1wIYLno3fCfKQNLUeNQmOJaktD+Tih6/YiKSblIEvjxP3QPnKm+t5rhp8i4px9dqWhTkEWQqTOZ3/yJ1H5UcIJgT6tJ64+BW1FcWWlJ4kaJj9VoOeL+7BHp0NCDXrhG29SRnKpqVXaGoHT75g42d14LZGy54cmycwEiujkqWOBfAYxVdfXz6pBu2mSSBfh/Qt+kzu5VHN4h87SIbcLLq1FmTYT2RayXgpwv8ETXBXmrP8EfLPYj2p4A/q76SauEpJ6t/iD2Ij9Qlx2v6AiBMUQrNgvP8MfNPYTrV0MtWDFhUQ+hb4pAtmXojgScpeE3ifNCLWTJAozItWJKrr0u8SEviaSDSkTQ0qjhBHg7dgW5VcNWwhf7SYdtZvwBHxOusT/BcicUqQQQkG94AqD14XutONEHUIJfQjG2PqkxMK0Ofq1ZIF9bpFIs/BpOXi2zcRkhHmEuE8sfdRCoZo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?Flq6rPOoWx/VHXhAC8lDnPuzPX6ns4ZrFHUeKaqGaEO+zsYutlza7vd8Oa?=
 =?iso-8859-2?Q?18zPm+/VWPkoySDc2JJSThdkaHJWYTceBj3znAxz7+krhwqMcANNXyqg/6?=
 =?iso-8859-2?Q?xAw9Eb6SyU1fMMYLI3k8c1j6z8AR5JlqqUtDn5S4or/xA1HMaqTevYu5iR?=
 =?iso-8859-2?Q?5R2WIZDN3W3SaXz4MQCRub8F72oxbVDVBys2q8IWvQyB81uCAQH/ec5f88?=
 =?iso-8859-2?Q?/xl48qSi+GsDfuvzK+cvXerjJ8UEj6H49Oz/8oD8IGgOGFq/ZQrX5J2zzX?=
 =?iso-8859-2?Q?dVW2X/EoS5mvtyccr2MXZVa5r50hF2VhQSLHaEcm5Pj9odlDn7nZBm/2gM?=
 =?iso-8859-2?Q?BHURMDG23dul+gl1jE0tVReMrgOr4xL81Wt1SA9SyUEt2tHRg9G7Y1qE8m?=
 =?iso-8859-2?Q?kGcIsieowOL2nh0t7TUdUmRlhS4eYCcglh1MeNOGPFeA/+MBfm67AgE9wu?=
 =?iso-8859-2?Q?c/FOYiexBEkmsUbngLkwLWUCDVbtzI2g6Pof5IuRVODQu+TK2ZtyJy/NM+?=
 =?iso-8859-2?Q?ntxWF8EY1wCyK5/txJAsgGvuCEocWi+wk7yScz3+HtJIL7TfO12qm9p+J5?=
 =?iso-8859-2?Q?qTOWfoO2FdRxStyMEKhTWt8pXQ2pjKkTkdG5QianeCOvQq67uEDMr+s+Uv?=
 =?iso-8859-2?Q?I42jyMSP9LP9q0P5TsNfkW/UewE0dCRusE+jbVgAfYhFhFOYN6k3q6Wjto?=
 =?iso-8859-2?Q?1J53D/+3k6YBe7SYZ6tsLT9LT+2PIzdox54jAa5FM7ch0c/Zd6PRZ4XqJX?=
 =?iso-8859-2?Q?Z8gZyPIG2DpLL9YQfi7eAIY/2dcfRN0+mcuR0tqgcHOoxAZa3GCQUtU8pj?=
 =?iso-8859-2?Q?Ju/QiEa70ZyeZCnTxbhmKYWTS3btY6LIIDSwmvyAHR9nFgbj6a2XAsQKdG?=
 =?iso-8859-2?Q?BaBNNUReXnjCY2jeIfjL9dzQ17Uiq+m3iozTMsPoyKvUpwOhN1lJZwZF5L?=
 =?iso-8859-2?Q?awhTdYeVJ9ESSkTrnRKqt0pGCFImJ7pKAA2e5ZMvLlqDKb67LwItHmc+kL?=
 =?iso-8859-2?Q?KUFrxNgjzsXHs5FoKAMgWwvF20JU9q034MHn6+ByWJ70DJPcwwoPSSF5A9?=
 =?iso-8859-2?Q?NKnC3x9UMHo01r8lWwaDt5NV0+yOLxzXm6VbzsIBdDm9FnEYMGRuIcDZpH?=
 =?iso-8859-2?Q?fnhuK1YTkc4cQeRMKCmoGsao6PoQJQLqgYEVHH2mdRkrvTK3ikDWg2skXO?=
 =?iso-8859-2?Q?viFYAFX7oHEKNfIOBl86VaWbkMuZKYS0lt3Qxu8LhHyTuIlmbueo0HZV/U?=
 =?iso-8859-2?Q?ZXeO5Bw3jmPOox7keL7eL4o1f/R/a1BqU2E+w+SwkNMmy5eYUQLzPXMuid?=
 =?iso-8859-2?Q?24erkXBg3bqOCPKoTFNNzbzmG8iy8KGEdBeLDHDhNDbhMs6rV/yrGpNM4h?=
 =?iso-8859-2?Q?QpRUcPPvf7vBrQAmuLHefv1aFbMwKC8FdQhbOFPSJLiK5jHDzuBsLWxH9W?=
 =?iso-8859-2?Q?8lWfFXuERFx4fK4tvs2vpGpc1mDr4sL/yUJCUlKKCDh0rwuIQYH2Iwbzn1?=
 =?iso-8859-2?Q?2L3wsiflC4Shd9hiUIqmyCJd0zg+aH3P5CC6LalFQKh+ehVhZuicfiZAko?=
 =?iso-8859-2?Q?mED1Xn668pWbi3olXqnfrpikA9Ot7+oawfqV/lROVbSWfEBoagigMnez/P?=
 =?iso-8859-2?Q?IfMj/werFWYoVLwNkUSt4MKkXc+vdu1tTwZGkGzWgIa9pqkwOdlwh8d+k+?=
 =?iso-8859-2?Q?kus+rtynyGgwlaabyrpdYSgqXgfiwAWhDsvrbGi4qG+8SaWgQiCBTXCtix?=
 =?iso-8859-2?Q?uv9/6X76qKIb1CleQuR5U7Zz7+Drz/bc9pfjVlx5ZsKGCKqk13zuevCyEg?=
 =?iso-8859-2?Q?Z6+r17Qf+F4cyu5VJ8VJfZP16+o2z6dgQtAcno2r5jQzI1S6+ejz?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 749d66c1-32c8-4499-3df6-08df4f531134
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:30:30.3356
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zVVxUmxb9g3wLJ/F1Wx/wvMjAX96BoL0fOAr0cgTqOpCMegJfz0G2nPV80jCVSASgyhgUJrz6FhMDS+7Ch3eJADCZ4qlMyy79h52EBnCXvYs1dNWenqdR1eHGVhueQWe
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB899393

Current Component is using "card_aux_list" to connecting to
"aux_comp_list".

It is unclear and confusable naming. Let's rename it as
"aux_list" and "aux_list_head".

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 include/sound/soc-component.h | 2 +-
 include/sound/soc.h           | 6 +++---
 sound/soc/soc-card.c          | 4 ++--
 sound/soc/soc-component.c     | 2 +-
 sound/soc/soc-core.c          | 2 +-
 5 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/include/sound/soc-component.h b/include/sound/soc-component.h
index a5fc083055ce5..72513e62f7511 100644
--- a/include/sound/soc-component.h
+++ b/include/sound/soc-component.h
@@ -219,7 +219,7 @@ struct snd_soc_component {
 	unsigned int suspended:1; /* is in suspend PM state */
=20
 	struct list_head list;
-	struct list_head card_aux_list; /* for auxiliary bound components */
+	struct list_head aux_list;		/* for auxiliary bound components */
 	struct list_head card_list;
 	struct list_head dai_list_head;
 	int num_dai;
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 5abebfa329b52..0a184462763d5 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1015,7 +1015,7 @@ struct snd_soc_card {
 	 */
 	struct snd_soc_aux_dev *aux_dev;
 	int num_aux_devs;
-	struct list_head aux_comp_list;
+	struct list_head aux_list_head;
=20
 	const struct snd_kcontrol_new *controls;
 	int num_controls;
@@ -1080,10 +1080,10 @@ struct snd_soc_card {
 	list_for_each_entry_safe(rtd, _rtd, &(card)->rtd_list, list)
=20
 #define for_each_card_auxs(card, component)			\
-	list_for_each_entry(component, &card->aux_comp_list, card_aux_list)
+	list_for_each_entry(component, &card->aux_list_head, aux_list)
 #define for_each_card_auxs_safe(card, component, _comp)	\
 	list_for_each_entry_safe(component, _comp,	\
-				 &card->aux_comp_list, card_aux_list)
+				 &card->aux_list_head, aux_list)
=20
 #define for_each_card_components(card, component)			\
 	list_for_each_entry(component, &(card)->component_dev_list, card_list)
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 079312216a3b2..e0f617077ee80 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -248,7 +248,7 @@ static void snd_soc_card_aux_unbind(struct snd_soc_card=
 *card)
 	for_each_card_auxs_safe(card, component, _component) {
 		/* for snd_soc_component_init() */
 		snd_soc_component_set_aux(component, NULL);
-		list_del(&component->card_aux_list);
+		list_del(&component->aux_list);
 	}
 }
=20
@@ -267,7 +267,7 @@ static int snd_soc_card_aux_bind(struct snd_soc_card *c=
ard)
 		/* for snd_soc_component_init() */
 		snd_soc_component_set_aux(component, aux);
 		/* see for_each_card_auxs */
-		list_add(&component->card_aux_list, &card->aux_comp_list);
+		list_add(&component->aux_list, &card->aux_list_head);
 	}
 	return 0;
 }
diff --git a/sound/soc/soc-component.c b/sound/soc/soc-component.c
index 21d6579a6dfd6..eedf8a6d312ba 100644
--- a/sound/soc/soc-component.c
+++ b/sound/soc/soc-component.c
@@ -1785,8 +1785,8 @@ struct snd_soc_component *snd_soc_component_new(struc=
t device *dev, const char *
 	INIT_LIST_HEAD(&component->dai_list_head);
 	INIT_LIST_HEAD(&component->dobj_list);
 	INIT_LIST_HEAD(&component->card_list);
+	INIT_LIST_HEAD(&component->aux_list);
 	INIT_LIST_HEAD(&component->list);
-	INIT_LIST_HEAD(&component->card_aux_list);
 	mutex_init(&component->io_mutex);
=20
 	return component;
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 894a81b2d9836..47a5d71da0fcc 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1279,7 +1279,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	INIT_LIST_HEAD(&card->widgets);
 	INIT_LIST_HEAD(&card->paths);
 	INIT_LIST_HEAD(&card->dapm_list);
-	INIT_LIST_HEAD(&card->aux_comp_list);
+	INIT_LIST_HEAD(&card->aux_list_head);
 	INIT_LIST_HEAD(&card->component_dev_list);
 	INIT_LIST_HEAD(&card->list);
 	INIT_LIST_HEAD(&card->rtd_list);
--=20
2.53.0

