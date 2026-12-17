Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524998;
	b=tEs9bitA52l3KoohaVDhfDS/AJJKyN0jsqOg/eZZbM4UUPjyVn1Gk7CBXDm6w5JOyius
	 UBfRMWTvx3/6f2Y2w/3uxw9+s9/NMznuocdq+y93LnPkenEfdQIJFbcQ+2Qgr7zJYpDQz
	 WIq+Pk3qHr1FiOSIhwSmO9h7Uihw2O9ZS1OIBfQpOLNlyqv4SmFS4qm/XbHF2/MCPCezR
	 hsQg/CAKnzICMn25y1iujHp/vrV6WrybSHDnff6DXew8RDjAiBoJQ7ZsCTFdbA4s74P+p
	 /0rqb17f0VuRHFdMIckGXAgbJkcHODmmcjjsiqmzDlTt4Wh3QimVQBg+fkhVFI74kzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524998;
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
	bh=LqyM047OvFTYeSfJVpTtCB7e2FnSX1Y6m6T/PGoebjY=;
	b=lS4q+dobXmb9SQGjmxpFjy5OcZipMIvN61wzyayKdfMhBv2XIe2KflhoZsBrV22FW4ge
	 hzcT0ceOlpxjNgsY3dAF1W2N87W4Tb54UbYAlek7SuzGvMBXjwJGzDTZkk4yGJeicWDzT
	 qEKR0rGauLsFKO5pdykVhjCHhjwUiU08zrIX+JHT/SdrEDD+eIFRNsTpzi2i409xkP4jT
	 n8sJuXDKQsYoVcibxSA9lMhc9/exjFgN4lLOnbENoH6wdjqHBtKmHKIMcj3zqBVRqwz7X
	 XBFjyTWgU11xtO7Q4icB9ZroA30qwnBo3MpBWF3Inl+gteq9l0i4MMwkIT97w74Cvzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QENNVwba;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.35
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011035.outbound.protection.outlook.com [40.107.208.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBEC606A32E;
	Thu, 17 Dec 2026 16:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBEC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QENNVwba
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dh3BhOXvgG/0zgkXg2qxPLxk/mH+61k1JrgKTR79kZ8nZPenN38jEKWrURygV0koX1+LgKwmDghjaBD4CqS7LAe+IR9+745Z22DhuJ0ZszBxY4dmkYZ22TXe33xi05Oz19Ki1omONI1wD5lMhN70BK5WOi4exd4+yuNcubrSMLkaXm5t32sxOHvu6bNy8eurVgt2d2IFb22DJg9tyHo9w65KO+/saTslzuGGVdPcirh6rcTO8Y9cykqLRhUkk+zS4ejSmJizm9QYPaTn/MPullu/T5DAs6vKSxlRCCn6h4u3P7rn7iUJJitpkVgmzavSZfcjUY3uaUbC6CJsUJInyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LqyM047OvFTYeSfJVpTtCB7e2FnSX1Y6m6T/PGoebjY=;
 b=mh2c3Q9AL7/Jw4XEiff7axMD71z4O5f1uNAdLRNBQ6W/gooAjKpVY/18X2tZVbJhstvnPqAJlcTtbVuX89gx4ED0Sc82vWdeeL6kXNK8XO0X/TxODdy27vsMxI8t/dlKQ417SPv0kL1xonk6AVrX7M2gpT3uv0lRHmMgaUkKEoyH+VqzBDdD7PzyEv+ChK5m3MvwN0Q9FQvieSs4chO+4sOlQYsH1HA43V6yDZArfqVUDgRkCZycCUESwQgImG8JYxVWKzFKSQTbWAH4rsV57jk7MgiaMOWZ4IpCG7+waxgQ6by6kVbm/kmyKTpOIEDWuPVurwKGI+mW1VcUFSnuxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LqyM047OvFTYeSfJVpTtCB7e2FnSX1Y6m6T/PGoebjY=;
 b=QENNVwbatYbg8aVgkwHvecKMZe2eeG4BPHYFvs2E2aP/PU0EWd5mEk0eszX3INk76t21Ds/J40XWhsViKE+R8Az2XudYFtZ9nEShFcD801y4oTtuND9khWV/LDFvMNwFsuYho9BZRWm7g+a2/LAqaxVMY5FB0NQ/sGZG7XCkCpA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by LV1PR12MB123218.namprd12.prod.outlook.com (2603:10b6:408:516::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 16:29:53 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 16:29:53 +0000
Message-ID: <04de3112-4c81-49ea-ad26-61e2019ed646@amd.com>
Date: Thu, 17 Dec 2026 21:58:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 07/11] soundwire: amd: add IO pad enable/disable for
 ACP7B/7E/7F D0/D3 sequence
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-8-Vijendar.Mukunda@amd.com>
 <d35a1295-d3a0-4347-9efa-e8fff425d016@linux.dev>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <d35a1295-d3a0-4347-9efa-e8fff425d016@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0162.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ba::17) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|LV1PR12MB123218:EE_
X-MS-Office365-Filtering-Correlation-Id: 29f68627-faff-4a76-4ac6-08df5c5afa83
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|18002099003|22082099003|10067099003|261102124527099003|261028144727099003|261009223027099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|6133799003|56012099006|4143699003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	96dMDxDbtdscQ4Vu4+TnTbbehBAVPTh2vOQxZdiNmFEYooldVI8IYPCm9UtzfZfCGMZN5SOqGAUVmnynqR28gxDx+QHYpBl3CNg1zHlku2d/FlpNFM6KA8rBTkPewnW7qLHPkNGCSuqac2SeRQ/1KuETPX2CUoHU4JoyjWpQcUbWEyrnznShHhqHbtFBVcFKV1TJ8HYONytXUW51yydpcVJL9HDyKSCNqETt/Zzv0tVev5uTCcja7Qt8JnQNYuWGv727cE/+qvK7V3Nc2A5QXx47GhpEGQwUv2wufATVNO9RifrRTthfPkpLbzS4NodrxkfUBzf0gGkAqJgKQBmmJrDxkEs0BC6Hf4QjhPQiGKw7b6qO/G5zVDKtZLAVEhNJ4p1pBqJhkiwZtWe/BQA4A+hKXpuCAoiEDQYpCDDt5PODzE/+g7aki3ZHW2fFgK15rXiCkzWphMsh42R3rWC0fukH8ZdMn4yYmzuABAaw4NDuomtg76G/VTRrOpaxp8j/X5w/klXjJI4TzWdqC35OI22sKciuQhii1EWi4Ax4HH4n3PMsGSqvaCn/LGKON3PR7DlBTY9o3rLHdU8FYBrQ8KK1xXeSlHQBsGeSoegqGXC1XFDcY41Sb8FO8BnC41sWLtVjGBWEOZ1BairttXcZqeGNS724mxpTOni9jnWzosg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(18002099003)(22082099003)(10067099003)(261102124527099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(6133799003)(56012099006)(4143699003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R00yTEhiNHUwL0h5Kys0ejJSZmxNWko0RDA2MnFPZnhLUnNHc1J0ZFRSSnJV?=
 =?utf-8?B?dGFuUDArZmVsNTFCVDh0dzNMYXVxRllrM3R6dElkT1JvTS9odHN1aXJreGdF?=
 =?utf-8?B?Z0lKTUxZek5yNXoraEY0eGMydDUwWkV0ckZGeVNJem41d0Q5dzAwazBscTFO?=
 =?utf-8?B?NWsxZXVPQzZKclV0ZUpMMElUdGFYS0I4UlZWcy9ydk9FZlhKaUgzd2VmcmEr?=
 =?utf-8?B?N0pyVDdPWnBjMGlXL3J2bUxFYXhXcGphbVlGS0JMbnprSitBK2tPc2lOdDY4?=
 =?utf-8?B?Qmd1MUFZeFF5ZjFwRmwyZDIyc3dmdGVqZXRzaGtsVSt0eDM3cTZSNkN2QlAx?=
 =?utf-8?B?QjJKekNHUllBYXhCc1B0ZHJ3Mm5TRjI5VmFnMHpUdzhHSGFaREV3cm1kUHJ5?=
 =?utf-8?B?SUtCRlBFTzM2eVBEcUZUWmN2ZGUzWnI4N1ZDeC9NZThRRlVNbnQ1ZUxKRHhu?=
 =?utf-8?B?TkpFVUFDZE5BWEppQSsrTHpSTklvVHhQRk5OMkVRSzlLeXNxc2pNTVE2elZk?=
 =?utf-8?B?Y01QZFJjN3RaQ01XQ0prc1RjQ29WVndrZEwwdjJBZXRvNW0rdkVVb0JGV0NJ?=
 =?utf-8?B?R0k4OEFpTXdud0p2OHN0YXBoYUtWVXF0WFczOW5hc2VHd0ZSQ1E0akNPUmdj?=
 =?utf-8?B?TmQyU2hxMzRrMWpDTDJETGJOT2J3bVZmektjUVFGMDhwVEdUVmtLNkJTMGtn?=
 =?utf-8?B?UVExRFAwZDRuaXhjWVNmMHprK2kxbk9SU216OWpnZDZyWDlqTUZvcVlvb2dw?=
 =?utf-8?B?ZzcrZkhHWTVFM1llMjUrN2JrREZKTUN3d3J2SWh2SWNmZm1uQW9mSU1TTWtl?=
 =?utf-8?B?dnV2RDFHMjIxdWRLNEl6aGpqeVY0Y05DeHN0VVZkWFRuc3VuVUt5eFZTTCtB?=
 =?utf-8?B?UkhZb1diQUZvR1hHRHpjRmpxeTMyc0hudGEyelF5NlNRZWEyaXlJZHozaFFy?=
 =?utf-8?B?WldhdGo4MEk2MytsZ3NxU1VXVXNadXQxanlBNEd1ZEFndGp2aWxOYWR6Z1RN?=
 =?utf-8?B?SEl2aTNGbWZUZjlBdlJ1SWZDVXpPVE1LaU1YVjBPMGtEdTUySjhUOUdKdHdu?=
 =?utf-8?B?OUoyQUgwR2lCcXpRcWFPWXFwWjNWOGhtOXZoZEd5VmdOcWprNloxVHdWaGVP?=
 =?utf-8?B?WnNncHlnZFc3UlhVUkZZaldvNWpwSi8yUVBvT1E0U21tbXQ2N09QRm1wUU5r?=
 =?utf-8?B?TzZBdUJPcXQxTHhQek4yL1Vwa2lFNzlsUmdzMnFkSlFqbkFlK09NNUxMR3pq?=
 =?utf-8?B?Smt1YSs1OXBTbTFpQ1JPbk9nOVRqbHpXT1kvcTJuV0cxbXVRV0c5MlZNYnNo?=
 =?utf-8?B?RlF5eWs1YTNyVHkzTmQxWmk5YXl1NlBUMkhXSmEyWG5hZU5yMnFvVkJLazRK?=
 =?utf-8?B?RmJTVVNpU1hoQmFBWUMrMXgxWStSRGRTcXRXMFE3OU5rOWpRWG5neDk3bGJx?=
 =?utf-8?B?dzFIc2JRK0srZk42SERNQW45ZGdYTm9NM0xKNzRQbkZVcGU1blRMa3BRRDla?=
 =?utf-8?B?d01YbWlnQWwwV3FHZmZjYU05RHgzVWNSNWcxZUpldnNqQUFiYXlMeGhTSHN3?=
 =?utf-8?B?VnFCSks0aWgxTHdtV2V4enY5SXhWM2I4dzc3dExZbk9wemtXR0REKzJjRXFH?=
 =?utf-8?B?TFBjMzdQOURrbXBJWnA4RGYwbTRiV1RNNGUzOHVTMGphZXUzYnNFMWdlSmJP?=
 =?utf-8?B?MWRMNGRXdEkzaWFvUmNqU21sQzN3a1V6SUcxK0ZRMUV0S0R6YitkTlFJUW9L?=
 =?utf-8?B?UmlJS1NKd0VmUG5yNEdxYWdtR2RmcUU3MjBwb0dzb1RzWWFGWU94bDB0a0ta?=
 =?utf-8?B?U2x4MmV0Ni9JUnZqWXN6NWtsd1FGMjVLeFkzWHd3Z0pFUGhnaWpBV3drODda?=
 =?utf-8?B?S3BoYUhtdThkN0VNdHlBYjRRUWtlTGp1UjVJNXFFMExqb1RTbmE0SFozWWN3?=
 =?utf-8?B?Q29DbXRha1czNVJzbWFaRVVZcmZlY3ZzSFAxanE5elY4NkdXVXBleFo0OHFa?=
 =?utf-8?B?WkR1aysyVUttZ0lvNUoyZlh4Yy8wejNtbFMxSXQ4eGdrcmwrejQxZnpRSXJy?=
 =?utf-8?B?N0J6VHZuWnVHUWI1NCs2NkROMzZVQldXbnlTZ0dva29lMmhTdFY0aEF6ZktD?=
 =?utf-8?B?NVovbmFnQmE4cStDZWR4TC9sOEVIcW4wMWZrQ1ZiUFZuTnduVmJOTjdVVFBD?=
 =?utf-8?B?cVYwTG03ZFgrSi84UFBDNmpPazJ0OS8raFJpeWlCZ2l6WVlxdE8zdnpaSUk2?=
 =?utf-8?B?QTNZVzB1UFc5M1hBa1JyZEM5UkNIekxMV0NUNDk5S2FKU054WGl0Qkp5Mmw1?=
 =?utf-8?B?eXFuemxLeE1kQnhJczdlemo4NURyV0Q2MDdmdi9GVmJGYWFhN2xDZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29f68627-faff-4a76-4ac6-08df5c5afa83
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:29:53.3887
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0CzMPBVeyZ/+HHQv9NpAVLWdb4VnIiGa49aCzwzWfSIiul4ScKcF1sx2Ez4atzjUH8ZXZ7BEHmuwfC4e3uElyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB123218



On 12/17/26 19:59, Pierre-Louis Bossart wrote:
>>   
>> -	ret = amd_acp63_enable_sdw_pads(res->mmio_base, res->link_mask, res->acp_rev, res->parent);
>> +	switch (res->acp_rev) {
>> +	case ACP63_PCI_REV_ID:
>> +	case ACP70_PCI_REV_ID:
>> +	case ACP71_PCI_REV_ID:
>> +	case ACP72_PCI_REV_ID:
>> +		ret = amd_acp63_enable_sdw_pads(res->mmio_base, res->link_mask,
>> +						res->acp_rev, res->parent);
>> +		break;
>> +	case ACP7B_PCI_REV_ID:
>> +	case ACP7E_PCI_REV_ID:
>> +	case ACP7F_PCI_REV_ID:
>> +		ret = amd_acp7x_enable_sdw_pads(res->mmio_base, res->link_mask,
>> +						res->parent, res->acp_rev);
>> +		break;
> this again feels like the abstraction could have been done in a better
> way? testing versions in common parts isn't very good, is it?
The switch in sdw_amd_probe_controller() happens before the
per-manager hw_ops table is assigned — this is probe-time pad
initialisation operating on struct sdw_amd_res, not on struct
amd_sdw_manager, so hw_ops dispatch is not available at this
point. The two functions (amd_acp63_enable_sdw_pads and
amd_acp7x_enable_sdw_pads) have completely different
implementations driven by different hardware pad topologies,
so selecting between them at the call site is the natural place
for the revision check.

The switch in amd_sdw_manager_start() saves ACP7B/7E/7F pad
masks computed from ACP7X_PIN_CONFIG at probe time. ACP6.3/7.0/
7.1/7.2 do not have this pad topology and need no equivalent
step, so the switch has no ACP6.3 body — it is not a hidden
branch of a shared operation but an ACP7B/7E/7F-only probe step.
>
> And switching "res->acp_rev, res->parent" for "res->parent,
> res->acp_rev" in the two calls reads like a big typo...
Good catch — thanks. We will simplify both functions to take
struct sdw_amd_res * directly instead of four individual
arguments; since both are called only from
sdw_amd_probe_controller() which already holds res, passing res
eliminates the argument order mismatch entirely.

