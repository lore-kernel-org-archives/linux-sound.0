Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813308;
	b=ZGYPfrF6+O54dzPkbV/CyG5YgX2QCzG8qRqKo3EGLw76i+v0biUergT6fSYoHEbaiqcH
	 5GFSNgWugR3l9vDj3gui/0ts2FBcV++4z7yh8ihds/LGcjWGAeAJWpuKOqdl4Cw4zZjcE
	 geZZQEZrw/G4y7rWvsDzcWgmVJBhfO+qp+0WjaACemcXvqGgDuu8m/B0AzVl8H/evKdOn
	 KchXLCZmSNJJ9oA5CZml4G0XAuCoH883RJXH23SgF2WLAt45Bg3gfG4T0/gsPCVlWfxmU
	 RyYHKcg0ueGjV6kzcOFnbcRHJf29rYaUh0B3Yi6iUZUnEAwamQmtpyvu5TTOkBvhmhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813308;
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
	bh=aVB30O7b/BuDoS3UhJZBJBPhobuyzzbxokyni50Eh4w=;
	b=iVqIeCC5KzV3dwjQLQzqVi68q4Oik4TNxcur5AsxJRRb63Q6GaDlSeMcOMxgQ2wVh4rH
	 PNeri9jGDzUg99Co/TpJLt+JotiB1cOiSSA2bdWppSQcNhMLME4Zsw5LWcAPdl+fPVPYa
	 8CP9ENCK1nwHwIeR/dt/NFrad6fuXWOx3IKAdfck9UlYS41n57n1sNYCUoboWBs0YcLdg
	 biXzCP6KhQ/+hnEuEYnHCh1x7py+/JJMIGzD/nwinv1LVxUikcSlr9UQwT0/LU1QTYIX8
	 xx8/Mhu3eGXZgGQgAa8PU7k5f5OOJkj0uahpUNg0Xm0sc4y9DniTkqLXPW+G6mtyuLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=UgMTA08B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.59
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011059.outbound.protection.outlook.com [40.107.74.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774F960A261E
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 774F960A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=UgMTA08B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p6ZOnZj5RB5SCr1iQha2Fgx72QRTR6GI7cg0dXCOcXi9OniCwAabEZVBcaTq2yHgCJghkRYGy29rKq4CR5ErETi05QzhIRiCozp+3TfdEerMv3i/sxuL8ep6qqDYQnjJWotxxUrR39zbFKbaCOU9B+gm4EXdO9aZAucL8k+oeIyU9DvqbSJPyBHjMJ0G55L2yzApNuEr9ERmeUVsFrnNtgGjJYNEC2zIVrxgFBGBn/r+uXRJcOfM4kTUgqWTtLoblk/98PN4q69kEsDoOSeMNQiczJqe/QcpEtq/6aT8B/sGlRtTUa/ghzLcz2MJCwB0ABqi76JG3x/ru136dewiIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aVB30O7b/BuDoS3UhJZBJBPhobuyzzbxokyni50Eh4w=;
 b=kArOd/jxnyYJ+JAQkxz/TpQQaW6j7Ynh0L8aPUE4Jq3Wjj2kLTrudMFWOkCOJmgSDoU3UV1nsHDmyQFZYT5G0XmxwdGPR1jtja1MUUyVkCv6JUEwQUVvWJA2m/X5GEvCafNO2T1PAsuJo/6cEOIhiyMo9Z61nC3bdBN5y7rm5L8b1ecPEQUmXc6kWP4u/t3QJEEUsfMw2COcP/QnhTgRo5lTdSc+B8fxvVzANGieroyoroeHDUzRfO8ps4xZIwYdHiyDi0ZRmCs05u9LoTG+Cp2+nF3UX5KIUcRDLvSayMNe0fxdQNlHB+gFN5E9XAah8PZl70cMYmE3AYx1wk10uQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aVB30O7b/BuDoS3UhJZBJBPhobuyzzbxokyni50Eh4w=;
 b=UgMTA08ByKfsqdBJUBLa0XIQAQmVj+2gUz/z4hyqYHzi6xqG9mfadcS/wWJNRxSXTRtO8X55BQEPqomX5tiUZEhpwTL9QjKvtId4BpdlEDSDdHt/LCxhGY5zRvIh8qO7s7wSoFbVsGb96zHB1sSc4Ko3Ly/CEUX4TiG/gyvaXYM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB18099.jpnprd01.prod.outlook.com
 (2603:1096:604:4aa::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 00:35:06 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:35:06 +0000
Message-ID: <87a4lzbhdy.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 18/26] ASoC: soc-card: add snd_soc_card_driver_of_parse_audio_routing()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:35:05 +0000
X-ClientProxiedBy: TY4P301CA0069.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36a::6) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS9PR01MB18099:EE_
X-MS-Office365-Filtering-Correlation-Id: b3b09bcc-3da7-428f-3b61-08df5efa427e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|18002099003|22082099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261102130727099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tOUTB8Y8oz34ufw6h+Pr5gnOZo5U9cUq2pfOdG8nZddc15kfJ22q6vhRzmgpOBJk/OJEXIKdn8ztX8eOQZxdzyjP5XWlkgzq361/i1KsdaA+8RNaR+8IGHKaGUu58f0V05xcZBJb9FBXbWxzrs097cKbEVu+Jv/wFkjc9WkrDvpAlGvvmJ/rBC+DlY3FY6ktA9qv2WRUKQIKtREJh32WAuTpG46z9V7+Cs+JK1NGLGnkzPhWcL3Bn5m3dLyFbE+EbkqExFyKnX7ZvfRmVQ35bUvclMJqZbgZcv86OthX6i447pb+PogRfHO2u08oliaiVcHPOwgXNrvD+JnSgJl1QiwePxVAY/j1ciTiP41HlsCdJhjlae1Rl3ZCXnXfQIlqTdAxRrs4JziwiwehPZBIVFsdaQ83+AUvEzd7hsRBEE6dsjYBiGbEdlBgR7jXBJZ7SIbRqn50ySXb8figWYvH8SmGUC1B7CRCWNwCPwAWq9oB5jAPaS3zlHfdst4Pwz+qX4PrC/6L0qMuq3fBHNEfpvEmM48woe8j7qvsbMe7rdeAoouuX8Zq04ZB3VUWxDcZjf3xUEd50aSwEdjrpD3Dvvt+pVkIQw2knr5i1CQXxA6K7mhLGMNy2zq4t6ExNdoY3s9dMvDbUT9F4fFoPy/jj7LFfkKgENdo9YipwYYxV8qXKsEiWNmIzY5vjDSxmBD+GfGzQR+R+ziAPZZOjxosRMonPyUfFdVRqTIVO4iIsCY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7v7dzryDC6ZkjtklP5KVxIvqaNF7y4Y2HqI8IQxnBAvAjLdT7odx8h/d/oyu?=
 =?us-ascii?Q?JoBi25dHPeFFmYEeFjhPBw9RZ9Wu56MFsEgWoWUoamhAdub7pzEn17R8VcJD?=
 =?us-ascii?Q?xk1M3Ad36nHcmACmanefqG+h1FM7R5bFH/UgP/fmfftO1r7b/r75lnsCL+ee?=
 =?us-ascii?Q?09MJSayuq8vhIUg7VdndxALPcWbACZv+aCCMjOY3LtPfO0XJ9hGET+13vjuJ?=
 =?us-ascii?Q?KY0V4bh67W9m053sI3TPKTwUOPSYFU+21g8lDm+r2unBTelUh9aOWaMlb1Db?=
 =?us-ascii?Q?bE7O3EhudXSBuqEO1xCUXcJxv6lNEv3L3yK+RMRgwfc5iEaMB16R7cJiT8Vt?=
 =?us-ascii?Q?iRFI24BSM96bId2Ld5H/1ljDwc47iqfLBploLQWxhXW9I6ktXLL5zVOaUIEY?=
 =?us-ascii?Q?AHF+uFR9kwu9/jvizXvZulGEqSeEK3uAfFKQuDcJuGf16fOIWcRU1IT1Eqoa?=
 =?us-ascii?Q?NoHxvcu0I6Pi6HMZzUjP+6mfhbjMhnFLa43Hevw/mZXthOTt7++yS6jT0UVs?=
 =?us-ascii?Q?qBmny/qamIQmrIYvo6J+bpng6EscJFpFfDlAOqQjGooEQ/hPTN3dBnnNPrJM?=
 =?us-ascii?Q?zphVYEZCISf2d6hcPLgHN2aXgVdq5SXBZoqG+uagYhLcBNmZSwvKMNUL7Wfp?=
 =?us-ascii?Q?nuRhuSPWsY4Pp27UUbipiTpvIGWWpnkmRkyhGnpAdMe9wreVBbKbzup3JqwF?=
 =?us-ascii?Q?5yhxXWl44bKAW8JctojXiKDFPuj3ON/v9HK9gvGUXz6MwBL/g5EOp6crm/Vg?=
 =?us-ascii?Q?pTFzDMFlbqOllZG1uqMd1VV3n2Qo8XrJgvsya0HoKzKYOQwOVrLDqqkjqEjD?=
 =?us-ascii?Q?lZIHJ+tkuK146+R6+aKmQPVcG64u360IItj1H8YAZ+ywnMv15CA15ig/PitP?=
 =?us-ascii?Q?4U7WZ2WrJ/4bOO3F4Nfhr4rh59b2hcGyeS3RlJV/QaYCwwSWczQBayB2CST0?=
 =?us-ascii?Q?IKhqgMAx6ffM6odQ3vwrIdX09MXJ9bvDWEZPOySOISdDh3a4RcF7EUarBqpt?=
 =?us-ascii?Q?aBN+DBtMbgX+xkGTjPwwgCXqydYQrPal7BSd5GLkxtAWZuH2pc0aEP01M7ZN?=
 =?us-ascii?Q?e0VX9vt3sQJI7FA3bk86dV/TVwhMobedLlRewD/QE46WJjUYJ69ta9PGW/qT?=
 =?us-ascii?Q?dwu8vERshqjuIEdxexcNU6EzdDcxNMBBMcWWhaeU+l1GgjTyEesrw7BofFSt?=
 =?us-ascii?Q?ujFGpoghhx6wCUfIHKIN7OvlOIfMjPX69IVs5Te3SpSy37DGlnN3p3vLikGN?=
 =?us-ascii?Q?6JG5mCSWOQhhNeTeBMzu3a4xiuPfZh4l2GUtzhqsVTk4X3WNIIhhUxzloByx?=
 =?us-ascii?Q?thKAN/eawxM8pYBvWg8R5Y+JjDEOcHHhkA63YrN0A+l+pm6hK+SqA2kEdtgF?=
 =?us-ascii?Q?h1I7DF10uhHgrPRIxMxuuMrnA24bnPZ6L1ciNxXaLErAAaKDelfG50r9bkH1?=
 =?us-ascii?Q?el2IdNFSCVPoUZogLvu7a8T3luzP4EIFGBp5L4Nyhg6B41yUVwP4ILCh8t+V?=
 =?us-ascii?Q?tABb4fWCzsj4z7QijylK2+2bA7FguY/AeCCq2hCiqfLVqatFb1sYQNYrXQU/?=
 =?us-ascii?Q?WqJ7C1vuSOFjdceen8dxmKQ81VeLSzmmQ/9H3mA6DZ76RfJ3SH7Iayadui0k?=
 =?us-ascii?Q?Si/fVG2UnEZo2Q2kLMT4KsVvxUJ7VGG5BIdE2RQQcUUDcVAgZ815L5EWcBiu?=
 =?us-ascii?Q?+d6R94L9OQy9R1U3fIX9ROtWic4aT0n/8DgsKnxpE9PtfOBdQdrRr1EVPcmg?=
 =?us-ascii?Q?6NpeT2MdAN4rhultgHuXQxcK0s083Vg1ATt7KgN4OlkRiVzcY5VD?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b3b09bcc-3da7-428f-3b61-08df5efa427e
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:35:06.1179
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V5S8UpolEWmFI6wkisKUxQbGvjRL+M8uf8iKABJmgBBmjayRsiOAqBpjo/FG752DOevXlOAy76ixxbcAkkJi3KZs/s2WW6GY/wtUj7SR3WU99GRSC8jAmWtGHI73OINs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB18099

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

soc-card already have (A) for Card, but card->xxx will be removed.
make same function for Card driver (B). (A) will be removed when
all drivers were switched to (B).

(A)	snd_soc_card_of_parse_audio_routing()
(B)	snd_soc_card_driver_of_parse_audio_routing()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  5 ++++-
 sound/soc/soc-card.c     | 48 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 52 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 8a3ffbf42b3ca..fd650c7d9aed7 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -141,7 +141,6 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
-int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
 
@@ -154,6 +153,9 @@ int snd_soc_card_driver_of_parse_simple_widgets(struct device *dev,
 int snd_soc_card_driver_of_parse_pin_switches(struct device *dev,
 					      struct snd_soc_card_driver *card_driver,
 					      const char *propname);
+int snd_soc_card_driver_of_parse_audio_routing(struct device *dev,
+					       struct snd_soc_card_driver *card_driver,
+					       const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
@@ -265,5 +267,6 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
 int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
 
 #endif /* __SOC_CARD_H */
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index f6e09c29b121a..4ffdd5e3ec1a9 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1828,6 +1828,54 @@ int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *pr
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_pin_switches);
 
+int snd_soc_card_driver_of_parse_audio_routing(struct device *dev,
+					       struct snd_soc_card_driver *card_driver,
+					       const char *propname)
+{
+	struct device_node *np = dev->of_node;
+	int num_routes;
+	struct snd_soc_dapm_route *routes;
+	int i;
+
+	num_routes = of_property_count_strings(np, propname);
+	if (num_routes < 0 || num_routes & 1) {
+		dev_err(dev, "ASoC: Property '%s' does not exist or its length is not even\n",
+			propname);
+		return -EINVAL;
+	}
+	num_routes /= 2;
+
+	routes = devm_kzalloc_objs(dev, *routes, num_routes);
+	if (!routes) {
+		dev_err(dev, "ASoC: Could not allocate DAPM route table\n");
+		return -ENOMEM;
+	}
+
+	for (i = 0; i < num_routes; i++) {
+		int ret = of_property_read_string_index(np, propname,
+							2 * i, &routes[i].sink);
+		if (ret) {
+			dev_err(dev, "ASoC: Property '%s' index %d could not be read: %d\n",
+				propname, 2 * i, ret);
+			return -EINVAL;
+		}
+		ret = of_property_read_string_index(np, propname,
+						    (2 * i) + 1, &routes[i].source);
+		if (ret) {
+			dev_err(dev, "ASoC: Property '%s' index %d could not be read: %d\n",
+				propname, (2 * i) + 1, ret);
+			return -EINVAL;
+		}
+	}
+
+	card_driver->of_dapm_routes	= routes;
+	card_driver->num_of_dapm_routes	= num_routes;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_audio_routing);
+
+/* REMOVE ME */
 int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname)
 {
 	struct device_node *np = card->dev->of_node;
-- 
2.53.0

