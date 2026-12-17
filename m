Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797509396;
	b=N9SP1wrfN8FJIPIm8ZBGi8OZ965TTl+34jL6VL3w3iKcnWPKUCNszWs2UYsyzVpVk/aL
	 T6lkMBNYgZmwe39kEgOMmuQ374D0sZtTlOiIEqw7lFt8Pdupljd2aXxCcemiYfD6x2OIa
	 OEFajefpn05M/SIw+9oEsdy5LCSogTS1wQz7WqKrpMUj6yfv3vLKr8J0hNTsYJ3ChU9JD
	 5pI/TFM3A5Lp/tBpw83GUB6qXxOM7uINw2s7r4q/0JhMNi/9ado1FK6L90tqOhe2gTYo2
	 WKlifhGeZkDIwuJJ61KmufF4wxw8ODZR4QBB+4AI5+X993wM4a6HvVXyb2PXX31GmRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509396;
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
	bh=dzWXH+iRTZohgWdTedyemF8ZLvRos/4pr3YzLFRDRW0=;
	b=Yiy1ulNygs3QiyM5uiEu0dxk12fxKIm5hX+dWm6Fk4SVQN2vbSoufx7dXXiTeDs3S0Po
	 apKpi14DRh3LIrbMuMi8HThYkUz3AF7Jf3X7MRPgx9qZEuPsege343eYxf5OqdFu8Y4sy
	 jenKWH/Of8xT7OY4UCO014tp3xVYYYFe9VeeJtqxMXLamAL00OE7a/65rJMjNc5W/BhBO
	 cIYDHoZsmtD63/LeF7nV6Bcf/TSqlffApoiO4F4Qq0LE79ux5p+n5Xdit1aAwSeAfY0Mm
	 qR+wdmZUB6ql61nv49OZlahIMKYEc52bbd1rAp4bdz9ynsv2JofZRY5yYa6hpJewhHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zE31Woq4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.15
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012015.outbound.protection.outlook.com [40.93.195.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B31606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 12:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zE31Woq4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UxTFkQHvk/25e4gGAEu0r2f8Tl+RaAm0cY4DQuKaQbkEcsQwThV3N7CvxCxMrsHwJ5iG/HYsF3aGw1Hfi7X82f23KBOWhkZLPc4whJb0ZSzmisbZckuujdyYBNl7bbyuEx2X1W87kiMtkFppC2i8JaB2CbTde5NHIpNxROtG1S5c2Y+CIY1Cfmt/LT/gG6sTPVKMTD8Zw42RTgV2SE4qtxlr6imAOGcOuYtk+FsoWJYebWjMKzRdjw0URxjhyHrLVrc0dDiCaO4Y2T97TLjMdHR8k0fWa/hW/wGyOnA5DxEBuqAOM4q6aDlULkEwa4sYU2+MLB6z16vhEwe8Zq4GCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dzWXH+iRTZohgWdTedyemF8ZLvRos/4pr3YzLFRDRW0=;
 b=mP1XuvJ46VQSagIB0vKnQdPZCSetyCuBnXXH1A9R7wA7TtAp+kTJF8EGfNXA5I4MX23fdJzeC6lkF4FCEBSG+wzW0PTl0jCbVD7LV/DuB3Anf3o+pT1pky0Godoz07HpkpVpFsYy2iCIwgeRS/i7gF2SoGNkq3vSYzfYWfUw9V54NMVQ4jdqwFeNTuk5B62+kO40lZsv6+18hgmZH4WEFDy7Qidhua2m8FhkaszS2xMdArzuCvqrJ343aju2qqMw8sNePLfuy1mGdANG/noT1A1yPs+wCULKVoflWPxZwUIQoKUVgTr8tX5/FXGD5vEFtCIwb6nTqBvvk2gJrN5Hkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dzWXH+iRTZohgWdTedyemF8ZLvRos/4pr3YzLFRDRW0=;
 b=zE31Woq46pcVHipqfSP8OnvVlZLj7vYmRlqEucDdCDmBlkwWHyRu0mQ23KIcRJ6b18Gphgw8HSMkmdv4M/916FuehmCdiAoSQoBjw21hzzzZV0TVrgxADRtZdP2jLSK55rHbndngJ2dWDHvdC35B2275TDNNNxQGLlqKzgYAub0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by DS0PR12MB7945.namprd12.prod.outlook.com (2603:10b6:8:153::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 17 Dec
 2026 12:09:53 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 12:09:52 +0000
Message-ID: <9986331b-3248-4222-84be-8473687aa0c3@amd.com>
Date: Thu, 17 Dec 2026 17:38:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 03/23] soundwire: amd: add pad ctrl helpers for D0/D3
 PM transitions
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-4-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275123@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275123@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0244.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ae::10) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|DS0PR12MB7945:EE_
X-MS-Office365-Filtering-Correlation-Id: 802e212a-d9a7-4a76-92dc-08df5c36a7d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|56012099006|4143699003|11063799006|261009223027099003|22082099003|18002099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zm9AUDomDHQ0Z5g0vsfypPMpp0OhyoLiVEjDk06P5GgMJGE+rnrDC+Ios2giT2uXfT/RUmb+pjgRBKSJs5c598MtAaUr+yPFd+8ZR/rJAS3bVFQMe0g+HFpFqhCuGklxt8emrst5iWJJtirBrrn4knwtpShpKk3oBPd/Sw5QpML4wqtbEHSpXRvJThBzqbeOEcrQ4ZbxvMBCLDckrX/mlujjyL40+KDSmy7P0WW1fYh5Lmhf1TQUcXnr5xtpWpvsswKlBJ19m1dW6uZYFLcv7kPt3EvgmXnFnDFlEWOjlUDC4HtlmoDY/n6UPoRKe7daGOrHbgR+bUdJ7OxAva9kM6DT3IZpwvL0AEQVES2aYxYYpP75d5E44VN3HsDx0wqPUmGZfKdwF1e0z8Gq1+KMtJagGrdA1YAZ3A3zCwhAx53UCXf8b6f286FWBFZC/FbHOOmtfDqxcwqai2h0zKjIabJM+XeYn54cf+Hd+5nEo2PXT4jqG2+v5bNr0LCT2CNuAw+bMg7bEUDj51ze5dAxj0T/my05A2pkkpsDTz1Bw1gLgZtEO1UQwyIEHV+/Fuevt6j6xeZtqoJ3t2xuK6rurSPsSFpwqGzAWbKsC6HwAP+E7dWXM1edigOvBdXCxDDZgf3F0yrJXXM7CmohfKrPhGqURBL4x5fcEilmaiSkvnI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(56012099006)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SXZ6WUQ4Y21QUzdCNDdka0dBVm40dWM0VGRWS0xtRi9uUkJsdWUrb0ZLbVhN?=
 =?utf-8?B?SnhHR2NqNllMVTdRK1I3TGFmNjI1eDdFWDByQ1ExU3kyN096Y2d2RS9CaSt4?=
 =?utf-8?B?MWxadks2dmdmUDd5OWtrdllEbU5HS3c4UVhwcWNPZ3Qwc0dvYThGMjJ6OTVw?=
 =?utf-8?B?VjlUMmV2SUliak4xSGJ0NXpBVFl5UUVWQ2VkSy9wNUtKRUtUVTl1ZnNCSEg1?=
 =?utf-8?B?Z3YybEh3d1JZUXFGMzNVdnhGT2ZKSk1jblFiSjVadjFmdVlsaDRUd3lVNElh?=
 =?utf-8?B?N3g5QWpSNTF2bEd3MldGaUN2WUQ1ZmMvT0o1dnN2QXRuN0xjQi96ak9CL3Zs?=
 =?utf-8?B?VHcwQXd4bkpLRXJtN0xFYnc5MSt4L21MYklRQ2krTzRyVGRySi9HQkR2anVS?=
 =?utf-8?B?dS9GL0dWazJzWmtKWFh1QmMrZXoyVlpHellwa29iUFo5cWpUdTRXY2RVTEcr?=
 =?utf-8?B?TFA3K0wvekcvcGFFQlJKWlVWOTdoOXMyYUdrdHhadWdQWngxWEc3QVNKbEsw?=
 =?utf-8?B?M2lZbEt1SkJRY3FoempvWnNlWnAyMUhYSW1Jb0RMNUh5YzllaFFKeDFWNnNI?=
 =?utf-8?B?SkIzWkZlR0k5M3oyTDZTdXluWTJMaENiaWlZVEpyTjNpMU1pSk1ScXJHSHNj?=
 =?utf-8?B?UHBWdzFZQ1NWTWd5WTk3KzdUOHdOOVVFZjlEa00rOTFFdTNRUmxxYzJ6bGdN?=
 =?utf-8?B?RWtTVW1QMmlYemtxOHpJWWI1OWZFRXBNUkliSlBwRnFZYzZxUTZWclU5czJh?=
 =?utf-8?B?ai9FMTdnaG5EbHJVMkhPMkR3K0FsbTR3RExuTXF6SUhRRUg3ei9tempvNmZC?=
 =?utf-8?B?QUlVMkVGMFpFRTduUnlCaTJ6S0pqVnJzUld1MXlLZ2ZzRzdQMHczTXpSTmt4?=
 =?utf-8?B?Z0lnQWQ5RitxbVk5dWNpaDlMSm1paHNNSm4wWG9zd2JqdmhyenFVSHhDKzNw?=
 =?utf-8?B?VU5ZL1lHbnAydnpjWmVCNW9zVlF6aFV5dkNHVDJxK09welUxWktETW9RT0FQ?=
 =?utf-8?B?SnRDTHQrbW1sQkNhY28xZUY5YU1tbHBvTnl5ZzhROTBuVEhtMGVRUG9kNFhj?=
 =?utf-8?B?NzVMTTFPZXF5MnRJNURTRFZOc2FNWGNFUXowTVlPVHlBUTgwdlFHQ1BmWG5I?=
 =?utf-8?B?emF4T2ZBUzE2dy81YU00cmxIYmo0S1F4OXM3T2RtcHpDK3JuWmQ4ZVdzRVdt?=
 =?utf-8?B?aXNZUk5hcnNlbkg4aUJCWnFpellLOW5kelorb09HSzFJQ1Q0Y1UrMURwa2dt?=
 =?utf-8?B?OVY4bWtjL3RaUmNMc1BYcWNZQ1VoYm1XSEVncnVJT1FYbi9FVlpQZ2JzaFM0?=
 =?utf-8?B?SlcvZnNHdi80M0dQOUFrdFhnWUIxdlhraU5jSkhVOTNJc2N4ZEZUdXNYdHYw?=
 =?utf-8?B?YVo5Q05WR1F0aTNvK3h6NDUxOGY1NUp1MmdaT0hWZGZRTDlSMVc0bmpzT0VR?=
 =?utf-8?B?ZW1BTGt0WWkvKy8vMk1QenBFVTZNa29oZ1pLZm80STdVT0pvT0Q0Uk0rTStn?=
 =?utf-8?B?cXhWQzArNkVtSnVRQWFJZ2RHZUpEV0xBUmFGbndtSGxtMlk5ZEw2MGoxVjg0?=
 =?utf-8?B?bG8yYm5MQThiS2tPa2ZpcnorOXhSM3NvQnNsSHNLVGZVaGMzQWo2dzVYUFNK?=
 =?utf-8?B?anpQRXQ2enI5aS9lK0NDd2Z2UUxQWWU3bEgrOHdnMUNKMFlFV3Y1UjZBYUtN?=
 =?utf-8?B?bUtOTi9xbFFMU3NQaUcrUHpJbXg0elhxUlhwQlYwdnBkVnBJOVdzS2J3bXNB?=
 =?utf-8?B?THJLUEZaTWFyWXlMZDlybXpkQ1p2SlpUTmRKRUJkbUdQUDBzVk5mU2VwNTlv?=
 =?utf-8?B?bjNvMEV2aGlxVktONUxGQmJxTGhEaVl5M2RwKzVtcDdLdGFGR1k3TGdyRGla?=
 =?utf-8?B?bzQzUTYrb0hCTVd0Si9oVmdOMG95K2xrKzVZQlVVMENnOVNSYXBoT3hPSzhN?=
 =?utf-8?B?TTdIcURVNGhLbnJvNUtQK096SWpBL3BsT3pMRUswT3ZHd3d4cnZLWk5ybmdp?=
 =?utf-8?B?ZU9wbmF1R1FaUm9tWEh4UHIyLytvM01Ha3R0dk53UEY4MkF1VExtNEFCK1J1?=
 =?utf-8?B?UVpWQU9XUjA0SGJZK3I5WTQ3bENXakt2SnF6aERwVXZIYkE2VTUyV2hFSUlT?=
 =?utf-8?B?RXJ1N2RvdXR1c2lWQmtDQk05U2VxNmp4c2NaRXBFU3QvMkxpNitMMG0zQUdN?=
 =?utf-8?B?UFh0TS9aYVlFN0ZaVGZFL29aZFF2TzdPUGFObE45ODhLNjdjN24vMlF6OU5X?=
 =?utf-8?B?Nmd6NG5Wa1Bha0NoNlRidVJMZU5EbHB6TEJrVk5SM1ZFQlJobi81WGIzbGgy?=
 =?utf-8?B?N1Vtem9HcUU0L3l0TUE1S0VESEszQmd2TFZiUWtYb1ZuL2FPK0ZFQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 802e212a-d9a7-4a76-92dc-08df5c36a7d5
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:09:52.7673
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oeZTO9qbiVNYK9Q+NgwtQpxensS4RH91ZVwwd/AcXSvYZvH1K6RVhHrHD4DgAOPj0I5tL8lyrbUnf5mvh6HfEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7945



On 12/17/26 16:50, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] soundwire: amd: missing pad rollback on error in
>    amd_resume_runtime()
> --
>
> commit 59f760a97660ab8573a9e97940326102a9cac0bc
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: amd: add pad ctrl helpers for D0/D3 PM transitions
>
> This commit adds pad control helpers (amd_sdw_pad_ctrl() and
> amd_sdw_oe_ctrl()) for ACP 7.0/7.1/7.2 platforms and wires them into
> amd_suspend(), amd_suspend_runtime(), and amd_resume_runtime() under
> AMD_SDW_POWER_OFF_MODE.
>
>> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
>> index c80efcadfc6c9..3350541ede7b6 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
> [ ... ]
>
>> @@ -1403,6 +1510,7 @@ static int __maybe_unused amd_resume_runtime(struct device *dev)
>>   				return ret;
>>   		}
>>   	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
>> +		amd_sdw_pad_ctrl(amd_manager, true);
>>   		writel(0x00, amd_manager->acp_mmio + ACP_SW_WAKE_EN(amd_manager->instance));
>>   		if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
>>   			ret = amd_sdw_host_wake_enable(amd_manager, false);
> [Severity: Medium]
> Should the error paths in amd_resume_runtime() roll back the pad state
> enabled by amd_sdw_pad_ctrl()?
>
> If a subsequent step such as amd_enable_sdw_manager() times out,
> amd_resume_runtime() returns early before transitioning
> AMD_SDW_DEVICE_STATE to D0.  That leaves the pads actively driven in D0
> state with OE enabled and pulldown cleared while the manager stays
> disabled in D3.
No rollback is needed. amd_sdw_pad_ctrl(true) only enables electrical
drive on the pads; with the manager disabled on a timeout, the SoundWire
bus is inactive and pads held at OE-enabled idle do not cause bus
contention or spurious signalling. The next suspend cycle restores pads
to D3 state through the normal path. Marking as false positive.
>

