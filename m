Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796753196;
	b=y40NpTsP7u1FpuFct39qRyai9FZ43esJCH0ps8igFmNReuOhlflNFVTGyQM0BeiCqm/U
	 J4TQ9M889Jj5RMWZN1DsA2F4hs1bw076aIrh/Tan+wrBihEBURWAA5w6ebcqvoR1JVmQa
	 IllZejgCyCS+FvrNVYjLXWyOcbdavrXh+/wgea8CIz6GrqXcx0EBXNTDPSqq4wlbyhsCn
	 4QcyLB2Hj8uGIKRVTSrQFLGbY78uv+ESlgVjnYPjvsgq/djykbXX3LfV8gP7HM0S1bDcZ
	 IW4jyCF9CpmHwcrb6V83MF/kJhT8DKPDPpDX6imhephhf6RpX3s5dAR/3YwsmURwlkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753196;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=vtIWqyHuezhKxIHhIQSlsb3NB4xU/Bn1pAoapZFihpo=;
	b=EbSRI3OTEj3n0k9mdINJKjSqQHFoMRGYObRc/oftLQcqsC9cj+bogfl0qIHPQMHx1fh+
	 JX7oDnWRbWpJNXL5vNCCN91KzjZXvrr/4WTUfjyAp/8hlJwOMYYzaPsQqnIZNH+89nsmw
	 8DlszmK+4Qjfdksy3kZ+mJ71CSRiKIA+oiecMYcVgB+SwiiSShoJnOcbzQBFo1utxWBcn
	 8uM2mUdekIDo0OlMHyYinRzxlA0Raeojr043g6vOlzoUt91k8q6j004UPHAbQDf11Vd+R
	 9FtlL8bCNIt4/OxG8qENniC4YimVK9QyBwuSbZljVjprSx0oGdmC+/KcgaTpjQGUMRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PIMwGwbI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64216606A31D;
	Tue,  8 Dec 2026 18:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64216606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PIMwGwbI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796753197; x=1828289197;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=vtIWqyHuezhKxIHhIQSlsb3NB4xU/Bn1pAoapZFihpo=;
  b=PIMwGwbItQf37RROZ2Qd6H/evQun9BiJJicwWnZ9+yDgJMRsxySMWnVJ
   22ryEUXu7gh0nkV9sR+n31e+wJ7Rsj8yzyYtsAL+VhbrDx1ceJq3qpEUC
   G0RaOYp/8bK19MG2K5zbrmJqCXlbz6Fm7+1wLuKOuAXFoJz35X5W7XEey
   DsFpYCdLprqDyOSE08XbIyoB+V66TJA1si9Rq3Oay7+2T+wTdYSX/lFC8
   cxuxGdVfkbmAnQgY8iRt2WTWPVVAyJ3xJuMWtQh4kuUGWchIsVcaNAbF+
   qt2elbXgaUzB7J9LGSWR3kkAm9si/wh8IGvYhk5LSpB2vjq2YzXYkQP0x
   A==;
X-CSE-ConnectionGUID: jMvsXzjPQjm36HFdgV7utg==
X-CSE-MsgGUID: VwJTWI7NTTqAnzGr4PESdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5585668"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5585668"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:06:36 -0800
X-CSE-ConnectionGUID: 759h96aFRU+gKjE1d0Mtjg==
X-CSE-MsgGUID: /gu++A+HT5Oy6V+znhqKPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14936405"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:06:34 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 10:06:34 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 10:06:34 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.71) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 10:06:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WhEkhgbWRsTNKvCGlf/HzXFqZU1F8I0AiyrocnjNVmGDyHKhuCvH04V/EzQIVDBSir/EmAEzWK5CDBfQwsz1uAZ3BLpPCIldOYxmch8xhUOQ12NY1Au1AIkfRvZKOsa5fVkbL0NcnRErCSm6+DfK57c0tpOO+1IBjF1MdOmO6/NGst1LiDE/jVo5nYV0TxVi7pjKWke17iNwb8QaAQibTHNBq7uzozF1RJNoH48QlmcaGnlD6WPnJ+9jTjUuolJwYIn0axzGfdLyO4xRYRmcX/o908TqV26SFDLWCkzSqBLNR5pv3+p70LNvdIhnQE7ccI1B7IS+zLH0QyR5i+S0+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vtIWqyHuezhKxIHhIQSlsb3NB4xU/Bn1pAoapZFihpo=;
 b=IfJ2iVqYwuasVQbHqJpkYegX+kt9LEHZEVwREZNuUWTxMLJHQpXGgCdK+acYU5Osa//iQviPwXhuoS1l7srKT8vNzbPonKXK4f7+JrWK4vAbS558RWFNnbNYepoGJPuU9zW6Y2sClLdW/uWUYWg7yGM4D7isGh1lgozbxCgvPG/C8qXxEDT24ojo+mE2QI3e8gqr06FmyIG5i0TriojNMF3A9/r5s3m2KxLAwEmySs5cPNwQ8DNQu73a53QCunOgXCzdnE5+7Z4ptlzCMyaor0pHzaZMHGCDlKRCIpX4leoigC0hYjBMpHdVC5WRbb342jsuhs95uMXQwQSvcAp9IQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4952.namprd11.prod.outlook.com (2603:10b6:510:40::15)
 by DS4PR11MB872716.namprd11.prod.outlook.com (2603:10b6:8:509::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 18:06:27 +0000
Received: from PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086]) by PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 18:06:27 +0000
Message-ID: <e511f4b3-d62d-4e51-acac-77ea475ea545@intel.com>
Date: Tue, 8 Dec 2026 19:06:19 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] ASoC: Intel: bytcr_rt5640: Disable jack detection on
 exit
To: Wong Steve <shyckless@gmail.com>
CC: <hansg@kernel.org>, <liam.r.girdwood@linux.intel.com>,
	<peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
	<kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<perex@perex.cz>, <tiwai@suse.com>, <linux-sound@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <broonie@kernel.org>, <lgirdwood@gmail.com>
References: <20261208111717.1433-1-shyckless@gmail.com>
 <20261208111717.1433-4-shyckless@gmail.com>
Content-Language: en-US
From: Cezary Rojewski <cezary.rojewski@intel.com>
In-Reply-To: <20261208111717.1433-4-shyckless@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0030.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34d::7) To PH0PR11MB4952.namprd11.prod.outlook.com
 (2603:10b6:510:40::15)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB4952:EE_|DS4PR11MB872716:EE_
X-MS-Office365-Filtering-Correlation-Id: dcf7d3ce-c3ee-4e5b-b19a-08df5555fa1a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Yy1TXbfRIWfa/NOxbtH41btcAsBLCGtCkcOEaKORjUaGa1OqIxBsziy+jSODpT8dbU8vrcnpF6wcjkMrXIhkqmG0S1yWNgTwu5TWgsPM6MKZ8kb+1k8uBa8wZ/Gwx80F38b8aaMq9CUllTpD3CpE/7S+phEC0w0JIA30/IVJ2BGDM5kmBKYSLlnb1w2ibCIY5TbJSE/jqyEM/BznKUWyN843kQmvecUO22CV2MHe01N7A6HWFfffzkF4Pt5x7tLxFrYtt/jSWGzK1nxCQO0v6hh8XOfKd+0hT9xwcJz3+1M0HKRZffls4t55rzwo4ao7AhMP71kCduBe+1yGBRwJLs6clR9P7vV42qf6DmNLkjNgs1HPjBUdHzCw+P1i2o5IruAMfKlGDfYJYJwFB7lO6J0f1OWY0HAhnGfJKOlzZ7f05Wm+/urakbutIBXALFyqCIpL6BXsU2Uz0BWVrb7n8F8tGFl6GugOBgNW3p/VPLEwT5kiuprfPpegsPIejVSFkX5vLNjy0SeJgI86RUERZ3u3cYOr5NwWsxZvD+ulPCzI+9i6MJlpyxGYrAyN+VcOQh6tODvPGx4WNog7/U/2jkMR2PkpOV+4421vuKAMBFHSlwh24HYwxQjLy2UAZC5Rgix7Q+gJrFDz8AORQUZJnltbRKLhwvt7aD7m40MayaI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB4952.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ME5weHdHdXhFSmhMd2FaZFgvQllDUmo5NCtVTm5Tc21ud2MxL3dybUdweDQ4?=
 =?utf-8?B?OU9SYStKdGRJNy9ZV1hsU3pIbjZUVm8wNC9XbStyUFhtZ2FZbzJ2cy9KenY0?=
 =?utf-8?B?VDAxTGRtaldhRzlNUkhmUkV2VloyMnNyNDZmYU10Ui93SE9LS0RwckQxUEdt?=
 =?utf-8?B?RDdhMmdYRnJjOUV3YkdmV3ZBNlpTR0dNV0lYN2ZNdFBUczVJZU5JV0JoMUVo?=
 =?utf-8?B?SkJ3ajNxN3JHOTJJQlhtaTI2bG5DMTh2OFdjQjAvY1ZhZHZCUE5NVEgrTnNx?=
 =?utf-8?B?djEyNmpZTHcxZCtxUlV5SytPeUlGY2w0R1hSZ0poVDF3WVhMMHhLTk1NdGh4?=
 =?utf-8?B?VUNtTTdFMlYyQTZKOVZlWlFyU3N3NnhXWmg5eFpyTFhDNjkwZW5wTFMwRjVX?=
 =?utf-8?B?YVJ6ZnRMRmNxK2hORldXS2EvRnV2RW1jNnhMazBQUzVFK0kvRXlvVVNpcWp5?=
 =?utf-8?B?bCtvYXM1L3N0TFhLTU5BcjBIeVQ0RC9wR1A3NmM1UVE4Sk1WV3hxNHc3QVBQ?=
 =?utf-8?B?MUN3eTN4UFoyTzhmV3VYNXpWQTlRKzlpVytOM3I0MENXVk1kcTRzSVJnZFJJ?=
 =?utf-8?B?TTlOUjlVcXBzS0hyQlBaWkJud3FuODhJT0dqM2FVQ2FEMVF6MFgrbXVqVnRZ?=
 =?utf-8?B?RTNSSldUUG5YWERodjl3dU11bmF4M1MzWk8rUkpOY3hncit6bmhnNGozMFg4?=
 =?utf-8?B?aFRFcUdHcVo2TjFzWXZNTkdOU1hadUg4bXZvb1NRYWFLYk8wY1pMSDdBSVBn?=
 =?utf-8?B?OTJyYUROWFQ4YmNxWWNiUTMzZ2ltY28zc01FS214RHRIT0lnNkZXZlR5R2Ev?=
 =?utf-8?B?cmZIN3JQNzhmcTltbTVKenQzWklNeStlc1l4MmhoMW5mTjNXNG1La3FNZWhM?=
 =?utf-8?B?NkRNaG1zSjVIV0NEc3FTNm1JcHR2R0ZtWXpCajVqSFJocnJlQkU1NEw5TW45?=
 =?utf-8?B?YlNhN3dqLzNoWGxlTmtnS1FUVnNaUkhYNEF2NmF3RGhIS2gxa2dTVDlEUm43?=
 =?utf-8?B?a05HZGMwdzB0NE1TOUV1OHFCcklqTGJFbWZUTE5HZm1XUEdseEVCSTdBalFu?=
 =?utf-8?B?OFVmM3o1OWlrUGxKcmFpQkRZZHhOTjZyWWhlTlNHdzRtazNRRWRzV0tmZzZ3?=
 =?utf-8?B?QmxhSVlHK1NQL3BKaVBab3haK3BheUpIS2VUUS9SUlhCWWVKcHprc2p4Wkln?=
 =?utf-8?B?UnVzdUQ2UkhIRXNrN2NNcUUyNVYya2pVMTg2cEp1Zm85MUFETmJuTTIxbzU2?=
 =?utf-8?B?OThpbmxhSFoxbDB3cWJ2bm5rcElpakJlUU8rNmx2MktuUENyUVdCSWlwY2JL?=
 =?utf-8?B?VXJMNktBVFRYUzF6bTkwbGRhZGlVeWNBQlpDaVRzaFpqYnVzanVmMGtoNVJD?=
 =?utf-8?B?OUl6VytuNml5TnBPZ1JHR1FiWFZieGQwRXBrN3VtMnVqdXc1M3VvQ1RHZFdV?=
 =?utf-8?B?cHd0cFFmWE9DbGNEOEU4Q3RpZW1lbjd2blZSVWhQWlgvcVRrOU5lRFJoZmtr?=
 =?utf-8?B?Q25zbGtDY0hrYXdBRHNmWHc1c3FxNVZEQ0lrVThDc1JGK3VOc1JaK09TaEFT?=
 =?utf-8?B?cElaOGVoWnUrYzRsMk5Pc0NrSXJGeENSWkZ4RjZTcTNibFcvRUJrUlpZOTBK?=
 =?utf-8?B?d2FWZHpRdklvTkxCZUZ3NkNkYTdZZjVwa3lobURTTjU5eHUyRlhwdHhyRThy?=
 =?utf-8?B?NVVFb3VtRThVcXQ4d1d6NlBScENwM2p6VzNBWS9LZi93M2o1NmF4YTRObFc1?=
 =?utf-8?B?czUwM1IxdGhIZUdqUU5HVDRhd0wybm1vTnQ1RWhrOGVOcytkYnVaT0llOVU0?=
 =?utf-8?B?eVpYQnVFTXhVOXNNUXArR2lHNnVMWG0ydmVYNkM5RU44NElLSDRWOWd1bnNi?=
 =?utf-8?B?MnJCVk1YZG5pbnpCZmg2dkw0S1k2anJ4cCtRYlZId1dZc3ZhZURiQjBqTFo4?=
 =?utf-8?B?RG83L1Y4OTdxTVR5M2xEQURSaUdKWXUwRSt3Q2ZxdENXd3AvWlZHcU5ERXIy?=
 =?utf-8?B?YVRIRm9lTDU1VlFkYUQyUnRTTnNCRHoza1JHWGpaUDJGY0lMdU5aVDRDcmRM?=
 =?utf-8?B?b3RFMzJMdnhMT2R0VmtPMW13U3JXVHJVUm5zVDVUTkxpdnA0eDRmd002Snhh?=
 =?utf-8?B?UzNmdDdZUExFOVJIUUlRTVhwRG1IVURVNWFSaFBjUk5GNFYrZlhpL3R5cnVI?=
 =?utf-8?B?RnNQZDBZTnhwRis4cGZBN2hJaFhKOUFERk95d1hvWW9jdkNpWXE0NmNBdFlj?=
 =?utf-8?B?WjgrK3J1YmJ2M0JVYkp4V3RBZXVNN0RUT01vRk9kNUx5TzFKTlcvSTlOQVEv?=
 =?utf-8?B?WUpzVGZPS2ZqV1lVUmJoWEp5SXV5Vm1WSENIZU1hY0did25IeGNqQT09?=
X-Exchange-RoutingPolicyChecked: Hl/LLtmrsUJf3Hhtfb1dSQ0t8ufPL/pCJI+RrOaqYEcq4Cg8ZRCp14+sx2mIm0ZVKFzFd9tyMcxW1Rk9J+hGtmbzObHjjEBInnoJaZnP7ZfrSS7QdJ3lIMXgBj530bRYaMsTMBcl78B21QxvWvk6UlYkFfD07erMNgVuzctNuP+FdHFYbMfrxw+WCnmI2lhrcgXP+O8wwY+LddNSbsGgDrpV0L6Asi/arjKMotRVkWFlFerhZFN25M82A3ntXh6XwivQA9YZIivUN+KjZVTstRPCX7y1EtxUH0njLGRf3RIhDQ+k5pnhHppG6oPyxo0VfCoXOmMXtdiz512o1puXdg==
X-MS-Exchange-CrossTenant-Network-Message-Id: dcf7d3ce-c3ee-4e5b-b19a-08df5555fa1a
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4952.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 18:06:26.9172
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BP+IgAualgQbjLtGEhFeuteBeyOGPHDvK4Y+FFSJhMJodYeEfvTHSgxwRkFejBsNcNdHN03Xz/7izrADmWt/6j3k/RqwmR6nIAcWo4jF8XI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB872716
X-OriginatorOrg: intel.com

On 12/8/2026 12:17 PM, Wong Steve wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>

> +++ b/sound/soc/intel/boards/bytcr_rt5640.c
> @@ -1502,9 +1502,13 @@ static int byt_rt5640_init(struct snd_soc_pcm_runtime *runtime)
>  
>  static void byt_rt5640_exit(struct snd_soc_pcm_runtime *runtime)
>  {
> +	struct snd_soc_component *component = snd_soc_rtd_to_codec(runtime, 0)->component;
>  	struct snd_soc_card *card = runtime->card;
>  	struct byt_rt5640_private *priv = snd_soc_card_get_drvdata(card);
>  
> +	if (BYT_RT5640_JDSRC(byt_rt5640_quirk))
> +		snd_soc_component_set_jack(component, NULL, NULL);
> +
>  	if (byt_rt5640_quirk & BYT_RT5640_JD_HP_ELITEP_1000G2) {
>  		snd_soc_jack_free_gpios(&priv->jack2, 1, &rt5640_jack2_gpio);
>  		snd_soc_jack_free_gpios(&priv->jack, 1, &rt5640_jack_gpio);


nit: Couldn't this be kept in the reverse order of init()?  There we
first snd_soc_card_jack_new_pins() and then snd_soc_jack_add_gpios().
