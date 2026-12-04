Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796385207;
	b=FOJow5u9wGllFJjkBYmMyKYUhBZyLuYmVwVeCCRLNhb6iZ5og2cez/YH6ozaKOU0nE0u
	 SFUiynnNdlXUKWq5Z5XQPMNnFKWxNdaI5LWjVbhJYRK0IJFVldoTjbACXLxrSS5FHniMx
	 wJL0otq7e1R4UsM+NKY+hkOOllJaZCvGS90GDj55DWcJpEOs772DDyZAw1I0W4jqI4tpt
	 F9pnUYhM6axwydXZvSYsTHJ1YuAoerLMVKPu1zRg2Bxu8FaveQDPWOoecCqNlDy+Q/Hl4
	 45yH1VbpO/jwibk0a+kd7tTuaCD2Dg4bjohCtR/idByXf1ERyxr8vXAtSNTEzVvNyiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385207;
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
	bh=wezMuLFXXRbLYaWwi+3/UxKM5mNn9QOaQWlp0KmFhNQ=;
	b=RP5Lazun68/ucWAOAIYcx/Z4IM8MP7mnpGk6C6j/nUrBvebEcG3/tb/YHGA2HQVQ7m5Z
	 lepuW6lB+RuqbEBjwC/Pt+ooDfgxxe7P647RFiXhOHnvjgm6oI/q17tIC91PXIeoxzNuF
	 CydwiXxmZuFPof+Br6tRCyNBug/k0StRtbafaC14QuCCINlf4m+mRbqHZrQL/3Gzo2zfy
	 Q+iJwf3BIJ626mwckNlgFYRIMGTFPLgTwb4FNaNknfGRhCFW5Dl/5jmlAEQJiroqFSg4P
	 joqLnvi0vouFXs6lMb9wq7H4CBJ/MMz4oRujLBnNuIzVtb/DAPCDXNsQdk3N81t1cVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AsBOLoKs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.61
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010061.outbound.protection.outlook.com [52.101.201.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AA2606A330;
	Fri,  4 Dec 2026 11:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92AA2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AsBOLoKs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hAJbGdRf1vMPttzXL2lTeIcQ7OeKVC2DEUKX6yPUkWlr4JPzzzgS/GkGxBrILS1H4TuoXzgLyQ/Ar+PRlOw9xBgMoIhSOVP+MXaSHBr3P2D7Js/YA1xAIVH6mVhPSRdkd+RDDXi7L6LCMwMH+0oG7qDuzdZ8nMtbL4PbF/R+ODpOmOjUb/AZIM8h8DpcE5aCjkhgxZiL0E5nxZNAx4CJJuTRBcr3q7zqml9PU1qA7XsAGfbD8/885pgVF4+U4K9fqqcMOGoqDc1jKeK8cqfzcoOXMGXN1Q0mraAW8nHMg56BLrK4z25hO4UtRyhKGf67SfeGZngI/k4Gwkxwk9Kzfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wezMuLFXXRbLYaWwi+3/UxKM5mNn9QOaQWlp0KmFhNQ=;
 b=HBWhGCeXkNjdb0hmurucTJnGcwgUlG7eMGTfBVYOXFHH+CKW6u9JL1G+m8wZnz98iwEuQxsWVf/krz8/D16Y/MlA1CoAh+2UH9CWyn7KgvwDQfVz06BgmjUBrpPRxtp6t0kHuw/LSd324zAu1P3LeSibmJxwyNrtOD4fK81PJfi76mzH5+iZtcDKp3DgtrScZhhAQcu9hSqJKTiM0H979AUWm+rp8NA25AW1gTTSmpBrv40awUFse46ztsgz0kqqWnDZmdaNoY386IqacOz+uO4MMD+CGAzcu2ADUSIc1rlgNieNO7S3361M3TB12dspVIEvzgxcg1aIaihwvfvdCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wezMuLFXXRbLYaWwi+3/UxKM5mNn9QOaQWlp0KmFhNQ=;
 b=AsBOLoKs7gcrRLRWws8OPrZgThsmbsoCWQQrlHWXCCYrK+3rswhtb2/N7I7xCP8Z3CKS/ex96CKVafj3ujiUHWFC1spD7yO+yBTk0fEVdiS3rTwS8je+9Bq+bvtD2oudKm32A4Mz0H8QHwgT+6CS1Q/vcxzAjPD/2MjT0x3wbrI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by DS7PR12MB5814.namprd12.prod.outlook.com (2603:10b6:8:76::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.12; Fri, 4 Dec 2026 11:53:22 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 11:53:22 +0000
Message-ID: <475a1771-c5ca-4e20-8344-a60df3ff39e3@amd.com>
Date: Fri, 4 Dec 2026 17:22:03 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/9] ASoC: amd: raven: Use devm_pm_runtime_enable()
To: phucduc.bui@gmail.com, Mark Brown <broonie@kernel.org>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>,
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
 wangdicheng <wangdicheng@kylinos.cn>,
 Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261204111644.63432-1-phucduc.bui@gmail.com>
 <20261204111644.63432-4-phucduc.bui@gmail.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <20261204111644.63432-4-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0254.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:223::19) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|DS7PR12MB5814:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fd7d8cc-12dc-491a-29e5-08df51fd31f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|10067099003|56012099006|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	cFAWuIcFuGCXpBouXK6BbuYaz3WenwyX8SKanAorwOqjhAarWzgLw9+wk83TxBrZTmoMenxtn2beEG3vgiDu7rK4C7Y1iF1BlqZ7SN8ergzVoMbk+k7dp+c+RAtT0is7JpvaLeLzitVDjGE/Ir7sSBIMusjNPtlTdSg4qxX8KKHjZVz8h9LL1iHzLMjkziMFBw3t7GrEwuzX/skliqnx1Pp0Cf1hdxkUSbcpUUYWh6kVkhBWV6aY7CXOGOpUH/LtnVIUfpJ+MCTsyoiNin6j02Ccw5DNgyhANszKECXSoWZOKD81J1T+KaZycPfL4q3UqN5+20je0pTv3jDSYAf9n8hP1JTfxHisj4xQRwNav0+GW8+/3j7SBSnWsrfL8oCjv4x6vrPHUcgbSXxURxkqj7+dO+vyVafTlTurOKK2tvwFfJ1GYRNreueqZmPA8Qgbyu3ASVo8+YIXMElrKfxc7ntScYUsUO8FV+1R8LsHFGbi6b2iDgv4XgZvr7l46HDBtcpBfObzoKe2JDRCtbuOhZEoyGNtQxUENz+uiCxtWIuRVIcnq8+szV7iksnOPSnAkvMnrDuS5DYxSkPKr7p++8nfxHxcGZNz5qmOS1ExoCYrYJ2id5/GH1GaDCn6T8UFxqpUi61q5SCevJ3wllNO5PypSZoYWRrN3oemQhOIoD0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QWpRNStwRkpNZ2ZidkxMVitEU21VU1h3OFJGL1phNGJhZHkxMDlZZkVqeDB6?=
 =?utf-8?B?eDNBcWpXQUQyZUFkVEkraGswTnMwS1ozVWY1YmtzVWVKUU5lMGtFakNremR0?=
 =?utf-8?B?ZkZCNlI5ZHhaUTM0bE5nZmtNQUp5blJDYW96dzBzY3VWYWdtYmpZSHA2M1Qx?=
 =?utf-8?B?cGRlMlVUZnE4NWs0SytqOTNnZWdmMjlrU0QrNXRFUEpWU2YvV2Y0dmhVU0g1?=
 =?utf-8?B?SWpSVWM1bVVZV3dOSHc0bWVFSTA4MzZPa0xmcVJPN3FXZHB4TXNseXNrNUN3?=
 =?utf-8?B?NTN5clA2eUF5Q1BKQjlSMzRFYjFjSGdHMTAvYXJXcCtTTGVvZUZmTmx0UlJ6?=
 =?utf-8?B?ZGpqcVVHVm9peWxkZGMvV05Tbjg1MHhQMEhNRGVzWHdxbGc4MUNwdmw1OURp?=
 =?utf-8?B?Q3Ixa2VxV0hWTS9TQVR1UUpNWFZLRHNpWmZKRVlwSG9LV011R0ZsQ09nM3Zi?=
 =?utf-8?B?c3ZJWVhwYWQzRUpYdFByTVYwamw4Yk40ZndnSFRha0RidW5YQURBcWtXRUlS?=
 =?utf-8?B?L1M3S1A0VDFoamFIRVFlTndHSUQ1RDRaa3hKU0kvdUwrd3hJeXJhR2s5THdK?=
 =?utf-8?B?YXZoQmRibE5VMXFxZDAxVklGMzlycFFJUnB3R2NTcVdESytweURVUDFoNlZu?=
 =?utf-8?B?UW1xcTlYWW8zK29hVUp5emdiZ1JYeWd2Uytsb3BWdm5jZmM2bGxQWnhmUnBF?=
 =?utf-8?B?eDM2TzFDZ2FJYkQvNlVCendGT1ZjU3NKVmMvK0M1MEZtbnpuaTVVWVlCdlN5?=
 =?utf-8?B?NlNqcGFmZ0sxY2NTSkFVRDJRZVo3R3NJdlVtdjVFZnhmalJVdjFvVmxMaitX?=
 =?utf-8?B?d1pKOU9jUys3bEJFSzU0Tm5TUUZ5Wm1oYVdLRlpTNE9qVTAwOTdYVkR3US83?=
 =?utf-8?B?MzhmNzNTT2hmc2Zsc2l0VStoZU1laE1qRFRzZTd3Qk1JbFJsdWl3NTB2dmh4?=
 =?utf-8?B?N2NLOGJ0MWZaUEg1VVcwWGM5NDhvblpJeDZTaDJILzBYZzFpSHBTM25VMWVj?=
 =?utf-8?B?ZUVYVDZhM01CdlZXYXB1R2dYYzdNby8vNTZtbkpnN3cvYUxuSmZjUUllaWVS?=
 =?utf-8?B?N0ltMGpodnpTTitSYlBJUUVXQUd1eU52VVFJOGRLQkV4VDVheVFGZmZlZXhj?=
 =?utf-8?B?ai91QjFrWm90ckpkeUd5dVNqRUtHQVBPSHRlazF2K0JPd0xtSDRYOUc5NkRq?=
 =?utf-8?B?OTJlbkpEZG5UdjdDVWxPaDdYZVF4d0tjeUlZR3VkWnB3UG5UcFMzTnp1Ukdj?=
 =?utf-8?B?bC8wR3RiSDhlY2krR2dqTVFiVEdjOUI5b2hkc0hjcytIQTFzVTJGV1c1WUlR?=
 =?utf-8?B?MzE4VWVoOEFObGFkOHVkQS81QVZrQmJjOWhkYjFJQ1EvUnZNYnNMa2V1YzZP?=
 =?utf-8?B?b3pLZFdjV0ZweWpJdEwrdkt2UDZPNlFIM2lhK2hWYjQ0NWRHUndpVkRxaG13?=
 =?utf-8?B?emRFanJUY0ZXQnR2L0NtdjFYZFpkZU5HNU5iNnJsbVdEUlo4SVErbDllT1NS?=
 =?utf-8?B?L3BJMUFyZnlEOHlGVXRMWUZpRlhkZ00yaXo2VU93R1ljMGY3MUtZcm1KQk4y?=
 =?utf-8?B?cHJUUXducFl1bjJOUmdrdTUyNE5jTVhKdS9BTDdHRURwRzE1WHFYamNNWlNw?=
 =?utf-8?B?c3R3K0FqdjNkRGxaK25rbWtWNlZHYS9HcFhBSWJlOFRoNjJIaTlERHVsZ25C?=
 =?utf-8?B?TXFXR2E4clArci8zc1RESVlkZ01FN2ZiWFlaS3lzMmxKT2FGOGQ3NnkxRitv?=
 =?utf-8?B?b29LRHBMcWJ5aC9RdStxYnIzSGdra3pPWUpIYk96MkdOTGJKekJ4bHdhemw2?=
 =?utf-8?B?bjV6Sm1ma1lrKzZCcXVNZ20rbHZzUVp0ckJ4SFNlK0lHcmZ2aVRlaG5ZSnY4?=
 =?utf-8?B?R0hwSm5aY0NTMnlLU1pHVXZGS2d5NmxxZGUydm13OW1iNTl2dkN5VHRSbUp6?=
 =?utf-8?B?djNBaCtEMUp6cXQzY0orVXZNK2hQYzdQMzJFYzRTMWZDeXVyV2pzN2x0NEYx?=
 =?utf-8?B?WUVtbzV5YnlGYW56Z3pESnlPOUg2c0lFMnhWWnN5RmZ3MDdoSnlkNzJOYldM?=
 =?utf-8?B?clh4Um1wWER4V2diNGUzTEQ4WEJENlNqNUZUYVY1UXZWVGx4RGZ5RzF5bHJJ?=
 =?utf-8?B?bnRxQWlUOUgxb0Z5STZoRGZ1MHRWMTNuZ3BwdEs0TUt4WHc0cXVzQ2ZzU3dB?=
 =?utf-8?B?SkNNdDFyd1lkQm40bHltQUJicE5Ec0gzTmJGSVJWbWQvcVZMcHhEM2YzYzdX?=
 =?utf-8?B?S1V5Q3Q0TVhJY3hOd3JhV2xwWFdvQkpGc0gxdDNseE1lbXFFY3pDSGlqd2Fy?=
 =?utf-8?B?Rm5ZQXM2MnhvSkR0eVE5Q0VwR2FWck03Q0k3d0hWZG5uWHJqNFZadz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fd7d8cc-12dc-491a-29e5-08df51fd31f1
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:53:21.9816
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CsDItY5HVUBBVEhtdhpt0DUJPsDwsZRMQtEXGSz7UcRDdvOUd9hibR+fzZzv8i+nd9XPhuODClMynrGD2KUFow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5814



On 12/4/26 16:46, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
>
> Use devm_pm_runtime_enable() to automatically disable runtime PM
> when the device is removed, allowing the remove callback to be
> removed.
>
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
> ---
>
> Changes in v2:
>   - Enable runtime PM before registering IRQs and components.
>   - Restore mmACP_EXTERNAL_INTR_ENB in probe functions.
The kernel patch convention is "Changes since v2:" not "Changes in v2:".
See Documentation/process/submitting-patches.rst.
>
>   sound/soc/amd/raven/acp3x-pcm-dma.c | 41 +++++++++++++++--------------
>   1 file changed, 21 insertions(+), 20 deletions(-)
>
> diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
> index 700c0ca20e18..1555157d8316 100644
> --- a/sound/soc/amd/raven/acp3x-pcm-dma.c
> +++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
> @@ -408,33 +408,35 @@ static int acp3x_audio_probe(struct platform_device *pdev)
>   	adata->i2s_irq = status;
>   
>   	dev_set_drvdata(&pdev->dev, adata);
> -	status = devm_snd_soc_register_component(&pdev->dev,
> -						 &acp3x_i2s_component,
> -						 NULL, 0);
> -	if (status) {
> -		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
> -		return -ENODEV;
> -	}
> -	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
> -				  irqflags, "ACP3x_I2S_IRQ", adata);
> -	if (status) {
> -		dev_err(&pdev->dev, "ACP3x I2S IRQ request failed\n");
> -		return -ENODEV;
> -	}
>   
>   	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
>   	pm_runtime_use_autosuspend(&pdev->dev);
>   	pm_runtime_mark_last_busy(&pdev->dev);
>   	pm_runtime_set_active(&pdev->dev);
> -	pm_runtime_enable(&pdev->dev);
> +	status = devm_pm_runtime_enable(&pdev->dev);
> +	if (status)
> +		return status;
> +
> +	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
> +				  irqflags, "ACP3x_I2S_IRQ", adata);
> +	if (status) {
> +		dev_err(&pdev->dev, "ACP3x I2S IRQ request failed\n");
> +		return -ENODEV;
> +	}
> +
> +	rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
The parent PCI driver's acp_init() already writes this register and
re-enabling it in probe is redundant. Drop this change.
> +
> +	status = devm_snd_soc_register_component(&pdev->dev,
> +						 &acp3x_i2s_component,
> +						 NULL, 0);
> +	if (status) {
> +		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
> +		return -ENODEV;
This is a pre-existing bug but since this patch touches both error
paths, please fix it here: return status instead of -ENODEV.
Returning a hardcoded -ENODEV throws away the real error from
devm_request_irq() / devm_snd_soc_register_component() and makes
failures harder to diagnose.
> +	}
> +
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
> @@ -517,7 +519,6 @@ static const struct dev_pm_ops acp3x_pm_ops = {
>   
>   static struct platform_driver acp3x_dma_driver = {
>   	.probe = acp3x_audio_probe,
> -	.remove = acp3x_audio_remove,
>   	.driver = {
>   		.name = "acp3x_rv_i2s_dma",
>   		.pm = &acp3x_pm_ops,

