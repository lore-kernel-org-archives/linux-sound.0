Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797560261;
	b=cKXFBjWf1ossYgOQY9JmPPAPzYel/b3QY5ES8QjnWlHISuUd9u3DiWZha9+AlwVzAhqA
	 KLBCDF6XF9voWZ77itSr0hN6JNCSV2oeQ0kdKamnVJXwiMLQg6FjhEs9Mny6QL+vVZalH
	 RcH22Xd40U+L54ODDH+D0Izv2ziU/4LPaXfmVC+I8NwizV3k9Jz9ygtUT470eELaZGlZa
	 osnQ+qnv1dohuAGO4Auy5NUOdT7L/VZWbFPecHCULfaneiSXVGnP1z5lQgkXSGiLVDvyE
	 9lxgki1IuJUUFRmKYt2GPvekOAa6u96gRO9U0ce/9yGYxURV7m80vfCRICWVxjUcadQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560261;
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
	bh=iyANenpu8f0PKe9gKLNIJI5DrM4SRbGPWEz4HWM23N8=;
	b=qAtrBXRz+vtQofZxsbvw0Hvv44k9vHk9e7gNtXIhuZsNppF1v5r5CZVhi9qQl7wyROUp
	 hHi/Z1ho3MvGuoL+5GJzRrixViQDTifHLckYpcV6EknoXuHiGfOwia3h2G6PathGfailm
	 kpELiskBXcxQuiIpTOAY4Ul4qiQlrlzdW75s6ZENr3cX1g61jRdGhWD3NbtXceOXry+lm
	 gEPLBZ/K91Z4hgJ86YAqzNXHiy1fD8sU4emGFsQhswC6ROyoP7jgg+t+V129cdM3d5tJw
	 XLQorEHJctd2459UVmOPmCUIhssfcB8R74soh8s6kSODywKVVjzhL1ro1C4LmoSbNEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="PQwdRh/R";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.64
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013064.outbound.protection.outlook.com [40.107.201.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7DB606A31D;
	Fri, 18 Dec 2026 02:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB7DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PQwdRh/R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TCM2tiZP7VKLw1zYfkDca2/wpR0SPtuaQfvVc1Jefjhh858RO035cYj70rqa4IAym1zyvrmQoTBZANS6GNmFSJC2o6cv/syvDfsZ/8kq9RYBD85n0e/OWPvCsX1oFqu0VdNgR80BBNRl/mlOhva0AZkEweCes0NeUbTileOJAVaQpbMhpsq4XNIFH/VfXMu2icXNVVrsXI+vp3YoQ7BORKxf+7n+UcJftuoG2bQ9vz1gpL3kRwaQiM3n7V+y5xTwt2fXaB9llZFwG+q5DcF0e3GNUEgqEsl3kOZMX0qAJhxxjZQfaJav0hcuvGJIykENCwb6dh4kGWs9KiAZtd89jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iyANenpu8f0PKe9gKLNIJI5DrM4SRbGPWEz4HWM23N8=;
 b=thsgJIJqqPwnGLpn9ik5dqMfRY9B4CPkBHOChwBKjTXAE8/+dRgkG9FPxL9IwmgxAvyT8BkZCZWunoPnFjocsnRRDcCfyv6RsLvvyL+oBsyKiyxO7N5HkSE/xgfORp23gzy63q1nHcu8wh3/Zl0MUFb/f9imYvHtgWxti6nbpGF6tuKNWSqzRmC0ASv/zV9VNIclcQ3cTRDRxFyKo9nWHy8CKeXnx6KbMpcMQaquOaXMlIYrYaePF9XnxirMlTd2lDXkyIas9WIHTdqIhCNZO7DcceAYFmnhkV11ax3YrIOnQxJ92aDZ9FJy5zNGeLzS6CahA98Gf1IXwOTvKQmt1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iyANenpu8f0PKe9gKLNIJI5DrM4SRbGPWEz4HWM23N8=;
 b=PQwdRh/RttjSgHDSjt1fbZ/NySnrSvkPQqX8fjKVoM+ciLAIykbjT9R1Px64o70229VcdGboL7QDrmuCyCxY1Z3kFKq70lly9ChLV3LA6KyQl8cgtAj3XoZvCYs3GMb7pVv/6JwCgU/SrBDqzIuEtcntiA+Wor8ndboOWn7Ir1Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by DS0PR12MB7897.namprd12.prod.outlook.com (2603:10b6:8:146::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 02:17:38 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 02:17:37 +0000
Message-ID: <4923b9cc-2402-4c31-9453-09cb44998cde@amd.com>
Date: Fri, 18 Dec 2026 07:46:03 +0530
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
 <e367333e-0ba3-430d-bf5c-4147bc65ea56@amd.com>
 <b5ab8d40-544c-4708-873b-be0a382cab90@linux.dev>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <b5ab8d40-544c-4708-873b-be0a382cab90@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN4P287CA0015.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:269::7) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|DS0PR12MB7897:EE_
X-MS-Office365-Filtering-Correlation-Id: 92cd0791-db93-436b-71e0-08df5cad1598
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|261021121427099003|10067099003|261026140227099003|261028144727099003|261102124527099003|261022115727099003|261022075727099003|261026121527099003|261102123227099003|261022105027099003|6133799003|4143699003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	5HNUn20qZz/HXtLwzDFPeq9WTHh/cWP8b2AwARxzBMyhodcClKkJAgmVJn0cVPG3Aytb7Wvurl1u6aCrqWwAcMMa9kGidg4UCHZeiqgb3S0MBvQNlitmFVHEo/KyZX1l3o54MNvCx4Ds8rsNcrwfyyx8YYrVSsHeFWwvJRoTEX5D+4gY6AEHh+1iq6BsCOK6kuTd/YMvs2Kj8c2ck1JkYJB+CUpKHVpaMrz9Nj5KoCMfpuOnWsV7E2HtkXDBWZFgNvOSCgT/kFtlF28DPbWSqyWnG2DthdlC09fYY0I7FXzgfBTk5ZboHqxIAvppig3qHaNyyL0T9uNY7ShKzBzMmNBY6aJp7+8imSDgG30ILJFmoW/MNu10sddZP+ui8zY+ENl86S8dihp6GmX957fwdbwD/OYUTA9DP3DkYO+EwiZdVHTc/V6clE8bm4EcVGrKpGG+7iYXAXznQQ6duSHD1+8X0r+JaZ5W2dNBe20C8Dk0RTRo1Ib88x2wRE/Wj4msP5X4uGhY/uk/9Ki3ktTBKxBh2zN80u5f5KVuy7Y6rWQkUyppkK3zwzL8bea5/5itr4BAEk1XKCbKyN62NskG5Yl1yvQrk+sYEHponvuTSne5QaXuGnMpSX7MhSm2lgOYus+Io/5aysvT8h674m/3b06HWt02KmnmNdt5eH5Rj2o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(261021121427099003)(10067099003)(261026140227099003)(261028144727099003)(261102124527099003)(261022115727099003)(261022075727099003)(261026121527099003)(261102123227099003)(261022105027099003)(6133799003)(4143699003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bFNXL3dXZUE4elhwdlVVY0dzN3JNT1ZDT1FxV203ZWhmV1VzNEFXN2EyTURV?=
 =?utf-8?B?enFLSUVWSmc1bTQ5VFNKc3VpSVN6dGxyUFBKK25tQ1g1ODAzTVVUcWY1UVJa?=
 =?utf-8?B?STVUOXByKzlUR0xTWW5FVVlPaEVqdjUrVjlObFlOSlI4T3F5TktHelNENjh6?=
 =?utf-8?B?OHBJMUtTR1JTZ3RkZ3duejBFeC9PSG1DaWh3NWExQUQrWXZEUzJCRDhlelgz?=
 =?utf-8?B?UG9LNzc4akpuTzRucW8rdWNVRmRaSFAwUmRrOVhORldnSnlyNXdEV2crNXV0?=
 =?utf-8?B?c2dYbEtRNFJjREk0V25oUlMvWWpmZWV1TklXcHd5Z2Vkb0FNVEE4Mjl0WHRv?=
 =?utf-8?B?RWhoOXlNUndrUGxEd1psQzJPWktKMlc4THQrQ2hwU3dwajY5UHdpN0dvRUhP?=
 =?utf-8?B?azgrQ0N2OEVDc1N0MVVSWE1vaWpwTnhUZ2h6enN6Y1ZHVnl3T1BkUVYrSXFt?=
 =?utf-8?B?NVlrQWRKUnZ5M1JMcWlNSmJCY2o1QXVLVGs2ajlTRTRRYThSd3ByRWxEbS96?=
 =?utf-8?B?MW9OaGh4N3dsK0piR3YvN2JtVFhiRGthNExSRGdNOVczNGhZRm5mOU9WTzgw?=
 =?utf-8?B?MURKVXNzcERkck9yWTVVTkluWmdnL2NEVmtPTHVFWmo1R1luVjhsazkwaXFt?=
 =?utf-8?B?NHhpdWJhVlNzYTVQYm1OZHVvWCtPMFh0bSthdlFGQnBjNlRoSGt2TGNpWmcv?=
 =?utf-8?B?dWdESXVtb25OMEdaVkJoNDBMT3l4Zi8zbUs0OXFEZ3docDMwZFh2bjNiMXQr?=
 =?utf-8?B?QXQ0ZEgxSTczU1l2eWZqb0lGZHp3emxwNEwwWlAwM2dJdzNXYytVcllRdUZs?=
 =?utf-8?B?T0tkaEF3ZXYxZWlCZVYzSzI0cVBNekt0ODhhM3crcjdUbWhwcTRZaWF3M0ZD?=
 =?utf-8?B?bVl5R2o1T0plWjQwQ3EzZWRYLytBcVlsS1V0Y1YyN29iWmRGMjRGeSt0ZDV6?=
 =?utf-8?B?WWkzdU1mVjBGbHBxb1dLTmkrSmtvQ1FRWmZqVm5nYkVMdmkrNlhKRXphS1BI?=
 =?utf-8?B?V0MrWjhDb0hHZVYxR2lXWDJFcXplZk5INUNUUXhNL1lDUXhna0d6WmNHSEtD?=
 =?utf-8?B?YW5nN3J6dFRTdVdpbGM2U2VVZmMzT1g3aDJlZFdZVWhqSWlUemdUR25PbWJB?=
 =?utf-8?B?Tjhqd2xaRWlQck0rZFlWR1E1Myt1bVJFa2U0T3JYYmg4Zkh0ME5WdHAyMXZV?=
 =?utf-8?B?UnRSeUNyRzhoTFdDZHdBUGdMcE5icFJYSnVYV0puTFdtVG53Q2pMeDg2dytO?=
 =?utf-8?B?TzFuNHY2eHRWZXRiQ0NpZy9kSUZJbFJOb29rNmQ2aEIxNGhDelJhOWNxczBS?=
 =?utf-8?B?eWlzZW16dGpmOExHdlMrRngyMytYaS90R3p1b095OERFTU95WmVTdlJKY1RN?=
 =?utf-8?B?aHdaVjhmdXJMaXRNbWcyVDR4eXBOZXBlamFJU1RVaWZLazhzY1VkVEpDRERN?=
 =?utf-8?B?MWZSYjZwOG80dGJDek1HNTYwWWtGTERWYnVQbDcvNjJGWFk2NnQrUDJEZnVU?=
 =?utf-8?B?RW1xVFRmU2FqNUVmTjVmMVN5MnpHWjJDVUtHTm93dytyMk1SZjR5N2F6UDhz?=
 =?utf-8?B?dDdaMjlic3NXbVg1Zi9MMW1uMWNUTGFRbVNVTklOaHhXZzFGbkM2a2sxUGps?=
 =?utf-8?B?YTdZV1BvUktlM1AzOHk5OHRwcUNIbXBpVWMxZFpWZmpoNnhZK1Z6blFYTEV2?=
 =?utf-8?B?OXBXUWVObmRmR1lSRDJ4MHpiK3BIM0VrU2xkMlgzOW9XMC93T0QwbWJ5dFhS?=
 =?utf-8?B?YjF0dForWXozNnNtTVNrVDJZS1R3Zm03d0N5c05WakJ0OW92eFUxOVdteVlj?=
 =?utf-8?B?ZTRWQkp0UWNWTXZtQmhFeXNQZU5WRjh4cDlJbDk1U1RnMCtZMjF1bWpVZkJ3?=
 =?utf-8?B?UXlQbUdZWkhnNUptSlRQL0NITVRUajMzS21vQk13UDNTWlJKME80aHBkMGIx?=
 =?utf-8?B?RmIyaE0xRVJCRmtqNzFBalFCTjJ5SVVOdnN3azhQMUU0S2RHbU5xYWJRMk5E?=
 =?utf-8?B?MStBVUY5T0c2eERMcHZTQ3FRNVhXaVB6NitSYVZBSHUrSjBrQVdVY2ZqSmFJ?=
 =?utf-8?B?RW5nMUN6WWJxNXBVSE1QOTdCZkExYzJMTlNlZDNZME9OUHdYVityL3lobzli?=
 =?utf-8?B?bFJTQUdNeERpTm5OT2FDSDZqUzZhNG5FSFA1Tk5wR2dodmhicEtLTzF1SE16?=
 =?utf-8?B?cjhpYzJIZnFNQ0N2Wnd2RVZyU1BJZWgvdklpQnhUNUZ1TjArY1NBY1Jxclpv?=
 =?utf-8?B?N2xHaHRDNGczY3pobEl1YVZUSkVIbXE5aWkrUlZRaDZTZzc2NXYwbEVwVHNl?=
 =?utf-8?B?c0YvSS82bXZIeFpFSCs5eTJIODJTQkFXejRMUGl5Rmo4VmNPNVhSZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92cd0791-db93-436b-71e0-08df5cad1598
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 02:17:37.5254
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DIeWoBhCOTth73QEtBohybT4krQLWrfyDBvvnD97dz8uIf/mHvoN+VjRvwkn4QBtXOhkL4g8tKfDySeUSlk/Jg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7897



On 12/18/26 03:18, Pierre-Louis Bossart wrote:
> On 12/17/26 16:41, Mukunda,Vijendar wrote:
>>
>> On 12/17/26 20:15, Pierre-Louis Bossart wrote:
>>> On 12/17/26 12:10, Vijendar Mukunda wrote:
>>>> This series refactors the AMD SoundWire manager driver to replace
>>>> direct calls to ACP6.3-specific hardware functions with a
>>>> function-pointer dispatch table (struct amd_sdw_hw_ops). The goal is
>>>> to make adding support for new ACP revisions a matter of registering a
>>>> revision-specific ops table rather than scattering switch/case
>>>> statements across the driver.
>>>>
>>>> The series also consolidates probe-time revision-specific assignments
>>>> into explicit switch blocks, replaces fixed-size arrays in
>>>> sdw_amd_ctx with dynamically-allocated ones sized from the ACP
>>>> revision, and cleans up a few stale symbols and redundant
>>>> initialisations.
>>>>
>>>> Background:
>>>>
>>>> The AMD SoundWire IP block was introduced on ACP6.3 and is shared
>>>> by ACP7.0, ACP7.1 and ACP7.2 with minor register-level differences.
>>>> The driver previously used a flat, hardcoded naming scheme
>>>> (amd_sdw_*) with no mechanism to swap hardware implementations per
>>>> revision. The amd_acp63_* prefix and the hw_ops dispatch table
>>>> introduced here make the per-revision nature explicit and provide a
>>>> clean extension point for future platforms.
>>> I initially did a high-level read-through, no obvious issues or
>>> objections.
>>>
>>> But then looking at the follow-up series which adds support for newer
>>> hardware, it looks like the hw_ops aren't quite right - the common parts
>>> still have switches to select a different behavior depending on the
>>> hardware version. I would have expected the hw_ops to select the
>>> behavior automagically without explicit branches in common code?
>> The remaining switches in common code are intentional and kept there
>> to avoid redundant code duplication across revisions.
>>
>> The design draws a boundary between two categories. Operations that
>> differ completely across revisions — init, enable/disable, interrupt
>> handling, PM suspend/resume, and IRQ thread paths — are fully
>> isolated behind hw_ops function pointers; adding a new revision
>> requires only a new ops table with no changes to common code.
>>
>> Functions where the bulk of the logic is shared and only a minor
>> step differs per revision — register_dais() and amd_sdw_clock_stop()
>> — retain an explicit switch for that step. Moving these into hw_ops
>> would require a nearly identical implementation registered by every
>> revision, trading one switch/case line for duplicated function
>> bodies. The common path stays in one place rather than being
>> scattered across per-revision files.
>>
>> When the follow-up series adds a new revision it extends the same
>> switches, which is the intended extension point for genuinely shared
>> functions with minor per-revision tweaks.
> The explanations make sense to me. I believe you could just add comments
> to make it clear to the reviewer that the direction to use a switch vs.
> an additional hw_ops abstraction is intentional, not an oversight. It's
> a massive patchset and the changes between hardware versions seem rather
> large, it's not easy to review without design hints.
Agreed that the design rationale should be made explicit. We
believe the commit message would be an appropriate place to
capture this decision.

Given the dependent series awaiting review, would it be
acceptable to document this in a follow-up patch if there
are no further comments? Otherwise, we will address it
in the next revision.

Thanks for the thorough review.

