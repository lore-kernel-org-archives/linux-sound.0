Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813341;
	b=EJXnVr7aTizfq43QoKvD6d9ZP68SKN4ZgNb3WNCIWsyrZy8KH1hBWa65+rsVV+/owowW
	 SwipJAYk4oyQwLNDjxfoB+k2d5fEaofsU/PzNwqcO7CfQGOM58APfAa5hj0oNlL9xlbas
	 KgiZZm3DpRTKat5oei6g+sm6r0FgfGGAUm+xJrQYh+Nl92gqpOMwUSCo8s1oxFjLQri2n
	 GSmmK/7jYGXw4gzaf8RyB4qS96YB24cIjyz75E19BvP8cFTqM7M6nQfzEwHxX90RWfYVF
	 OmshBMCuznkvzffAi/NfdOsipNeP+0wkXDboBozzM+JlZS0MoYdkcD91AV7qMAILJUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813341;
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
	bh=drhd6icfOnqKuXHO8SmUlPvEE72S61wk5drTp/XKUH8=;
	b=m6ufx+XA90wGIV+s1pkDs4YtFKG/EbOxrWj/hLAFYMtssU9f6ByeSzt8ZRaBfmAjkkgi
	 veAtWP7DSqYEE+I89BUlCzjsiQZMQ/SCM5+6PAG7ZOEAmVhaiv0smAB/YwCPOhqSEtKcz
	 QBhLiRRxJUe5D4ArEHfzB8KpqDyRAf7/TUj4FEsGSYiZeVOlvYJkmxwqg9wuwOnFF0y3f
	 KS9PBGCnTTfM365gCmWYIKtyS3hIWdm5A+VrnrO+UoYLaJwPFQBg4ucDnx3hw+DPGdPqm
	 qTzivuh6XbJBmepnd4GEQ7xG2jZCUPjXbPLvMXaeni/OTH5+IfXaafasuxZTgEqr5uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=N3iPeKQu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.34
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010034.outbound.protection.outlook.com [52.101.229.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AE7606A33C
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97AE7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=N3iPeKQu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I1LD7N+ArVp9mmIV403mGm3jJuPRD2LLM3adVv6R5y0JtrMcsLFWtUmWVzwdnWrxHz3tyw14F7dBlxg7IWKSZvYLqqhgfobZSxb/Yvy3VL6syP0wsyhCqeRwx2gXPa9aNVJZYvDXf3Q2OO2zFuMsEIQlUkekjBxfoqDj+1JIuRyoO+PI47vnCkX08rNNX+mvbP1TKl4vcDdKpBtdusk2dMBVKJGgoI9K926Q9VkMl4PxNPcGWAAvsNXB/Bc372CxiuKTu4ZQVWbw5pT3m1w7n4IRQe6gJp5RoZVKqN/TdhSrzayKK5NqeZE3SDVn6uF+PSHCJgCUn21BwSwSnrjBSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=drhd6icfOnqKuXHO8SmUlPvEE72S61wk5drTp/XKUH8=;
 b=c8q7oXvbAp6GYZjE3H3KDd3ZxEMNpVE0vNyKkV5PD+7c8g3eEB7gBf+DaKzpOUz6lmgN+PhIiqr9Qz6gC1RT5qua59WffaRBNFHzJg1ngKBfPte/cKGL6ReA7J+iB37wDP6rduRP3ZGq8G5wjxAWCDRsS17foFYcvb1UneYawvaMj24eDug46ZDdudLFPmsdlH9jphlGDnzB6OEyxRrGaI+ed7kcELeU+tyB0BPzj/BJIUfjz99qgAbsyUj4g2b6jWgBK5zsUAeCiDEA9lsopelAyDOpatxbou68g9E8FoGJ+xDQ7YVzbSKaTZyi1Q07Lmff5o39yTUaiqyoQc6zCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=drhd6icfOnqKuXHO8SmUlPvEE72S61wk5drTp/XKUH8=;
 b=N3iPeKQu5sWNp04GyoqE65l9Ovr2IB9RkNmGNmuM9hlF35ilVmi3snOyaUI/3qp6kz0r3elcGhbfKCym8I2FKPoQQB40c8dttqApJSTURuV1GPxSXaR9uJKVEsB5gn+Y7MTIWzWUy1CExQZW3exJBQKv4Qd6xK8Alc/2dO7m8e4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB311074.jpnprd01.prod.outlook.com
 (2603:1096:604:547::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 00:35:38 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:35:38 +0000
Message-ID: <87y09ja2sl.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 26/26] ASoC: soc-card: tidyup for_each_card_widgets()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 00:35:38 +0000
X-ClientProxiedBy: TY4P286CA0091.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:369::10) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: ab202a46-7fb4-4683-3da8-08df5efa5602
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|366016|23010399003|1800799024|22082099003|38350700014|18002099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	6AP74ZLQiXRF14UbNNWJcPrnyZKjMzeP7WvNFm8YUSMvLuuB99gl1LYxYDjD8g10GSD+q6esfQQ6DYLmK2eUfOAqHLLKake926RzzKm6PIVsideorpGM1yxKMs//6golBTUOZeJRsMUbLyFcrti/jb29qxH42icFkmxRwcxV8BqnEJv52XKjrGfGpA1yI+IvFokVw3uZ9CKUsYU9+KruthjnqBGbl8b3CF41K9cQGbKy4RhGnGE8lekcBpPbH8awpCZB0IEgwJyLA8hkOvaqC01oBRNBDBsM47Xv3r2AuVxnBReOh6HebA7ygEnoOGHWx22K6bXXCMfS3kgTZMQ1mzn+f0WD8T/aao+2e8dPpOXOfE9b169FezNJ2/dYku7HjbjHb48GmBmxV28YNYUkdULo/t8Y4Wl66UWTyw+WbLTbLipnHwHppsxvwARcbtGkFLSHx1bW55C9vnmLIQyffHYAY4SNT3BoDyQdM7+gSc0AXmN+PQ899PH8fuE5QcHjVh35k17sZVwrl2wuFQV8LlhtSfhnhfX9qrPklYyxPeQDdYM0HH+tsX8QXuVZzQrTAumq/miStlgID1j/00Lz3dxXT1xFlFiE/Vwi5+iZPsX/tlbqRE6HfnusoPr3w6FiAkX4QcQsiVoK6AZrEUwCsv41/QImJPEWTecfHC2n9w2HsOgDT6QlbAP5BIthKAjD97C7ujch/SddoPYznSlXQyxbgOkX5qhFXLAiXKKO1Sc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(366016)(23010399003)(1800799024)(22082099003)(38350700014)(18002099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?q2QRw+n4NJC8Q9HePMFTzrr9lHMhjw/oo2L4Kmut6yCCKZVkclkC0iWdSm?=
 =?iso-8859-2?Q?iiWTncAiAYxbQwCLuorxRKpW+yHzPQufdUpvWhSK1RQmcaJOEbjwdIqImm?=
 =?iso-8859-2?Q?WZdZ8/3NjmCQdlJr2T2QIGzSjTomnWw7Ym6Sg+3o9PZMGWDp4WofQDAUhH?=
 =?iso-8859-2?Q?96zzD5ucnQz26fxnmTHUoD/NhjWiWWk6eldo+dbZP4WyVfsYZMR3a99vGe?=
 =?iso-8859-2?Q?pKY5hEgpdxBcW5HtMySAuIFSIkvbJMdNEW+EfkvFhVFzFNtgKvwKev8RvC?=
 =?iso-8859-2?Q?G9PKL/kFnnA116J1w069m20gwSU6P+6w4l/tNc5QFxI6cgMGwpYFKxYnvK?=
 =?iso-8859-2?Q?gGPPq9Qufevu59XrdFWdGeaOImtEni0BLFauSuRJrOmqfmOx6w1TrMrrGl?=
 =?iso-8859-2?Q?1Q30ChqThOZ3hV3lRhT8ouetCIeuMsTsv+ymKEjZ3BsySKpmw7C8BpOpl9?=
 =?iso-8859-2?Q?0gm0wEpJtg62CPJhM8xzC9LaBLrd8RX1ZI8W21lwyC/0Xfsv25OgT3xjBK?=
 =?iso-8859-2?Q?72K3A136idIAQUqw3CL0mz3K+7GrhfXk1eK1py/IQ0h/EbPZHOLu6PlkaZ?=
 =?iso-8859-2?Q?KWt7EBtnrs1KCvefzyWk81XHE9L89SWGjHHbnHbbn7DPRWFsoLA3xqbxGi?=
 =?iso-8859-2?Q?Yl4rM7Sm/hWiBi8fM/V7xIwlgw4+esxWpnamBse7brzy2LvuK7yxHR8UBc?=
 =?iso-8859-2?Q?UNgnmhroNIefjENr7JDDmhAIpT5sSNbQ8eGVVxpC5mBnJkLW2sD4itSt6v?=
 =?iso-8859-2?Q?Taqq42x8nqhgsOlp60K9cBvrQpq+2HR3ztFs5sk7hYKmcMPxEd8BIupS3q?=
 =?iso-8859-2?Q?41nxWxM/oIF9ToycSTYvwdA/xU0rn6rwdYZPIM5Pyhh5IBvW9quL3iGdas?=
 =?iso-8859-2?Q?x1/L8qyifCw3rXYS1osbQR4gNEgnzXV8l9NjFpvXbp1fl1+RFdpVu2M9vS?=
 =?iso-8859-2?Q?XqxhFXwRbNGWfMcJ5lh7PxrpSFyuyJWHSI6mpSGcX3C7LHWwZM4tsNFIY1?=
 =?iso-8859-2?Q?/evr+oO87pMefwTyFX0zsu5boAJdZ6lqOj1wL+FsHnM25N1Rb7PrsNEqgU?=
 =?iso-8859-2?Q?4EAkDV8XiaFZAqyU+qG2NPWUtus4HQHYXXhwFnDqcrwzwg8MkoR3eSR3f4?=
 =?iso-8859-2?Q?MwFFQw1WRnk/5rXf9nS7x7jq0Gmtmw3nHXF9kXf2UzbS4bU/Cy4g7uR29X?=
 =?iso-8859-2?Q?UGhDgJZ6hMcvkRIijUYVUb/kuWUyY6tayHdBrg8etnpNpYkN4BGGt8Qm7z?=
 =?iso-8859-2?Q?mxKC4qSvjgna2EN4f9/8Y9jAPKIGxyEq2hNDEnBC5vMQ4FI1+w3aHuY1x8?=
 =?iso-8859-2?Q?cVal1hX0d6910IcMETDOBQiD6aGja9eirFDSWg1jwSskU1DW2pdWYNZwss?=
 =?iso-8859-2?Q?PmjafdopVaYN01DB2xCAhffASHQATjgtSDDxJ+FYkOfTnYmsmteL4FmTv+?=
 =?iso-8859-2?Q?UTe+QhIoaB5pbp/6ZmEH2qw0sbYn1YaHEpmb19wR5x1RmgyqlYa1A3gIRI?=
 =?iso-8859-2?Q?h2yZBlQcU4+EuExq+l9QHDoJsCJn17y92dR60jc103QO6vZUaRR4Ne2RYK?=
 =?iso-8859-2?Q?DLaLSCFrEg92MBNl0L15q5jf2VBk0vFBfUqRpD90d6L7ykh18YC6RGDngV?=
 =?iso-8859-2?Q?nR8/zJcorCwQE/E+RS31wjDiN7BPT5UzxuKcaOwuTsKSrtBu44vTJCit3v?=
 =?iso-8859-2?Q?lays4boG/e6PiUmtpRB6SEi09zx5oDT4/fx3KM9MmliFYD2zNdTPRkk5g5?=
 =?iso-8859-2?Q?Qlj70MnwnFRDMDlNwowb0bx9ZS0ln9xx2XFZQ/ZygbXRx52oGdO7UgpJVJ?=
 =?iso-8859-2?Q?INp4KejuStcmknBcpuetyTBqheQF8D+jcRjFhWwJsDOoqsza9/x0?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ab202a46-7fb4-4683-3da8-08df5efa5602
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:35:38.8527
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o6yA5OqJMSRitg8RAgRLwXNGDMFe6MKz0Imr7MfiImqs/HwAPK+7MxYfFj6CwLxAEcLJMESGzEksqAvWYmmXjWipbzfubrA8b9Tv/pLlm94848j2/iGl1VQU4TXUVTiR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB311074

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Don't use card->xxx_list_head

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 include/sound/soc-card.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 22c65f8554979..1ebc8a3453395 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -264,9 +264,9 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 	list_for_each_entry(dapm, snd_soc_card_to_dapm_list_head(card), dapm_list=
)
=20
 #define for_each_card_widgets(card, w)					\
-	list_for_each_entry(w, &card->widget_list_head, widget_list)
+	list_for_each_entry(w, snd_soc_card_to_widget_list_head(card), widget_lis=
t)
 #define for_each_card_widgets_safe(card, w, _w)				\
-	list_for_each_entry_safe(w, _w, &card->widget_list_head, widget_list)
+	list_for_each_entry_safe(w, _w, snd_soc_card_to_widget_list_head(card), w=
idget_list)
=20
 /* REMOVE ME */
 #define snd_soc_card_set_drvdata	snd_soc_card_set_priv
--=20
2.53.0

