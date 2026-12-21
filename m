Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813336;
	b=LDQW5KZSo2oAwiZve1TEEo8wlqfuX6/9UVZdppDg5TeT5Svv5qxWHcJx8CAKz+EtiU1b
	 kVGUjNF4uE1fZD4ditd07PIFx3jJWXgcsC9IQFaqRvyG1zvpTaTHi+mPrz34sQnlq3bAP
	 hU0NSg3Qi2Wa2FK1QJEqgYcOG/ntwIJj0hkTOGWjyLsgqTktpXv8gPGkK/V/wRBucGdmh
	 qGMMQcY67yvZFoFno1mo5XTmWrJ0K7Ua9ZUQiu5gWK1x+o+viL1A4+9rfLhTTGXZwiVaD
	 CDciAJ+Dk9yp3C0C8XHo36U1DknWMTAPCcfC8GOBavgiw8qtvEYFUwD43N14cd//8Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813336;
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
	bh=W5C3bCTEQzP1Ibe0pKlDwAkzDz1+wxs9yO/VkUq14LQ=;
	b=WntvKoZ4L9FY0e7k7xLIRaKKpRxknORZQCfQQ1H0IArSSq6QjLDLbZ1/fMZKz4POH4zj
	 AX5pVacwXZkf7rhV66R3zFdhtJJz3Xm9tFjfNjp65Npg23JXmDPaAidALJDjv3I49ZkDd
	 L8PiqyvhwYJ0VS2rN25QQ/YgbaM5hGWD1C0VrB+GEVFW1FW2LQl2okzsPIozxWcbs3je/
	 zW1ZK99+VtKV2/tY46dBFLwxWtqY/JkPJXC53nmllbCPEp/tQJNoFDyNVKud9MpPOJq8F
	 0fbWaHuDBXyvPAgXDXIb1T240nW+cqkJ3Zrao6FUDMZvnYInEDMlxyGWdaEDsLNRxVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=OdRG6sMW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.18
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010018.outbound.protection.outlook.com [52.101.228.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368A7606A33E
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 368A7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=OdRG6sMW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q2mOAp0OtOVGUn5JyXvYgAc0uUNNH0Dt9KOM1Ve0RBzVUzrmavZOFvkBHTACgSch9+H8dxoDVTpawe4Gc8hz2DBBQ84xvhSAbRixb+RF2OvE5smgctNQm9MtUUBNsqmFpHP0on1y4L+bKupVOxPTJUxQZOC1jEbaQrz6VZjB1Nd9BiP9VIeQtweTdDTHVDLQd63zI6Pr8vFIwqYeRCtP3pjiDz1VPcO4I3F81wPouYoMbRhySKNQa7s6e05CIAjEXgCAonqyg08Y8leBhWP97f9RCejpSmREjsxTv9nAZSJ3Yq32qvKEd/gnigacELsKoIjKQYjzEmc4iMWP6Q6r3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W5C3bCTEQzP1Ibe0pKlDwAkzDz1+wxs9yO/VkUq14LQ=;
 b=Th6eaWqoYW3y/mIRcCFucw+1TF+XLXpoxRgu9OI1bn3aGBh0tXpP1+3kgsSPo22xnhWneNFTZmO/CVKBL6Br6de/BuDS2cs2+dv+2ED6FbJ9yakcN5oL3NnMVLDOox1o1mjnW924yCay/7w0BRS39DAs/LHH41PlP4fwd9G4QeOdUq4XqgjLy7E0vzcP5S4YtODre54Xuq69JIuisqtLJnVQ6IWItOiqAcf7ZA+UNZnNZpX8Ay/ca7Olyr9RoPzf+jyb903aoBQVxInmvUK9rkXRAgw7QjiYT9kQBrqGYyuxuqI2VhTFedRbUAn0eCRmJlpqG4tDsBG7VZMJ4o5N3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W5C3bCTEQzP1Ibe0pKlDwAkzDz1+wxs9yO/VkUq14LQ=;
 b=OdRG6sMWYtvMkppB5ul7ST8My8bIQBYsYw2g7DSQ+oeQMkrsN6ZsXsGaB4mIezi8KLg6x53IFTZO+CT436epE4o74oRHMaJYq3nZsCGZnzv3evUC1Zcro+YEfsqAr+UxqyNslFk0LNGE8yalRQ44eQ8I6vlSUYywvkUY4hCXYPA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB311074.jpnprd01.prod.outlook.com
 (2603:1096:604:547::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 00:35:34 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:35:34 +0000
Message-ID: <87zetza2sp.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 25/26] ASoC: soc-card: tidyup for_each_card_dapms()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 00:35:34 +0000
X-ClientProxiedBy: TYCP301CA0007.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:386::18) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b016acb5-db54-451e-4300-08df5efa536f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|366016|23010399003|1800799024|22082099003|38350700014|18002099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	XoSUCdR1L4eCt5LtiWDSEDRjtJv9GozN+zpHAih4rDxo6stN8kAFkscPj81pGMtGefHYhFjMKjkJO4XHv18VXrX0yrC+vjinztIjie2i7CRKm5+nn+qEzNrBI0+1x+wJh4Dv29ohQm9MiXp6o0g8f0ser42sEO6DJBNpyf3mz2hdg0qdZ/9hIi1A2cyKpbJhHhl5HP8mUmQa43/HvbaCK4WYVuVS7PeRZ+8n4y56juUkvCGXluDPEsd6EP3Uz//gDjy0hTdLU6ArfE4o0IL4bk9BZ9XWler8/73Pnuy9JZJ+rEQ1j4EEuobvWM1+iZWrZWRDmEg3aL2rIkES9JCUAhNRVim0QHXaliAm8EiCMYupk4qRL4VD3kgic+q7GPd2kFU518gPYwoIZOH5qakvVAbxocsxykW/vgXQmKf/8SW067M4EWEzNm/TuGRoPG4IUGd1pkCiPpyqkrtkRr6mq8NvL9hJ1mKJlnEhknQWfsWzJNGXUhJcUFDlEbh5I3zKdYgjJqKTw4ZMQos8YkpthdLwx3RbKhUs9KNlWsdUUc7YCy4Vm9JA4MgZfuPb2OnKQ3rBiaEJsk4dLQ4T1u83Vx5qqu7uIP7CH9JwFuj6y/J3uZEQ1gXlRU+bBsHiiFrh5d1f+eJPpsCvMCwGE8TfFoOCvvojK2GtH1a2rcIM/gHR1FvkcuBRoFPRHnZD/hjKsZjKdNMemM1Ux7FNrhMbhwqQVZqFPFSZUkfUbpSDarA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(366016)(23010399003)(1800799024)(22082099003)(38350700014)(18002099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?RQOItUgiTKLenM/GQfC23SSGz2ObwlOOdBMh3kqjFV52Ib40FABi4kCMrs?=
 =?iso-8859-2?Q?ol8ijAuHL3pqpJLWHgg7dv5StI6ECF0q+7ClXh8ahWFsUBAsS1N7xj66kb?=
 =?iso-8859-2?Q?sk9xC8wRMorcImpm+CzlGDjIhEsD22Jcfe5jPQcuV0h+P6mZ9nvoBNiaG2?=
 =?iso-8859-2?Q?OFwLt+H0PwsTPNk9r8A7TkY13doZn5oAY9Bw0z4rihtzf5yXiRXz6/gdq6?=
 =?iso-8859-2?Q?vdbTbDe8FqSG9xPPaELrLtHFTqtf8gYRkNQ4UAJOYPJoSD8v+FdyuAcqJg?=
 =?iso-8859-2?Q?YvTf+6N1SfK9MnS46aVyYMRVxL8rRCXerP4gHlwYTkuHNl+SaeWvcrU0sI?=
 =?iso-8859-2?Q?kEYRt7uXQ2lIuKiYgbJvBFewRDe15WYfmJ2s5uyB9suVJyeYeDm59VMrck?=
 =?iso-8859-2?Q?UurMawQUX6Cp+AgMPhcEojaIWBRSPEVB2f6UTU9NAWaaVhVRxWlFAVtBPG?=
 =?iso-8859-2?Q?+vQtOvp80EG17LSrfUouoB6eo5UpPMNs+74saAWTOHlqRFIJutSXyXlqyh?=
 =?iso-8859-2?Q?qOJhR4fciHpZdlty6/qhvo2fnr9Ij+UMLmu4VlKBGzMnPcrcDNXRWJviQi?=
 =?iso-8859-2?Q?sNUrH9AN33stHY8KH3IdTmgWRPm/HG6L7dy8Jk4voM7KN/TtVybaZGunRN?=
 =?iso-8859-2?Q?4YRFspLRsE+JqbQ4/xLUDEQeJYVgAb4UnGAKNqD3UazpO8Rzk6xTPbPFhm?=
 =?iso-8859-2?Q?VsFGSQOKGNDL5PLBx+xdXateXJkGDxOlj6MiVGKghLKWgmahpO1wcM3/8j?=
 =?iso-8859-2?Q?Ncx2YLRBK7wJ06S64PwPlrlsTB+5LsJb3ERuQRSmwMfosVKqbAdJsDiYTG?=
 =?iso-8859-2?Q?Ws/Wx51Nv1KqmAJ/ztNv1PqbUdg4Eo0+5z0CdQFbf5MZeolOgmfOtJ7KjE?=
 =?iso-8859-2?Q?/O9673gRzQa92hV/HZ3uR5PTVbu6d2HHTUOQpnKnSgC4VvFOn+eJxYBHDf?=
 =?iso-8859-2?Q?QA97JFD82hAvhufph/WMLroR3ZlwJokQkKK9AGHjYMINg9Y48yC/0f4qQf?=
 =?iso-8859-2?Q?ew5o6KiFSg7tw2NevhOzGTqVnLHBGTXY+LaY6221dkLk5F4Hh08Im8zYXZ?=
 =?iso-8859-2?Q?KOFYRP1jjrQFIVchbI9WBmN+1qrY5Ldt1TtUwHqnDQp/pOQT38yKLFcxg6?=
 =?iso-8859-2?Q?9o3Yvh1NzeSnbykYaBJ1zL5e+/p7dhMr0kZPt90r2YELGqehGF5pfv/WlB?=
 =?iso-8859-2?Q?IG0bQdwMr03RhAC9hxLp7UtRMs5P1Q9qF8zYgoI83KlGd7MgfG60SO8WPW?=
 =?iso-8859-2?Q?joRz5UWNUf/IUXRTYvmbUzc843CnOu6nqvSBM3acFc51V3JC8kuUDh2DPq?=
 =?iso-8859-2?Q?HGLTBqBk3POumZQecdNeSLSKfC3B74h+7uytze2lYbTkd6/8p5jYW1C2Bn?=
 =?iso-8859-2?Q?MG1uiWAO2lJRQZ9f+gxynvW0OZd2FDc2Sb554v0ttjfQniIMQ9NCfBWYDj?=
 =?iso-8859-2?Q?zuBkmW5s2FcmVpO0ntD7ij13GZNSgedNtfh1Ak4qf7yXut2GbJ7Y7EMRpT?=
 =?iso-8859-2?Q?IgUUjOiohX+K23c3ZhknBlLPmDcO5itY3QJ1wysgZf2v6PJPbnWwS6bpU0?=
 =?iso-8859-2?Q?Gy2vb3Z1gaFiYimV5PZkfQgU5frd9RnSTa3v7XS6/ITJDZhfUePP1LROtK?=
 =?iso-8859-2?Q?27D7+O3LRBkRWxunpt4VlRj56mc5K6FRYQchtCXDEUV6tdtrnXUeqbLFac?=
 =?iso-8859-2?Q?ScIzDz+Bt+fxCjpmIIh7N36/pNKHPZNoSPtKs8vc7jQwNSOVKfNqat/1ii?=
 =?iso-8859-2?Q?BTUU04GlWNXVN0aihENLVcqiI5ze/sVuh7AFinN+3u58Uz1uxc90DByMmF?=
 =?iso-8859-2?Q?s68Xz7+xGOuhVUET8usYONeukm9SD3w+wfXVciB1m/9KTGWbmQQL?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b016acb5-db54-451e-4300-08df5efa536f
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:35:34.5294
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UsJG1WqOlJ8f/SNGQrS+/U/7DB1ys3vX0nKgPU4k6o2z5EAMNHAVW5Ivc8q8DSHRDs5MF6VwfiHnRDtm2y9ibtM6NTcR3oIpsUyPFi4kJpmRC5dOwXCYJnO9G13xcmPh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB311074

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Don't use card->xxx_list_head

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 include/sound/soc-card.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 1c1b215643121..22c65f8554979 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -261,7 +261,7 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 	     component =3D snd_soc_component_from_component_list(snd_soc_componen=
t_to_component_list(component)->next))
=20
 #define for_each_card_dapms(card, dapm)					\
-	list_for_each_entry(dapm, &card->dapm_list_head, dapm_list)
+	list_for_each_entry(dapm, snd_soc_card_to_dapm_list_head(card), dapm_list=
)
=20
 #define for_each_card_widgets(card, w)					\
 	list_for_each_entry(w, &card->widget_list_head, widget_list)
--=20
2.53.0

