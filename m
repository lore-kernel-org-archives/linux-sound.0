Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796877496;
	b=MVZqbjhPHWa81DowVL5yVv/LeCbhmZKpWAbmdngouej8jSCoLsnnbnnZ/7PYroPeNe2z
	 FM5mSggBpPCwrQ1+acehMexpcE/t9Cs/aHgPEr1Atwlhw/pNpuyk5B49fVWv5KEplP6J9
	 qeFNhzQJByrjFWFMxqhvoNJmXr7989XyjHv3DiV2ouwKjW/VQcM7ud58usJ/HrhnuSmq1
	 qAa4km6+uMesOh58CTGHPrz6JnqYEQJgyHCAokyYIACys/3dZ+8dVTmgPim8fVWKWdXau
	 6kIBxXuEZ6yvxjbBoVKVvbutNIZNzglJo+GAvLCVaZJuGX3EAKl0g1S3gQj2nQJgknw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877496;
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
	bh=LnKEhFG0tnRqBeEZ49x4ISa7SEW8zPrAQdxQUKawTFc=;
	b=sSdVkRRnHa9ucfVdEnnyErGdy2KAjNiRmQIxR/t06gQhLRvUpg/ArbLzk4hLfuJXbwN9
	 d+y6uqMSUCXRDK5a+wY9wKDohJOPiFZHWPf5En1PtcBi5B3BXXp6AyqzqG/cVElxJ/XE1
	 L32JTpUwaJvgm/eCfNIfzZ66kNcpmZbMfV8C95pTB2/EniC2hKsKk9t4qBJfxXMtmdhCR
	 yfOmjPmgF0nr3sEel2i/udlxVHFLSLlGqGjyFMqC6lOB8+9DqkBwYxZPNV1ohtNVFVflJ
	 Xl3EShkJxG8s75FJ9BtwaB6QE52jhWPIpnVg0nbl1fpdFabPBdGTd9otUnHRpF5UyQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zSUXPG6r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.11
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013011.outbound.protection.outlook.com [40.93.201.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B8D606A31A;
	Thu, 10 Dec 2026 04:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B8D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zSUXPG6r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mIcVZh6CtulIAiTtkMg/ioJH5OWTcVjJQZ5awgOtSZkOCwCSKTmUTFHpG+fkS9DPH5vHPGv/oGyyH+SeWaxQKMeTKefK5yOdD6SZu6WSQmbc7DMn6uXzEPm0SkprrV2BAf2TULzZo3Qyo0z9P0G9ZRsX+gW1gUFZqO2/I6wWLq3d4W9IvuH0L1mr0ktBpdrDcrzTktME+21st5R5MtiyDccFx0ktBOO391FcUPMjzZhBOzhlLJAvW3fPkS5hsiV2RWo3PqrTPHaPYi1i7w1wRqKhodJWTSFUHGmZIvB1DgMu3h21cc3XJkGvgZJGt6zjqdvK7O/WZzSZc1aN/FQf0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LnKEhFG0tnRqBeEZ49x4ISa7SEW8zPrAQdxQUKawTFc=;
 b=W2tu/W8Ghliu1TGTOcVBYZ/L9jN7+frgNwGnD3SwsIaKY9AYKCNLXvUbj2bBmYjF7Z2t80N0t5mV/TqlWMcwb0/gBxS8nzQ2Bj2UkN7G+LGWXFU7oeWZtsgSysANPN86bPhwmryxTqGifea3GVmfQSyn4QJ0/+hST0laXMGyDTBkGiUcR9JBb0PzPX5uuAyKSHhccGEBZCWgwvsDWvT4nDR2Im3wm8t6I3cJnUEfPD7kFSMlvKODhW8wani04PmietpzKS2CtbCd4DM1qOIMDUKmcwWlu15EBVrszvVFPiv2a97KEK+pznjmDSkg6fpJEcZOdB1o6GLTLwHgQThMJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LnKEhFG0tnRqBeEZ49x4ISa7SEW8zPrAQdxQUKawTFc=;
 b=zSUXPG6rVSpRXAn5zYw6JuhLndjpPEhl44bLgrTiC7IdqqozE1oU3AJ/PWV/CpSzsBvZa61vHJBC/lI8l48UMFEYwfrBdOklVv/OW000Ld/Gzqwop7eHypZ9IHAMqgx5b1/uSXwi85l6dafvw4/tps5yhldtjGp9Iv+ZyzxjdfA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by IA1PR12MB6531.namprd12.prod.outlook.com (2603:10b6:208:3a4::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 04:38:12 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 04:38:11 +0000
Message-ID: <774ce9ee-9924-4997-9546-92d5d367134d@amd.com>
Date: Thu, 10 Dec 2026 10:06:46 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 03/10] ASoC: amd: raven: Use devm_pm_runtime_enable()
To: phucduc.bui@gmail.com, Mark Brown <broonie@kernel.org>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>,
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
 wangdicheng <wangdicheng@kylinos.cn>,
 Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209133619.1215-1-phucduc.bui@gmail.com>
 <20261209133619.1215-4-phucduc.bui@gmail.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <20261209133619.1215-4-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0116.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:11d::18) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|IA1PR12MB6531:EE_
X-MS-Office365-Filtering-Correlation-Id: e3727c53-f73a-4e7f-72e0-08df56776555
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|56012099006|261028144727099003|261009221727099003|261009221227099003|261009220027099003|261022105027099003|261022075727099003|261009223327099003|261009223027099003|261102123227099003|261026140227099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	zEi2TiZnFhtWYpVMOtRE6igHPc19OZRUe8yKIc/GMm+sfaBom25BofKzPL/pWHWLlXDs4pHZUI0D+NiXAAN68mjhF8XFIZE1sVjydzrU+n534ovrweeFDlENRSIAedkDN4CG/cubfAi7BseDGZ0xqRfdzETmHoAAaGtWkQ4YMGVMhK7eiNv+CV/5N4e0v0+gsixKrWoeR4bZXMLBb3zoTbQX3pp5+U/ffvoBqtrkZWjwheLW7laHcooKVkwXoSat8id+c+4ISwhcmuu7yQNPd/nPpR7MQ+x7abxEl1bOl5nYDNhck5GFIVkwSQ3+RsiSeriDQwkxhyf1wQRElSjZJh14T4IoIrgdC+AyiVpfAUpxO02s5V00JRGc+8nzt4va1dnNzg0zCW1nJGI8hB49JucJWWEpHc93/cpYd15Ar8x72mYyHZlpOKi+AxHMG4rWpkz4Ld9M8KBiUi4zOvuYJPtGhbbGU97ZvsThPApOUm04OUu2ouc8JCcwym57PASD+HyYdXIbo70NzShzNc+xCal+Z9JNWy0mNLfU0AUfK896Z0aScWJunb39UmQrNbP3LUhvL0Ww/6jP+iywGnDxLuuTeNJCWguUwIdgiBL6wdLEATyTgwc1qhP4MYzUKjpvoCOhwO2VmAVyp1DS6QXDYW6fAOc7APVGVHH/t+VdOLE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(56012099006)(261028144727099003)(261009221727099003)(261009221227099003)(261009220027099003)(261022105027099003)(261022075727099003)(261009223327099003)(261009223027099003)(261102123227099003)(261026140227099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cXNuQnhLbXF1OUxYUnppeEZqc055OW9NTm1VNzZNTklDeEtoVXlxSmxsNVRF?=
 =?utf-8?B?Nm5oRDJ6V2xIQVo3YmxtMGpKV1p4ZlF4dVJzSHFkUXNScFFOb0JyUTFxYVdT?=
 =?utf-8?B?cldmQjQzckszY1NvTnNaSnJBT1ZjTDVyYytEbTZVTHFURU1IMmpuZStvK1hB?=
 =?utf-8?B?UFRwSHVqbDZ2RStiejBuaHRVSXZMRUM5VW9rUTVuMHorMCs0dGhUdldZMEdG?=
 =?utf-8?B?QVA4c0N5MVJOK0RsTVNaano5aEFVMmpCVnArVDc4cW56QmdDcWNVWUJONTdW?=
 =?utf-8?B?WkpSM2pZQ3UrRWhzSDYwcFN3RWV5K28rZkxDejBqRUV4b1VsSjE1dzFGWUxE?=
 =?utf-8?B?RzNqdzRFTDdJMU1jcmYwcmJ1c0VWZlV6a2lVTlgrZnhjSEVDbWk1TU5YL2NF?=
 =?utf-8?B?NWdQaDhHb0pKVVBPY2ZqT24zeVZya1hLUXBFSXpKTlE5dUVXNThVd0xYaFpq?=
 =?utf-8?B?V1pTejBKcFZSTE9XZ2NBYTlneDZlRGpRU1N0dHZ1Q0hNa0hHOW9kQXc1Vkdi?=
 =?utf-8?B?TUg5N2xsSzJVOGNqTmRrWTdEOXJyN1Y5SWpNb3JDdnRCeWNNU3V0QkNqK1JH?=
 =?utf-8?B?OWdraUk4Ukw5eTR4U3ByZGRJanh2NWNMRVczZ29Ud2lhT2xKelhuUUZxQys3?=
 =?utf-8?B?ZlREWFgxWFpCTVRmWk1GZ3RSWmRnZTh1UWptZ0U2VkpyUGVKZlc4N3lybFUx?=
 =?utf-8?B?K0hYK05EWlhqK3lPUThGR3ZyQkJYWjl4K29KdWJpZjcwK1VKYVRCY2lRUmRO?=
 =?utf-8?B?NGVCZzhpK01TN2hERCtDRVlabmZDTHM2bGdZNGFsNjhOM2hIaEYrT1pZQ2N6?=
 =?utf-8?B?cGJSSldidHJjRUpURUlsRkVubE4wZ2pubWwzeHJ2YWJKRVZBZDRkOGFMa0Jq?=
 =?utf-8?B?bkZ5eXl1dS8zOVpHNVpqcEhtcW1kRUZQcUl2UE01Y1AxYlQ3WThnUVh2aEV6?=
 =?utf-8?B?dWVFdDVrMGZmZkRuZk04emx4dERGajNhLzJWQTdqSVVhVEhsdlo2cFkxTElP?=
 =?utf-8?B?azREczJXTGthQUZxZkNCVzMzREVEbVpLN2dmVXJudWI5UEdPRkNLL1dlTXNI?=
 =?utf-8?B?MStveXplRlpKRVR4UjNza3ZvMU1lMDZMQVJUWm1OZG5LTkJITFdwcEh3Tkdk?=
 =?utf-8?B?NDZLQ0tZYU1RekUzaThrTEE3RlV3dHpWZFRqYm80Lzl6NkRNWWpxZVp6Rkty?=
 =?utf-8?B?NUhrYXRkcUt2Y2N1aEtITTRNeG45TXVQZTNuRmJIcmVuQ0EyZkNDRk96QUkv?=
 =?utf-8?B?dmF5YnpiL0lSYzJUZzNBRmtmUGdocE5GQXZyVElKdFdtRUd4WEJiUWhzNUtj?=
 =?utf-8?B?OERhcjNEWklqbTBEd1NiRFhNdTVwL0VYUWUwUldHKzNUS3dwbG9Mc1lmb0NF?=
 =?utf-8?B?bms1TkczSVlpa2IrWVAzL0h2ODhQazFzak9aY3lSaCs0Mm4zR3ZWa2tSSUhQ?=
 =?utf-8?B?SnlwN0s5TEQrNWdmNFpqVEZ2eDF2TVh0azRlSXo0My9pamVPc1pRK0RtM2pQ?=
 =?utf-8?B?SmwySUZ5MWxOZjhIUjlMbFp3ZmRiUG1haUdCTHVWSEFGVUQ5VzZ2ckhtbjN6?=
 =?utf-8?B?WHdUbFhuNFV6QUV4eWN3UUJzb01HK3ZaTzhCR3hCY0l4SjFLajZxajdrNENB?=
 =?utf-8?B?Nnp3bC9CSVNUUzc0TStDM2REUzNsR0JlazNWeVJzRWR2eTZGdHI4dFRxeTlw?=
 =?utf-8?B?ZWlDcHVoNWxGS2RUMlFqNVQ0cWs0cVhsMkhkb1F3S1VyVEMyaEtYNkxSVDZE?=
 =?utf-8?B?bGFLZnJ6QjE4ZUN2WDBuK1IzVEErNGRPVVFxaW0zK3FNWW5KQkhnTklJY1Zh?=
 =?utf-8?B?Mnl6cVl0bUpWL3l5ZTJrUkpSZzBRTEphVUJhaHJIcVVOQzBNQVpTMGRaWHJJ?=
 =?utf-8?B?TWtkZ1NFL0o5YmYyMWxSbWM4bzVtdm5zbzM2eG1LU2c2T0xaWHE1dkVKcUNo?=
 =?utf-8?B?SlpoRzJsbFFQYklrdkVRa3cvVlI2ckpkZ0JYdjB4eS9vYnVYQXIvcEZJcWli?=
 =?utf-8?B?T3NiTDZWczlZSEY1c0I3aCsvbE5UejYxTmhmYW5YRGhRU0NLN0tZOWlkYWcx?=
 =?utf-8?B?QXZodnNMZVRmQ2hVYmJWNEc2KzBKelRVSy9DblArVHpEakJuYkhjdWtrRkJu?=
 =?utf-8?B?cVh6MHhWbXQzRHdlcXBOV0U3My9FRnk1cEhFeVhPbmpwa2poeGtsZXdjdGRs?=
 =?utf-8?B?WUxsbzdBdzJQb2RoVldSYTJYdWVDaDRiVkg0TWwyeHFZRGJ3SjBYUktWeWlH?=
 =?utf-8?B?dXFuUFlWNmNBelFUZVgxUDJrNlduaTNpWkpLYmhIMTdBM3VzVlA2VjRyNFJq?=
 =?utf-8?B?RVg3ellOMkduVnZSZUdISHB5VTVXWndOYzhOUURVSGZUUGh2Y3daZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3727c53-f73a-4e7f-72e0-08df56776555
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:38:11.5149
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yv48Evuolr9bc5cmUPbKMUvdXNjkXouZlYuiUjB6Ea1JOItRAfThQzsn2G89gKWTQyZy5SrXFl9UfCgpwqDajA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6531



On 12/9/26 19:06, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
>
> Move runtime PM setup before component registration and use
> devm_pm_runtime_enable() to handle runtime PM cleanup
> automatically, allowing the remove callback to be removed.
>
> Disabling autosuspend during devres cleanup can runtime-suspend
> the device and clear mmACP_EXTERNAL_INTR_ENB. Set it again
> before pm_runtime_set_active().
>
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
> ---
> Changes since v3:
>   - Move the mmACP_EXTERNAL_INTR_ENB restore before
>     pm_runtime_set_active().
>
> Changes since v2:
>   - Move devm_request_irq() back after component registration.
>
> Changes since v1:
>   - Enable runtime PM before registering IRQs and components.
>   - Restore mmACP_EXTERNAL_INTR_ENB in probe functions.
>
>   sound/soc/amd/raven/acp3x-pcm-dma.c | 22 +++++++++++-----------
>   1 file changed, 11 insertions(+), 11 deletions(-)
>
> diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
> index 700c0ca20e18..8000506c9698 100644
> --- a/sound/soc/amd/raven/acp3x-pcm-dma.c
> +++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
> @@ -408,6 +408,17 @@ static int acp3x_audio_probe(struct platform_device *pdev)
>   	adata->i2s_irq = status;
>   
>   	dev_set_drvdata(&pdev->dev, adata);
> +
> +	rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
This register write is redundant and can be dropped.
> +
> +	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
> +	pm_runtime_use_autosuspend(&pdev->dev);
> +	pm_runtime_mark_last_busy(&pdev->dev);
> +	pm_runtime_set_active(&pdev->dev);
> +	status = devm_pm_runtime_enable(&pdev->dev);
> +	if (status)
> +		return status;
> +
>   	status = devm_snd_soc_register_component(&pdev->dev,
>   						 &acp3x_i2s_component,
>   						 NULL, 0);
> @@ -422,19 +433,9 @@ static int acp3x_audio_probe(struct platform_device *pdev)
>   		return -ENODEV;
>   	}
>   
> -	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
> -	pm_runtime_use_autosuspend(&pdev->dev);
> -	pm_runtime_mark_last_busy(&pdev->dev);
> -	pm_runtime_set_active(&pdev->dev);
> -	pm_runtime_enable(&pdev->dev);
>   	return 0;
>   }
>   
> -static void acp3x_audio_remove(struct platform_device *pdev)
> -{
> -	pm_runtime_disable(&pdev->dev);
> -}
> -
>   static int acp3x_resume(struct device *dev)
>   {
>   	struct i2s_dev_data *adata;
> @@ -517,7 +518,6 @@ static const struct dev_pm_ops acp3x_pm_ops = {
>   
>   static struct platform_driver acp3x_dma_driver = {
>   	.probe = acp3x_audio_probe,
> -	.remove = acp3x_audio_remove,
>   	.driver = {
>   		.name = "acp3x_rv_i2s_dma",
>   		.pm = &acp3x_pm_ops,

