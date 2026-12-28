Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798427834;
	b=IME4sOETiIZh15bnck8Lc3nA+6faBedsqMj1jAbbAZ9zPcof8bdl6HWPjj9owY2o7oVr
	 GAfjp6Dn82hIuH8tY59Ie5zWDVoSyEIdxSd43H37WLENdEkleR1dOXPHGn/5w6i7oB7kR
	 CvN6aUxnoVhXPWo/yYImBsZR5hoDqCuFzZnVopE1cannNPcI584daKp7KcPEkJefDSx/F
	 rcMrXl/1YTmMmVbcFiJhUIyq2gYPxY7U2teS+iZX5wvcUvuBBQY1bjWC2u16kGbhJL+D/
	 tS2zLNQqAxFlTcNiNgefZgZ/4c/ZG6pXT76AORY/3ONeq3uML+6NDznMa/Zym0NndCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427834;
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
	bh=Z9MrLUE98MnQg4fnDn9CvyOJMUqHUZfkc29RM1F+KzI=;
	b=Cf83z6tYt+QSis1LAPR6ycH1Lh//U1V+V+f05UDIxiLOOzhhTG4ZLV/mQ/OQhTh7o5eR
	 S92ydfi3ttPp1y1FMZbfu/PSc+z+esCAxLkaBqSYLYEJhfQVZ3+7Z97GZJ0BhXTG9SA8b
	 MCrvSr7na8F9ln1LTXpCHnpRrGfR2uxCdyOIbjuXspHWmXR3hxMqXnJIirkF6+KkI5WPN
	 eL65bz4PEAEha0EnQQ34ICSa1SB4U5AvA0EEhh/CSLTmnNitDXzzPdUDFIgFGLUzUS7Rf
	 +ibLuZYXScV2+iV+lsgJmyi38yF949cRkBO9Kdguz1g7uHLPxORt9GKlsXzb4VyPuOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lLzyiPjM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.13
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010013.outbound.protection.outlook.com [52.101.56.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44511606A31F;
	Mon, 28 Dec 2026 03:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44511606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lLzyiPjM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eSz2bHoaOr4znJw3vlwIeXXFjkzLuAUrlkE/3dzzIqbIlMak1jTLayvMqteL1b9usqhVaBLOb/r4U8JfXH51CguzJUOKxCzk+AVZZgchvnHmdD3/Ld9H2JIMx5bzwh+KXWVIard+xMUm73aISnStJyDtVFssfkHV2qFYtzsQvQN51SVXUhaoSWCfHw4DLfPMBjdCBWHAQKkGV1ddmTT2aCSZb1K+6Ji8Vga/TwhZRcVW+G+QiJsmatZ+fdWyiLYGYyEXvnacw1JhYuoq/4E3QbZEmW82WRAQGnhXRt7YhwZ+iNtWbrVp0/BKYJwFvJrOH4N1wOVIYdmdcfMWrXJUmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z9MrLUE98MnQg4fnDn9CvyOJMUqHUZfkc29RM1F+KzI=;
 b=kkeZKRU3qRuR3rWsyZm18K0Tnmlwd7uVed6lmCVvSRgKBk+5dN07CCRUowlS4BzZI04CZY0QwzyWmRImJn40oFIKBB9VRBqs8kHwOBusv6BNJQ1nCom4nK2oKfIdPuGtgDOAKC809QD491KpBb7iOaJFjDbIb/1ISfIIK+g8X2+3MIznnxWg2aWuQXpDftwxmsCffnLj1lIU2h9P0d8cOVaObW2DMaVuUPcUALLbhKc/lS4byPOjTlw559ktATqAsu2+240jlzddZ/NZiePobs/WWIQwEKjGkZ+GOuKX4JpSNwO+rwRfXgZJhZNDCHiXVsysdyc99Gls9iiHufu3NQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z9MrLUE98MnQg4fnDn9CvyOJMUqHUZfkc29RM1F+KzI=;
 b=lLzyiPjMfSZGZ5fFkbpeaw9Emfp1sbaySEpuNrFLkd4FlSubcKwZ8nPEdaR6pc/Yzh6DSzucRV19oiptX5xp5rW6d+3BODQ1kje0uwRkBHeSX0VFM4ZRXcj9iPlaOtnTf6j9WW0A15nYd1dOsE3BwnnX2lacnDjVLjHuyW8bLUY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by IA0PPFA8EB66EE9.namprd12.prod.outlook.com (2603:10b6:20f:fc04::bde) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 03:17:11 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 03:17:11 +0000
Message-ID: <f56cd7a7-f085-4695-a6df-94687a68f4db@amd.com>
Date: Mon, 28 Dec 2026 08:45:48 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 02/11] soundwire: amd: add ACP7B/7E/7F hardware backend
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-3-Vijendar.Mukunda@amd.com>
 <88d88cfe-b4e4-495b-b5f4-70c1f10ae0cb@linux.dev>
 <6f24dd28-f335-47ba-a399-77cb459ff998@amd.com>
 <22f9454e-959c-4495-a038-83de5606ef2d@linux.dev>
 <100b4157-fa4d-457c-b977-033a0846b3b4@amd.com>
 <2329eb65-cf9c-4f95-9479-1c585d275853@linux.dev>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <2329eb65-cf9c-4f95-9479-1c585d275853@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN2PR01CA0181.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:e8::7) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|IA0PPFA8EB66EE9:EE_
X-MS-Office365-Filtering-Correlation-Id: e637a6f8-2e3f-465e-2b53-08df64910fef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|5023799004|11063799006|56012099006|4143699003|6133799003|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XqaWQtodHQ7Qn4JpY9C9LCD3idQhyCLC1slyKQm+Mt0rz3Vo4AjCaki87W8sGYY3HZzQDiMm6k5DF65OkgrHw07fuM1n+A5Ks268gGtEZhVljWF/o9IjBYIc4TUBLSZyfDmMMRHhA8ELwE75ASN3qKeMrHwqttZl3+Y1Xk89CSn7pKH5eE5tw1YVDvqp79nnF/iWNt8ozIZQoFHukU+rmlLM6fUFW2bMO1hNzUwvLqB94j3RlMfaZA97S3UqZvc5mJnmbiDPePxUHmxlcsNCdNH9O2r7zJT2rZsM4oDFpW1mFMK/OCql8mUjiiSJ38V4K0qS6TSdaLAzEjeRUeiU4xp9uy9Aff+Gl4wGJ9gYc4WQ/7TIwhA064qWlzw+W2Qc5kYPH4Q5YJUfoahI+gQIq5tWugY1zx7JsXS20t5wlfEo3lIhzbylVdcXkoqMkf9R72+98XOixT8161cHlm1JdWqMaVmGThNNZQSVKUWeIoj+Zj3xz1qeJORijyKNojQ7SafRmcwwMFbhsyVdNzzzp89TTK+0wSrxFaTD54fMict8xGXgpXXmUrWZ2xvJGbZJJq94IoulrEk0m7mY3ASftu+xVNCu0wVcPRtlM6LyQmQ6iUmZ5j6B5fIQMhOh7wLm7NL3+5p+8Nxz+XdK43QUbrgWusm3UItPUegzCuJH7KE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bTVMdzlEdHB5UTVJMFdDTVk2VHhRYkhhSFBUbWpnYnlQbUxVcXBXRXRxMFNT?=
 =?utf-8?B?dzFwejBHSjhqMDFSOWZlQXNXeW5tNDdnYk5hMGtUc3ZiYnl5NzVYNFNycEF4?=
 =?utf-8?B?T2EzOS9tRkRvVGp6RWx3NEswdmQ4amdxTGx4bFBTQ2Q0a1ZrYUJHVWNZZ3gx?=
 =?utf-8?B?MEhVTzdPTTdSMWkxNjVrS1BnVFV0aUgvZkY5TFVRd1NvTlhLQW0xMFo1QVdo?=
 =?utf-8?B?SkJsTVdzQ04wR3lOeEZ3Q3d2ZGtGNlU4c2NTS3dYSFhZcGZlcnZqVFI1d0tt?=
 =?utf-8?B?MlNESDVDS3lQOC9aUnJ2RndTaTNuYzhFOWJpWjJSaGFpc2JqaER5U2xob0NP?=
 =?utf-8?B?VllscCs2dHgyaTlhQjk2RG93VWJDS3IrZlIzVHcvS09xK0l5RWc5ekVCZ08r?=
 =?utf-8?B?TnFIUy92c2pBRGpKMVFUdVVlZCtnTGJJTEJBeXZpckFFTS81ZUQ4MVZEamRW?=
 =?utf-8?B?UHdvTlkrTTVheUlrR1N4VnF1Ymd0UDhyWlN2L0R1V3JvQmNaT0lhaFhoK1JR?=
 =?utf-8?B?clQrNzVzRkZILzJTc05HZ0ZxYlMxNEVwcUJ4RFVLcHhYZFY1d3Nldlo4MGJF?=
 =?utf-8?B?NjNMc1hUWEFRMmcxOWdiYm9oR3liemFqMXkwUngxbytoUEtJNDBGS21SNjQ1?=
 =?utf-8?B?UzZMNGcyUEh0eVhBSWUrN1g0V1Y1VUFsZENQa0g1ZGQwWTB0ZkVsVjVsZ0Ix?=
 =?utf-8?B?RVJzVkxMMUQ0ZS85SFhKN0FSTGNEcGl6N0NoVHRHelZKY2VGYmlqMlZXSldI?=
 =?utf-8?B?N3MxSzRDUDlLZ3pDN2djSHVMK1NGRXp0MXRtdnp0TTJKS205eDRkMmZGNnAv?=
 =?utf-8?B?NnVDSmt4M3M5eU0wM0pVR09PbkVMN0h1T2MydHUzR0xSWVBXZDF6ZHFPL0NJ?=
 =?utf-8?B?WEdYcXJkUWhTWExLczQ0ZE5VeE5DYUV5WHZzdEpDTjRYSkRnTUozWEVqcmZv?=
 =?utf-8?B?K09CRDJzeHlGVU1xZk5oUTFuMmZ2YitQM3JpYUhWL3VlV2xiUkpyczNGcFVp?=
 =?utf-8?B?azltWk8wU2lIenk1VHNOVGoyZTJXcUFPRmdIcWxJYzlIYUxlRVYyZVI0R0lo?=
 =?utf-8?B?RzFEYzZmSU1Pdk9nMUtMeTFyMExsTW5DYkJkZnJSUXBvYUN6Nnd6d3h1WkYv?=
 =?utf-8?B?RE83dS9DUnk4K1EyRHJQNlNQL2kydkJQYTNvc1VUL3BuRGtZc0g2MVNoNFZQ?=
 =?utf-8?B?K3FIT1ZQZnVZV3RjSkZNcnhOdnhKWlBEZVkzMHZidlB4WXl5dElJRHM5Y2Fj?=
 =?utf-8?B?NUZ4T2hTT2Q0YnllMjJUdFVGT2NlVEYyRWxpa21EMFljM1hvc3pJVDhTaG9s?=
 =?utf-8?B?ck55RUxRWTZNWUNWeTU5SDlNYUVmWEU5MnpoeTQ3NlBiQWpOTitFWTNyd0xI?=
 =?utf-8?B?d3hxRVJHVU43M3NyZWMwZC8wTFhodnI2dGpJZXozQW4vR3BSQ3phU0lnVGYy?=
 =?utf-8?B?MTVialJGOUd0Wk9BRUdlb2RMU2JRUmNjbis2cU9sM0RsaVorOG9HSCt3Qzl6?=
 =?utf-8?B?UEIyUzExZWN6YzVnMjNjOUVBQWljYTdkTmZkd09uY0ZZVDVIaC85S29IaVpx?=
 =?utf-8?B?VU5STFRjMDB5eDJ0Q1pETUExVFF2M3FqOXo0RkRINWpGUnFEbSsvRHM1ZVhN?=
 =?utf-8?B?a3ZrYktZN096U3JqRzF4c1ZDeWsyNXZncEI0N1g5UTA1Ly9pY2Y0aU04ekJt?=
 =?utf-8?B?cmZWclVkNU9hSmgxZVhqbVZha08zK21rVTJURG1iWEpjV05iZ3FMajk3WGdx?=
 =?utf-8?B?WHpNYmVET1JseExYSktJd1B2R0o5NUgrMDlOc3lvWmlNKzU5VldsZjBCM2xz?=
 =?utf-8?B?WWNia09JS2FuQnM2c3RLM1l5OVFiNlM0ZVVGRlVYYzA1VTdjZlpmemgyZnR6?=
 =?utf-8?B?RXJ3Q0U1VEc0R2xqRDV5VHc5R3lrbDBnSEo1b0tHRmVmcHNaKzZPdktPNnZJ?=
 =?utf-8?B?ckNmb3N6N0hTTndISjV6dlIxdEc1UnpTdVd6WHBjOHlrbXpOUEhYQlplODFa?=
 =?utf-8?B?S0hwRWZYUUphSVRGN2ZHaTNqMEJ1OStmL3BxVkE4YkFLMHEvOWQyRGM0OVAx?=
 =?utf-8?B?UVNBbEdnNFhOYjhxbkpPUmZrbGk3d21neW9hUGlraGt5Q0NocVdFWWdrVll5?=
 =?utf-8?B?K24xbWcrMXVZb2dZbm5WMjRpR2g2eHk0Ry9HYzM3TXN1MFE3bnlaaUJPb1ov?=
 =?utf-8?B?cnhva1VOd3Z5ZTJtU3o2NnZRTU1MbjJmVElWcTcvTHh6NUpOWVBXYW4xdmdX?=
 =?utf-8?B?RzlmSXQzZTZzMVBrVFZvZzRoNzg5cys2eHphSnRPNGxUaW91TmFVN3RneEl0?=
 =?utf-8?B?bGRoRTBYblVubi92OFpqcjA2NkhpdTczOG1UWnp0RVh2b1NqdGc1UT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e637a6f8-2e3f-465e-2b53-08df64910fef
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 03:17:11.4124
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K/Hun8P1Y8nkU18D+s1KHrdl1D1dCA1jx1kizBtGxJAHTJc/22sT5syf+EYo4wlyqJRdwZ1tsOTq7O3mEG4VEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFA8EB66EE9



On 12/27/26 14:44, Pierre-Louis Bossart wrote:
>> The concern is a specific corner case: clock scaling with a fixed
>> frame shape, where only the clock frequency changes (for example,
>> frame fixed at 64x8, clock 3.072 MHz to 6.144 MHz). If the new
>> stream's DMA starts before the bank switch commits, bus clash
>> errors are reported, and the bitslot overlap between the new
>> stream and the existing stream causes the existing stream's audio
>> data to get corrupted. When the new stream is closed, the
>> existing stream audio is restored cleanly.
> Humm, does anyone actually care about this corner case? It's allowed by
> the SoundWire spec, but it makes more sense to keep the frame *rate*
> constant rather than to keep the frame *shape* constant. It's also a lot
> more intuitive, i.e. when you increase the bus clock by 2x you make the
> frame 2x larger by doubling the number of columns (except for the 12MHz
> case).
Yes — AMD ACP7x platforms require fixed frame shape support.
Some platform configurations define the frame shape (rows and
columns) via ACPI, and only the clock frequency changes when
additional bandwidth is needed. This is a real hardware
requirement, not a theoretical corner case.

The AMD SoundWire bandwidth calculation is fundamentally
different from Intel's. Intel's sdw_compute_bus_params()
derives the number of columns from a fixed frame rate target.
AMD's amd_acp7x_sdw_compute_bus_params() selects a
pre-defined frame shape based on clock frequency — the frame
rate is a result of the selection, not a fixed target. As a
result, AMD does not mandate a fixed frame rate.

AMD ACP7x platforms support both dynamic frame shape and
fixed frame shape with clock scaling, selected via the
dynamic_frame ACPI property.

Both the 48 MHz and 49.152 MHz clock families support
constant and varying frame rates. In dynamic frame mode,
when the frame shape is selected to maintain a constant
frame rate, both families achieve this. The 49.152 MHz
family, for example, maintains a constant 48,000 fps by
doubling columns as the bus clock doubles:
   64x2 at 3.072 MHz bus clock
   64x4 at 6.144 MHz bus clock
   64x8 at 12.288 MHz bus clock

Dynamic frame mode works correctly without any delay in
post_bank_switch.

In fixed frame mode, the frame shape is fixed and only the
clock changes when additional bandwidth is needed, causing
the frame rate to vary. This applies to both clock families.

