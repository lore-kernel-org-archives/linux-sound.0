Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797511694;
	b=5k+SHJiVoa8NM1Dyp2/AlgTa4TVDbbrMRW5AvFskxMwWWxOrlSMnpaE27tRbnwKZOscj
	 a0/1G/6KaJoYAAk5CSlQU3Uome2iMBI0XJDB5NBdjaG/9mgopjqCAhmE1XhcaS+tGsmLT
	 vKTgIl/eY9UtVkvjJ5hmzzc/lEVV9FhZfzk4nAeuwDTHZhYIB6ROTwfkgjUAZbGbnpkID
	 Ay7EGGDKWJeeH6QS4XgIcsZltt0TS1fCj8hmrrssSz+/ubq57QLiYJ4Nr2U7o0ftbh0KL
	 673mzw9dD32J72xOp3mcjHpAduU7egwxKkUk9Oy6Yep8+0TIqi0a0iD4V/6T1i5kgfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511694;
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
	bh=6YB/b/u00ZZlwN9++Ub4hBjGV6ESpnylm9byxQ2++q4=;
	b=BpGxaKO9cGH3M5DD89iEuwEfWmKb2wmJhR2294keNTYqXPsZLL1JF5Kmf+iRH5f3TKcL
	 3+rKCNI6MYiqG9ovyvh5PFfPm1/tl4qv0X+zCYWXc8Aqnh5dwK6f1Q6JG2zDD8w1P/fwp
	 vvjLJ8OIoRBWiVnZgiVA7LEHz28v/L965pc4gE029ks/MqoI10uxfXWTqTyLkGHy2eonK
	 n6rkbd8afwtSW/NDBTSDeAH7pCC9+qgFr9vVQIz5TuC7lAc3uKZRyhZNjWF78xkGcNel+
	 mRhTA1o2DO86/gTeiqNJv9zCo4oFttdTuINGutP32IF6WJWX0BO0oz654+3Ph2tOAGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jrhLXzrO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA47F606A323;
	Thu, 17 Dec 2026 12:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA47F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jrhLXzrO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797511694; x=1829047694;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=6YB/b/u00ZZlwN9++Ub4hBjGV6ESpnylm9byxQ2++q4=;
  b=jrhLXzrOuRCPYMgavVMOUVAFSlaNnsKfxyiGMVC7i814dlI46bskjniA
   L2YPruB1LnkX1IJp6PEKljb9KDPdW4d25uBDVDnz+A2SPDUY3EhmSOZSr
   OM1smznIUiSYdM9CNiyh9nDe0EhOUoZNnScQrYypuu9+P1ZWLEW0uhVT6
   oROPLKHjddVCnKi5RZ5YebInH3UwsopHQEuSOALtUPMIIA/4wcQ+rEWLV
   EP1gLDkASWELPrU2NKpEek7KJzQYRuDGOAkMrFRA/krDANk7Oj0JRgIBa
   fXdOPMjvBQoVN5/6e4jF9INR5sjK4XWLXcQTtesvUpROOCgmRun8P9f1T
   w==;
X-CSE-ConnectionGUID: 4ak5VfBIQyWBXGA/B0ZURQ==
X-CSE-MsgGUID: AUeeHHxtSduZIETV5IogkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6518057"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6518057"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 04:48:13 -0800
X-CSE-ConnectionGUID: QZyObsmjSEi4t+JDmRnLEQ==
X-CSE-MsgGUID: +9t9xDWbTuCFJKBfLjBKCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18203686"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 04:48:08 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:48:07 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 04:48:07 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.41) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:48:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eZTurEzHivRF7P1yBDC19vSb9ytnc0llk+yFx1WUV6ljMN/aPx67ie+UpiQjshQJ2QQ2L4VRZbG5t32GRnxYMaGgpNLuVmdB1gY0QXSZaNoKUixt6afkRj0URvgFVINOSf5pc/f2jgDIT/kLv9MYXpLz2S4x0M2Vab8DDXmUUMpsmbvEa0HYYgj2L4CY+3JIBBg7Emn/GjzM6hMIaffXxzQENwDJgI3mAYabktHXR6J6fciXA0Ek6Ouuf3RHN1nq+OVMSYZd0wbfddo2R4r+nCv1eRxfbKhQGuKeMpNhB8UD7o/kheuD9790dGMGLHE+A4gzkScv+PshQi/2QrVNGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6YB/b/u00ZZlwN9++Ub4hBjGV6ESpnylm9byxQ2++q4=;
 b=LSCLny35Zkf2gfr8M0TF0Ig6EVimFV+6dsIvnwiBrXXnzjUCxMmEd6M4O9y2cEvnCNYGTri6FJM+k60bs6u6tgNq2hmPulGRWn5tFHOMkFivYc7Mp+Nvbu9tmmk8f4LKidEnjbo9BMAT0THo8DH4EKDwef92rwb4OpEAKsprzK29Q8xbTDm34Rz/5q3KF0F3XLnqg4SKkEEvGo53cHNRB+Q7qKV1bVbJlBNdhVHCmN3fUh+KI5z7v+eu6rzNA9eSR6UsrvPzXO3xvxrXYqYaC4D24cv1lDGyU4/ftC4i5JKO6JSZVBtnHJqOf/et3Bxfonhz/HqfnCZoEiJkp5VQIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4952.namprd11.prod.outlook.com (2603:10b6:510:40::15)
 by DS0PR11MB8049.namprd11.prod.outlook.com (2603:10b6:8:116::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 12:47:59 +0000
Received: from PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086]) by PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 12:47:59 +0000
Message-ID: <04127518-deb7-4ac6-aecf-0f705075fc24@intel.com>
Date: Thu, 17 Dec 2026 13:47:52 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: Intel: avs: Limit volume module lookup to the
 control's widget
To: Tim Helgeson <timrs2998@gmail.com>
CC: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, <amade@asmblr.net>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Liam Girdwood
	<liam.r.girdwood@linux.intel.com>, Peter Ujfalusi
	<peter.ujfalusi@linux.intel.com>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Kai Vehmanen
	<kai.vehmanen@linux.intel.com>, Mark Brown <broonie@kernel.org>, "Jaroslav
 Kysela" <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
References: <94f943a5-3432-464d-8b22-d155a3998157@gmail.com>
Content-Language: en-US
From: Cezary Rojewski <cezary.rojewski@intel.com>
In-Reply-To: <94f943a5-3432-464d-8b22-d155a3998157@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI4PEPF00000142.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::89c) To PH0PR11MB4952.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB4952:EE_|DS0PR11MB8049:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e6389d0-6f4f-4904-1915-08df5c3bfac7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|22082099003|18002099003|10067099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: xii0KcRhnJzahM/nhqEh5dBK6y8OSo+jPPHy2sw/91ghQSscAZewVblYwYbRK7FeLJUG6Y/8ynJYlTReJJGw0PL+L+0a4Rb2tdR+DYHMC3xnOpe86AlY/Ql9wF76CYTHIvTxMKTsiFBXdWPxxAIn1us/vdJpWZD7YGJKEpZNebOqtRsGUeWjBvrVdWj4NgbXxgqVXBCqUDTCdG/OJXZRL8ZPz22syPG+DTh3SMOjmN4AwaQmQusl799jImJGGglWw5FG/xW27ZZAIowd+6syiI9w/l5QfNkrrIVMVQF175FP3SdypqTirdyxNLZ4P11ZUQioKRpB8FmPVfxby/LpyAf1F/DHaxLMhSiA4VRsWgGciLx3czZKbDYA5EnA8SaNGi0q+CQXsBkURSKUntLFKU6ZfKrC3q4JCyBwjlq+zClI3jKhZfmX8Nss1bbQfQzZkpaKRniX6prBeHZBZ4XUVh2Jo7PJdQSiPUiRQoOJezkusZzMRL/CYEzdlHp725xhyj/W5t8R9sBXrzHqlXobjLt7q2OF/it1bBAnbSzMudpXXbFml6ST9VGOuLEVQHQPWRQdAdIYJmPd8fgd++4mMz5k4LBggnUkNxyfGbQ10ShcEgSiHv3piJlWn/PG6Ls0vEDEzuvwP8c509DFxzUm867zLxnRYQaCtP38AXL+Za8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB4952.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(22082099003)(18002099003)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(5023799004)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c1BzR2cvbm16T3ZKNEpqS0prT1hQVXRxejJyS1pjSVZodUJpcHhqcVFCL2Y5?=
 =?utf-8?B?WWhNNXBCWTFaN3Z1UG4yTGJZNnFvQkQxb0RsbXV6QTlLejUzeTVDTzhXM2RU?=
 =?utf-8?B?QWZDSStlT2hDRUxidkZld2ZuclpsZTkzV0dOZzJrZzBXYStOK0F1MW44Uzdl?=
 =?utf-8?B?L2RaZGhaRm9HaXhUOHZLYUVjV1NINzVvWndsZWF4TGJXLzU4aEVPRXhFUWk1?=
 =?utf-8?B?U2RLNHJqOEFKd3JOWUFoV01DQWJTVFdvRGc0cEt0Z0pVT0hHa0oyZHArOSs1?=
 =?utf-8?B?c0FUVFRJUFYwOC9TTTZnanluUko1eWRLOTR4UTFVL1h2TWEweklESzZqd1Jt?=
 =?utf-8?B?cnp2WTN3dEFWUkNSUExDNEN1N1pqbFlkbUtGMitIb1o3RkVRVXQzbnBQbEpS?=
 =?utf-8?B?M1BwVmFGSnJKckUyTGlPRm5XUEVsMlNOSDhEbmpNczlKRnVTT09XYjIvcmxy?=
 =?utf-8?B?UXBHT3A0TUl1YXdTbzY0aE9mSEpScjlPYllidU5PNW4ydW5EczI1eGlZYi93?=
 =?utf-8?B?Q1JCbE5sYlNuRklza0FnNGVRWDE0NHFNK2R6Z2FDRy8xWWhLTEo2UFNuaUtk?=
 =?utf-8?B?ZTRUNG4vejJuZDBJTVJPdDRzZm03NzhVQklMUGF3RHhKZkpMcTJNb29QV3R3?=
 =?utf-8?B?ZVNkZGJrMThrdi9sclcrZ2VIYWZPZ1h4aHZYV1JJZThxVW9UNlo5bVNPbGxa?=
 =?utf-8?B?Y1FjTEgyVlZJcVFDdTZaUisyeW1SQWkyc3I0WDVBMXM2eUt3dHA5WmlpWnJ0?=
 =?utf-8?B?UnZkcENIVkhKajJHNVQvRGxhbzhsM29LQlV2NXJhWWVxYnJxSkpXY2xXTXM0?=
 =?utf-8?B?ak5jK3NOZ2FiTWdjQW45c0xFT0JEbmM3TDczelJsWlh0YjhsMWxVYXF3ZGhF?=
 =?utf-8?B?alQ3djFCa2c3cnNyQ21nNkFvdW1TVnNRaGhha0lWQmpmaHBRWG1Mc2RIWHYr?=
 =?utf-8?B?Slk2VTR3QUdrVysxQzI1RFVVMVpQOVVsWnk1d1QwczlIQlFwakFvUnpMYnNJ?=
 =?utf-8?B?OHpXZEJmdWdMSVRXVFhvbjcybVFDb0VKZzVSb1JPL2hvRzd4dzkwczhSUFdY?=
 =?utf-8?B?SzNQNUJ3ejU2dEl3c3pMZlBTSGZZeE0xanV0SE9KTUdqTGhKaHRxWnVqQ1lj?=
 =?utf-8?B?ZDF0RTNhNW1ydmhnK2FlS2RnajJQaFIrVjkveEpuTjUvc2VkVzFod3FHYlJp?=
 =?utf-8?B?M2VKVW14MW9HM0Ziek1KN0QrakRvQWRPK1AxLzdKWERJVW5BdDFzcys1YldH?=
 =?utf-8?B?K29TRmVFRU8zcUtST08wcm9YMUZqRTMybzBnZjJTc2UxaGZmd1VkNmluN0Zi?=
 =?utf-8?B?UDFOTmRwcFNjQlZ2aWkwMDJIYjNNeGdya1RHN0diTHRIMUgvVE1GNFVCblg2?=
 =?utf-8?B?Q0l6RUtmZ0s0b0kyS01xMWRQQW1NbmRFNzQ3a2VKTlJWVjA3R2VpQ2hGUlZj?=
 =?utf-8?B?dkpmRlNseHA5elMxbmJ2TWhkdkZLSnNsWXJNUmI4NWN5dS8ydVk3b0pKWVBS?=
 =?utf-8?B?VXRIYzhhQWlPSnVWVDBaaXBKbVVKWkRYSVBWVkx6djhuUlVqMWYxaXhFZHNX?=
 =?utf-8?B?VVo3YTFCVG1zTmExMkw3WURUbXFDWjE3NEYyTUtiY3dKMHQzS0pBWndjc3Zn?=
 =?utf-8?B?L28zbHhzRVo1ZTY5S1Z1dmdDdnZCeE9iY3MxZHlCY055aGZQczFLMG1acURr?=
 =?utf-8?B?MktNZEZaQzRKbXRjQ2ZOeTBLaVNCZW5UeTQ5Z0RrcW5TQ25QeGVFWktESmZa?=
 =?utf-8?B?YUpKaDNiSWxTeUlzUmpuT2puQ2dLYnlwSmZuV3FyNElIeG5lWXdKZWh0UlJP?=
 =?utf-8?B?Qi82VTh4alJITThCYW9mV0hMa0pWZ20xanhSeHRKQXdvUnZDMEhPdElHNnB6?=
 =?utf-8?B?NU5vQmQ0Mnh6S2hUWCtqQk8xdjJ3TzNuK1ZicUdTMHNMRERpOTBQeEloRHVZ?=
 =?utf-8?B?Y3VGaVBvVlQ5QWNwd1FQUmx0TW9GS0JrVlJ5ZjdJUmRPOXpvNEQ4N2tIR1Ru?=
 =?utf-8?B?WkVmVVg3S1RMOHg3VW9uMWtYNXg5RjMwbjRTUkhPTEh2Y2krd2x0NG9Oc1I5?=
 =?utf-8?B?K21UMDI2RDRibjlUK3lHd05OcDhyOVZDVlNLOEN5eDlWMVpHVHdwSVZ6dDVE?=
 =?utf-8?B?eWk1Y1RWUzk5bTFnTEF6K0dLK3hUbjBaUWExMmVNZTBEcDlyVDNoTlc5WkZs?=
 =?utf-8?B?dGtQS3o5OVpMK3hWblFEbW1OZHppd2M4OEJXY1A2ZmEzRGNKWWlldURMckJE?=
 =?utf-8?B?YlcwN1hZN0p0TktTUUxYVmhyWHZoL1hhRlQ4elhXR3RpUFd2T1dMdHZ3SDdK?=
 =?utf-8?B?MXNmSGJGWXhML2xEaVhTT2FPY2dPcGYwNUEvb0dKcFAyYW9kUmNsQT09?=
X-Exchange-RoutingPolicyChecked: CoFb/7kBu7xydykeIO9kOpPcX1x5YnwOUd66Trnn2SzT7bDElOV9ys/asZnzYk1QDGJ5C2plG4B9X8IEtpVrIhmoYxXVm3T9+9btmFdwYQ61RAskg+7TwDpJcI+ZHepKrLkDPLveQ5ivHTzqTJxyLxiwsD0EyeIa77+kQqiIGZQM/82J7C2dBq24hPeQMCDWhZ+uDg64/h053OmtEfQIBalghmL8vJPotvaNLY1vk4+6UI7hcUiO+oFl77mkIOpxB1NxvcXUsJXxxZhANjbkl5bejfRr+yQp/jvfzWlsHmsJqQkbDjStKQZ9L+z7ARQJs7JR1coD2tlrfGu6jMJF9A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e6389d0-6f4f-4904-1915-08df5c3bfac7
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4952.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:47:59.1286
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0SGsQuWKsTof635JpP3A9yUrO2dieqUMkMrHW96hJfNU0cLsGpXaXN+2r3Qq8bJWN7vgxeEuagA6wLljKioX7DDR5BhrK5HXCrUBohU6CnI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8049
X-OriginatorOrg: intel.com

On 12/16/2026 5:33 PM, Tim Helgeson wrote:
> From: Tim Helgeson <timrs2998@gmail.com>
> 
> avs_get_volume_module() walks every active path of the device and
> returns the first peakvol or gain module whose ctl_id equals the id
> of the control. The ids come from the topology, default to 0 and are
> meaningful only within one path template, see
> avs_get_module_control(). The paths of all cards are on
> adev->path_list, so a volume or mute control of one card reads and
> writes a module of another card.
> 
> On a Google Pixelbook Go (max98373 speakers, DMIC) each topology has
> one volume control and neither sets an id [1][2], so both are 0. With
> only capture running:
> 
>   amixer -c DMIC cset name='DMIC Volume' 100%
>   arecord -D hw:DMIC,0 -f S16_LE -c 2 -r 48000 rec.wav &
>   amixer -c MAX98373 cget name='DSP Volume'   # 2147483647, max 1073741823
>   amixer -c MAX98373 cset name='DSP Volume' 0 # recording goes silent
>   amixer -c DMIC cget name='DMIC Volume'      # 0
> 
> With both streams running, both controls act on the module of the
> stream that was started first: 'DSP Volume' changes the microphone
> gain, or 'DMIC Volume' changes the speaker gain and can set it to
> twice its maximum.
> 
> Search only the path created from the template of the widget the
> control belongs to.
> 
> Found, fixed and described with the help of an AI coding assistant
> (Claude Code).
> 
> Fixes: ff04437f6dcd ("ASoC: Intel: avs: Fix module lookup")

I believe the origin comes from an earlier commit:
Fixes: be2b81b519d7 ("ASoC: Intel: avs: Parse control tuples")

though this alone is not a reason for a respin.

> Link: https://github.com/thesofproject/avs-topology-xml/blob/221e4a6e652e15c54b21ae018c32ae0ab3e4eab1/i2s/max98373-tplg.xml#L120 [1]
> Link: https://github.com/thesofproject/avs-topology-xml/blob/221e4a6e652e15c54b21ae018c32ae0ab3e4eab1/dmic/dmic-tplg.xml#L571 [2]
> Signed-off-by: Tim Helgeson <timrs2998@gmail.com>
Thank you for the fix, looks good.

Acked-by: Cezary Rojewski <cezary.rojewski@intel.com>
