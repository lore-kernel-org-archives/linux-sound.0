Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797608296;
	b=FpsVesyVpYyU8f88TW8ewJcdaRSMNH5aPqyD6gVKMuOomBeGp/TpE2YMlrgmc9F3qrQd
	 dywwUHZdWuXU8jyuOyfYHray6N2MlAtq0wBFYG+btzPZPAlJvwfCTlM/1BvYj3edIcPsT
	 HXQs4G+f8lCDP3qQJawP74xGAcCup3QZTvLd1fDaBBgiPnpCAAxnHdYQuUi0KbCJKekN1
	 0p1V7xjXMOtuAsSxgOH0bbaCOZClvAtKLfe4sjx6VMbBfBHdShAzQTodupm0Y6nuc147I
	 E4H5Dtrzgf+muAGJErVUv2WhtUu3Up1y8oaFwCm7agOkqfKpbcINik1hJRRuplCeWgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608296;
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
	bh=0stWS7MUXU3DjE9mqzQK6CLDDezhEZBp0GjhVRAPbZM=;
	b=LE+4shyYI+ihgA4gsP6QhUtBnbKNY3ZyTp2T+ZsTDQgxQNs/MeMgFqrIOcWwWJMyHF3B
	 XeuX6JSw/JxKtP/1r9KdW60lAUArJGYmfb0+7K1emb5D6kHJHxznb1pWmPvUt6X2IkIBh
	 43tJcYABmD/XuJTgOgGTtnHbpU8eA4AVgLQ9dkBY2OI+Hxvu/FZjGMfJTZPft/0q1NSVE
	 EFbc1x1uSaLrazKcE7zZJtAAk9+A2MC99nPIX1F9JNyA5BPILWZMGIv8O+YmiKSuE6Pk7
	 b1eF6ck1UKygYNFhnotSKNES7f1hJG1pHZ/MxfnKQKRr5n/lAU4voPHq3DPVbz3P5Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fXapJyI7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.8
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010008.outbound.protection.outlook.com [52.101.85.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0342606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 15:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0342606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fXapJyI7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xBrYU3qojERslzLVTEwdKD0AoEayEG+rFrI2ODybT7IpB+SnytiiadgbkUPUUQk6lD/jFfEz/TtRdipVazA7rKclBKMgVUxfk8yxOmrcbc7fw2txbe8nLTf6hxn9kCVXClilKo7wTv3/1SBOxoxp1G1JBLqr6VJonKgG9Y/b+DlzoIrc+HYHMxHdKeWLHCfakL1t8dCb+1rAVnq6ghXnF8sShET4x5d73RkmDNDO8VfUUN8p8bm9ebSsU387iaL6cnK1GIx0T6KIFAouCTuLHEFAKfCW2QUXASE2LPCl6hUc9TU5QmuPEybESbcjJ4MsgLdv3HMY26LSldeKSCvh4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0stWS7MUXU3DjE9mqzQK6CLDDezhEZBp0GjhVRAPbZM=;
 b=WfhAzd2qXvyeTtInUv25hB64Urc5glJIXKNAC/TBpDQXx5es3jheuzIJHOPKC4iY/lv35dOmGPwk8MXy4lZ/v/T3I/0GMkyBxWhSNjge6z09IGpHYNoWzVfq45cpow446P2Aj4noJHKbSjM/VuHK10ASXhiHwoR1A2MZi3n96xIrclaOtyWpANnajsKqQcYmugiCmKholoqvHwJs6x/NEbzmLyxKt8HdyMN5Ztj8noEYENGezhcc4Q5g5XM5nPZI9Fv0O2mrr+uRsf7VDA48FZ/XGsoMPAPHi+BH47P6bqaM/3xmDn/qKww6klX2fyMPUqn5PE51Ffxet7G2qZZJPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0stWS7MUXU3DjE9mqzQK6CLDDezhEZBp0GjhVRAPbZM=;
 b=fXapJyI79xFfcWO0MedUEOPAe5F41lFfE4fhCN8A99L9Xc1xh/pEstSXkRCWaw/9S9A73oqUOy21aEaiyy8RJ8dIsDw7KZF8flVOg1KIJnmk5J8HhZG+oBolEVKucEs/Xm9V+6vqjVj5YDsTPmFIZDHM4aSsXlehoy1MviqUCGw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by LY0PR12MB427268.namprd12.prod.outlook.com (2603:10b6:408:3b9::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 15:38:12 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 15:38:12 +0000
Message-ID: <c4dda5e2-4477-427e-a4b1-70cce19da543@amd.com>
Date: Fri, 18 Dec 2026 21:06:37 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 17/23] soundwire: amd: propagate
 amd_init_sdw_manager() error on resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 "Harsora, Deep" <Deep.Harsora@Dell.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 "N, Poojitha" <Poojitha.N@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-18-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275130@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275130@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0190.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b2::10) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|LY0PR12MB427268:EE_
X-MS-Office365-Filtering-Correlation-Id: 5dc85429-0e80-40bf-b599-08df5d1ceca0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|11063799006|56012099006|4143699003|22082099003|18002099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	raJnwL7A6guG2jGspYtM92v0TOz/3k5iVM4tkMSbh5bSKMSH+OX86XaDGnNHjuSaSu+63HCJcg2hf+E167g2bTBKel3uvZ17pXbkm1heydQ06Hiq8AvUIeAvyaOwInJSty+DdBCxmN+CWw9pU+uku9VPluI4gMUiRtHiuGHtOiXdM+hsFUwX+A0lPenHMbAEWVzHPzD+/EHchK9QEjvqkmz7ePhC6Us1c0zN/eYiLheH9Dmet3V66RilwD8nASNh7H/lonE0EvP3aqhd74fSKcMbR8REMB9spLFi3DfP3hYOyuCUiRX0DGRnLEoGWNaxVWXQxADc/vXNsW3me2IKhd/ZmOp3HRvjFod9lB01p/gWihOVvOi7+PRuYbyI/EgOOWf7iCFmjgtyYEA7kWV3vhNkybwDtEpJDD91YaIhWUCpDzw1BdG6QRHQEPf4m1XgKeNp6URJY8JKmjWHP6v4t8Ybmx518cJQuMYwvfs4n88dPPGIFkUl7WfQdybjDzF4Xx3YBCj+95lDgvafgCaRTp01jD2IYzK21cummkltDLgY3aeszcRB9JCofAMwthquAtnDAhU8ZkmAXYFCGV/wMIDIhlv450RxrFKbdPNCseCp2qTRdBWL13Pw70ddqJumyK0ury6kJ4KacnKS1+axtscPq5W7BB8PGyyFGtzN9Bw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dmNmeDlwQ1JqZ1FJc3dwNXdKdDlibzZDQkVabzd6NXhndVcyYUhqeVJMTjRy?=
 =?utf-8?B?dUhHaTE3Ylg5cUpGU1NvM01pZlFDOGdFVTBwekt5ZWM1N3Z2V2JuN0twUjgx?=
 =?utf-8?B?SFdLTTlBbzBxQUhtTnFGY0J1QkR3cThTeGpNdlpJWXFoZ2d0RFlEOUUvcXdp?=
 =?utf-8?B?ZVhkTGtqWmVwK3JMOTBxcFVCM2VFSzc4em1aWUJybWxIM0hhNk5EQ3RWdW5D?=
 =?utf-8?B?bVNGWlRGbk1LVURrQUliazhmUDBJbVUwUVpkTk1WckdBTzFJZlVwYmJ0eEtr?=
 =?utf-8?B?cmlxSVBzZ3Y0NW5LQjI0dHNIdGg1WDhzTmhPRmkyTjJQeHp0b1U1eUZQbGRW?=
 =?utf-8?B?UTBVb1dYYVhmU29FMG1WZ1NsUVZkZUd1UDIybVRnaU5FQ3l0Rmt0bUY1bjlX?=
 =?utf-8?B?NkNobFd1bTdKRTAvYjk5Z29NNE9xcHdjdEtrOGJLemJuUHRVdWRVVkZFd0d1?=
 =?utf-8?B?bVVyc2JDak9NN2dHeDdaM2pLVEJQMk9zaEd3c2JGTWRhQkl3cEFkRGtHcW9n?=
 =?utf-8?B?QlM5OFM5MkVIZGN1T0kvZXhVaVBQdGFHL2Uwb0VVNnR0YWtMSkhEQ2VyV1py?=
 =?utf-8?B?aTQwVzkrbGpaRmZ6SGRaKzluaUJxZG9rRUhkRE5XeEtwbW9lMzliU2JzMW9v?=
 =?utf-8?B?WThSK21RUEg1eGJ1Tk5VRnh2bUJNVmk3S3hNaldnN3JjRFk2VXJuR2FXYzA0?=
 =?utf-8?B?QlpWazJBcWZpR3NmT2VabmpIL0xXZ3Fyb0ZaRHRRYjdrTk1QQ1dpeitOQXNJ?=
 =?utf-8?B?TDZWeFhHcWJRaG5NUmJ2cW1jMnVDZVF6OG5PVndxLzBoSm5PZGx5QnNLUERa?=
 =?utf-8?B?U0pVNTZRV0lRSVp3aUdmRHZsVWUyUmEzMkFKOWJhdUwwVUFwaktzSEtWYWF5?=
 =?utf-8?B?S2VSMGxOS1k5Q3BIOTVXT2lzN3pmNFlpWVByaHpJZ3B4REE5WVpjRkoxYi95?=
 =?utf-8?B?dUxxOEdBd041cExocXhuWTE4VEFPaWlsbUNzb01IU2NrRTVWQzY3QWpYR1pT?=
 =?utf-8?B?b1NGSmxLNDFWREJXdFhCTDFKODB2YW5zNjFhcFBJZk1lWU4ycnVGUG1qOGZL?=
 =?utf-8?B?T3Jlb0d4a0Q1S2kxTGY1Q3ZuOWt6L1NkUXlqWGVjT1k4Mm0rS2VVVEQxQUlw?=
 =?utf-8?B?R0dOQmpvVStCQUdlanphbTFBZ3BtRy9kNUN5Nk9LbmNvd0RXd0loZ013dll2?=
 =?utf-8?B?elg5NStOOFBoYnZaQ1VNNEExVkFQWC9XUjQvcVJ3bFlvUDFpL3l5UDFyQllk?=
 =?utf-8?B?Tmc0MW9obWhtMFdVUHQxUE04ejdyL2ZqcFZLelc1SXlsbFBDYm1PdTdORFU5?=
 =?utf-8?B?cmRDNnVrRWZFVDdGVlJaNmhHamdacW81UlN3clRUS09GNS93a1JzcVdIQTU4?=
 =?utf-8?B?NHUrRmtOOFNOcDEzbGZVc3hPdmx2TndaZnZvS005bGxzTVJRcVVUOHlDTGRl?=
 =?utf-8?B?VndOaUcweGJYZDN5UWNjVTZ1bmovUlEwdnlRMUlRWFlwZndOcTQrSUlLOVB6?=
 =?utf-8?B?QXUvcmlCRW92YnBTbHlUVXFQY0ZYMkt0Nk05MG5icDBvUm5NQWFGRHlFbjNr?=
 =?utf-8?B?NDVzdGdzMWZBamNnOS9Ob2hTZkpiQWEvTVZDYUsraUR6a0FWMkZZYnhOT0x3?=
 =?utf-8?B?U0FsV0hoQlA0eW9JaEx3cTU5REhrZVJtbjZoY01yOHVlaVZ2RytCWjlTWlpx?=
 =?utf-8?B?RE44V3YxMzNCY3V5SHdSeHBRbHhKMTBpWVh3RzlyT1YvWkdkb2liVmpqQmQz?=
 =?utf-8?B?UnhHQ2xtamxZTGpsclBXL2FueGgwL0I0SXdBMjBMa1Z5RWQ3ZGdEa0M5WVVm?=
 =?utf-8?B?V2Z2Tm80dTBmRFFkOVlkaVZFeVlrS29MOG00NWtQM1FUTm51S0pYcVFzR2Jq?=
 =?utf-8?B?UjUyY1VpcUM0V2lkSmI4NmIremNwb3JMNm1LWTljNUw0eXFQNGYwd3pWQUs1?=
 =?utf-8?B?Umg5YkpaTjBlMHc4czlKb251akYvenIzZ1RmekRtQW5GR3VkY2xickZxWWY4?=
 =?utf-8?B?ZCtham40Tndxb1VkY0YzZWhwZncxNUNqSW5IbllJaFJWTU9DVnRhUklwUGpu?=
 =?utf-8?B?Q1Z5M0dwZklFRFlLQ0RtemM3YjRUMHhhWEc2R1NhTllRd0dGOTFBTjNCN2RK?=
 =?utf-8?B?eUVxNi9SeTlGZ2t2RFRzM1ZtbmRuSGJsMmxqTEg4aStBN0pGVE5CQWIrMUw2?=
 =?utf-8?B?MlFsQk1jeWVYNGxXOFEwVzVLaTRFME05cTdScXV5T2EvNTFYTHU5UHJKQ2lF?=
 =?utf-8?B?dFFnekkwOGl0bnBkdk9XQWJuM1Z4VkJMdW1UQ2JTaE5qU1hlT1AwMmJNV0xv?=
 =?utf-8?B?OVlQK0dSb1RMVUJJSGhSUzc2czlCSGhyMVJnQ041Y1pXUHJsZFlTdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5dc85429-0e80-40bf-b599-08df5d1ceca0
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:38:12.4225
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PBL9CzKjMqc4T1uyRJbyei7SJ2UwMPdT6Ym3qn7rQY4fHUNy8RCALuXYwOI3a3SDrmMxS4enwX+acvY4CcfCvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB427268



On 12/17/26 16:54, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] soundwire: amd: missing unwind on amd_init_sdw_manager()
>    failure in resume
> --
>
> commit 45738bbdc1727e3977c6bea616a5eda2b57ad56b
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: amd: propagate amd_init_sdw_manager() error on resume
>
> This commit checks the return value of amd_init_sdw_manager() in
> amd_resume_runtime() and returns early on failure instead of proceeding to
> enable interrupts and the manager.
>
>> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
>> index f2f5eb440c0d0..4cba7a27585ed 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
>> @@ -1616,7 +1616,9 @@ static int __maybe_unused amd_resume_runtime(struct device *dev)
>>   		ret = amd_sdw_clk_init_ctrl(amd_manager);
>>   		if (ret)
>>   			return ret;
>> -		amd_init_sdw_manager(amd_manager);
>> +		ret = amd_init_sdw_manager(amd_manager);
>> +		if (ret)
>> +			return ret;
> [Severity: Medium]
> Does this early return leave ACP_SW_EN enabled, bus reset asserted, and the
> pads actively driven when amd_init_sdw_manager() times out?
Marked as False Positive.

A timeout in amd_init_sdw_manager() reflects a hardware failure.
The hardware state at that point is determined by the hardware
itself; altering it further from the driver error path is not
appropriate. The error is returned to the caller as-is and the
hardware is left in the state the hardware put it in.
>
> Earlier in AMD_SDW_POWER_OFF_MODE resume, amd_sdw_pad_ctrl() or
> amd_sdw_oe_ctrl() enables the pads.  amd_init_sdw_manager() then enables
> ACP_SW_EN before requesting a bus reset, so a timeout on
> ACP_SW_BUS_RESET_CTRL returns -ETIMEDOUT with both still active.
>
> Unlike startup failures, runtime resume has no caller-side teardown, so the
> hardware stays enabled and in reset while the PM core keeps the device
> suspended in D3.  Clearing reset, disabling ACP_SW_EN, and unwinding the pads
> before returning would leave the manager in a clean suspended state.
>

