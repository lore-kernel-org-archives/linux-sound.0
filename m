Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797513207;
	b=4VAAR3gchdgxw7ZvK5TAIhHXJiO3HcL1xXs7glGtJ7Nz4hZZWGQpCJd893inQXZ6+FFB
	 /s4cu1nFWDB48722raN7x/3oWTNgsespqrjYeoUwhwFpRM9OztubTEWM5jR7Yk8aG3oM6
	 HnNEMU6De31yZlftbG3xUovVJdA/J68JNWYNog1i9Tvx7I934VD2iVuBdcpCFnsxa4BQT
	 /ar6hGyviVbgJf9AtS0wRyuvoe5PybILSzpKIzE6qon1O85RekhfEvPvceuX3MBYp3clP
	 VTn4rnRmxN6vTx0kvopiQecKNl25jb4O2kH1IInGT3x2D4xwo5G8u3WObPEsB9e2HMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513207;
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
	bh=sGhv6szGNu5boEZymW4R/mGXP0GwHl7Z4cONz8Wbovs=;
	b=GmdmIvUOFZwN+ZvJkMy+E0ViLFkbrj1skigw3jWEE6ZmTYK09mtpRQNwrkYPc/4cCwiW
	 4eQuqZji6J82r+gDTX8iS24wgjFij+/Y74wcebhakDhpRkAVanFz78SZl3Yqd6TwGeBOt
	 bx4tuUN2UJIuEb4eptmSAG0CCQJrKstfy+5z+6R7yPZcY+6s3UIxpqm9+q8y2n93OL5TQ
	 PJzBgWy6Mjf9th10LFCzvqzZC5GIGbTME6ke2aAq/OFJBZuig+U3U4OplYqQWN4fzYpBy
	 V2gjMx0ZRlK5clPJICZ5smgKwv9G9zr34lBf2Vea+kvJViA4pnnoq38iQjOTSC6qlAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cM2wRtx6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F119F606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 13:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F119F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cM2wRtx6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797513207; x=1829049207;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=uj3Y4LrOzE5ahG89YmmVN1c1Oq+YcHb+FmELfikGKaM=;
  b=cM2wRtx6kNzbqJfr6V640/YWuEpt+DxITnbZ7M8A4bhuBC+ExRGv1wWQ
   rcBYaT/BXMUZUdiMqvqi8FMfZEN7mnv+ECdkoF2xBLbiNBpRQie4/K1aY
   CN6af+ZsNsyB4Zs6nqFwqhFn/ZYPyglAFeFm200UEiabbnqnwG+0bNTgN
   jhK1Y/eL0S5Wr+BD0reb1+HqG8qhAzJVVV0jn7YYAF+bl5PbzxMh2xxCT
   iMkZxDGiW0IAO3l1XcvY6ULHqpA665o4FWHams6KFMrklhUvrgU+Gnmyw
   A77kFx/w6JZ55K5MExLkhvaA08J3qSbaQbfyck0EXwSq9qBgOiCqi7B9g
   Q==;
X-CSE-ConnectionGUID: 6Li0lQjVS3yuxtt45DiOjw==
X-CSE-MsgGUID: yA1saHsLQvKrX7/ZNDVzAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1395107"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1395107"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 05:13:26 -0800
X-CSE-ConnectionGUID: NRq6aJ1HTE+8BI9N+WvUoQ==
X-CSE-MsgGUID: YI9QAsivSn+HZyeEV/26yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17523576"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 05:13:26 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 05:13:25 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 05:13:25 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.66)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 05:13:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kU+oy9w8KiDv06UetAvBroKhOXVaPF5rA78Q/NxR4DdmdTu1A08iNoSLOrMa+M3yRntPiZdGxHtXUdYqfdWub/zPh61tziod73drO1PYwLHDLvpsd31drv+c2PzpEIBppy92CmeeaX6YL7fV31YukqAlLBVEvFG+Hxw0fecllki5jfLeFIDctKUrbq8CV1BiAxgmEOThmjdMAj5k6jx+cY4ikJys3T/z5AiCOFP2Q77EIDuXI/pi1uxMbzj3ZLjs0BmQs8G6RcLwYYpzM3nzHO0VDS7uu83obuEuGBCFf/GS5aatQXBoP8gJbekg9/A8ncJb0uQcLHgPtLBDnDOMgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sGhv6szGNu5boEZymW4R/mGXP0GwHl7Z4cONz8Wbovs=;
 b=w+dD8RkNu6OxrDefnr4ohzVOOy5NSqGlcmQbeHUtjTKcyIWTCyI+TiNe3wzLODFH5LIUu71mKnoJrt7mW7INFwB164kTmDdufsMzKqOdvz4zjMseQqBtrlD3h8dDnHBqwEAn8xGRJQ5otRVb3zWtUyBrSyitTbAtRn7MmDZTq+lNmzBGBtnYJzxIqtttbuDFqGt28Vhj+34LtjolPmMXynILo8h3EFLbqBUlMrp6BKXp1JWnrbcEXa5fQNLGqIZzC624DEj+DuY4q+oXzXCeT0nC89HdVu3CGUkheRiYoEQhRmMJavD9p+vkFwpHqhNyI65NklkzCj8rBSyx5yNZnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4952.namprd11.prod.outlook.com (2603:10b6:510:40::15)
 by DSWPR11MB9870.namprd11.prod.outlook.com (2603:10b6:8:4e2::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 13:13:21 +0000
Received: from PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086]) by PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 13:13:21 +0000
Message-ID: <fa3c70c1-3507-42a4-92c5-393232b74776@intel.com>
Date: Thu, 17 Dec 2026 14:13:15 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: Intel: cht_bsw_max98090_ti: Disable MCLK on card
 registration failure
To: Minwoo Choi <binast.c@proton.me>
CC: Liam Girdwood <liam.r.girdwood@linux.intel.com>, Peter Ujfalusi
	<peter.ujfalusi@linux.intel.com>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Kai Vehmanen
	<kai.vehmanen@linux.intel.com>, Mark Brown <broonie@kernel.org>, "Jaroslav
 Kysela" <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, "linux-sound@vger.kernel.org"
	<linux-sound@vger.kernel.org>, Hans de Goede <hansg@kernel.org>
References: <jdmrsOjLvpn3f6qtRogczuseMg-d4tr1Fn-5svTUSF3WNXWY7JtFydSm6sZ4mhesf_bSkmiUBRzqUny13lvq8tae8dcEIwoHkGZb22Wx1ss=@proton.me>
Content-Language: en-US
From: Cezary Rojewski <cezary.rojewski@intel.com>
In-Reply-To: <jdmrsOjLvpn3f6qtRogczuseMg-d4tr1Fn-5svTUSF3WNXWY7JtFydSm6sZ4mhesf_bSkmiUBRzqUny13lvq8tae8dcEIwoHkGZb22Wx1ss=@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR09CA0094.eurprd09.prod.outlook.com
 (2603:10a6:803:78::17) To PH0PR11MB4952.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB4952:EE_|DSWPR11MB9870:EE_
X-MS-Office365-Filtering-Correlation-Id: 61810455-65a8-48af-d295-08df5c3f861d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|366016|23010399003|56012099006|11063799006|22082099003|18002099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: LWVJ84slQ2YUWz3Zz5ke+DwzNCq5VwuXOKkDekedtLscRHy+p843o5BhGo8ZUMgF6MnAeAhUPqivdSPbxwbgBF6mIt4fIuzej6JSb/6ERQlGXUOKN08RnSKGi+qyiqgwdX+Co/fK7Ul+iYSFq1z01ysA3NxCX/EfqNcCJqG9oMLnd4dS5CofyTh4iKhiwTstZS+yl6G5C82G/61s0KoM6WPRehbjCDNUHl7ezoBWG9Pi60Rlw52RfuElpcr1qv03fEjxO3ngucEARd+faRwS6qItRyyBZ9zPCeqgqIZfYWoPf9RwsmP5M/YSpfrrJ8HseYLMj+9HrAYeTmmSFchjdrtxsrj6j7C2s1aGsldcSTO/xGZ/3xfkZzJ+twuBLFV+zQr5aiZPuXbmhqy+HTWUb+JPkdV7YYtu/2CPvl/nvpG5T/H6xC2GdJKpPqQ/jF4/CS3Fh8Ty0QNDQBHZLUu4F5jryARnmrqdvfH35mX2l/YDxk0Oj1dQQxGpoDbxOwA2Uq/TX6fXjyezShsMY1PN8/vl4Dbtp9VMjHB8A0nd6XyqqgsQ8bkxZlNA/K7bQwlQUJ1/Y3mIxJupYHWhuEznWixFGEBBoy5PZS5E3L0d6BN7rVgDAP7cgwMpHPdCE9jR/g2hPeLmJH4lU2fRxoH5K617MXDMqrtcVUkMNOBCfD4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB4952.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(56012099006)(11063799006)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N2J2cXpYSVlOZEk3YUxOMzBZT3hoWk9ERmRFd3JiSW51dUVyUW1FcW9HZVFi?=
 =?utf-8?B?Q1JqUlNPNk1NQWhOTGJ6VUdjTWptcmQ3WkUxSWxGQUx1cjJWTnpGV2c3SGQw?=
 =?utf-8?B?dUtQL2ptNUJtQiszT3NSTmFnVktrenFycE8yNDhtYW02MFJPYWxBZ2lxMmxH?=
 =?utf-8?B?Z1RVVERKM1VsL3J0L2xPa2l0MGVhVnd4VjhJQmd4ckJiWlpMREFhYWlTYjlz?=
 =?utf-8?B?QWEzb0Nwc2pUOG82czBXV2VIY21TT0NIejRlYUxJakZzYXhaeGlWZGExd2xF?=
 =?utf-8?B?MHZpSVdsSnZIdlB5WHhTQ2NqY05manRPaklUU0habHJ3THlQYW5kc1I0YWIv?=
 =?utf-8?B?ZzJsK1lCekZMeVlXVlNXUXZRTUhGR0ZBOTl4Sko4Y3JxdlU1aXVPQm5qT0l1?=
 =?utf-8?B?RGk3eDlvYkhsZ3lBVnJ3SWdSbXFEMEowQVlSM2liTUpqL0xDSWU1TVIwN3Fi?=
 =?utf-8?B?K1ZBYjJCdmNoVnhpT2lpb21uNjNqOEFqK1Azd25XMHpncTV1THlVbDlxMmgy?=
 =?utf-8?B?NXgyd3JSMURSU0F4UU9oNkx1UHFCOUlzMk9CT2Y1Q2NRQ3hxSHZmdk8zdGx5?=
 =?utf-8?B?ZzF1L1N2YUZDVzR1S2dCK3d5TGZaZlhYdlNXS3Z6TE9NaUVlYXcxREdQZG5J?=
 =?utf-8?B?aTlWdlJPblBpc1NZejNOMEJxSDZoR1BOMXZtWjJxWU1NdGwyVDhFZ0x1cnNk?=
 =?utf-8?B?cFdNUzdJZ2V1c3R4bjFtTjYwbjk0ajN1a3hjbGlTd00wRkJIZUF6WnFrUlVj?=
 =?utf-8?B?K3JxOCszNmg4Z09CcitWamlNNTlBcm0wWE82QkNtaWg0Z3hYK1BZK1VSUHRH?=
 =?utf-8?B?Z2t2SXpMNnRUNmtMZW0wV3RoRVpKQ2dhZExrUVpXT1dJNDFDV1RIaWM2NnVZ?=
 =?utf-8?B?K1FrUTIycFpvRkxsWDVvSWZCeEhTWXNqZGhFOE94UFlpeVNMR0lETzZOMW9q?=
 =?utf-8?B?MlFIK1M1cGtJUjV2cnJqNWRsU0pGUlowOUpnYjFYRHk5Mk12SEgybnlraFEw?=
 =?utf-8?B?Q3JnNDFHaXRZUlM4VGd4UnJjTFJ4V1c3b0wzSnhCN1ZCeDJSa3gxY1ZqTDhY?=
 =?utf-8?B?WXlHMjVxcjJrNlJvdjh3dUxUU21YZGErSXEraTQ5Ty9YTnIzZk1RRG1EWWwy?=
 =?utf-8?B?cjhPZ211UjFtMmc1MzB4ME9OYzhCOGgvajlKS28wdnFONDIwUktnQ1J5RGtC?=
 =?utf-8?B?VVBKWHZYdUJVKzJ3M2xYUFZ0U1lzeHB2QUlaODBVVzdWc2NCbHNBUEVoSzBp?=
 =?utf-8?B?Kzh3aXMyTUVBb1VCUzJnM1NQNUkxcVFaQmtYVkRTb1dQS0Zpcll4TmlDNm1p?=
 =?utf-8?B?UXNvS3dPVUxXSjAwVzFZQzJDZytkcUN5MFNyYTV3RlZZQTZCK1dCR3F2UFN4?=
 =?utf-8?B?ekE0VW00VTFRTVl0cTh5Q0JHWnA2QWFPTGFGSTIvOWRQdUxwaHh4S3JLa3p2?=
 =?utf-8?B?ZlFKT3VhTys3L1FLNnYxMmt1YWhTZWltWnF3WTdIUFdFbktDbjQ5eHBlQk5R?=
 =?utf-8?B?Q2NFM0pGOXArRzJibnpjc0FHRWhiaFkweEQxQmRUWFNEcmRkMXIxUUlna2VG?=
 =?utf-8?B?L0hjejBJdCt1bksxVVFjQkEvR0h2Z1FRSHhqbCtDbmUrSlVWbXpIbUxJeEF1?=
 =?utf-8?B?NWhqRWVkNXFLd1Yxb2tHc3ppbkI1YnFVU0ZpbWZNK0pPcU13U0pQbE9KSzV1?=
 =?utf-8?B?OEt1UW1YU0lIdEY1RS9JZ25BZFhidEpsVitYVEpzUnZnOGFaRWZxTVVLZ1BW?=
 =?utf-8?B?NWlwdHBhSElYWXo0OW5IWDl3S1o5bDBRMnVib2I4YVpRODFBVXAyUENlYVlY?=
 =?utf-8?B?dkJrZm9ieXJZYTdiMHRSTEdpTXVKTmRqeWhrUGplUU1RcUJvSk9vNEpYSGtU?=
 =?utf-8?B?T0MzalZRUVE4eUpPR1lmcTZnM3RZekFrTFNpMmVCUS93bDRBKzV3U1pnbWVI?=
 =?utf-8?B?cHVwVHQ1eGdycG9RNXBWZUlQZ29GWGJ5Y2hLUVBwZjcwUHk5ejFxaHdFZVZ5?=
 =?utf-8?B?M1BWMnJHcElsUEhmdXQyM0FQRXRnMUFlTjl4MWRNcTR4TVYzN29oYXVMUjVa?=
 =?utf-8?B?ZmluOWRjZm1SMEhJZFVkTzZXTEl1L2tSVWo3MFQyYlNYUE1jd1pXWi9EcWxZ?=
 =?utf-8?B?dXp0WG1kQnpaVUxLczMvZFBzMUhNMDBwRkdIYW9OeHlUcTFhKzBuT2M0d0FX?=
 =?utf-8?B?bDRBYjBET2dKR1ZwMThxM0VuWkxRYm9CZVQ0R2tDbDJoY3JDZ2MzRU1JOWkv?=
 =?utf-8?B?ZFhBV0h6UkZpbUFBZVdUa0taVkQ1c0R5aHE1dERoZ2gvRHVFWWFqU0h6ZWdK?=
 =?utf-8?B?ZHMza1p5clRUYjJSenFlV2w5N0NnK2NwcUd5WS9xeHN6SmRHZWRHUT09?=
X-Exchange-RoutingPolicyChecked: fMGXHl8OvERglRnCM4vD4AvhOGZFlOA/HE7+m1nXBEpumFDLIFS2/Avt7RxknvdES0Zn6KJ0WnQFhapYb9/tH6endzDfw6oX4ZgZFZ7JbzM8C5yGtEY1Q22XgP3VrC4z8mh972W8c6MUSciKjFodyzj1J07J5QnWx+GGb94kGTtC/gJVWsGrthVruCWmgPqZ983IEkElqwVk0QINWDWcGbBo5LGRjCMtTeKgx+mvGCbzfvWMTA+qqVuMLKBDYy4BcX6h752wUghzd8lJgUExmtJLDX8ILSwpuzlDRx7NfGhRzalnj6nhCykwt/KzscaXHzxaZZJPvdHxcLnjkTw5Vw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 61810455-65a8-48af-d295-08df5c3f861d
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4952.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 13:13:21.3910
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gDAYlS4Q2aUWNhwNHtnmgUpGzn98y+UFeoNn9i44QD8ReGBdOCl6dtE7nvz6jpz4Eb7ZfK+0bY/GzIsR/TR4hvymKGlIDxwGgPW79Z0pn7Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9870
X-OriginatorOrg: intel.com

On 12/16/2026 3:02 PM, Minwoo Choi wrote:
> The Cherry Trail MAX98090 machine driver enables MCLK for a quirk before
> registering the sound card. If registration fails, the existing remove
> callback is not run and the clock remains enabled.
> 
> Disable MCLK on registration failure for that quirk. The existing remove
> callback continues to handle successful registration. A QEMU KUnit test
> checks the failure count.
> 
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
> 
> Fixes: 4bcdec39c454 ("ASoC: Intel: cht_bsw_max98090_ti: Enable codec clock once and keep it enabled")
> 
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

nit: No newlines between the tags.

Acked-by: Cezary Rojewski <cezary.rojewski@intel.com>
