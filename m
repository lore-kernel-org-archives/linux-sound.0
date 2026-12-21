Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797844561;
	b=kH45uWqEszYL0CgqQ7/ixGIPyGBSWweputhu/uPkrOriyhmPp4wKrEwSTfW94EBkj1jf
	 ExZeHjDl67oJ++95cVtOH4K8PIFzxGVgTd4wMrf8eIxLRK/ySyRxOG4gnIMosLec/vspR
	 corK2xUKG/SZj+whPAziCrYvSJkNwbLJ5Lb5XGpA+2ErPuOpELpmUZLXo7sa9TYj9pDnq
	 dtZuDdWDokIREYKM607d3JRSZbKohTN6NUWj+4u9KSvsNYjX4VYbjp0a2uXDX53FreodD
	 VYl6nRyJ9T4SCBxI8wRNW2heU+rGJJbs4pHTBwyuBkIURdGUGfZKUq63G84lU1sfnIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844561;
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
	bh=ZXwk7TnJC4TpkYfXJwOVoRLZ1/X1Xhrmr2PEnu0ersg=;
	b=toHlOjs+5Q5Lh4blVdgfDXVaNxK+27InWEfs3LLu8vKV5NCKT4+XnrjmPdwrvMNMUlY7
	 36tWWAdNiGmHoBem1aFi7uSWQ++IgWOKVTzgAjsHcCuO3WzFoODQ9Z8IescrtPatj5/Wv
	 SPUgY/xVNNvhoDTqG4LaCrw4SnlPrVn8NDbPNnlKoEuUPMFFicLjybLgoBlPg9YbMHe6+
	 Atjas5BOIXBvnFvMZrsxFYijjPyZ3Tx8fCq8TRHEMTPyxQUTDp6Ujnp+5+e7Wb/yTMBUL
	 Ye18lufv1zd/mUX5IhwE1a4fDkNfSZS9nQaMvW2T6yYYW7u6t1yZhVACN1tidgRJwYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VCtiYsA9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.14
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013014.outbound.protection.outlook.com [40.93.201.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6E960A260A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 09:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC6E960A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VCtiYsA9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LMRCLJ6w6VlTBIvtC10dHHf4si09I+dwN5EYyjApSPzhvRxu19MVlTlP2AN+Tw4r88Apv4ulairCM98NRz+bEJODD7F0Y5+mZgq2fRNXZZ2bsH8xeKPQEWSUm8gMiXDdqBbkh8y5mnFQKM8kZX3bTkxW1TPQXt6IjWiZcU2RiGNbf6JLBie0APkJuLUeSDqtN9M6N9x4xgZQnDjA9oxh1Ys+C36bUEzDnzniO5YXuFEttVjpKF9pZm3vIPsSFX3/5SmThIgm3pKbW9neXfxvYEXh5HsITKDPkB8RjFfSg2Zv0YLOJZSQYBbXLmHBCtRvpfLGjwiWl2gS5YmM+Np3oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZXwk7TnJC4TpkYfXJwOVoRLZ1/X1Xhrmr2PEnu0ersg=;
 b=uRVNOXPHPNUiyqj1rW31DJByokGvHKhVJ2lEOBj8uYlnLzvWM4ZIG9fg+ZPAJ93ipsFfletpTNsCJFUQoNkEjoz5/pJ+pyDJYXuFxb6lPeMcLtYMzDutwvMFTJB6JhqNvB6PIw65JZDLyfgkfDa0nBB1+ArWEqBSm5S8RDyv8xsdE/xAcJ3v9ImZxKSBll2QqcqqSRnznw5D8Y5KqAmUeICLGGzJqWl58X9/8wMMak1m7rJj9RkB/+blWgGmknV/26xrjFJFbMyyeqivYwNsNIZAp+tK2hfq76/jC9Hsg0IRAApvyXfO9TRDjLOdqrWOKeDMfs1oaixHVV6L/np3Sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZXwk7TnJC4TpkYfXJwOVoRLZ1/X1Xhrmr2PEnu0ersg=;
 b=VCtiYsA9M8mA+v7lPNeGbktu9HrF32xKjor5F7fh5kWG06GXY2HCTiw//xQES9oaRn97qqxanMDXimxVCMNNBg26QwK7NK518+KiECPj9yHykkRZy1Yk7k656tTqUwsHLORjowFolfsz3lexorO+x4CfusgZkYZpwRMJVoXhhtg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SN7PR12MB8002.namprd12.prod.outlook.com (2603:10b6:806:34b::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:15:57 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 09:15:56 +0000
Message-ID: <6749a4b1-0502-483d-9894-981b6e7b57ba@amd.com>
Date: Mon, 21 Dec 2026 14:44:39 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 10/23] soundwire: amd: cache ping slave status to
 avoid spurious disconnect on timeout
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>, "N, Poojitha"
 <Poojitha.N@amd.com>, "Harsora, Deep" <Deep.Harsora@Dell.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-11-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275117@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275117@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0165.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ba::7) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SN7PR12MB8002:EE_
X-MS-Office365-Filtering-Correlation-Id: 84b3a7f3-ae78-4409-8e31-08df5f4304ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|56012099006|22082099003|18002099003|3023799007|10067099003|261021121427099003|261021135927099003|261021130227099003|261022075727099003|261022115727099003|261022105027099003|261022113327099003|261021133027099003|261021123027099003|261009223027099003|261028144727099003|261026140227099003|261026130827099003|261102123227099003|261026135527099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	IGpNVHjs4sbsun9HDLvDlJc6FD3gpqIS+KD3QYWRUBw4WXxgV4HOX/WGjT5o0A7xRo5H+2+8TqPHHsbD6VeH1IOuvalKWQKixsbaxVqCeGDZNAfcpqArheKG/OyxOgUuI9EAV/bhGTIqRiX+lBo2IE2LwpJ/+rUS6dSWrdW7BZfo0+pbQamClgPdxhW4JNgd238x3cxDNIaWEZmRaXySgVGjjI3TeN9PCVyFoPJmJYPWLmzplPEUs/KvRoASVagorpronv2rbeWqnyXrcH1vKSPf0vSK1WdLJ6QQrtj7COfDjtNb3U+M5euE7O6xqY8G6+JBiTxmu101AM/s6p3SxXHxWlUYoNMPELDPY3bQdYqrFXPvONw0+TGWKQFelcObZfNOQQMcBV/e8jfEph4ZTb0xSgwZAqezTs5t7vfWjNltVO3/4zSOzbrv5uLWwd7wTBi9jZk/FyJjwUdx8AiV5NxGGImWHlgbADEU8uplMfnJP5K+4qHsPnLKNDCpSKttLBS6IGSq+Hh1fTHfS/YwK+xRezHlelyMwE3wfQYq4VKDgVTCagmoqEGF1dmIl8ZcuHehSXCdNZgOgKYAkAZY0m3G22mBo2FwQWhyT1qogWB4TnB6ulJZTo1ZmkiqQXdI
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(3023799007)(10067099003)(261021121427099003)(261021135927099003)(261021130227099003)(261022075727099003)(261022115727099003)(261022105027099003)(261022113327099003)(261021133027099003)(261021123027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026130827099003)(261102123227099003)(261026135527099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N0VFc2FaTFFZMFNBRzBzMWY3WmlGT2ZWZFUyR0R5ZUo2TEd1VVFGSW9DSnhJ?=
 =?utf-8?B?R1ZTN2IvZ29qM0h1d3NkV1JBV0psbWJGUWhlc1hpZk5FcTZRZmkyb2JYaGlY?=
 =?utf-8?B?NHRLTEhnZHpzUHpmb0dnQUU3UnFPU0JmSWdLQ0ZqMXlGOFVUb1pDKzNpKy9J?=
 =?utf-8?B?dHcxSlR4ZVFlY0duMjY3STdjamFJNjZ5STRRd2ZGTUVtMUZ4bHgwejBValkz?=
 =?utf-8?B?dU16N0hsdFpxUjlla3JJNkdsV3NrUlVaSWszUzFTRm0zbHZZMTFacWRqRllV?=
 =?utf-8?B?WFpreHFLRG1ySXpVOWhyRWhaMVluNnBVemFJOGg0eUdQOWZObEkyWk1vWUo5?=
 =?utf-8?B?K3IwZFYvb1BvbHhMMUFTVGt4L00rMTkyZzFLa25SRzR0ZGNyT0t2SlQxeFlH?=
 =?utf-8?B?Nm5PQmRTSUNIRzZsWHdLdG41SjdHSmJ5dHpsZzFWL0dRNll1OW5DR281RGdX?=
 =?utf-8?B?cjVzeXhzYlZkcGVsaExUT0tnMmo0czQ1d2pETEtEVnZXWWcybFd1UC9ycGJw?=
 =?utf-8?B?Yk1ydHFIN2VQZE1IWWU4MkR2ZFJ3eHJWbHUrdHV1aDAwMDNoajhJd2JNTEda?=
 =?utf-8?B?dDQ0ZnZ5enYxN1lkeFhRNnI4dU1oVDdDSmE2V3gwNTR3TU9XdXVuVE9OL0Vu?=
 =?utf-8?B?LzhLek10TGtrNFFPN3BLNkdhS1dpeUxNNFZEYW5YNUVXc05waTBwTlRteUJr?=
 =?utf-8?B?YmRhVnkwYk9taVRUejllQ281WFVCZUJ3QUJBTzN4eEdSb1BRYUxSYnFheFNW?=
 =?utf-8?B?d21iQ3BpZEJGUmR2eEdESElCNi9Tc3MrbzY1RGZZUzZGTnBQMXhxRlZCWjFV?=
 =?utf-8?B?c3NNOHV3N0hEQXZQWTlYR2xiUTBKMVNkR2thTEpobnlOZUlraTVTWkR1MUNt?=
 =?utf-8?B?ZlZYcjZlVU1WQzlwZTJnMWMyWFBwbUk0MU5vUTc0dFROTkg0MzlwZkJmdmU0?=
 =?utf-8?B?ZEtEb0JweHZjUzlyNHVJQ0ZTZEJFZ0NhWVdTY3c3cGJwQktMUzExbWl6RkEy?=
 =?utf-8?B?WW5QWGJCUDRiRVl1TTQ5UWpYeVVzcmJjNDhkRGlQOUtqOXY4Rm5VY2ZCTzJq?=
 =?utf-8?B?bS8vVllGN1FOSlNCeENuNVBSRExiZGpIM3BtanR4dVczdng2d2pFWm9QYy9D?=
 =?utf-8?B?RTA0VUdYTGlzR3NaU3dvRkpsTE05dVZjaFpXa0R5WDBaZnA1amxwU3Y1OUlO?=
 =?utf-8?B?VU4xR0M4a2xmS3lWeFZhMExkSVhQdUE5NVFRUVR3RFJpOFlEeHIrUU42am9M?=
 =?utf-8?B?UmxFQXlkZVhQSzgxSzI1MVl1a2pmUVZac2Y3N1VzVzdrUHFCMjQvdUxjRlFl?=
 =?utf-8?B?N3loUmlIbXh6Z3NFbGZCN0ZUQ1lhSGxVQlg2Z3dlekVDRDVXNHFPSDJiWDlo?=
 =?utf-8?B?Nk1sRTlTNnZva2ZvbHpkUm5ablEwVm56NHlNN0NQVFVRZHBheUl1N1ljeU9N?=
 =?utf-8?B?aDZ6ejFaOEdYa0Y0b0ExNWZmRm9nTGl5MHBIMnVYcHREZkFuaVhqVUU1NmMr?=
 =?utf-8?B?Vk11d1JPcjFDSllGblZXZUtvQ0hWditFRWVVMmJ2T1hsblFyN3ppaVZDdkYv?=
 =?utf-8?B?MjZrdUthOTY2Rld0enpzUVNVblo3OWhCbWx1Vi9rNUV0c0pUOWxscW43S2JP?=
 =?utf-8?B?d1V2UWcwRDhKS2ZqTW90TCs1RUlXSy8rOE5GUzgrM25ZN0VpWTJ0dVJGTFB4?=
 =?utf-8?B?Z2lsWXRrdHV5T3M5ZlhDVDhid0R6MWM2eFluMCtPMXovbTlFcHZxS3JPR2d0?=
 =?utf-8?B?b21DSnFpY2F5bk9hTHpZU2t0ZE1POVRDZ01pb1NsS1V3S0oxa0FKNVVkZWFB?=
 =?utf-8?B?cFk4Z0YvaXNYWUhUN0tWc1A1WUM2djdDV3ZNd2h0UmdDLy9aRXp2MURaMkVl?=
 =?utf-8?B?N29wVEMwRnFRN2t3eE4valRMTmIxU3JWM0NyQUJCcjZNTmJuc0RHdkVzY3Rl?=
 =?utf-8?B?aXN3d1c4bVNpNGQ2MGJHYnQxVE04S2liLysvdDAxMkg5cE8xR1lXRlJYQkM4?=
 =?utf-8?B?cytxWHVwN3Z1ZEd6WnF0OGlwdTBFSVdiUVZCL1UxQkUyc2g5OHppZ1NyOFBr?=
 =?utf-8?B?dFROcmpOdUhDUVdoUExicWcvUXhtODI2R0VYbnV5NjdwZUx6VEZpMmhjNjJO?=
 =?utf-8?B?UWYxazZwTlVZSUR6bTRndlcwQW5CZlpJalRmdSt2SGJDdlpHNnM4MmVuMktG?=
 =?utf-8?B?bUdkd1BEekt4K05mUit6QlV5ekdmV1ZrT0JjeHdZVXhTWlI3TDBkYmE5TmEz?=
 =?utf-8?B?dFJ6WkhHQkRORzZPemUwVWNndnJrMnFNTkZRUnlUUHJrS25nc0w2OHhXekFi?=
 =?utf-8?B?dnU3VzJwb1V0d0dDSFBDOVdpUUZFc2IvZ2JLMmFrL01GNkxFcDZuZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 84b3a7f3-ae78-4409-8e31-08df5f4304ef
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:15:56.4200
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jyu9b7IlINGAV239chAuId0cZvUKhNy7k2SevZ+VDgQqvrcuPGOPvwcOfBXh3yglytUZ4MHB0BnwQ9s6jDQ+nA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8002



On 12/17/26 16:48, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] soundwire: amd: read_ping_status() ignores clk_stopped and
>    masks timeouts
> - [Medium] soundwire: amd: ping_slave_stat goes stale on non-PREQ
>    state-change IRQs
> - [Medium] soundwire: amd: ping_slave_stat not cleared on POWER_OFF_MODE
>    suspend
> --
>
> commit 6f0fc487e4263da8c54e0bb793af129ebba43095
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: amd: cache ping slave status to avoid spurious disconnect on timeout
>
> This commit adds ping_slave_stat to struct amd_sdw_manager to cache the
> last successful ping response and return it on timeout in
> amd_sdw_read_ping_status(), resetting the cache in probe and
> AMD_SDW_POWER_OFF_MODE resume.
>
>> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
>> index bce2ec36a8c8e..2a0a5b896ebc5 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
>> @@ -549,6 +549,9 @@ static void amd_sdw_read_and_process_ping_status(struct amd_sdw_manager *amd_man
>>   		mutex_unlock(&amd_manager->bus.msg_lock);
>>   		return;
>>   	}
>> +	amd_manager->ping_slave_stat =
>> +		FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_0_3, response) |
>> +		(FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_4_11, response) << 8);
>>   	mutex_unlock(&amd_manager->bus.msg_lock);
>>   	amd_sdw_process_ping_status(response, amd_manager);
>>   }
> [Severity: Medium]
> Can ping_slave_stat go stale when a peripheral detaches via a non-PREQ
> state-change interrupt?
Marked as False Positive.

The combined scenario - non-PREQ detach followed by a PING timeout
- is not reachable in normal operation.

In CLK_STOP_MODE the SoundWire bus clock is stopped. State-change
interrupts cannot be delivered to the host without a running bus
clock, so amd_sdw_irq_thread() cannot fire in this mode.
ping_slave_stat therefore cannot go stale from a non-PREQ
state-change interrupt while the clock is stopped.

Outside CLK_STOP_MODE the bus clock is running. PING is a
manager-driven broadcast command; the manager sends it and reads
the hardware response register regardless of peripheral state.
If a peripheral detaches, the PING response reflects the updated
status immediately — no timeout occurs and the cache is updated
with accurate topology data.

A PING timeout outside CLK_STOP_MODE means the AMD manager's
immediate command interface itself is broken, not that a peripheral
detached. In that case amd_sdw_send_cmd_get_resp() fires:
   dev_err(dev, "SDW%x cmd response timeout occurred\n", ...)
at line 402 on every timeout, reporting the error independently
of what amd_sdw_read_ping_status() returns.
>
> In amd_sdw_irq_thread(), interrupts without AMD_SDW_PREQ_INTR_STAT take
> the else branch and call amd_sdw_update_slave_status(), which updates
> amd_manager->status[] without updating ping_slave_stat.
>
> If a codec later times out in sdw_slave_wait_for_init() and a ping also
> times out, amd_sdw_read_ping_status() returns the stale attached bits
> and suppresses the disconnect warning in sdw_show_ping_status().
>
>> @@ -560,11 +563,12 @@ static u32 amd_sdw_read_ping_status(struct sdw_bus *bus)
>>   	u32 slave_stat;
>>   
>>   	if (amd_sdw_send_cmd_get_resp(amd_manager, 0, 0, &response))
>> -		return 0;
>> +		return amd_manager->ping_slave_stat == U32_MAX ? 0 : amd_manager->ping_slave_stat;
>>   	/* slave status from ping response */
>>   	slave_stat = FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_0_3, response);
>>   	slave_stat |= FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_4_11, response) << 8;
>>   	dev_dbg(amd_manager->dev, "slave_stat:0x%x\n", slave_stat);
>> +	amd_manager->ping_slave_stat = slave_stat;
>>   	return slave_stat;
>>   }
> [Severity: Medium]
> As reported by Pierre-Louis Bossart on v3 [1], doesn't falling back to
> ping_slave_stat on any timeout mask genuine active-bus failures in
> sdw_show_ping_status()?
Marked as False Positive.

Error reporting and topology display are independent paths.

amd_sdw_send_cmd_get_resp() fires:
   dev_err(dev, "SDW%x cmd response timeout occurred\n", ...)
at line 402 on every PING timeout regardless of the value of
clk_stopped or the cause of the timeout. No timeout is silenced.
The ping_slave_stat return value feeds sdw_show_ping_status(),
which is a display function, not a failure-detection path. Bus
errors are always reported through dev_err in the timeout path
itself, independently of what the display function returns.

Regarding the timeout stall when clk_stopped is true: when
amd_sdw_clock_stop_exit() fails (AMD_SDW_CLK_RESUME_DONE poll
times out), the hardware is in an error state. Issuing the PING
command and accepting AMD_SDW_TIMEOUT is the standard protocol
flow in this path. The stall is bounded and the resulting
dev_err from the timeout clearly indicates the problem.

Regarding AMD_SDW_IMM_RES_VALID being asserted when the clock
restarts: amd_sdw_send_cmd_get_resp() already handles this at
lines 392-394. At the start of every command it checks
AMD_SDW_IMM_RES_VALID, logs:
   dev_err(dev, "SDW%x manager is in bad state\n", ...)
and clears the bit before issuing the new command. The recovery
path is in place and exercised on every command invocation.
>
> When amd_manager->clk_stopped is false and the manager or link is
> wedged, returning stale cached bits makes sdw_show_ping_status() report
> attached peripherals instead of the disconnect warning.
>
> When amd_manager->clk_stopped is true, such as after
> amd_sdw_clock_stop_exit() fails and returns 0, calling
> amd_sdw_send_cmd_get_resp() writes the immediate command registers to a
> clock-stopped controller and stalls for AMD_SDW_TIMEOUT.
>
> That also leaves a pending ping latched in hardware that can assert
> AMD_SDW_IMM_RES_VALID when the clock restarts, pushing the next command
> through the bad-state recovery path.
>
> Checking amd_manager->clk_stopped before issuing the command, and only
> using the cache when the clock is stopped, would avoid both problems.
>
> [ ... ]
>
>> @@ -1534,6 +1539,17 @@ static int __maybe_unused amd_resume_runtime(struct device *dev)
>>   			amd_sdw_oe_ctrl(amd_manager, true);
>>   		}
>>   		writel(0x00, amd_manager->acp_mmio + ACP_SW_WAKE_EN(amd_manager->instance));
>> +		/*
>> +		 * POWER_OFF_MODE tears the bus down completely; invalidate the
>> +		 * cached ping status before any failable step so that a
>> +		 * partially-failed resume leaves the first post-resume ping
>> +		 * timeout returning 0 rather than stale pre-suspend data.
>> +		 * CLK_STOP_MODE leaves peripherals attached, so the cache
>> +		 * remains valid there.
>> +		 */
>> +		mutex_lock(&amd_manager->bus.msg_lock);
>> +		amd_manager->ping_slave_stat = U32_MAX;
>> +		mutex_unlock(&amd_manager->bus.msg_lock);
>>   		if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
>>   			ret = amd_sdw_host_wake_enable(amd_manager, false);
>>   			if (ret)
> [Severity: Medium]
> Should ping_slave_stat be invalidated during AMD_SDW_POWER_OFF_MODE
> suspend rather than only on resume?
>
> If amd_suspend_runtime() fails after amd_deinit_sdw_manager() tears down
> the bus (for example if amd_sdw_set_device_state() returns an error),
> the PM core keeps the device in RPM_ACTIVE, so amd_resume_runtime()
> never runs and ping_slave_stat remains permanently stale.
>
> Even on a successful power-off suspend, ping_slave_stat stays stale
> until resume because sdw_show_ping_status() does not take a runtime PM
> reference on bus->dev.  Clearing ping_slave_stat under bus.msg_lock when
> tearing down the bus in suspend would cover both cases.
Marked as False Positive.

amd_sdw_set_device_state() is a plain register read-modify-write
for wake interrupt routing. Its only error path is the default
branch on an invalid instance number, a probe-time invariant that
cannot occur at runtime, so the function never fails in practice.
amd_suspend_runtime() always completes and amd_resume_runtime()
always runs on the next resume.

In POWER_OFF_MODE the codec is fully re-enumerated on resume.
amd_resume_runtime() resets ping_slave_stat to U32_MAX under
msg_lock before re-enumeration, so fresh PING responses overwrite
the cache before sdw_show_ping_status() is reached.
> [1] https://lore.kernel.org/r/94e1b390-903c-4a34-bd9e-9c128b6c1622@linux.dev
>

