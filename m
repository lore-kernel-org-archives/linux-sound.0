Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798303685;
	b=svhw0c8Q/EQuCBA3ODwPR9CLNh3gdNpWNQ5axVEOt+P6HEBw0bBd9+MlWWk2volo3lc7
	 lfFCXSB1eYozDvo/zqFPr3O/u4lRAFLKKNdEJBjclu59FMG/czXHqPReQ8OijGdUKw6X4
	 LgE2DQm2BDWHH4lL+2nr2j1yCnKxgugYNeVcAK/xbUIBrM/jIlGOanuKDBTfeZjnfO+Jh
	 GBSYMT+VChG0hNLUjtR+DzAzsuwoTt04dTuCbcAHQkFrrYaYTtd1BZorf/zPh2hsgpon/
	 7Rd4NMgyhGmYdRJvCyhyog3fc5eYZKVw5bX9vyZRIKD8gfq+1/2Ko57L5eJ1IV1nDKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303685;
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
	bh=Mrdf7IcKlLE59hw8ymbyk1sXYnFypEVype+NbsRM/a4=;
	b=CmILkdnXFuDysKS6cyKuNsAy3cs0RpJyQOxx2ww4EAoaFyfFScdW+mq888mrpdV5pArU
	 MkbU8Fq3SSgqAV3HrfWmauoji7dyRIzDp4BBCGmgYClTIsDURJPV4Jm2hm2cTardXPHis
	 4a5bzUE71cJNkAojEhibtrepVnpUfs20JcdeHRpxuJsTGuXwQXuAkBDpB4MItbYX53JVu
	 aceF0rh7WraAeQPb3QzyuwU5L4l3/MNpNGV2oFhglXA1GjJqRyFobhgbD3ypYlbYTuCeg
	 lpbjh+IGqpzgEgTcesm1+gG8I+YH25NV/xu9abOjmgQR6quhJ0QIpLSUPMhL+lZjBpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MsCu5tAu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.11
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012011.outbound.protection.outlook.com [52.101.48.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A275606A31A;
	Sat, 26 Dec 2026 16:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A275606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MsCu5tAu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RqOw32DYYFBahj4yj1Uvv2BWYVt9DX9WcTEqcDuKzPU+KEbwpJ8NRSpRwVnfer8WhUEoFLhHOxnAHAkoKG2pAU/RPqGSXpfXaSf4+xAWnsL5U4/2Nuj4temnmF+OhkVFnI6dbbJU83MoAmVuq+dV4MiPZbKqafuvnmFezqiR76UBNcy/3xdypsR3IdpaXMoxFNq5bieHQv9RIhvX8OFBVKpwFgQfE5OqVIE1xCXDKCbj8GCa062/SBPo5d/xDDyp2ts3DAr2RzcOkNctG3KDfiRR+nvl1EKEoFbMCcoJXnp8sKEnNA1tWni9fCNMTowFpnnNlB3tGiYXLEz4ldztSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mrdf7IcKlLE59hw8ymbyk1sXYnFypEVype+NbsRM/a4=;
 b=gM7PHVAL3y56QUHzoYuGKs4gAGs7zRRGxjasdtbHUISn2NrMGj8J8QJrSiEVUKjmomc02l5QgJT9H8r5ITa2WZNs9iNh4u+UX1Ng4MS6V0wvX1kOBW7L3hf8nXx2O+WmawgGIw5u13hoQbZDMnNZ/wx4l7hUr1SUtBAmruFeDXsJ753ssIiQRRJhfNNYCPAsl603i/gLN63a+3TJ6uK3DEFlPOuyTTbQdqvSUpC5rvcvfIjMkvBZdkVzgwI5nW4VTxBNhnqJP1qVGpJ7nvm0fhLMb9Sm1h97Xh0+iNAh0aYG4pccH0a/2AHr7a8GqSPcubuUBkl18v/26YEav20M/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mrdf7IcKlLE59hw8ymbyk1sXYnFypEVype+NbsRM/a4=;
 b=MsCu5tAuV/kxTizGcqjAecg2GibT9BFobVWDZScghvtMJWjF7JOF9Ddxld9v3wQFpUfYGf4cUutU/3tnEaOB5lhVo366gTSY7dMVAIWQNoztDFUJak2ra5QWpwySZjn4b9An0WfiI55wRwCS/jzGCSbmY2MPnTxuKtJolG75VKM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by DS7PR12MB6312.namprd12.prod.outlook.com (2603:10b6:8:93::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Sat, 26 Dec 2026 16:48:02 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 16:48:02 +0000
Message-ID: <b2370e0d-a697-46cd-92f1-9ddbdb894fda@amd.com>
Date: Sat, 26 Dec 2026 22:16:40 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 00/11] soundwire: amd: introduce hw_ops dispatch and
 split driver into revision-specific files
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 Sunil-kumar.Dommati@amd.com, venkataprasad.potturu@amd.com,
 Syed.SabaKareem@amd.com, Mario.Limonciello@amd.com, Poojitha.N@amd.com,
 deep.harsora@dell.com, Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111137.3576904-1-Vijendar.Mukunda@amd.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <20261217111137.3576904-1-Vijendar.Mukunda@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0249.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:223::10) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|DS7PR12MB6312:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b4cd088-e270-44ec-59f9-08df63700168
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|22082099003|18002099003|10067099003|261026121527099003|261021123027099003|261022113327099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|261102124527099003|261102123227099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	ubi0nzcgoKKgE/r3u69CxyrYtQXREazp2cnzcozzV2/QrR/1OF0GGfcrm+41ghq+9Yjn66q1oCGPlxt4cQnfrrCuT33i4FSZwq67xsxzqKGcOMFYkhRXjovmxkWfVr8OZjqVpgYrVnO6J+kL/HGmP/BDzbnbkQOMrCvqTco6j9HJCl6v9Kmn4xt69QuLrCO5a9Qc4PlI/saNfdo4zy7vF283i3CdPpDWYvk+fIgjA890ubAtySPhRTQ/XC42hO3vYre5wr5MpAse8kM4JIGOnsXWiVvmTRcnF+wkAyeyTdhVnOjZKQJtO8631XZBxnoQbWrX2TsOyxMv3zBL98UAaxGXgCe900O1rXzxXv5gIdj41lReJsdDqk3Vvs74tJxVd75fDRrNFYfMgti5cXPFTtNstIdnIeWJ7c5yZwBTPRI2UiP2w9sb3riDUBhyXe1JPn+m/VB+zZ3DGmGd9F8KtE+BEdY+1Gn3WFhMURulY3PdZGEcpPgiPpcVjbOEZ7/H+FT1PQcJQmmIOnzPlmBGYo0tU/2G7I1QycxdX1wlAs0r+YiVp4eOQsJtzKNEo7YvfAXQSwubGBadyufnCS4Sl4mAe/+rLeBYbj1S3G6PFkLnRwF+qXlV9RfVPFo0aXHh
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261021123027099003)(261022113327099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102124527099003)(261102123227099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UUhuVE5UZmVseVZxQUdWbjQ2aVNhdFRhN0M0VHNNb3RzVXAyTTFRcEh3diti?=
 =?utf-8?B?NWdtdVVOUHpRZVJXVkNLZVUyRWF0dW9ua3QzUWdqYlJ6TTZ5UW1LTkdSc1Jt?=
 =?utf-8?B?SUx6RG9UbjBydFlIQ3hLck9VSzdHWGZQRXhUWjhXUnQwOTg0dFJ0ZjVwNXB6?=
 =?utf-8?B?azM4RnYzZDJvWitlMFdEYjdxekRYRnJmU3ZnbGxXd09YZFJFNDB6TEEzWmMy?=
 =?utf-8?B?TDRaZ3Z4UzRLUjVSWngvVjlkdHdBQVFTM1dOZzN4aTBLc2kxQ2pXbzE4emlS?=
 =?utf-8?B?SGFLQUV1MVZwSlYrVXdPZU5vNk43NS9kTmYyZzd6d0VYMnBCM1R5MFpPdEZT?=
 =?utf-8?B?UUMwNDBZT1ZlY1ZsME5vMCtTRXNURUZTcllIRzlHdXIrb29iZ1ZPNkZIbDhX?=
 =?utf-8?B?SE9rOGs4M2RzcXExN0dYMTlpaFp0Yzd6TVIyejg2ekFlb3padzY2NXhzRGRw?=
 =?utf-8?B?NmVhVjZiZXBINWJzRWdxMHp6M2R0emlRcG5HWjFaRXNEOVpTVkdIcUhGaXND?=
 =?utf-8?B?RGs5TVZhTDI0ZC82N3RwYmk0Zys5NEpTN0E4eS9LbG9tRnJtSmFjUkczb21E?=
 =?utf-8?B?TXdDd3FQYThEdzhkU3NKQ0EzMGZvOHVydUlLMWZUaU0rU003SE1ickZPaUVG?=
 =?utf-8?B?Y1ZEK1o0R29rbndXaHh1UWZyTmpIOFhLdzh5bE9EU2FubjRCRmRQWHVhWmpF?=
 =?utf-8?B?V2FyTkVrMTdubDdra2ZLVTNqd0xLWkRkckNqNmI5OHN1WDhVS0JZZkhmVkE4?=
 =?utf-8?B?cWlUclpZQjYyb1dqQWxucmZvVTVwMzFpUFgzemlIU3hkb0lLTDJmVXE0bHZF?=
 =?utf-8?B?TVNwM3pmSG1xb2VqWVBLSUU2Um5HTndXNVdWUHgyRmNnYmhnVHN0RC90VXRS?=
 =?utf-8?B?RDJRSGZFK3JLZTNmSmtBcXV1anUyZUxWbzVVbzc5MFN1YjBFMnNpN2RZOG5U?=
 =?utf-8?B?U0pqNHNxOHRITk5NVjFDaFovZVBiejh5Q1Fqa1FwU2VJaW9jTXVyQ2NmTDFi?=
 =?utf-8?B?NENPSktvRSthM3pZOXpFdUNNck8rWUdRYjgwKzl1TWFOSnlKaWdoUVdnQnVa?=
 =?utf-8?B?UVhMY2xyejdTMG1jTGFXUllmT05LQk5WRXUxN3BWMGt4YkFETkV3V3kwMlVJ?=
 =?utf-8?B?V2V1aDB2SVEzMktJc2JKdXlzejZkZFFxdU11WVBIdVJ5cmtQMHJ5aEltUTY2?=
 =?utf-8?B?VUs4K0hEMDBWNEpEZzdrdnVEQWZUN1IxNktlWG1xQmV3YmZXMXN3RXlSOHlH?=
 =?utf-8?B?cVdwSzVDWk12MnFkd2F5aFpibElwQjhkRm1JME5FZXpoWlI5RkxkbXEwanR2?=
 =?utf-8?B?alU1VW93V3hGUE44bUxadzhwdWJVeE43UGdpOE5MMHZxTkxRelBvK2tRdlJI?=
 =?utf-8?B?UzJ0Y1hrV28zMzdwcWd4RTArNGN0SlV1NDQrblZYM0UzRzExd0FKZDlZWDQ2?=
 =?utf-8?B?VHlJblRpaXhiL3dmNUZ0QjNUL3ltZnZETWtHZXZnQVVrc2R1UC95amVTTEMz?=
 =?utf-8?B?cmxKd213R3RVSTU5Rjlxd1NuNXg3K3FRK0VOais4Wk5KYlgrQ29xSlZqZHNk?=
 =?utf-8?B?R0VxbERxR01QWnRIT1VIL3hsQWxlQXQ0K2o4RGs0OGFUZTd4dkJsOXFKK1dB?=
 =?utf-8?B?eCtOU21uSjcrS3NoVHF5TmhNNDgzanhnMlAyN2Y4ZDIxbmVNU1AyakFpOU5I?=
 =?utf-8?B?QnZjbUtmdFczS0dxQWZEc2xnbW5qdmNza3VjNU5OdWxaNlBBREc1RHhBZncy?=
 =?utf-8?B?RUQycGUvRW5mUElhQUpVTDF2b1JwYlM1VkFlejRUNHBjclBZRXdtcGZJTG1U?=
 =?utf-8?B?Ti9MMzNyUWpZVUs1bnZ0bkpyVmFCNzJCQVFvK0tCTXU4YnZac1B6d2hGb0dj?=
 =?utf-8?B?Y2hQOHJCeTNFNWl2Rm5yendWWkNialNZandBVWpkd2FXM0I2QkhjUDZBNzNO?=
 =?utf-8?B?SVllVitUMXdtdjF6YU1vcTZxQzdGUDNWdm1Rd1F3cjJyTmJKUHJDdUtxU1Jl?=
 =?utf-8?B?YUlnTklidmZ3cWN2THIxTGthd2pWaXN2cXZjYjJLUHc2RWloc2U4akkvenhR?=
 =?utf-8?B?a29sbUFxREFiMEFOYzZuZEVFYnFEK0Z5SVZOMktEUlBsTmVOOVF0eDFJOWZW?=
 =?utf-8?B?b2QvNjllaU8vR3BuMjlWNXFKQU1YVVpxQzhmZ082S2dLcE5Hd3lKcFcrRE9t?=
 =?utf-8?B?REpuczJiUVBYcGJoYVVWRXY0NDNFdnpGMFdOaEhyM2lWa1o3MjZCd1U1SEl5?=
 =?utf-8?B?amFheUNpUTZuVjFtYVFPOVVzYzRDUEl5OWt3TkhJb2tPQTNabEN1RVNsQlJj?=
 =?utf-8?B?RnB0L3N6NnQ2Rms0L3BRSmJvanhQVkE1dElORTJwN1pZSnZ6WkxuZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b4cd088-e270-44ec-59f9-08df63700168
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 16:48:02.3918
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TaUkdmrIyx6kS1x4Dk2COp7rBNPBmDZ0XrtlKRoj1+BkQZ/cRCtRAQHGf3W6ZSQQzHNSVw+EzmWHSk4auLgRMA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6312



On 12/17/26 16:40, Vijendar Mukunda wrote:
> This series refactors the AMD SoundWire manager driver to replace
> direct calls to ACP6.3-specific hardware functions with a
> function-pointer dispatch table (struct amd_sdw_hw_ops). The goal is
> to make adding support for new ACP revisions a matter of registering a
> revision-specific ops table rather than scattering switch/case
> statements across the driver.
>
> The series also consolidates probe-time revision-specific assignments
> into explicit switch blocks, replaces fixed-size arrays in
> sdw_amd_ctx with dynamically-allocated ones sized from the ACP
> revision, and cleans up a few stale symbols and redundant
> initialisations.
>
> Background:
>
> The AMD SoundWire IP block was introduced on ACP6.3 and is shared
> by ACP7.0, ACP7.1 and ACP7.2 with minor register-level differences.
> The driver previously used a flat, hardcoded naming scheme
> (amd_sdw_*) with no mechanism to swap hardware implementations per
> revision. The amd_acp63_* prefix and the hw_ops dispatch table
> introduced here make the per-revision nature explicit and provide a
> clean extension point for future platforms.
Hi Vinod,

Could you please review the patch series?
>
> Changes since v4:
> - Rebase on latest next branch.
> - Link to v4:
>    https://lore.kernel.org/linux-sound/20261117071927.830373-1-Vijendar.Mukunda@amd.com/
>
> Changes since v3:
> - Rebase on AMD SoundWire fix series v6 (23 patches) in place of v5
>    (25 patches); all context lines and base commit SHAs updated
>    throughout.
> - Patch 6: expand @suspend_runtime comment in struct amd_sdw_hw_ops to
>    describe how it differs from @suspend: runtime suspend arms
>    host-wake interrupts so the hardware can wake the host, whereas
>    system suspend disarms them.
> - Patch 8: drop dev_err_ratelimited() from
>    amd_acp63_sdw_read_and_process_ping_status() and
>    amd_acp63_sdw_read_ping_status() for ping-status timeout; timeouts
>    are already tracked by the cache introduced in the fix series.
> - Patch 9: keep amd_sdw_fill_slave_status() static in
>    amd_manager_common.c; remove the declaration from amd_manager.h
>    (the function is called only within amd_manager_common.c).
> - Patch 10: use local dev variable in dev_err() call consistently with
>    the rest of the function.
> - Patch 11: drop the second switch/case block from
>    amd_sdw_clock_stop(); ACP_SW_WAKE_EN is valid for all supported
>    revisions so the wake_en_mask write does not need per-revision
>    dispatch.
> - Link to v3:
> https://lore.kernel.org/linux-sound/20261107161345.3411491-1-Vijendar.Mukunda@amd.com
>
> Changes since v2:
> - Add patch 10: guard DAI PCM caps by acp_rev in register_dais();
>    replaces bare stream->rates and stream->formats assignments with an
>    explicit switch/case returning -EINVAL for unrecognised revisions.
> - Add patch 11: guard clock-stop register access by acp_rev in
>    amd_sdw_clock_stop(); replaces open-coded accesses with an explicit
>    switch/case returning -EINVAL for unrecognised revisions.
> - Patch 4 extended: also rename pad control helpers introduced by the
>    fix series (amd_sdw_pad_ctrl_supported to
>    amd_acp63_sdw_pad_ctrl_supported, __amd_sdw_oe_update to
>    __amd_acp63_sdw_oe_update) to the amd_acp63_* prefix.
> - Patch 8 updated: rename amd_enable_sdw_pads() to
>    amd_acp63_enable_sdw_pads() in amd_init.c; the CLK_STOP_MODE path
>    in amd_acp63_sdw_suspend() now gains the same interrupt-gate and
>    work-drain sequence present in the POWER_OFF_MODE paths;
>    amd_sdw_host_wake_enable_by_rev() is called in CLK_STOP_MODE to
>    disable wake signalling before clock stop.
> - Patch 9: commit message reformatted as a bullet list for clarity;
>    amd_sdw_hw_init_ops() dispatch wrapper documented explicitly.
> - Rebased on top of the AMD SoundWire fix series v5 (25 patches).
> - Link to v2:
>    https://lore.kernel.org/all/20261013100306.2921771-2-Vijendar.Mukunda@amd.com/
>
> Changes since v1:
> - Patch 4 subject updated: "rename hardware backend symbols" (covers
>    functions, op-table instances, and the register-offset constant)
> - Patch 6: removed the forward reference to "subsequent patches" from
>    the commit message; dropped WARN_ONCE guards from dispatch helpers
> - Patch 7: commit message corrected; #include <linux/workqueue.h>
>    addition dropped (available transitively)
> - Patch 8: amd_sdw_hw_init_ops() now uses a static const
>    struct amd_sdw_hw_ops instead of devm_kzalloc; amd_sdw_hw_init_ops()
>    moved after amd_sdw_manager_remove() with a forward declaration before
>    probe to resolve ordering
> - Patch 9 (new): splits amd_manager.c into amd_manager_common.c
>    (shared revision-independent functions, analogous to cadence_master.c)
>    and renames what remains to amd_acp63_manager.c (ACP6.3/7.x register-
>    level backend, analogous to intel_auxdevice.c)
>
> Dependencies:
>
> This series applies on top of the AMD SoundWire fix series (v10,
> 23 patches) posted at:
> https://lore.kernel.org/linux-sound/20261217110108.3531886-1-Vijendar.Mukunda@amd.com
>
> Vijendar Mukunda (11):
>    soundwire: amd: rename AMD_SDW_MAX_MANAGER_COUNT macro
>    soundwire: amd: allocate pdevinfo and sdw_pdata by ACP revision in
>      probe
>    soundwire: amd: allocate sdw_amd_ctx pdev array dynamically
>    soundwire: amd: rename hardware backend symbols to amd_acp63_*()
>      prefix
>    soundwire: amd: remove unused AMD_SDW_MAX_FREQ_NUM define
>    soundwire: amd: introduce struct amd_sdw_hw_ops dispatch framework
>    soundwire: amd: dispatch irq/work handlers to per-revision functions
>    soundwire: amd: populate hw_ops and wire all call sites through
>      acp_*() helpers
>    soundwire: amd: extract shared functions into amd_manager_common.c
>    soundwire: amd: guard DAI PCM caps by acp_rev in register_dais()
>    soundwire: amd: guard clock-stop register access by acp_rev
>
>   drivers/soundwire/Makefile                    |   2 +-
>   .../{amd_manager.c => amd_acp63_manager.c}    | 936 ++++--------------
>   drivers/soundwire/amd_init.c                  |  54 +-
>   drivers/soundwire/amd_manager.h               | 259 +++--
>   drivers/soundwire/amd_manager_common.c        | 809 +++++++++++++++
>   include/linux/soundwire/sdw_amd.h             |  11 +-
>   6 files changed, 1238 insertions(+), 833 deletions(-)
>   rename drivers/soundwire/{amd_manager.c => amd_acp63_manager.c} (53%)
>   create mode 100644 drivers/soundwire/amd_manager_common.c
>

