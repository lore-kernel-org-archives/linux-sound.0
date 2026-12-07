Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796612290;
	b=RFU9mcYL3cEn2ktXt9lxy19DNn+vZG7GsgEpjI55+v7hxGVIOP4r/dTIjJiYvuJ9mpik
	 FkTjw7ahJpIGsc2W0lu9Z3hKC9Pm4kjMpSSRrZoY1l88C1fQvhYxBR2RIQjSLn2XvTdUn
	 Gj3tpW7VSb2n6sggQQ7gqAItgbVQU6MOmKCYvr7lWS41O5TDRTC/CqHqcIoi8rsTkta4D
	 f9cK+ZdNIwZCt/1eo9ZJ6J6AoVg5I+sly/BqGeboPTo7xsepcAEuvUmFlL5LA0XQD91XV
	 ZlsJPTPcGQUBYK9BCzbob/Lg/o6OcBvocbEi32QKruq8PIvTxi0GHk3VIQMm++73KEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612290;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=RLdGzal9t/9DKnn8K5dPv4vUj6pXfIzgX8naxpAdfAU=;
	b=Umcp7HkLVb8xN9A9nHreuPGoshFEC8Z7W7YhdcRrqaWtL067UpsUY5JWrXkrnWRzR/Bj
	 PIdjRxoNVDPID8FzJ4RCSWnEFzUFjyFRWBKruIZ73onRVv+tWTx1auiOoidl6gShBlfXs
	 TL5U3RwxCjBIoFtkaNmHvVPOt2X41GlCa85terKWB0tNU7/Dq51dw3gcWwjXGrnxS+QV9
	 Ym6akA2T3GtIpm3HTrfjH9aGOv02gnMVC+IQhMt/ucBYdXKlSEy/KMgPDG1hl5+X2Rg+y
	 KUVF97duTKWnmE/42bd+EavsZXfWY3TquZwa0s5XXAbn8TAgr85FnJDQPjL1Z9KBk0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pfxz5IjK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.54
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013054.outbound.protection.outlook.com [40.93.201.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D436606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 02:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D436606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pfxz5IjK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SjyzMO8p01xjml+CZC4nJ9huca1UqqwsYaQ/OiNpiSHSDlbloF2BayRqfghT+Dsgm1aCBeUexhRZ9Ed2/xmL12XiYX/dbySBpZ7jq6TW1Y5jqGDtfm8sYcrnJnrv8cxnNmqcMUYhFgAvB+1G/3pUjIbFnfOgrofFrppM/AGRIiP2OnL32xptJpjBX6IodX1QKx9gjJnSBJfBqgTlr2sTSQbTu/aZX0Q7MYwqjZl+LSI9EshINVzZGbtwCQem9wFDf+wM9bygu5RbFlLi0MEyKpOPjwoV2ba6ktH3OfM6NDaJtDbIzwk+ZaneNLdkCj7MKQIZHLR2ZpaSAhD0aqOLLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RLdGzal9t/9DKnn8K5dPv4vUj6pXfIzgX8naxpAdfAU=;
 b=ck4TlEN1uAiQ/72sExXzgscz7jeuTO3yl0MyfQndNBBtlZE1MQWTuiVe/VkU8mDxQmH0O0+abu+0mJvnVb2qzU0HPRBQP0ZniA4R8jkcgztYVZaGNbMj/GEAO3GAHu2eyzYfBpgw11M8HiLzQ5mI9ULCq3uWVeOtxQr50OPszKlURu6YRGdPFWxHYz5tNez04P6xNnEux/Zeg0biADRluG7NC11rFxwjpOxuAguAe8QMGGRTxZjEehsthMEl2w4iaalZhIgU01OjCszZwj1PoC9lcHKyDOfDAC8+vVV2cPRwyw76SzfmO/lpbqAYv0KTElzDUUlUEpo9lvNmcDibLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RLdGzal9t/9DKnn8K5dPv4vUj6pXfIzgX8naxpAdfAU=;
 b=Pfxz5IjKrVJxx1mVfzGArNtWO5aZ+jBLqhhO2RHQhT1rsmpgE9SAjqaT4UCYnsFRJoK/FCi7VAhXvhH7W0i4zAliu2G/z7Oh8WBvX8+SGLO9u9wrDDtVZuhuZFxI+fDqcIKvH+u23TH5giQxlvKHWy1CuMme9wd6CdTv90fEPpI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by PH8PR12MB999272.namprd12.prod.outlook.com (2603:10b6:510:42f::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 02:58:01 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 02:58:01 +0000
Message-ID: <ab8eb7d9-d8e8-4333-a8f8-3cc511b64211@amd.com>
Date: Mon, 7 Dec 2026 08:26:41 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] ASoC: amd: Add ACP ACPI flag override for MECHREVO
 WUJIE
To: "Binye Qi (weearc)" <qby19981121@gmail.com>,
 Mark Brown <broonie@kernel.org>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org
References: <179658004571.33712.7775028229985749120.mechrevo-wujie-audio-v1-0@gmail.com>
 <179658004571.33712.8669456965523976807.mechrevo-wujie-audio-v1-1@gmail.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <179658004571.33712.8669456965523976807.mechrevo-wujie-audio-v1-1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN2PR01CA0185.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:e8::12) To CY5PR12MB6252.namprd12.prod.outlook.com
 (2603:10b6:930:20::17)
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|PH8PR12MB999272:EE_
X-MS-Office365-Filtering-Correlation-Id: b839ae9c-c0aa-431b-9118-08df540de7a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026135527099003|261026121527099003|261102123227099003|261026130827099003|261021123027099003|261026140227099003|261021133027099003|261021130227099003|261021121427099003|261021135927099003|261022105027099003|261022075727099003|261022113327099003|261022115727099003|261009223027099003|4143699003|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	qzA8Pu2y9oa7a3CqdC1C/2YxXGgnqqueIRzfLOXbRqIGNzz4QgYoJMGzoMMYZ++aw4ZnyRD5Z1my11RaQf6KaxyaJ46J1zWIlBiDGj4vKk5gvjOW0LrABKtT0HvlY8KUEK+2UAinguemzMMF17XAr7tQdYPM+10YVTsxSk0ET2YpFrdRoeoDJXf9063O4sHYcQIIrZLV1OiCSDUM/1Pw2ZxFU3UYmq7vQZ1wewj6fCqRQFKowt8nk583iIDqhu+ibEcg7/RqOJSavIjwmuUPvx3oCjkjZx4/X7f5IrB1CTzYrd6KRx3oA3yIRCvEBPus1jfjOL4Qu5gckZ6G8ceTa9l6BWqvGZ1ZIa05CU2Sgq4RbmDf5YNB7dnR/773QlZ52zc6tVpWC9JhsMA3LLwpb6PMSN9O7fvyTbwBl962mlBqyLEZ5+FzdZDg85vdTqW1JSJ+1/CEAfHTNEcQmZguksaV1x2tvPjHdI+EyWyCqN16hKNHS1gslGlYE9w/uZJCkvxVy+5P5ZXC4ahBpZ3rgVqrEAg7SQb0NH7BAGK9dQZG2t2/IYnQTGyXRqyISermbyEVk0NCBCYMwLEukIkeVXYgj2mfipbRVkIrIhGR4vJ5J2depnm52afAyGi0ck9ExoVRMdKU5zDloriyS/A69NlQX7vtGPPsW/AgyxS/HBk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026135527099003)(261026121527099003)(261102123227099003)(261026130827099003)(261021123027099003)(261026140227099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021135927099003)(261022105027099003)(261022075727099003)(261022113327099003)(261022115727099003)(261009223027099003)(4143699003)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UStQcmNUYW5NcWVkcTY2UWZFRXJZU1pvNkZBSlo4VEliejR3cWVmRHo4b3Mv?=
 =?utf-8?B?cnhiVkxrRTVPQmxEc3pXYmRmWGpCR0NWM1M0RlczNjBQVVRuUlVhQ2ZnWkFC?=
 =?utf-8?B?Y0VoazZHR0Z5b1ZqVUZBd28zODU5MXJjOG56SmVhcFA3NHJBMWg5S2ZaTzE0?=
 =?utf-8?B?T0R6Mkx0aHR1YTgvWXV5SVlCVlArY2YzQ0ZXVXZUelNGNFdQOWdLdnViVytV?=
 =?utf-8?B?a2pHS05ZYjA5WHZnZUoxVFp0L2tNMDl0dmw2Q09hNnVhenFoaEhNYlNaaS9y?=
 =?utf-8?B?eVR5SVZ3bzdJVTNrSmVDUkViQ3Qvd05OQmIxc2E2LzNMc1k3RitGakNxRzkv?=
 =?utf-8?B?V2k2L2UzTVhhbnR6TlR5NXlLSjc3cEdJQ291dDIzUW9XWDBsN1dzODY3TmZq?=
 =?utf-8?B?WjJuZUdDeTloUmJib2lqUEUrUitFSzExdzBUalQxY21YdTZjb2dmZFB5d0V5?=
 =?utf-8?B?d3l5d3daSVpoTFpJQUVnTExvdzBsaXdLUnQ5MnllelNKd0lYMlU5MVNqUyt2?=
 =?utf-8?B?M1kwZGpxbXBhUWlUbVNCM1k5UkpqUldUbGVyQ1lkSUNkc2ZVMHZaQVJhZ3FU?=
 =?utf-8?B?SkxLV1BPR3Bibm9yYlBOS0ZjaW9SeXk1ZktpVGY3Z1dFbHJVQjFJWFZ5OEQz?=
 =?utf-8?B?RUJuU1RoS3M3ZkErdDRkL0g5NkgrVEVQY1FWZzlKR1IySTJhN2MyZ1FPZFBR?=
 =?utf-8?B?b1A0blpFa0tyRXdObGZ4MGYwb1NqaHpTK3U4ME4vc1dFUWRqWmVlTWtuQU96?=
 =?utf-8?B?OWxad29qZU5JeGs2d255dU5NaVE1ZFhVWFZ4L3FpS3BLYURQWE9DUEJPVHRJ?=
 =?utf-8?B?WWZlMnhIbjVVSTBmeFh6dVpTODVJM0dCVURlanFORHpXTTNxL2NqWVlmOTlZ?=
 =?utf-8?B?UElUNzNOdktvUmZvQ2wyTE1PRjJwUm1KS0lDWW40enR5NlRWWWpXNVJtclEy?=
 =?utf-8?B?dW12Z3lyalRHMmQ3NUNaQkdDaGRSZUUyOTVpcmhqOFZhd0NucEw4aFp2Wm51?=
 =?utf-8?B?SHpBSE5kUjZBeW14OVZ2QkVSSk93RmNUak96b0FMaE5tUlVtTzVHRGY0Um1y?=
 =?utf-8?B?cFo5VmRtemRzTzA1ak5EWGk5UjNpZ0YrNGxHakw1a0V2bCttb1lnU1craXBL?=
 =?utf-8?B?QkpVU0x1NHdxQUhlQ1h6cFV5UFFnM25hcFZaK0FZeElDV1RGL2hDaHc1NFAv?=
 =?utf-8?B?YmFxUlljdUZBRk84VFFNSnNUUnk4SXZ2TE50dTdDc2hzbnc5b2lySUE3M0lU?=
 =?utf-8?B?OWpMV2JZTHBGTE9VZzU1aGFaOUkrbWUvWXdTNTRsV0xuM0dud2JBWW02dnZM?=
 =?utf-8?B?L250c001bzJXZzVmK1g1a216UVRiOFpLZ0dWUE5hUVRyR1ZoOFNkeHlnY0dv?=
 =?utf-8?B?ZGg5c3pQbjR6N2FCTXpIRTdLVEh6czBVNGZjclNwSXZrR29WYTNVRkhWVVow?=
 =?utf-8?B?SmQ3QUxtQUduNzJnT0VGaHdwOFVvSmloeXZMNk5MdXlHbXlpaUd3aExTY3JS?=
 =?utf-8?B?THpWc2JaYXNaNi9rTVlZRzhydklWZWdTWDFrMzR0TlIxcnhLYjBWcHRYNlRy?=
 =?utf-8?B?WFpXS3dYQnVVMmdWcFdhS040R0JDUExqWGpWL01MTmdNeDJQZWkzUDk5RGsw?=
 =?utf-8?B?ZUNYTm9jSDFWa283YXUxVm5HTFRMNTI1clcvek1QMzFVWUZhditFdk1pZ2Rs?=
 =?utf-8?B?MFg2bzg2aXFJaE5nZWZGUDFvWks4UGkwYk1EbjZ4NEYzeFBmb2pTYzBoTmhD?=
 =?utf-8?B?dy80WFJWclJQZzVKaFNLTVIzL1lhL051QXBoVFJXRkU2bytTU2J5WjZrcVlK?=
 =?utf-8?B?TDdLWk1BZkNTcXlUOW1OY3d4cWNjU0RwT2xCQ0Y4dnBINnYxSVB3NW83Nk9Z?=
 =?utf-8?B?RFU4MjgzVTgrSWZJaFJORkpzNmFOTnptK2NEUWhlV2NDeHhyMWtRS2xqb01M?=
 =?utf-8?B?ZktOaGQyWk1vV1Vpd2ZLY3B3OU0zZ0tUbHROTXhSQ2tmT0QveWJqdjR4eDla?=
 =?utf-8?B?czdLSUhIMURWM2ZEY2w1KzJTMjZQcmp2bUY0VndCc2xFSnVyc2VwVGhiSnJU?=
 =?utf-8?B?T2QvcGhjT2JZVWc1MDd1OGoxKzIwcStVWXBJek5RK2ZtbUFwZkZ3NUxOS29Q?=
 =?utf-8?B?cjJEUzNpWExhZjcvbmIvSEJjT2EwN3FuWjAvQ0Nka251UHgwYkFndTZZRzRn?=
 =?utf-8?B?V2xMQ2o3VzRQUlZtWExiNGRzVUFFQU9NKzRMYkR5NzF0Tko4L292bVloZGdF?=
 =?utf-8?B?VHB0MTBFMWlray9CbzJFMWEwTms0RDV4SEpFdXZPSmsxcHB6Q1hySE1xYmJx?=
 =?utf-8?B?QWw5VlBDZ3BocXk0TUtoMjJLeTkzTTdTUU55dk9uSVJBdExHcEM2QT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b839ae9c-c0aa-431b-9118-08df540de7a8
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 02:58:01.1370
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Uve2m3B14ySxBitgGcbk7j75QtI70n/7tlhZG154BVAwmUZg0uyWZQLuBUzGopTLQjT7t/0j9btthnlGpD9EHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB999272



On 12/6/26 23:30, Binye Qi (weearc) wrote:
> [You don't often get email from qby19981121@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> The MECHREVO WUJIE board U4GPLNAV uses an AMD ACP 7.1
> controller with an ES9356 SoundWire codec.
>
> Its firmware reports an acp-audio-config-flag of 0x10,
> corresponding to FLAG_AMD_LEGACY_ONLY_DMIC. This prevents
> the appropriate SoundWire audio configuration from being
> selected.
>
> Add an exact DMI match to the existing ACP ACPI flag
> override table so that the SoundWire driver can handle
> the device.
>
> During debugging, I examined the ACPI and DMI information
> and participated in the analysis of the ACP driver selection
> issue. I then tested the proposed override on the affected
> hardware and verified SoundWire device enumeration.
>
> ChatGPT (GPT-6.2) was used as a debugging and development
> tool to assist with source analysis, interpretation of
> diagnostic data, and generation of the code change and
> commit message.
>
> Signed-off-by: Binye Qi (weearc) <qby19981121@gmail.com>
Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> ---
>   sound/soc/amd/acp-config.c | 6 ++++++
>   1 file changed, 6 insertions(+)
>
> diff --git a/sound/soc/amd/acp-config.c b/sound/soc/amd/acp-config.c
> index e2daa196a..d98b0c16a 100644
> --- a/sound/soc/amd/acp-config.c
> +++ b/sound/soc/amd/acp-config.c
> @@ -24,6 +24,12 @@
>   static int acp_quirk_data;
>
>   static const struct dmi_system_id acp70_acpi_flag_override_table[] = {
> +       {
> +               .matches = {
> +                       DMI_EXACT_MATCH(DMI_BOARD_VENDOR, "MECHREVO"),
> +                       DMI_EXACT_MATCH(DMI_BOARD_NAME, "WUJIE Series-U4GPLNAV"),
> +               },
> +       },
>          {
>                  .matches = {
>                          DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> --
> 2.56.1

