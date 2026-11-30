Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030168;
	b=XIBPjvVMo4tFe3juegGODw/SyQ07+75Xmf2JVimWIEL5XXh3PH8oXfTl9QxRLbhqvi65
	 3HWAcecbonDAf6Lnr3PxT+CLIcBsnt43uU/lpN22WoVvnGX7/fw7dv9OD3frbpTPXyhwU
	 vvMUTVvkpzhotb22JduUWe1zodAE3IG0GKLnCwXDScjdlhDSaVfREz8fCZUEKBE3UMC9a
	 A+AXXUTF8eBUxAHhAKOpeqzb/aCgmQrHOQqdQqwh/wNbXIU66oyTbJjjwgABNdosGLDmV
	 IFuDNUb67UNx92uHA/X9yiQ20tGb5PHvD2/ozw+NpGYuIVy4Wii4NEwx21WBr5IC9VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030168;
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
	bh=9yKCqohHxY6h5jhiEc2s/bdBRHi6j85SuENsBUPgG+Q=;
	b=rTyiQNPZOGuUbV9u1H2e7gJfeJQiN1grfHS7zMngWWtCwI0wtL+ZZ3VBF+Q02icCDM2B
	 5Gs7zG/XG3FCf0BqA4q3JPeW8jNHk4KbkcU97XOwfnXgMCAYv7313IruggMKa4fSFJyM/
	 /Wq9/AGxnuPn0vqM59ojkdGcSyIAxz1c4F8nvFqWRrGjFdnAnBGynu2FsfIGoPXk9mU2B
	 OAPpqlt9aep/C3YiGEzVeQaFeuRZ9GVVKiTpfbFkKVC4mbTo8RGg3UZGdCHbwkC+8o1R5
	 p71WaATExK/wasNV2XQfEr4UU1LgU3sioWvBfgTAta4Fq+oxZFsjJArYxIr/ePNlRxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G91SjS8o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.27
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012027.outbound.protection.outlook.com [52.101.53.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773B8606A31C;
	Mon, 30 Nov 2026 09:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 773B8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G91SjS8o
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w5ZLNzafe+/5Xn8OOomfkLaGgXpam4b6/RB+1Il2JP7qLt+QURryFfsR3TAp/nUV4KB6rpbU85yQUF73ftRjCC1NSdwg8ybvAGrcZJI0KLQqlw42Xt291i+g56YPw5MNSoC++JMRzMZ4JUGkvmq2BoiyMjIzzj1sPvj9+AIJzgxf3kVZm+V5OOSRUBbTCe9q4Qg/8N7jKvKZuG3LP0DSHez5m/R4JAc930MCSSQsegqe74H1FYK86/uvdvQBU0OHtFD/+48sdgUnwiOiD9+KFs/n+jRD6gm1eBNTJujFsOPOrt0Boc90XdSvVu9GUK4ju8coHvg7qGqtAYvN8zvgtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9yKCqohHxY6h5jhiEc2s/bdBRHi6j85SuENsBUPgG+Q=;
 b=j63Iwq54tEoWobFSwTLIcl9BXBNW5+IivfmTGxus5vnnt/S/32HAFMKdY4Gqkp4d1ja2fc0B79vimLB6fCIF9lKhsIeiI43RxCWcDynxNrr/FYUVABeN5bOLxSMO4rKjh/+bh3RjAHYV9H6Jc5oA8OCWYc9lk9aK5P/zDpXM8i4lPqfOXZJds8eLwgw9tlaHAUSgyzR7jBFKoY+AusRiEmk1wO3lCOaN0mu0N5ZS6fiw29jpFtO2mTfQjkLLNYDWDCFaMXQq3U2qTZGXi435Yi7bRcn19VAWPem8Ia4YIAv57gxcwmlYc4nMX2G3nM1dYh/1xu/vfIgAOZRrGQL/Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9yKCqohHxY6h5jhiEc2s/bdBRHi6j85SuENsBUPgG+Q=;
 b=G91SjS8obtgoS14dBlFTJVcejE1YuJMVDl2eslNhydGbEBpl4jH6UM2ClX6M3ICdRPX6H7bUxJpzIiaZx6CTApIUYIwOlILSoehM5t5G8Vyjw2qNiLbCNHFJlA/Rdtj3A37XpaNXyNLnUpOUX4/L+6wSekg35UbIraKNDEQonAM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by CH3PR12MB9252.namprd12.prod.outlook.com (2603:10b6:610:1ba::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:16:04 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:16:04 +0000
Message-ID: <6b7dd82a-54e9-41b9-884a-6df63c0a01cd@amd.com>
Date: Mon, 30 Nov 2026 14:44:50 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] ASoC: SOF: amd: acp7x: fix S4 resume with ASP
 carveout firmware loading
To: sravisar@amd.com, broonie@kernel.org
Cc: alsa-devel@alsa-project.org, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com, yung-chuan.liao@linux.intel.com,
 Basavaraj.Hiregoudar@amd.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Richard.Gong@amd.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 sound-open-firmware@alsa-project.org
References: <20261130090246.3653208-1-sravisar@amd.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <20261130090246.3653208-1-sravisar@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0282.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21d::7) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|CH3PR12MB9252:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ebde770-bf23-4fc1-5448-08df4ec28ef5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261022115727099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	LCjCkGan0avCNdYFoIzdVZAMIp0Mads7yRhDr6gZ3qpl8l1Yhn1tshMJCGf3lbHEUT39JS+b2j3grrqeRoXzIlZRFDzYRGycbqawS9fV0EESIuG7MYMZn8CVMAY6VJVAnXtYp/acDptUzd+cMlKyrqJE3cea9bqA2jp9SWgpDc8Iw+cGAcyeMrM7bfXkOrQmWzpW04BBhlVej2bk1R9uSXJ3YA43MtQc5OCYLoUJlxlG+OB4opZO11w4I0BlzunDaCIGJpIgMnDgAy0hdmg9x+QY5cTZZkjrPM6Q+IARAbYDkf/oOVSLXGJWoW8O3d2KMlS/PzXseOpFb7Q+q+58I3te8n5PmBWZkZXa2h+SqXCEboqTUeGhj3GJ9maeMDouD7lzXOMvx3Y/hIrGaj5Q8HcA4sRRre9FtyPibIRT9wcxVDgJ6+3oVaNGzsZahrvlMU++xDCYnC7ABZCmyqPSo+s6aambTymhTxAur8N9k49nkEZ6/V6aIG+kT0pgY8IJ5kmP6lFjsVvH+TuSs6L1dFLGpwgvVqyUq7DQCXvH5j69LBoVFhyDV+mk+L9M5kB0d1JAgpubWFgKDVy2CHVdK1A5NPhx1YlgkyavA05axDLB1yhjyL7ff8RhSueeQzNZ
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022115727099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V01PNlRQQ1NIR1ZoejFqanowMy9BbVFVVy8rTlBlQ3NRLzZNbmRYZk15T2E4?=
 =?utf-8?B?WUxhc2MxOEZ5SVVWRXpXYVg0TW1SV2psVjFCWTNKaEF4MHg0clZUbHJyOXFh?=
 =?utf-8?B?Q2w1em1xbDcreFQ5ckJiSDB5TVNrL1ppeGFFTnI3Y3J3Q0ladkh0SmxUTFp5?=
 =?utf-8?B?THh3Y2xjUWhlZk5ZdHBFcEJ2UStmQlJMbG1IdXRETXVJMjlwRXRzQ1BVQm1k?=
 =?utf-8?B?Z21RODlQcXhKaWpqNmI0b3gzc25IRnU4c2hoWEFmcmZrVjVPbjRqUDdQWXAz?=
 =?utf-8?B?RWQzNmVSUU9YMUpJL1kvWGdQNTFNSlpiSmtqVFkrYnpxSzhyRE16R09JcFV6?=
 =?utf-8?B?cERGZGwvL1N5TVZ5R0lqMVlTMCtONXRyV2FqZS91bjlMbTlsbXMzOUlNNGlr?=
 =?utf-8?B?K3VhcDRuVVdtTDlPSnFHTk5BeFNHYnpuREY3NFRiWkhjZmU5SWFQalk4V25K?=
 =?utf-8?B?REkySXBKTzQ5VzhIaWJEVmZLUXpSZTNOekhvci82M0Z2V3NheUdZaXoveUl4?=
 =?utf-8?B?WW1aQnZXd1hMLzVUN0hiT29GaUtHZXJIZk16dVBhRStjY2YwNUU5WUVZSzd6?=
 =?utf-8?B?MUttQW1JQnQ1Z0lZSmJBR3BJS0FFVk1NendNQ1UxTWo2aTE2ekp6cnlzS3Rh?=
 =?utf-8?B?YnlTek5wR0lPemw5RDlXRm1rT2diS1JZeVYwZC9Ga2o3d2FUOUZpZGlOVXMz?=
 =?utf-8?B?Rkprdndtd0dWRTk2UmNRbXYzMWduZmhzc2dhaDVFb28xakx3a0VTbWtvYXVU?=
 =?utf-8?B?d1g1bXcrQzUwRXF2VzdBL3VyU282aUVRaExvUm9JYW9uME9pOEExQ0hlSFUz?=
 =?utf-8?B?Ymh3bEVGWGxodjRUVUI3N09jSDI5Y0ZacitHUFBVQ1JZeGpXa1FNMVVERXVs?=
 =?utf-8?B?TTV2bFkrR1BqeW1laGk1RTU5R24yZXJSWUs5SHVrVHJYdkozOGovMytncFA4?=
 =?utf-8?B?YkFselo2UjFBcnZHMWtNNGJWRjJLOEtHTHd1V0I0UUZuUnF1MnQrakw0ODQ1?=
 =?utf-8?B?K1FTdzFKTGN4eWFkbFMyaDVDb3c1cmdUK3R2QWt6RVBzQ1dIcDNsYjNJa09R?=
 =?utf-8?B?TmJwRWJsUFd5ejJJOW55TlZ3MUtHcVVDQTBGS3BFYzEzK0tGZjN0ZHBlMWxu?=
 =?utf-8?B?MEJJZUg0ZGt4SWNTcUxzSnJNQy9GTkx5REp4QndXRk5Ld1NNZC92N1U5ZEla?=
 =?utf-8?B?V1FwV0FhT21vZWdMRUFZcnRTK2lEbENrNUcxczBJRFQ4cVc1VUF3aTVpakF3?=
 =?utf-8?B?NXUrZ0k0cDRrZU1MT0ZvalFHdU5OZjlFblI4bDErQUx6S2FwcUxia3BDUFdT?=
 =?utf-8?B?bElNbnRhbEdtZzlkQUorSlVpYzdaNHdyOVFGRUdkei9xd1NNaXUwZk1QaU5I?=
 =?utf-8?B?VldPSzlhMWszU2k2U1hySFh1Mm5ucCtFMWN0VDNDOVBhRG5JeDc5WGFzZko1?=
 =?utf-8?B?U1ZJaS9DY3dxbUQrcENkVGluNDNJeGdFbzdLSE81RzN5YjV4ajVpMU9pMEZJ?=
 =?utf-8?B?ZHNxTm9LK25SWG1ES09FWk5CVUNlaUExSURmMWVnck9hd3BsM1Q5RThUUlpB?=
 =?utf-8?B?d2phYjgxMmNoYUFuMlFLbEpnRG8ra29pbnZuYklFNk1XRmtYSUxPT3llektq?=
 =?utf-8?B?TDZXbVo2eDRVekVjVVB4cVMvdG94Yk9WYWVhQjdITlBIQ2EvMnl6RUpKNzZh?=
 =?utf-8?B?blV5REpDd1ZKQS9Pc2o3YnJ5a3F3RWNaMWx0R2pyTHBNdlFpZmM3dEFuRmFZ?=
 =?utf-8?B?MzBvbVM3dHNvVkJneUtITFFVUCtLekpPa1VCanBrelozOUtNRlZhOEFqTFFv?=
 =?utf-8?B?VTd0bzVuZmFjMStwT1U4eW5hQ0dnRVhHSmIreHB0UUxKclNoR1lsbnpmd29o?=
 =?utf-8?B?WW82aGxzQ003aE9zcUpIWm5EQmk5UllSTWUvdXVPNHFSY3FsOVVXQVZVRkJV?=
 =?utf-8?B?eEJZUDlZSWMxenBXZ0dPakhoMVpaVVg1eW5GVFJaOElLakM2WUpVcC9tenc5?=
 =?utf-8?B?SHRPZGg2KzF5U3BBNFpwU0pBRFhOWldXajhDTFZvS3FUOUxDV3B5Wk9LUWdY?=
 =?utf-8?B?ZmtyeHhVM3lmQ2ViR0UzTVJEcy95cmhuQVZQMWVid0JSUkZnK3YzdkJ3enNQ?=
 =?utf-8?B?aG81RWlrRlZaVitkT1hNYlBzamllcUZoVzkycEVDNEhJbVQyeHBCaCtGZXdt?=
 =?utf-8?B?bkI3eUliU08xdVIrL3dVaVpUS3NIRGpGZ0crcG9tdnF6MnpiVk85ekhUVW4r?=
 =?utf-8?B?b2dzc01wV3F4V1JHT0FyRGNuQ2xGS29DTzB0UTRuK0VpWXpXMGRkZS95TFdh?=
 =?utf-8?B?WEE0ZDlPUW9ZcW5kbUkyak9kdWZVSW1vbEhaS1p4cldpbTE4ZWptdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ebde770-bf23-4fc1-5448-08df4ec28ef5
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:16:04.2742
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vz+8J7R3HNm/OuebYuHEgQFq0kvDxhiNbll+k6JtWmtbpjOgBbvZz10ZGpDw7nFh7NhMKY4EutlfXZBloOm9+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9252



On 11/30/26 14:32, sravisar@amd.com wrote:
> [Some people who received this message don't often get email from sravisar@amd.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
>
> On ACP7.B/7.F with signed firmware, the DSP firmware is loaded through
> the ASP carveout in DDR. The carveout loses its contents across S4
> (hibernate), but on resume the loader still SHA-DMAs the image from it,
> so the DSP fails to boot.
>
> Patch 1 enables ACPI target power states for ACP7.B/7.F so the driver
> can tell S4 apart from S3. It does not change behaviour on its own.
>
> Patch 2 clears the cached carveout firmware address on S4/S5 resume,
> forcing a full request_firmware() + VALIDATE_IMAGE reload. S0ix/s2idle
> resume keeps the fast path.
Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> Changes in v2:
> - Patch 2: clear fw_code_carveout_addr at the start of resume for
>    S4/S5, before the SoundWire and acp_init()/acp_memory_init() early
>    returns, and on suspend if the firmware has crashed or failed to boot.
> - Link to v1: https://lore.kernel.org/all/20261125053843.1611378-1-sravisar@amd.com/
>
> Siva Subramanian Ravi Saravanan (2):
>    ASoC: SOF: amd: acp7x: enable ACPI target power states
>    ASoC: SOF: amd: acp7x: reload firmware from disk on S4 resume
>
>   sound/soc/sof/amd/acp.c       | 11 +++++++++++
>   sound/soc/sof/amd/pci-acp7x.c |  2 ++
>   2 files changed, 13 insertions(+)
>
>
> base-commit: a6c7e545d8abac8ad0b48da4c8b4ca5ef8ea8eda
> --
> 2.43.0

