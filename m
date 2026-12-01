Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796103624;
	b=TN2aB2rhcnRACFwQOL2ZrapIwoqXhd/Lra51M0E/tdaXB/hQ6JvIwUyFUd1amWmXTBil
	 QKAfDgwk5eyODwbcuWy4rKhP9b3nhsAm91sK4ixeRmvG3JdKRNzOGHvwKqHnAB94gdKXm
	 xzJ30lhuhed84f7cfc2EijGPLBxdn0SjuNbI4tLs4TZYcC5FVJtp3aOxT9MO6Nf15wfsk
	 FJMXrkQPlGMoOzIIjzVLz6SLFlMyFaTvagiNjFix40V+9yVcHqGi8lMYMRwC08nblvKrk
	 WFuYvVARAsEY4Hqq+fqvldDF7uJLqk+yD3Snim/yQbBe5ybbe3XM6NKM15k9acHPmaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103624;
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
	bh=Egdok8Lg+DUuYg2QJtp+sOKjybmI/EpLWBt6fC2tyYY=;
	b=Ux04l6C7EkXOhaRIuhxjfPSns2l8XfI2gO+aBeXxQS4zZhoLXSTgp/cUQwuLfXGgxg22
	 TtttKPMJeQmJgOaH608Ojkn6/J9+THAgS0N46nGJLzn43quxojzDsHNA67m79x9Erb6nh
	 yDhEAKdwa6tgSMd7M6yxHOvhPEAPHS1spVbf/yi76w4P4lgIvOZVdqj9GxCrP0ho8ruRi
	 BSj25E/74GqoO3im/wa4RFosYEEFxs8XWiTfUcW3Ej4fb+qYWdJF+yhNqE5APRWZ46+OU
	 cL8WD2TmOMJZCP4yGu+xJBAXDSjjhR/lEf9MHQMHvk7H7zOJx2OjTVSOwyy/DgwCfLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Yzu/LvAS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.40
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010040.outbound.protection.outlook.com [52.101.46.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC16C606A320;
	Tue,  1 Dec 2026 05:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC16C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Yzu/LvAS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hKGiSpB7Q0QuzHc2UCD8aqGGAavIBPP5K7TiMubv8Go/6sxa6kHKciZdIci5zUzZfW5TM0xNSEgNgKYUypiwfaJoZBigz4aQmeBvn4z/Mc1ECjxMSk+Ypue/s+x0HnyojgzNhZ+DOeqER/iY61jjRHapq5wptlui0sIOAVkyYPot6UatLYCvbx/JgxBiX/f7N2bbSUrf1iK22usp1Qnholpp2hwGPcOdf297ud69DQRWYnCpLVQcq78yW+EVkPRVcjrx4bYiMM9hhIif2VdNZiP+ZK8TFJg3bZybuEEQs9r78OGQN1g0GMUJJea3j+8KBNHvae40IlVKiV1MZyHUUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Egdok8Lg+DUuYg2QJtp+sOKjybmI/EpLWBt6fC2tyYY=;
 b=gSNi3evkqjzGqEaDJrqTgfzTtfWGrdyYQMGlcK29vvdb1LBkebMKoyju7+C6YX+O/qvclo2ptNfUHlyxSEBMPsTteZ5EaucIh2qGeZpznsDGCnEXTU5H68yqrvNHeZasYAZLleQtxKN3x/hb89Rk3Yjwp5fgep2N0O4qVmI0CgqAg4xQOtpBJxkx6d3+651BsLEKoEs33cfblM/J+nR37h4Zc/BMApONu/9Jwxb7ZVpbsooxZMNNm8evq952rPeeG2OnpImV9zq0joGR6oUzBAYXQZXCo/lLIbk8a3yslTVgvXvmTAxzog/RK4S+fIWzsnF9YrVbnFHcmKfPXx2jZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Egdok8Lg+DUuYg2QJtp+sOKjybmI/EpLWBt6fC2tyYY=;
 b=Yzu/LvAStomHxtoEsdJpE+JC2GTrUs9HAo+kHTrkY+nsH+S8a54PRsRYqeojElh0zlr2eF6B1nu78WQd6wIDOjH7yv3Dfa0XbkBDTMBPebX1CVbgqn0yZkZIFpSn6HgQXHBlIdMaNJwBDqrhWF+Y/7dODvaHRrumgLhF0+fYZbY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SA1PR12MB5640.namprd12.prod.outlook.com (2603:10b6:806:23e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 05:40:20 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 05:40:20 +0000
Message-ID: <0d3b3974-e0ef-4b39-8f06-730f31a4b86a@amd.com>
Date: Tue, 1 Dec 2026 11:09:05 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] ASoC: SOF: amd: acp7x: fix S4 resume with ASP
 carveout firmware loading
To: Mark Brown <broonie@kernel.org>, sravisar@amd.com
Cc: alsa-devel@alsa-project.org, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com, yung-chuan.liao@linux.intel.com,
 Basavaraj.Hiregoudar@amd.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Richard.Gong@amd.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 sound-open-firmware@alsa-project.org
References: <20261130090246.3653208-1-sravisar@amd.com>
 <179605566796.253439.12897690593012106755.b4-review@b4>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <179605566796.253439.12897690593012106755.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0264.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21c::12) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SA1PR12MB5640:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ac9418d-c1ee-40bc-12f4-08df4f6d95a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261022115727099003|261021121427099003|261102123227099003|261026121527099003|22082099003|18002099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	BUssx5XIMoj3ZNjpmc4DcBQ7xhwTo1jouVgk8bpiIqnHYNmqKuJS6NjNiy6+5rveGah7nxXoykQle56EKcLGw/OgHrABc7pv5ZFybtZZi4l+M1lmOJFNGP9QbY0bEgDM90uhDs5LE3YS8kIVYa/Ft2XbhESohDKWMARsX4fcEYf/nwWiT/TuzNSsHrnXhmFjNtJYesew4SejFVELRBZuyy7j3Ryc6drkpPC5GVfhpTmx4ygfPLXFWbnSblZrfyDIx0fIZCo03O5/qfmbADw4NpqkX1DJX79FVyoWtQ0s/WXs4q5W9og1f92dwBPQdgiBKZKO+0frknBSH8iqLMUvLeG1Abnrvu7wBFScZl9Ehl5cSUqDrwDeUGtSRHqF8deD9X29OzE95Snz9TntT0TwWfzdHAkqVU9Hq9l8/XKwkJAjO3yEWzi0aWIsiDJ7ZTcKvQzdqGKeQP1PYPNZ4Zl3AIErQiK9j7fbJpkDQX2zCg95kjkYOx6n6f8X2q1DwZEn4J7ggL5OlBWbsO7bZnQ/hMGtZ6iEc6ay/l/n17i8F4Vdu7bhHWQVd4dVSrU5xckIiYkSc4d2mmVs8MxH+uxxElSAA9RVy4I2Flo1P3S3RqY023v9pUstC8ZkB82AiGQfCm8bBHPtx/uyWNrJT9HOlZrm/rD3wFsvoJpAXqtfJck=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261022115727099003)(261021121427099003)(261102123227099003)(261026121527099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eWJxSmVvaHhKdGZySkFpRE5zdE5kbWV5OXVpUXkwL29YQ3piR2dqN3lFOU5T?=
 =?utf-8?B?dmkzTU5XTmswaGpKZ1hTUHRjN0Z4TnlSR3FNTjltZi92MkhPQUFPRDRpaFc5?=
 =?utf-8?B?S1BBRjVvOXZCS2M1VStKdnpvRzFGTGxXL1VFNXZ3N2dXanRsZHBVOU9ONlQ0?=
 =?utf-8?B?VE9wVjdGdVlxMTlNL3owVUN6UFNlRlJSSU5Xa0h4ZGttQmhKVVZMZDBMM0ta?=
 =?utf-8?B?QXo0NkhkZ3pleG9NbDFZRXFVWHprcTRTVjlDUmx4VmEzL2dBdlp3S1FsZXJE?=
 =?utf-8?B?ZllQalYxaitmM1lDRktuVmYvK3dWYmV2SFl3WGc1TktDWGluUnZDZ3ZtVFFS?=
 =?utf-8?B?TUcyL3RZQlJQMWxNbEN5RzJmeElZckZEMUV0VUN1V3U4TVhQQThzUmdkYmgv?=
 =?utf-8?B?dzBBb3NQZS9vT2RVaWZVNGx5SXNjWnBLUXc4djJIS3p6NldKc3l2emhLN0U5?=
 =?utf-8?B?V2VxN1hOWm13NEpYM0RUTC9LTXgzMWNRUVdaQ2VBSDBuSGg1Zng0V052bHJ2?=
 =?utf-8?B?UXhrdXA5TGdqYkdTbnpjUlZjS0YwOUlLb0RydXk5WFFFcjhlb1ZCMzdPRzBE?=
 =?utf-8?B?RkU3eW9jNHlQTWV2aEhLTXM2TG9xcFZtZm5salpjK1BkZkRFTVJEelNETSs4?=
 =?utf-8?B?OFAvQWVUWTl3MVpLd01BbUhTN2tYVDNxWTdOdUQ4dnZkem5KN3h4NjN6T1Va?=
 =?utf-8?B?RS9vMjhHSVpWRWkwOGFyVFJEZml2RWlYNHJPc3VCYlNFaWpORDJrSkpXU2Y0?=
 =?utf-8?B?M2JRVDNoNXJ0Q3J5MWtsby84Z0VTc1pRZ25BRlBQK2lSS2FGd2RtSzVEajA1?=
 =?utf-8?B?SkVEVnpiRm9IVU8yTE1XQWJVLzQ2MWhLQUM5eXVxMFJlZWlZNm5jL3hIZklG?=
 =?utf-8?B?V0I3cm51SzFpZ0hTaUNmQ0pmajRDL2w4NGI4MHRxbE5lM0xTSHNyb3FCZUdh?=
 =?utf-8?B?NEdXRlU4QW9Xd25oVHhzQThYR1pFYzFSN1J0Z05BVGJuOUQ0dHFqZWFBRXNS?=
 =?utf-8?B?cDk0b1Z4cm5OUzA2NGhiWnhxa2dBSTVEU1ZyVlh5K0tFTzJ1bTJONStZZy9o?=
 =?utf-8?B?WkhLTUREYnU2OXk3Yi9OVTMrSGtWcHdYekxzaHpOUlAwMmlob3JrTzJPSEJt?=
 =?utf-8?B?Mm95dlVHWnkyWkhzS01aUGg4MWFXQUdlaWt1WTZjMjJnTEVIVmpCVDg5Qmdo?=
 =?utf-8?B?UXZzc2pDQUJGUFpnM0VNUHB6RFRmYVlJS05tWnZiUXBvTDgzOXIzT0k1VmFr?=
 =?utf-8?B?dHoxaVJVTXh5RTIrKy85RDN0WlpTdStHTWMvSUs1Z3RKTTBVZ3pIRHZLYjVJ?=
 =?utf-8?B?bDRWYUpITjBCMDNOci80RVNpWVJoUVJVQWN3dnU5N09LR0s2RTVNbFlDaUp4?=
 =?utf-8?B?ai9aQWtCZ2pGM2Q4N0NwazEvQU4vWXVpR3hudjJWV0VEWlFzT1JJanl3TjUr?=
 =?utf-8?B?ZjBWR25xUUttWFpyUTJIUTNRbC9mNnhxbXFJT003ZEI0RkxIT3R3a2VDOFhk?=
 =?utf-8?B?S0Y1b3cybXFYaS8zMXRZMHZrWEEvWUdlU3ZBNmRoUWtYM3hySkF3QlBTQmts?=
 =?utf-8?B?YjlQelBNNjRNNHMyeHRxTjJmclhWRGUxWnE5SGRHUk1vZGJVZXdZWVFJbjdG?=
 =?utf-8?B?T1ZReVlaQ3QwWHdsMVZoWDVwZGQ1MkZ4MGZlSkVCVmlnYzRoL2JIR2YzR1BT?=
 =?utf-8?B?UmhBMkJ5cW53aXJ6eEpmczFvNkQ3cFlmbjRvRmN2ZWhLelh5d3pvL0JSKzQ1?=
 =?utf-8?B?REJvSnpCQkxORXpIQW9CNnVuMWFRVnMyL05UdnRWcmFQMXZoeCs0TTc3em5B?=
 =?utf-8?B?MnVXNHhueTVCU0dHbS9xaFVOeDhYaG5HeklDYmhBanNQclErRnZKMWZHNTF5?=
 =?utf-8?B?MWFjK2tPdTdiYU54Ym1LNDRtM3RGbXJmcDlMRDd6V3FpWWg3ZEIvNTJBbzE1?=
 =?utf-8?B?Ty9DL0NZbWRPdWl4N01kcVd2QmhCb01CUFdIZzF0UmhYWHBFVVpKd0RpeTFS?=
 =?utf-8?B?OVJwVHh2RzBlYnFhT0hwVitnYVRHWnpOZWZEWGFMRjd5UzIzSktTdDFJSU5r?=
 =?utf-8?B?aERkQlZobXhHYStnU0xSZWg1TG1VanZWL0JXb2ZMUXJCdW9oRG5JRHd2S2dY?=
 =?utf-8?B?OUVYRTZXRXovOTRvN2U1Sm1SQnhCWm9ubjdZQ1JuSUJqcGN1WmNjdHViaHZv?=
 =?utf-8?B?QWFlQnBFVXhDV3hEUTljTUhwMmdVUW12Wjl3c0xEQkRiSzUzbnZMbmFSYmVN?=
 =?utf-8?B?RVNha2V2d21EMEpRU1pNUzNJVnlZY2NFblFJb25taU5uZnZJVFZWclFMOFpw?=
 =?utf-8?B?eWV2SW1iSnVmM2ZtRXdmTzdONHhFMWNxWVVCTlRZVkxMZGdYUjZDQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ac9418d-c1ee-40bc-12f4-08df4f6d95a5
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:40:19.8562
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vMy7J5QhBig4mleRmE1u5ahowzM0EZD8YL17cXq0vCttV4p9Rkf5pjJtGA/sri77mlPBhpE4Sa7/wepJ3hzubw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5640



On 11/30/26 21:51, Mark Brown wrote:
>> From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
>>
>> On ACP7.B/7.F with signed firmware, the DSP firmware is loaded through
>> the ASP carveout in DDR. The carveout loses its contents across S4
>> (hibernate), but on resume the loader still SHA-DMAs the image from it,
>> so the DSP fails to boot.
>>
>> Patch 1 enables ACPI target power states for ACP7.B/7.F so the driver
>> can tell S4 apart from S3. It does not change behaviour on its own.
>>
>> Patch 2 clears the cached carveout firmware address on S4/S5 resume,
>> forcing a full request_firmware() + VALIDATE_IMAGE reload. S0ix/s2idle
>> resume keeps the fast path.
> I'll apply this but I'm not convinced it does the right thing on
> hibernate, we don't notice that the DSP was powered down since the
> snapshot is taken before that.
The DSP is stopped before the snapshot. amd_sof_acp7x_suspend()
applies ACP soft reset (ACP_ASSERT_RESET / ACP_RELEASE_RESET) which
resets all ACP registers to their default values including
ACP_DSP0_RUNSTALL which defaults to 0x01 (stalled). DSP firmware
execution stops before create_image() is called.

What the snapshot does not capture is the subsequent loss of DDR
carveout content, which only happens after the image is written to
disk and the platform enters S4/S5. Patch 2 handles this by clearing
fw_code_carveout_addr at the start of amd_sof_acp7x_resume() when
system_suspend_target > SOF_SUSPEND_S3, before the firmware loader
runs. The loader's fast-path gate:

     if (adata->fw_code_carveout_addr)
         goto load_data_binary;

always sees zero on S4/S5 restore, forcing a full
request_firmware() + VALIDATE_IMAGE before the DSP is started.

However, while reviewing this further we identified a gap in the
SoundWire clock-stop path. For S3, amd_sof_acp7x_resume() takes
an early return when sdw_en_stat is true (SoundWire was clock-stopped)
since the ACP power tiles and SoundWire link state are preserved.
For S4/S5 this early return is incorrect -- the ACP power tiles
lose power, the SoundWire link is completely reset and the codec
must re-enumerate. The current code takes the same clock-stop fast
path based on the stale snapshot value of sdw_en_stat, skipping
the acp_init() and acp_memory_init() needed for full re-enumeration.

We will send a follow-up patch to gate the sdw_en_stat early return
on system_suspend_target <= SOF_SUSPEND_S3, so S4/S5 always falls
through to the full ACP re-initialization path.

