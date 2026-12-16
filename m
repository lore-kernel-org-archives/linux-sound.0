Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394889;
	b=0iw+ZfkNC34iMuqOdu2rMo8q4YvJF8xXtHS5aHvbeeNjOw6LPQcCO8/fQVqJootGqlgk
	 X8rN19ff0SjdUE+UgoZhzxrQBjhpZBiXPvQzusuFG7E9VvGWr6/SZ2/2sEqdYfkR7SS89
	 8wq1BkaMvNTWD8tRhHEM/TLU83ThDegLW80Iod4v08lsZ7rHPrbCgVRWtinCSnJ2KpSRv
	 TyWcUOMn3dZhXdyXSMSR5Ci3yyLH5AKG8l+ObenWUd1YcQhWkOR7oidCZWs+RTAeYdHkA
	 hbWSZJXIuKzWkQnZ3xjnE+t9bRfelPSLZ1hsrLzW4h4VAkSSlFm9vyNdn76HZr1HJbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394889;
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
	bh=PgWi/kOaMcvLYaPGOTzSMsXtlBp06Py3RoANwd2XZsE=;
	b=N5IwvLHIDsJY+qTPasYFXjxRNQKhm+deQFfS1rQPdcHT4A0so5lspbzSEKpnQcZuvVtH
	 dPczRM1uXkHNMCnH2FfjiZS8/P7xxGUQDlB//9gGqLZ/ZunyhPfI2nU6F9ONO50A0iCOu
	 2VS4A6o+6Eoqvwhddy5gXRWWGjPp01jOl98j9twDqmqn7XKQJA6hq5fPFfkBX+w7v4uMj
	 9/bthcN6OfqxMmtr/h6i8fMaoMoGcUghgttD73DPe9sLvWkSixVxV9hc6gs3kBLg4natD
	 26chbA+W58PGU7xDoG26OCkZAbe+VIIhH9nJFjTvE1AxyPcZJ38muTJ591ile40taaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=BRyeSULl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.46
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011046.outbound.protection.outlook.com [52.101.125.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B59A606A322
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B59A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=BRyeSULl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mOoPqq1DTxU5IdQymlBP3c3rVbr00vpBKfmpTRUUmrYda9rUgVN1R3EZ2+GDaZNZETi+Y5mrqV07AJPkVizSDGtSiR0PPY/CDX/7NFM9vpdFmfp84qdaPlV9TP7mr40liqClNsIuhbez63Crt44+Mu21djBqcEYyEeFPThw9fmsq+z/VYjuOcdvYYCwbP6ojZf7HgOLTyZ7eeyQov4fLySfdqVhelCPTBUhX7JRXIlRK2z3Im/aOheJVK6EB4lW9q9aZM7HkLGSbQZ59TP2LBAnqJLaVCc0gfNIFkjZjFUAIenxRho2cf17W3R6bvfHiPNVLChmV0qBrrlcZEHHw+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PgWi/kOaMcvLYaPGOTzSMsXtlBp06Py3RoANwd2XZsE=;
 b=g4D1aG6LXT0sBjEokmiyg+mE7er/aDg3eMN8Ho7lXr/G22ZV1zm1L05tpcqwiuJHZCZjlCefH660QgJr+SzAPFytSqYQ0FOjI7XKPzHscsz3KeT2PFS9DCpUDrYzTxaavC/Fh+teKr2f4tChCytFElyjVehmwLkUDllcqS3zg5XZg8oa4/j+9VbpMn7fZpZauk+WBIJU6OnWn4ReQOoYGUk6/aU0lQ2LEik0AK52Jg9qR9kamqDo2x0WpsadM8gyp+50xrjY5mA7gA354iD/jX6tSnqZ0nha0mxQwHlBWUin3OmN7Icd64u6rlKsURJ7PqbXHXFwwg97md5pQqH5Vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PgWi/kOaMcvLYaPGOTzSMsXtlBp06Py3RoANwd2XZsE=;
 b=BRyeSULlJn3XRJ/KPv2MWfsYdgI9+TbcD5h8rBDc/UCraxCv8HfG/jyadGjURFn5cR6W6KmjKE9cgimWIHRriJo6b+bzTBhAmpu9v8MQSt97v7PItRMTsyqKaveIfdGCbxVoYqEldGG9tdGlWF02xnSb0QD0OtQ7lh06F2adzG0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:21:26 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:21:26 +0000
Message-ID: <87a4m5zwhl.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 15/26] ASoC: soc-card: add soc_card_to_driver()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:21:26 +0000
X-ClientProxiedBy: TYCP301CA0019.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:381::6) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c02427b3-4270-4a6e-ab77-08df5b2c0d37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261102123227099003|38350700014|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XTv8RDZe1TfnNJzIuuMs10JiWUQGq2we2JjyuRp1PEw+WTcbbQo5pyB5mzR5IOvxEDsdLNfQL1hOsWt7oEj31jFDcxWqWjhoelritW5VE+tELTybw3l/XCz0+v6tVVS7e8yWuu2ybPaPAQ4BEhjf3BjC6PU9mSYqj+FbwO9XMGkFAwzxK2Qm/h4ZpG0O9XDj+QoIoAYZuYYDsqFxDtS8js70nfS2QhyMCxpNacErOYKM1Pq460MSn0KGz01IVQaFKP2D2WChbkF358K0dv1IBiW1OE2H4OlyrJDAIFdGnatYPzQsfhBBuQHYxSBjXFLlxcHo84iBWPy4opEdTS3V0k0bwWU4TOzxzmoLguz/XN3gWf/PtHcbqCEBDNmsZhEzKu2vQf5TRJRfbKabXc5f9b4i8oZE/y2BLQpWiPBylG1N5AGKr9PXK874oy3YzjC3YMLKSFkiWd6DgL8+bcIfFXsKKpVrKFAmovc6ZO2a7oLqobxyGXcrN0QwVQmMmyp9uaXFkjdCBkWIKxr4PsKB0jgvozl8GAI7fBkDLasoiusHaR5PcaP12NJC+POlzmFPwHE3iITUFnWmKqKy0evIjnCZzmezJZiEuoAK6HMZhvrJipxytXaZ4xBPhL0pajFJwvMUWfwXQ7ReXHx5WocQgCsy25+1nH2KB1P9GJR28XbWldo4NY/mBrWkhXY0a7vGAgWOM3/TZVYazvjccZzxtsSmbAz/+JkUPsw+IBYgSx8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261102123227099003)(38350700014)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jqn6xPjxkntQrHNTop+EM0E/Y8Nd2lXKCamMaoEhLQ6r48HeKzWf2FoSEHgd?=
 =?us-ascii?Q?Ln+emEOpdKRPh8RMrfFQE7R244aYftbR8D3mPklbHjZTMm5Ug2M4gaVzgTLj?=
 =?us-ascii?Q?dWymOqmdvs2q02LDx+ehnF6OOKQFzhAsgWWzgHzPs78zWw+8bEFmW0b5ntJ8?=
 =?us-ascii?Q?A/J8ziKPLz8C3MZqP0L1VVPtzZJMYQvAuxrOrJ/UMKZQZbIjeLKeSBhbXA20?=
 =?us-ascii?Q?2CCGL118PGqv5mt2E2Z4li1J0MoHKnRoFLNgNCepcZbz+wPgodQIS0ZUMNMd?=
 =?us-ascii?Q?1/sMWfTJmUEbOspE+mwi9mhCVscM4nF56CCArEgrg3VLnhqhNY4psWfcF7ae?=
 =?us-ascii?Q?22+A5iQGFjmswQSlf6wedNFTCK0PjqS8CTDlTdJD8pA+ZySbQb6Fz0D3gm9f?=
 =?us-ascii?Q?VJqUFOE50Ji0v8cU8kdIKprUXKUuShoboAAtb8Z3FpjqYO2jDtaarKbN3kUb?=
 =?us-ascii?Q?Ydx/pOxAe/YXxMM1WQx/F7T7Ln/UGPrB9AX0JIwe4ltna8iXQF5v6SRy2azm?=
 =?us-ascii?Q?NHj3BxFiaXPwW1ypjGXTQYx83Mp8LWy83yXPE9I5MX890oVDW+C8WTvDIOIT?=
 =?us-ascii?Q?Rm18m9neR9fQUXVY9KuyYCIwT2tYGWPSntFk8U7KHWXKMbn3oxnc1cTUkcYf?=
 =?us-ascii?Q?Dbbe09X8hJ1XmKI8VLk8mwz9uWOlQPIM5uPGrOtomTGeDkiU12Q4ELMt3kX2?=
 =?us-ascii?Q?TZ9iu3h/1i+FxHEE00M8P1vNAhOwR+xXo7dcRyQf/Ij52YpOvd297nyHmFsl?=
 =?us-ascii?Q?eyqIsrxrSXCTGTSYugUEx4KB6X3wjybTa6nDKpRWs0CFASLpUVn/6fofZg6P?=
 =?us-ascii?Q?w1QpkIPq60Ye9lHIT+wagm/4WXJPw+agnRTg+vBSyE7Mj/iygViy9fV9exdw?=
 =?us-ascii?Q?FtNKG48O/8D4ygUtnjxwcvx9gzC8XEyNJP5v8g/dL3lojEb0194YHBSb8BEL?=
 =?us-ascii?Q?SC0wN4yRMcTrkHk/zDhCaLqAzqF1CldZlz5cjIl3abBNLq/QpZu1AGaH5xxa?=
 =?us-ascii?Q?dPtnFqruqkoJy+iII1bqPjlFsqvemv8sD6WKM56gbJk5H7sf+KjtPFF7eACd?=
 =?us-ascii?Q?kyQidgmuU+3C1iGd2vmK9Az8XRpRMm6PkwwORlV2591XMj0ns7MotF1t54eH?=
 =?us-ascii?Q?i7M/oG6w0h/ODoU0JilkVVoidbV8+srJD+GRWWA7LzFjwMOekRIk2jlylivr?=
 =?us-ascii?Q?JKT4kc89GcLUCeyJvz3zga6J7vazajbK99VXQJ/T+Hr773FQDQjn2xfdrVeK?=
 =?us-ascii?Q?EadeqxvZ4sNG1uRPaS9GI9lU8l9u9dtCpLu393QgnWkTAbvGvvdGrc8e46Fa?=
 =?us-ascii?Q?tL4R5hg3vj0w74I7z5LG980n02QzXCQZk4lpra6m4eyZ9HWHyFeCu95zwlAf?=
 =?us-ascii?Q?FVHE7U/oIvp+UCTAkE4xkVSYlocPQBrvcxmf1GADsAnH2hfANR+xTCXFSlut?=
 =?us-ascii?Q?1nDga4lhMYdgZDgasK5FZzxqcOG9aNoPDjr/QjbMEukXf1H/oGLHa4iIk0UX?=
 =?us-ascii?Q?BepXQFRY/fpfcJpIjwcmQH1j4ByP5SeLpscErIfmvSW1lqnyvWBPg7ukj0Ox?=
 =?us-ascii?Q?oz6GzyMCxxGGlpFDOvuVMHL4TcqdsIVqU3SHKVilGveCDEeEVjcai+mm0FrD?=
 =?us-ascii?Q?RJSBljAMkiYod0qb/6ij0s+7nfFIdWlkA8KztI6xGscMJAwU8H90bGK4nrsd?=
 =?us-ascii?Q?2EKLshAzq0YEPv2wYyHwvBkplQ23hWOAsUeMQqJFRL/wVdQ2CGXKMuD+KyfZ?=
 =?us-ascii?Q?mvqiXGMtojGp/97IExfcgi0JmYOQOU/BjIzXvQk0UczGcltByXms?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c02427b3-4270-4a6e-ab77-08df5b2c0d37
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:21:26.8923
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dgDeQjdnR/FfTS4HGsWR2S/diJgRikj6GKhbwxv+AnKUeUKKslAliMYVT0P6w/qy/kjpPca2Ac2uMb0AeJeym7jWmLwjNmDU52hC09FDVvZ94t/ylcdy1JBcQodJM3Xb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Adds soc_card_to_driver()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 1 +
 sound/soc/soc-card.c     | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 7608cc2c10c8c..6978fdd477599 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -183,6 +183,7 @@ void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 int snd_soc_card_to_num_rtd(struct snd_soc_card *card);
 struct device *snd_soc_card_to_dev(struct snd_soc_card *card);
 struct snd_card *snd_soc_card_to_snd_card(struct snd_soc_card *card);
+struct snd_soc_card_driver *snd_soc_card_to_driver(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 8739d026ed67d..452813b388e02 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -87,6 +87,12 @@ struct snd_card *snd_soc_card_to_snd_card(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_snd_card);
 
+struct snd_soc_card_driver *snd_soc_card_to_driver(struct snd_soc_card *card)
+{
+	return card->driver;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_to_driver);
+
 struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
 						struct snd_soc_dai_link *dai_link)
 {
-- 
2.53.0

