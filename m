Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813257;
	b=i/re18xbHrOiPZw98NjED9ZgfykyIIPvgVVJA1H4IsfFRAqviUDjGmV/fotq0rkqGS4U
	 lLW3R0Rig2h12BM0wE0/ZksclrD6N/TCYPbZD9kkgQpjV/uJGHXpxuZMyF29pwVUUXIPL
	 NsYqb0w9dv6DLTpnvJhLogbxQzG7k9pzWq1F9GwM9laDhnZ2hZmBZjbmShXtCGi5w4vey
	 QezlzyyBvjy++ZYgCQ50+Z+i2Nnu3EfHHkwTCDPZEisNVpUdL09OLdtIGTT+LV6CiV+yI
	 YmXZE4/NwRnC/ChvPWnYO7Osj8wchmCGHzl2Dm6ZSjlKwt9rBNMxl5UjrWQJX/iYl9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813257;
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
	bh=dm+9T3dOZF69pBlac/0W+4jljeRUcZTxJsXKLoeD3Gc=;
	b=TeMQr/wLMEyssoo1MDyBMoOZLEDz4meTf+GlDpZda38OUsN9LVTGvCbEVlht8lpujdKE
	 KZOl8fdjlGtNc3qMwj/Qq83OGujOvMbydWxyLGj5LwudJFjF9hhzqrH4hhUMqFUsKftv2
	 NcItGIGVYX9d1xsSoUVag15rqcx9n3YjBdqE5KaliIS/IDvhAzjA7GTuUSsDjABeQEdOw
	 b+lyo5FkWVjk78+5hWsPx0ka5smviaLigcZA8wIs2rR9SLkQhrc49d3jzUdrcEI5namL/
	 w8DG/4v4EYfGDytw0xskS8AtmANpr+CbVYwCA8R6YOnDmb63Eqh4KgTSLtYzMhJefzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="B/3bUrg+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.19
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010019.outbound.protection.outlook.com [52.101.228.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900FD606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 900FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=B/3bUrg+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b1Pg3I/bfAMp8+dvheqjFtlQPC5DlqZXO6rS3p3Qz11WW2zqpRGUDL0xq5ycZ8XT9wVgeN4DWOqvvYuIkUXquwS9T00p1V6L/HlzgHTDv3ENMEjvfC6Ww11tvXCS2FP8bmn/ONv4JU8pjX9c1b8lXQ0qnTVIY1EEc2djWEYeVkXBtFf2Q7o8LgZpGqsFl6x3+JkkOlLvzHs74WjViFXlxj6WEpnqj9aNwUyaufaLOikwYf13XdzmJiipV2H5dCT+6RUvzeUQ9pVqoM2MPkfgfMN4IuMjb07p0Qh9/4STqw5Puwiiw7s4PeNvz+Cf3FxnJAbGn+ll1Zv/V4vGJcJfgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dm+9T3dOZF69pBlac/0W+4jljeRUcZTxJsXKLoeD3Gc=;
 b=QYnO9IpQ2ytRoGM254lGh+Tbc5R4B4YJyKyMxer8rgeZl54cFsDGM2OdcuNFKqGh9u6JM8iMGWU3h7ZHjUblmat++ZjXEuBmHn1NFHVOfmoXyxcpZUgQlWDfPdTRmjaEFh4B8jH9fIg5y9Ikg1gqrnP+zSXv9tq1YIPA1GStolcntry/VhGzWYjLyIgvfLy99QbPYdPcYJopt6TCSrz3OOTGXHA5C7He+L8dSE1wIPSx2wrDYm/BKeFtOBTDrV8PG08+e6pRgboInbpoESIDhXjHey8onSkSiUHcKOSrqrQ6NwnoSwDuY3qFAbHp6QIG9whiOzpnyiqOjuOItQPRMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dm+9T3dOZF69pBlac/0W+4jljeRUcZTxJsXKLoeD3Gc=;
 b=B/3bUrg+Seky23OY68x2GWbPZ43SqCtKIBeMSMOSaGhMk99fQfQ1sfqghGzfrvQ7iF4GsbP7wZnKyO9o4WeaM/e0szIXz/dp/A1BBHMhLxc06cTLWFkZxqk9c+Ut2VAZMxSsmCWKh62RgQ66Zga6ykturudZchxkRQxitUH4l+o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYWPR01MB9678.jpnprd01.prod.outlook.com
 (2603:1096:400:230::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:34:14 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:14 +0000
Message-ID: <87sdzrbhfe.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 05/26] ASoC: soc-card: add snd_soc_card_to_num_rtd()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:34:14 +0000
X-ClientProxiedBy: TY4PR01CA0054.jpnprd01.prod.outlook.com
 (2603:1096:405:372::8) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 59382e7e-6362-4338-ab2f-08df5efa23a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|261102130727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lOHaK26nCfTSst4+Qlq/FF4QBbWfnBre728V8m4Pi18d92R7a5/E3niantY/dmuWMxPdNzovSGOW4NbEqpeVcwsLB3wrwuIjelcoAu081vgRZIVd3Q9yuw7a+jnOJsNPfaV7A1s/VTwez/e5ymyKTSU+hkO97o5iw52pWvIZNwAag52RNqJayyI4Z6X7bKpyWP/Gf08f7Jo8/EoiIDsTqY1nrnoW35GAMmzFysnMAtsIpyq6KxjTaHxj7xDO21kU+h4Wy5KwtkO6NFYQitvL0K954uiniUbWno1SGwHj2Ofy5jl3+nTS82okNTEacxyyN6IqKedx185jsy4gwJm5wo+FEJrZAD051aoOq87SGShaiCOx6cAuADhKrExTpaG2XHwUWlEWDqS09NseNjCMXY+2UXX1qYGgtJMBELF5b4CtnV2brJ8AwFkqGXik+CamKgDSuE7ilZhX6t80mEvC/JUYOSSYkRpxXWToKxmWCTFvAaTlePCKkwfBCyPdHe7KZEn9u3c5+Znn6/fT52mRysXhWGKbhbxpYoWMsCPPKObSMWD3ssKmO48/pRVd6zggkSw4S98uo9IcU2Clxz2onGOj39OaIyezYv1rUpFi0X0uEgRV7x3fSUpVUOff/JGYxIaetJm0MgcN6q3JD/yatQHHcVIdN+ENx9tylNOGdlVQH9kvASfpiCfSdKEju/qHq7H/CNLdGBja87S9JhN+mclzJHSFFaWAx7ZGQQh1Ctc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261102130727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?33OpxsIy8PnPask2ey2/Ch+rnVOzwHuCOerb5kfpIqQoEy/DUoakcR+41H9O?=
 =?us-ascii?Q?liRWyEeYaqD+iJY1LUnZN6N9jaiXS6172DCxCKH6Q/WNvN9KhPncaOvtzI9S?=
 =?us-ascii?Q?DZolfC6fHyXqde+4GosXYacbDo35cIaqKfVZfcrF8umenT/1Xu9aQgbcCk/B?=
 =?us-ascii?Q?via7QMg4DKLn9I3zfdNp/noA+GcoBbnNkrVoJ0+5wuJugI75B2RKYQttVC4T?=
 =?us-ascii?Q?rFiPMWww88oFJuNSBEEXR1ohDg9upT6LGkGrShAkaxBtuppFLxGY3DkHbX0o?=
 =?us-ascii?Q?6tedJEYHWkXTBzVu0A4rz2tRaB36yHQ7Fjbr4xD3EiljcXt48bSgkad9/UMo?=
 =?us-ascii?Q?r9U1SOmy9pcr6xyjYJz6VRG6tb1PFQ88yMtY2juCpxUy7VdYSQw01EVP0xng?=
 =?us-ascii?Q?C5CxG0Sph/dagjLXEGJ/+S76Sbgzo+s3uaS2ELIGll+Ft2iEdAKpdvG8oL5b?=
 =?us-ascii?Q?npO7WNoS7zm4wHUAFAP/1XwMKe2zvgNOFZt9nE1H6M78Q80oQarmgWwL3xQW?=
 =?us-ascii?Q?wfvr9IT/ts5SxZm90FXXiHygy2d0/zvqYMnrJSQaQmjKraT9N5bZY87u6uOH?=
 =?us-ascii?Q?CN6OQQj/4ta8R+dLIlxxuBy5f29hjOr3T4wE6aXa7wKlyatJsj/M6cjs2k5c?=
 =?us-ascii?Q?9tD712OfN1AuDSPXSNw8+yLSgwXWUQ/n2QgizqCGlaCX0ISKYr9aZ22jP037?=
 =?us-ascii?Q?jPGopMmn58xYww+vzFvl5e1h2YwXcPpNmGNkF3uBd+DgkVAbHA0UEy1Boc/q?=
 =?us-ascii?Q?EqftnG/tRmy/zYIEtGtC7w/cxPd3yXD1EaA9Wch7Uzilmx0x8mddU5ScIdNB?=
 =?us-ascii?Q?T2R9yiTp8Dgm/fDwtrfSilsGHde8SK6IStvkeDCu+1+SL7Mc6r1dv9e1L1/Q?=
 =?us-ascii?Q?uXFmp7Msw1uRp8UZKcsPh1PaGS4zOTsTOb/wAvYPjOgnHJNpsCoXmBdz5Jf8?=
 =?us-ascii?Q?/zozkPfl1tqN8F6IPWRdZLAh3ULifZw+12UB9ohGxXzxXll7K8Wg90xHN/Ip?=
 =?us-ascii?Q?ILTW7Ez3/uPB3C0zxAKJGwTcbB5BBFNcO6r5MA2XhkFBrKtmcObrEjcnTAGf?=
 =?us-ascii?Q?MoTcoeRzo6l+5ogCixeiRjKpevuWs08rxOt6rEPdzEfi08C4s2374PHICjGa?=
 =?us-ascii?Q?vBKDfiWDGKTDYg9EjjUP1+o369ct4HmdswkvyRrTtUZo81o/xvF8ssqXAlMu?=
 =?us-ascii?Q?Q1fRhCkNr3YMa03SRA5+vIK2j5VVP5REgZo/xXKjuV39lUBZZMp4pHHxHwng?=
 =?us-ascii?Q?xSVezO111ovpPEHBNq8irI5cOGm+oaaiOGTbqlXatXdIR2bzXywWQsnYhD8+?=
 =?us-ascii?Q?jMeaAe7i6quZUKBlVYXb8XJTmBrdXM2Dx6C0j5gFbvtx31FHRcV9EYEylzac?=
 =?us-ascii?Q?eFVRDXu41zKFFU/0+T3POWWkG70VBLWhhcZMnwLVKTH7lUIYQ9u1gBAXOKBH?=
 =?us-ascii?Q?rcJ9cBBnHSonjG0bbWczNilDb/C9Q1iqieWWKHLBootkMCAHbMTR13gqLxxu?=
 =?us-ascii?Q?C8c9gImSDH6xXdPGJfagP9LnC3rh+vYG5M+e/s3adZmEZIeLok4oEvyuyO4x?=
 =?us-ascii?Q?tT8s7DCO7fURZo497MeCneVsc5K/ev9bEmKbo+Hebgc2sU0B3fKAbTk8Ia8C?=
 =?us-ascii?Q?8sJxrb12Wzp7SSMPysbfCGOf22wrwdXnVKAqhq+UVVzntJJSCxjq6nvq7bkD?=
 =?us-ascii?Q?Duj4AW83Rrk0C8ujf+In+cERRX7ZyW69f4hn3d/9Wea81c8R/UW+ro+C3aud?=
 =?us-ascii?Q?dv+6Mnsrk4Ov45S4gNPwDqsBOxraEy2OaAObEereaF2YatjeKQBT?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 59382e7e-6362-4338-ab2f-08df5efa23a5
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:14.3725
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 96ctphfM1xt7py9vaKbWVgoqDvKIaHKqs3iKLGOuVzLUUT+lIiLSiPK8doSArHoXDofB7/W56YiL6VeFMqAuy6sPNq91FtXJ/1JzFq0bxG22BYtcza1UqVwKcXN66s/b
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9678

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

This patch adds snd_soc_card_to_num_rtd() to get card->num_rtd.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 2 ++
 sound/soc/soc-card.c     | 6 ++++++
 2 files changed, 8 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 8940763071187..27289b869ecc8 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -90,6 +90,8 @@ void snd_soc_card_dapm_mutex_lock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
+int snd_soc_card_to_num_rtd(struct snd_soc_card *card);
+
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
 void *snd_soc_card_to_priv(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 9276cbffc367f..b89bc349bed29 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -60,6 +60,12 @@ struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_rtd);
 
+int snd_soc_card_to_num_rtd(struct snd_soc_card *card)
+{
+	return card->num_rtd;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_to_num_rtd);
+
 int snd_soc_card_connect_rtd(struct snd_soc_card *card, struct snd_soc_pcm_runtime *rtd)
 {
 	list_add_tail(&rtd->rtd_list, &card->rtd_list_head);
-- 
2.53.0

