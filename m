Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092238;
	b=ieLCFD7YmKo0oFoAa6VsPH8xy3SP7nFFaN9mnSg65aAZ9hjZM60c/gIw7drHgziKpLVh
	 iZ3r/xOpFE6SX9ZDJJwUnNmlT73d9xt6YFT87EE6QGiyAIwUnj1qOQXKIbNONosA2dIM0
	 KF/dIYSPXcX9xadH30qJgKDjxC9hW0nGr6q/5SR16arFcMKGI/u79+x1wLoYm87SvJGb3
	 bqZ6dc9Kx5tw9kpTvL7apHfTzzzMy2Rp/KVe8me3ul3qaGCaBUZClFH1fYnvJ2PKqypgP
	 OmuPKU574Y1HJh0gav7mjrh8dxXmwfMbPnQOA/huguEoCx3XOc5Z1Ti6IH2meM0rFvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092238;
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
	bh=C0715Dhr6tnS9t0piaH9e5hPKKKQ/DfDqXnwgNenQpw=;
	b=cFlutvWRX6yW1+IdBUNZE9WNnBxLphCMEwxp6C6N6fjoPg3CMwJUkwk/WP8iHS3i7ziW
	 A+447yVNF4FjkVmFDw10YGUEMFNIdiSwW6/xPC5/lTeqhya1dtVbLPN4CXapQM3D5pIYi
	 4r2q2NWbMHMMQnN7BQ1vx2RYTBfUlS1J+tKWlZnTT27O8ktb8gQgL3TMPRbsTVVmGxB7F
	 HOCKq8Z3SFZwhPH9B6R4Q1jl1IdjA4GgfwhlxtRxYrU/m8474j45NkILEnjCT2UzBS4zn
	 I9faN3bbgmpbwL3N9r4rqeESXK+uSlIGEp/wkyxiE19NBYU/ybuJ+l7CVZ1F6z+ykrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=hdkQW2i5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.40
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010040.outbound.protection.outlook.com [52.101.229.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D823E606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D823E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=hdkQW2i5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gzhvlNuwnayQn6ns3n+WxeyYWiDfyEKzl7srd0ZizSyhOi6rSc+7l+q0MjypZduOgGjH7DGZHFWsa7NpaWEg0lCPD0RwDPYD6VqE7wI2OCn/ib6+jn01Iqb6CNpapI+7SBZ0saQN/YduhhLaE5NivwEufTsDzfoT86kdXoqJVjZJfJfejfTq4+E6r7Z7ctbO5eVIWDacFWWct11i3+B5r3EL6Bsfm05XvzYgeYrrPwg3Nva0JJfeQOm4kG0fY3jG+Rhf9PLhzKCxbBsp+Ha2LQ7MpmNwXK9RCMY3kS+9u/iiaVQ7F/wyDhWpXaQhuKIZsKlCpUNGGth8vX5WzCge4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C0715Dhr6tnS9t0piaH9e5hPKKKQ/DfDqXnwgNenQpw=;
 b=SHqssD90KTjLhaLh4Rzqm2F0ll7EhlBFzlOcwTfcnhw92fbGDw3/1AVHjyerrOZW9UNcmaiFbRJTu/I26G8doJ6oJYy8iLRQEby0FkBLVK6x3rMOAgepDkZjsqq4pMd8jARo4mDAceUOD4mkwNY9ZQY+ceUzLwwjqIr/Ermd9VSvwvHWoMCInS/01cr3/YksAsLRZT1zOeVJSWIkT0a7PwyM5fBDw29layTLE/uAsOHVBEEe09+AEBylLhiJwai5+WBwUTM1wv95aWHmZl4G0TWW19KVs63szraguT0E6ML+UNJr2nmapg+1CMm6pTdnHZLwHHya+Rh7KipdhTVaSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C0715Dhr6tnS9t0piaH9e5hPKKKQ/DfDqXnwgNenQpw=;
 b=hdkQW2i5WVVihmNjSAh4LJMUuuDf//FQWw7RXppCd3PsnDCVrkzhpk6nFwxH9bsoKBjFnDpSfSfVXNkDILHPoao1u8koAZOEeC4ww7ZZ4lN4ELItzTyLR1KH4rVyfxOxqBB8QSmTxJKagU/aHaiPqH8O+TZsXTY8P1kx034BI8s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OSOPR01MB899393.jpnprd01.prod.outlook.com
 (2603:1096:604:519::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:30:36 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:30:35 +0000
Message-ID: <87mrqppwac.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 03/11] ASoC: soc-component: rename list to component_total_list
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
References: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 02:30:35 +0000
X-ClientProxiedBy: TY4P301CA0119.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37e::9) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 0d8637f5-e0fe-4913-4233-08df4f5314b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|366016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	tXQ/PWca5f5A4yRHJ/eL5bqGm+UlOiC+tGA8qD+mE6UYXApF0d9Ca0ZHICdAKjXRGzXr85XVWgMaxZGF0oyF0Wg+J8SyODPXkzs0eMM65+3bMhHQQnZmoPXUfsw15Cz36SGmA4QudVsnj4lXuY3MdBnU06EAhKV7H/jNAX3C/t7HRrG4B6DK36eamH/EcDlWth7xGhno8jk9nsdUxeqquYIf8ttW9sQ3Z7YphK+P3dIsibsSVIaW0sdIzo/u78u1ZCHdjc0Z9tFmJXprakmRbOxJfhVE2FZJOsqNl69bJGrMMiTptXrDn8ddhyscMfK4QdUODBdcCt9P+wTcOe5L34D1+u4n1dujozwWiYSalTIoWKsyD0N+9GMaNDzgS9P7PZkKooYhQhQvVSi3UwqDwej4kTuZ+/K8Wz3HO5NNSHQEeOqFJmdDNaGxq3/3SV6rVtprFZp2wO23gAwrzRNJ8Yja344j+KGkC5eekwBkY50gd+8TnykihpeqJKZWNEgDn1E3s7BGrJwEbXDrq8IV9h78MvM+B0o7Un4/zfl/DiPiMB5jm9v1wW2blnEDIAZM6zVIevkG78WCvPBOPaqlcX6PRXZstz5Dg7QU+OukxDgc1DPWFbMBMmF2Kim0VkR7NW8BneJWzYzp8Oorp8VltqlH6X0Fs/JevT0OXV+9fATyFiTsacN2rD2panxNCb+2lxadITXzXvuLN7KrYU+3EDHlyMRk+SjiZLvmGD4nOGo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?7wzl5RJ7EmQqB3+V8zFFLRHsTFbFhpP+Y8WWpR/mtwm2MKCb8FjqR9SPB6?=
 =?iso-8859-2?Q?B/ItRJwvzO5OfNwZtAQ1L27u3Ob/92GLH99zR5Fu5//rbUtvRsk98BgEh9?=
 =?iso-8859-2?Q?fFCLTx3/RwAAucsj0DoNrxcyCm1SKcuu21Fw/2Z7O/0rtVrKp/6NVpHFbb?=
 =?iso-8859-2?Q?A8WoU5ssW5lAx+O6QDXRr5CqXz4j9jaezVdgDg5TXYjlO94Y4vheM+p+fa?=
 =?iso-8859-2?Q?xyCs/gW2Ts4m51eiqO02IROCH5//O4t0RRR6qtfxUCixjuhg6FSF9zpXkM?=
 =?iso-8859-2?Q?jWD0Kdj/Ih6La5+L5C7XDLLp4k0F3Kl6wRf7dLImMLS/7/wDUP4sDFSsL/?=
 =?iso-8859-2?Q?gDTo0ezVd+4Rp6FJBGdB5wAy0NkIkTCwK+l7z8ts2TSdWfDjDDYM3MgzaO?=
 =?iso-8859-2?Q?HPP8uau6ETcpdwLbb+pjI+84OdxX6vgHO9woB3Mwc8/KzTV/DdIjYCRduQ?=
 =?iso-8859-2?Q?We11fqwYTT8fChfAYBAi10GXEYLBadJrMI4Zg1m5ux7cLV0uyTqbBQU7Lm?=
 =?iso-8859-2?Q?dWNPVSly4pSOwL1gbR0/l54+3bGRQWpPqnjikM6fBWxhfmO1+aL/6kFVTW?=
 =?iso-8859-2?Q?Zu8AKqdiqsQKuOlfNwqm9N/5lWx5ZCKaLInehVWDbomYQVJWGkk8ehzaXP?=
 =?iso-8859-2?Q?CKis5S5tkhH+5MaVjKBt96j0h5A9VsFe6EeWCuXsbTtccIuVrwnsOD01FH?=
 =?iso-8859-2?Q?XxdDO1VAUBqxylS9E4vC41imftzYuMdZU92p+9Zx3jNueBepeg+rsYH5ju?=
 =?iso-8859-2?Q?IQA+6HjsbBfAe9V89jzqWfPi9alc0T8SKmWXJDMAGpCJqp90OlSyi6IBOl?=
 =?iso-8859-2?Q?41Oor/+mWowqxW7SRMdGhzm1bZvQIN07obnYxK5K1EO8KeolUjFFp0ybig?=
 =?iso-8859-2?Q?g0uPEawhBQ4tAyp58EZXNPgF3nVGkcC5MGMRCr4r5hEhnHirqMSBWIXrci?=
 =?iso-8859-2?Q?LnxNhYo7wDRMfZlzP0k8nYCohqOMue+lM5WbImWNlyHyegAiV4bK7qTfe9?=
 =?iso-8859-2?Q?rmw1M7M7W6myTyLGmIVGSskGwfLvZqF+SGngKpjG9iy4W/gGqRiXLQlTkb?=
 =?iso-8859-2?Q?kwRcHXepvr9mqcF+oSo6oSy8fTdPyC3ZA8BGzi15OeyhLbOn90ft/TMhlg?=
 =?iso-8859-2?Q?nbeXuccTW7/9/06WDit121iDyiQ3C0VORIZkspMj7FKw6qnoTVJLu5GSku?=
 =?iso-8859-2?Q?39irfy6eapvr8rCVb0viIaLBOzvi8x/Dks+XyV3OhRGkEhQ3ap24giY2dp?=
 =?iso-8859-2?Q?uRU/hJOOk2gZaVMUaSDNqySR5kLwaCjo+wtaAIkhn5aPtKYFOsGyyD4Vt0?=
 =?iso-8859-2?Q?qKFKz7J/p85H7bP12Fb07ToGWDFzOSasT2kIg/1FEkwsmzeOA/YjkqwGxh?=
 =?iso-8859-2?Q?Hh6Mk6dZVV/yvxwBgyPlBVBOhMGA+tDymGiZITOOqtDDFyp/IwEE9sem4J?=
 =?iso-8859-2?Q?wiJ9haL+N3N1YKsBQE3FwvtiJdOBIKiuR/KJJeY6W8Fbv86941pssA+lkP?=
 =?iso-8859-2?Q?ia/hZwr5xa+D4dbx1oI22K6/dW2Q2hJTVWSBgtfrLqX5Jry8YFy7jhUsFu?=
 =?iso-8859-2?Q?eWk1WnlmGbFEesnml94cI6TduTBaopq5YIR0uFqxcrnTwMvsc8E8O27lcB?=
 =?iso-8859-2?Q?EXLkhQRdc1IODevsalGs2KQpU+nsU056XcmzfwPhSupcu7nlz+aJ3osoTx?=
 =?iso-8859-2?Q?qbtGIfc5rrB9AQJSGhg4VTVYSkWpk6aeN6bOscjop5eVpPWOjcRHdL3ktt?=
 =?iso-8859-2?Q?eKsfXr2qoRZOata74seqXk9IiHNaQMz/MROrq3iV6RmN5cHemoIyOEujED?=
 =?iso-8859-2?Q?Ds6ae+MQFi1vRQmPXbQRPpaNi+t34gp8qi+PYcGKmat6xOXuGA73?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d8637f5-e0fe-4913-4233-08df4f5314b9
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:30:35.9378
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TvxoOqzrguDOXpABG0GQ3+YFFIvE4goO37ZxunurYYta9ohrSGhpyFdrmVRmRDjMeG9sjw0h8+1HwSEOJc/Y0XTvp2Fh3p/Ryb6oapNw7PtBaRP0JOilnozBDOHiVuro
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB899393

Current Component is using "list" to connecting to "component_list".

It is unclear and confusable naming. Let's rename it as
"component_total_list" and "component_total_list_head".

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 include/sound/soc-component.h |  2 +-
 sound/soc/soc-component.c     | 12 ++++++------
 sound/soc/soc-internal.h      |  4 ++--
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/include/sound/soc-component.h b/include/sound/soc-component.h
index 72513e62f7511..cb7f5d6c6017e 100644
--- a/include/sound/soc-component.h
+++ b/include/sound/soc-component.h
@@ -218,7 +218,7 @@ struct snd_soc_component {
=20
 	unsigned int suspended:1; /* is in suspend PM state */
=20
-	struct list_head list;
+	struct list_head component_total_list;
 	struct list_head aux_list;		/* for auxiliary bound components */
 	struct list_head card_list;
 	struct list_head dai_list_head;
diff --git a/sound/soc/soc-component.c b/sound/soc/soc-component.c
index eedf8a6d312ba..06e14f368ceb3 100644
--- a/sound/soc/soc-component.c
+++ b/sound/soc/soc-component.c
@@ -31,10 +31,10 @@ static inline int _soc_component_ret_reg_rw(struct snd_=
soc_component *component,
 			   func, component->name, reg);
 }
=20
-static LIST_HEAD(component_list);
-struct list_head *snd_soc_component_get_list_head(void)
+static LIST_HEAD(component_total_list_head);
+struct list_head *snd_soc_component_total_list_head(void)
 {
-	return &component_list;
+	return &component_total_list_head;
 }
=20
 const char *snd_soc_component_name(struct snd_soc_component *component)
@@ -1786,7 +1786,7 @@ struct snd_soc_component *snd_soc_component_new(struc=
t device *dev, const char *
 	INIT_LIST_HEAD(&component->dobj_list);
 	INIT_LIST_HEAD(&component->card_list);
 	INIT_LIST_HEAD(&component->aux_list);
-	INIT_LIST_HEAD(&component->list);
+	INIT_LIST_HEAD(&component->component_total_list);
 	mutex_init(&component->io_mutex);
=20
 	return component;
@@ -1802,7 +1802,7 @@ static void snd_soc_component_unregister_unlocked(str=
uct snd_soc_component *comp
 	if (card)
 		snd_soc_card_unbind(card, true);
=20
-	list_del(&component->list);
+	list_del(&component->component_total_list);
 }
=20
 void snd_soc_component_unregister(struct snd_soc_component *component)
@@ -1842,7 +1842,7 @@ int snd_soc_component_register(struct snd_soc_compone=
nt *component,
 	}
=20
 	/* see for_each_component */
-	list_add(&component->list, snd_soc_component_get_list_head());
+	list_add(&component->component_total_list, snd_soc_component_total_list_h=
ead());
=20
 	snd_soc_card_rebind();
=20
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index e713d13543b2d..b6226af38f6d9 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -68,13 +68,13 @@ bool snd_soc_component_matches_dlc(struct snd_soc_compo=
nent *component,
 				   const struct snd_soc_dai_link_component *dlc);
 void snd_soc_component_remove(struct snd_soc_component *component, int pro=
bed);
 int snd_soc_component_probe(struct snd_soc_component *component, struct sn=
d_soc_card *card);
-struct list_head *snd_soc_component_get_list_head(void);
+struct list_head *snd_soc_component_total_list_head(void);
 void snd_soc_component_connect_dai(struct snd_soc_component *component, st=
ruct snd_soc_dai *dai);
 void snd_soc_component_active_update(struct snd_soc_component *component, =
int action);
 void snd_soc_component_device_link_del(struct snd_soc_component *component=
);
 int snd_soc_component_device_link_add(struct snd_soc_component *component)=
;
=20
 #define for_each_component(component)					\
-	list_for_each_entry(component, snd_soc_component_get_list_head(), list)
+	list_for_each_entry(component, snd_soc_component_total_list_head(), compo=
nent_total_list)
=20
 #endif /* __SOC_INTERNAL_H */
--=20
2.53.0

