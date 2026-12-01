Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121321;
	b=hLGaHYgkB3wvsSvYiC/aCs/g/zge2Ix/nW97900Lv1TG5tvNfy6ZhqXWtpr0lFalfNAY
	 gUc0pgr27kzusviuTtC2SnPVXjBXriBWrj+CQDyArwCxvK9bW+bKgcNNoh1Sv/eVrpTAg
	 dl86Xo8sfy7YBS/yWSuJobik7xmrrDy0nlMmrHwRb0OFLhWotqLRJIAMA5VdDoECABZEv
	 cbOcFLNmjz8xbbBRTyKeZruLYSpsYQTPBVba2Ybbe3vDrkt2sXYOcFsqyuqr8jnv8uO6i
	 t5co7NrTksnY0V8EImKCFKtT7/FRSdDvCZjBMhb7y8Bw9B3kLlMKAjmr5PI2a7glv2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121321;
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
	bh=hcfeTcum1QCICQtAvb0ETZfK52Gc8x97Qp3I+OtTu/c=;
	b=30wA3LNxv7lnHYM9fXyROaLOXd4Rd0qNsEfxAqV2q2wY2P9YBS1BxHEcOCTeN6DzPQBR
	 v3fEeBjiOvOLBecQDmXYtQGuGtDA941ulGYaevWg/8hp56q/ZQihsfjiNDYmdbYHQ/rC/
	 5kkGeI+unnd3pO75sjxym6oxTL5WfJFcoLRm68DJShobMXJF6kMyG6Qz7iwXrVyn7d7GM
	 Fq8kMQxyPGcZdT8mnAKqfUDqEJqDtWU1w4+hj5GqZEwvNCl8IEt/rGfeZXzwkxIEtkk7v
	 vntw8mQvWNbvd+3Z8LdBGTHU9hU2nLy9oorAA0fkdXq3aPOHMSxf++6ZbiDvHoSGbVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5HzwjRpG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.41
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013041.outbound.protection.outlook.com [40.93.196.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C67606A320
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 10:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C67606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5HzwjRpG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j5fxbN+NbOq5gkO9Th/3/k/PEbxfO80lheDGTkoXuTkRK9XX4ISCLUb/0BiMrgEKhTGNXiu3elmucnAfh1491sENDMtI6QbPCMFgRW130g0ABKfcMGig2U/PHWt1DFRKc7JrMAgeEEEwQ7tEFVcJoSInYUiYM9jvVsYXx+7zqRdq4KT3uHu13WzEpXuhanSJEsYHywzPu+H6rw7SJIhubJgTLrMDm4Fgd48BYeOONyUx51MIkeALehKO2K+T/gkP0QD64DQ5NpXSMCKvY2Q8pOIVFT2b60OTdQNKFSbEGf9cZ48H8kb/qqpOR0p78T/RWi6zduzCezPxn9BNVe0PWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hcfeTcum1QCICQtAvb0ETZfK52Gc8x97Qp3I+OtTu/c=;
 b=ZAhAtAh9l0fUCgo88gUGUw3mUGpjACWDo2nIh+SxcZo34U/V6+ekwfynVZRyvxN5zYR2dDxH3YY7L9GP74Be2CfPw8FbeYLsOOW6B/JGp5aSIQLHVWTd/wmxfKHWWqrQ6Wl2FyWp5rA3RHpdVVzMV+wYidB4pQa7YD7syDfG36BezHpxaEG4mySd5fUVYPbXEIQYZxUs6hakTgi2PeI8phj1p4G59Uhh0mfmphBugYJYML2Mwr4Ge7JfTbljuBzEUSiPzoF7Ie4TQrs1BFTPsgMUeOmMM8kXHOHh7p2Fh1Dkxmqa8z8MFxridpQrqGtHsbxnS7X5/UkZYx61oItjJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hcfeTcum1QCICQtAvb0ETZfK52Gc8x97Qp3I+OtTu/c=;
 b=5HzwjRpG9lbvvgEl7W7xvGgobXyGcDJoNsg6RW3O/62Zm2OEQoPBowN+ccMC70mm9FEFoxsP7VkTeV7hf1S9pXmiAZ0Dc241ZS0DW44N7jMBrtdRE6ycZjI1c5p2tgqSHZpzZ8JQKJKQI2U7xNm4htmUbDAln258AbIv0FRGd3E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by MN0PR12MB6271.namprd12.prod.outlook.com (2603:10b6:208:3c1::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 10:35:17 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 10:35:17 +0000
Message-ID: <9fa8cd26-f97b-4027-97bc-ad60fb0b6e5a@amd.com>
Date: Tue, 1 Dec 2026 16:04:04 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] soundwire: bus: use pm_runtime_get_if_active() in
 sdw_handle_slave_alerts()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, srini@kernel.org,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>
References: <20261201082651.3700713-1-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-242897@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-242897@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0093.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a8::16) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|MN0PR12MB6271:EE_
X-MS-Office365-Filtering-Correlation-Id: 35cf8836-19e3-4422-22b0-08df4f96ca94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|261028144727099003|10067099003|56012099006|11063799006|5023799004|261021121427099003|261022105027099003|261026121527099003|261009223027099003|261022113327099003|261026140227099003|261022075727099003|261102123227099003|261021123027099003|22082099003|18002099003|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	6PJ+T7h98IiPFWy6iwADcLeFzs7p+VnYdO1sFVdmnKNFzRxAD1VqJ8ng3mm/upM+y3LlFz6sDmJ7cBBRI5dG4dItnIXRAW5sveB+zvfqwSCLHWOJUJOEqqK+bo0Rqia7COWuOGA1pcb0xBRw223mv7uXlU9zA3ynrKfF/h21JB6iQvvxM8Oghk8JqBAcUoHRH56v4YwV1b/cMm7YGaLhuA0aYgBwlGjnb8QPV3nAVaWJrnGGD6ugBhgRFA/kRPoHPU129XDkanx7iGZsu1/qlIrUD2S+8NIWJN+Tp9r0wrijsdY50ePlwRNsBHyCs8PFmwHV8fvQrYPyGNtR9k+DyDp+OD77VigDvirsY6W2NG1CXBngrjzdFUEsYApGooRSKw4sHr8CQoAVf9pO2JqT4U5ZqvCi7+Xu2EtMKFc960awmCDighUd04Apz5mRsoFSyG489rkslTWHAn/lWeZHACaQ1jpfgPMbY2tNs+1bB5fvMX42ycaJDsflHNN4YETB2vXATMcA75HM48Vc7XP/LmrDvBuj8V4Q6TDnpWN+f4ji6+ermrqKcCEsjMTeSTuiNRw7nVh6QypWCIkhST55t3P8c62zn6YUo3isf3A3b7E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(261028144727099003)(10067099003)(56012099006)(11063799006)(5023799004)(261021121427099003)(261022105027099003)(261026121527099003)(261009223027099003)(261022113327099003)(261026140227099003)(261022075727099003)(261102123227099003)(261021123027099003)(22082099003)(18002099003)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N0JJTGVZUVdkNGF0cUE0NUFFK0hhWmdKNW55WVYyVHcrdElVQlVQQlM0bFFo?=
 =?utf-8?B?eThjcEYvYlFCTVd1SzRKU1BWbnp6NFArU2EvSHMwai9aemFmdG9CNWprWGNo?=
 =?utf-8?B?MXBqR3YzV29rOWRkd1FpTzFqOTJ1S2MvQmdrcHNRVXRzekQyU0R5czVDNUQ4?=
 =?utf-8?B?WHRWU2duc0FyN2xnMzZYbjNiSEFqNHgxck9aUHduSUx5bGVYUEVIcUM0WW5q?=
 =?utf-8?B?TVB4UTV1RU9ybyt3djIvUkp5eFV0MVplcGFvTnpyQkhPb1EwK1Z1ZVI3ZExR?=
 =?utf-8?B?UFZvTzNUNVVZVVFLRjhhc3RUYzdsVTRhS1d4UkJ4UWphQmVYSVdkVUtZeGU1?=
 =?utf-8?B?ZFBwdGFpSGZFdkFUS2pTMnlRSFV1TmM0UUlkZUo4aUtIcHRiN1ZCSy8zNXAr?=
 =?utf-8?B?MDMxaC8vdmMzT2RhN1gvYnA0Um9qbFFBSmgxRUlZU1IzK1gwQW00bmg0azBi?=
 =?utf-8?B?b2IvdU9uaEVEMVpnRTQwakFUZTFIUms0Vkg1Zk5uaDNCRmEzblM4NHkrMVlp?=
 =?utf-8?B?WTd4Z21ScDFpZUUxNzNFZk8xaENZcFZKeTJ5Tm5QREFXa1JZYjg5dmkxUkZS?=
 =?utf-8?B?aGFFTXdwaFhQaXloYWtGMzBvWnBEbnB1Y2lOcVFndmNOYjNtRTZmSisyaDFD?=
 =?utf-8?B?MHVleFd0N2lQbjB6TllCQktMOVdRbmVtUWlTZlFrbG5adHh2RHI0SGpBQkFY?=
 =?utf-8?B?OWJLeURXczRRaXNmY1VzVHVaL0JJMUdXaEora1hyVndDdW5XdkNFNHhFd3FD?=
 =?utf-8?B?bzUxaWNTa3V1VFNuRVVUbHRJZVJBUUhCSGVHMGtMT25vZG56dWlITDFaazV2?=
 =?utf-8?B?U0I4VmZnZlFmRWViTE16bnRPbEZZOVJUV1RFbHo0bTdkY1hiRzJwOFF0Mnd0?=
 =?utf-8?B?Sm1NWW1kK1FRamtSYTkreEtqaUxWeEdla1MzWTlVVkx3aGcxWGYzKzVIQnpk?=
 =?utf-8?B?MlFjUDViK0JwOU1PelJxMzRLQlkrb0dya2NGSXZBcGQ2QXBzSm5BYnlUZHRH?=
 =?utf-8?B?enFPK2pSaXVsNlcrZWlMTkNsMFMyOE1Zb2VYbUtTbWdQMHZMNm1VM05heS9I?=
 =?utf-8?B?OFYxSWFTL01JTUsrQ1RTUVdMOHk1Rzk4ekVNeXh2elFKK2g4TlI3Q280a2ZZ?=
 =?utf-8?B?aGdkN0tuODlZdi83NktjQTREOTRwVzFrZC9FdkZtejhrOU1FSG5zOVkzcEoy?=
 =?utf-8?B?TkRhS2JmYjZGWHp2cVE2eUZ0bTVmN1FzeVBlcTZEYVBBMHFCWFJHR29yMzk4?=
 =?utf-8?B?elNUdjl6blhMeGwzeUNmMExGOWN2UHFhWmoyanFid2FhVTR0Wk41d1ZYUDdp?=
 =?utf-8?B?R3JwVjZyaEJuTjZYalN2VWdKNnJWQjE1ODB3clhXeWs1M2VUS2llZFYyVHNv?=
 =?utf-8?B?TXE4dVhDYzF5ZzlEVit3MTZvV2YycHNWY1dSNmNQVVIyQkxscTd1V0NmTGx3?=
 =?utf-8?B?STJTZ0pyTkpYK0ZDNnpoc3hYT3NvR0pkTEx4d09tZDEzcTlSblloNUtWYlRC?=
 =?utf-8?B?MWJjWXowNld4OWxCUUpIbWhTRVgwbnBBWGoyNmMzOWMrRkFldGUveDZEdWZi?=
 =?utf-8?B?UDg0Nmo4UXAxNEJSc0tkU2VhQlRaK3dYQytQeXl5VXo0aWxWeG02L0NwRTZy?=
 =?utf-8?B?UFBEeWZmNkRmVG8venFjWU4zYjRZMVRVU0k2dmYvM2YyWTI1VFozV0hKUHFv?=
 =?utf-8?B?dEdyZS9hTmU2em43bEx3aERENFV3ZDRyVHZSYVdueHNGR0xzL3JoVmhSeDhs?=
 =?utf-8?B?cWtpaHdFdC9RN1orNEo5OHVoWDlQc0VLZ0JvTU04b1dmeXJkdmJsK29IcUdw?=
 =?utf-8?B?Y0tVK2dFaXRjdnJNbFozNHdnWG0vMjJTOExGQ1FFUGlBVFc0dXR0Nk9rd25p?=
 =?utf-8?B?TVlNYlhOZFEwSE9pZEJiRC9qTlZQcUl6QXA5cExvaDZBMW5lZVBkYS9yQzVH?=
 =?utf-8?B?UE5WTnMzc2ovd2lMNDdUUnhCOUNldDJZVG5yaWMwUnVvV29Sd0FZWDJMbmR6?=
 =?utf-8?B?K05VMVB4NDVzeGVJMlF1SWJyR3FzZHk5ekU0UWxCaHVYS3ZZQ05wVWdzZnJv?=
 =?utf-8?B?UjZuOGpXL3FSSXZ1RHg3aXlUNk1FcTd4bGdEeU5wYWpqYjllTS9YeGJadVVB?=
 =?utf-8?B?RDNpUzRNSWlKWk5KNUN1ejJXc0VPZElUMjFuSUs3UzVTUGdVSlJpR0xsQ0Q0?=
 =?utf-8?B?L1RZaUxmeGcvQk9Nd2lpK2xlTnB0Y1BxalRnWEQ1dklnWTdRMkF2STQyb09X?=
 =?utf-8?B?bFRDb3dHa1BnU1hGaVhJS1BLSng4Y09BdGZoWlNnWm56NWlVVkdUL0Zsekp3?=
 =?utf-8?B?UjNValRlYStudHlUZVM3VzdtZ1hlQW9rTU9YN2QraFRDYUdTaFYzQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35cf8836-19e3-4422-22b0-08df4f96ca94
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:35:17.5958
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /e1JZyfIAlvYkZ52i0CFDQRIGlCYbmBBNn626/3aX9qASsARCTngvbulABL7LZwTn5JdPq9gfxpuPIP4J0KWrA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6271



On 12/1/26 14:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] soundwire: bus: sdw_handle_slave_alerts() drops alerts during
>    RPM_RESUMING
> - [High] soundwire: bus: early return in sdw_handle_slave_alerts() hangs
>    qcom IRQ
> It also noticed 1 related pre-existing issue this patch does not
> introduce:
> - [High] soundwire: race between sdw_irq_dispose_mapping() and
>    sdw_handle_slave_alerts() [1]
> --
>
> commit 5b44fb227649378eb41f6e363683a96229baf7ac
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: bus: use pm_runtime_get_if_active() in sdw_handle_slave_alerts()
>
> This commit checks the runtime PM state of the manager device with
> pm_runtime_get_if_active() before resuming the slave in
> sdw_handle_slave_alerts(), deferring alert handling with
> pm_request_resume() when the manager is not active to avoid a deadlock
> with the manager's runtime_suspend callback.
>
>> diff --git a/drivers/soundwire/bus.c b/drivers/soundwire/bus.c
>> index 15c66effbf4f4..5dc3598eb85f6 100644
>> --- a/drivers/soundwire/bus.c
>> +++ b/drivers/soundwire/bus.c
>> @@ -1667,15 +1667,60 @@ static int sdw_handle_slave_alerts(struct sdw_slave *slave)
>>   	u8 buf, buf2[2];
>>   	bool parity_check;
>>   	bool parity_quirk;
>> +	bool have_pm_ref = false;
>> +	bool have_mgr_ref = false;
>> +	struct device *mgr_dev = slave->bus->dev->parent;
>>   
>>   	sdw_modify_slave_status(slave, SDW_SLAVE_ALERT);
>>   
>> -	ret = pm_runtime_get_sync(&slave->dev);
>> +	ret = pm_runtime_get_if_active(mgr_dev);
>> +	if (ret == 0) {
>> +		/*
>> +		 * Manager is not RPM_ACTIVE (RPM_SUSPENDED, RPM_SUSPENDING, or
>> +		 * RPM_RESUMING). Return early to avoid I/O on potentially
>> +		 * inaccessible hardware and to prevent a deadlock: if the manager
>> +		 * is in RPM_SUSPENDING, its runtime_suspend callback may be blocked
>> +		 * in cancel_work_sync() waiting for this work, while this work
>> +		 * would block in pm_runtime_resume_and_get() waiting for the
>> +		 * manager to complete its suspend.
>> +		 *
>> +		 * Request an async resume so the deferred alert is re-serviced:
>> +		 * - RPM_SUSPENDING: pm_request_resume() sets deferred_resume so
>> +		 *   the manager resumes immediately after its suspend completes;
>> +		 *   on resume the peripheral re-asserts the alert via the first
>> +		 *   PING frame and the interrupt fires again.
>> +		 * - RPM_RESUMING: pm_request_resume() is a no-op (device already
>> +		 *   resuming); after the manager reaches RPM_ACTIVE, the peripheral
>> +		 *   re-asserts the alert via the first PING frame.
>> +		 * - RPM_SUSPENDED: pm_request_resume() triggers an async resume;
>> +		 *   after resume the peripheral re-asserts via PING.
>> +		 *
>> +		 * When the SoundWire link fully powers off (e.g. D3 or equivalent),
>> +		 * the peripheral loses power and its alert state does not survive;
>> +		 * pm_request_resume() is unnecessary but harmless.
>> +		 */
>> +		pm_request_resume(mgr_dev);
>> +		dev_dbg(&slave->dev, "Alert deferred: manager not active\n");
>> +		return 0;
>> +	}
> [Severity: High]
> Can returning early when mgr_dev is in RPM_RESUMING drop the peripheral
> alert and leave future alerts wedged?
This appears to be a false positive. SLAVE_PEND_IRQ is level-asserted:
it fires whenever a slave responds with ALERT in a PING frame, not only
on ATTACHED->ALERT state-machine transitions.

During suspend the SoundWire clock stops, PING frames cease, and
SLAVE_PEND_IRQ deasserts.  When the clock restarts during resume the
peripheral—which still has SDW_SCP_INT1 set—responds with ALERT on
subsequent PING frames.  While mgr_dev is still in RPM_RESUMING, any
IRQ handler invocation reaching sdw_handle_slave_alerts() returns early
(pm_runtime_get_if_active() == 0); this is expected and harmless. Once
the resume callback returns and mgr_dev reaches RPM_ACTIVE, the
peripheral keeps asserting ALERT in PING responses, SLAVE_PEND_IRQ
re-fires, pm_runtime_get_if_active() returns > 0, and
sdw_handle_slave_alerts() services the alert normally.  No alert is
lost.

Based on our code walk of swrm_runtime_resume(), there are two paths
to consider:

For the clock_stop_not_supported path, swrm_runtime_resume() calls
sdw_handle_slave_status() (and thereby sdw_handle_slave_alerts())
while still in RPM_RESUMING.  Our understanding is that the early
return there is harmless: the full bus reset and re-enumeration in
this path clears the peripheral's SDW_SCP_INT1 state, so there is
no stale alert to re-service after resume.

For the clock stop mode path, swrm_runtime_resume() does not call
sdw_handle_slave_status() internally.  After the resume callback
returns and mgr_dev reaches RPM_ACTIVE, the peripheral re-asserts
ALERT in PING responses and SLAVE_PEND_IRQ fires again, this time
servicing the alert normally.

Cc-ing Vinod, Bard, Pierre-Louis, and Srinivas from Qualcomm to
confirm whether our understanding of swrm_runtime_resume() and the
SLAVE_PEND_IRQ level-asserted behaviour is correct for both paths.
>
> mgr_dev remains in RPM_RESUMING until the manager's runtime_resume callback
> returns, but manager drivers restart the SoundWire bus clock and enable
> interrupts inside runtime_resume before returning.  For example,
> amd_resume_runtime() calls amd_sdw_clock_stop_exit(), which restarts the
> clock and PING frames before calling sdw_bus_exit_clk_stop(), and
> swrm_runtime_resume() even calls sdw_handle_slave_status() directly:
>
> drivers/soundwire/qcom.c:swrm_runtime_resume() {
> 	...
> 		qcom_swrm_get_device_status(ctrl);
> 		sdw_handle_slave_status(&ctrl->bus, ctrl->status);
> 	...
> }
>
> When the first PING frame after clock restart arrives while mgr_dev is
> still in RPM_RESUMING, the manager IRQ/work handler clears its state-change
> interrupt status register and calls sdw_handle_slave_alerts().  With
> pm_runtime_get_if_active(mgr_dev) returning 0 and pm_request_resume()
> doing nothing in RPM_RESUMING, sdw_handle_slave_alerts() returns without
> clearing SDW_SCP_INT1 on the peripheral.  Because the peripheral stays in
> SDW_SLAVE_ALERT on subsequent PING frames with no new ATTACHED-to-ALERT
> transition, no further state-change interrupt fires once mgr_dev reaches
> RPM_ACTIVE.
>
> [Severity: High]
> Can returning 0 here without clearing the peripheral's alert registers
> cause qcom_swrm_irq_handler() to spin forever and deadlock
> swrm_runtime_suspend()?
++

As per our understanding after walking through the QCOM driver code,
this scenario also appears to be a false positive.
The deadlock scenario in your table references
disable_irq(ctrl->irq) inside swrm_runtime_suspend(), but as per our
understanding swrm_runtime_suspend() does not call disable_irq().
Our understanding of the actual suspend sequence is:

   1. Write INTERRUPT_CPU_EN to mask interrupts via register
   2. sdw_bus_prep_clk_stop() -- SoundWire protocol clock-stop prepare
   3. sdw_bus_clk_stop()      -- stops PING frames on the bus
   4. clk_disable_unprepare(ctrl->hclk)

The do { } while (intr_sts_masked) loop in qcom_swrm_irq_handler() does
continue while SLAVE_PEND_IRQ is re-asserted after each INTERRUPT_CLEAR,
but as per our understanding sdw_bus_clk_stop() terminates PING frames,
after which SLAVE_PEND_IRQ deasserts, intr_sts_masked reaches 0, and
the loop exits naturally with no permanent deadlock.

It is also worth noting that this patch improves the QCOM situation
relative to the original pm_runtime_get_sync() code.  With the original
code the IRQ handler could block in rpm_resume() waiting for the
manager's suspend to complete—a true deadlock if the suspend path
synchronizes with the IRQ thread.  With this patch the handler returns
immediately, so at worst the loop iterates at PING frequency until
sdw_bus_clk_stop() completes.

@Srinivas, could you please confirm whether our understanding of
swrm_runtime_suspend() is correct and that sdw_bus_clk_stop() is
indeed what clears SLAVE_PEND_IRQ, allowing the loop to exit?

> Unlike Cadence and AMD managers, qcom_swrm_irq_handler() runs as a threaded
> IRQ handler that loops until SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ clears:
>
> drivers/soundwire/qcom.c:qcom_swrm_irq_handler() {
> 	...
> 			case SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ:
> 				devnum = qcom_swrm_get_alert_slave_dev_num(ctrl);
> 				if (devnum < 0) {
> 					dev_err_ratelimited(ctrl->dev,
> 					    "no slave alert found.spurious interrupt\n");
> 				} else {
> 					sdw_handle_slave_status(&ctrl->bus, ctrl->status);
> 				}
>
> 				break;
> 	...
> 		ctrl->reg_write(ctrl, ctrl->reg_layout[SWRM_REG_INTERRUPT_CLEAR],
> 				intr_sts);
> 		ctrl->reg_read(ctrl, ctrl->reg_layout[SWRM_REG_INTERRUPT_STATUS],
> 			       &intr_sts);
> 		intr_sts_masked = intr_sts & ctrl->intr_mask;
> 	} while (intr_sts_masked);
>
> CPU0                                  CPU1
> swrm_runtime_suspend()
>    /* mgr_dev is RPM_SUSPENDING */
>                                        qcom_swrm_irq_handler()
>                                          do {
>                                            sdw_handle_slave_status()
>                                              sdw_handle_slave_alerts()
>                                                pm_runtime_get_if_active() == 0
>                                                return 0;
>                                            /* SLAVE_PEND_IRQ still set */
>                                          } while (intr_sts_masked);
>                                            <-- spins forever
>    disable_irq(ctrl->irq)
>      <-- waits for IRQ thread
>
> Because sdw_handle_slave_alerts() returns without clearing SDW_SCP_INT1 on
> the peripheral, SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ remains asserted in
> SWRM_REG_INTERRUPT_STATUS, so qcom_swrm_irq_handler() never exits its loop
> and disable_irq() in swrm_runtime_suspend() hangs waiting for it.
>
> [Severity: High]
> This problem wasn't introduced by this patch, but nothing serializes
> [1] sdw_irq_dispose_mapping() against sdw_handle_slave_alerts()
> calling handle_nested_irq(slave->irq):
Agreed, this is a pre-existing issue and out of scope for this patch.
A proper fix requires clearing slave->irq and synchronizing with any
in-flight handle_nested_irq() call (e.g. via synchronize_irq()) before
irq_dispose_mapping() runs, or re-introducing lock protection around
both handle_nested_irq() and irq_dispose_mapping() so they cannot race.
Happy to follow up with a separate patch.
>
> CPU0                                  CPU1
> device_release_driver_internal()
>    sdw_bus_remove()
>      slave->probed = false
>    device_unbind_cleanup()
>      ...
>        sdw_irq_dispose_mapping()
>          irq_dispose_mapping(slave->irq)
>            ...
>              delete_irq_desc()
>                                        sdw_handle_slave_alerts()
>                                          handle_nested_irq(slave->irq)
>                                            desc = irq_to_desc(irq)
>                                            raw_spin_lock_irq(&desc->lock)
>                                              <-- NULL pointer dereference
>
> 1ccb7bb13c00 ("soundwire: Move handle_nested_irq outside of sdw_dev_lock")
> moved handle_nested_irq(slave->irq) ahead of slave->sdw_dev_lock and the
> slave->probed check, while sdw_irq_dispose_mapping() disposes of the IRQ
> descriptor without clearing slave->irq or synchronizing with alert work.
>
> [1] https://sashiko.dev/#/bug/linux-90121507-1cdf-435b-b5f4-ce9da544a790
>

