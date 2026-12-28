Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798465794;
	b=A4d/9wYkiiiL7m8zf8evbvln5a+cpYBELbI49pkgF6jLmMxTT+3w12+43TJ7qKxWJYbE
	 5hEnCqkLCtHJ+MbZ62bSEJntE5Y1RqqkLpw2uY6c2fu2W01oNAOtNVwDx1B7plrgx0wUM
	 SDR0VEnFV15oUmpPbuhxz2nz61Ihx0pFjYwZmiR2hDDotfQ5nMCOSdh1KnAslZEQeznIU
	 kjcPjVVIgUYxyY1390/tS3kcUmjK67v8HmoVGVwFxqqCGfLqrh8Z7Nru/QTe97/9k1NcL
	 DioNquXrlgY9WhaE1PIqj5fuZPnxuAS1Nst8WkhFbk7lonm3QcAHSlwX2XpLQF9CgDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465794;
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
	bh=d6UfUyeEoSk6U54iFXojHyYqA6M5n5lqRdihfE583BQ=;
	b=iRe5AZWLvdP0sspMCadOcOQiL30jz/Zry9mLxikF2rm4kHnRfCFOcEd/babDyGCjPn9/
	 CZvXyK6j5dqhZ/mkGDo2cGrYBmwRxL14o/qMr6wa+u/UeN1UeMRe+Vw8tjDG9ZWsnqPg/
	 4dvyuDQnJAeXwy8hz6XtZu7xyWIWw6xBdM2J0GD5L2saxxIMfuMZPYWXnMHj8bx8mXKe8
	 RWplCxMbmLByFYZIYt8K7XnAeb+XBQbtJABag80DL0rKnzIKAjO3BuVflg2wrf6ZJrB3L
	 vMsyX6zMdkqJyBDiUyBNcYS1n3et0DvWy7a5zuavtmgJV59ywa9MHyk4fOnkMQqRGrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Kq07i5fi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.26
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012026.outbound.protection.outlook.com [40.107.200.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54362606A31F;
	Mon, 28 Dec 2026 13:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54362606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Kq07i5fi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rVRYvuOrcV6DyySH8FebKuVADwA3PFNah/MBS6qXVc/zDc7EsV2x787JfeCv1R5/W+Mg8ls7UsU5FM7nP+dLTxPTonUi3MOzdQsarRh8tk8m/jVDpWPdTgBJ4pf8SZcFieLyFNd8iwPQkApeaarww49+Qm/yOQ9gudbiDASn8Xn6aPVw5WbkagcFFFUcRDpcG9dtzn99WRbiPj7EdlNfIeANx95idYllyDn0ZwZ8Dsmshr0VGkBzg4TkucAEAkg56FcCUoI7q8DDELLNFBs97ptEa2zFvP0IM2usONCjk7uBYXzbHszaNpZeuds7HCZdHchfb1qa8+zzpjyIzZ8vtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d6UfUyeEoSk6U54iFXojHyYqA6M5n5lqRdihfE583BQ=;
 b=fSfy+lPNpB6WKwNWO8nsacaPnf+Da7a+0sAAynVegmho1xRb3jNzarysa6gozIuzmXndT56yyPvc6LDQBktwCLSJmkjiQ1oNoiQgFYjhTR6onz6K5e46AUWmOFP3xnp5Vd+K6DIfvjrWK5xWXhpfQYg9pjKUDdQOeiHcgQJcrNnZHiqZ5yoGDbIk9L6xYxXfG4P6pIEuIdFI2a6VQakpgwgvM5WK6PCslreW+yclX4N23HbTc4VkGpBUxY7UBWkFWOraSb1lfSXvv9AvzPTcPVrzg7BAy8da9b5qyxW9+Mhhh7LvZQ9ai+wKj6Sh6JGift/1pvAMvn8P1iZ9c5W9zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d6UfUyeEoSk6U54iFXojHyYqA6M5n5lqRdihfE583BQ=;
 b=Kq07i5fi11PrpcH4v/+SuaWg7FNMkrELfVjb4LDHkSQ+UtQsM8Rv1VQC0fG0TVt1qmkTFaBAOcwBkGC2DsTUL6DCrSgD6Ptd8i6nm6va1a20rMv+o1iX/eEU+LOpYD4TmmR2u9eVsXg9VU3gitsfn4Jzg9hqHfaqAxggyIxpeSM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by PH7PR12MB5973.namprd12.prod.outlook.com (2603:10b6:510:1d8::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 13:49:48 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 13:49:48 +0000
Message-ID: <3a11b0ec-ff32-4a58-b58b-b19d3c47f8ad@amd.com>
Date: Mon, 28 Dec 2026 19:18:24 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 02/11] soundwire: amd: add ACP7B/7E/7F hardware backend
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-3-Vijendar.Mukunda@amd.com>
 <88d88cfe-b4e4-495b-b5f4-70c1f10ae0cb@linux.dev>
 <6f24dd28-f335-47ba-a399-77cb459ff998@amd.com>
 <22f9454e-959c-4495-a038-83de5606ef2d@linux.dev>
 <100b4157-fa4d-457c-b977-033a0846b3b4@amd.com>
 <2329eb65-cf9c-4f95-9479-1c585d275853@linux.dev>
 <f56cd7a7-f085-4695-a6df-94687a68f4db@amd.com>
 <febfa787-ab0c-437f-8217-5f294bca2516@linux.dev>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <febfa787-ab0c-437f-8217-5f294bca2516@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PNYPR01CA0082.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:2b4::15) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|PH7PR12MB5973:EE_
X-MS-Office365-Filtering-Correlation-Id: 62aadb33-7275-4854-fdb6-08df64e97034
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261026121527099003|261026140227099003|261022075727099003|6133799003|4143699003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	e+8BaPqYOipKSJhgiegw5o8W5gyaKutTG7DF91rCW7BvJclMPZVs4RDRvSPpWkIulgL8EKWt9my5MaAbbhTmrTmq6bWlPotC9oQJkPOc2mbEvsMLQjiQyZWvlmv5k07FYy6ZZwiSrOLJ6OYf64adADD7KpVrrlzqiRIs0wHkX9AqH0dhAsgZwwK2qYUAYXYnzz1JkB7IaZ27LfjnHBdR5lCTKtcmq/H1qHUAmf5NgtTD877c2QnhNvVSN25GtdJMsAihfE/L1qM2FDNa9wh7EhLA/Llath86F9Rb71OFd18Pa1WASgyxE1baJ9ip/DcIbk2Abe+IFXAOi+FggBE7F0VnvPUr5o5yybwFHmsxe+ioTZ+LWFHIAyB2inVuT/lYcQq4kVtOvvwXgfwR9yJNEfauwAjDHxKL3CJUyQxbW4l10P8jgllQpL79+fSSRh8/hIZnGpkYA1FDkB0+1WQ5e0RuA1MXV4IXusJ4e1YmooPk5E52QH7wMxq4ht/VFq1OM7aDIJBZsl9YP8BH4HmtLqkoWAHF7zCGqCoKaEtEZqqKyfq9aNttrwTXzBP7DAwcyPt2ImJOA0l5/5izbv/9/gZY5XhDeXfNRHLp2SPSPPg0k3ehommjjySojUHe7prs8oIjKED6N0/z4UN22n/pSBkEHPTGBPC54xxi9Y517iM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022075727099003)(6133799003)(4143699003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aGwyZDAzSHlidW5zb0Z3WGFEWG1BUTFPMFpidEFpNzUzbmNLRFg3d1BRYzc5?=
 =?utf-8?B?QXJha3lDOHVaMHArSmN5NW5LS21QWG0wb25heDJKTTBDWS9JZUcyUGJ0OVY1?=
 =?utf-8?B?clEwTXRGTFV2U3RlVm82cW1RaEpiaXhvRXRiblcwdUZpTFVoRDU4aHRFaUFx?=
 =?utf-8?B?VjNvRDh2NVl5aHhGSmVpVUwwUlpJZzgxUXp1V3d1WjNrQ0hJdjM0UkNGQmd1?=
 =?utf-8?B?eTQ5SU95bER6WnNXaHBQNTRIcVBDYUw2WnNyL1VwcTVSUGV2K2crTFZZckRy?=
 =?utf-8?B?QkU1djFWa2FjTmZxNDkweVZ1citLemFuamMvTUc4UTdHOFZNOE04eTMxVy9C?=
 =?utf-8?B?dndoaFk2WC95eFl2OFQyTGpLRitaLzNoekRtcGt3cittZXJBS0lIU1JvN3FF?=
 =?utf-8?B?QXB5VGE5ZHNBbTZHckpXRnRZVHZGeTZ3NndkdWJTYkFIOWtTSWdZbHpzbHNY?=
 =?utf-8?B?eHJhSkFtaVBsYmFaYk9seVhvTXR1U1pNZXA0SVY1UW1PbmVpbU9iSlZKOExJ?=
 =?utf-8?B?S1RXRG1jOVpQYmk3eTgzd2dWZ0UvNXhTazl4MTBLRE1GeVgyMitHNnNHdWc1?=
 =?utf-8?B?M1c4NnpaVWNMZDBBMmdITHVKWjBOU09wSC9wUHdMeTliaWlKOUJ0bUxLOVUz?=
 =?utf-8?B?RGJJSXI1eHAyZHVoMmk4dVh4V0JDazhZM2xPZGUwMlBJMEhWS0h4MzFXUHQ1?=
 =?utf-8?B?dENLeEVBYjBBak5tOTRKaDh0SldHZFg4WWNZVi9mT1BXdm1Yc29USW1lWUdp?=
 =?utf-8?B?S2dkc1NHNTFsd3V6QkNUQUlUdVlOelY0UGwvOWJWWTlJMkhwMWxWSjJRZzVE?=
 =?utf-8?B?MWdNV1NSY3E0dmkvekIrNWVncE9hR21IOUZHcERDWWZlM09BeE9kVWp3NVhG?=
 =?utf-8?B?OE9KMzV0UHVYY0I3TGR1WWRtZEplWE1GVFhnMmhVYzlJd0VhNGFpcERqVlh1?=
 =?utf-8?B?VU9pTDFZdHlsTzF6WCtMWU9oNlVEK1l1bFBLZ2RXNkZSRGZ2L2krbVVFbU5j?=
 =?utf-8?B?ZzdVeEFkRWJBNTV6c29hQkpTL3BDdExJaFlkSlJwVHYyNW0rSSt5R21ub3Ar?=
 =?utf-8?B?NGNObGtPVUNVR0NaWlpIY0szeHdzYmxWZzZ1b0Q0R3ZoSFdpVWxCU3R4UXZp?=
 =?utf-8?B?OEd1dk4rQkZUM1VXcVJKaVd4RFJWUGVQcys4TjBMN0pDME1JVWlYRkV1aDBT?=
 =?utf-8?B?SWtMeFhkcjdmQS8vNWt4WDhoYjhmdGtSK3VkNWlKbU9XUHBTdzZ6T2JBOE1S?=
 =?utf-8?B?ZFY3dkVPakZRanh4czgzRVFKOVNKV1BTVms4VnhTU2VaUDJjWkY5cGVrVHdk?=
 =?utf-8?B?S1NIZ1hEQk0vNUJxVmJQSjI0VXE3Y3RHdFVOQjVjb1lGY2FaVVhjcnRrUGRN?=
 =?utf-8?B?dmt3d0M0N21FRzFOcU1ZTG1WSVV3TUxKNW44MFlEM1RZd2pNaytxUnJzTlBZ?=
 =?utf-8?B?LzFwRURrTnRhTWtHM1BRNFBqOWNIQ2d3QklIc3FvdTNVT25PSU04NnJvRnN5?=
 =?utf-8?B?MTJUN1NyMTZQcXIrczNlRzhuVFNWeHBIUmJ1R2hBVEw0TkNkblFidmlRd0ww?=
 =?utf-8?B?Y2hRU1A2cVJVU1oxSy9odUZ2YnpORkE3RUZKMnRjQlZpVXZSQmd4UzNOdEpZ?=
 =?utf-8?B?SHRkRS9nd3ZZek9VTjdMR1lJdU10bko0UXBISzlBVGlxbWp5a1dMQnRhaFdt?=
 =?utf-8?B?UTRwSXFmSGpDb0Iwa29VZEpuZVplWlU2aWZwRENnVVRzRlVkR0kzTlhTV0Uv?=
 =?utf-8?B?bTVCYWQ3bGFMbnpaTFRSeGh5bWp3a0s4N0w5bGNQeU5RdzN5d3dHeE55a3li?=
 =?utf-8?B?RFpiNU91OUsyM3htMFBBYXFBQXJ3YjBzQ2Q0SGNTV3V5bldKWmgzdEloRURG?=
 =?utf-8?B?RnVnRWN0djhVQ2xIQVg1am13REk1UXlHTk5vclhjTXlwUHU5Yjl5YTNFMFo0?=
 =?utf-8?B?R2ZGQ3R4emZORkhRUkZNYUpXV01TMkYzbUxRQVBNQ05kWS9XQTdBWHZHeEtx?=
 =?utf-8?B?aW9XZk1yc2dBV3pHQWlDWkdXZzRzcXJKRk56WmJ3SG4zTm1YZitIRHVFZXVD?=
 =?utf-8?B?bzd5bGg5ZXhURWgvN0wwb0tKS0dTTEpDZWpiemRERE53NHo4K0ZDZ1NrR003?=
 =?utf-8?B?blBGWE4zNFJNZFR1RFVOMVNaMnlURmFEbmxMSjhKZi83UDMwWHRTeDlISUxx?=
 =?utf-8?B?V09qWWtJVUJzNzJESG5qUlVFNlQzWjdhUVZlcTg1SEhiOERZWGtGOGx4Y0RD?=
 =?utf-8?B?b0ticDU4OWJJUmlRWTFzWnBRcVZuSTVMSjZaYnIzQ3BQelBCRWxjbmM2QWpu?=
 =?utf-8?B?N01XQ01Xa2tsS3JkS0thb0JhN1plbWMyYUN3aG8raGpFSjlTOUxNdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62aadb33-7275-4854-fdb6-08df64e97034
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 13:49:48.6287
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OaaKDMEKovJofxxnIDD2OifjHeJfb4JPyNspyWJ3MxWNP9RVoa260/PpExjdglUZ6+j0+XWEVsX3hJBlDfHeHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5973



On 12/28/26 15:40, Pierre-Louis Bossart wrote:
> On 12/28/26 04:15, Mukunda,Vijendar wrote:
>>
>> On 12/27/26 14:44, Pierre-Louis Bossart wrote:
>>>> The concern is a specific corner case: clock scaling with a fixed
>>>> frame shape, where only the clock frequency changes (for example,
>>>> frame fixed at 64x8, clock 3.072 MHz to 6.144 MHz). If the new
>>>> stream's DMA starts before the bank switch commits, bus clash
>>>> errors are reported, and the bitslot overlap between the new
>>>> stream and the existing stream causes the existing stream's audio
>>>> data to get corrupted. When the new stream is closed, the
>>>> existing stream audio is restored cleanly.
>>> Humm, does anyone actually care about this corner case? It's allowed by
>>> the SoundWire spec, but it makes more sense to keep the frame *rate*
>>> constant rather than to keep the frame *shape* constant. It's also a lot
>>> more intuitive, i.e. when you increase the bus clock by 2x you make the
>>> frame 2x larger by doubling the number of columns (except for the 12MHz
>>> case).
>> Yes — AMD ACP7x platforms require fixed frame shape support.
>> Some platform configurations define the frame shape (rows and
>> columns) via ACPI, and only the clock frequency changes when
>> additional bandwidth is needed. This is a real hardware
>> requirement, not a theoretical corner case.
>>
>> The AMD SoundWire bandwidth calculation is fundamentally
>> different from Intel's. Intel's sdw_compute_bus_params()
>> derives the number of columns from a fixed frame rate target.
>> AMD's amd_acp7x_sdw_compute_bus_params() selects a
>> pre-defined frame shape based on clock frequency — the frame
>> rate is a result of the selection, not a fixed target. As a
>> result, AMD does not mandate a fixed frame rate.
>>
>> AMD ACP7x platforms support both dynamic frame shape and
>> fixed frame shape with clock scaling, selected via the
>> dynamic_frame ACPI property.
> If ACP7x support both dynamic frame shape and fixed frame shape, is
> there any reason why the fixed frame shape would be selected?
Fixed frame shape is the default behavior — the rows and columns
are read from DISCO (Discovery) tables during enumeration.
Dynamic frame shape is an opt-in feature, enabled only when the
dynamic_frame ACPI property is present.
>
>> Both the 48 MHz and 49.152 MHz clock families support
>> constant and varying frame rates. In dynamic frame mode,
>> when the frame shape is selected to maintain a constant
>> frame rate, both families achieve this. The 49.152 MHz
>> family, for example, maintains a constant 48,000 fps by
>> doubling columns as the bus clock doubles:
>>    64x2 at 3.072 MHz bus clock
>>    64x4 at 6.144 MHz bus clock
>>    64x8 at 12.288 MHz bus clock
>>
>> Dynamic frame mode works correctly without any delay in
>> post_bank_switch.
> That makes the fixed frame shape even less desirable, no?
>
> Even if you want to support this mode, then why not add an if test to
> only add the delay for the static frame shape?
Fixed frame shape with clock scaling is an additional feature
where bandwidth increases by changing only the clock frequency,
keeping the frame shape unchanged.

Your suggestion to add a conditional check is valid. The delay
is only needed in the fixed frame shape and clock scaling
scenario. We will update amd_acp7x_sdw_post_bank_switch() to
apply the delay only when fixed frame shape is in use
(bus->prop.dynamic_frame is false) and clock scaling is in effect.

