Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394858;
	b=uN9tw2xzt2pf/5urs2Lqv27VI/DIIukiQXrUQR/BUQ+cl3cR+Mz5OkZmI47lnXs+0PxY
	 sXypLjfna6Sh+MOxfSMg6abMzitU7cc+p7btEDSsoGAMrOZS1y3VzvF5bb3dm85b6iANc
	 AjpiDYC7FFnEqBvfBOMm8kUx2dnZrDvoXaRTOr4162zF+WuryDG6C3/Y/QUxBruzaK7oW
	 gfb4rhVi7anL1JGbswUPOt53/UDA6YvGafFioKvsok/3RugK3zB2tvoCeuRb++dmqOf6+
	 2MPotoCzt4mVUmr2Q03ZYOEx9+SxpjcO/ouTAGW5v+Bryk7L45+m6kBcR4sVM/l9Ymg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394858;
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
	bh=PXBFysZpXzAU0Bx0WveoHepR7DycBBqLWKdhOm7mPiw=;
	b=nnWvgXQF/1kfJ+JMlnrKz008BVgPFY34ccEv0PT7uegC/RtU3dEmNSz8fbts2C83k622
	 bxJWjz+Ej9R2dBKdpYzeKsC/liCsLITle10c4RNMhdlGD6UtI2yPmkChl0xt+UgQo27uO
	 UfY3xcVXTlx7PkUKXNFqEgsfVrhxayIQ6fNsZjwUAFCsXza/MlWXyofpzNFZHK8Q1JVWR
	 if/CQyiAnGZl7IfT73Msr6DHMjQ2Er2WPgYc4EPRA8WQj60KE/4/RKNd12vkfW+ZGC2og
	 O/ygWTZE82Y3w7v9Rk6uMehZFA0h4z8hyBUL1UxI/yfotfA9yAFjaJ9SayaG3aIYZtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=TWXGMzmm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.71
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011071.outbound.protection.outlook.com [40.107.74.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3AF3606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3AF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=TWXGMzmm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FGbYkoDbMmnCXb4lLzSxU/kkW+IayzWngUZPIAfUbHUFXTDbsYupwmMwr1s1I3u1ENoMCoj3/1/7sR5+OpPXmKbYmBeRP1pJMJNCCMcHKxjWZNGCXiWZfmjV42Sxt5wZBrRDcOt0xsOXt0pXffh/wN8a72F7YpoJECBMKZSYtqaOq/Q+PxVUf7Odq21w7U6kafh6FGXscScyAK7LhFT7C6CHlJCgeE9sGsacC0GzWEa2D1BGMcYAcMs3fRH3SYsDHyum+CkcUXmCRkasHMNhas5HgRY3C3SETlM39wjoXCmz5kLdE+R7CWXcC+ItFm9RYoVlhWAhZlp1ok6eec0zMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PXBFysZpXzAU0Bx0WveoHepR7DycBBqLWKdhOm7mPiw=;
 b=OYIobil4xl1CvriIgazHzoyZjhdUekJpnFxhNqVH4gjMVt2u+zzPM3vLJuh7ndEbBCfKhukOWshAqyc7gAzQtVO4fnismElI7Nx+R55TkImYGVzeIUN49rRJ+QYu3N3Cugo9slm9maHfiGFT0/sHFqMT0XIrSOFDSuCtSdKTFhvSX4IGGnuhQlgkAfHN1a8PZDrfSpyN7rSZ0ngsG3lek6F7GHuB+zhEVq2xADaoh8A3qcmHTuletHpM11YOvmyHAmjEHCapdo8t5W/IwaaUUceTvMm7DUuK/ZSWhft9MopQfVzF8EkehrOfmXId/BHKx+liVlXtdIzrjrMoZFZjYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PXBFysZpXzAU0Bx0WveoHepR7DycBBqLWKdhOm7mPiw=;
 b=TWXGMzmmKcCnKDFkIVs2/fom+CuXnStJclwHGE3xSg67tCSOjBbN44GcU/LNJS8rMYgKIDiyXzzLrRiw3Gh+UFk0pkgSHluHJhCEjTK8crwj5aPQdnaaAOkJAOc6whnD6zEizeoLgOWwELGJfntTtjSq7HljEN/GCdd7AaQcAlQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:20:55 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:20:55 +0000
Message-ID: <87ld5pzwig.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 07/26] ASoC: soc-card: add soc_card_to_snd_card()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:20:55 +0000
X-ClientProxiedBy: TY6P286CA0009.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b8::7) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: fcbcbd84-ae73-45c8-92dc-08df5b2bfabc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261102123227099003|38350700014|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lu8gt+qP3aJ5ZJ03nY7ijviKl27u6OqOUiiJ0shM6A7mZrT+A1rkrqUYSae8NVBM+QTI3z1aUOTSh61UxJ8BgWXI7es2OP3KUOjTZeALZs37GMd1EY90yLHYKKporbHmuoXtnSQNxaDuxoyrvlw+aruCSh9pUbeMTZcCoCKquf+2MVM4hBfn2PuwfmDlCfA5GAfJ8h3LnTNa9M6ERCJoLkwPDHhKj8LpLnQHSR+jubvHpl+/I/ND7Qb1gAoAhtm5ndVY4Cn4pOxjuoaenxhiS7xchECHKy7gIDtBb+LICprD8DRD9/Rb3ve0Agi3lmLuaCMHMGpI3zs+dBe44v436FOMghLDGJXf09oNSNWnA13PFqvcKt/CngILmK3jCBKUDwvJscHHUtMZm0G+8ZLpLKIfuHk0dTAaXH9urN3YJwVxKsQZHtGN/+qrvfl1cgP8HZsK058X8Ji/IYReTXJ0XPhG3O1rBlHjsMAW9dv0j6ZTdAe+pT/dTisMW6VZeFP4926v1rjZqSSrQH2i8iIymnkb5fH3N1f2mV02RDrNvxKevPwUirx4CKsTqHCkYoesMdV+ldvJ2f2yt5IG8H8zbp6/qM1KIZeTorddxSqZwZJ3r6Vu3CxQ95KcOUcMphSJO8p1H2vDduCC/ES1Q3cAonn2oFqcmGLuEjnqylXHs9eYg5izELmYCznFr31cG5jm8Dv678ygajxADTYVcBB66y7bDMemsnBzklQkqkbrtOM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261102123227099003)(38350700014)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kNBUWOGRtNJhr5K4V1S8GTqHpqyPZMZti77TFDcllq/1rrawuyXNqLz9hL96?=
 =?us-ascii?Q?rx+5JCHwht5/jo7uslTQvroWVfggaJW8RsCNoUOrRVum5AgzcHmZmwU8iWSQ?=
 =?us-ascii?Q?Nu1ReWjXto0pe+QEV/34BFDXDSlsOUdXbGcotWjph2zHgGb+gdLVythe8VHW?=
 =?us-ascii?Q?W1p3xjHm5ER6J6VpZI3Tgj3mFGZrmhood8EcApVyeBLSmalysgTLLKj7n+wz?=
 =?us-ascii?Q?9DhvvjmJFFxif5EqqpSweIX65FGpi2uLveqWLk2i+oJL/chx1smIgIIHXwJw?=
 =?us-ascii?Q?QfAP4cF+r4gDmd6FS5UUjmjBUO2GL78vizo1NAc+tUBLA7zAg41fAfVG5GGY?=
 =?us-ascii?Q?9K9MyK/snAcbgpeMg7f18JhEtt/gzRyIOi156PRsn/AWjZ1hL8EmIH7Qc6vU?=
 =?us-ascii?Q?Ag6ybArCP1sYgG/ddzHOfQ4iU34jyofSLqRTfqc00ZGtpWBkUzzMFusBq7mj?=
 =?us-ascii?Q?bANlcU+iEj8RfJJdsAcGImGuySmtsP0RLJ3HnxuLAZn0bLnz/Fe6XCxTyOKb?=
 =?us-ascii?Q?5eAflMcqQcGkem+WEcIL4vv/yiVEaxk6YBdN3e39C+el9rgV0xsTS1nR2eg0?=
 =?us-ascii?Q?k0YUc9ZFbn9Z4kurv5Z+nINMlQyLWXgyRifWalUM2NeTZGMTQtFeKLhJQRS2?=
 =?us-ascii?Q?bEa3CARAueGIhOTGkNVCRwzeewzbJIAchw9qCeZSQFuLh64cPq6SXy7TamYL?=
 =?us-ascii?Q?BGn3y4OAYL4MTgPrPY93EFSfNDfXAfi2mrb+eb5/YjqCGFb1+tiAc8VdWVWU?=
 =?us-ascii?Q?g4TKCHpmYsOeOmySdt1BpndbDHVmDwBMQ1yLA0mk0JzioT9OakOH8DU262zE?=
 =?us-ascii?Q?7Uhy0ze8uq0p/hKtQAhnmIZXqLSvR1i08f8DF7Qt0aTl8n5UOCyCEY23V6I/?=
 =?us-ascii?Q?ihDwibK1g6mz3A1j1L4Ayz2ajzoEsEKWBtu2GpXnaQMVErDqK5+H+TwVUAyc?=
 =?us-ascii?Q?1SYjdhx8HRtY/Z+f38GeQkDNQ4b0Pq0H0QU5y47X4OqcCGfwZ7lUB0x393mi?=
 =?us-ascii?Q?WsMst0rKTp1MXpuOiDZSDZDvMSPzx1u9r6i813gg1ModCVdeONAgjOYiZixw?=
 =?us-ascii?Q?NFNgSc2cF1XEn3hhc2rahi6j2SaYxvO1lbTyLm95L5dMlfrOod5+lcMycsJv?=
 =?us-ascii?Q?VGRebM7fdmFnP7a2gWzAr3UoOtVfVNvTSXtZ9owoFXBnSaqNgjKUviUNBmH6?=
 =?us-ascii?Q?6azhE1zKrMPzMutZ3vvsa2OuaObbUC0grKCGs3Je6Czl1dLBUPjgZ8i34jRC?=
 =?us-ascii?Q?qxQce8lFGqchCSRA9R0O8XjxrFMdif7esl4NL+g6+76WunkgXnyJbh4FfmjQ?=
 =?us-ascii?Q?Pjg1bmqhh4uz2AVHfJiRxrobFavcNv00E3BS2cEjpmUfO3jWK00M/0H1WnEB?=
 =?us-ascii?Q?vCH0LYE9uZ9LJf0N8R966sWmrKmFsh1cvviMBKELOxACvnEkQC0tbUZhMWt9?=
 =?us-ascii?Q?r6W9eVfGUk+/3sYwBwmz1QWDRcboZ0DR0fwgUUDELUmDAokbCP/s5t0TAtNy?=
 =?us-ascii?Q?llaH3eqdhFq7h59FMxNnF1SIoc2Dgnw268yVJkkD+K6Pu+6eviCAIk0uN+2d?=
 =?us-ascii?Q?UmrM86JfuzcGtzmup9UsJgv/Jbn0xws65na4rPyTunov4/6/9T0gT7uw6Avw?=
 =?us-ascii?Q?N2IMX7jrbjTqVTwBISy1brJCs+DpjDFR+qkhBPjUwngr3Sgg5Vlm+yUA8q/5?=
 =?us-ascii?Q?RxNvnQeONEqIKhuSUQC0UrZo0FCkRFmedU5Am1Gt1wNhmAkHI/UORM4fSo8b?=
 =?us-ascii?Q?zHMarB85rT8SUPc1Fd37cyOQyseCH4E=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fcbcbd84-ae73-45c8-92dc-08df5b2bfabc
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:20:55.9069
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NgQ0t2ij2niA+9wjeoTmniCyUF2FIT+HmasUI6P34kbkcwhQsMTyO8yvHcfSsmj63lp7PCRUrumv2bZEn8qv9UYOWJSToA5IFxoSXUhlIWC3TqcxQBohGcs/qVtxa3Z6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

This patch adds soc_card_to_snd_card() to get card->snd_card.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 1 +
 sound/soc/soc-card.c     | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index ea986af218189..782bf64fa2312 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -92,6 +92,7 @@ void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
 int snd_soc_card_to_num_rtd(struct snd_soc_card *card);
 struct device *snd_soc_card_to_dev(struct snd_soc_card *card);
+struct snd_card *snd_soc_card_to_snd_card(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 328052561b8a8..0153545d4165a 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -51,6 +51,12 @@ struct device *snd_soc_card_to_dev(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_dev);
 
+struct snd_card *snd_soc_card_to_snd_card(struct snd_soc_card *card)
+{
+	return card->snd_card;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_to_snd_card);
+
 struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
 						struct snd_soc_dai_link *dai_link)
 {
-- 
2.53.0

