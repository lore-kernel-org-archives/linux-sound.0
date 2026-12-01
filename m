Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092226;
	b=3ittccFl/m8aamlmG3a6i+vY+1Bf35XLH100JVtpW9Tt7WiZod81hh7fe952o4TKu487
	 a6zPdGC2gq1pvgGLdByQ/SSlT6ymkIlUco4N26IfeDD8TYckY0zwMfGSgrxAdKPOvWB+U
	 INaPUgoSBpYCVPE7wr14vtJ05qw+xHyTegb4VIDRIjYEM/YP+56jrJVuj5CMjPRPPP+ej
	 QeKkljkc3qkSazzydgPNnNku31ZSMdCPDJOfjTJyFCddSSXq2vnDOhxFj+HaFMM+M56nn
	 q5itPg9KjuXlId3h6hJYbCKssc/UiGMmqav5rkZ6nUwi6JUezGZovaqcNvNvkhTHrVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092226;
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
	bh=P9ioH+ogm2oNoMWHRLSXHrw52kKmUtoODGG1SCANlog=;
	b=VlQvTrswg1J6IY4NW7HZ1zAn4NPxg/rHfgzC3JVwa2cEn8wcl5BKuWukdtoB/tko79I0
	 f0PRrzALYsPZ9k18BR1tREKR4wm5PGHn+SIB4Ylhr/lBVG//01sUrG8ne5C0+J2gv4xeM
	 JJR0dyym7TwIW578kx/vF4F9uLVOWs9lNDiYX8ceQxk6OOLpSQkZtU3l8aYEzMx4pKLs6
	 qYrDi59EGPEfirUfbb5CiIu2Dl8bPJhTqeiVlBFddfivi55SvuI3ctXlQ0yH2+hIwcXAM
	 JK0jsJMir3oOZ7aEzSI5GOTeRZGVbavpnx3dEKNjd6SisgV/rLsqwtTlmlVs73xq+ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=hpXeoxM8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.3
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010003.outbound.protection.outlook.com [52.101.229.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1228606A336
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1228606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=hpXeoxM8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GDmVdMhS0hwuk/gEPO0g7ZWBpf+1JxShkG58i3HYVH5aLSV04R5x0Z/DDNsqi6r/Qx3mbH17c+W37Ipv9gfIPM6UvybeSqIICHftBCi9sJYiFZ1ueCeT00r7ku8resWluXYKGFDrLx1qYA6JNsdkv8fj2VJ9PvxXTjFE2G5fqyZSLwLc9UBr3qCBqWLDJqVCSxY66NDiTfItbNturekUcTXI+fJiO3w86ofLNzarh9ZeliCOO0KAPp/o6hbbHFMSOwUHT6s4SEfS4RFmXzoiWXwvOsmsxaCEQsZBNWQZxHpyPEiOWq842tb9njpSlyNqPrlE5HCBCAWrksxzgqxr5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P9ioH+ogm2oNoMWHRLSXHrw52kKmUtoODGG1SCANlog=;
 b=sGjnVid1btG08P+oJ/dcwu7HYW+fumDUnvCKmzHXjrx6Stj/lp1qXZf8lC0rOWEITV3yKNzSr8uHnB0BTb+ChGEZ20+BdCKuwJXmfu60hAAj5G+fr3BaSYmQhwBr4UG5Jz6/E/Sk2D9Wg0cos0M9vIHnXq4QXUEomBFKNrbkGRQjq27WKB0p5ik1mS25iClwlC27FINJylWNTZvZ8GzdRFwBwb79sJT3MQ8q1NRxXtNBzkrVyvrN43lfCo2ykzydrm+ehOn/x40brvVZyWXhEvzf8Hg7ewAycfEdM+IVc8D/IZDh6Golnefxr31M6KzJAutOGxJHQCI5Vo3ZP8z4nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P9ioH+ogm2oNoMWHRLSXHrw52kKmUtoODGG1SCANlog=;
 b=hpXeoxM8N5VzUJyRAhLnqEg57I7KjzLgiUFo1pgYeW8yJrhS5ulgAlOG6CkpSosUUF9UHrBaZR7zNbFI3Af5+DZPfvbyvhrvWhMAmWswVvLGJlrg/8xaA1i2AF9UQzQ1R+Xn1vawP3R0ayCXjsZJQvfVd/9kpM1MkyuYJbEV4Zc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OSOPR01MB899393.jpnprd01.prod.outlook.com
 (2603:1096:604:519::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:30:23 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:30:23 +0000
Message-ID: <87pkvlpwao.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 01/11] ASoC: soc-dai: rename list to dai_list
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
References: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 02:30:23 +0000
X-ClientProxiedBy: TYCPR01CA0183.jpnprd01.prod.outlook.com
 (2603:1096:400:2b0::19) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 86a114b3-f183-4300-f48b-08df4f530d67
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|366016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261102130727099003|261021123027099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	o/3g7UPFpqsGKnOSYCFVoiPwMlvu7TmhWUjKj+idb+BfJnD01KvjpaWPXv8GW17TDlM4bqGQD+/nu0FmZXvqbe2Bk13EwqgCYMlp4fWBnw09PzI9nzQiuWVzCzSjwAOfuTrzOrVOyg4bdDyLJdityTXMhVlnVqAN0jsST/AaX7qvmcPRt5vp2EezJhADFEv1uKZF9QbDioJqrbBia1zsffzg48DV9ayx6tt0DLl1eL28imXVCEbL4r3TDXAlY1Oc4TJjA04NLn6gUnRXvGosDQdQcyLKMsC9Rakww86uMhcKy62Z+/vmVNS2kKt8D7x0fuekSq5aItGpBTBaLTS9eD7k2eTPAhceSnE9w2m22efezaCfAsKfMEbx5M1qTDYKKIEi6VWAUW+4odFqcmJ0oG/0uUtLU1Zdg4iLmUDkxLY7PPQGO5A2lCpQaI+Ulkd7yFBAkHRtiLyeONMr/Uc77ngwxpVVR8xLq0BnpC6Bf7ERPQnfJZ3PZpsO2XFmUm3/m565lvHkQMGu+Bs/h9P0CXB763P76d4p4l6Zvg3a9VYCfeyVb2QDVu20/JB4ZOWbxzrOc03DOLxyRJl9e28o4xu1vZ1Na7YLnh+SaHTqX86nrjmfBz9UJRuRD+9AZo7zFH4RilnSw+bhpDy79Ub5uU+Oy7WgN4Qz+sVkbPYYzB2zQCLj5rR26sPiH78FR98cwLsoV46rEhl228qogA5/rUVIBI+kGpq1bSH5Mfxfih0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261102130727099003)(261021123027099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?msfZL6tK8edaf8YFGeCF/siqVxBosRDxduDyEOrD4KvMEQRSxKPD462kwN?=
 =?iso-8859-2?Q?6ieq8u5mSvpskPPKYXdwZD0B80j7Bx7Lm7IEPScXnlmAEQ1hq5S5xfSy5r?=
 =?iso-8859-2?Q?OXGdxpnvLVlZM/pNjoU/gRt8tiPgt7jDJ53hENEuu1B5AFmvtLQeng3k+t?=
 =?iso-8859-2?Q?kI8Xas0x/FSOsfnmRSUYWpClm8jzeF4S8BQrbkYaHp2sgmHHH8IgJwYlUy?=
 =?iso-8859-2?Q?TieAkCKlFnqM5E2QDe9LFbhoOv3uat/5eKZ1bKayPfQMdJIX+cMNpYzsFB?=
 =?iso-8859-2?Q?Fcmc61dEBTzUivT+hQRf6gV4xRMyWWwqLJpcpXfa70Ym+jhhAUmWYwpW+F?=
 =?iso-8859-2?Q?N8WjAn2jEDdRfsGhkwBAJ52QRPQNh3GhnWSpM75irXoGf86ZCKWIssqKug?=
 =?iso-8859-2?Q?XYKS67ikxbNn8hPee7b5Js9a8CFimDsqO/00a001Vr4PZo4Ny6IPM4h9YG?=
 =?iso-8859-2?Q?cIWZ3VNy6Do4xy1OB6pKMG6B/wwtpkbbFhoMK0+YfTLuzogkAau1j9kpgm?=
 =?iso-8859-2?Q?jhCZ5DLuj+QnpizFtIOVeUR4Y9EDCCIru75pViS2w4a/SO4qHvcx88ncHU?=
 =?iso-8859-2?Q?CAZNxonx79H+JhSmrhCVu/c28onT+Nfo14XSUfMF7cG+qsuBvZ2H0+h4RA?=
 =?iso-8859-2?Q?4rpy0MmUJMJfjTqqtxb6sk/XyqGa2QRK+YSrY7UlbGOO4zodrLmdbs/CZJ?=
 =?iso-8859-2?Q?7rDLVwd+727U2F/nsN9oYSuWttDp9q814RHkp6B1wjNZ+wn1Rq+Net6xbg?=
 =?iso-8859-2?Q?idtj4lJsODDJ4th97cb2w3fpXjZ7S9PM01NaZw5oUUAogK8X1EDzEjeMba?=
 =?iso-8859-2?Q?huKMhg9HWAxGzV59ZsrweTdlpIh+u6Ke8lYr8Xk/GRg/so9SQkjUdOHpCv?=
 =?iso-8859-2?Q?EvaAtHLlWw/xYYQx86E31QtFIPns/LOTWFjqX60n+oGTTeVdSrg3BlarxM?=
 =?iso-8859-2?Q?F3TWZ0KHrcZA5PZDS/puDEKGeqvVPfjSsyGb3fxgHifG/jvPeyZyK14Kqv?=
 =?iso-8859-2?Q?LURtLj1TG/EWkrOJAwFw54hssUVwTwwUawvdQ4uXD7tzCM78SWDTohKsg/?=
 =?iso-8859-2?Q?sBTbig9+ltCM/ME7n87f4tErl6w21R9JFIWDgYiym5xv/D8Gu5s1hAO0Lz?=
 =?iso-8859-2?Q?MuQPCvTJN43ts0fJ0awtYbtNQ0vif3kolDdBpZhj8GzTzx+EcJiuv4/ZRG?=
 =?iso-8859-2?Q?JHu0Dp5+6Z2+d9oI1BZzURcV7H1q2dIPOarQORxdmPOmwm75qPjywXF1Nj?=
 =?iso-8859-2?Q?V28m/5GrjBNYeUpP9LVwttnkFWJXvWPLpyUAmeetIaJ5ffoL8jf7CUgwsm?=
 =?iso-8859-2?Q?qkRt6j6EAjE3YMR/cMITH+ma/DwOqpOGFdeBDtXED6oeXuI2tFNyUrT5tP?=
 =?iso-8859-2?Q?bESXSZE6xUre2vuhVmjPwS9eHlN0ngYKlbnRHCDaNYNNrA/SXOQhIBaicm?=
 =?iso-8859-2?Q?uMJsLmR7eoQB/DzRYwoyDm7BDvGoXREVT0fpOt7s8RiP9hI3IlNWRRNokT?=
 =?iso-8859-2?Q?unwhNJPyhzqUJm/I6/Y1AtZ5DjIJIt9TWpwfZVO+9wl+N6jR/M/kXNb2Nq?=
 =?iso-8859-2?Q?0iCF7SXpJiJt5yzv/WBpJmMIWqE94PE/NqMjSBPcEIVs6fJWTPPNmSDUKq?=
 =?iso-8859-2?Q?WKYVEnAQY5I7d0IgPRnB96AZf3SrtNFwAtoeYeBa/Lhq8uRYqh0Jk9A5XZ?=
 =?iso-8859-2?Q?cCkNGt61FCNLMfGE0xIS8Y/KNvI3rLqhtQZF2y+PovWW3uA6qPcvlSgSny?=
 =?iso-8859-2?Q?gMj1Yyoq7VGEqGoyynW91j7/rwrlePcr4ws07QhiaED+PMelkbIXpPi4Xb?=
 =?iso-8859-2?Q?82tgraPNacHNf2VBk+63Pz9YkHhjvjVCr4HMqjs+rm3A9Oj3wsRn?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86a114b3-f183-4300-f48b-08df4f530d67
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:30:23.7575
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VsYvrl1e9giBFBKIlJ5TahCxs2xvyBICE9nrQ2mqiEP1dDzhbJA8djB4ufsMYJrit2tb7DG12XzVpqh0vZibxj7ZmrqRMBf/LemvTTIVbxrKPQEZgh6mfpFz8dRqYAdb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB899393

Current DAI is using "list" to connecting to "dai_list".

It is unclear and confusable naming. Let's rename it as
"dai_list" and "dai_list_head".

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 include/sound/soc-component.h | 23 +++++++++++------------
 include/sound/soc-dai.h       |  6 +++---
 sound/soc/soc-component.c     |  6 +++---
 sound/soc/soc-dai.c           | 14 +++++++-------
 4 files changed, 24 insertions(+), 25 deletions(-)

diff --git a/include/sound/soc-component.h b/include/sound/soc-component.h
index 8314a2e8df55f..a5fc083055ce5 100644
--- a/include/sound/soc-component.h
+++ b/include/sound/soc-component.h
@@ -221,14 +221,13 @@ struct snd_soc_component {
 	struct list_head list;
 	struct list_head card_aux_list; /* for auxiliary bound components */
 	struct list_head card_list;
+	struct list_head dai_list_head;
+	int num_dai;
=20
 	struct device_link *card_device_link;
=20
 	const struct snd_soc_component_driver *driver;
=20
-	struct list_head dai_list;
-	int num_dai;
-
 	struct regmap *regmap;
=20
 	struct mutex io_mutex;
@@ -261,16 +260,16 @@ struct snd_soc_component {
 	void *priv;
 };
=20
-#define for_each_component_dais(component, dai)				\
-	for (dai =3D snd_soc_dai_from_list((component)->dai_list.next);	\
-	     snd_soc_dai_to_list(dai) !=3D &(component)->dai_list;	\
-	     dai =3D snd_soc_dai_from_list(snd_soc_dai_to_list(dai)->next))
+#define for_each_component_dais(component, dai)					\
+	for (dai =3D snd_soc_dai_from_dai_list((component)->dai_list_head.next);	=
\
+	     snd_soc_dai_to_dai_list(dai) !=3D &(component)->dai_list_head;	\
+	     dai =3D snd_soc_dai_from_dai_list(snd_soc_dai_to_dai_list(dai)->next=
))
=20
-#define for_each_component_dais_safe(component, dai, _dai)			\
-	for (dai =3D snd_soc_dai_from_list((component)->dai_list.next),		\
-	     _dai =3D snd_soc_dai_from_list(snd_soc_dai_to_list(dai)->next);	\
-	     snd_soc_dai_to_list(dai) !=3D &(component)->dai_list;		\
-	     dai =3D _dai, _dai =3D snd_soc_dai_from_list(snd_soc_dai_to_list(_da=
i)->next))
+#define for_each_component_dais_safe(component, dai, _dai)				\
+	for (dai =3D snd_soc_dai_from_dai_list((component)->dai_list_head.next),	=
	\
+	     _dai =3D snd_soc_dai_from_dai_list(snd_soc_dai_to_dai_list(dai)->nex=
t);	\
+	     snd_soc_dai_to_dai_list(dai) !=3D &(component)->dai_list_head;		\
+	     dai =3D _dai, _dai =3D snd_soc_dai_from_dai_list(snd_soc_dai_to_dai_=
list(_dai)->next))
=20
 struct device *snd_soc_component_to_dev(struct snd_soc_component *componen=
t);
 struct snd_soc_dapm_context *snd_soc_component_to_dapm(struct snd_soc_comp=
onent *component);
diff --git a/include/sound/soc-dai.h b/include/sound/soc-dai.h
index aeac0de0c4f09..6ccfcd5002371 100644
--- a/include/sound/soc-dai.h
+++ b/include/sound/soc-dai.h
@@ -469,7 +469,7 @@ struct snd_soc_dai {
 	/* parent platform/codec */
 	struct snd_soc_component *component;
=20
-	struct list_head list;
+	struct list_head dai_list;
=20
 	/* function mark */
 	struct snd_pcm_substream *mark_startup;
@@ -548,8 +548,8 @@ struct snd_soc_dai *snd_soc_dai_register(struct snd_soc=
_component *component,
 					 struct snd_soc_dai_driver *dai_drv,
 					 bool legacy_dai_naming);
 void snd_soc_dai_unregister(struct snd_soc_dai *dai);
-struct snd_soc_dai *snd_soc_dai_from_list(struct list_head *list);
-struct list_head *snd_soc_dai_to_list(struct snd_soc_dai *dai);
+struct snd_soc_dai *snd_soc_dai_from_dai_list(struct list_head *list);
+struct list_head *snd_soc_dai_to_dai_list(struct snd_soc_dai *dai);
 unsigned int snd_soc_dai_get_symmetric_rate(struct snd_soc_dai *dai);
 unsigned int snd_soc_dai_get_symmetric_channels(struct snd_soc_dai *dai);
 unsigned int snd_soc_dai_get_symmetric_sample_bits(struct snd_soc_dai *dai=
);
diff --git a/sound/soc/soc-component.c b/sound/soc/soc-component.c
index de3218bb2b2a8..21d6579a6dfd6 100644
--- a/sound/soc/soc-component.c
+++ b/sound/soc/soc-component.c
@@ -117,8 +117,8 @@ EXPORT_SYMBOL_GPL(snd_soc_component_num_dai);
=20
 void snd_soc_component_connect_dai(struct snd_soc_component *component, st=
ruct snd_soc_dai *dai)
 {
-	/* dai->list <-> component->dai_list */
-	list_add_tail(snd_soc_dai_to_list(dai), &component->dai_list);
+	/* dai->dai_list <-> component->dai_list_head */
+	list_add_tail(snd_soc_dai_to_dai_list(dai), &component->dai_list_head);
 	component->num_dai++;
 }
=20
@@ -1782,7 +1782,7 @@ struct snd_soc_component *snd_soc_component_new(struc=
t device *dev, const char *
 	component->name =3D name;
 	component->driver =3D driver;
=20
-	INIT_LIST_HEAD(&component->dai_list);
+	INIT_LIST_HEAD(&component->dai_list_head);
 	INIT_LIST_HEAD(&component->dobj_list);
 	INIT_LIST_HEAD(&component->card_list);
 	INIT_LIST_HEAD(&component->list);
diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 73aea7291fa73..6db677df91b60 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -44,17 +44,17 @@ void *snd_soc_dai_to_priv(struct snd_soc_dai *dai)
 }
 EXPORT_SYMBOL_GPL(snd_soc_dai_to_priv);
=20
-struct snd_soc_dai *snd_soc_dai_from_list(struct list_head *list)
+struct snd_soc_dai *snd_soc_dai_from_dai_list(struct list_head *list)
 {
-	return list_entry(list, struct snd_soc_dai, list);
+	return list_entry(list, struct snd_soc_dai, dai_list);
 }
-EXPORT_SYMBOL_GPL(snd_soc_dai_from_list);
+EXPORT_SYMBOL_GPL(snd_soc_dai_from_dai_list);
=20
-struct list_head *snd_soc_dai_to_list(struct snd_soc_dai *dai)
+struct list_head *snd_soc_dai_to_dai_list(struct snd_soc_dai *dai)
 {
-	return &dai->list;
+	return &dai->dai_list;
 }
-EXPORT_SYMBOL_GPL(snd_soc_dai_to_list);
+EXPORT_SYMBOL_GPL(snd_soc_dai_to_dai_list);
=20
 /*
  * We might want to check substream by using list.
@@ -1210,7 +1210,7 @@ void snd_soc_dai_unregister(struct snd_soc_dai *dai)
 	lockdep_assert_held(&client_mutex);
=20
 	dev_dbg(dai->dev, "ASoC: Unregistered DAI '%s'\n", dai->name);
-	list_del(&dai->list);
+	list_del(&dai->dai_list);
 }
 EXPORT_SYMBOL_GPL(snd_soc_dai_unregister);
=20
--=20
2.53.0

