Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092264;
	b=pP6KqDrq+hGj+CfeUB/+qMq7fFx69ch1ow5jsEujNlscDS6CAZl4SkHs+W4MucSA2M2g
	 vxlx7B4pwwVQzsWd8P/0neK3QN3SYgeWyEiWyXo6dJrDCpGiCQJosbc5EJb6okywqX2M6
	 uLZVDyotyeyxF5sOyk2DSg8I88quN/VLvCy2gzy3vNR/n/qqnhSA3ng9h7CL+fpzld8kt
	 8pq2vyuKSPt+cZBIJkTki+axWbP/LKCjDxL6XjsVqgLewGrh4GtXoEqi+Bqn/VoximA7o
	 eX7zMllkX+nFILO/ofb35hMsqsfp5XTQXfEaDfQfrCwfh2QmwAJQe+WoUbYzf5rzHfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092264;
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
	bh=gBG8S1V2Xw/4vheFtQm5rsBzBktQgjpJOKmATdx5QE8=;
	b=wweztO5pG+OSeIhrBUzjSpZE4nvWanEOk9sR1Y0SYJTiGFE10BGkF1W3VepP9tx4g6h9
	 vSTu+M0eVM63M/U9evy0vuCcg7xapQomiMfPLFe6UTvW+0wjAKa7ZEepj/haFcpQ5lQwF
	 7V4ZvytMPqBpxKJrp6CtWxsX5qutD3SiPnCj7iLjnXjyDu/3MyFcsBDycas395Q3Y5Wbi
	 SHTA5US8mzvszMZtGTwJvO5jQ8sU22q4aXJIlctfJbqUNaoKnzGq8cUm1BoFoEiGEiz+w
	 zYtx4e9PgVlpSW5JUWw8kP8yfuldq3b0pbmVGpgaPsThs7mi/kMz0zkEORg23GFbB2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=nAk1vM+d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.37
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011037.outbound.protection.outlook.com [52.101.125.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090DC606A325
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 090DC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=nAk1vM+d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ukkb48nr/bl6rNZhc6FWvCJGnDRnyXAyQWWh6IKyyfwOPqFQJMNMqyUiH9sjgCl/08X4KY3LvVT717KIUF0XtGebeqwvvUJo/nWTezjQwGHVeYVvQqzqWB25bSI+gJUL6/jZscvT7JjH3h9Gr6lsfKTonjAJZcTdXrWCEt8//HrXo4pW5451bWR+heF/GlMOP3h/suRsKZiFTUykYYUAYoEuzRUOfdHnjw17UD5O+GKmyNJ//Y9Vuy8fq1p//1CLpy5YydhUk+NUst3HFuHWnXRbH4g5fRLh7ynCzqv57MQOaATINNhu2ka8fAupIiqzzmDFzFV9drlF9SBy5j06Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gBG8S1V2Xw/4vheFtQm5rsBzBktQgjpJOKmATdx5QE8=;
 b=QM+lFuiecu93jT3/pmVVqeOiSXVJNEzemEk3A13+e8fCY0GohluVSMP3Mx3IXELHBEo59qX/ImiMg6q0N6HejGxsjH+845Zopm/SqD+FRNvOHzsTh3d7vDWIogFubMD1UHhyVWm5boyEvfIywrrx1u5TYTWRgolQOzHV0nX/5jnMGXqQ7lKHR7xoSe+UG/5e+uDXeJcOkqmp37QVsZdLU4ZDPq0jlrASV2+D4mNNVWOqeAJQ6MQRNmPGZ9xDOwQncLmmXaa8fTikWsTWLkbf+B6rEsGrHl5zH06EFDrTJeD3TMTTfypHyRnhdZKKXGiIkW//BkUdnqAyXGhCuKW78Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gBG8S1V2Xw/4vheFtQm5rsBzBktQgjpJOKmATdx5QE8=;
 b=nAk1vM+dNXUyo92mOnmagtTdwRyn0nSVPggh3RnyFHRtmwd5W4zzjbPnfdWXzs+Lmomot+m5Ke7gHMxeaXHpYjWjqrDX3QXOgHZP3PrBWTBFsH2W0NTh0jVi8+sSTwn4DrLGlitguBVdg+FzW2QR51pDzbzF/g1kcFj3seHFMkk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9618.jpnprd01.prod.outlook.com
 (2603:1096:400:193::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:31:02 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:31:00 +0000
Message-ID: <87fqwhpw9o.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 08/11] ASoC: soc-dapm: rename list to widget_list
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
References: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 02:31:00 +0000
X-ClientProxiedBy: TY4P286CA0005.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:26d::14) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB9618:EE_
X-MS-Office365-Filtering-Correlation-Id: e0c50abb-500f-49a9-63d5-08df4f532351
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|52116014|376014|38350700014|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	PmGx8rDTvZaweCfqu6JqWjjvsLloCtI2U2k1HnZBHCIt8xZ7jmohy1B7hxYGSZQkeZn3OoC5o7UVjsB9P99S/TcQJOvNZcPqjKbL58sRccX9TDs3nyWMHeLOzsqSKMv6wI5PGKWk9Tqz59GCUVAOmlPAhibqpkRo8i2SKfuyOXbZ+cyTYBHFq4K5sska+cUifWuAzWOxXTDSMxRQZmapc4cyCWr9EDodGNWZjUQ4nqNGfsAso2E9zA070LZmTq+62Vuil1Sw9UXqwIjSuuXjiiVebt9B7jxQoUy7KP0x0svl2zXWPOTY31gh0mvyawU6LmZWAO599p3RHSv4bulLRTwblcBC6QKMLAVzaa3j0x8Tts0o/n827iwUB4S0bKyG3ck6upxz90OBa7EqGrzb6iNuoRyCh5u4YdAL33GgMk4o5gFv0VwCte+ykhFOBAvnWYPSdJI0xQJ0CAcAw97s+kDvfRVaLi5EbNhEWTnsSMxDhEpXwdPemljJRpSs66fJcWMX83cQdGsKCvr9OfT1ANdSurj6zVk12ObIOOeM+mZazrxrMLAQ8ErhkLxovYkF2asvqbzFRMPm3+f/xIcvUETYLSQqrPN0vo0X/udM9a0OsIg3YDfhduIOp/ZE89rviZYiUzUaNQ9DQKvXiPm+3Zx4QTJZaTzx9/kjuHuDVGi3jm1+ie+E6LAHtGhNmrgcvQtEN+do/wfzc80J0N6nw70IRdCyZxB1+l4k8T3zdbM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(52116014)(376014)(38350700014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?8Fio5/+J0vPVhlZoK4Dg+O1GdA2SmiglgOVm81AguRfGnPpesk3m/zF8vx?=
 =?iso-8859-2?Q?+2/ELXtamOHl5gcvcZEdCfK8jPdLAMHPLQDUeSWx5zKEu4X+e6EDLSdhib?=
 =?iso-8859-2?Q?08ypHkYIr+Slu/wG66kwGp6QeAH9Hd84us0EOIudXkwaqc6W34TFYXoXx6?=
 =?iso-8859-2?Q?etO+Eyp0zi61PgUuYK+8yXA5UegdrUnuRCIun2LfmD0SMmhhLtgbgO1W14?=
 =?iso-8859-2?Q?sMJaMNafq+AZ94A7e75CutC82qZZ+k1UgDWWUJT1spV5cxJ0IRgWrzFUkW?=
 =?iso-8859-2?Q?ekwkvILbdm0qxEy7zM8/t1D1TVj0ofzPtIH2CWkFLqcksg1qGh/dSnTYvt?=
 =?iso-8859-2?Q?e++ForY3cXdvQGL3HDMsmz1/LcrGSF+ZOrCawPflIlXKSu5MQldG4wZIz/?=
 =?iso-8859-2?Q?zfhw+yvB+QlDOKG1hZ0D1fgZLslfEW14wsjq6U6wcO04cXLfkBTsuC/Rko?=
 =?iso-8859-2?Q?3AUjgUuABZeZtb7ca/8iIeVu812JqygEbJ5ntcDgmF51KGB5tzRAB6f2Y3?=
 =?iso-8859-2?Q?eWqJDje6xaGyxCe3dMk1lyhOgIHUGoMrM7uiLwkWv5guInrAe4yMUMdi5g?=
 =?iso-8859-2?Q?svgKM0n3mwUEwDBeba1hiCmxAJpyUYunUrwFYhtIFt1h1g76AAWR1FUI4i?=
 =?iso-8859-2?Q?Inz9ngLykiSxAfSTAxgwrOeTYhQ+BFcUP+F3RKzum5GoEqCQqDMq8iIKjx?=
 =?iso-8859-2?Q?HhO10iq4GFAATzYVNOZm0tjCosnV8x/C1VffmF6Nm+Cz24o2uuqlyVzHXS?=
 =?iso-8859-2?Q?uNmoYjwLTM4LYx29Ue2cvapoxkcm/AAXbnBBFxlsNLzI0fSFC5Ejg/fX+c?=
 =?iso-8859-2?Q?KzV9WEeIUq3HTjDoiAXTTJpIjgCjPrG+2H/CBtPWUrHG9wQ0yYvDD2+H3V?=
 =?iso-8859-2?Q?2HkHUEkb9Cp61w3Xon//trkd4KQoxQGgv6bEovd/88m4aBR9hgYd7CjtWk?=
 =?iso-8859-2?Q?A5+7BYif8dkDOohkhwwk/Uad48bTdzMByG6yhOh4Xvu/vqhhbVu7ftcTqR?=
 =?iso-8859-2?Q?b4+xRqh4XDXctitxmvQr0AWr9T9mwilDNTh25essUWll9BAmqk8Tbk5dx8?=
 =?iso-8859-2?Q?Cy7KBHpIZCvQl3yTupsTaHrMKwJoYoqPjhIRcpHhEr0tHyCFjahdnFYHJk?=
 =?iso-8859-2?Q?40sBxzvhMCxKJJ1grQQvy+pJ93QQZkTlVboP0vVnbFGNULlCxEoFf5fBVE?=
 =?iso-8859-2?Q?D82LO4U9rf5s9n8La5cfb3X0+MpDccHGIRiUtYKTk+qykc3Z206OSK+p5b?=
 =?iso-8859-2?Q?dTKzNUP72OMhckWte54UJnx3cbGPJGFUNgldxC8WeC/9FQNES1t/8vraM5?=
 =?iso-8859-2?Q?yTugNYQRS8YsBicbw2gcyW25irkNN3bB0+BFTGhtw8hL6tDg2p8jr3qRR2?=
 =?iso-8859-2?Q?2SJuith7m+lsOckUwiyJ+deIoUPG+2nCA9i+pKconNMxUqRoowBcdilPwo?=
 =?iso-8859-2?Q?U390VzbF8zPzsVGeCIoVbQ28xeqwax9VTdlNCUhD90OPTUPH12Vplr4+Wh?=
 =?iso-8859-2?Q?V/EJplCddlIBiMBzZuedTwFRg1wDlzLzJ2XQo2/1sCvxtDXVGJvkAppH/X?=
 =?iso-8859-2?Q?xxbMZRaZ8L9tDZ5fd0d3JCKTHUQ8/Dd6LLiAIQ/3LOxziOndum/hd8KTlY?=
 =?iso-8859-2?Q?FunQF2CWvDmHQfBftrwmN8y+9QhsEhqy/bKEdnfMo8KeNLL9ituwhJjmRZ?=
 =?iso-8859-2?Q?j+X/bLl329sLoV+HxbHFdhtC2qogrK/EgPIFu0Yc5Xg6WeBw4bFNoiMSfn?=
 =?iso-8859-2?Q?PsZHI/z19uaf1FcFoLQtOxPEVf0nCc7vqI0Y08Wx2E4zthLeIl1QmVOZO+?=
 =?iso-8859-2?Q?t2QSES9l9hLcRtkSzPkKcxeqMrUhu33XXM19yQ63gfT5tZ7nWn6x?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e0c50abb-500f-49a9-63d5-08df4f532351
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:31:00.4046
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bui9YdQq99Yv3ZNJIN/sKJzZ2Q/ahT72lM4rQ4h5bPZ3nxYCLD4RrfFZIoKQTsCdO38vy7EaNZA5YZnsruk6FYaabMcn6lPm99YB7UfzAshDbEi0fre7FB0DeDFcAAAJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9618

Current DAPM widget is using "list" to connecting to "widgets".

It is unclear and confusable naming. Let's rename it as
"widget_list" and "widget_list_head".

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 drivers/staging/greybus/audio_helper.c   |  8 ++++----
 include/sound/soc-dapm.h                 |  2 +-
 include/sound/soc.h                      |  7 ++++---
 sound/soc/codecs/wm8960.c                |  2 +-
 sound/soc/intel/atom/sst-atom-controls.c |  4 ++--
 sound/soc/soc-core.c                     |  2 +-
 sound/soc/soc-dapm.c                     | 10 +++++-----
 7 files changed, 18 insertions(+), 17 deletions(-)

diff --git a/drivers/staging/greybus/audio_helper.c b/drivers/staging/greyb=
us/audio_helper.c
index b4873c6d6bed0..0de46577090c0 100644
--- a/drivers/staging/greybus/audio_helper.c
+++ b/drivers/staging/greybus/audio_helper.c
@@ -20,7 +20,7 @@ static void gbaudio_dapm_link_dai_widget(struct snd_soc_d=
apm_widget *dai_w,
 	struct snd_soc_dai *dai =3D dai_w->priv;
=20
 	/* ...find all widgets with the same stream and link them */
-	list_for_each_entry(w, &card->widgets, list) {
+	list_for_each_entry(w, &card->widget_list_head, widget_list) {
 		if (w->dapm !=3D dai_w->dapm)
 			continue;
=20
@@ -62,7 +62,7 @@ int gbaudio_dapm_link_component_dai_widgets(struct snd_so=
c_card *card,
 	struct snd_soc_dapm_widget *dai_w;
=20
 	/* For each DAI widget... */
-	list_for_each_entry(dai_w, &card->widgets, list) {
+	list_for_each_entry(dai_w, &card->widget_list_head, widget_list) {
 		if (dai_w->dapm !=3D dapm)
 			continue;
 		switch (dai_w->id) {
@@ -92,7 +92,7 @@ static void gbaudio_dapm_free_widget(struct snd_soc_dapm_=
widget *w)
 	struct snd_soc_dapm_path *p, *next_p;
 	enum snd_soc_dapm_direction dir;
=20
-	list_del(&w->list);
+	list_del(&w->widget_list);
 	/*
 	 * remove source and sink paths associated to this widget.
 	 * While removing the path, remove reference to it from both
@@ -121,7 +121,7 @@ int gbaudio_dapm_free_controls(struct snd_soc_dapm_cont=
ext *dapm,
 	for (i =3D 0; i < num; i++) {
 		/* below logic can be optimized to identify widget pointer */
 		w =3D NULL;
-		list_for_each_entry(tmp_w, &card->widgets, list) {
+		list_for_each_entry(tmp_w, &card->widget_list_head, widget_list) {
 			if (tmp_w->dapm =3D=3D dapm &&
 			    !strcmp(tmp_w->name, widget->name)) {
 				w =3D tmp_w;
diff --git a/include/sound/soc-dapm.h b/include/sound/soc-dapm.h
index 33c4a3e9c1d4a..ca456e3ac9e56 100644
--- a/include/sound/soc-dapm.h
+++ b/include/sound/soc-dapm.h
@@ -518,7 +518,7 @@ struct snd_soc_dapm_widget {
 	enum snd_soc_dapm_type id;
 	const char *name;			/* widget name */
 	const char *sname;			/* stream name */
-	struct list_head list;
+	struct list_head widget_list;
 	struct snd_soc_dapm_context *dapm;
=20
 	void *priv;				/* widget specific data */
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 6ee6cad1acc0d..7a68a2362789a 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1039,8 +1039,9 @@ struct snd_soc_card {
=20
 	/* lists of probed devices belonging to this card */
 	struct list_head component_list_head;
+	struct list_head widget_list_head;
+
 	struct list_head unbound_list;
-	struct list_head widgets;
 	struct list_head paths;
 	struct list_head dapm_list;
 	struct list_head dapm_dirty;
@@ -1091,9 +1092,9 @@ struct snd_soc_card {
 	list_for_each_entry(dapm, &card->dapm_list, list)
=20
 #define for_each_card_widgets(card, w)\
-	list_for_each_entry(w, &card->widgets, list)
+	list_for_each_entry(w, &card->widget_list_head, widget_list)
 #define for_each_card_widgets_safe(card, w, _w)	\
-	list_for_each_entry_safe(w, _w, &card->widgets, list)
+	list_for_each_entry_safe(w, _w, &card->widget_list_head, widget_list)
=20
=20
 static inline int snd_soc_card_is_instantiated(struct snd_soc_card *card)
diff --git a/sound/soc/codecs/wm8960.c b/sound/soc/codecs/wm8960.c
index 7c24c992ffbea..d77397d8efcba 100644
--- a/sound/soc/codecs/wm8960.c
+++ b/sound/soc/codecs/wm8960.c
@@ -518,7 +518,7 @@ static int wm8960_add_widgets(struct snd_soc_component =
*component)
 	 * list each time to find the desired power state do so now
 	 * and save the result.
 	 */
-	list_for_each_entry(w, &component->card->widgets, list) {
+	list_for_each_entry(w, &component->card->widget_list_head, widget_list) {
 		if (w->dapm !=3D dapm)
 			continue;
 		if (strcmp(w->name, "LOUT1 PGA") =3D=3D 0)
diff --git a/sound/soc/intel/atom/sst-atom-controls.c b/sound/soc/intel/ato=
m/sst-atom-controls.c
index bac54c6211266..69b98f3a768d1 100644
--- a/sound/soc/intel/atom/sst-atom-controls.c
+++ b/sound/soc/intel/atom/sst-atom-controls.c
@@ -1480,7 +1480,7 @@ static void sst_fill_linked_widgets(struct snd_soc_co=
mponent *component,
 	struct snd_soc_dapm_widget *w;
 	unsigned int len =3D strlen(ids->parent_wname);
=20
-	list_for_each_entry(w, &component->card->widgets, list) {
+	list_for_each_entry(w, &component->card->widget_list_head, widget_list) {
 		if (!strncmp(ids->parent_wname, w->name, len)) {
 			ids->parent_w =3D w;
 			break;
@@ -1497,7 +1497,7 @@ static int sst_map_modules_to_pipe(struct snd_soc_com=
ponent *component)
 	struct snd_soc_dapm_widget *w;
 	int ret =3D 0;
=20
-	list_for_each_entry(w, &component->card->widgets, list) {
+	list_for_each_entry(w, &component->card->widget_list_head, widget_list) {
 		if (is_sst_dapm_widget(w) && (w->priv)) {
 			struct sst_ids *ids =3D w->priv;
=20
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index f4cce2f590100..45712e75722be 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1276,7 +1276,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
=20
 	dev_set_drvdata(card->dev, card);
=20
-	INIT_LIST_HEAD(&card->widgets);
+	INIT_LIST_HEAD(&card->widget_list_head);
 	INIT_LIST_HEAD(&card->paths);
 	INIT_LIST_HEAD(&card->dapm_list);
 	INIT_LIST_HEAD(&card->aux_list_head);
diff --git a/sound/soc/soc-dapm.c b/sound/soc/soc-dapm.c
index 3ef13d2b1f5e9..f2e739ad8f31b 100644
--- a/sound/soc/soc-dapm.c
+++ b/sound/soc/soc-dapm.c
@@ -1023,11 +1023,11 @@ static struct snd_soc_dapm_widget *
 dapm_wcache_lookup(struct snd_soc_dapm_widget *w, const char *name)
 {
 	if (w) {
-		struct list_head *wlist =3D &w->dapm->card->widgets;
+		struct list_head *wlist =3D &w->dapm->card->widget_list_head;
 		const int depth =3D 2;
 		int i =3D 0;
=20
-		list_for_each_entry_from(w, wlist, list) {
+		list_for_each_entry_from(w, wlist, widget_list) {
 			if (!strcmp(name, w->name))
 				return w;
=20
@@ -2876,7 +2876,7 @@ void snd_soc_dapm_free_widget(struct snd_soc_dapm_wid=
get *w)
 	if (!w)
 		return;
=20
-	list_del(&w->list);
+	list_del(&w->widget_list);
 	list_del(&w->dirty);
 	/*
 	 * remove source and sink paths associated to this widget.
@@ -3906,10 +3906,10 @@ snd_soc_dapm_new_control_unlocked(struct snd_soc_da=
pm_context *dapm,
 	}
=20
 	w->dapm =3D dapm;
-	INIT_LIST_HEAD(&w->list);
+	INIT_LIST_HEAD(&w->widget_list);
 	INIT_LIST_HEAD(&w->dirty);
 	/* see for_each_card_widgets */
-	list_add_tail(&w->list, &dapm->card->widgets);
+	list_add_tail(&w->widget_list, &dapm->card->widget_list_head);
=20
 	dapm_for_each_direction(dir) {
 		INIT_LIST_HEAD(&w->edges[dir]);
--=20
2.53.0

