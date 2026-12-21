Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797829641;
	b=tUcXSYf6aUkpYX415T/lHCppy5mCzbs+8pLLFCC8UcJr4AUVBuSwihXRXDiDgqV1JaK6
	 ZJYf8I47kZN7lu0gqmzc5XruzhytyJESm39DOTwayV+SSmooIYEiPs+QoFzBKuj8DieGY
	 WwGQ0rZja7xriqIxYrAIrd+XrUBBsxcdnMSLV0cq8qGbHjJTsPFZYLWUNLWxbkaSWNoFT
	 e1Oc9QwDoh4YYv9q1b6fgxspdQZhnvslpKFbKexO+MmvNvDmfivGSBmYDItBxT4ibCgdz
	 fUKu/MArIhocuRaImt0BzokYm1tfE31CyD903qmAwWfeQFLg+cwtDWIeaOxfGIg4kiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829641;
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
	bh=lqhMKJNZCbrvLU94Wu2OEPgrEM8Bv37WQloIlQTGRa0=;
	b=RxFk+YtWcLYHZbooqgfL784aott+qRm0auNLya5vosYfmMfwLjh4xLfk+RzXRwb3JrX0
	 s0TbbAY3LFvt9RUXadtJITgBqFR6tjjeWk51p0rWdvoeBK6YLlHhWOHaYOSgAaexJ+i76
	 k1bZEqif97IxtXqwcnLnYzv9N2totCmqiJ1cTPwCX/LovaovWOEgG3U2aJdujgj67g0/f
	 6DyHAQ9DN1lP/OBh8G3pUcol56qkzvCmJ4Ra31ObRtd2BdC/TepHYDVDLbzgh3aJEaN32
	 KUaF6vxjmqFerXpXfTw0a6YweaHn378YIL+0kAbYgEh1eaxd5Ii//r50UZEg67b3s/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EgEonQpC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.28
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012028.outbound.protection.outlook.com [40.93.195.28])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDECF606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 05:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDECF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EgEonQpC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RjyY88FPqv1sj0dgH84OlSct0w7IJqwY77pkvanfXxYRkpCuOXQaMpNIJUjTmtTHff+kYaxA2BcPIbFGnJ6X86zICH7NdLP+H9kwTbpLH3s8WIopNLnetwJZpq0ND5cHTIPreu1bOA4GjjhlKQCMWEuFmtfGSceQE9nWq+dy3UD54hVC0aU7MRpBu6uAiHf3wMDqA0GJpxU1wcVTqSw5AJN+VzCGKAUVJOeRMIBengG5E0qjq67DvxgOK9THy3l5+vENhmQlAuC5yvwxKyAmdxlYs7aCwu1Ok0vN+CDkqQsYTbCCn5jwMSCIfYk11oEKfbA2mpaijzr/gm17ib53Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lqhMKJNZCbrvLU94Wu2OEPgrEM8Bv37WQloIlQTGRa0=;
 b=AIkHFJuL2TXOlSHvxWKIl/6UPCXxa9Lp3e0J4OWf/0aqvES8AKSqmhFh43V+fcUa3zkXafPlcAuRhSW03PngRL4qn//Ke7vKH+auq8iW0ONwGx79bDxK/Df9DL0Lj8YB3eJ/Cu4qu8HlZyU+WUi1/prCbZkK9vpIkjNrm1Yc5lbM69x49F1g31a8SkMfuPNEiUrXIeeFMa0l/xDvC/rVRIhpFfG4c3rrGhnMsQA3e5whvH4A34HfDJJBImcIrNu3Lrm7xz8zufax6haEoM4DgSoRCFiAn3vfzeZNZgWqcaTGKAGAN27zf3dyKCIq2uX3RDLUn+KW3IFgzAZKKeN0yA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lqhMKJNZCbrvLU94Wu2OEPgrEM8Bv37WQloIlQTGRa0=;
 b=EgEonQpCtYEnU/iynXMh3tXnk6Ygq3hnvtQW6/bzIO862+LMsrT1+vToYOBNErQpBv1hHI9lF00KcqO1D3uBD6YLG3oqp0CraOYJJCf5epya+oRZFfHz/c3DZZytvhJJLvfSh21sNEixy4FjSgl5wh3XHCdMJSafSVcnfqouOhc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SJ2PR12MB9242.namprd12.prod.outlook.com (2603:10b6:a03:56f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 05:07:18 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 05:07:17 +0000
Message-ID: <28cf82b4-fb6e-43cf-94c2-e0141c63fb87@amd.com>
Date: Mon, 21 Dec 2026 10:36:01 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 09/23] soundwire: amd: fix SDW command timeout return
 value handling
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Syed Saba Kareem <syed.sabakareem@amd.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 "N, Poojitha" <Poojitha.N@amd.com>, "Harsora, Deep" <Deep.Harsora@Dell.com>,
 Mario Limonciello <Mario.Limonciello@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-10-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275109@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275109@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN3PR01CA0092.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:9b::10) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SJ2PR12MB9242:EE_
X-MS-Office365-Filtering-Correlation-Id: fef41801-2498-408b-21d4-08df5f2048af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261102123227099003|261026121527099003|261028144727099003|261022075727099003|261009223027099003|261021121427099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	C3dq7Ku7apJrG/bULyqKiSUlE16igkZQo1Q+aL99GDIQtBYus5YSHH5W9UdjyTeH/AtZKtlsjRaVbQsv4RlxOUWgM8baE6uqDPAQrjaq5igSKnlX6cL67NWosv0U05LcV8TS+C0/9PpqD/ss6fUZ4m+BEVhyfT7pxUfuNVXLDwNOmjYGMT97i78aT9Njwgh5vYpjZsEljkj/7QO7b9/4TXB6rhcH8wiFuEMZs9zflExdE9NfLXSMdr/qC3w4s+i6Xg6WAoZBcTkpbWG9N1GDJRP+sVmT9y7dTQBEmU6eMT88ipmElI2c/2FSn3pHE24rJzLfIBSpn66huYyhcuMDIqjPIjpvvoz7Js+NE1978Mo2jJxdCWPqJ93pe0DRPHkHUnpq1xEa7HGgU6q0EtOteAPCkXbVzYiDjiaEd/PjkQBEskj2pvZ6RBoScDSW0YEcrnNz0C0EsElVkhwyGtLkmG/WiCs2m+FPkKmOKuZ0N4NhY90IheDZK98Vjou1QuC6MN5l2evLv7td+sZ1CrunihO8ulOkHnH1CqRe8+3E2gq7rJolxiaFyrsNK5hlqGn01j0OLYJq1ddH2r+jYN0iN1h2DKWn+PYOAWyv5b489l2rWkUMGz8U3Xa8SDaQj+2JK29XqO17DHStx6f6v+SmSB9t7+SpXIVV3IUXPyNNGMM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261009223027099003)(261021121427099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RDJiNTJEV3RtRnc1dEVjUWNDdlNZRXlEMXdXK2VLTXZVcUVMSVdwYlZrazNp?=
 =?utf-8?B?MmowZkFMYzV2aWIySTNlYnYweHpveVpEUElUR0RwUmNxMk9XMkFkTjdGWEVn?=
 =?utf-8?B?cjQwVHRXTFFOcWt6eE5tc3hYNXo4MDgxS3VsVityd1hLZ3BURUV6T01RZ3hW?=
 =?utf-8?B?VnV1TkJjejBhMmp5L2JsWmNpVVNyYTFkNkxNdnpwVUg3emV2T0tPSlhXZ29Y?=
 =?utf-8?B?aEdKTzZRSG83UWQxWWlyLzU3Qy9VSG9sVHhDVm1pNk5qdWNUNjFDV3k1bjRh?=
 =?utf-8?B?cmYxTXhqR1BRQkZEeUNycU1WTFBYL0lKY2ZZVlNiU0hRays3NkZ1cHB5QVQw?=
 =?utf-8?B?dlEybTRpNmpUdUJkQnU4c1FKN1VzV1JiVWMrYytCb1ViRzJMMTNacGUyZFZa?=
 =?utf-8?B?S010UHNVRUVaY0lPbGI4QStJWjQ2Wkdva21PVEpxdkpmNzBDcDNLT2hCd3Yr?=
 =?utf-8?B?WDRNa1RhcTdwVzJ4YVJmUTNOUlhGaEpsL2ZuNHBMNU5JazhLUnozcjdVVEdq?=
 =?utf-8?B?MXJqbkxnWDhxVDI0bkVJRGg3S04zZFJkYi9MK1pyd0NWVHR3U3RSVHBPVkNC?=
 =?utf-8?B?eldhWUlMd1RNZGs3YS9kL1VUcmN5a3dCdWZObnBMaEVnYldYNndaRE5OdEIy?=
 =?utf-8?B?emVJRDF5NEVNV01VMnR1RU1sdU5PY015eWg1K1JLUkw5ZWx4MkxNWHFCdHB2?=
 =?utf-8?B?YklwWXBLQk1RZXlNNEFtZXcyRnJlSjdvV3h0bmhWQ2l1YmdnVzhSSmxka0Vm?=
 =?utf-8?B?OU1naDNMc2hUSkI4eTRkQ0o5WjBWQTFiUWJzZHh4Vk1DVHdiTW9iZDZRWFJD?=
 =?utf-8?B?RUJidVVBUEdhWGNNMlZqZ2xaQWJ4czJVNEVMUVQ3Q2d1VjI4Q3d2WFBERy9O?=
 =?utf-8?B?S0Q4Y3YwcnhKeTF5VW5VenM4UUluWnpNeUY3TWhEWWVIdHZMOUFqd0FGM3lz?=
 =?utf-8?B?NFcrRmx0UTFRajBQSWRBQlUrOWp0OGVydHBSOUVvREFCNmFHZkJhbTJRK0FH?=
 =?utf-8?B?QjZJZCtHRlM5SExGWnlURG5SKzFGRm1LeUE5TUNrWk1iY1dWaFhDYzlkZ3Br?=
 =?utf-8?B?YWpZc2UzR0NrSDVjRWxvRFN1WDIvMUpIRmh0YytwS2NRZDhuMWxJT0ZpdnIz?=
 =?utf-8?B?cUhqNnMwaXRwOVdMZzIvdzA0Mmt6RWozMEtRdGVINGZPNUpjcDBCN2VzYitu?=
 =?utf-8?B?aVlGakgyRFJmSzJla3dna29SWTNHUW9ydmlUWklHdXpCSUxud1M5Y2NDMDll?=
 =?utf-8?B?cTJGSFFoWnA4b1hza3lNOGZjQ0tZSG1FZ0lHTlI2dHNVNTJGTWFqS3dxckFB?=
 =?utf-8?B?bmVaOVhscEtDS1l4dE9wYjcyYnpvZ2RmdjFMNTk4ZkxCc0ZHd3ViNGtraWtP?=
 =?utf-8?B?enlEa2FnQ3RKQndXK1ZiMDFOQWM3RkxjelBzN1VIVE9lekhNL0gxdXRPZjBi?=
 =?utf-8?B?bTRVM20yd1dFWjJkenVJaHFWUHAvWW9PZk1KeEgxTUJzVldVWHpxUUsweWx0?=
 =?utf-8?B?K1dXbTR0cXViU0dsV1JCaG5nNmMvWVdYRCtGemV4TStSVGNmSnRwZm9TZVJu?=
 =?utf-8?B?KzFpMCtMQTJ5elNGWXZ2ejVvM0hpTUtUMlhxRjdRamhSelZLZGlVQSt5c244?=
 =?utf-8?B?SDhRSTFrQVB6RTFHN0k3cVVwU0ZTSTlhTjBWbHJObzZBWUxnN2ZBUVhUSXZ5?=
 =?utf-8?B?YWF3U2toSGpqR0VrbVhiSVE2cnBYUFl2emIwNGNOWXpxZm4wMmpaRmtaQmRx?=
 =?utf-8?B?OUt1QS9Hekx0TnZpSmFJSDczaEhxWEtHa1l2RzhzL0lLSmp6RlZrSXJlcHR0?=
 =?utf-8?B?TTRvRDdrVkRwZWVNR2J0QVpHc0ZLNGpUdzJ0Y3lxSzBoRS9vYTVjMkhwYWdJ?=
 =?utf-8?B?SGdBYzY5bUUrN1k3NmY5d0tYeENCWnhOUVlLdU1mc3ZOb3FDUStVQk5SRmpa?=
 =?utf-8?B?NlRmYWlBQ3kyWm5lVnV3WnZ5L3NQTmNSbFFoN1lwRGU2MlpKdVBVYnd2Y2lm?=
 =?utf-8?B?TGdKR2Y3VHhPUXdMcUloa2ZnNE1DL1pWM1h3a3VQYmhlcm8wQU1kOTBSQjFT?=
 =?utf-8?B?TzRXZFhMOHJYcUV4RnMzdkM3V0NLSjlOejExOTBSYW02emVicmpkNHNXcWpD?=
 =?utf-8?B?VUZHZWRFdGlONTdTZUxPZitkL1NRS09ybnlJVW1rUEF3dW8wZTk5b1IxL1Zh?=
 =?utf-8?B?SVFBN0hWSE5Bek5BdTRhS1kyQlJxMWJOc3k1M0lDMHA3S2dOK1pLZExQck5K?=
 =?utf-8?B?MUcrcmNIRG56THdCZE1XVkJodjZrRjgvMEQ0YTd0R09WOXlvT0FzWmF0QTJZ?=
 =?utf-8?B?UnpsQm11SzRhcEkwTmZKbEhaYWFxUVNkZ2l0ZmtwNStFYkM3eHhVQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fef41801-2498-408b-21d4-08df5f2048af
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 05:07:17.6852
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ur/3mydTiwoWn32GZRkr8jfMwDtQtBHuMu4Qev7BeY1/PU+DRWOy7PfZR2YRUM+Pa6ft+tWqwL5H9I20Dms+IA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9242



On 12/17/26 16:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] soundwire: amd: swallowed ping timeout replays stale slave
>    status
> --
>
> commit e44020f146a1f09c717c914b98e790512f9259f7
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: amd: fix SDW command timeout return value handling
>
> This commit changes amd_sdw_send_cmd_get_resp() to return an int status
> code and pass the raw u64 response via an out-parameter, updating its
> callers to check for command timeouts explicitly.
>
>> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
>> index ff697440058ba..bce2ec36a8c8e 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
> [ ... ]
>
>> @@ -544,7 +545,10 @@ static void amd_sdw_read_and_process_ping_status(struct amd_sdw_manager *amd_man
>>   	u64 response;
>>   
>>   	mutex_lock(&amd_manager->bus.msg_lock);
>> -	response = amd_sdw_send_cmd_get_resp(amd_manager, 0, 0);
>> +	if (amd_sdw_send_cmd_get_resp(amd_manager, 0, 0, &response)) {
>> +		mutex_unlock(&amd_manager->bus.msg_lock);
>> +		return;
>> +	}
>>   	mutex_unlock(&amd_manager->bus.msg_lock);
>>   	amd_sdw_process_ping_status(response, amd_manager);
>>   }
> [Severity: Medium]
> Can returning early here without reporting the timeout cause callers to
> replay stale amd_manager->status[] entries?
++

Marked as False Positive.

The retry loop is intentional. Its purpose is to retry the PING command
up to SDW_MAX_DEVICES times to give the bus a chance to recover. A
single timeout does not mean the bus is permanently unresponsive,
especially when multiple peripherals are connected. No break is needed.

Retaining stale status[] on timeout is also intentional. It reflects
the last known peripheral topology from the previous successful ping
and does not cause spurious disconnects.
>
> In amd_sdw_update_slave_status_work(), sdw_handle_slave_status() leaves
> status[] unchanged.  If status[0] is SDW_SLAVE_ATTACHED when the ping
> times out, goto update_status repeats sdw_program_device_num() and the
> failing ping for all SDW_MAX_DEVICES retries under bus->msg_lock.
>
> In amd_sdw_irq_thread(), a failed ping on AMD_SDW_PREQ_INTR_STAT still
> schedules amd_sdw_work with stale status[] entries, which can spuriously
> detach peripherals or re-trigger alert handling.
>
> Returning an int from amd_sdw_read_and_process_ping_status() would allow
> amd_sdw_update_slave_status_work() to abort the retry loop and
> amd_sdw_irq_thread() to skip scheduling amd_sdw_work on timeout.
>

