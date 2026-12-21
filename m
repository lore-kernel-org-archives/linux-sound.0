Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813323;
	b=q3ob6ebq1hbnXlIUuKBbbJxFF8higCQXEAQEVhmAcv3HQAL+LgA5BlUjbtdvO1VobDw1
	 Y5gSOvdqfiSPs500UxXl0Fcfs6+04IjJpQf3aghE5lxOC86kkhnTL1fyI87m4RU1Vv9gs
	 QXogn3DFBHYJTN/WzpUTQ0A7cQHZizdQVrDQkMo5EFkzj9uX/jqYp6tqCRe8WKC1Mhuv6
	 nXMF3kLwJIZPiX/m9OnX6lyG9W2ivhWWu/rrmj3qIMuWPFds2vp4MHOjqfDNma6FV9gf1
	 kylXfu4XDqOsdEcrYBvg/9GD2TMRhtkpOtBgqLudrzXhyJWh4RnW2LPni/TcQWKYDAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813323;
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
	bh=ux2w6y9y7vPq+UoCG3+WnObmOpjFqqE64DQDSbmcYV8=;
	b=5kmVqZqgKPm4E8/NQvC/YTeTg5xk0SUXvf8SaFaHW4zyVvWVPaO19MRw84KbRZWjKUDY
	 MqGrDUcSuN1SA5umfjBVURPuAbbFX9GZ9/LldO87viIQnNpZGoxzAOOT1t+5Pz+S6+ZAC
	 retWGYza4c8vMkw2v0J5ujzjDdjD7sOdLznqyt7ExMXdxXaplmWBwHJcs+hYgVr/CEPf8
	 T7vXrlgLwQHBEiHeEwcr1/D+3qS7zST6nJZirsOTHBuHoHFLLjaxQzR81Vr0e+wAuCx9Z
	 BZNtdkNPeCInq1guzYX0cABUTEvBD0I5TEypunJlpZA3hbygyCqcTCT5QXaoMkhtqRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=p3BmZBLL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.54
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010054.outbound.protection.outlook.com [52.101.228.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A081606A689
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A081606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=p3BmZBLL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UO32VM48CavHjrXBWHWT9117pXwu8vu7uWhLdKG14fHgHgwYHryZlNZo2iHWJjJDbtSDm47qvno1gSRHr+2UE1OWEvzM1Fbj78umEbW2glL4ozLIk2bEwwLuneaT18Q3KUftqwgMZV0Tnsxpa9i0tfRy6utVwOsJm7fkNXPTlHw9F28WP0UdQYOUhJusChXP3IsONSdNcd4vloglxuxWLT11X+rdLQYaFy4b+cGkn/SbWCFi6XDVjt/rGbdEnjXiAC1kQJ0U+yoEA6LLKjGhtGgQpEvke4Bp9zcHV6Kl+XbYzOp0m2Qzdgb9cYWysqD1pGI3ukJQnRKl2Tuh1Y60VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ux2w6y9y7vPq+UoCG3+WnObmOpjFqqE64DQDSbmcYV8=;
 b=iJW/EsfGK6mFOrWe+wZPMURhTIRaJDheLvfii6lIgC24KK2eUyVxRe3S6FvvXcgmlAiklN+J3bUWs5Uf+b/MMNgbl8XDN3k9xPucArKM9wjUufBVw5sOu46Cl6A8lBpaG8sVHNztdUVx6RgHY00h4+7KkraZ0iKpEk08KKWESNuIpTj0vNWXpRix6JF7zYJi6mpKQbzkB3BPpotg7JF/P+0ogvin6HdRHe0t8U7/ZXBQPKSYCQA11UvHg9tIQaQ61QQpSgm60XtlRxhogpKp1Ro9FD09pB1giMPoKmyJteeVCGHdz3G3Rq2ClET911zhxdpp+7STxktwhB3hXf/jig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ux2w6y9y7vPq+UoCG3+WnObmOpjFqqE64DQDSbmcYV8=;
 b=p3BmZBLLKjbtMRQNKXFGvKixNeQsa0bycrnT4nW7tSyHxCKgRWzfGk3LQLrNUZbNyGRacr/hRUd//J4TIuxtRHRXH8lkbsIjO+pofr/QUZbblFX9zxmic++O4ZsRhLXi9I12HvZQ9ahH2gx8kl8kjNgBEHocpOaj2X+m6ewRtQo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB311074.jpnprd01.prod.outlook.com
 (2603:1096:604:547::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 00:35:20 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:35:20 +0000
Message-ID: <874ic7bhdj.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 22/26] ASoC: soc-card: tidyup for_each_card_rtds()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 00:35:20 +0000
X-ClientProxiedBy: TY6PR01CA0005.jpnprd01.prod.outlook.com
 (2603:1096:405:3bc::12) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b557587d-16e5-4457-9665-08df5efa4b48
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|366016|23010399003|1800799024|22082099003|38350700014|18002099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	l6/SRUfk5gmOsLBHneJbXEy+QojJ2LkkZQwAlFjI55SdxxJ3a6YrlqO7nOEp7iyiWsSqt/NxFuj1qH1JckK9hnOPUQEbfGE/Q2M9n+b/7WuaPnIGSctKA34HibAuVwMd2XmEYlvFY1uSVTe3ExY40UHJmECf5cQNpWAcr5/0JOU7lEbBCdR5jydMIlI76F0cP3g/xVjh0lVM1rwENLkc1jZzLUxsXDceYIm++4Xkdju4EWYdQGTaQOfDEmG+mjsiCuZJ+HeHF+Ogjv2RtKYZ9dqmBeS5cyOK0Q7IRm66xNfcLh66FCBMsw5W2YpzqqalAC/FkonVQNMikcYdjrOFmU2gRh0YoX15yXeZx2S3Dz03BK335O1GK4IfbQ4sQfUJrqvUlcTzl4FntTzGBtL848RhQRHSFVX2N4LyRzNpRzWXGLjyCSNP28b/NkyXwDAMI65W9chu3it3k9U+oAPxJARgSQvD2EXX38a/Ioo+gQ1wcKf5GaM1rybNsNzQWreM5sd9gnOvN6/EPd+Hm/dKGOvseDtcvZ0jcZnH2dAOhDDCXFkXUQscvUVk4rsr4f6a/YVfTxq4pbwIZoSTdaPvrjxJilKr+PpmzgjvMmRpY2M3ACcJljvIJfMeNmDKcAnwjQzV/qz0V8Wx1cKguZxpNzvQ1YMroFEfbcTOwe7Hav3zYOVyfAwidwwKakGcngzg9kPhwHHstUvMx+9rxSuYoHbCeriXMdp1EzCDcvoFHtY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(366016)(23010399003)(1800799024)(22082099003)(38350700014)(18002099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?LhGmGPrSt3NQIZegWJKS4IYdxtHZcHXi7fJ7agNQ+C9SJ+vpa+17j50Ixx?=
 =?iso-8859-2?Q?drmKglSK8Lo/f5yFXW/aQ4nUF5cemOUa0+I6mHsUSttU1jEPRqQKQ+wB/Z?=
 =?iso-8859-2?Q?O5sPxYQ7DpgDyA3aFWPoSWKFUP4K8CqoDYp+WMsz54b9escfq9toLi1eZo?=
 =?iso-8859-2?Q?v0KW+upq8BP38meurNq/5ietCV78605YGzaycc+KEFU/SvW+q1YWbi1A8y?=
 =?iso-8859-2?Q?MgUt7EmrIvXaPY6h+Ak6F3+HYjH103oggpXoh43qkAUL9DYy7pwXsBKKrn?=
 =?iso-8859-2?Q?heTFkUaHcHXreVgg4112ZtNkP+FbKWZjSatW6/gTZVLDSOa8he+xEsV8Fz?=
 =?iso-8859-2?Q?u4BG4Xh10VtDOE46LialewOY8HwVWcQjYozOjMb/Tfa8AVlRQ5LWH90Y/9?=
 =?iso-8859-2?Q?hn0eflSPb24HCoQPVmmXhpaGVhKFbkzEeMi1CWITwCTGB4mgUwwhNdGzeQ?=
 =?iso-8859-2?Q?Wwvc1fckw+pMVYYLQzQWVMROv2WTp1+9yCkKF/T+xVKoJdae9gqL1Fv4eV?=
 =?iso-8859-2?Q?CMqH0GBqkjKouIRNnEqQC4sSavg5iW02PBPySGj0ZAmTsOetyl1F2DRG7g?=
 =?iso-8859-2?Q?372E2Qxl1vB4zk7TtQ+PbPJGl5j6D9nEVbbCL2SSgqmuZf3Kjg0Jvk5c6Q?=
 =?iso-8859-2?Q?+V1tvB6vY1FxothTDWz3ZI2gUyjJdCi0hUW7GAJnBWibFGOFWn1KWb+qxj?=
 =?iso-8859-2?Q?rLcmkONfhOezofJZApmJ9I4pnn3fnyjFz4L1C/kTrireqtTGhzaSt5T6S8?=
 =?iso-8859-2?Q?UdtRKwdpznxFI+EBS6tM831H1TyWbF6og1QFbmkQpCtutrm08onfFxQ/ZH?=
 =?iso-8859-2?Q?GH2oBTh7Jjy81R6TElpiy7bXqovO9Ld6pwrBg9qMNY6nAlMoleu7ElNMcH?=
 =?iso-8859-2?Q?080bRfRqIX6bRLUrqjNk2mKmkg4RslFMS/1qrkE+D2pLyl0jbe8rxtDLVw?=
 =?iso-8859-2?Q?OBP1zGTAkHBTj915LmWzILkxUpWwFUXFUyee2sm+U2jVop0O1SwQ88V8vj?=
 =?iso-8859-2?Q?jEOJHETwvdoSeot/7yVGGYHc6YRe0NQLlYHY2PmprpgjhCWfL1euIcfnh9?=
 =?iso-8859-2?Q?CT4GLfUod1CUG3Gd5wjA+XbQ+RhpdVwtMOmNTbkT6XgEox9xDWShGTOtUT?=
 =?iso-8859-2?Q?Rf4AK+ptmtAEroi5enGbUKRyYF3vw9djhhud5DZqOnABkC/LOWLCFE/ALg?=
 =?iso-8859-2?Q?MoABw6IbBFSxjeEQG3EV4+aqxpGmBRs8YW/1qnGGinITm0GiBqgVkPZAEZ?=
 =?iso-8859-2?Q?XauAwboKwUdYC0enK0nIOSzPUYKJQCoV8KpMsxm7QfZTJHBtfUd12NMtUH?=
 =?iso-8859-2?Q?dVC2BNDmbNwsBXsacYVsZoDlw0xgaL4qUjMFdFrbXL/pMK2ujizqjnqfYd?=
 =?iso-8859-2?Q?zpBFb37e+h77pG6bu9/NaZDUMvS+mRp8UTGS4kL22/34sHk2OqVUiSU3jo?=
 =?iso-8859-2?Q?NOunUuZ9MZIzdaZqi9BY1G1QNkephzj8dj8UeR+sttPpMJASNhoSyK0vbd?=
 =?iso-8859-2?Q?9U9CYNVv4W098iLIK5itQ+kKamFelUINE2dFzoPw7gPC1XVzzjH7pPQ540?=
 =?iso-8859-2?Q?cMQGsx9ubGATC37bvcocyeGJadIEenMpgLe2Bk0lnU/0CiG8k65DmNVilt?=
 =?iso-8859-2?Q?FjVBy6EHHg3oEoG6M29dzTBaajZWhFPPQK6bZl9O7eTH4ZzA8QjjKitLAY?=
 =?iso-8859-2?Q?2OMH+XAZfeBxSYCnHf2JRw5LYGX2u7OgBnBn7RNjl5/8Vff2vN9hwagpAR?=
 =?iso-8859-2?Q?TuSinAbF9y293Z4StKrSFMZuzrXDgAOmRDhw23hg3Q+7K/od+OfIl95BI2?=
 =?iso-8859-2?Q?0MRhO0W6mhdsQy8aJs3gRak0haLCVftkZ4QO14A/nyplYTfpOFBa?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b557587d-16e5-4457-9665-08df5efa4b48
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:35:20.8715
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p0zDXYIWyctAN6Y4dAXGEfMWlIkMJdembvpzxvlZNBCtvJXaUkCsxfhy5XqHoNzmBxeQE8GKNQ7PY52Sn3owSteV0wxzFduB4a0IV701VeHOeHqflUx6Dpl4g7PiASnB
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
index 2fa564dd8293c..21acb1ee06887 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -241,9 +241,9 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 	     (i)++)
=20
 #define for_each_card_rtds(card, rtd)					\
-	list_for_each_entry(rtd, &(card)->rtd_list_head, rtd_list)
+	list_for_each_entry(rtd, snd_soc_card_to_rtd_list_head(card), rtd_list)
 #define for_each_card_rtds_safe(card, rtd, _rtd)			\
-	list_for_each_entry_safe(rtd, _rtd, &(card)->rtd_list_head, rtd_list)
+	list_for_each_entry_safe(rtd, _rtd, snd_soc_card_to_rtd_list_head(card), =
rtd_list)
=20
 #define for_each_card_auxs(card, component)				\
 	list_for_each_entry(component, &card->aux_list_head, aux_list)
--=20
2.53.0

