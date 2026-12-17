Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519001;
	b=KvEr3DSTRQE9uCWtsOwTp/aR5cG2DOx4Plp+6VmdapQaXuUHu/x/kpTSba4bExUi3aoO
	 5OvLlEVRx4sKeNDIOqJPi4SH5i8CvhRNEnIYrkgfY+1Vk5Qto31XvVITxV1f7U/kZ0mMz
	 5fk0eETvAlD0rusC0GkOxjJ8aG+6nbtm2n91IUGXgx5smx608N3OEFvk/W6jqg01yVEu7
	 GueyYbUQpgOyu+aekqty0GdohzbBoko4EkrLvF9ESzycyd2a7+Fd096wAxPT9CzrRnXBN
	 6YtvqenHUnrspAWR7I/3IG0RV/F0nPy80kvZlnX9qtk7AuefeZT0pByLQKvIJjf6xIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519001;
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
	bh=aQUtRvQFrb/hI3wjx7woFGcqWcvbYLBuaPuG9kK+3rI=;
	b=BOqwPkMwEDKtXPeyxRglmU/D3EuGx9lL+eiU1vjcItc+uZ5y2n1OX8jesOkwpPZvY1BB
	 f0hfJhm9W0FVDvdwo0F80qxCzUYt1/Xb2t4B9s3FqBCKDPt8inm6DpR96SB5JqI1kgxHJ
	 zfJbb7rYs67QipTH5v5rPrCr8SULnQRkQdjrs7L5pW0I+0JPt/kDnlPAdyZvx6Y286wRz
	 4Irr7xQPDX3lgQStaVR/FFPZdegNr/Ey7cMCmnAxCNvQQlV7E8a4oFc50bW9OZH/mTiCG
	 KfoDntn1DEjF3OhWNLgQrIZyKU8VmK5T6REX4iAFXm9S3xMDYtXZZKSguqIthmat1aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2436WDsK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.57
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010057.outbound.protection.outlook.com [52.101.61.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0DB606A323;
	Thu, 17 Dec 2026 14:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D0DB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2436WDsK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T66NY2JDyw6n585UMZMU3tXGsa24VB8OUd5ylpwNU84ih4eJM5+8ThnLoRbgt0c/s+0s1Mx+z41kAhw+X/nxoKNWlPXhPe+Z6NJO23J7IGv8XXu4iFJ2KrHcNKgGUnB43P99ltEGh4wEBFui8/iIC3YpRwx0W6/51oS23fql6HNi4H6OwlCD3NTCVjnC49TF3Y9R+T2k3j0NYITCo5WY0RKqkSklceWDapuagAlMfCsqcAAEJChanrNt2UMuZszvdYmS7kS+lY2PxvpwzcQBwCj8pyHuj2czNCdChNyWwjRpLJ6tWvN/ielXlJ6Un8nvcDS4v9hsJzeKRLxlvM3MHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aQUtRvQFrb/hI3wjx7woFGcqWcvbYLBuaPuG9kK+3rI=;
 b=bes9lpHo6guqP8d5z8CrzEXEH5WIGVaXugpeVvF8EFKD6LjQQbzyvGM3h5i3ZbXVeSiEC6/c9jhmeUKUD5xnrOL0jDxVzksW9dYw0wVDRk5TYIxS7A0/swBff4sUIuYF3xNLduonQu/4q+iuelsmnCUSK6VEqfh3j66jjcaElSlbvp65dNpm4c2tbcE4AAuRVXw1r1lrMbWd6uatXfbyPbZy/YICIkN91c92SggDZp+fqtkzX+8VTqsr362ohI6FchRfretpZjRSsQkwcuLHL516xY6/yoANcUKJOzBclCPJVbPcJ8UhXo1mXGNDK5KTQKOhw4/5SuOgeeUUoCeYSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aQUtRvQFrb/hI3wjx7woFGcqWcvbYLBuaPuG9kK+3rI=;
 b=2436WDsKMKmp7tkzkwtugi3mRl1aIQkaDXgQsaD4r6+5C+vRjKmCKa/JVycgPxu0oSG9FqBwZcwxipN6SlxkOiwouGzYz89+keUnVD29Ugp3h6Bf37UOu/52EXrCG95LxybTMSoR05ZPc66U8jGo4vxXuoGUmmWoe+wBBOR+tj0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by CH3PR12MB8971.namprd12.prod.outlook.com (2603:10b6:610:177::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 14:49:55 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 14:49:55 +0000
Message-ID: <42c6967a-afea-4a21-b718-4bc6722d0056@amd.com>
Date: Thu, 17 Dec 2026 20:18:21 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 10/11] soundwire: amd: add ACP7x generic bandwidth
 allocation support
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-11-Vijendar.Mukunda@amd.com>
 <691d1a3d-3fd4-40b8-b6ce-a76b45c2784e@linux.dev>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <691d1a3d-3fd4-40b8-b6ce-a76b45c2784e@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4P287CA0046.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:271::7) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|CH3PR12MB8971:EE_
X-MS-Office365-Filtering-Correlation-Id: 901fb70b-d49b-4afa-c397-08df5c4d0377
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|4143699003|22082099003|18002099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jtkGMtxpCZtntWb6cLkXdAVXK7fpinhN10vaqZzMDDuERj+pOV8swo2ZHzXNSv5S4FKlIk1R96c9X0o2BvmjsJPAPfc7hGoblh9vEeyBKUvdIyHgxzDLJeoWNIAjQ/iWPf2GqBWPIW3QysK/zV2lM3gN/96oTRtI3hDVYsgop/Myq8rWUfKNFHJb0py/4o7TyPTuL3gQ3xm+mOwOJTtGUq2POt8LI9QsPOpzvLt4FezYywPLmoDC7sgYT+6c0Jc0zPVoMTZgJrEltRKM4ljJUE2nr7LvqI5pp4yZ6rrkPVz1GbmYlXYELPaNPD5WhjMHDv8yJD+Y2WBA02KkPTsDrllxtDPkoltgt0gObmzxTlsdfYEblggFPOJToFckcwHFIfRtTOzdvf18h2MdsVtYsvwnQxpuufvploHfxw1m+xhSOCn5U643XK4MHx9l/AD8JKZGbhFXAZ37HdWU5TfAXj6wer59qbNOUmHCBMayaaNopwLVXOfkgJcRFbJRioin+9/nk38GTnfWu7I65CLSofL1IXPa3kuPix9+iSlu/5pgvOqdTvi8y8Jr+5QW6YDC0BRcQb7uTTxrJ9+i8jGFmHHh6kgCjO5XNlcJ76Ie7iPOak0cC/gDm0qzeSlb7sj0XgaS2qF9chM+NykvgdUWBdkmHmy7WclwhCjyyVojmPg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K0dHMi9NWm5ia3ZCRmViVDJETnYvTEZya3pkb0VoTG5rbFg0U2Z1U25tUDBP?=
 =?utf-8?B?eldSenZ3UW5TVG1sQVVwMWs2MVRERmszaFJNQ01RMVBHYUsxajRlc0RLalZr?=
 =?utf-8?B?MTlQK2lpYjc4V0JlNlNjS3lRM3hkUHhDVDFKakdHM3lqZWl3cC8rMkpWUDls?=
 =?utf-8?B?dTE3ZGtUUXN3OUEwMWRqMENyOU9KTFF5M2hHc3owN0laaGpZNDZPTHZjVHBU?=
 =?utf-8?B?SVJsb3N4L1gxZ3RKWC9WRWFkcElidUFQN2dQL1hzVVdCVzVnU3F0MjViK0NE?=
 =?utf-8?B?SnRJeGhpSjAvN1Z1UHNxM3ZPeVV6dUJBU3BKbUxVN3IycXJvOGxhckJHVWth?=
 =?utf-8?B?TlFaMWlHN3BwN2MzWXkyeVhPWTJJMXJVYkYvUEpTY1JwaEU4anlLNlZxdGhE?=
 =?utf-8?B?RVdtNEZEaWtaVnBXTk5sQWhJUFdDUDUyQktsVzFtc2hjcktTWkZ1cGEvZysr?=
 =?utf-8?B?Y0J2WGJXUU9Ja25HOGRta0xpcHVMYWphcCtld0FXQzVzcHdPTTBsQXh5R2pB?=
 =?utf-8?B?d1dzNEUyaWRpUmpNZ1V5ZDMwZWlVVXZrSjN5d3U0STdsZmVOc2k0Vi9HV0gx?=
 =?utf-8?B?QllCL2w2UVpSMVNFQXphOEpqRk53OC9waHlpdXZkcUhjRitUSUpiNzQ4QnZK?=
 =?utf-8?B?SERXVnJYbXVpS21yUHd6aE5QZlJ1YXVoSnhzaEVYNWJWRSt1b1N6Q0lLRGZU?=
 =?utf-8?B?U09tRmZGS0lGYmdJOFd2TU9obTJ2SHFtWGhpOU1keHU1UTNxdWZMeXhXVkd5?=
 =?utf-8?B?MkIrUld0Rk1sUXlXbTBaYldjL001Wi8wakVGMTBYdENlNXBMdWhTUFZiNTlJ?=
 =?utf-8?B?dk9OZXRwdC9qelcwUmsrTWJLYkNBMmxwOG9ENzc2cExOMlRFdU5YbmU2eWwy?=
 =?utf-8?B?QVNRSlR6RFdac20xS0t0VnllNkZEY0UrNnlkRUZhVWJPb051SlE2dUlrWDVw?=
 =?utf-8?B?cWxSYVRxTE9uNFptb0ptS0Yrd1lEbzJzMDJjTndlNm5aQVdORGFicER3Tlgw?=
 =?utf-8?B?cVdiblVVbGd5RWFjaWd4RGFWZzFIN25hWFBEUVNqS0RSQmkvOUFsRXFySTVZ?=
 =?utf-8?B?YjBRT2VPRVBySzFkMXJPOWpRUitHR0krSE9UYXZGZ3BaYXR2YjhraTJWRndh?=
 =?utf-8?B?Yzd1cWpHQ3F5aVVSZUpBSmlERTJzcjZqa3gxb2pWREtOOGlORVhTTlBCN1B5?=
 =?utf-8?B?WFl4NlNnbTdOUkp2K0hLTk9LR1hlZXhhYngwbVFCSi9WQ1JsdE5CM1ppUWpY?=
 =?utf-8?B?RXIxY1NpYTFNYzE5ajN1OFhjdy9DaTRaUGpCTXR4N05EZ09RL1dqSEx3UG0y?=
 =?utf-8?B?eVJVLzZDcWpKelJ4SWhOSEF0Qys5elIrZFhXdk8xTVM4VUlrMHBjTEhKV2ZC?=
 =?utf-8?B?TW9ZOEsxajZSQ1lETk1vSkZvak4vM0MxS3Q3N0xMMGZNaGlrOWw0dHRmSkl0?=
 =?utf-8?B?akRneXV1Vnd2eUN3bmpDUUhaNllWejBPSzN3ZmNoVVI1MWZXakw1RHVaZHp0?=
 =?utf-8?B?eXZRMXJIVk9hcHNnNGs4WUxiQnFORUhVZGVMUktQRlA2TjZmbzB0VFkwMitm?=
 =?utf-8?B?S2J0ZnBwUEExOHkraHI4T0FRNlBpODU4eXF5aGVCUFN1Y2QxTjJkYkU2Qncv?=
 =?utf-8?B?bGhnTUVlRmtoT1RJWm4xVGNwUy9lTG1sMjRVSi95YUs1dDZqUm5GZ0lyRTYv?=
 =?utf-8?B?Y1RhQ0hRbXZNWVE0djVGSlMxUjhFelc5UVVIY1kvNlFubHBZUyt2aDZ1YVEz?=
 =?utf-8?B?UWcvbms1RW0rM0NTekVjb20xSEUvUWFkUUxUOFZHdjR0SU5aQXhXdDZJMU00?=
 =?utf-8?B?UjBuT2ppUmxoclNrNTlQOWJUOGlOaXkwc3FLbVlaWDRhTDk0bmVSa1NrODYx?=
 =?utf-8?B?NGpzbWJhK0p1L0xaZzZBczRnM1BiaVZWNlZQMEprQ0JoOGNnbVNrT3N4M203?=
 =?utf-8?B?MTNadjNpejN2UkU1RzBqcnFSOURPd2k4cllaSGlZWkU4SC82LzNzSG4yNHVN?=
 =?utf-8?B?TlVIVjVrdWtra3IzcXlsM0NxU0RiRVhMTHNvU2FwYlI5T3ZDdkgrb2N1SkxM?=
 =?utf-8?B?YjQrdUlaZkRWTWhjbVM2SXpyZXNOenV2YVJCdlFXL3V1SmpXaEV1OFNybzU0?=
 =?utf-8?B?ZXIzUlhwKzVJeG5KM3FFTmt6NWVNSERURzJzTDBSaVhOOURsTS9EWnVTbFhO?=
 =?utf-8?B?US9HS1dRM3VycXVjZDZwUGViYnlFdCt4emRHMU5ON3BaWG9EVldzTEwvWFhO?=
 =?utf-8?B?ZWRtMVpSU3Q0dWFvWjkxZExKNWpEN0FiRHNkNXRSeE1VZGxsazJhdXo5ajBl?=
 =?utf-8?B?c29kSlkxYlNsYmJlbkxRZkY5aG9uaEx6c0g3VHRsV3BaWjlQNVV0dz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 901fb70b-d49b-4afa-c397-08df5c4d0377
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:49:55.4168
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 88dq5pvySX1OYRblsuGe6c2VouO3z8EANQWjOYOXF7iuf7U7EhriPtLZwfSFlu+0lUTfrAI6DFyOrKwV3VJjlw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8971



On 12/17/26 20:11, Pierre-Louis Bossart wrote:
>> +		if (mstr_prop->dynamic_frame) {
>> +			switch (curr_dr_freq) {
>> +			case 24000000:
>> +				default_row = 50;
>> +				default_col = 10;
>> +				break;
>> +			case 12000000:
>> +				default_row = 125;
>> +				default_col = 2;
>> +				break;
> dynamic clock changes with a 12MHz base is interesting... I think
> there's been a consensus for a very long time that 12MHz implied lots of
> inefficiencies in the bandwidth allocation...to add clock changes is
> pushing it...
>
>> +			case 24576000:
>> +				default_row = 64;
>> +				default_col = 8;
>> +				break;
>> +			case 12288000:
>> +				default_row = 64;
>> +				default_col = 4;
>> +				break;
>> +			case 6144000:
>> +				default_row = 64;
>> +				default_col = 2;
>> +				break;
> no 9.6MHz?
The 9.6 MHz SoundWire bus clock frequency is not supported on 
current-generation AMD ACP variants.
>
>> +			default:
>> +				dev_dbg(bus->dev, "unsupported clock frequency %u, skipping\n",
>> +					curr_dr_freq);
>> +				continue;
>> +			}
>> +		} else {
>> +			/* Static frame row and column are provided as a pair by ACPI. */
>> +			default_row = mstr_prop->default_row;
>> +			default_col = mstr_prop->default_col;
>> +		}

