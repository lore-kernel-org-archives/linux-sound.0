Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813241;
	b=cfytwBFn1WSut5K9AibTIkm70JUnV9+ewLsDJiXeDN/J3gbL5Oq/MtAx4U3imcqse1RN
	 /4Cy1IhUW5gXOo9jFcmfIn4arhmxA3eH9fLO6Ovl6+Dvc+uzonWcAcRgHEVR1YOwjyadj
	 bcZyWu6ANTgUNeDGol03HlYsMRbxe5IXm5/drNXsdw/OwpxCSGvrP3Fe8fj0wQQhfz6zB
	 68QDD+OBb8YvhMeitd411X0v754RMPU/S+Wkw2BDGhJScv3/QYPMA2swUzY/AlnaD9FP9
	 h/5WEEosP3mxA0NYO7cr22yoMV+zr7mj+VfD4zOCm+uDXRkYOkTBeQ3uE/wpkzANOQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813241;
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
	bh=4no3+gFJaC2JKyyXA+YqfIXisW9YN5nYMOsL3rmkXC4=;
	b=L5Sl4kVML8gXM/zus/oA5N/kKSvlhW2FGo9Fvi9mMk/NKvkochKmGIKqla12cR9H2ypn
	 QgjB7ndXCpF1EyxNjFdNo7X0UdPr3PFi7yAvWZhYedd9PCFaFI8X4/Ow1p+gGGCP0gv9o
	 lh8vnAfDKNqgsFp5lDRgk/2m6uBOmsuI/3l1RloJliG8m11regpT06mcTX3hvNSTbcWo+
	 OZzqBAlq+Ci39Hpfn76BFG1kMDawJ+96IGyYncoNt3RDkHvbCedVHQ28drjuleYPkS/bu
	 oUbcIrxfqc8+eUsiRGTP7lTORqJFJ1hPgZsChAI8CJR8zOOOOtr46pjbhmy/ArXDnbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=aUzrG2O8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.64
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010064.outbound.protection.outlook.com [52.101.229.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82DE606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B82DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=aUzrG2O8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aSvADKeD2FyZCgnIKnLfLqiVmRcbzElWu48LOGhhvoSzagArwrBpUKQf+/vwSQOT6yNQGxPVYtAgNxWtPad8s6ika+ugabZEvGlashmYwIv2jJcJUVRPCZV7iobn9X9zi25KxpQnCD4RyXFHhzwxyGDZZlz3HtkZt0ju5nZKDopk7riyoekbyEGY3OEjuGGllR8h5VrNYh1wxpUfbx+zkgJE+TctPRp+SfkjD1M5LITi65WrbVw0LT2KmhhDukN/kn7N4vXdN7RUm/FLJAlOC/P0sC52z4IYlbHBb7HhqHFxs562AR5Lj00T3ThEcI8+tZ0O1ELItoBGM5AyRZmFvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4no3+gFJaC2JKyyXA+YqfIXisW9YN5nYMOsL3rmkXC4=;
 b=gEuxihc326yIb/h9l2nVdT6pIz6KwdwF67ZOnBIS/BhERpa9/J6Nbt6Rj30Qf6Mtlrw2x89Dkpfe/KBTNJ54RFZpmUqN5kdnL62TkBx2mcEKGs+xU/Jv8YBexKCr78TnYLd7rl+RcXm3LJN62DCAEsxk6JL2WgZIfxB7Hqn245b9lxeSDywZKQr91JUS7w+LC3rIU8r4ww7jiAvaeoz6ntnBysU40Ulv5nq8FZVCo8z6YUaaBF/Hlgn88/UZtOCib0sn/pdXbOOyqtyk4SDPJbtijdXObaVQ5JPXRlTms4FjNbPBFH7b/qM4Vo/v8814KOZQagxx9+Wi6LAxThX6Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4no3+gFJaC2JKyyXA+YqfIXisW9YN5nYMOsL3rmkXC4=;
 b=aUzrG2O8C4Om0vPat3Eqj+7aGN3HkirtP4F5aIQDtRiNQncmFvxEB50WqyTH1miHxFyLeCFC1OMhl4qliBJ6f+7OoQn7UpmH4PrOSz1Xw+uFKZSYF8PqqJOzcGHJnb+uIuEUOc3/w7q2Qo+69H1PdkrWx5b7Uf43L4PcbVS2eds=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYWPR01MB9678.jpnprd01.prod.outlook.com
 (2603:1096:400:230::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:33:57 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:33:56 +0000
Message-ID: <87y09jbhfv.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 01/26] ASoC: soc-card: makes snd_soc_card_bind_call() static
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 00:33:56 +0000
X-ClientProxiedBy: TYZPR06CA0017.apcprd06.prod.outlook.com
 (2603:1096:405:19d::34) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 3e76b4d8-8012-4ac3-e51e-08df5efa1946
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+IPMpUQEd4zeUFi773DOXRuJahlmVZlbFx7Ri/j8M9aEriNt+gaI+nh6Ni956tKINxhaPy7scktYAwHwUNY0R6kyM7HGT5Ie0K8oa1hSyjuT12gsZ8amhiPDBTVh6bGmOu1Z3/mIHApWFYL114L0zXAN1nOq4E8kFVTv3561JKwQjnJQAU1tJdm9hIizu7sIp5D7pn3jU64nFfd3c+XiKhs++XeUM3632CbHayyuzUG2gfcriirc9GKon6G9o8Z623fkDi//4AJ/unUpZMK/DuGB7BtyEnCP3MBiljPJjVApu214R8g7umUYfL6R32RyTRaEeT0K64AKQUgc5h+ha//harQyKsku0g8hkPlMVOv+cBtezaLg1btYq6aPCAS9Lvel79TUUZbbHTmu3AuiS3RMcbIYGCwRrERvr3Rj9Lzvlnr/VgAt2Bwk91i8o3wngaGPRsGfNs5KwcAe0h/j9jQjDVZBoXVPVeuNZTq+k3fMphV8VbtJG/dmpvvRVKp7gGoS4jguTN3FGSF/aqhEqMSalEVuKBog3C7GkT+v0GzaUfw0eojlJP0Cs7g9NE5b+V3lqspcOnLxZ09sfWqNV242lJ9RkMkKCIAybxzu7U6GsNkODHU8PD51g9xP8fVo5G038VHROqdYYpVE91BW9U2+6Fv5L/7V1vq7YDpG/1ph8c6XdIp6w4S4c9WeVPIraQtTa5APSzKvdb+dg3wtVtLGW0jZXhbrHcBrXldeypI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?kj97Z6Ad5FVNC2Bx5UW1dIxDj7Cbgo1mxmKmEhA9blrtmR6dIAAvX7nWaz?=
 =?iso-8859-2?Q?7A78fARyvDUst00J+KikQFj5Rx+j/H2qNipBL+jlOj8qhDSCkIfqpSeKeP?=
 =?iso-8859-2?Q?cSQXRiNb3U78GA+qisPjunNpRBHFifNNB3wkFyPREdrUEAI2RvzJdR09Y8?=
 =?iso-8859-2?Q?Dq7HgCFdqdZ+q9odTWU/s8wEXtrW0gHSbw/oVXN1gjupcZecXeO6OG7tPP?=
 =?iso-8859-2?Q?PSAwsxk7U4GI3lS7aowXbFbPlylZPaypvwO4uc1fRje4toUu+OPHpVqp9w?=
 =?iso-8859-2?Q?iW51Ytk4h+STmvGHZY42/KNUB7TbPyKHIvGel9Kv+4qjIegJzIgB+FPm2W?=
 =?iso-8859-2?Q?KMVRw2EK+YXP3r/cku5oAHeN3Fa4FfNPMXEPGWLdJ0m7KkRnguE2+psc8d?=
 =?iso-8859-2?Q?QI7nnBbp+re8pO/Sc0/iS1YeOwh2n1K0c76kddsxCNiLqHa6DYK5pCKpnC?=
 =?iso-8859-2?Q?0Fhw3eTWCSQs3rzcscOVenaIQeHSlVo8gqh7fMSeI8Dmf9oPY/WpzN04nN?=
 =?iso-8859-2?Q?Mrgzv50CBhluHz9xgN0PN7aOqUPGYxZ/ExYCbkxIPRfp1YEzVKUNteOiAJ?=
 =?iso-8859-2?Q?GeaJayF9DvIh5zu3qSg9AvwO0fIcwnypWA2Uafg2LtZfa26DLeTOfqxft2?=
 =?iso-8859-2?Q?oJ4AdCCw8ki/7moy70I96dV0ha6lax9WWI0sAISQYB2Y8tl1Q6pAuC9orA?=
 =?iso-8859-2?Q?JfL/iaxTMlvuVGTbxEEHa0iunFVePzF9p58ZkDQW0SDNu0a1e7BbnB0jVj?=
 =?iso-8859-2?Q?ZTx9y/a3osTsWp+kDVc9Jl2454qwS+/R5revvKWS/mKjI0hlAnZ0dCgwbq?=
 =?iso-8859-2?Q?iou1RJUXQTMHKB4VIaTtRHiDiAHsPbLLxnKUiL/oXn0EB29Zbmd11mu3+N?=
 =?iso-8859-2?Q?3W54+axhXy1M6gTO1eBrOgwCbV6LHCGgTwCENwNkQkXp4w+oIcgWWx/vTp?=
 =?iso-8859-2?Q?1GzXAOfFQciHLEWjFznpizClKIny1jN4WZpkV1I1OA6IInCKGf2z5U4juU?=
 =?iso-8859-2?Q?5YLt8FFdFxSVXp1/wn94FIGHH3G3kgucZBl8QNRAMRJOxk+aw8SAzk+qop?=
 =?iso-8859-2?Q?c7g6nxCIU1EBGLdxbbLaUAuGcLhx1pKcS6wpVlEOA55lqFVYwqjlmfEiJ9?=
 =?iso-8859-2?Q?H4PmURAmFYg2Q+YIrWbnx0DXoQrRkOFVDE5zAGJQXnxnm2jstxSb/Pu+7f?=
 =?iso-8859-2?Q?Qi4lLmLYGtwfZFxmpCHvrfTDYc1ThNPK/D2/U089IIRc6obABNg+RAe4Mk?=
 =?iso-8859-2?Q?KehshnMnjmUFpwd7tFFiBYLq8AxjTbCds73368qXIT3P/PeRqHV/SlxOQ7?=
 =?iso-8859-2?Q?dYqfJcwi0qlw0p9XwvJ+WUZJ7G09hgClNNJyV6CN1ljYpgijHawmbpzypG?=
 =?iso-8859-2?Q?MkKWwk/BC7ntAV/0kwe2dftFF4IbPtfQOnMjEb7sABdFb+S+Jq6exmqhYE?=
 =?iso-8859-2?Q?I6Ji8sRpNXClwo2duHb+DZNbMHlfL+fVtCHfuoC0LnN/s4PkhVUW80kMxP?=
 =?iso-8859-2?Q?+gW+Bbce+nY4aGujB/0RjPgj4n0Xfl2daPNm3heKVGIsfNbITqdPWA/lyv?=
 =?iso-8859-2?Q?rDydvdVwwnGsmXFpLBtzL0VqEFFm7yYytr402+Wh9J5zGV7OEev22/zTmI?=
 =?iso-8859-2?Q?SRDA3ZB0/Ic3mxQOATlkO6LpKWMxcNpr2Q9mmi8Azuoq5LX/n+7VjikaER?=
 =?iso-8859-2?Q?MTHqhuhyV85DcLe/mMJqtNrbd1WciB2YTW2SHRFSJ4DhJiseDR0UF3m8B3?=
 =?iso-8859-2?Q?V79QAaq6DR3DSadHZagBuVTQudPOZqfDaWDy83CJ3db2qsYLY+09QfoVLV?=
 =?iso-8859-2?Q?dWlepzu0AkegP4CjS6nKq7AkGM4k1Is=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e76b4d8-8012-4ac3-e51e-08df5efa1946
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:33:56.9672
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ro31VluR7oZLqJrAHvgqcHAX3u08Xj5EV+w5V4r9wQ+H8KjGTLcexQXWi0CXHGWqOgHqnhep2defWvAd9wP3b1zpHJF9EK7S8oeMK3GSjSq+65wdZsNQC9AVPnHJ3VBI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9678

Now snd_soc_card_bind_call() user is only soc-card.c.
makes snd_soc_card_bind_call() static.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 sound/soc/soc-card.c     | 18 +++++++++---------
 sound/soc/soc-internal.h |  1 -
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5cb6d11ce60ca..0cffef9c1c7b1 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1122,14 +1122,6 @@ static int snd_soc_card_bind(struct snd_soc_card *ca=
rd)
 	return ret;
 }
=20
-void snd_soc_card_rebind(void)
-{
-	struct snd_soc_card *card, *c;
-
-	list_for_each_entry_safe(card, c, &unbound_list_head, unbound_list)
-		snd_soc_card_bind_call(card);
-}
-
 static void devm_snd_soc_card_bind_release(struct device *dev, void *res)
 {
 	snd_soc_unregister_card(*(struct snd_soc_card **)res);
@@ -1158,13 +1150,21 @@ static int devm_snd_soc_card_bind(struct device *de=
v, struct snd_soc_card *card)
 	return ret;
 }
=20
-int snd_soc_card_bind_call(struct snd_soc_card *card)
+static int snd_soc_card_bind_call(struct snd_soc_card *card)
 {
 	if (card->devres_dev)
 		return devm_snd_soc_card_bind(card->devres_dev, card);
 	return snd_soc_card_bind(card);
 }
=20
+void snd_soc_card_rebind(void)
+{
+	struct snd_soc_card *card, *c;
+
+	list_for_each_entry_safe(card, c, &unbound_list_head, unbound_list)
+		snd_soc_card_bind_call(card);
+}
+
 void snd_soc_card_mutex_lock_root(struct snd_soc_card *card)
 {
 	mutex_lock_nested(&card->mutex, SND_SOC_CARD_CLASS_ROOT);
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index 3bfa4273d704f..57d2e900d008c 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -34,7 +34,6 @@ void snd_soc_dapm_suspend_resume(struct snd_soc_card *car=
d, int event);
  */
 void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse);
 void snd_soc_card_rebind(void);
-int snd_soc_card_bind_call(struct snd_soc_card *card);
=20
 void snd_soc_card_mutex_lock_root(struct snd_soc_card *card);
 void snd_soc_card_mutex_lock(struct snd_soc_card *card);
--=20
2.53.0

