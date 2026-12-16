Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797384962;
	b=PiEBHlyxFP7apisSPmRZva7a2QYA+ZClnvBIaajioInGbgMWH5o7Y+rSH+y0zyejnDE0
	 X1xB7ovjLi2udgK0e4HeJASvrF/oLBZnG0RPwSJUlAEluprNFoLerf2ORrpUz+GKLU81w
	 EqfdB2qBOiSi5VfOVpF90oxl1UXED+PC0ngwcXQdx7Ck21b18BkzcH3Z/5OscB3SxQx6m
	 MCg3oS1qdUMjgxZPiq+t6XGjyHkB8f2bVlWCkbP+aVJ+LfhUJHwVNNWcGySBPGtYYLMvU
	 ic5xwfxgeXBX/THc8rIBum7SaSn2zgJJ9XT49bGhKvDJO41u7I84cWkT1o01Bhof3NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384962;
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
	bh=X49Hn7elyHuUqL84BufmSXQplHgLFycBNpNGEV5d8aw=;
	b=HAYMEzHIS7P9XZKptLcEBCtZWVNoKGkfbh8RBaVV9/0ft/Pew2q8CjzkYlIEFFm+LdsK
	 QSD+uxN5dwbjfgZOdmE1mtWrmoLz29m4mIr78kl2DJmYV/CR2Y3Vced0LHxX2nYUlmfAf
	 wmjM2gDRws4HQCgm8UlbH0/LjlUOFld8KmUtuvwgXl31t8GQ790sLMPDt6cieou0GgAvL
	 vuCWX+1InjQz9Tf+8QEI4TKtShglKG3tKZPCJYPDN0z1wQiKR6sRQrfp02X9EQJRPEWd1
	 unoPBf5lIAX7ds7NVebuf1wTnQFlY8IDTiTn/UuJfWLb5aSH6F9QZfFDcLB0mdVh9cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FLPTWFMS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.69
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010069.outbound.protection.outlook.com [52.101.61.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68843606A31D;
	Wed, 16 Dec 2026 01:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68843606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FLPTWFMS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sTaEzkIfWNyLAMEd+1FQvYXneS9s4MkQ9QrNF3j8IUJ4cqAjeixkxfOJE93IKEN2ojVtdC5dnJiPOYkQZv/7LfHnA9u/oyVQsmYeqdMT15IqptQlEZqixBIxJjaYKxDu+cQh2aao3Ed8hBuftBbeTgbowZvwyvfXXA9ziRjaiL1LZu2SB+pOyKtJvkL5d1QTTwCZ8l5gA8wduvMKv45SbWCfNSg0ulwdTpbHN0csW2GX/j43KCcCB0aAcsDkwZuxOwovJlblF65W8F2GBnx5KnEp0U1dE/yIHj3niOIDkJ5lIA1W1B2s20aBiLdM1x2U1+lCz7fp4pMEdmCyfIpPKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X49Hn7elyHuUqL84BufmSXQplHgLFycBNpNGEV5d8aw=;
 b=oxILRwymHW+6rml0pIFFC1tPWUFEUCS37mroR0yENmcygDNjoEUR9A3ViqW3HNE2R2oCGGrlTE7fY0Is+98RXQSAmDNrCx3ItwjWfuTAz7tv00VLiR7hCFzX6ErBJtHjsXbm1JZBzBdRdC1xBHEgKf7Cal0ToRuYxO2URYuGMYrR2PJSpxgSR4+jt+C2bBKx67jg0MYVkKBeega3BFgN1DONUXJVZp0CIqvkfdUhcgHNAki6qcC7RfHYM41RKoDMWvaoIMv750tL7UmvkiQSBTLoa7YqVC/2anwSl4fVIU/0zcinUcK3KFvyc0EF7QB/ymgUFq7CVZblQvdYGw82SA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X49Hn7elyHuUqL84BufmSXQplHgLFycBNpNGEV5d8aw=;
 b=FLPTWFMS6W7qCGgNKkr6r1WMVueVH880k5jc/WYFjpChBorReBCLqw5eNWs4ySp+EMqYGHEwXgSMbT+bsZ2oW6xlCHCHwRHSBrSG1wuLeJWXR0oAxxwa9zNgEoUHE3ar+RdsyHEmfhVRGN8rB1rJdlMFqRoeHyCuFrNaNDzKuv8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by IA1PR12MB9740.namprd12.prod.outlook.com (2603:10b6:208:465::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 01:35:58 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 01:35:58 +0000
Message-ID: <83771b70-e618-4ce6-8d86-1e313ead443f@amd.com>
Date: Wed, 16 Dec 2026 07:04:25 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 20/24] soundwire: amd: fix interrupt gate and work
 drain ordering in PM ops
To: "Liao, Bard" <bard.liao@intel.com>, "vkoul@kernel.org" <vkoul@kernel.org>
Cc: "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
 "pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
 "Basavaraj.Hiregoudar@amd.com" <Basavaraj.Hiregoudar@amd.com>,
 "Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
 "venkataprasad.potturu@amd.com" <venkataprasad.potturu@amd.com>,
 "Syed.SabaKareem@amd.com" <Syed.SabaKareem@amd.com>,
 "Mario.Limonciello@amd.com" <Mario.Limonciello@amd.com>,
 "Richard.Gong@amd.com" <Richard.Gong@amd.com>,
 "Poojitha.N@amd.com" <Poojitha.N@amd.com>, "lee@kernel.org"
 <lee@kernel.org>, "linux-sound@vger.kernel.org"
 <linux-sound@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "Harsora, Deep" <Deep.Harsora@Dell.com>
References: <20261124085033.682755-1-Vijendar.Mukunda@amd.com>
 <20261124085033.682755-21-Vijendar.Mukunda@amd.com>
 <SJ2PR11MB842479076E8A0800902D3494FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <SJ2PR11MB842479076E8A0800902D3494FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0100.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:af::9) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|IA1PR12MB9740:EE_
X-MS-Office365-Filtering-Correlation-Id: 77cb7d29-46dd-495f-8ce3-08df5b14ef07
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|261022075727099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	na9pgD26iwJqgTu4IJXuPjhcRrV35fEEdt43CvY8pyxJ3OvA4KFeVWMk4DUM3QH+4LGvP0keR/t6lJh3ZpQq8RF3vRzGjT2QX/qqoAPxXUKxYUtZNY8L0BmeLU5y/K4o1+Yq+vBkmMWjywNp5EBaZ3ClK0MzFP8SRp4MbNudhlRfid4WOZ79EzidB0CNV61CWdh0FNmvvZ3gr0qL6DRC3a1R65zDx7aRMWkB2jv8F14suRa0IAZ2O8hLWVGAfhD7gqIruJIiTQ7QdPGCzAwMxI91eTgw2s75I5RQPTaBw2JqKwLldYj1efK45yoMVosNAXyyQ7T3S0lmv5JLa55BRJSOP5AeFoFQ9WkeFg6VyvaPkDFlniIBuLlzy1E+lED99az4mmw1FBiIBFSFiwJJ/G3CGo4TAfJX3Nur49Kd+LOi+oD9If6oqk3Vpgvq0MaX4BfbRAbzPnHEWhta53FqWfqEsXjpC+1scFWpV/OKE0uDW+wwHU/fiHjWNzQgIFRZjNPKe2XdSFpTdD781j9ixuCdg+noZcWtN/GLI+cFM/ZHc2vOJsXbEjG7Jl5nlQ3EnUSFq97JL3/ln2pOSdTson1rT3QPrDDY3d4Jw7ajGfQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b1NhN3hzZGcrRklySHRBa2kyeHlrSlY5eGxRQ0J6aHZpejEwVE9Dd3BkSERq?=
 =?utf-8?B?Mi9GMHJUbHh3MnpSZGYxbXc4SmVNK3RqVFNUY0x4ckFSUEJuUVExUXpONXZN?=
 =?utf-8?B?WitEeHFFWVJ5b1FIbEc0em5sQVRDZ2pVZGY5QzEySDFyc0RDYU81LzF6OVJ5?=
 =?utf-8?B?TWxtcTVpeVdudzlYbkR1WVd2UVZSYjZHdG1yQ2I5S2EvV2piaDc2QlVTZWRM?=
 =?utf-8?B?Y3hZKzErRk5rQTFLQ3VGN3ZhWWZNM0JnUzJUTHpiVVdaWktCZythYUxna0pK?=
 =?utf-8?B?TVN1UHRTK3FqY1FTaDgwNnFaYXJzc09ZN2tucXdzd3FtM0NXSGVsMDVIMENQ?=
 =?utf-8?B?NklYUVNsMlRYd0RiNFJLbzB0N0gvekcrUndoRVROYzVOb1UxY1pDWVQxdW1h?=
 =?utf-8?B?NlFwNGI2SUtzNW05OU9aVkhnZGxDV2RhV0VMaW80S1d2QVNSS1VvZGRESHlU?=
 =?utf-8?B?MGxMNDRPZTM2K3hpZnZNN2xuODdYbU1aTmxTdmlSZWYyS3MvMzNiUFhzazZT?=
 =?utf-8?B?TDRVaFRPSkV5U0NNdndNdFd2WTZoTC9jckh6YmZ5dURJbmlFMGJIUTFtU0lM?=
 =?utf-8?B?SDhhaDM3TDl2bE82M2hIMm1MSk1FVkxwek5zeTY1TG9JUTZxaUpPbk1lYUhn?=
 =?utf-8?B?TFBlSmpWNXk4WWVMNVFabG0vQitDamttc0JrcHBjN3NCNS9hbm80RzRoUU9K?=
 =?utf-8?B?UEtsTDNZMlBGYVBXVHRjOXY5VzlaeEJKN0hiTDFBVnZqQ3liaEd1UGhzam56?=
 =?utf-8?B?NmVUQ25CMzduK2VVZ0QrT1BNazlNcEgvUUhNV2YrS1NCOUZFeSs1a0F2WEh2?=
 =?utf-8?B?ZEJEL0dRRithS2dKb2ltQTdnc2Z3aDZzb083RHN6b05NWEZuaUxQaGJHWmVD?=
 =?utf-8?B?a004eW8rNThDRjBFMlROWk5NTkUxYkdTZEpJaWkwbm5Ua2JhUSttOVo5Q0pt?=
 =?utf-8?B?allzY0FRei9Jdi94MjJQTk5wRTgwV2Vjc2pBb3JXTmNSZ0w4SzNQK1VzcVJG?=
 =?utf-8?B?cVdqSkNwdlpUeXhMcmY4MFp5cnhRcFBhVktPU3hkZmF6SkFUZWRPR2lUZHIz?=
 =?utf-8?B?RHZLUDFzU2M2YXRNRGpoQUpwOS9VaWxudTE0eEFtMHhjcFRYRU9VV0doMG5q?=
 =?utf-8?B?d0s4cktLV3ZJVVB1MkFxNlg2dkFOMi9kcGFjbGE2RThzSFUvZm43Rmx1Z2xM?=
 =?utf-8?B?RVNUR1hQWTgzREJxZ1RQVkZqVVpyOXFXUWhqWktBTnJxMnJ2ZGNqODJvTEVY?=
 =?utf-8?B?cHRsMThmUUMwMXZVN0xJN2NDRGRIWWlJcFZGQytobkh0QzkvWTVqazZxdWlW?=
 =?utf-8?B?cTVoYVFLRjNpU1B4aitXeVdTZ00rVEFEL0dCYVNWdlduNXhGMVhKTkdPZXBV?=
 =?utf-8?B?bUxqamdKTEk4OVl3YVp3eXQ0YXZpNTdXd0xHbjRWTm5YTGNvL2RtVzdPOGx2?=
 =?utf-8?B?TVkvMmdVZDFrbVlLRjYzRU41T1FFaHIxUE9sbi85VzA4aTdNYnBHODY4aUJ6?=
 =?utf-8?B?ZVRqTjBXQ25Na1R3YXpQaWFrU0ZWMzIxRGE4LzZzQmNrbUV4alZZSGFId3Rh?=
 =?utf-8?B?dStTdmZjVHNBai82VTF0K0JXMVpObGJlQ3d2b3J3QzhZT3FFZ1RyVnh6clhE?=
 =?utf-8?B?QXVnY1FIYklzaHEyb0dxZGdzZE51OG54aVl4UWp2V0l4UUVVZ1lwaVpMTVRH?=
 =?utf-8?B?NkdIV2k4Qzd4bTc5U3dXQzYweVl4MEh5QURwazJMWjJzZVlJc3ZMeWx3T1Ax?=
 =?utf-8?B?UE9iQUFBa0xaL1craWROOEhZTG9XNGRodWNMdHpQSUZUY015UHNrblZZRzJr?=
 =?utf-8?B?YkI5ZmNRMjlxMVEvSTNKOFFxT0xDMERVWmJRSE5xMkVRZER1SFdkVWJYZUZu?=
 =?utf-8?B?aTRYM2p3REpvNnBUZXlmQVNPUXNPZFIwd09LdnFScWR6K2RPWndnQ3dMSlJt?=
 =?utf-8?B?dWxSZldzMzF0RXVtZlRXQ0RWY1UrMDZSWTlGOWR1WkdGT2p3L21LYWttYVVp?=
 =?utf-8?B?NkpvVXBYcHk1bHg4cEJ5amhTM01iWTJOM1hodVExb1A0TDdIZ0M3dW0zNkx6?=
 =?utf-8?B?eXBaY1A2cE9VeEYvWWZjTmZoKzd4NGxBM0FGcFlpWGs4TFRqTGlVLzVNbDhH?=
 =?utf-8?B?TjNoc1hHYkVmUWpualc2S3c5VERCa1NOR0F1VlBLMEVOeXlFblh3bk05OTRZ?=
 =?utf-8?B?MmxlUHN6N0NwSWtacEhmM2JndUx3NlhyNWlLV1dSZGpQZk5ycXA4cUp3T214?=
 =?utf-8?B?THk2ZGswV3dUUW5FSlNzV081Mm5WbFY1VHBTcUhvWm43TmRLbHZPODcrNUtU?=
 =?utf-8?B?d3pOUTEvRFFOYk1NM3BrT2d2Y2o0TmJBb3RUUkczQTJVdkJka0NqZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77cb7d29-46dd-495f-8ce3-08df5b14ef07
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 01:35:58.5947
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hmi/gdDK8HEioMTvKxSkkytnntOSRzPR76HrVDGiI5ROb5M2TqzozDkNi0N/Crg/24wLumCTx5aB+H0jixODVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9740



On 12/15/26 18:22, Liao, Bard wrote:
> [Some people who received this message don't often get email from bard.liao@intel.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
>> -----Original Message-----
>> From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>> Sent: Tuesday, November 24, 2026 4:48 PM
>> To: vkoul@kernel.org
>> Cc: yung-chuan.liao@linux.intel.com; pierre-louis.bossart@linux.dev;
>> Basavaraj.Hiregoudar@amd.com; Sunil-kumar.Dommati@amd.com;
>> venkataprasad.potturu@amd.com; Syed.SabaKareem@amd.com;
>> Mario.Limonciello@amd.com; Richard.Gong@amd.com; Poojitha.N@amd.com;
>> lee@kernel.org; linux-sound@vger.kernel.org; linux-kernel@vger.kernel.org;
>> Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>> Subject: [PATCH v9 20/24] soundwire: amd: fix interrupt gate and work drain
>> ordering in PM ops
>>
>> Fix ordering and sequencing bugs across the CLK_STOP_MODE and
>> POWER_OFF_MODE suspend paths:
>>
>> amd_suspend():
>> - CLK_STOP_MODE: cancel_work_sync(&amd_sdw_work) ran without first
>>    closing the ACP_EXTERNAL_INTR_CNTL delivery gate or draining
>>    amd_sdw_irq_thread. An ISR already in flight when the drain
>>    completed could re-queue work after cancel_work_sync() returned,
>>    racing amd_sdw_clock_stop(). amd_sdw_wake_enable(false) preceding
>>    the work drain was also redundant: amd_disable_sdw_interrupts()
>>    already masks all SDW interrupt delivery including wake. The
>>    amd_enable_sdw_interrupts() call after clock stop restores all
>>    state-change, error, and delivery masks; in CLK_STOP_MODE only the
>>    SDW clock is gated so no state-change interrupt can be asserted after
>>    clock stop. The wake bit is not part of the restored masks; wake
>>    interrupts are only asserted when the system transitions to D3.
>>    If amd_sdw_host_wake_enable_by_rev() returns -EINVAL the operation
>>    aborts; this indicates an unrecognized acp_rev, which is an
>>    unsupported configuration on this driver.
>> - POWER_OFF_MODE: same missing gate closure and irq_thread drain
>>    before the work drain; a redundant amd_disable_sdw_interrupts()
>>    call was placed after clock stop instead of before the drains;
>>    amd_sdw_wake_enable(false) at the top of this branch was
>>    redundant because amd_disable_sdw_interrupts() (now moved first)
>>    already zeroes ACP_SW_STATE_CHANGE_STATUS_MASK_8TO11, which
>>    covers the wake bit.
>>
>> amd_suspend_runtime():
>> - CLK_STOP_MODE: neither amd_sdw_irq_thread nor amd_sdw_work was
>>    drained at all before amd_sdw_clock_stop(); the interrupt delivery
>>    gate was not closed before the drains and not reopened after clock
>>    stop; amd_sdw_wake_enable(true) was placed before the drains
>>    instead of after clock stop. If amd_sdw_host_wake_enable_by_rev()
>>    returns -EINVAL the operation aborts; this indicates an unrecognized
>>    acp_rev, which is an unsupported configuration on this driver.
>> - POWER_OFF_MODE: missing gate closure, irq_thread drain, and work
>>    drain before clock stop; amd_disable_sdw_interrupts() was placed
>>    after clock stop instead of before.
>>
>> Fixes: 86a4371b7697 ("soundwire: amd: fix for handling slave alerts after link is
>> down")
>> Reported-by: Lee Jones <lee@kernel.org>
>> Closes: https://sashiko.dev/#/bug/linux-3b774ace-00cf-41e6-82eb-
>> 85cd43f5e1d6
>> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>> ---
>>   drivers/soundwire/amd_manager.c | 18 +++++++++++++-----
>>   1 file changed, 13 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/soundwire/amd_manager.c
>> b/drivers/soundwire/amd_manager.c
>> index f9e99c682839..9f717a9033e4 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
>
> [...]
>
>> @@ -1511,18 +1513,24 @@ static int __maybe_unused
>> amd_suspend_runtime(struct device *dev)
>>                return 0;
>>        }
>>        if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE)
>> {
>> -             amd_sdw_wake_enable(amd_manager, true);
>> +             amd_disable_sdw_interrupts(amd_manager);
>> +             cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>> +             cancel_work_sync(&amd_manager->amd_sdw_work);
> Before this patch, the runtime suspend path did not wait for
> amd_sdw_work at all. This applies to the POWER_OFF_MODE branch below
> as well.
>
> amd_sdw_work calls sdw_handle_slave_status(), which can end up in
> sdw_handle_slave_alerts() and pm_runtime_get_sync(&slave->dev). If the
> Peripheral is runtime suspended, that resume propagates to the manager
> device, which is RPM_SUSPENDING at this point. The work then waits for
> the manager suspend to complete, while amd_suspend_runtime() waits here
> for the work to complete.
>
> This is the circular dependency that patch 24 tries to address in
> bus.c. Patch 24 has now been split out and is still under discussion
> (v3), so if patches 1-23 are applied on their own, this patch
> introduces that dependency in the AMD driver without the bus.c side.
The bus.c fix is being taken as a completely separate independent patch
and is already under upstream review.  Since the two fixes are
independent, a commit message or cover letter update is not required
for this series.

Skipping the cancel_work_sync() for amd_sdw_work is not safe: without
the drain, amd_sdw_work can race amd_sdw_clock_stop().

The circular dependency is a theoretical scenario with an extremely
narrow timing window that has not been observed in practice on any AMD
platform.  This series contains fixes for functionality issues
affecting shipping AMD platforms, and several dependent patch series
including new platform support are queued behind it.  We would like
the bus.c fix to not be a blocker for this series.
>
> To be fair, the Intel driver has a similar pattern in
> sdw_cdns_clock_stop(), so I am not saying the drain itself is wrong.
> But I think the dependency should be stated explicitly in the commit
> message and the cover letter, and the series should not be merged
> before the bus.c side is settled. Alternatively, could the runtime
> suspend path avoid waiting for amd_sdw_work while it may need to
> resume the manager?
>
>>                ret = amd_sdw_host_wake_enable_by_rev(amd_manager,
>> true);
>>                if (ret)
>>                        return ret;
>>                ret = amd_sdw_clock_stop(amd_manager);
>>                if (ret)
>>                        return ret;
>> +             amd_enable_sdw_interrupts(amd_manager);
>> +             amd_sdw_wake_enable(amd_manager, true);
> Before this patch, the wake mask (BIT(16) of
> ACP_SW_STATE_CHANGE_STATUS_MASK_8TO11) was armed before the clock stop.
> Now it is armed only after amd_enable_sdw_interrupts(), and with patch
> 15, amd_enable_sdw_interrupts() starts by writing 0 to
> ACP_SW_STATE_CHANGE_STATUS_8TO11 and _0TO7.
>
> amd_sdw_clock_stop() sets ACP_SW_WAKE_EN at the end, so a peripheral
> can signal a wake from that point. Until amd_sdw_wake_enable() runs,
> BIT(16) is masked (amd_disable_sdw_interrupts() cleared it, and
> amd_enable_sdw_interrupts() restores AMD_SDW_IRQ_MASK_8TO11, which
> doesn't include it), and the wake status in STATUS_8TO11 is cleared in
> the middle of that window.
>
> Patch 15 justifies the clear with "After amd_sdw_clock_stop()
> completes, hardware cannot assert new STATUS bits, so the clear loses
> no real events", but BIT(16) of STATUS_8TO11 is the wake status
> (AMD_SDW_WAKE_STAT_MASK), and that is exactly the bit expected to be
> set after the clock is stopped.
>
> If a peripheral signals a wake in that window, is the event preserved?
> In particular on ACP6.3, where there is no D3 transition and the wake
> is only reported through STATUS_8TO11. Would it be safer to arm the
> wake mask before the clock stop as before, and only clear the STATUS
> registers when the manager is (re-)initialized?

On AMD platforms, after the SoundWire clock is stopped, wake interrupts
are the only possible interrupts.  A wake signal requires the manager
to have entered D3 state.  On ACP6.3, even with interrupts enabled and
the wake mask armed, no wake signal is asserted until D3 is reached.
The described window does not exist.
>
>>        } else if (amd_manager->power_mode_mask &
>> AMD_SDW_POWER_OFF_MODE) {
>> +             amd_disable_sdw_interrupts(amd_manager);
>> +             cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>> +             cancel_work_sync(&amd_manager->amd_sdw_work);
>>                ret = amd_sdw_clock_stop(amd_manager);
>>                if (ret)
>>                        return ret;
>> -             amd_disable_sdw_interrupts(amd_manager);
>>                ret = amd_disable_sdw_manager(amd_manager);
>>                if (ret)
>>                        return ret;
>> --
>> 2.53.0
>>

