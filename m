Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798624626;
	b=DhqT+RW3Tb2kza/pqmrb2PoFLza6diXi48fRnk8yXnRYkt2Rxi+GR03O0RkzlzmHu8HK
	 vckPJcZD64Mls4IPMNKuDK1OA/9+4fx7k6KnbnXlN8tukezhvp+DVOpBlkKpKaUmahMUR
	 nHgBS9IXoTio75thZVzcwZE0DDn8yGrunlqrAMvj0cv05g6bJLZU2oysXueeTvw+u/eMG
	 LZjXkKnJ7uuBiEgkO9mjonbA4y9UJ7dCQb/Qfm9Ws+u9F+vx1FQ0VMZ2AC6ENtEJ27KxJ
	 K9+YnQVv5jBpQZoQwSDtMmSxphsO74YsMh1/44CvabHn+I171t4R3cYEfFANH9m4EWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624626;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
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
	bh=ZGKylJloMXMep9KnG4NCafXo9a0DKKLOgQlppUIhwIE=;
	b=EGLWBWf9pL6aMrEoRdzJS6SB4ROtZ7lFGp3UaW0HUPQ6/pdj01SMFqTIeWQU4CSygC70
	 uEU4EJ0vTr112z17CPkLp8PONBb1w3sNWpv+Rfyd07uTVkXbYe7svTOOsB+c6HbDFnroM
	 Iy0YsnV/EAm31ZVi8br2zf9ebNROsX7KY3j1TvEZQ3J+XY2ddXkRx6aUJVtCCXFOVFmTB
	 Dg/LpZTmr4ykFT2+StrpIY77go0VkJriQHXrb42c3wlOsYiMX4ZQe+dR5157TiA+vqT8Y
	 GlZLJ0qh5iRX8PVJ6sLNgh2c9GMJnSgwrT7wbDRY2ixmhX2NlZ57mzND6cg9CAW3zFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=niWs2HpN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.0
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010000.outbound.protection.outlook.com [52.101.84.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A41606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 09:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=niWs2HpN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sXecDIDufHcc8hKCkjvqAf/fi7TqmQKSd0xuTF7w8IjfSBdw0xI/j0mGxe8YKqRqbYNyCCPdBEIOo4RKF9DOD1Pxx55IMligpxH/CxGIaLXmbZCo7B1/pj4g7062FVH/eXIK1KqqZ3lhfulfNf/yKHyH3uCcjDS4+bL6E+i5Ha8suWu5ZEc1qFrI0hKZINHguS62b3gSyXcxTz+q0RtvhpD6I8Kwwj7Ewcjo05cgxbFMxGUFvqTn3g2JGTXLy3EivKK50e3lnp0lIscB3qaMpoDjrG2jc60rddO/9Zr3s78o2GOv7Ns5c1diL+q18JJ73CAS1BAYSY9D2Lew+t1Fpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZGKylJloMXMep9KnG4NCafXo9a0DKKLOgQlppUIhwIE=;
 b=VYIqLUzXDeeeV8r4yMwEgZTRUFXm/v+zWLOqXt7xwgfvD4J/b2Lko8rlNNb96C2OAf9fnnwMSRuaCJmbHIKxLfwIaVik8fr+RaNB8fSd4JOTyDeRdI9gim9BlUuj9jHkchhicZdyRc78Yr5bbLYPb9/OhdPz+wRMyskcyHm8fr3I6ZmSCYz54dtgBUeEx1c7XA2/FSu3/lMAkFBZHTJo6MVl1W7DUC+ucrDSFSPVK75Qw+KsftDYI9+en9bttYsMoSw3wzh3VlMn0wYgFmCQhTUCVvnSR6Px5YJNv8Z6+vqhwInKXRKqU/6iM9jF+q0XXtaRlgpnkikyJWDCBk6V0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZGKylJloMXMep9KnG4NCafXo9a0DKKLOgQlppUIhwIE=;
 b=niWs2HpNrGBy+6SAqeDDxVDymdsNO+c4dhWRbHHkCVJNFDg/m8hFGGPKtoeNucmGSBdWSTIMo8P3+WLSFyfqB6ZqpXhcV77ER09uRB70M8Swk438GqaiApfZdjULiyn837YbhBEnZ4yBYux6kTT8sr5RfAlMo9wCEv9G0WQb7yDLpaTXnu+LkowF9pcyGCscdyAsk03m4UbAvUdwlaXes9ANlor2i2jn47vGESkvTfG+e5gKH6MXnj1EC1JUOJIn07AHfvVcDVkB0tLGmSywJgi+7/oQGKuFUd134zeVqer6mm8s4hMxeLRZq8bThmSOHMdhaqMF/xVIzYlpBsUszw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM9PR04MB8353.eurprd04.prod.outlook.com (2603:10a6:20b:3ef::22)
 by AMBPR04MB217899.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 09:57:02 +0000
Received: from AM9PR04MB8353.eurprd04.prod.outlook.com
 ([fe80::46ae:f774:f04c:a1bc]) by AM9PR04MB8353.eurprd04.prod.outlook.com
 ([fe80::46ae:f774:f04c:a1bc%6]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 09:57:02 +0000
Message-ID: <f61663b6-1691-43bb-9b4c-15253d2875f8@oss.nxp.com>
Date: Wed, 30 Dec 2026 17:56:56 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/8] ASoC: generic: Separate jack GPIO acquisition from
 card binding
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
References: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
 <20261225-for-next-v1-4-2fb051092f4e@nxp.com>
 <sashiko-outbox-288073@kernel.org>
Content-Language: en-US
From: Chancel Liu <chancel.liu@oss.nxp.com>
In-Reply-To: <sashiko-outbox-288073@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SG2PR01CA0196.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::23) To AM9PR04MB8353.eurprd04.prod.outlook.com
 (2603:10a6:20b:3ef::22)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: AM9PR04MB8353:EE_|AMBPR04MB217899:EE_
X-MS-PublicTrafficType: Email
client-request-id: b9dc5c44-c773-4dd5-bfa1-58d83de31494
request-id: 7282967b-ca63-4ef6-0770-08df665b407c
X-MS-Office365-Filtering-Correlation-Id: 7282967b-ca63-4ef6-0770-08df665b407c
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|1800799024|376014|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102130727099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	4Nv/ECReQ39fEtmDqfSvMbQTAREdTqbvLWhJlY1T2Rl1l5zkiqo/Xu9Awgf3lHWjgmrWxDzZ3BHuFpkueeBTo1WBcfmGKEavoL+/aTPOGvlAF/V74RQZsVVJAUkp9VQqq/hHW9bgOW9+z8MJnsd4KfHAN2ERmRUic7ZS0qrNY3P87NbElfPecGpNewZ0cnwSuIE8SOHfOp4CWGtANQXYxWUFVu0MA++/OsxcDPq/MBucz2W07ARupGa5WLRRvYa1GXWqWhYGSYsL3tWDHk4punTUMoQZ7HVuCTSPvvQM5Dx1gSgQEOrg6u5Q5C0+vqSZUbEQdS7K4VgjOZFm1WkFK6hL/kfYk4bseL6MaY+JjEsXX+T5cjWsCSqIyngfuHZdYVuYhBXgYG0iSbgnUNQEIVTwuBsmZ1ihoWKmwxSpGKH/R/23qud8l3Ocz65SQ0f5WCeX2ZQuERiZgXJ3slUkPXURuhxDzMIwc8QvEDnHKl9PxekBrxaYBm4rRHPnc+cKLGNdSiFsVA41TdC1TfX8lg55/xVaTpxm5bed9m3/Z1RnZO3m0OIguUkyvzo0AbsOluw2tzdCac6aL5LVGg83mYKqa1okID+LUiEpjvMifiF+fewVkGdb+M4E5FdFMHKGUNXJl2PqGGwELnD91Lj44GhsqAI8DUMrLtlhyb0EZEc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102130727099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eVF5R0IzenVXRVFEMlVPZnpyM0dLZlZncDh2Z2hKU1E0S0JRWDh0NFh0U1RZ?=
 =?utf-8?B?VHZlOWtKQ2tLOGJVZjhFUWxRYWVJQTkvdkliZGs1UGQzVjBXQ3VGbnM1M293?=
 =?utf-8?B?RXJGOUp3Q1dBTjI4YjE0ZS9KOFY4am1OcllTd0RTOWxEV2Z3Y3cxdmZweWJH?=
 =?utf-8?B?aEpJSlg0bytoUGYxNFAxNExXNkRPbmg1cWQwQ3ZXdXhjZjZrK280b2czRUli?=
 =?utf-8?B?SEU0YVVHcWJOb1JxdmpVRzhYSUNtQVpjV2oxMGFTL0xvWGdnL1BZaDlLMzFL?=
 =?utf-8?B?dUZYMEZ6T0lqQU1FMWd0Vlo2RVF0ME5lSmVuTVh0aklQVjBXNi9GUk9xSlpW?=
 =?utf-8?B?VFVqblhnRVlqOTRSNkJoOHlpNDI2R3lnTXZoejBoZmF2VExaTm5oWEZaK3Rp?=
 =?utf-8?B?RXEzOCs5VCsxMGxZNm53MTk1RldPTEVTcGtpZysrWHhUVjU1NlpUL2pYVVNY?=
 =?utf-8?B?c05kT2VmRVUranVFMmhDSjFLVHZ2UE42Vk1ORzkwZmhOM0pxK2JUdERIa1VD?=
 =?utf-8?B?NHFoRWRFaGRDZkRhQUllRFEvdUsrMEZlU3p2TXFlendoZ0tyV0U0VmgzbGs3?=
 =?utf-8?B?OHJ4bnFDNTV6ZXplSkRBeE5EV2dJUkdlQXVtTTJBUUpQQytTd055enlJdXRh?=
 =?utf-8?B?MFdPMzBacXpTeUtTdklSM0xIYTBJb2Zvb3NhOTZ4WUlFbHNuOUlLaWJuQnZn?=
 =?utf-8?B?Y2Q0VXp4Y05tZG0rTTl4cWpndUI5RUFiYlFmYnk5Q21SL1JUNUlQQkE2S1Zj?=
 =?utf-8?B?eHZLWUtkdnZrN2oxYWpTNnR2a3ZkaGJQWG1mcWQ4S1FNZGNoSzNsYm1ONTBq?=
 =?utf-8?B?dGdZcVlXd2FNVjVTSWZpL2lGeXJIMHd2VGk3R21BOTJMMWlQRDVxdGhCaVBT?=
 =?utf-8?B?WW4vRDRNbTBGSjgyU1VoMkw3N0ZLdERIMnVrYWNOZlRDU2Q5RnAveTkweEpz?=
 =?utf-8?B?TDdUSmliMzlubDQzNGhLWnhrZkU3MHBNbnE4V3hDVHlobUM3cGdIakZkZEhj?=
 =?utf-8?B?alYzUnFmSU54OGVyUUFXS3dZWE1IRGJPR1R1NWpUeGhYOEwyWXdkWUpvUTNz?=
 =?utf-8?B?QVB4REY2cGFXVUJhSTFvOG4xM3NtQzBqa3lyT1JVOTgvWUc5T2w4dFpvSStW?=
 =?utf-8?B?UWQ1UWJTK0hTMEZPdVVUTTRBVWZLRGV2VFdDNXhvNTBrVXdtclY4dGduZXJn?=
 =?utf-8?B?RUZzZ1gyRXcyUHRDMElFT1VuZHI1bnh3ZGxBZ2hVVzNFem1kaFB5bUVBeG56?=
 =?utf-8?B?Z0ZHNU90S0VaVDRQY3A3T1E4NnpjKzVLZGJwZnkvcDl0QitTQjRFSzBkWjlL?=
 =?utf-8?B?Z1U4ZVV5a1VwSzA0ZU0xcVNIZ0gyTklaZEpmNjVqSjFUSUp2VmFhdDdTbE44?=
 =?utf-8?B?SEhLQjVES3JmS0d3TmFvemJCdENIaXNBV2VQSnVWNVVqVTk5bzRZMzVweWd5?=
 =?utf-8?B?QnFhL2FDMGw5aHV4RnI2bGtCS0hKeHpGNmgwSHl6NTVwakplK1BtWVBuRFZk?=
 =?utf-8?B?QTlMc3JLU2pGWUdvUStJMWN4SEU5dGxtbVRlaS9xcWI5NXBJQnk1YURCQUJv?=
 =?utf-8?B?QW5FWWtMaXNZWEZ5dTMwcjN1RENGeW5QNTBoSTFZTlZtdXN6WmlmVk5QVVhB?=
 =?utf-8?B?aEZsTURCRHl2cUJoRjNrQTMwRFh3QmxqSkFLalJUQ2YvM3ptYWtQK3Q1cDhw?=
 =?utf-8?B?aUdkZ1V2YitFVmoya1QzZThnVm1wMGxhZWQ5emE5b296TXJVK2lqd0FJWDJI?=
 =?utf-8?B?UVBEYm5PeG5sb0xRdDJqSXd1ZmMyN2QySWZHSE1lRVNRaTZUbmFJTmVrQXYx?=
 =?utf-8?B?TVROZWJsNGhxNExtVWlnWG1vZHFSRDduMDlwY3liTUV3SVlqZHhYTmU3N1cr?=
 =?utf-8?B?eFYzNFhpeWk1ZjZJbkJEd1hxSmVTc2NTNll3SERzaEpQZSt2N3lqeVJDNlZv?=
 =?utf-8?B?aEFCZHNSbGF6c3I4c1V6eXNGNHpSRGxLV0l4bnpYTDRIRm9YOXVBTUVOc2lV?=
 =?utf-8?B?YjlOR1lCQ1NFblFoTXArWFhBUlVpQkREZnkySDNESUdIY2RTWUoydUJlek5M?=
 =?utf-8?B?eHlpem1FMHZ1eUdHU3VzQjl1c08vQmVKcm9yUnQxTkx1eFFZVjZyVC9iMHFM?=
 =?utf-8?B?TEF5d1hPVmppMHRrRFVrVitMaS9VTGtoeFFsemdHeXNtK0FuZndpbW9Ydjhq?=
 =?utf-8?B?aU1LME4rT1k0TWlkSjNVaVUxemZYclhyWUc4SnFWZkZUM2ZQOFVvcWdTdDdz?=
 =?utf-8?B?MXZlN3dsMTczNXBNNEJFVXBOdGZMdGtqUENDR2Q1R1ZaUTFWYTAvN2NPRVR5?=
 =?utf-8?B?eGZFcnFJUUJ0eENoT1NreWl5VzA5b3cya3VxTDVpMXh0WGFxdGVDZz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7282967b-ca63-4ef6-0770-08df665b407c
X-MS-Exchange-CrossTenant-AuthSource: AM9PR04MB8353.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:57:02.2304
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: btlGX418yzDOvpA3Cq88EkDP8oJo9JKFJodqwxMfs9Vr+QnJIzpfSWy91zyOzOtDSIKYb4tgBPcYCdvO3yDhrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB217899

On 12/25/2026 4:33 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ASoC: generic: double dev_err_probe() overwrites jack GPIO
>   deferral reason
> --
> 
> commit b84ebfa26ab1d772bdc14b8e20a93e2dab3aa864
> Author: Chancel Liu <chancel.liu@nxp.com>
> 
> ASoC: generic: Separate jack GPIO acquisition from card binding
> 
> This commit moves optional headphone and microphone jack GPIO acquisition
> into machine probe via simple_util_get_jack_gpio(), and splits jack
> attachment and detachment into card probe and remove_pre hooks.
> 
>> diff --git a/sound/soc/generic/simple-card-utils.c b/sound/soc/generic/simple-card-utils.c
>> index 17ef467039a72..2235bf05f7a5c 100644
>> --- a/sound/soc/generic/simple-card-utils.c
>> +++ b/sound/soc/generic/simple-card-utils.c
>> @@ -833,13 +833,79 @@ int simple_util_init_jack(struct snd_soc_card *card,
>>  }
>>  EXPORT_SYMBOL_GPL(simple_util_init_jack);
>>  
>> -void simple_util_remove_jack(struct simple_util_jack *sjack)
>> +int simple_util_get_jack_gpio(struct device *dev, struct simple_util_jack *sjack,
>> +			      bool is_hp, const char *prefix)
>>  {
>> +	const char *name = is_hp ? "Headphone detection" : "Mic detection";
>> +	struct gpio_desc *desc;
>> +	char prop[128];
>> +	int ret;
>> +
>> +	if (sjack->gpio.desc)
>> +		return 0;
>> +
>> +	snprintf(prop, sizeof(prop), "%s%s", prefix ?: "",
>> +		 is_hp ? "hp-det" : "mic-det");
>> +	desc = devm_gpiod_get_optional(dev, prop, GPIOD_IN);
>> +	if (IS_ERR(desc))
>> +		return dev_err_probe(dev, PTR_ERR(desc), "Failed to get %s GPIO\n", prop);
>> +	if (!desc)
>> +		return 0;
>> +
>> +	ret = gpiod_to_irq(desc);
>> +	if (ret < 0) {
>> +		if (ret == -EPROBE_DEFER) {
>> +			ret = dev_err_probe(dev, ret, "Failed to map %s GPIO to IRQ\n", prop);
> 
> [Severity: Low]
> Does the err: path in the callers overwrite the deferred probe reason
> recorded here?
> 
> audio_graph_parse_of(), audio_graph2_parse_of(), and simple_parse_of() all
> jump to err: on failure and call dev_err_probe(dev, ret, "parse error\n").
> On -EPROBE_DEFER that replaces the GPIO or IRQ reason in devices_deferred,
> and on other non-ENOMEM errors it logs a second dev_err() message.
> 

Agreed. I'll preserve the specific deferred-probe reason.

Regards,
Chancel Liu

