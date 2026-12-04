Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388426;
	b=qZUNdS9QwRk0Fazrdl3HhbHry0i3MDllPl8O0Dx2GBRJWqMgW9w6/+rtJYJJOP0XvCxf
	 mSOPKavckhqhINaxDibznO6HP6nits1GvS2PDVmT8sEGTIub7edBLGfNFD/BaQ0hS3vq8
	 6pJ0+UVViASxa7wi5394YTJ/4FP1n/xcQEx7v+wmdGHyCtF1kQB/CAflFih57Ty/lV1Lw
	 lsExZmIgy1P6mTBhl8pxDL7Y69+yB5mEWn9zOHi68DgCjbr1JUf/qeEm9Kj1c9QXru9sJ
	 7i3yxTbJMGeKuMpbkDme0q4eMPH93bvrRgDlSBo+i68uGUMvBB4mcO5Kx+nRfR3fYOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388426;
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
	bh=avNUc5a9FloUXILpjfVC6PSK/rrE0KsgU+rQIQPcjw4=;
	b=J17YEIW5Y7opoP0fjApOIJtidOwO/FP70mzA2Q4aGiItgpWNl+GI586WKVvLvO7+YLox
	 8ieOrk2W4tzUbMJ30Vputz7gViun0hRR2+8V+SlLeSoWkHmeBtBkiusPZ4FA2YHahmNFr
	 KkO4Jnwf0vjw7MSTk5ju3v7j5nvvc6C/dT98x4t7wlRJ9zBpKzUOqctcpCWYkKEt9TQHr
	 0a0vICY/71BCyt6Nufbhc+ifzi4lj99sFrwR+v2G/xS8wgn/54hIMNT5qUfbmsT63Id6j
	 9ik6g6hPkq1x/W6RJ6ZV9v7tarSkIAkOsCGpbzIHNSmDxlMnwbdXJ9z6fABkUm/9ojQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jQW+Ba+e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.10
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012010.outbound.protection.outlook.com [40.93.195.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BA0606A322;
	Fri,  4 Dec 2026 12:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67BA0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jQW+Ba+e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EPK/NwmHNBpqTXUjFieFNNkKuU09frnu1B58n2XWimzAWgEfZ+C5Ap6E2ok0MAfRmoPi5PrLn2WP8IYTouwV+dcuwGvucEWw7I2b5ckUcLsdFzFWDinRMkhP5urFsQkhqON1uVm8gNmBst2r2vshgml4o8sgDIo4yR6/kmRwK4OGcpp4P6cXbWGZHnnAkxUJBm0INWB/C0OQcr03MrA3AXOSm/n+abBFjL9ZBLxVjt3Gg7mVsCFGUKLkE7zYgGnnR+M7H+yzngMUUmvooWFJjAGgTymyJ7ueIMF2E5rYkovZtMG1kqQ3jBcs9W+/w6wfZNMkotyATW1DwRbBIL1GWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=avNUc5a9FloUXILpjfVC6PSK/rrE0KsgU+rQIQPcjw4=;
 b=l8ZPSJudnO/TolqX1he3JXp4sQVZhmdUa03nTDeT1Z/r2cVVBUbntdwGrDD3A3juPM+gUJiXQenCLv9XRTUDTHwl77/Cgv9E4GwKx+ei2LhyiklrCsvGbROxP4IupxY4l0G63xqHyyQHDH2l7RjX3puq6VD0gvdvxZnEmIZpGOQqA6EJrauhpstp7mKGv1ro4te3r768FARI3VJAeG7NsPMOaptoOpHvFddRVTffDX+fpUHbGxUr1On4y8D4/0tGKwi3HpXRKtqTTGti+TrMKyl+gCG/y0DnkM4VDzc403wJlOJOlaL7MXdrawyOpZuzL5a/4c9rNytglessSvAOCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=avNUc5a9FloUXILpjfVC6PSK/rrE0KsgU+rQIQPcjw4=;
 b=jQW+Ba+eTamTdBpuoXN6GOvwJk9c16jCHqe96qD/Xx2qZWI2JrZ0BYmmefoV8DAlTaGNfLUg8YmlDUudlRTiozef3WQrfFsITYfOpE3NCQq9fHvekAjjcbVnqehOVlysjgfaGL6B1f+Dnqd0Th1EZTWM3qDoIjZvjABndhWbinQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BN9PR12MB5356.namprd12.prod.outlook.com (2603:10b6:408:105::23)
 by IA1PR12MB8466.namprd12.prod.outlook.com (2603:10b6:208:44b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 12:47:02 +0000
Received: from BN9PR12MB5356.namprd12.prod.outlook.com
 ([fe80::8e9c:2f3d:9679:942e]) by BN9PR12MB5356.namprd12.prod.outlook.com
 ([fe80::8e9c:2f3d:9679:942e%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 12:47:02 +0000
Message-ID: <22187d85-6d93-4ed6-ae57-93690688de50@amd.com>
Date: Fri, 4 Dec 2026 18:16:55 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/9] ASoC: amd: Use devm_pm_runtime_enable()
To: phucduc.bui@gmail.com, Mark Brown <broonie@kernel.org>,
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>,
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
 wangdicheng <wangdicheng@kylinos.cn>,
 Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261204111644.63432-1-phucduc.bui@gmail.com>
Content-Language: en-US
From: Syed Saba Kareem <syed.sabakareem@amd.com>
In-Reply-To: <20261204111644.63432-1-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4P287CA0033.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:26f::11) To BN9PR12MB5356.namprd12.prod.outlook.com
 (2603:10b6:408:105::23)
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
X-MS-TrafficTypeDiagnostic: BN9PR12MB5356:EE_|IA1PR12MB8466:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d811a97-d79a-4705-0dd7-08df5204b15f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|4133799003|22082099003|18002099003|56012099006|10067099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261022075727099003|261021123027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	TaGW16uAY30YBVn0nQgMsonLYXzE04klOZvuLbElSJjzswFyLKGsifV6GoMgwa0qY9zXwtDL1ufm1CByfea1y957SQmEPjTU5xVn+/IQUJRTmhDq1X9ZmZ5hh+4G9fogc88Otm6v/rXDB+A4NvGr1oXmjiblhTW7cA1XNfsmqRUnW3axL1EGWAwjVAgcf0Dmx04/GvIbGWn+B0KRvfrtu4Sf+MhzMOIGZ+mOKdrb7ML3EVtq4YJV4yZVnDGryL+wmVqEQxvJv+lOY0S/NGvUuLZPvGXMpa1PiJiOa8EbEWmrstD0hAoSJ9v3UhrrBVet9bneoqdYMzdvc8N5u79CPz2GU1CD9yA/HTPie0wsrH2ifatvdDCJeKydnNZYu6Wg/DjlQ2p8qly/IfPARcrfh+RoExhPEEPemwIp7zIrMxrk4c/H5Ssvtakm9ukm4L2H++tu9zrz6OYZ3eJO7ztosN6ybzmh3V3SRJOAOhCm1gjT1vC7kyPjGd1eV7ZF/XaXlulUVa35i2xyAg7oVWl+ypD7Syf37yzoM50U6ggwClQwYme1NZixlOac0kBv+3Fhu1MSWQiB4SlL1Rey+woeD1sx9fPzrQkYILup+GadJsuT5WITLWo+2RqNdw0upEtA
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5356.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(4133799003)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261021123027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UzRqUU11V2E3dW9xelpoQzRVTUZ0blpmelVwRGNnSjhDbTcwbHMyN0JSNXlS?=
 =?utf-8?B?ZytiQUlNdFJKRHJMblNtVzBJQTh4SFdadGVCV09seUxac1dVQUVyWGJxWGl4?=
 =?utf-8?B?bDdFNkY0eklxZklKTk1DTVNDb0Q4WFphekgzRjlxQ0hYZzdFNldKNUdyZnJY?=
 =?utf-8?B?Yi90Vi9NRjFITTA0dit2R3ZJYnpiWDF3TG5mUkxtZmhRZlNrbTBzaXE2RGxL?=
 =?utf-8?B?NXY5SDdVMmlnQklmeW9TYVUxYVh4eGZrQmFQWGQvRnhjUExScWt2dVFQQWRC?=
 =?utf-8?B?dlJNWGVQa20razQ0Y0M2VkxrV1AyQmNWdVZWT0RadFlXK0VZclkxRXFPV1Mw?=
 =?utf-8?B?UmR2bXpjQlcvRmpGWGVPY1h4b1MzbGpnUDFXOVp4VE50bW5PenB0RktoOVB3?=
 =?utf-8?B?dktvUWY1bWxiMG5nNnJFcXd3dGJYNm9HdVhKczNRTGtoczllS1NLM0dSd3Vl?=
 =?utf-8?B?Z2dNK3RIcER0eS9KUWQ4UzVZUzBOOU5UNXE0OWZpd29vcmZ1WEpDS1BpeW1l?=
 =?utf-8?B?Q3VwZlBySVc2aUNjNzJFQjVTRDk4eWhBR1pxa09VSnFoalB4aGEwU0ltK3N0?=
 =?utf-8?B?M2JmYWx4OGx3UkU3MWxYNTVkK2hsbHZmZzhUZ3ZsK25Vb2dxZ0ZQWWJxMFdO?=
 =?utf-8?B?blhTTjJlY1F2NFJEbk44TWI0TGdyOGgrQmtUQ2taVjZ6UzdIM2dvVnc1RDVV?=
 =?utf-8?B?UnFTeDBKWjB1dXhXYzVQNEh3U1dYeWlFMEpkekFNblN5SEVnakVURWljRHl1?=
 =?utf-8?B?bW9uQllyVDA4Qm9RUDNnUWZFU1lEbHl2UHNjb21kZ2RzK1ptaFJtSFdsUFpZ?=
 =?utf-8?B?NXVVdG9zcldQRzJsaHdnU2kvTmlhZzBaNXQ0WkJORHZxZDRidVIwUHNzSnBt?=
 =?utf-8?B?VVYvL2xmQW9oVjcrVXJXTDZjVEVNQU9kRXVMVjFlTHgrTlR4cmdER1BTNGsv?=
 =?utf-8?B?VjdsZitaR0VrZ3FPRlN6Y2w0WTZIVkVSMlJwZkZEQlRtYUJHZEt0cUlDWElK?=
 =?utf-8?B?RWNqOWdXVjlaRThXcVFxMGh5U29Ga1VWM1hTOVhnclRyL1ZLR2d4R2gwTGFu?=
 =?utf-8?B?c3FWK24ybGdUSUlTMFlPYXBFOXlkbXF0RDJJWHBQZUtGT0JaRmxtMWNHVFFv?=
 =?utf-8?B?VmZ1bVV6UXI4K0Q3MUdWKzFabEh4czFmMlhrdmcrcENRTVIrMXcxKzFUaUVx?=
 =?utf-8?B?ejBIVUlCUEJTRG5qSTQxOWxvTnNVRWNOWVdjU001VUw2cm10QVA4ckE0NVRW?=
 =?utf-8?B?NlRMWEdkTTZ4aktkNVgwb1BaSGZ1UG41a1laenRRcGRidnNZaHhuOU4vcXZM?=
 =?utf-8?B?MjRtUkRCcXE3R3dWdms5M3ZFb3ZYTUN1alJYZmJwODl1NXNNcWY0VTZzQk03?=
 =?utf-8?B?eEFLNUJZTU1sNEdsNjN5VDhYY0tzUGpWbjhHeFpMcTUyT2phaEQrZWZXQ00z?=
 =?utf-8?B?UGp6MzhBQXFwS2JscU8xbC95SUNWMTlORWhRbXZCTlRYakF3RmNYN2dIL0RN?=
 =?utf-8?B?ZHN3R2NXTFFXMG52cVI3Nzc3WktVZTB1RFVQbEhKc1o3YnA5bVptVHFOQlpF?=
 =?utf-8?B?VC9YSXBGeE9WanpWU1FoUkVHL3FtK3dLdGJEZjdRd0NrZEF0RldWN2NseHEr?=
 =?utf-8?B?bnlKdklNdXl2djRJc3dyT1FTZXVXaGdKTUFPMjdBcHVDYVEzczlycFl6Z3pi?=
 =?utf-8?B?Nnp6NGZGU2I4Tjhrb0xhMytqZXIxMkJQbklSRlBiaFFCaHpzL213M3RZWE9P?=
 =?utf-8?B?ZVkrY3JiaTJkNzFWWXMrbEJyZTRTUEhoV3FRNE9ONlF1Z21ZWDNKYmpJZU85?=
 =?utf-8?B?V2Y3NU50RWhpaTFaWHZ3SkQya1hZZFBrMHhmOFNZTlBreXFSZ0FqNkRYT3ZD?=
 =?utf-8?B?VThUdk1qVlEreXE4aUxUanA2bWNrMWRldXNWUGdNcW9aVGRQeVNOQ2k1UWFT?=
 =?utf-8?B?MHJ4cGNyeXN6RndIK2tpWXdoV0FNaHMwMGRVYjY1TW4vWVZySHFIQUxXRDA3?=
 =?utf-8?B?YWJGZVBBSENhbjB2d3NJNzBEckM5WndLa1pjV0lWVjFhanNHYm9jMHhNWjZF?=
 =?utf-8?B?NW1SMm5uWVR5WUpuazVhMVNWTmw3SHp3Vm9mcHBjNzVNTzJ1dFVwSU5TdVQ4?=
 =?utf-8?B?NmRYS1QvV09GdHNJVkhQYTVyemdReTRmVHlrWU10WElDWHlMMkFHaEpOWUc4?=
 =?utf-8?B?SVlxRW1UNlVqR2JhNWJJVE9YSGltZGF1d0Nzek53dkwzMkdlTlBzZWh2OEdl?=
 =?utf-8?B?TDdmU2JWaWJLSkF3QjJndlhTclpjZEtESmhraDVaZy80NERRSlVKK2pNd1Zm?=
 =?utf-8?B?MHgySC9ST0dIcENHTlRIaHBhbkhHaE1WT2V4NklkSGo1N3dsV1lWdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d811a97-d79a-4705-0dd7-08df5204b15f
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5356.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:47:02.0618
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Adao/xYtk+WnT72NgsHQSHGfRheWNJogUEWXk0e1SFAq+nU7l16aESrGDxqttfk1V93VdiJ5qKsqNmKgaJZBCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8466


On 12/4/26 16:46, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
>
> Hi all,
>
> Use devm_pm_runtime_enable() in AMD DMA drivers to
> automatically disable runtime PM when the devices are removed.
>
> This allows removing their remove callbacks.
Please address the comments from Sashiko and post a new revision.
We'll revision the updated patch from the AMD side.
>
> Link v1:
> https://lore.kernel.org/all/CAABR9nEtxzKfPEfD_ayUf5m8yMY67SEyH4fytz06UE4W1AZD2w@mail.gmail.com/
>
> Changes in v2:
>   - Enable runtime PM before registering IRQs and components.
>   - Restore ACP_EXTERNAL_INTR_ENB in Raven and Vangogh probe functions.
>   - Preserve original error codes instead of converting them to -ENODEV.
>   - Remove redundant error messages.
>
> Compile-tested only.
>
> Best regards,
> Phuc
>
> bui duc phuc (9):
>    ASoC: amd: ps: Use devm_pm_runtime_enable()
>    ASoC: amd: ps: Simplify component registration
>    ASoC: amd: raven: Use devm_pm_runtime_enable()
>    ASoC: amd: raven: Preserve probe error codes
>    ASoC: amd: renoir: Use devm_pm_runtime_enable()
>    ASoC: amd: renoir: Preserve probe error codes
>    ASoC: amd: vangogh: Use devm_pm_runtime_enable()
>    ASoC: amd: yc: Use devm_pm_runtime_enable()
>    ASoC: amd: yc: Simplify component registration
>
>   sound/soc/amd/ps/ps-pdm-dma.c         | 20 +++++----------
>   sound/soc/amd/ps/ps-sdw-dma.c         | 21 +++++----------
>   sound/soc/amd/raven/acp3x-pcm-dma.c   | 37 ++++++++++++---------------
>   sound/soc/amd/renoir/acp3x-pdm-dma.c  | 31 ++++++++--------------
>   sound/soc/amd/vangogh/acp5x-pcm-dma.c | 34 ++++++++++--------------
>   sound/soc/amd/yc/acp6x-pdm-dma.c      | 20 +++++----------
>   6 files changed, 61 insertions(+), 102 deletions(-
