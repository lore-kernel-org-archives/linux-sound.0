Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354622;
	b=opGlffLq3DZiCzmBW1fBRDC8IJEqGN475cIqk2ER6edRlOx1x6eaAxBg1rDxtKAst2zO
	 ccXj9/9/l9AfhXSFarjbxiwyHtfUsrDiLtlBVzKUx6jqzZAZoPlnSVHNgPBkGKPf+LPlv
	 lPAJRzCkHuSYRf5bkHLFIq4I/mo1yRbgxF3A3370z+KZ+rHXeeyCbFUb3TiQYRBxrP2Vu
	 Ya5tyXZEnye1FYCWwuE0vLAS7wlXqdufxnaBxVHy0KgH6rO7+QZYUvnwGkvn+A3fhkxLD
	 jge52FaPP795Y4KdoAHKk9y4cKgCIA4CBxfMHxvpg6elI4sQFVGjm1uDhMevWu/YdiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354622;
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
	bh=7qJwuUIlnZkrXZYGoxBMpYMEYZm+DDdHdvZKw5j0WWU=;
	b=5sU9kmFRzVfdgDWEw4jViz/8NFuLoAuxna4YIEnyKn0+zSIDVmFPbzzS0VKrUaXzE5GH
	 WKQJUb+2i2lHw775fQvwP3EUv8mkvpcXUfJo2s5kuBDX09k/4hfrZVrDuGlgfQkW+JN4x
	 DqnK9vSY6dbEg9EzbxRBdAG3Tgla4YAMlnz67WmFowLOh8ce+ZBpAp41bUOvsagQONjHm
	 gb97JD4tXwH9wfUa0MoXhon7bn8sz4kCwAlz5Q2+WFA6r/VkGE3tc5rbr5JipHBiVsYDq
	 0/flH8knJbdMVuWNDL7QpPC5EyVgt59nx5pNcxx89tp/KD55kRY+K+UgnYrOtutuiqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t4x0iWi1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.14
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010014.outbound.protection.outlook.com [52.101.46.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF742606A31D;
	Tue, 15 Dec 2026 17:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF742606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t4x0iWi1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y8jdAgkawqxEhJSN2NrdpD0hdmfwhVBUOwB3OcM0M+3fg/w3weO4/NuuBk8ACWmhWwm69udNWiO41rZcdWS7oURNaJhuMZqbj0JFUyhWJ3zf9Q81PaDGs3ScfibGc4WrerPRrzsFg0RDv9Eha9Pa8phOtdSMqUak3iGa0gk5mrci8qeT7Rqf/eCGKpqY9TG9bVSKMyDVChNke34G8+fu+JRMcVC8mKAZ8XgAiET7Evl4H/ua/Blzi+LmJ+WZDRTqE4Ei22IGAoOnXNiduoGJwwTJEU87mX1weuGlmv+7AMvoCQO1TeE15e3wN4oqIr+MgD8c12jH8vzOq0kY6LROhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7qJwuUIlnZkrXZYGoxBMpYMEYZm+DDdHdvZKw5j0WWU=;
 b=mBJsVMBDhTYcq9u2xxr/y44P7o3ihCXtAibbdK8wS4fRU5khzmsDGaB23zOmdYneXtj4PA7xlWiKmpkkEIfqiSHcyfIjfCjs+fZC3jBqOGN+dlegxIUtGPqzNkWmmDucWy0abubk7JcSPkBqXXKS2nyE2IuylEafdf30GNk3ABTYiS6wX4mzWolI902uVGNfmGcOi6QKksNEHP9TpNIBlBgtByq3x9kdxeSYOYcr+y0U0K8VrYiJy+m8sO8lJcfQHDKMyIf7IZuXj4p8hDJCVQHuyYO+NtOZyoczso60u7cp/BgYo2gLQzw4HJMMW9DMsMnggkA37H+abY0xFXfObA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7qJwuUIlnZkrXZYGoxBMpYMEYZm+DDdHdvZKw5j0WWU=;
 b=t4x0iWi1P3J+TPs6NdwpZpBsiXvyxkETpbEukYK7+TZm3fFPhJmVMNeqIpnFUKkRIlzSVVSE/8VH/T7fS6jXUUmPaQbjg0SDKPlhHxXUY6rRH6vrnbIwQXIq83RLv7gNkgMEWt7UAtoVB3WJFiWadXZhu57Tm0Ol1gkIl9v69Yo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SN7PR12MB6931.namprd12.prod.outlook.com (2603:10b6:806:261::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 17:10:06 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 17:10:05 +0000
Message-ID: <789dc507-79f6-4170-85e5-c4ebb103cc17@amd.com>
Date: Tue, 15 Dec 2026 22:38:33 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] soundwire: bus: use pm_runtime_get_if_active() in
 sdw_handle_slave_alerts()
To: "Liao, Bard" <bard.liao@intel.com>, "vkoul@kernel.org" <vkoul@kernel.org>
Cc: "broonie@kernel.org" <broonie@kernel.org>,
 "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
 "pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
 "Basavaraj.Hiregoudar@amd.com" <Basavaraj.Hiregoudar@amd.com>,
 "Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
 "venkataprasad.potturu@amd.com" <venkataprasad.potturu@amd.com>,
 "Syed.SabaKareem@amd.com" <Syed.SabaKareem@amd.com>,
 "Mario.Limonciello@amd.com" <Mario.Limonciello@amd.com>,
 "Poojitha.N@amd.com" <Poojitha.N@amd.com>,
 "Richard.Gong@amd.com" <Richard.Gong@amd.com>,
 "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261210080704.631533-1-Vijendar.Mukunda@amd.com>
 <SJ2PR11MB842433AAEF2A083301E73735FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <SJ2PR11MB842433AAEF2A083301E73735FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN4PR01CA0006.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:272::12) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SN7PR12MB6931:EE_
X-MS-Office365-Filtering-Correlation-Id: e7fb853c-6f33-4ade-2d9e-08df5ace43a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261026130827099003|10067099003|261026135527099003|261021130227099003|261009223027099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261022113327099003|261021121427099003|261026121527099003|261021133027099003|261021135927099003|261022115727099003|261022075727099003|261026140227099003|56012099006|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Q66mHJPqDgmEJQL+71/FLnomCQtboZTeLKsTnVOtolqTH8dSw8+E5JieeCiypga4+gsW45cOuhtx6QmOL1bSJ2asggKrYPV6spcNo8kuPX+hoYYrivOVhFKpnhRTJ4AuLRzkPD/oOwugqGXCUHfSU2+9HDXyEPJ4VrjvHiCXBK3ZxZFtP56gNT1/Sg+H34EEFlNJvXLZQUVZO4c1fBF8NN2dJzOQiRROwrSYhWwdSqCVABq1Jsn0bt/8GtQr4U7tj8BOfTdRVCf344XW6NGEN4bjV6p5vm7kBvKSqg9yBmYR1UiiXcDJOecdHK04y1ohoncA2zriSCazobyYoymwGF9rVP9fOHhMRdhld5tHbmD7h4dSqHau/HrHCwPwjLdb8ntdpAYLzsfWge6rdQtFAR49m2k6i7jMFIu/J/LXhACCTYp7+t7mlTF+WBO8KiVCuKlSAk5aZUfodGNvpOlsO/OZk12EFC49cDDvuyjI2DIh9tHMUsEL8H8ftFP4Z+ZuNaS9d6wQyt6i1nOZslVXHt5wu19ErtQn9iv5uRehVcdBqrdCxPzjtKJZIZdrYCGeWOwbD9aisPAGVGnmQQq1/TI89uQ9VOaCgxKBHt4B7uKu+tyZKUFkT239dxHsyQP3Ie8bHuuWW4paxgjb6ED9U/M97rRYZxsvT4iUF+fj2Js=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261026130827099003)(10067099003)(261026135527099003)(261021130227099003)(261009223027099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261022113327099003)(261021121427099003)(261026121527099003)(261021133027099003)(261021135927099003)(261022115727099003)(261022075727099003)(261026140227099003)(56012099006)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TEJKU0JWVXZvNmRWajU4VUxUVnBiZ1NHUTQrVCtMUU1tRXRaR016bDZ4MnFq?=
 =?utf-8?B?QmxyNDlSWmVabFZEUzlIeXRsek96eVE3T1dwUGtsM1lObWhqcnkvVWhYQVRu?=
 =?utf-8?B?ZzJrVEFxRzhyeFVYQnV6aUN0SFkwRDRDeklEOGFuYldZazlLZWszL0QwRHly?=
 =?utf-8?B?cUdmYzlpRVp3cVY0ZGZUM0N5YzNodWFQODdCM1JUS1NMeXhZR096MEVKV21Y?=
 =?utf-8?B?czRFUXlkSDZtNTR4NUhMaUhOMUcrakp0Y1ZXRFZCcWxMMFB4UkxyTWZSeGht?=
 =?utf-8?B?MGJaRGt2U01hTHo1SnZBVEVwQjRWUzk4RWs0NVEybWtXb1lxVTZrVERxRmlO?=
 =?utf-8?B?ZE0vSEk4OVFjdWx0Ull3V3JJaXE5SGh4djN2VHIxblA5STlBcGYxZFNJdEQx?=
 =?utf-8?B?bDNWYlliNmlZNDFkSG1KZ1FkN1UxN1FqTU1oaFl1VWw3WXFHZzlRUmRGTTBv?=
 =?utf-8?B?a0lGTXlSd0lRUkVSb0Rna1lTT1VKV3E4VmFUalJ4RzFlV0IvY2EyRWRJUlF5?=
 =?utf-8?B?b3NDc3o4SG5qdEQwWWFaczNXeUtQTDFMMFNXK3ViSHNRRlF0d0xlalkxWWFo?=
 =?utf-8?B?Zy83Z0UzajNnVkFXQlM1UGVjZTBWT1RKQThuRjV1UENsUDltM1I4RDQ5Y2dT?=
 =?utf-8?B?SEg2V21aUXRqbkxydTdGM0VJcWxGQUxBb1pmOS9pVHoySDFKTVdRY2tLbGNi?=
 =?utf-8?B?bmtHTUk5ZndETzByMVpna3pTa3dDVE1ldS9jT21xU09DL2dxa1hSaFZIK1h0?=
 =?utf-8?B?MVlpby9OakZWUkJJYUZycWVmQWVhaTBrUzlPbjlpUi82dzdvSVNzZ0NKQWpH?=
 =?utf-8?B?Sm13WmtZK0xDdWRmRFU2dmNiT1dRN0tiOFkwdTd2bTYvU1VYeVllMmFBT3lZ?=
 =?utf-8?B?N3ZnQUVXWHllcDBVSkp1S25YVUpNRXlQdXJZK01FQWI5TUNBTmlJK0ZtNFB6?=
 =?utf-8?B?aDJlWHE1NFk2U1RwY3BNQndqMXlXMi9YRWFpbktQVElDYkxuYks4bE4xYlBa?=
 =?utf-8?B?eGx5Z1BCUEdRTFA2SkVhL3ZXWkJzQTZJSmpBcGtJaWFZUmVMMjN3a1hMNG5J?=
 =?utf-8?B?UGZKdHlSRTJLS3FNRDZkaWJpQmVIZTkwV0RqZjdCdjZDdzhRMm1iR0ZjOFBt?=
 =?utf-8?B?a25LTVZmNXhjdUdERjl4a09kTDMzdGJuWCtuNXduNnJ4TXlCZXRBcnZ1SEdp?=
 =?utf-8?B?L1NKZmZLM0dvSXIvaWVvc2dFN2dPZHdvL2NLSlYyUGZVQjJDUm5OSUxlWGY4?=
 =?utf-8?B?TGtDR2o4a3F0ekgvbVZjQmt3dSthZVpFTXlXTjVFZmw3a204OHlXMUQ3NmND?=
 =?utf-8?B?alVJYTRBbUtoQVBjZ1dyZmI3dVA5aDJqWTduMHR3RDFTMTJ4RGEyYmNXT0pp?=
 =?utf-8?B?cFhLT1N3aEh3NWJhKzU0V1lRZDlXeTFObHRZKzRodC9ZNnE1bW0rcjFaUUJX?=
 =?utf-8?B?NTZPSDVsMktRTlMyK1hOZ2d0SXBPQlhkMVprd0FMVUNqK2tYazM2WXhDbjdq?=
 =?utf-8?B?emJrbGNOOUtZbG1uWXU5S2hCeitJY1JZQlZ6YkxxTTM5cXZnWG9zL3FsWFN1?=
 =?utf-8?B?TVJoUnhjWUo5eU9mcWpBZE8wTTBOVis0ZkxzM0x2L1dubWxtLy85SHJSTXhT?=
 =?utf-8?B?R2RsQWRUUklQeDlXN2hsYm5PaFFBZWIwa0I3QndkMWN5OXRJdnBCVnpzbXFj?=
 =?utf-8?B?MEtva0IzME10REozZjI5U0c4U0dnVXFLdEFWdi83SU12ZzBVbDhyYTNiSThP?=
 =?utf-8?B?MnpRU3hnMUVDMG5wU3NxMFgxNjZtU05sVkZWQktoRGY4QWFpQmFTbHVubTJ1?=
 =?utf-8?B?WFhKa1dLL25IMlRIdERLRU5tdFI2c1lkekh0aGZXclk0SG96VmlTQnBJSDht?=
 =?utf-8?B?Uk0yTVpYdS8yc0oyWjM4M2dUaWVOUm92V2dEWmI4MmcwTU5kK1kwNmhZdjFj?=
 =?utf-8?B?WE1ERjkxSUp0SGpmQ053NGFwdU05dFYzczY5SkpWemJsWjhGd284ZC96NDNC?=
 =?utf-8?B?anVScTdFZ2tJY2Y0ck5OakUwU2xFL2Y1dmM2QTlYcG1OZXBjYzNwQlM5aUdB?=
 =?utf-8?B?U0oxU3hxTWVhN0twUTFmbjhGNjExQ0lqV2t2WlNYWGVuYWxxOTZiWW9ZbGlL?=
 =?utf-8?B?TDRFWDBHMjBtNGMxQUhlQlY3eUdPaERnYUx0N1prbytTNzNlVXNRQncyS2Iz?=
 =?utf-8?B?MW1OY1JYejdJdE9JWlkyVUVxQXFpRjlkSy9yYzVTWVlZY2g4aGMyZEFpK0VS?=
 =?utf-8?B?ZjIrVDAyeVFJVCtQeVRidlI5djM2eEFBR3drZW91MGtzNWFOUnNWWXNlTXBP?=
 =?utf-8?B?b3dJWVVqcnhrQWUyQW5HQk1BczRUemo1NUxzY2phQm9UTjRCak80dz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7fb853c-6f33-4ade-2d9e-08df5ace43a5
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:10:05.8403
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JNUa1OVfLVhCeBxmtn4XUZnLDGn1k20t/gicmz1kuXspr+UN/k6coqBwcTYVuDuzCqKnsHF2aNBLECj5lsx7hA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6931



On 12/15/26 18:40, Liao, Bard wrote:
> [Some people who received this message don't often get email from bard.liao@intel.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
>> -----Original Message-----
>> From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>> Sent: Thursday, December 10, 2026 4:02 PM
>> To: vkoul@kernel.org
>> Cc: broonie@kernel.org; yung-chuan.liao@linux.intel.com; pierre-
>> louis.bossart@linux.dev; Basavaraj.Hiregoudar@amd.com; Sunil-
>> kumar.Dommati@amd.com; venkataprasad.potturu@amd.com;
>> Syed.SabaKareem@amd.com; Mario.Limonciello@amd.com;
>> Poojitha.N@amd.com; Richard.Gong@amd.com; linux-sound@vger.kernel.org;
>> linux-kernel@vger.kernel.org; Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>> Subject: [PATCH v3] soundwire: bus: use pm_runtime_get_if_active() in
>> sdw_handle_slave_alerts()
>>
>> This is a paranoia check based on code analysis. The issue has not been
>> observed in practice on any platform.
> Thanks for working on this. I went through the change from the Intel
> side and the code looks good to me. The circular dependency can happen
> on Intel as well, since sdw_cdns_clock_stop() calls
> cancel_work_sync(&cdns->work) before stopping the clock, and this patch
> fixes it. Only one sentence in the commit message needs clarification.
>
>> sdw_handle_slave_alerts() calls pm_runtime_get_sync(&slave->dev) which,
>> when slave->dev is not in RPM_ACTIVE, calls rpm_resume() on the slave.
>> rpm_resume() propagates synchronously up the parent chain: slave->dev ->
>> bus->dev -> manager->dev. If manager->dev is in RPM_SUSPENDING at that
>> point, rpm_resume() blocks on dev->power.wait_queue waiting for the
>> suspend to complete.
>>
>> This creates a circular dependency: the manager's runtime_suspend callback
>> is blocked in cancel_work_sync() waiting for the alert work to finish,
>> while the alert work is blocked in pm_runtime_get_sync() waiting for the
>> manager's runtime_suspend to complete.
>>
>> Fix this by first checking the manager device state using
>> pm_runtime_get_if_active() on slave->bus->dev->parent (the physical
>> manager device). This is an atomic check: if it returns 1 the usage
>> counter is incremented in the same operation and the manager cannot
>> transition to RPM_SUSPENDING while the reference is held.
>>
>> - If the manager reference cannot be taken (ret == 0, manager is not
>>    RPM_ACTIVE): request an async resume via pm_request_resume(mgr_dev)
>>    and return -EAGAIN without doing any I/O. slave->status is left
>>    unchanged and sdw_handle_slave_status() skips the update_status()
>>    notification for that Slave, since no alert was processed. -EAGAIN
>>    is consumed in sdw_handle_slave_status() and not propagated to its
>>    callers. This covers RPM_SUSPENDING (the primary deadlock case) and
>>    also RPM_RESUMING and RPM_SUSPENDED. Even if the manager is in
>>    RPM_RESUMING or RPM_SUSPENDED at the point of the check, there is no
>>    atomic guarantee it stays there: it can transition to RPM_SUSPENDING
>>    before pm_runtime_resume_and_get() is called, reintroducing the same
>>    circular dependency through a narrow race. Deferring for all ret == 0
>>    cases closes this window. A peripheral keeps its alert status pending
>>    until the interrupt registers are read and cleared, so it is reported
>>    again by the first PING once the manager is active.
> The last sentence is not accurate for Cadence-based managers. The Cadence
> IP only raises the peripheral interrupt on a status transition, so a
> peripheral that stays in ALERT is not reported again by the hardware.
>
> On Intel platforms the deferred alert is still recovered, but by the
> driver rather than by the hardware:
>
> - RPM_RESUMING: intel_start_bus(), intel_start_bus_after_reset() and
>    intel_start_bus_after_clock_stop() all schedule attach_dwork at the
>    end of the resume callback. It re-reads CDNS_MCP_SLAVE_STAT 100ms
>    later, when the link is RPM_ACTIVE, and calls
>    sdw_handle_slave_status() with the current status, so the ALERT is
>    handled at that point.
>
> - RPM_SUSPENDING: pm_request_resume() makes the link resume right after
>    the suspend completes, which also covers Peripherals that are not
>    wake capable.
>
> Could you reword that sentence to say that the deferred alert has to
> be picked up again by the manager driver (e.g. attach_dwork on Intel),
> rather than relying on the Peripheral to report it again?
Thank you for the clarification on Cadence IP behaviour.  Will
replace the last sentence.

>
>> - If the manager reference is taken (ret > 0, manager is RPM_ACTIVE):
>>    proceed with pm_runtime_resume_and_get(&slave->dev) to resume the
>>    slave. Holding the manager reference prevents the manager from
>>    entering RPM_SUSPENDING while the slave resumes, closing the deadlock
>>    window for all slave PM states.
>>
>> - If ret < 0 (-EINVAL, PM disabled on manager): fall through without a
>>    manager reference. PM being disabled means no suspend/resume callbacks
>>    run, so no deadlock risk. This is consistent with the original -EACCES
>>    exemption for the slave.
>>
>> pm_runtime_resume_and_get() is used for the slave (instead of
>> pm_runtime_get_sync()) because it does not increment the usage counter
>> on error, simplifying the error-path accounting. Introduce have_pm_ref
>> and have_mgr_ref booleans to guard the pm_runtime_put calls at io_err:
>> so they are only reached when a reference was actually taken. The
>> manager reference is released at the new mgr_put: label after io_err:.
>>
>> The Slave status is set to SDW_SLAVE_ALERT only after the Slave has been
>> resumed, so a failed resume leaves slave->status unchanged.
>>
>> Fixes: aa79293517b3 ("soundwire: bus: fix io error when processing alert event")
>> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> With the commit message updated:
>
> Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Thanks for the review.
>

