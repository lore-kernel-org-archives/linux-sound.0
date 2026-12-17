Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797522444;
	b=rNobGE8TqmMcI7dK4slwE+pK7F4BbYqkXkZg9Mc29a8JXxlexcURLw3Ud8bj9tpt8SBj
	 CqqqyKwypDwx1OOgMHc79YOKUdBjciFjbM71PW4irKDf4a8BeBAXSjJHMeGNTPASbo+56
	 A1fv3Shi8xJtSoe52k/UdgQgvtzS1lsMxALXJOgaDtH+i+FIGWEkco31+JFQTdHQ9m8/r
	 l30wI958wgkDSAMMBD/cSi4iXrdDhBCheJgpfStTkm35z/CPiA71k4UafZQ0QVjZ63e17
	 LKSadRfhkeP2dEK6A5IbcIOQqRJJ/ig+c/FZPehlDjndTVLR7IUTr7oTX1tbXXxthFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522444;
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
	bh=6EIFZpqdlyqfY5QrzrBOaRr+3YXwM2iZ+Iym/szQT8E=;
	b=z5Y+5mYzJL2c26yqrHyeV/1cnRCJttDVTZkWw2oJQ8F+MLksZw3Wr4TeaMsNVABDY7GX
	 85Mqkkg0YzQVugPATTXCHlTtXBXG1Qz7s6TNLKgzeNAGRS1wLv4ovK9O5er6EdBo+IdF0
	 9nxinnvpvHKuFTJXjXmBuvIE2IRAf0CL6O46bbGyWdNjkVwzqEeSKrZNIN2oCzeAnrU70
	 vmDvm0Z+ezftOtVyMDgfZzirG5QH3hKa1SxFabFAQ6HwjylHPBu3R1WG+W/elStWqNNz0
	 zvsR7hU0AmBEnSTtCPmT8u+NOHWw06APzgNpvxSqmSFVZYBCuaD58uV8tv3MlyxgWLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C1yPcVyS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.48
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010048.outbound.protection.outlook.com [52.101.201.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FD8606A333;
	Thu, 17 Dec 2026 15:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58FD8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C1yPcVyS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DYdj4bcCz4SXuYQoOUvn/BsGcXfdjuszmWgWMBoeseDjQMOGspUW2tKmqc8x1elW4pH1M0vJWOHRtUNxUrWETnFZHel2vqEL8JKTZfsZWE7jFiFcxlgB8dOWCz2YNXFiuzwKkLPCqklFJheKn8TpBQjRe3CwHetQ7VIoSuOymwtw1AD4Fph9CgGnAX13Tr8PICbHkrL282PlDDxPWfdk4H+WZ7+1OsYGCf8YtRDGko3ItfNnaTnEll2+E+SRu78iiSYEMAguIkpa01LkAu6ANUXrR73VCoiMhWh+bEc/DAgVCjNfWVvZOiK8yiPemk350JuEuWWFCz54+75gg791nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6EIFZpqdlyqfY5QrzrBOaRr+3YXwM2iZ+Iym/szQT8E=;
 b=LUvQY67UJPSowUyCqEeQq6nnJbYp1rb+LXBne+nv71wmc0L6b2TLxZSUlc48iqeJWWgM4zwFDbMLEt+yvJW4VWO8Lk3q2oRNbMpjZHdqlLCXwKUS4qYCbsXFdHnOvfgN3bgYqdbvW55dQlHHmmmmr+IrpnE8a390tG23fSdsuHYwwX3HJOam7B0Wq3HspTRNCVJSm4AJbH20IemVyuqGP3L+rVeKvyM2rC2IGQRvt+SjiXVQw+zCbDvVAw38JCWJ9qAkLgN+lkCJl9Fbw0yQlB23OM4e6S4CkFysuttDCkPaFo1KQ4NFQGqqZnUkru4DrlXcX2tUo7D7/Hq+oksWuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6EIFZpqdlyqfY5QrzrBOaRr+3YXwM2iZ+Iym/szQT8E=;
 b=C1yPcVySox2oi+LRgb4hC9ADj2I3R6YLw79REsKeLKn+GioHw0/aeXcUmSlEERL3Tk0oaaGCMny3TgdwpiX84/X1IVf/fQOIBJ9T/ygiFHOEVZq3l5faoAlSLumGm6pAfFO+iboKufjm6lCwR3Y/qiR5D9KlR6eJCccQ2Zpr6oM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by MW4PR12MB7438.namprd12.prod.outlook.com (2603:10b6:303:219::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 15:47:21 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 15:47:21 +0000
Message-ID: <bdf78dd2-1cab-4d83-8e65-d5624145467e@amd.com>
Date: Thu, 17 Dec 2026 21:15:47 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 04/11] soundwire: amd: add ACP7B/7E/7F DAI PCM
 capabilities in register_dais()
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-5-Vijendar.Mukunda@amd.com>
 <d6b033aa-327a-4fa6-a4f9-56d771c36883@linux.dev>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <d6b033aa-327a-4fa6-a4f9-56d771c36883@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN2PR01CA0094.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:27::9) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|MW4PR12MB7438:EE_
X-MS-Office365-Filtering-Correlation-Id: b8b16cea-0810-4b7c-4dc4-08df5c550932
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|22082099003|18002099003|261102123227099003|10067099003|261022075727099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|6133799003|56012099006|11063799006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	EDa+HYl4OSWx+zxic39U5OL4OWYLDfL0ZEz8ikKPV/h1aQIp8nhX/Un0V6HRftBRzqpSAuchOuR28TEDVN6/XYOfgcwm0pEH04dEkUU7rc7lvcN+4BrOFLpDW3ElGUuYrU5M+7gBO6e4owwuebZCeF3yA2mZLIoaEWMPKOkhhwq76iHsjf2yhjsSkB9GcB53D6FGydl+Fzbr4K++cIg8Wab4RtrSWGAdjAl2kVQmI/cG3rgf4DySX6EvIA+HsShr0pa1r73f3JxP7xYFhV2JHLKgLj3BtKGfBeOaS1hkDe6jGiERPHAdVOJIOWtJpqLhXEQvo1KJgLLTeupXKfSU1UHgcWS+1B44IKZgpMwZzu3myboElKW4nBFvQLsnTzfR+ZfVibYQ/UlbmAl9gq1RPoyes4QSVUDEZuG32fw+nFm3KL7U+hSRDWPtsdy+5ECKh4MAZ+feMyPwVVh2kcaIVTlmR2oq/jfsY5XyAC58kKcmzxHFU0GR0FzxrSSOG51PjEc4GHsvRtPM0zDZZ+6x9LH7AE34A/vvYO82OxAUMv3+DQsUFDXYi3kCcSyFBhbHrIukk8VIZRpfqeCIVXC4A1DjYzyQVheZNmL/xz98F2lDBaP5z1nAb/vYEvYXsbWO5ruCLr/1NauIyCJPi8UDA8S1skFBGDxE+1pXKQfGdpY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(22082099003)(18002099003)(261102123227099003)(10067099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(6133799003)(56012099006)(11063799006)(4143699003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bktPalNmUU13QW5zRHZneEhpa00rTjZXV3hXL2thVlZrdWxML1N3WkZRUXZB?=
 =?utf-8?B?QUlDcVlFZ3dsYXlNaFFjcnBkNS9EbVZ0ek1XQ0RnNlFiU0NRV28vYU5UREt1?=
 =?utf-8?B?WnQzdmJETzRxejBxcmpRUUpaYzNkN0RwSysyWG9kTzdpRXB3SlNIbWRrOG42?=
 =?utf-8?B?bUM5UjlYNVcwS2xyZmZWVHFxZ204ZE5SaFp6SFJJaTF2Ykw4LzVEZE0yOWx2?=
 =?utf-8?B?aGRLcVQ2SnQwN1JUbGgyNGhlOVlSaTRYb21XQUxlUXZnVGt5L1lsUEowNTNx?=
 =?utf-8?B?cjZjdHlYL3AzL2FEamdLZkZsUzRyNzZFSnlPb2w1QngzclN4NTM4SGQ1K21Y?=
 =?utf-8?B?TldjYi9kRzRtVVl4cHUvTVRXRzFsWDBUb1dzK0Z3QzhoZks5akZpbFVFZDBU?=
 =?utf-8?B?SWxvdmh4SStybmthUEFFVDBiQXlDNnkxa0I2UDVseUpycHZnK01wcnRvY2pN?=
 =?utf-8?B?ekNQWDRObUJCamRuZTlneWtyVFFTbjBhU3U1TTdVZWh0VW5jZkhJVXJiaDc4?=
 =?utf-8?B?bnU3YVFZeDVkTjJ0SlVnNnUxaDhqN29BNUsvbmp0K1dMZ0lwQlRZSTJvTGJx?=
 =?utf-8?B?djhjVjRRUW5vZERqVG01L2xJWXNwMXpnZVMvaDdFTFpjZmVXSHNiNkxuTGZU?=
 =?utf-8?B?dzN1UDd3R1JCWGMxQjZPdjYzMHlJaDRjQ1ZFV2RxRFFxMFJqTDNnYktSakxQ?=
 =?utf-8?B?QU85MGxSQ2doNWVvOWhoSitOQVRIaGo0c0R2a1ExeC8xVDFWV1VCcWVyY0N2?=
 =?utf-8?B?SXRHckI1bVFrM3BiMllMcXhxVnYycHRwTEJ1SFNQQ0s4c2VCcWRnMUJ0TTBp?=
 =?utf-8?B?TElSSVBuWEhYRksvUitaMGRxYXRNcndhQVZnVzhvMWhtYnNtRUVRQnV3alV4?=
 =?utf-8?B?MWVqWGhZRHdJZGhBdTNTbEZqMk9qczJoVzl4dS9JTk5HNXVGQ0VIOFk3dE01?=
 =?utf-8?B?ZlpxdjlDWTZVcnYvY2s1dVU2Z0RNUmhrT1J5bjlTQVk0VlMzWTFJTEl2OEVB?=
 =?utf-8?B?RGZhTmNIOTBIemFmazZ0cVZuRWd4WDM0ai9xUjg5YU9GYzN5SzkxaFVhWUZk?=
 =?utf-8?B?eFdBZ0QySHprT2xvRis5dmJ1S3RFcTNMc1NZRGNrUjRycm1jV2xYVnlPdU5x?=
 =?utf-8?B?d3c5ZnU0RjkzOVZYVmVoS0hPMlNVMS9LTXYvV2hONFIweVBHblVkY3BhMkMz?=
 =?utf-8?B?cnpHd2Y5a0dLQkpzRlVEQjdvRHhFYW03cHJYOEJDRTczaEJaeWlZQk5VWDhh?=
 =?utf-8?B?cHdqY1JsUm1sdjQxMlNTelkrT0JtMTRsWE4zRktwRTlLNStKSWYyaHVGQXRV?=
 =?utf-8?B?R1doUkFvZEhOTjZQNnpacGJiVmVTeVdyNWJrNHM2c09BckdkcjRwTEQxUjdo?=
 =?utf-8?B?WlVuN3FkL3lyTDRTTDY4eXVQMVpnbWhWRmFDQkFBNWdRWHZTdVZ0ZElRYjlS?=
 =?utf-8?B?QVhYN0lmdlhHQ21jeTVNMHBlOHV5RkVqMlVxalFqVVY3NmVxWUZZSitoNThr?=
 =?utf-8?B?R0NGTEtvTFA2d0RiZjM1ZkZUbm1CVHZsTXdiM2NycDB1R1lnQVhBcnlrdlUw?=
 =?utf-8?B?RDd0Um1jNTBSVnRjNm9kVFBaVk0vYndKRFlKRXo2bzVEaS9WRFZVU2NWMmNl?=
 =?utf-8?B?NW9kbUIxNWo4UWZLYjJVK1FQeHpjaldYeEozSHdVT01pYTJHY0xaZk9EZFd2?=
 =?utf-8?B?eVZ0bEIrK3hteGErUzA1M0xML3pIblVQTVV1Wk1JSEFQY0hQM0plZXM1QUd1?=
 =?utf-8?B?VDdUWWFaVVhPNGVIZkx6L0JMTnlPcDBNMUdoek1YUlFPckRTN2FCaEQ2Slhh?=
 =?utf-8?B?OTJ3U3piTVNQbENISk9TS1hMYitwaU1UbTdmQUJleC9UcU9tbHprUHdlZDdX?=
 =?utf-8?B?VHIza3V4bEk3dURoZlUzZEFKKzVMODB4OXpaYWx4WVBVS1M1cGkwRFJpdUpX?=
 =?utf-8?B?d3dpSHI1Wm5palE4aEtCUHNueE1GWVhld2dUdVdaNTB0Uzc5aVp3bTNzdjhw?=
 =?utf-8?B?ZVlGdUFsVXZna290WllOVGhlK0xUeGpPZEE3ZmxOZnR4QkMwZFZqbEhBWHhU?=
 =?utf-8?B?Vmt1NkdaYllqWHROdmFXdWMwdzlERGlKM2x1R2xXa2VtWlg2cHpKeE1oOGFZ?=
 =?utf-8?B?K0E0Y05HV0U0dDZwNXJRcUxyMjBMMFNLVWlsQkw3SmV0b0syT25CMFR3S2JN?=
 =?utf-8?B?SVdCMDZpazYvOFZGYjZKcnBDVCtyRjlVVXpDOHMxS2V1ZU9uemg3OEw0NzQ0?=
 =?utf-8?B?Qm84Ulo5R2Z4L09kcmNpRWhYdGR0R29CVnRRKzZvRWttS0Z0cFZHdHRjL3BV?=
 =?utf-8?B?ajZFTUhKV0tWYURoeUpTaXFVK3Z6NlRhUFYwcGw2Z01YZ1R2SStpQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8b16cea-0810-4b7c-4dc4-08df5c550932
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:47:21.0696
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9S4vZfbfFpqqxMaqmxM83I/hA4rPpXWSqHeYKQjzStMv0bCxZCojOTzYbboqS/2NV2uzEEijKUK5XZ461yRcOA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7438



On 12/17/26 19:53, Pierre-Louis Bossart wrote:
> On 12/17/26 12:14, Vijendar Mukunda wrote:
>> ACP7B/7E/7F SoundWire hardware supports higher sample rates and
>> additional sample formats beyond those of ACP6.3/7.0/7.1/7.2.
>>
>> Extend the acp_rev switch/case in amd_sdw_register_dais() to set
>> 48 kHz / 96 kHz / 192 kHz rates and S16/S24/S32 formats for
>> ACP7B/7E/7F DAI streams.
>>
>> Tested-by: Deep Harsora <deep.harsora@dell.com>
>> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>> ---
>>   drivers/soundwire/amd_manager_common.c | 8 ++++++++
>>   1 file changed, 8 insertions(+)
>>
>> diff --git a/drivers/soundwire/amd_manager_common.c b/drivers/soundwire/amd_manager_common.c
>> index 4c1765cac1e7..f74ae24912e9 100644
>> --- a/drivers/soundwire/amd_manager_common.c
>> +++ b/drivers/soundwire/amd_manager_common.c
>> @@ -425,6 +425,14 @@ static int amd_sdw_register_dais(struct amd_sdw_manager *amd_manager)
>>   			stream->rates = SNDRV_PCM_RATE_48000;
>>   			stream->formats = SNDRV_PCM_FMTBIT_S16_LE;
>>   			break;
>> +		case ACP7B_PCI_REV_ID:
>> +		case ACP7E_PCI_REV_ID:
>> +		case ACP7F_PCI_REV_ID:
>> +			stream->rates = SNDRV_PCM_RATE_48000 | SNDRV_PCM_RATE_96000 |
>> +					SNDRV_PCM_RATE_192000;
>> +			stream->formats = SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
>> +					  SNDRV_PCM_FMTBIT_S32_LE;
>> +			break;
>>   		default:
>>   			dev_err(dev, "unexpected acp_rev 0x%x\n", amd_manager->acp_rev);
>>   			return -EINVAL;
> Maybe it's just me but shouldn't the _common parts avoid any
> hardware-specific switches? This sounds like an abstraction that's not
> optimal.
The concern is noted. amd_sdw_register_dais() is a 400+ line
shared function covering DAI allocation, component registration,
ops wiring, and port setup. Only the stream->rates and
stream->formats assignments differ across revisions — two lines
out of the full registration path.

Adding a get_dai_caps hw_ops callback for those two lines is
possible, but it adds a function pointer indirection for a
one-liner payload, and every revision's ops table would need to
register it. The switch/case keeps the per-revision difference
visible in the one place it occurs without fragmenting the
registration logic across per-revision files.

The alternative — moving register_dais() entirely behind hw_ops
— would require duplicating the full registration body for each
revision, which is a greater maintenance burden than a
switch/case that grows by two lines per new revision.

If the preference is a hw_ops callback for capabilities, we can
add get_dai_caps() returning rates and formats; happy to
restructure if that is the direction.


