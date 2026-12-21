Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797825726;
	b=qjkujob7DKcAwseXlfcYQORbgf6ijVOlnrFYvn1EJmf3hhI6PL6ipvFeFkiTiD7t5ann
	 +z/SY7wosGv+f7AD6XDaNIb3vTFmR6/sHwmxwL7o3kO6OJ1ePMpHN1TfE6oEcihq/bleF
	 M8t+KNMYOr+Qxo3cn5YfKBljS6KxKzMgfRwgk4jVDx6LAkN4SCBu6xJaqr+Q6tTsBZooo
	 cy9hisCiRTZAHnCoZARCFIw+Lzf7nnfE+jA8ZQly1GO0irOnuDBg3tBokJHryO/u0KB8l
	 A7dYLTCeOtrz5dDFRydfH20Lxh24T0sp1Zq3jegIc+wRjX6KZeSw8dKGLYhVrxl3srg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825726;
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
	bh=CHRh0S/qUlN4mVgvuSDdahdkf4wXvnGLBHvTAzeWUIY=;
	b=gYqV0DdUQwgNQElrGulGKQ1t+ffUGVOep0F39/O54WN7CujxMYV/T5Ps3uAwfmTC0JCT
	 ip5csNvMDbPMJJveUgJLVCE1l6wdMyiac7PLgkF/F44fekOCgwBwpQEp3TBDFd9bLBf0g
	 8On9C94Qym1GNZId14wxweBgXr2XyeHHhCjJiwk8K2x9RyVCdDJ4UYlm0sr4q+TydGPtk
	 n25Bjm3Hp4Dm4R1ugHrJd/ocPqhbqKEM9VrX7YrK76pdz3aJqlb0WA1E+MQgHQZgP+318
	 nBEzFY4OFYoW/hikgQd8uRsq0bNMjN/nToeY8UWPR7LrP8BxWrReufpEK5mY9JpMgQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eDiLE2AZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.31
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011031.outbound.protection.outlook.com [52.101.62.31])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A45606A31A;
	Mon, 21 Dec 2026 04:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eDiLE2AZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X1d9f3VWtU8PYrXixNnS6VDEt//LijBCqsyEvfuAE03SkUb23l13rVJMbTGU7n+5bdJIAxmSy0jqNhvDAjt28rDxtRMtrkf8lHbfwZYImx4qe493C3Y8yH+Y0bnO7kruRjzBmPFLL0NZCbpvuv8kKNWa6jfoN5QR6rgL3f8DvvhfnkO3l+au0vtNxmReAeCGe+agZ39JPtyIfHVbnNYMlrqhGcNTQ8JTookX1/jkuXTJEFTIDJfvPJb3V21TfUVF+ui8toWjTuPlHRIRqsYc/ENV5QTmhQuKBDzut5pvPTXa67Koqwfh8mnGyrKtNN9gsaWj357e7oy36ujNo1hd7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CHRh0S/qUlN4mVgvuSDdahdkf4wXvnGLBHvTAzeWUIY=;
 b=WIwUtowURUrkeI3KZOPJLNWXPSibn97yv8QwrMVSp7ZByG4TOI8Ib0bfQQo8MgHL+k2xvf6wkSmhcwpTQlV8iMfxZjLXmXzxVOzUseNmxp3Bh3u8a2hyeJFPmiwn6AqR6u9kcORsg5BZ7y6NMNZfbfov00At+1HLPMpk74TZIC7Fk+ftIz7aqxDv1jKlA6ZZv2JdD00J2HWO2mmvwlVMiXFlcZDpBfHurUYZCzMhFShg3/7p3jwu4zp1mu1SgejN7x50c495dfdIEluRLKLMOFtatM0CgnxpYDmRKqSnpM187kgGLrWfaYUn0/jB+ErDMjQ/L73c1Rpm0oiqw7kGSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CHRh0S/qUlN4mVgvuSDdahdkf4wXvnGLBHvTAzeWUIY=;
 b=eDiLE2AZO28XGmZOuRKCd273br7KoFVoY/3F0y8ixm05caxUYDZUOVL1Vg0hx3XLC9W5OygjkFP8LBeK7hFDradT4g0XBB7pGRo+7miLBc2YuQFR7jIMI+jRiSMyIUGcZ+PKcQA87Qt3tr3mm1jl1ZuDxeM01oT0cwitFDZJX8Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SA5PPF8ECEC29A9.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8d5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 04:02:03 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 04:02:02 +0000
Message-ID: <4c4c6611-29b8-442f-8f45-54e7612ca830@amd.com>
Date: Mon, 21 Dec 2026 09:30:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 08/11] soundwire: generic_bandwidth_allocation: fix
 hwidth for skipped block offset
To: "Liao, Bard" <bard.liao@intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 "vkoul@kernel.org" <vkoul@kernel.org>,
 "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>
Cc: "Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
 "venkataprasad.potturu@amd.com" <venkataprasad.potturu@amd.com>,
 "Syed.SabaKareem@amd.com" <Syed.SabaKareem@amd.com>,
 "Mario.Limonciello@amd.com" <Mario.Limonciello@amd.com>,
 "Poojitha.N@amd.com" <Poojitha.N@amd.com>,
 "Harsora, Deep" <deep.harsora@dell.com>,
 "Richard.Gong@amd.com" <Richard.Gong@amd.com>,
 "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-9-Vijendar.Mukunda@amd.com>
 <92ca95cb-443b-474d-8e33-af6304edb092@linux.dev>
 <c3af39ca-3f35-41da-a5fd-953ca0900f6a@amd.com>
 <4d735202-e3a2-4363-a354-2bf756bf3f77@linux.dev>
 <SJ2PR11MB8424BF1EB20D51DA9AD64EFAFF5C2@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <466c3d87-e049-4696-ad5a-acb5b42e782b@amd.com>
 <ff3ebf80-0e58-4aba-96d2-c8fbd3705808@linux.dev>
 <ae148527-7147-4849-92fe-0feecd1b019e@amd.com>
 <SJ2PR11MB8424548C7D2FCBC20B152386FF592@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <SJ2PR11MB8424548C7D2FCBC20B152386FF592@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN2PR01CA0104.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:27::19) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SA5PPF8ECEC29A9:EE_
X-MS-Office365-Filtering-Correlation-Id: fba30122-3fab-4051-75a5-08df5f172b26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10067099003|6133799003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261022113327099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|11063799006|56012099006|4143699003|5023799004|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	JsiVqNi8a2yXW9kujpkR3tbhCJjkhYeDxXa81FhlBteiymNtwj5yqFL6rveMEtexqgSXCCbytNUPLdWKk1oJvzdByR0OwTuOM1vTG+HviD48rcgiZdRcD0J0iHP0Umr06o4ME+tPYcn6tC3/46Wq+2hIu9zdlvqw5U5kK/rMAYWHuYbbfM8gqFa1jzuEdGtInPcNToGQwEoZrlzawSAvqdAS1ET77fzSXELjtAvT9DEESeLZ6ewiJU7IkoSp2a4gBdX5SWC+1N7w9mQ3Jegtj5fbNJ+jEqkg3BhbfJtW2QPjhecDayMqiGo++0ZKtzeMARuRHEkDVT/RXH2TiAdEyql9ZmsOsxhRWxCNsH+R5vhVA4sXs6gSNtiFtxgepELsNTLkCTt9q4LpK8s9ZKmt+gctf5633vbu9Tjtx7/eLIXUhbG5QaudxwP0qc7up0Kxq1DIyIGGmIOKOnIwzNpmaY85k9IGhP0Aoxc166juRRnXlKl2uWiq8BBxvuHSEaJq6m9gK5j07XE/vkK0E2dtCItnACwJMYFIYlYWIHyXxti7IbceqnM+MWOT6CXNhFeiYCaWLHiOSPGn7hdIw/8JPYYuIJKtvCNlA6yv2KeoFbDsCu4W6W0hIsDGxQecnx/8EuWWH3Obmmx1DMbLOUaaHRCfD+/4KE4LejSbqv1PHuw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(6133799003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261022113327099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(11063799006)(56012099006)(4143699003)(5023799004)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N1lCODZxelNjZnBDemZSY1hNdWkyRzdzaGQxQXR0cXRRRXJ3MFQrNmFNTDR4?=
 =?utf-8?B?MWxYYVE2dHozdFAvL2sxWnNDOVlIeTB5bEI3WDY5MEVEK1VMZGZHSy9ZNmNQ?=
 =?utf-8?B?TnRZZkVjdUxCWS9qZHdNdjArRFJycUNuald4aHM5OG1KVE12c0NYc0NjOW9t?=
 =?utf-8?B?TTYySWc4SnRNZUxGcEhORDcvL0R5Tlp3cHdhWUVMMncyZ2JFYzcwamgxQjlH?=
 =?utf-8?B?L1V5YUcyQ2ZhcUZGVWh5SmFtKzIvOEd6ZnljV2dYcTNnTDVBbU8rS0dGZlda?=
 =?utf-8?B?NGVPNnpEdVhndThRVTNwSjU1QThXeTJEbUE0dTFKMXlLVTlpZHdnU1NXSHJO?=
 =?utf-8?B?TkxHZVlFdndKOTQyVFFYdjdFWUJUdGF5MkVWejdBSzlSaERxQ2RBaWZ5eC8y?=
 =?utf-8?B?UFo4b3VrckNOU04va2VIeXlBb1VnODVQOHhxZTJpT2hTak5XMStBak96SEV0?=
 =?utf-8?B?Qm9JczBiSEtIdW9yYkg4NWU0UXpmdlFYbmRMU1prWDFKdkxjWTdWT21pdnZD?=
 =?utf-8?B?TW9SK2xMN3VKMEplcWZNZ3dnY1NMQlJ4bXF2eUZ5WUo5UkhRK2p3TXRqRkho?=
 =?utf-8?B?NnAwemxjeU82L3NXdmlqSGlNZC9yejEvSTRxZkFwWjUvUmozeC96WUV6QXZi?=
 =?utf-8?B?bGlBc3pXZWc1eUxuWlN6aTFNc3FucUlzMUNKRlkyWitsYXRVVUpnL2R6dUVZ?=
 =?utf-8?B?N3gvZGpTT0VCQ0lIdjBNUVZqcDNUL2xPYzB4dnFIL09sQjVteGVRSUxtSGJP?=
 =?utf-8?B?UVhmWnNNWDZ6eUpjQkVTSmhKdmNlcHpFazdVaEFOVG5xQnNtUzJ0cGxMUGZl?=
 =?utf-8?B?TzZuT1Z2dHdEYlBYN2x1SjQwY3ZqZGNqN3BWRXhWeHk4TzBVRWNlVVNQakty?=
 =?utf-8?B?ak1YT2RjNzFySm53MGh0Rk1xRGJQRkppc0x6Uk5oakNIN2ZMYXYzNWdWZ1pG?=
 =?utf-8?B?ZlRpSDdBbkwvNmtveFZ1SmJ5OElGdnVwb2VUWWc4YTQ2VkYyb1hIVG9IVzNY?=
 =?utf-8?B?Y2M2UmRxT29FVGxsY2o2SmtIN3pCRHVLdFV1WmFZVlhRWTQ2Q1JMK2ZRdlVS?=
 =?utf-8?B?NFkvQkxLUjlNYnV1MCt6bllVM3draU5JZ0YvWVhvNmo0M3FQYm1OUmdaRThl?=
 =?utf-8?B?UzdEaGorclVtK2dHK1R4a1RscjJIUUtkNDJtMEJYNWk0bktmV3d3NmxrNkMw?=
 =?utf-8?B?RWNKOGFrdzkrR3Jvd01rY0xGQnpuSzhMSzJkZWhFODl5MkU2dlBhNXBDNHZ6?=
 =?utf-8?B?WEF3bklwVVllYkhIelpJUzdORWszZ1h3MWRvMndHQWliL3ZVSThGdHBQbk04?=
 =?utf-8?B?ei80WENZWWl2d3U1cEI5ZmUydVF2WFprTjdMbGtkV0xWRVBXV2lMam1tTXlV?=
 =?utf-8?B?MVFBTzFkSmp4OVk3L1hwY3NzemgvbkNFZHphQ0Z0ZDlmb2gwNXlLSGd2NTRT?=
 =?utf-8?B?T05KUCtSbGI4WFcyYy9GbUdOcWdLSVdZWTFOYmxjb3Bkdzl3aFh3MWFNeVVt?=
 =?utf-8?B?REVmWFhJWDZzdnpoQ3FscUpsc3J1Mlo1U0Y5d1d6UTNDakVucWUwbXdWMzR3?=
 =?utf-8?B?K3kwVk9CTXkyR0Rnbkl4emc4OE9QQ0JWS25vM1ZZcFQ0cDBwaU1nVFZzMGVQ?=
 =?utf-8?B?ZHZsTU9ncU5VTjJkU3dhM0IyYTRWdnVNK204QkJNUUZYd0dIZUlxMGxpYlN1?=
 =?utf-8?B?RTV4c05zYXVjdE93RFJheFRPL2NxQng1alRrU2R4ZGRqVXBiZDN0aDRqN3dt?=
 =?utf-8?B?M0ZONHFoV0ZacUloZkRsTDVHcitxWG1yOG5MbTJFQXpIVnk1NHFkcnRFWTBE?=
 =?utf-8?B?cTAwa3RXTlMzV3VrNVJFaXNLVnFQSjVicENyUW9Xczc4WDBlNVN4a3g5Zkln?=
 =?utf-8?B?YTBWTndlTWI2TXM2UkRSNG5XSFZwWktqVnlJVUZGa21iSENvcW9Zd2dlR3NS?=
 =?utf-8?B?QTQrbHV5ejVCOHY3ODJPK2U1NWVabEdLSFgwVC8zZjRLNTk2aWNsdHo5TmVX?=
 =?utf-8?B?RVdIYWovYUxqVzYyWnBJYmVmam9JN2dqdTNpamtxeElmUmdTWmVYbzZmeVdh?=
 =?utf-8?B?TVJnQmRram56a1hRNDI3dXdVN2pkSWJoU24rMXhnbkwvQU4vZE9xWk1hdDN1?=
 =?utf-8?B?aVJtbHJIb1pNT25sR3dIaEZ1YldpQm1CbWRYZ1JPWVN5TmtKUG40NGhUV2dJ?=
 =?utf-8?B?Y0xlZ3FpbEl2c0RySDJERzhWUHlPNVpEV2dROFFUdkZyZ3FxWDRlYk4zb2k2?=
 =?utf-8?B?cFhJZG1XRU5TUkdabVlybmNJa3pzQndqUm5OdVJ2bUxNU3NOMHIxRmRRQ0di?=
 =?utf-8?B?ekpjdmxmTDVQQ0JPT3JHTWhKeURGNytDUVVaQUlpV29wRElTYkRPQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fba30122-3fab-4051-75a5-08df5f172b26
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 04:02:02.6333
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DT2puADNqLCmGPdHYJ2Xxp8b8gAJlqlKdRlZud8Gh2dmK2s7F+3K3j2esI1vNVnRdjWF3VsqmcMh4cL607whDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPF8ECEC29A9



On 12/21/26 08:43, Liao, Bard wrote:
>
>> -----Original Message-----
>> From: Mukunda,Vijendar <vijendar.mukunda@amd.com>
>> Sent: Friday, December 18, 2026 5:47 PM
>> To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>; Liao, Bard
>> <bard.liao@intel.com>; vkoul@kernel.org; yung-chuan.liao@linux.intel.com
>> Cc: Sunil-kumar.Dommati@amd.com; venkataprasad.potturu@amd.com;
>> Syed.SabaKareem@amd.com; Mario.Limonciello@amd.com;
>> Poojitha.N@amd.com; Harsora, Deep <deep.harsora@dell.com>;
>> Richard.Gong@amd.com; linux-sound@vger.kernel.org; linux-
>> kernel@vger.kernel.org
>> Subject: Re: [PATCH v3 08/11] soundwire: generic_bandwidth_allocation: fix
>> hwidth for skipped block offset
>>
>>
>>
>> On 12/18/26 14:54, Pierre-Louis Bossart wrote:
>>> On 12/18/26 10:07, Mukunda,Vijendar wrote:
>>>> On 12/18/26 08:50, Liao, Bard wrote:
>>>>>> -----Original Message-----
>>>>>> From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
>>>>>> Sent: Friday, December 18, 2026 6:53 AM
>>>>>> To: Mukunda,Vijendar <vijendar.mukunda@amd.com>;
>> vkoul@kernel.org;
>>>>>> yung-chuan.liao@linux.intel.com
>>>>>> Cc: Sunil-kumar.Dommati@amd.com;
>> venkataprasad.potturu@amd.com;
>>>>>> Syed.SabaKareem@amd.com; Mario.Limonciello@amd.com;
>>>>>> Poojitha.N@amd.com; Harsora, Deep <deep.harsora@dell.com>;
>>>>>> Richard.Gong@amd.com; linux-sound@vger.kernel.org; linux-
>>>>>> kernel@vger.kernel.org
>>>>>> Subject: Re: [PATCH v3 08/11] soundwire:
>>>>>> generic_bandwidth_allocation: fix
>>>>>> hwidth for skipped block offset
>>>>>>
>>>>>>
>>>>>>>>> The hwidth computation in sdw_compute_group_params() used
>> bare
>>>>>>>>> payload_bw when calculating the horizontal columns required for a
>>>>>>>>> stream group. The generic transport programming starts payload
>> block
>>>>>>>>> offsets from block_offset 1, so offset 0 is skipped. Without
>>>>>>>>> accounting for that skipped offset, some frame configurations can
>>>>>>>>> program an hstart/hstop payload window that is too narrow.
>>>>>>>>>
>>>>>>>>> Introduce sdw_compute_hwidth() which adds 1 to payload_bw
>> before
>>>>>>>>> the ceiling division to account for the skipped slot. Also skip
>>>>>>>>> groups with zero payload_bw before calling sdw_compute_hwidth(),
>>>>>>>>> and skip groups with a resulting hwidth of 0 to avoid emitting
>>>>>>>>> an invalid hstart/hstop range.
>>>>>>>>>
>>>>>>>>> Fixes: 9026118f20e2 ("soundwire: Add generic bandwidth allocation
>>>>>>>>> algorithm")
>>>>>>>>> Signed-off-by: Poojitha N <Poojitha.N@amd.com>
>>>>>>>>> Tested-by: Deep Harsora <deep.harsora@dell.com>
>>>>>>>>> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>>>>>>>> Why is a fix to a non-AMD generic algorithm hidden as patch 8 in this
>>>>>>>> series? This should be pushed first as a separate fix, no?
>>>>>>>> At the very least Intel folks should test this...
>>>>>>> The fix was kept in this series to avoid a merge ordering risk.
>>>>>>> If posted separately it could be delayed pending Intel review
>>>>>>> while the AMD ACP7B/7E/7F patches land first; since the AMD
>>>>>>> bandwidth allocation path depends on this fix for correct
>>>>>>> hstart/hstop programming, that would leave AMD in a broken state.
>>>>>>> Bard Liao is already Cc'd for Intel visibility and testing.
>>>>>>>
>>>>>>> The concern about placement is noted — we can move it to patch 1
>>>>>>> of the series to make it more prominent for non-AMD reviewers.
>>>>>>> If the maintainer prefers to take it as a standalone fix and can
>>>>>>> ensure it lands before the AMD patches, we are happy to split it
>>>>>>> out instead.
>>>>>> Bard, can you please take a look?
>>>>>>
>>>>>> It'd also help if there was a more detailed description of broken
>>>>>> configurations. Wondering if this comes from the use of 12 MHz which
>>>>>> results in odd frame shapes?
>>>> The root cause is the 64-row frame geometry used by the 49.152 MHz
>>>> clock family. The boundary condition (sel_col x payload_bw exactly
>>>> divisible by full_bw) is met at standard sample rates and common
>>>> channel/bit-depth combinations, making the fix necessary for correct
>>>> operation on AMD ACP7B/7E/7F hardware.
>>>>> My guess is that the 64-row frame shapes added in patch 10 could also
>>>>> hit this. For example, with 24.576 MHz and a 64x8 frame, a 48 kHz
>>>>> sample interval is 512 bits, so one column gives exactly 64 bits per
>>>>> sample interval. A 2ch 32-bit stream has payload_bw = 64, so the
>>>>> current code computes hwidth = 1, but since the payload starts at
>>>>> block offset 1, it needs offsets 1..64, one bit more than the window.
>>>> Exactly. The failure is observed on AMD ACP7B/7E/7F with fixed
>>>> 64-row frame shapes across the 49.152 MHz clock family. For each
>>>> supported bus clock frequency the dr_freq and frame shape are:
>>>>
>>>>     12.288 MHz bus -> dr_freq 24.576 MHz, frame 64x8
>>>>      6.144 MHz bus -> dr_freq 12.288 MHz, frame 64x4
>>>>      3.072 MHz bus -> dr_freq  6.144 MHz, frame 64x2
>>>>
>>>> For a 2ch 16-bit stream at 96 kHz (payload_bw = 32 bits/sample),
>>>> all three configurations hit the same boundary:
>>>>
>>>>     12.288 MHz bus (dr=24.576 MHz), 64x8:
>>>>       full_bw = 24,576,000 / 96,000 = 256; bits/col = 256/8 = 32
>>>>       old: hwidth = ceil(8x32/256) = ceil(1.0) = 1
>>>>            1 col spans slots 0..31; payload at BO=1..32 overshoots
>>>>            by one slot -> audio corruption
>>>>       fix: hwidth = ceil(8x33/256) = ceil(1.03) = 2  OK
>>>>
>>>>     6.144 MHz bus (dr=12.288 MHz), 64x4:
>>>>       full_bw = 12,288,000 / 96,000 = 128; bits/col = 128/4 = 32
>>>>       old: hwidth = ceil(4x32/128) = ceil(1.0) = 1  -> same failure
>>>>       fix: hwidth = ceil(4x33/128) = ceil(1.03) = 2  OK
>>>>
>>>>     3.072 MHz bus (dr=6.144 MHz), 64x2:
>>>>       full_bw = 6,144,000 / 96,000 = 64; bits/col = 64/2 = 32
>>>>       old: hwidth = ceil(2x32/64) = ceil(1.0) = 1  -> same failure
>>>>       fix: hwidth = ceil(2x33/64) = ceil(1.03) = 2  OK
>>>>
>>>> In all three cases bits_per_col = payload_bw = 32 exactly, so the
>>>> old formula lands on an exact integer boundary: 1 column provides
>>>> slots 0..31, but the payload at BO=1..32 requires slot 32, which
>>>> falls outside the window.
>>> Humm, I don't quite get why the offset would be set to 1 by default. In
>>> all my simulations I only used a non-zero offset to deal with specific
>>> channel mappings or corner cases with streams having different
>>> bandwidths. An offset of one was only used for PDM, never for PCM.
>>>
>>> For 50 rows 24 bit data the assumption was that we'd use one column and
>>> have two unused row48 and row49. If we use an offset of 1, then we'd
>>> have an empty row0 and an empty row49, that doesn't sound right. Bard,
>>> can you check what the hstart/hstop/offset are for typical uses?
>>>
>>> Wondering if it's an off-by-one error we never detected?
>> On AMD ACP7B/7E/7F there is a hardware constraint: transitioning
>> block_offset from a non-zero value to zero on an active stream is not
>> supported. When this transition occurs — for example when multiple
>> streams are running and one stream is closed, causing block_offset to
>> be recomputed to zero for a remaining active stream — data loss is
>> observed on that stream until the next SSP frame is issued.
>>
>> Using port_bo = 1 as the floor prevents this non-zero-to-zero
>> transition from ever happening during stream management. This is an
>> intentional constraint, not an off-by-one error.
>>
>> Given that BO=0 is excluded, the payload for a stream occupies
>> BO=1..payload_bw across the allocated columns. The original hwidth
>> formula ceil(sel_col * payload_bw / full_bw) provides exactly
>> payload_bw bit-slot positions (0..payload_bw-1) when sel_col *
>> payload_bw is divisible by full_bw, leaving position payload_bw
>> unreachable. The fix ceil(sel_col * (payload_bw + 1) / full_bw)
>> is correct for AMD hardware.
> Thanks for explaining the hardware constraint.
>
> However, port_bo = 1 has been in the generic allocation since it was
> added in commit 9026118f20e2, and it was written for Intel. If I
> understand it correctly, your existing platforms don't use the generic
> code but amd_sdw_compute_params() with your own port_offset_map. So
> the initial offset of 1 was not chosen for the ACP7B/7E/7F constraint.
This needs a correction. ACP63, ACP70, ACP71 and ACP72 all use
amd_acp63_sdw_compute_params() with a dedicated port_offset_map and
do not call sdw_compute_port_params(). ACP7B/7E/7F is a new platform
family introduced in this series. amd_acp7x_sdw_compute_params() calls
sdw_compute_port_params() directly, making the generic hwidth formula
and port_bo the active code path for ACP7B/7E/7F. It is the first AMD
platform to use the generic bandwidth allocation algorithm.

The +1 in sdw_compute_hwidth() is required for ACP7B/7E/7F. When
sel_col * payload_bw is exactly divisible by full_bw, the old formula
produces an hwidth that covers slots 0..payload_bw-1. Since ACP7B/7E/7F
starts payload at BO=1, the payload occupies slots 1..payload_bw and
slot payload_bw falls outside the hstart/hstop window, causing audio
corruption.

Your suggestion to make the initial block offset explicit is a good
improvement. We will add initial_block_offset to struct sdw_master_prop
(default 0). ACP7B/7E/7F will set it to 1 in amd_prop_read() to
enforce the hardware constraint that block_offset must never transition
from non-zero to zero on an active stream.

sdw_compute_hwidth() will use initial_block_offset instead of the
hardcoded 1:

     ceil(col * (payload_bw + initial_block_offset) / full_bw)

_sdw_compute_port_params() will replace port_bo = 1 with:

     port_bo = bus->prop.initial_block_offset;

For ACP7B/7E/7F (initial_block_offset = 1) the fix is preserved.
For Intel and other managers (initial_block_offset = 0) the original
formula is restored.

Bard, are you okay to go ahead with this approach? If so we will
post v4 with this restructuring.
> Since the constraint is specific to ACP7B/7E/7F, would it be possible
> to handle it on the AMD side? For example, the manager could provide
> the initial block offset (0 by default, 1 for ACP7B/7E/7F), and the
> hwidth calculation could take that offset into account instead of
> always adding 1. That way the generic code can start at offset 0 for
> the other managers, and AMD still avoids the non-zero to zero
> transition.

