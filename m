Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796794387;
	b=BHePoID9ZyHeBKLNIS9iOLSlarOumUMEZEbra95tG719iXQ3VEoew65FvX5BQ9F1l9iM
	 6jue5FItlbEwbwFJsyupd4NnbMxof1swerG/fvxCrkMxGAoC81LfAgdI+MTyK5GIU+XI4
	 bVJTMbkz09I2gq8bMSjtArSQP0aeskUQbaMG66trF2jNqnJYwZtg5s1dBFubc0mEA7KVA
	 CCvccLdhAQp/haG/EwwoK0hz0uJEQ78bx2TBQBbWPgrxslsdvA5cRBywEnpL9IaHUNVta
	 iD+YvfZStOzT8sjhJ37JlPuWv/hjj2louIeonI1Dn6gOnLE11NaXCuEoCB9MwbhMbtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794387;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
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
	bh=VsDXTL2soZ5zNpiGHuUKmuFlRnvDkC3om0LlnVvJhqI=;
	b=pEqxhK0TTA1UB+K0pggXrrdc/3B4cFtcFHFhhIOmCaZCcAjCiQexAsixwHbw609QLtuI
	 rtHfUu0vTZ3+cwvn0HuDw/o1t7fr4KUXYx1GEA/o4Er5l7GhpOwvLNDMNiG0OpicZtYEd
	 Jt3zVU0ajxnRLya4r+Sl+4GSzT2ceiG5mdyaOZX5mEXOzcOrhwusU7QlCIhw6WJrSZMDk
	 7IeMW2ehGLsgUmudX5TWIqqrK89Uodw6jZYkts0dCxtAxUETOTgaQtqM7ltBMRQXT9y3t
	 YC7k+PXoxm6mVs9h1y9Nn6isCf/hj512ICZ+ltOEWN4HxkDy3QOuWcuA7CQPWKEDW8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Hn/VtVMr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.46
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013046.outbound.protection.outlook.com [40.93.201.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53438606A31D;
	Wed,  9 Dec 2026 05:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53438606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hn/VtVMr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iN/jI9noGGtrCKKl3EMRBgEh3nQYkGP8t1M7E1Nvm8h40nrCxC/XZk1nfdbU1K/6itkYpot2BJ17ha9kkGuMvGYEj41u1yDhaK2OoYLHcv7yvid5GeKtaHCGjCHOOR5VNvuLAQ938FG16AAyCeQUycaErCKoQVmaKyegrTqmMGMR6naKGJI8Ph4BAEU+SHpdzPu9Rav35+l308q5WrlrQV+KePZ+NSZV9jhwOzwCnKXCHEaA7J1QsOR8lsZVVCM4kKnzU6HoSsfyuMPDovN/jZkjsXs/wQFVGJbVcmvoAWxHawVsjzqT5Z7QVUpeycBSOE/7+CG3efDv8mKsM8Up2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VsDXTL2soZ5zNpiGHuUKmuFlRnvDkC3om0LlnVvJhqI=;
 b=M4HHMHIiVgy494HKEFuKgbx2AVpmicdCqdW4BYla2+jwR7hIIqpUU4p5A8wccoyzm0Dr6+yHdbuIFsAO79FH8FVIpsIelFZo2oFR/PqnP4bZoFNs9q1+oVTTWk6dVhBTQIl6aZ++3f3a8ScucMBopzAFiTWw0y7G0fmrIhjFYhReFwy/CxK9kEZ56ivjnvUSbnaHb9r8YEKCseI7OBErRtpAcnA7QcW8to8VKO4+vhkgGn1TqVfk/tzcfcgYelmnxBP+juyIeisLYoVJJUDsMFYLSTa0Uh2b4inOy8MAVIAvObjdzM3fmysIUY8Lo7LKNHFxQFvutiBmz3juITsg6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VsDXTL2soZ5zNpiGHuUKmuFlRnvDkC3om0LlnVvJhqI=;
 b=Hn/VtVMrye9zetr6YcAEo4w4ImF6NnYKAJjDybG+OXGKq75fsNMEW0YtyEVcYDzE9wf1MzMrk3JfMynq3y3dTKA14KQZBOFldfse8sqFuOkuxFcXB6B4poSk9OwiFzHQD6qGgpNblDuiF606uCgufqAcuILXFJGqZtIJzFbRSUY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS7PR12MB6240.namprd12.prod.outlook.com (2603:10b6:8:94::13) by
 SA5PPFCB4F033D6.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8e2) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 05:33:01 +0000
Received: from DS7PR12MB6240.namprd12.prod.outlook.com
 ([fe80::aedc:972b:153:1c92]) by DS7PR12MB6240.namprd12.prod.outlook.com
 ([fe80::aedc:972b:153:1c92%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 05:33:01 +0000
Message-ID: <80b1ad3c-7179-4f97-83d2-f07aa18a085c@amd.com>
Date: Wed, 9 Dec 2026 11:01:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 00/24] soundwire: amd: SoundWire manager driver bug
 fixes
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
To: vkoul@kernel.org, Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: yung-chuan.liao@linux.intel.com, Basavaraj.Hiregoudar@amd.com,
 Sunil-kumar.Dommati@amd.com, venkataprasad.potturu@amd.com,
 Syed.SabaKareem@amd.com, Mario.Limonciello@amd.com, Richard.Gong@amd.com,
 Poojitha.N@amd.com, lee@kernel.org, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261124085033.682755-1-Vijendar.Mukunda@amd.com>
 <04eb6085-8934-4950-a1bf-632f2b5c6b3f@amd.com>
Content-Language: en-US
In-Reply-To: <04eb6085-8934-4950-a1bf-632f2b5c6b3f@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0094.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a8::17) To IA1PR12MB6236.namprd12.prod.outlook.com
 (2603:10b6:208:3e4::19)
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB6240:EE_|SA5PPFCB4F033D6:EE_
X-MS-Office365-Filtering-Correlation-Id: d60daba8-61ef-40f2-8d12-08df55b5e345
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|4143699003|11063799006|6133799003|18002099003|22082099003|10067099003|261022075727099003|56012099006|261022113327099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	1ENrFU/728Q2CPTbgVviYTFxR+kv7sNDNf+itAcGaYS0cKzS4HLQJAHFJiikBG8Bg9Ug9+WAprCVGSaGSNL3SsviEamcPpwqy1tN3IcTYBTSivrV8pJAXUVh81NFSPeorOIFcoa0uNIw0tYNvXa5CrjALIpU+LhRBwe7J5UYVG33XT8VXfl2CyOpatvYALbXw9/fRqPh0xDOvqGUCtxMO0gEMPz91lNu5SewMBVEQ6oZW+j0/wE+gh+oxA65QjhFO7XmU3bxowXoaOmLX7FQe3lTN0jybCjFzX21eCneafmlsj10zRD/n9YEXhSr4/XdGqSy1xtG8XRVW7jgwBld9BRfONZ5fhptuDmiJcycu4eS3XEfFJkH8ycioMvRalrvOdQuObBo/fZWjQE4/Rs+YchU3SyZ7agwPlZouuUdHiJUOl98+U54Zi8TXNQ+OykY/NBVd6P11TCyYYNt9f/zcVWxdVZChc0eXesezAMF6J/XoSGmevH/wfPOi83R0ABuz4e6sGhbPs2M23qoY4AZybKtUQjRjvwx7hOWqNX+OAkoV/c4ldy8YyYF7uuQGFSLmpXIpdVAMdLuYaqC0shR88Qc88EF73/Ww0YqQG1wJR5EUFjlCpekSeos5hDKXYgl
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB6240.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(261022075727099003)(56012099006)(261022113327099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ejN5V1RhNlNMRVVLeXNvMHZKUFlQUWVid3NvQWNSeVNoNzkxT204cTVyVTJU?=
 =?utf-8?B?U0h2QW1MelIwcnRXTW1qTlNwOFg2RU9WUmU3RW1KNndjS1lFUXpaMnBYNWRy?=
 =?utf-8?B?T1FhL216N3hFVUxXUytYYlpibHhqOEptVkQrcHoxdE1iRFZjQTRUQnlKNjZB?=
 =?utf-8?B?S2p5clFPeHYyOWJUOHNTeE5uenp5OUVCOE9uMFliWmJVZDBQQ01odkplRlNj?=
 =?utf-8?B?L3ViVU4wTXNoYnZoOHluNkZ1Ym5SNlZoNElIclcxd2N4bnpyZUJFSW8yOG5j?=
 =?utf-8?B?SzFSbTdmVHpRd2Q0TzRjSHFNVm5WbW5vbk5MTitaWHJhZndrTTdzWkFNdmtX?=
 =?utf-8?B?dkNXZmtoaTNJQy90ZmpobnpvVXBpR2JLREpCR3M3U1dWNnhUUmQzVDR1SWR3?=
 =?utf-8?B?UHgyZENvUWowOXgrSXBNUGJyeGplWTlSL1d3KytNUFhncHJzcWdFNUJ1Ymx0?=
 =?utf-8?B?azB4R01LSUpnRmN0aHVRV1YxcG50dWMrY3VuM1hiTFdlMDZMbG14S1dWQzVi?=
 =?utf-8?B?Sjc1dGdVUkdiZnZIZFhwaWl4NnJTSllLN1FBWEcrd2wyRlB4T0ZMbnd3ZElG?=
 =?utf-8?B?WVNBMnppaVFYRmhFOUNDV1dubDdQTUhyeW42RG5qdktnSDFraXJ2VkdhSUpN?=
 =?utf-8?B?T1JvcEc2VlZ5MElZaitsL0ZkVEJ3YmFRTXAzbzNhakdoUmo1WmZSUEp3VHdk?=
 =?utf-8?B?eURqaElqVEZSNWJRUkExaXQ5K2hDbzZJOGJUai91TkVYZW1RT2FROTVHN0dU?=
 =?utf-8?B?eC9qdXJONEpFM0hPTEREaGlNY0pLdzA1aTR6bEZzMGExY01Ta08vS2xqK0VW?=
 =?utf-8?B?UENOeHJlZUw5RkUxSURjUnJXM0pYN0hHZTRNK1RhMXQ1dkxqZSttVlExVFZY?=
 =?utf-8?B?N1ZzUEcxNU9MYjZoOTZpaUJPcTI2cENUakE2V09sYnkwSjJQeGh1TUdOOFN3?=
 =?utf-8?B?d0haTUtzaStrbEVWRkNVOEVwNG80Z0J0UllzN0Q3RXlPYlVwU1k5WHhLanhE?=
 =?utf-8?B?VGNxUDFJZ1JpditFWkdBSjkwRENnMjFOTGg2b20vaXV4UVpXQmxDQWFpdUVx?=
 =?utf-8?B?ejBiNTY0Tys2MDJHOTRTSEtLR1lya2tNd2tyTWp0TkYwQWJyRXE2a1NMZ1Zv?=
 =?utf-8?B?ck1NaytwL1VQK0xxQUpTd1hDV0d0SDlIbUNlNyt1WlNPaXRwTzhRUWREbEN3?=
 =?utf-8?B?ZmZyT0JSMlYzUzJuaDk0RkpMYmZydDVwcDVXaVBWam40WDhWaThUUXBiSTJn?=
 =?utf-8?B?aDE4WVpoR0xlTXJCclB1dzRPUWVsVzJ3WDJBQW80aWkwSmVXZ3Vab0RHRWFi?=
 =?utf-8?B?Wlo2RERmTFRNM2p0YUVyNFZWcDVvQnVKUjJmTzVvazdEZU9JVlQybzEvMHZl?=
 =?utf-8?B?SzRERmtXRXJxc3V0ZlBMZDR0aWhYZ1dZOVZxTzQ2V1FVZHJoRXREdUdDTlR4?=
 =?utf-8?B?S3BBZjI4ajBCMzU2M0RzNUFYVnptdVB4TVZiK1VLOTVUQmVOaW5CSm5GYlM3?=
 =?utf-8?B?VXFsNkdtSE55a0x0MGszaUNVaUgycGNNWVpHZDFLWmM5TzNrNFpkUHlsV3A2?=
 =?utf-8?B?bGlUVjJmaTFvVjRuS3pwY3RTVUsrZTVaOUxZM2o2WkRvS3dLd3NaTDVwbnhy?=
 =?utf-8?B?amtvb1pIWkwvakN5RUt5QzlNSDRVdDRMZGhWa3RDTHBHN2RSVWVQQTFTdzFP?=
 =?utf-8?B?RGdEM1lhaTEyaWQ1SFhEQUFkdTgvZndVWk9SMW11RDBScFNzYmRUdkx1L29V?=
 =?utf-8?B?U3p3Q2hQa2JBdlVkMGJ3VVBrb1pUVzB4bjc4V2lUeWZkVms0NWtuQ085aTNJ?=
 =?utf-8?B?S240d0JtSkdZSkVFWFlLaDRrcWJOOUhzQjl0cytFVjU0ZStBZGlqOUcxaXFk?=
 =?utf-8?B?UzU2ZHVmQ3hxdktSbDI4UFkyQllIZjhkNkZUc2U0bUZLU1pkVFVSVmM5cnNL?=
 =?utf-8?B?Ri9YUGM5YmtvaWVjc29tRXJiVlcrekc4Y05CdFFzVVJkRlB3cGxHN2MxbXFX?=
 =?utf-8?B?R2E1eXQwTGY1czNYUFN1czc3dnR4YjlwNkYzOWVkcGNXc3BkRVJRQkJzb0Mx?=
 =?utf-8?B?bCt5T2g4TmZMT0VmbEpsM1NYRThFRmtHVXhBYndjaGRQSWZscnRjQ01VWlNo?=
 =?utf-8?B?QS8vZTd5eFBkVDJsTXhWMDc5bjYyVEljaThqNSsrZExZV1l6aHNXS28yNGNN?=
 =?utf-8?B?SGNrTXNwN0lXaVlZSjl1TCtVdXlEVE1BcFIzS3ltbS9HV2o5MWd1NHRGS3Ar?=
 =?utf-8?B?TWROSDQyQk1hWXp2RjA2bENidmdTWlVFWmd1cFJPZSs0VDJLR2N1QkU5eDVG?=
 =?utf-8?B?bFRzUDRuVU9ZSGV4dkg5UDQ5TzJUTVMrUVo3RFcvUWFTNldpdjRqUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d60daba8-61ef-40f2-8d12-08df55b5e345
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB6236.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:33:01.3537
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FlXBFgOxqiigoV02xLcfU4QuDjGevjHYwpZ9XNylMgSKF/Q0onvpGSBS5eVPhZ5EAudMM3B5hvl8KZAJE/EYpA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFCB4F033D6



On 12/2/26 14:35, Mukunda,Vijendar wrote:
>
>
> On 11/24/26 14:18, Vijendar Mukunda wrote:
>> This series collects bug fixes for the AMD SoundWire manager driver
>> (ACP6.3/7.0/7.1/7.2). The patches address correctness issues across
>> six areas. Patches 9, 12, 13, 15, 20, and 21 fix issues reported by
>> Lee Jones <lee@kernel.org>.
>>
>> Wake interrupt handling (patches 1-8): fixes reported on OEM platforms
>> running ACP6.3/7.0/7.1/7.2. Consolidate pad register macros into
>> amd_init.h, add correct SCHMEN/OE programming for ACP 7.0/7.1/7.2,
>> introduce D0/D3 PM pad helpers, track full pad teardown across
>> suspend/resume, fix missing wake interrupt and group wake-arming calls
>> in runtime suspend, fix the IRQ thread dropping STATUS_0TO7 on
>> simultaneous wake and state-change events, remove the spurious
>> STATUS_8TO11 clear in amd_sdw_process_wake_event(), and fix a missing
>> wake interrupt for ACP6.3 in POWER_OFF suspend.
>>
>> Command response handling (patches 9-11): fix silent widening of
>> -ETIMEDOUT to u64 (reported by Lee Jones), cache the last successful
>> PING result to avoid spurious disconnect warnings on transient timeouts,
>> and add lockdep_assert_held() to enforce the msg_lock contract.
>>
>> Work-queue and driver lifecycle (patches 12-16): fix drain ordering in
>> the remove path and defer dev_set_drvdata() until after INIT_WORK() to
>> close a concurrent-remove window (both reported by Lee Jones), guard
>> pm_runtime_disable() against unpaired calls, guard IRQ work execution
>> with the interrupt_enabled flag using WRITE_ONCE/READ_ONCE, clear stale
>> ACP_SW_STATE_CHANGE_STATUS registers before re-enabling interrupt
>> delivery, and add explanatory comments in amd_disable_sdw_interrupts()
>> and amd_sdw_irq_thread() (reported by Lee Jones), and fix *sdw_ctx leak
>> when sdw_amd_startup() fails. Companion NULL-check patches are already
>> merged in Mark Brown's ASoC tree:
>>    34ea81a7f284 ("ASoC: SOF: amd: guard adata->sdw dereferences with
>>                   NULL check in IRQ handler")
>>    41e06aaef9c0 ("ASoC: amd: ps: guard adata->sdw dereferences with
>>                   NULL check in IRQ handler")
>>
>> Power management (patches 17-20): propagate amd_init_sdw_manager()
>> errors on POWER_OFF resume, drop amd_deinit_sdw_manager() in POWER_OFF
>> suspend, replace the open-coded >= ACP70 comparison with an explicit
>> switch/case, and fix interrupt-gate and work-drain ordering in PM ops
>> (reported by Lee Jones).
>>
>> Drvdata and register safety (patches 21-23): add a NULL drvdata guard
>> in sdw_amd_startup() (reported by Lee Jones), and fix shared-register
>> read-modify-write races in amd_sdw_set_device_state() and
>> amd_sdw_host_wake_enable() by holding acp_sdw_lock.
>>
>> Generic bus fix (patch 24): fix deadlock in sdw_handle_slave_alerts()
>> when the parent manager is in RPM_SUSPENDING. The manager's
>> runtime_suspend callback blocks in cancel_work_sync() waiting for the
>> alert work to complete, while the alert work blocks waiting for the
>> manager to complete its suspend. The fix checks the manager PM state
>> directly via slave->bus->dev->parent using pm_runtime_get_if_active();
>> if the manager is not RPM_ACTIVE, return early to defer the alert,
>> avoiding dropped alerts when the slave is RPM_SUSPENDED but the manager
>> is still active. If the manager is active, use 
>> pm_runtime_resume_and_get()
>> for the slave for correct error-path PM reference accounting.
>>
>> Changes since v8:
>> - Patch 24: correct Fixes tag to commit aa79293517b3 ("soundwire: bus:
>>    fix io error when processing alert event"), which introduced
>>    pm_runtime_get_sync() into sdw_handle_slave_alerts(); rework deadlock
>>    condition to check manager PM state via
>>    pm_runtime_get_if_active(slave->bus->dev->parent) instead of slave
>>    state: if manager is not RPM_ACTIVE return early to defer the alert,
>>    avoiding dropped alerts when slave is RPM_SUSPENDED but manager is
>>    active; replace pm_runtime_get_sync() with 
>> pm_runtime_resume_and_get()
>>    for correct error-path PM reference accounting; add have_mgr_ref
>>    boolean and mgr_put: label to track and release the manager 
>> reference.
>> - Link to v8:
>> https://lore.kernel.org/linux-sound/20261123170520.1380924-1-Vijendar.Mukunda@amd.com 
>>
>>
>> Changes since v7:
>> - Patch 15: expand beyond the interrupt_enabled guard to also clear
>>    stale ACP_SW_STATE_CHANGE_STATUS_0TO7 and _8TO11 registers in
>>    amd_enable_sdw_interrupts() before re-enabling interrupt delivery,
>>    add STATUS clears in the ACP6.3 POWER_OFF_MODE wake-re-enable block
>>    in amd_suspend_runtime(), and add explanatory comments in
>>    amd_disable_sdw_interrupts() and amd_sdw_irq_thread(). Rename to
>>    "guard IRQ work with interrupt_enabled and clear STATUS".
>> - Add patch 24: fix deadlock in sdw_handle_slave_alerts() caused by
>>    pm_runtime_get_sync() blocking when the parent manager is in
>>    RPM_SUSPENDING; replace with pm_runtime_get_if_active() conditioned
>>    on pm_runtime_status_suspended().
>> - Link to v7:
>> https://lore.kernel.org/linux-sound/20261118104353.331556-1-Vijendar.Mukunda@amd.com 
>>
>>
>> Changes since v6:
>> - Patch 7: drop Fixes tag; the STATUS_8TO11 double-clear is an
>>    irq-thread logic bug not attributable to a single introducing commit.
>> - Patch 16: change approach to publish *sdw_ctx = ctx before
>>    sdw_amd_startup() and reset *sdw_ctx = NULL on startup failure before
>>    calling sdw_amd_exit(); update commit description to match. With this
>>    ordering *sdw_ctx is visible before amd_enable_sdw_interrupts() so 
>> the
>>    IRQ handler window between interrupt enable and ctx publication is
>>    closed.
>> - Link to v6:
>> https://lore.kernel.org/linux-sound/20261117070906.803139-1-Vijendar.Mukunda@amd.com 
>>
>>
>> Changes since v5:
>> - Drop patch 10 (return response on IMM status cleanup timeout) and
>>    patch 11 (clarify bad-state guard poll omission in IMM_RES_VALID
>>    path): dropped after review feedback.
>> - Patch 2: rename disable_oe to needs_schmen_oe for clarity; update
>>    Fixes tags to cite ACP 7.x introduction commits instead of the
>>    ACP 6.3-only refactor commit:
>>    commit 2c0ae8ef1e5e ("soundwire: amd: add support for ACP7.0 & 
>> ACP7.1 platforms")
>>    commit 34b1cb4ec286 ("soundwire: amd: Add support for acp7.2 
>> platform")
>> - Patch 4: use "POWER_OFF_MODE runtime suspend" instead of
>>    "wake-armed runtime suspend" for precision.
>> - Patch 5: add commit description explaining why the early return
>>    before wake-arming is correct when amd_deinit_sdw_manager() fails;
>>    update Fixes tag to commit dcc48a73eae7 ("soundwire: amd: change the
>>    soundwire wake enable/disable sequence").
>> - Patch 8: update Fixes tag to correct commit SHA.
>> - Patch 9: drop dev_err_ratelimited() calls for ping status timeout;
>>    the error is already tracked via the cache introduced in patch 10.
>> - Patch 14: update Fixes tag to commit ed5e8741b8db ("soundwire: amd:
>>    refactor amd soundwire manager device node creation"), which 
>> introduced
>>    the partial-init startup sequence that makes the unconditional
>>    pm_runtime_disable() incorrect.
>> - Patch 15: add WRITE_ONCE() for all stores to interrupt_enabled and
>>    READ_ONCE() for the load in amd_sdw_irq_thread(); restore
>>    interrupt_enabled in the ACP6.3-specific wake-re-enable block in
>>    amd_suspend_runtime() POWER_OFF_MODE; guard IRQ work execution
>>    instead of scheduling.
>> - Patch 16: simplify to single-problem description (ctx leak on
>>    startup failure); remove the concurrent IRQ handler race rationale.
>>    Two ASoC companion patches addressing the IRQ handler NULL 
>> dereference
>>    window (adata->sdw dereferenced without NULL check between
>>    amd_enable_sdw_interrupts() and *sdw_ctx assignment) have been posted
>>    and merged in Mark Brown's ASoC tree:
>>      34ea81a7f284 ("ASoC: SOF: amd: guard adata->sdw dereferences with
>>                     NULL check in IRQ handler")
>>      41e06aaef9c0 ("ASoC: amd: ps: guard adata->sdw dereferences with
>>                     NULL check in IRQ handler")
>> - Patch 19: add WRITE_ONCE(interrupt_enabled, true) in the ACP6.3
>>    wake-re-enable block in amd_suspend_runtime() POWER_OFF_MODE.
>> - Patch 20: expand description to explain the redundant
>>    amd_sdw_wake_enable(false) calls and clarify CLK_STOP_MODE
>>    interrupt handling through D3.
>> - Link to v5:
>> https://lore.kernel.org/linux-sound/20261107154659.3358223-1-Vijendar.Mukunda@amd.com/ 
>>
>>
>> Changes since v4:
>> - Add patches 1-8 (OEM-reported wake interrupt fixes for
>>    ACP6.3/7.0/7.1/7.2): pad register macro consolidation, SCHMEN/OE
>>    programming for ACP 7.0/7.1/7.2, D0/D3 PM helpers, pad teardown
>>    tracking, missing wake interrupt in runtime suspend, STATUS_0TO7
>>    race fix (promoted from patch 12/13 in v4), STATUS_8TO11 fix
>>    reworked to a targeted removal of the clear in
>>    amd_sdw_process_wake_event(), and ACP6.3 POWER_OFF wake fix.
>> - Add patch 11: clarify bad-state guard poll omission in
>>    IMM_RES_VALID path.
>> - Add patch 15: defer dev_set_drvdata() until after INIT_WORK().
>> - Add patches 17-18: guard IRQ work with interrupt_enabled flag;
>>    delay *sdw_ctx publication until after startup succeeds
>>    (supersedes v4 patch 7 ctx-leak fix with a more robust approach).
>> - Add patches 23-25: NULL drvdata guard in sdw_amd_startup(), and
>>    shared-register RMW races in amd_sdw_set_device_state() and
>>    amd_sdw_host_wake_enable().
>> - Drop v4 patch 7 (fix ctx leak when sdw_amd_startup() fails):
>>    superseded by patch 18.
>> - Link to v4:
>> https://lore.kernel.org/all/20261026044507.2310694-1-Vijendar.Mukunda@amd.com/
>>
>> Changes since v3:
>> - Add patch 12/13 to fix IRQ thread dropping STATUS_0TO7 when a
>>    wake event and a device-state change arrive simultaneously.
>> - Add patch 13/13 to fix STATUS_8TO11 double-clear race in the
>>    wake handler introduced by the simultaneous-wake fix.
>> - Add lockdep_assert_held() to amd_sdw_read_ping_status() (patch 4/13)
>>    to enforce the msg_lock contract machine-checkably.
>> - Add return response on IMM status cleanup timeout (patch 2/13).
>> - Update patch 11/13 (fix interrupt gate and work drain ordering in PM
>>    ops) to also fix amd_sdw_wake_enable() ordering in both CLK_STOP_MODE
>>    paths: move the call to after amd_enable_sdw_interrupts() so the
>>    unconditional interrupt mask write does not clobber the wake bit.
>>
>> Changes since v2:
>> - Update comment for ping_slave_stat variable description in patch 3/13.
>> - Split the remove path work drain and pm ops guard patch into separate
>>    patches (patches 5/13 and 6/13) to improve clarity and 
>> maintainability.
>>
>> Changes since v1:
>> - Rework patch 1 to fix the u64 return type properly via out-parameter.
> @Vinod, @Pierre-Louis,
>
> Could you please review patches 01-23 from this series?
>
> Patch 24 (soundwire: bus: use pm_runtime_get_if_active() in
> sdw_handle_slave_alerts()) has been posted as a standalone commit
> for upstream review and is being discussed separately here:
>
> https://lore.kernel.org/linux-sound/d6cff6e3-d8d4-4612-a08e-365bc36ce3aa@amd.com 
>
>
> Please exclude patch 24 from your review of this AMD series.

@Vinod:  Would you recommend resending the patch series?
>>
>> Vijendar Mukunda (24):
>>    soundwire: amd: consolidate pad register macros into amd_init.h
>>    soundwire: amd: program pad SCHMEN and OE control for ACP 7.0/7.1/7.2
>>    soundwire: amd: add pad ctrl helpers for D0/D3 PM transitions
>>    soundwire: amd: track full pad teardown across suspend/resume
>>    soundwire: amd: fix missing wake interrupt and group wake-arming 
>> calls
>>      in runtime suspend
>>    soundwire: amd: fix IRQ thread dropping STATUS_0TO7 on simultaneous
>>      wake
>>    soundwire: amd: remove STATUS_8TO11 clear from
>>      amd_sdw_process_wake_event()
>>    soundwire: amd: fix missing wake interrupt for ACP6.3 in POWER_OFF
>>      suspend
>>    soundwire: amd: fix SDW command timeout return value handling
>>    soundwire: amd: cache ping slave status to avoid spurious disconnect
>>      on timeout
>>    soundwire: amd: assert msg_lock is held in amd_sdw_read_ping_status()
>>    soundwire: amd: fix work drain ordering in remove path
>>    soundwire: amd: defer dev_set_drvdata() until after INIT_WORK()
>>    soundwire: amd: pm_runtime guard in remove path
>>    soundwire: amd: guard IRQ work with interrupt_enabled and clear 
>> STATUS
>>    soundwire: amd: fix *sdw_ctx leak when sdw_amd_startup() fails
>>    soundwire: amd: propagate amd_init_sdw_manager() error on resume
>>    soundwire: amd: drop amd_deinit_sdw_manager() in POWER_OFF suspend
>>    soundwire: amd: replace >= ACP70 with explicit switch/case in PM 
>> paths
>>    soundwire: amd: fix interrupt gate and work drain ordering in PM ops
>>    soundwire: amd: check for NULL manager drvdata in sdw_amd_startup()
>>    soundwire: amd: fix shared-register RMW race in
>>      amd_sdw_set_device_state()
>>    soundwire: amd: fix shared-register RMW race in
>>      amd_sdw_host_wake_enable()
>>    soundwire: bus: use pm_runtime_get_if_active() in
>>      sdw_handle_slave_alerts()
>>
>>   drivers/soundwire/amd_init.c      |  76 ++++--
>>   drivers/soundwire/amd_init.h      |  18 ++
>>   drivers/soundwire/amd_manager.c   | 372 ++++++++++++++++++++++++------
>>   drivers/soundwire/amd_manager.h   |  10 -
>>   drivers/soundwire/bus.c           |  52 ++++-
>>   include/linux/soundwire/sdw_amd.h |  15 ++
>>   6 files changed, 434 insertions(+), 109 deletions(-)
>>
>

