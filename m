Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797522217;
	b=Bv7WFUd6Lx89zJBDp5F+VgjW+8zry7SbAjprdo0lM8fXfBivZfYwrA34Tl8D43fTL7rv
	 0GpJkZo1eWX4g2hd2rfePCywLf2oWLtp9tsYq/riMBOrKynP0r+xzPWh7+qvpGi/z7kbr
	 OMgJY7GCZStuNzB1f39WUSfkTNCmiUk08S+jGUfSvSSHVgjLfCDL8sEhkzJR2BCWp4S6m
	 gQrAQQnMl2mMi3QfoCIkstYMzJPheraHgbIPOpkomBh+Itn1zvqyLIckoQ40Pcgtek6I1
	 Sl/vgpbFfnr21eU6nQKECe4guqePG3IJVLvdS/Tda0kqMx90jjOYZch/hjhcybaP7gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522217;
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
	bh=EUeLKAIpfcfEm6OI8gzBsXcVptDvneykeI+09pHLdqA=;
	b=GOBBwqn9Pig/RvIQlKMOcRze/Bna3NNfjxS2Pagv2+IZqkMWjp4bm56AjU/Uownhx34z
	 TSQxM5TPlHrlQrErZwaxcLRGxF7bTtAnFnsGN/vpvTVSjUL1wI85hIxbCBFfhzG/k88EN
	 GgbVIsPpJIkywSsI5AUOJLfrNdBXanHJPF+I23ijN9/nJAHnlYIn4dzCWRtftZ7pOFxSd
	 AwqZPalgLWKEYKTHuk6+NkcaTjcPxfyPbOkJZiNPlFF2Y/H7/Bi0vHuyFFOHzf2IMfDYu
	 bmBiGbe4t7IV6XmXZahjgsflzZtlDKzvtgy0/2fI40vdwBhC4+GeC2W4uXgSlMsEIYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OgbdrwFc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.15
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010015.outbound.protection.outlook.com [52.101.201.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B10E606A31D;
	Thu, 17 Dec 2026 15:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B10E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OgbdrwFc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R1lFDqwyV7Ivkk6GIN7gy3yoFSd3ffLA6+p7ApqrakcY9n2mg6Tm7dM9Y9xd4wCeymhdi/dMtJpExtIayBWanDDEuk+pzCpDv0lVRfZHNYFcE9jXZgG9r83j7dRQxVViFc09PT6b9pMA2joPCitR2elWfwQBCpNUNvo6AxNAYl7h9hG7yzovE5xieygpNi0ocwora+5gfOQlbuQN2WkbhAUueqqx3KvHT8OGHh39mUAj1M3wShwnRXHWwvtbVwbpHfuuannD4HlaCBATjAPDbINzBADPmVG9ZPTHyQ9YAUdwSu3Pl/KAd60WMXm3YfAYgPFO1J2hWs9JeZTfAPQVVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EUeLKAIpfcfEm6OI8gzBsXcVptDvneykeI+09pHLdqA=;
 b=Y4c5kcWw0SOhgdNghlynFhkAYeJHr1Uzs92H7RkL2B/s6uQJgArywzdBhKoON9YTb0190kL2WDjLTgUYpti38VidGRU7iiSN0NUp+YORf/pQ3WkNQWIYm2ooEKS+j57T4ElPpgPel44Ij5HKQbomR2iTS/0Wy8S2jWX/39gQv7YtKoxxKvPbDbYaNmFjGS/EVWQ3gys4d+poBqTCkpHxHtbVp0CFAypx0gxhr7QkJA+3iN2nUS3QaRNp2j+hX/TETT1PHmfJLLSVwcxct7SRSjcyr1G1RxAdoWJxD9HgZL1K7hj3dmy8glc9uAFsdT1MIt57+dGDHWWAS16DN6Ev7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EUeLKAIpfcfEm6OI8gzBsXcVptDvneykeI+09pHLdqA=;
 b=OgbdrwFcBD3CN7zziLcjr3MW0EZJ/nMlv5eU6461tMptrCbQxX6y8ggiCKA2BrISii6LpFN/haAxCFmfar0w6ZU2YpYIVE9bRmgNM4Ba+37+oKlgvqVaK+goeadfYShkowtWxDrJgMvy7/XGpzHvbET4ESbBE9DMrxbSbDuHQp0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by PH0PR12MB5608.namprd12.prod.outlook.com (2603:10b6:510:143::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 15:43:33 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 15:43:33 +0000
Message-ID: <e367333e-0ba3-430d-bf5c-4147bc65ea56@amd.com>
Date: Thu, 17 Dec 2026 21:11:58 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 00/11] soundwire: amd: introduce hw_ops dispatch and
 split driver into revision-specific files
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111137.3576904-1-Vijendar.Mukunda@amd.com>
 <c6e77643-5494-4498-8078-b358661bb93d@linux.dev>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <c6e77643-5494-4498-8078-b358661bb93d@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN2PR01CA0104.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:27::19) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|PH0PR12MB5608:EE_
X-MS-Office365-Filtering-Correlation-Id: 229385c2-aa02-460b-159f-08df5c548182
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|56012099006|6133799003|4143699003|22082099003|18002099003|261102124527099003|261021121427099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261022115727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Bd+LCo4WCL1rZ7BjIsKdV+fB000LNbn0Fx5q0C6lCGR5YdWTkmpUwGkwUKTiDCatvjKWn9H+KQ6V+1eiPcWYhgf+9YSF0SiNG+TWTgXhWHwjvqqtsj5sjMZfeeH06mJGIpUpxUh0S/MsMGJf4HmWNgylBWph5gm+pxeqA5xyhKQOpOo7Y6t49TyT5gVPImVpbVYbX+X/0iil1fMcN09Y7teUTsvVptt0KFkByshSQQDjyMBtTavSANHui+CzLSSg2Cs5a94UHUp2ZRiOJ6Dfq87IQY1h7d3l6iLutFhH5X0EiTbj5y5ZG8x95Z4R38Knv0CYugCdPO7lEPNal44TczWt8GrhckZWYFJtdGrccFYmoM85A11wMAJ5U3AM4H8RA1VnRlFKydlOSipS5cCMieOvVaQuZ91Ws62I0KahzLyTgweCK3CGgjpOFSS1M/A8XQ6luo2h8IiLs7WSNGI2YIcE0fsW+ivG/oTJ+KTozXokTzJ2Ic8SlGhsay1jMEtR28BmT+j95bDvgbuqqZ6b+slBVx4hlMo0zzO57pzv2orbhiB/FBYAfbfUPYHTvjEYQ987CM/ywDkpvbUCjtytHgVdUcCBpqqdrTDu+yPWLlQKb0Zfso74TZz91lMINiWd4vAH4Q6/wq5kVLdLo336wezGyN+wpM16fU5lwYM8e1o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(4143699003)(22082099003)(18002099003)(261102124527099003)(261021121427099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261022115727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K0tNcm9IYjRXTktOdzBuMWZLa3lsNmd0V29OZHVyN1V2d2lhcG9GclA4NDE2?=
 =?utf-8?B?S1Z3b0Z4by9DdC92YjllRWhITUxLL0FpUCswYzluWU5keGw0OGlaWFNGbkNi?=
 =?utf-8?B?ZGxnakVsS09TVTNGcVdXdTVqbSt3TGZmRi9MRXowR2ViRkw3THlzSlpPQm1H?=
 =?utf-8?B?UjV0UDRmdkFMek9lUGhGMlhuQXp3M1cyc0cybXlsRFJyQmZ5ZWlLOVBrMkpu?=
 =?utf-8?B?eWZkZFdnajJaNnRUcTNLUy9DR2U2NnJDS3B1cGdDOFgvVVorUjlYVFF5WWs3?=
 =?utf-8?B?SGU2RUFXWkNqYW1JeEswbWxoZWFEeXFtRFI0VTVPRENEdjI4ZDh0SitHOC9P?=
 =?utf-8?B?T0VQeS9vOGxSMVVobkN4QmVPRUI0eTdwa0tLd3hxWXZpa3NrWjYyZXplT1dL?=
 =?utf-8?B?bFJYUWV2QVZuNDVsQmZubGh0dElNYnNuMy90WHJnNHpvK0Q2NGd3bXBnaDZi?=
 =?utf-8?B?NEZkdERaZzc0VkxyZmJicklOTnJwYlhuWFdibWRJQkVGTnJySFNBRVdkUllY?=
 =?utf-8?B?eHI2TXU0SytpOEE3Q3o2cVduYzVIN3lHZ0hTV09jbEduMjAralZvY0cxZU9w?=
 =?utf-8?B?Q0xzN3FwNlVMR2Y2aW5pS244STZUNmJhK0pUUHFETThJYzN2YW9ZZzFiUG43?=
 =?utf-8?B?NlpuWDUxSjNlTVJRZUhpa3NCVE5KOGgrWlZ1ekFjMmplRTA2L0ZQNGhqUWcx?=
 =?utf-8?B?WlNHVTBKU0tUaHovc0JCOEkvL1RRUkdyazI0NVFmSjBLc3lLdUhOaEo4Si9T?=
 =?utf-8?B?Wjg3SHRhNGNIamR0aGJBaG5hajg0NExHNjJhZkVTTlU0dENrOXd2R0NNOU8r?=
 =?utf-8?B?OFRXQmJyU1R5aTl2eEdUVW1Cc3RHZ0dPWUZLRWgzb0hPekU5cWR3MjBVR3dD?=
 =?utf-8?B?c3ZZTzdHTHUySTFsaXdhQWQwdU9IYnN0WDhMdlFDUlNVMmI4SGMrQ3F4aGl4?=
 =?utf-8?B?NGRheDBzVUxoK1Z6YjdKQytKdi90eU9UVDR4NzMwV2ZEOXJiQVM1UTJKOFdm?=
 =?utf-8?B?aFJmNGZaU0hlcWUxOU5ZaERVMkV5K1gzM0FGN0llZi9aN2Q1a3VJdEc3clBl?=
 =?utf-8?B?YnFwRi9tS1Y3NFNWSzlhUVBmQ3FDdm1BdjRRWm13YnErMDFxMEdGdGlhY1Nz?=
 =?utf-8?B?ZzZYQXh5Z0dwT0hBbHNMa1VuTkZncEZrck5KVVkvWXpaL25jVXRUVVA5VmZC?=
 =?utf-8?B?dUF1RmpXS3hJbDQxR0p2KzZybGVTK1ZUaE1CVk11emZ5WG0xUHFsNm0yUjdO?=
 =?utf-8?B?UWVZRys5M2pYZ0FIVlM1SnVyYllVanVFV3hVa1lJNDU2Nnc2SHRYK3k2ZTVV?=
 =?utf-8?B?amEyOG5VOWxxYjNnQlhFYjRhT0d4U2RmWTZjcC9hTXdpSjMveTRBc3dBb0RP?=
 =?utf-8?B?ektReGdUbmhrR09COW1KYWlibVFtQWdodThieG4ycHV2ZnJjaWdWR05vQkp0?=
 =?utf-8?B?cE9vTENXTGp6UkNwRldQaVNsZ0ZzUDlqU0hIOS9HYjlPbk9UREdlUkhxNFhR?=
 =?utf-8?B?aHpjMy9ONXdYWDR3anp6VmdqWGNYUElqOE4rN3lmczV4NWRnOEViL0ZOcUV4?=
 =?utf-8?B?V05DUm5rdEJYMy9URlFzYnZCOVJYTHdaVVpGSjNySW1RMkxoWFpFWFBBOEp1?=
 =?utf-8?B?RXB6QzgyUXRob2RoLzJiU1U1Z2lVdzdHY3BIMkhRQTlyUjBSY1A0SERGSHJi?=
 =?utf-8?B?QmJvRzhrL1ZRZEZpVWdFSXRTajdySmt6OGlJaGF1bHBrdGdqNTY1WGF1Y1pV?=
 =?utf-8?B?UmlNNUhuanR5MERjdXRyYlpiMVFHNWpJLzdsVGNuOGREVDFnUTd2Q0NKOGdx?=
 =?utf-8?B?MDc5Q1AwZ0p1U2VpcXd4WXA3VTNvUU5hdDVOREordUNNRmJsQUlTNEdUTEo2?=
 =?utf-8?B?THpQcExJZHpBOG96Vm04VWRmZnhlOUxmUmFoanpRemVFVWJUeVJrQ2hKMVg0?=
 =?utf-8?B?RDdCbzVJT0taclYzWWJUQ1Y0eFhEM0VUQm1LT0RHQUNMVUcrWDFmKzFmeGs2?=
 =?utf-8?B?Wi9uOTJrM2xCQjBpc3VCc1piRFIwajl3QUNQOGZqRjlCZkg5YmFLandiM1N2?=
 =?utf-8?B?ZXNMcnNVaDhlYnhJbDQ1K0FuRlRwUnR4Mkp4dmFJL0xGdXJtcUFsYk1HTkJw?=
 =?utf-8?B?MW90MXdtMVVybFIzdzVFYWRBOWQ3aHFVbFpnSEhoZkRKU3hBdlplczV0KzVT?=
 =?utf-8?B?Z1lyWEt4UUtHTTRXSTNmZmQ0L3NTRHord0pOY1RLNHFrN0gvUEdoOEdPVE80?=
 =?utf-8?B?K1JUMW14bkk1eURKakY5VVVtaE4rRUFsUHpKZHJoS2Z4ams0c3ZQU1ZaS1pN?=
 =?utf-8?B?RWJpNlFZQWJwWVFYZnM3cTBNUC96UjVmMGRhYTNKdi9jTG5MRXd1UT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 229385c2-aa02-460b-159f-08df5c548182
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:43:33.4453
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d6eadOim+lQ0xLmqj0Rkh2g/KiYQ/PKM/J7Yeq4XrmRwbd0DQ5rS2ZGvrGMJMe25DTOXZNVBsX2Kna/vA53GIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB5608



On 12/17/26 20:15, Pierre-Louis Bossart wrote:
> On 12/17/26 12:10, Vijendar Mukunda wrote:
>> This series refactors the AMD SoundWire manager driver to replace
>> direct calls to ACP6.3-specific hardware functions with a
>> function-pointer dispatch table (struct amd_sdw_hw_ops). The goal is
>> to make adding support for new ACP revisions a matter of registering a
>> revision-specific ops table rather than scattering switch/case
>> statements across the driver.
>>
>> The series also consolidates probe-time revision-specific assignments
>> into explicit switch blocks, replaces fixed-size arrays in
>> sdw_amd_ctx with dynamically-allocated ones sized from the ACP
>> revision, and cleans up a few stale symbols and redundant
>> initialisations.
>>
>> Background:
>>
>> The AMD SoundWire IP block was introduced on ACP6.3 and is shared
>> by ACP7.0, ACP7.1 and ACP7.2 with minor register-level differences.
>> The driver previously used a flat, hardcoded naming scheme
>> (amd_sdw_*) with no mechanism to swap hardware implementations per
>> revision. The amd_acp63_* prefix and the hw_ops dispatch table
>> introduced here make the per-revision nature explicit and provide a
>> clean extension point for future platforms.
> I initially did a high-level read-through, no obvious issues or objections.
>
> But then looking at the follow-up series which adds support for newer
> hardware, it looks like the hw_ops aren't quite right - the common parts
> still have switches to select a different behavior depending on the
> hardware version. I would have expected the hw_ops to select the
> behavior automagically without explicit branches in common code?
The remaining switches in common code are intentional and kept there
to avoid redundant code duplication across revisions.

The design draws a boundary between two categories. Operations that
differ completely across revisions — init, enable/disable, interrupt
handling, PM suspend/resume, and IRQ thread paths — are fully
isolated behind hw_ops function pointers; adding a new revision
requires only a new ops table with no changes to common code.

Functions where the bulk of the logic is shared and only a minor
step differs per revision — register_dais() and amd_sdw_clock_stop()
— retain an explicit switch for that step. Moving these into hw_ops
would require a nearly identical implementation registered by every
revision, trading one switch/case line for duplicated function
bodies. The common path stays in one place rather than being
scattered across per-revision files.

When the follow-up series adds a new revision it extends the same
switches, which is the intended extension point for genuinely shared
functions with minor per-revision tweaks.

