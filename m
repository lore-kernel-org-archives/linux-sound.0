Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796040482;
	b=v9Uo65KrVzAH0wUCfcFKW1iIGnKf6ZhzvtBHh1Jkm3CETydK5wm+Vxm4i85tjdqEkNjO
	 lfppNXerxYwhsTEks0nxwu5jfZ0S7dJZOAWHcQZI9//29Gn91mlwgDCqLApwVMNcwayJY
	 k8zYiXH0uIuY8+f6TGEotB9UfbEONMS2vGUmNF3b3NA6wrbzWfDZU+oAM7tqWKNzIq7wc
	 6yP3z8J6mdHkkWm056Nkx+ZlVrMXN6iaIsQ2WwkFK6qiIGMEUdxEnWBebVzJbAPTn7ROz
	 C6Cl6B2+h7HV6YFPVjWvfsez2MuWtY/9Dvz6zJj6drGj2l1qIMkgkkfwFPxbVh1SSeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040482;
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
	bh=7QX6KHQ0MkV6xxoVPKYMOiQdPitYaCIftkMpV9dw6gw=;
	b=W+9S3KTfYj6ZVC6uQO4wXpEmjVFIQIQ3XimDSK/K5R9Xc3kcig/oKYljfkXtl5Zr366K
	 WNg+QH3PEXcJra2H+IG5OkbTijegOZbBaYEgHJn7Sihoo/+qWJ8zhJuNxiWKtXKwyFHZF
	 CVZD2Uw9BBcnmiZReRn7A840Fr8Bt59lRQDvvJ2/lV37GslKTzvbx15imlStb16fjw5e2
	 x6aVbkw+2BugglIMhFXdsX0Qm42wX9R+8pj0tCjUijUOivvVb/9qxgKKlRv2J1ZIFN+1E
	 WX7tAaQdaDXZC7lzHXcbaw3eeQ4Ajv/oJbsjMSCpoFr03Vn9TRHzzaTWsudEUDIIuxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RsIcUpPL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26AF606A320
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 12:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26AF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RsIcUpPL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796040482; x=1827576482;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=7QX6KHQ0MkV6xxoVPKYMOiQdPitYaCIftkMpV9dw6gw=;
  b=RsIcUpPLJEpSjf8t1xhO+h1smq16avPDnB0PwsGdr71qPlrKgWItx1rR
   CM03kCAhymm7DE73WBYC2+Lm0pjKjQ2tukJnGjrqxslk7nwp0gu/8peCN
   uk9GOs1TudThHA+AATyK3F5Dh+E2RiLvQilDGSfwYYdiqPg3+4ai3MFzX
   JCniBS4EjMiJ2SL9KM3e19qaWBETRhndy1AEOLjaNEpflw1T3JE5S6nGB
   ANPisT8ZSFcgmtjyNoh2jRtS3psM4+3iW4xKSUS37uZT2imqgBFsHECew
   Amj7v803dpY1yL/J4nj+z3PLk7tAOIn0ZkTcr/cfOyhWRiUrghOvA3C5n
   w==;
X-CSE-ConnectionGUID: fqj1Cs8aRluBaTAs66tbsw==
X-CSE-MsgGUID: +k5qp8yVQ26duAC3oBV9Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4830954"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4830954"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:08:00 -0800
X-CSE-ConnectionGUID: ANceupHJRL6d53JVtrUSkw==
X-CSE-MsgGUID: OVeyJMtoTN2mD4rSFItkug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12812775"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:08:00 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:07:59 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 04:07:59 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.31) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:07:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Az+eTm0rf35dn91K56P31ksE8vNQLRJNAa/KIhz22cED2gxm7cm21cLgoZm2ck/zG+wp5NH764RzywK5sFHuUgBDEtzzFhc5Y8MTcmvCxUrgi39TD4nvWsk6Yb0D1dIgbSdU/k61siGmJM0m/HIyKQbW1pJd/qYMZmebvidtmJBFcJwDAvv4NC7cMxKJGbt1C9WEfJzn8xG0N7h5w7zAj+CDO/nc39ukz2cwHSkab0+5lgT3MZWR2AhjleegLFHE2MWMGFDR6/bGrpNvhXFTipxOhTlNsoIa4dSPw4y3NJU0Y3B21COXQffQZZDHxEKQteaI5wveUfIlZJD+sHOroA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7QX6KHQ0MkV6xxoVPKYMOiQdPitYaCIftkMpV9dw6gw=;
 b=f+b7XI1Qig+q+W2wnd6jD/8nrjadIQ7V6GfioDP7l6aveqzsLsnPxiYQmG9v7o1JlNzw7Y7o1YVTP9dqUxnE+1Y5kAreYkm7dUxt6QjLol2/Jmo2FczQVmJS4wsoTtjxfDjke6AW1bjeRCEFQTh/8KxPmDw0VjgBdDzLJuCP37fOLUMy1FL8IhgTXGhA7cLPVMqjg45t0Cgmbi8WAHvSHbI8lleSwLY7bwsxYHSldKLC478Oae2GlLnGtpbg8xLTfQElimjCeQM+BZ0FuZFyDtlIIpvW/DTCljk8qSov1KRYVH1Rp0Qm2Hxgu66dWezDJQi4lVUN6XkZ2pQuD8+Y0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4952.namprd11.prod.outlook.com (2603:10b6:510:40::15)
 by DS7PR11MB9449.namprd11.prod.outlook.com (2603:10b6:8:266::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 12:07:57 +0000
Received: from PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086]) by PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 12:07:57 +0000
Message-ID: <7977187f-7d9e-4a84-9b64-67169ef7da77@intel.com>
Date: Mon, 30 Nov 2026 13:07:50 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: Intel: KMB: Unregister the dmaengine PCM on unbind
To: <arina.kharlamova@mbzuai.ac.ae>
CC: <linux-sound@vger.kernel.org>, Liam Girdwood
	<liam.r.girdwood@linux.intel.com>, Peter Ujfalusi
	<peter.ujfalusi@linux.intel.com>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Kai Vehmanen
	<kai.vehmanen@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Mark Brown <broonie@kernel.org>, "Jaroslav
 Kysela" <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Michael Sit Wei Hong
	<michael.wei.hong.sit@intel.com>
References: <20261129-s2p-v01-v1-1-a9ca22014892@mbzuai.ac.ae>
Content-Language: en-US
From: Cezary Rojewski <cezary.rojewski@intel.com>
In-Reply-To: <20261129-s2p-v01-v1-1-a9ca22014892@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: WA1PEPF00005B8A.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::63b) To PH0PR11MB4952.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB4952:EE_|DS7PR11MB9449:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f2cf048-9071-4150-cfa7-08df4eda91f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|22082099003|18002099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: fAHkSyEoymqQuTbknPotK1Ysmsn8YKW+zbddU8b+dYOUOIVm5rS16JR3e28LrDQrnnlZZO+4E2k3AU9lfU7BDSxkgGmCWKfX7bU1OtHHcp53F5PH87wQShlJWbdOuLNP0+wS4f3/iWn/go1DpjN85TtGnqFWGjqiX816LHzW7uffiXWgmjAn87e1ASvNb25zC48MYXU3iF42wEW5wQQykbkzbC+EWfenvXeG4HqnsHhoiXwXWpnDarsBvG0ZHPFWJ1R37JkzJL4N8Js/v1OJ3MeRq2W2XVvk6jbL0MNySqrwOhScJRH/NQd2VX3jpWvNeFesBV32KKP8g2T2wQA0DvgK3p0j90sfwyqlUBljHdcNjSkGGNXqLiJlRLMtAXuvi7j6I1JAusVLTNyLOcOHGIbrhGGtsuwtuI3BizRTwuAA7DGoa4ERTyd0VaJJd6AqOyB2CU8Xs7s0i7oSVVO9brs+nBLpR0U36tEmlqMExOp78YMoIcG4wTo4Zmfv+eW7CYUNYCLpn1zqXbf/Lxw5y86cARZjz3qNNMqDvjc54eXLfclUEXXVvjHz4FTsTmY+UaoyHxagWVUir1QRqNIHl0hTjioXrQLTmVZsLD6ajb6pIH4z04vp75JOy7DvX7k0WiTfE/B8hPTE1yAuGUR2fOTg5Sgno2/u0vmpCTqKmE8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB4952.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T0pMTWJlQzlGQXIyR1kzY1dnV0l3T3RrUGNqdTMzUUNKaWhqUVBZSXlrYnhR?=
 =?utf-8?B?NENUSElTNkpHdnhYTjJTampIZFRMbzhPYnNmUDlMNTh4WmJGSkM1WkZRakVt?=
 =?utf-8?B?cHhTVFJUS21DQklFQzRjK0hMeDNRQnlqMHpLMHo1Rys1MjRWU05NYm9CRWFj?=
 =?utf-8?B?dWUxaE5KaGluZ1Zhdy9zQ0RvSXMyb3c4KzJHc0llczZLL0RZdmUxMGsreHM4?=
 =?utf-8?B?SGRvakFqQVpBV2FaL2srOS9ua2FQeitkU3BFTHpWRTBXSUhzRGgybDl4Z2VM?=
 =?utf-8?B?bUo1YW1uMkZBbHU0ZmV3L0lYMGJaVUx6UVdTSzhDaHd6TE8xSnpRMGFRZGxN?=
 =?utf-8?B?UEJpR0hPcXhjQ09kbGJCdVVsKzJsbXN6dU4yRkFqQ3YvUVZLSk9DTXMzVTBr?=
 =?utf-8?B?ajRSNVBFWEduSmw1c1JKQjdxZWptajgvOERRc255NWZhTHB1R1I3L1JxVTY3?=
 =?utf-8?B?VWhyZklXY1Q1NGRlME1lSGg0UkhkYmE1bW5Fb2s5TlhJbTFtZjF4VHN2M2JE?=
 =?utf-8?B?T285b1l3dWQ4bWFzWnZpbk8vOExESFZXL0VwRE5ma1JMQmJTV2RvR0x0YjRK?=
 =?utf-8?B?VGFrWDFTbUZOOFdzQmRDVWVCUWF1NU5PaHFETS85V1hlWGo3a2hrRkNTdk91?=
 =?utf-8?B?V0tIbEZUeXFmdm5raUZFS0tsKzBoZFBuRmJrVUZtMDJpRjNrTXZkN0QwRXQv?=
 =?utf-8?B?aTE4eWpqUFBBalEySmNzaHFRaWhSUEphdzh3UDJWVDROVjQvUzZoZVVNbVF6?=
 =?utf-8?B?L0RBeDVSbWVrZ3NYNnFDY2V6VlVsZDVMK2t3VE00U056dFV0TE82Y0p5SjFn?=
 =?utf-8?B?cXIxRGhqaVpLQUxmallnSThTL2hkTDNleFZ0aVVqYVJJbkt6WllYMXhzekk2?=
 =?utf-8?B?R3Mzb1JrVFJuR0U4aXMyMGxMOVczQTVoVmEyb3FnTGptSVdnRGpxWGNpdS9Q?=
 =?utf-8?B?WW5GVHRFdVk3eVY5aXpFaUEzMU9ZcE80QXgvYTNsY3dPYm8yNTdIUzkvZnBW?=
 =?utf-8?B?R0wwWHN2NkUxblF5OEE1RmgwNEhFTEFaK0swY1dPUm9YeHRVT0xWeW54MnNu?=
 =?utf-8?B?TWxJUlJpNFF2dmRTUUJkQ3VJeE05Ymx5cGVpRnRsZk9PcCtrMVg4RFhHNWZZ?=
 =?utf-8?B?czNQYzdrbVcxaStyOWkzMnFPVUhZYkEvQWtRRkR2cktSMEFVWmx6bE93K3Jq?=
 =?utf-8?B?Q1YremU0eFlZbThuOStlcXVVeGZSUzVma0VGK3MwY3RWbkRkdmtZSXJOcjc1?=
 =?utf-8?B?WWlleFpGYUlZTjQvanpSNXl1MGwrL2ZqQWZwb1NYYmJlZUlJeGNLQkFEc3Qy?=
 =?utf-8?B?NW5FV3luMjBEVzlxTkN3eExrUzR4QXNva1VWTU1tZlVVY2RaUkczTHpYMGNF?=
 =?utf-8?B?cU9PZmhYN3duVXRzeEtuYkx5dWoxS0xQd2RIc2pZMzFhb01wanpadVZJeHBX?=
 =?utf-8?B?YzkyNEk4KzBTb0tOcTBsQ0JsaHFVNytGcW9oK2hGVmN4MThrV282emE1MW8w?=
 =?utf-8?B?NTNWcmo3UDBZZW5iamhCZlBKN1E2dEloQWVYblJZcytGZG92L2tnSWoyVFRQ?=
 =?utf-8?B?djN4azFhN1ZlZ1ZETHJySVMyUUl3Y3g5WXpoWnNMZm1lcFNNM09OL0V5TGNM?=
 =?utf-8?B?MmpiWUdlcDV3WFpZZGt0UGJuUzdheW9pakNBVDN5RVprOXpHNkNpOFkvZlZ5?=
 =?utf-8?B?UzcvOUxtYjJ2aE5OYVBISDV3dmhEUmV2UEFCUUNLUUhuM29IeXE0Nkg3Skpp?=
 =?utf-8?B?VXN6VVpiTnAyWVlDTkYrZXlCTHcrMXhEZUhnaC9YbG1vSFg4dnphS1Q5NGVS?=
 =?utf-8?B?Q2xYamtBTnNrYnFlM095OEExM0NLYU80NXZVNnJXdmxhQmxNSTBLQjhVbXln?=
 =?utf-8?B?cDBWdXkzMlVIZUwwbmNSRlRiZWMrbWQrNlc4Sm1pSUdLMVZFbkpvSklPWk5v?=
 =?utf-8?B?SlBBSnQ2K3F6c1M1MUZRQWZzQU9TTXlZYXNiblIxdm9kejA1YmVWODA4b1Rq?=
 =?utf-8?B?ejFsd0VQSzZEUTJHMlRERnVtU1p2MlBhbDBGaEo1THRUVUJUbyt6NXo1L0pW?=
 =?utf-8?B?WnVzMVdXS1UvcWlycmRZdUZKaGlRY0NnUFZUNUtpRnZXT2F2Z3krKzRCUXNr?=
 =?utf-8?B?b0FURWdpTDBrbUw3azh1Z1FFa1VPZ05nTG85L0Z2cUxFL3Y1TUFEMjRzWjQ1?=
 =?utf-8?B?WVF2cFhJR01lOG9KWnFKNEhaWXRLKzl4enRPVzdVMmw5WWZOM2RKZ0l3ZFR0?=
 =?utf-8?B?UHl4Z25Yc0FsM21rWVk0ZDhPWjRlcFZCTlNuRE1ZaEZaVmxWbkZLYWRjWTNW?=
 =?utf-8?B?WVZ4MDBHWDMrVU1WM3REaGZORm9WQ1Q0NGRYNmlGNFhDZEd4RlF4S2hKRFUw?=
 =?utf-8?Q?kXn0c4gfSaE1W1ek=3D?=
X-Exchange-RoutingPolicyChecked: Q+6KdWltZbbAAFy3G2pRgjn5DKBK9Y1EWGs7F5u2gkbTz6WnSE77UZu4RO8bEibmIIG+UtBLqWifquubot2k6ro+aUawwpmgk5Yin9BLLgnSZ+gzOVRgpNiFV8jP/XY+6lCuQdHvduJ60VsMaaQFpBL/vJYVqgAc0AhPGBCNdJShP/uhKyWL2Fbv2khj/Nbs3UveFe1gThySAGtxNM0lUw/CFOGXTh56R41aCy5QzhPybtWVwPpCcwn+jgCtYKZRQ8VB1rmIYa2PGLvpDVTYC65aI+5mDg6K4/sKrSgOLSNe3CoDlZJaBZ3Ea9GdxwGwbbVkIvl2hpzRtADftCZ6NQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f2cf048-9071-4150-cfa7-08df4eda91f3
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4952.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:07:57.3970
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gFv5HLdsY0ap3KbjBepXphasXsLrFsAP3FIExtKuGTfPUonlvMtoKDKc6suBHQbs69882wjh+EsKF8Hjn5+bhzgTKBnBPjvjocatfMpQhn0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB9449
X-OriginatorOrg: intel.com

On 11/29/2026 8:29 AM, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> In DMA mode kmb_plat_dai_probe() registers the generic dmaengine PCM
> with snd_dmaengine_pcm_register(), but nothing unregisters it: the
> driver has no remove callback, and the probe error path that follows a
> failed devm_snd_soc_register_component() returns without undoing it.
> The PCM component, its allocation and the requested DMA channels stay
> behind after the device is unbound, and the next bind registers a
> second one on top.
> 
> Use devm_snd_dmaengine_pcm_register() so that devres releases it on
> unbind and on probe failure, after the DAI component registered later.
> 
> Fixes: 11b943c06a1c ("ASoC: Intel: KMB: Enable DMA transfer mode")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Indeed, there is no snd_dmaengine_pcm_unregister() in the code. Thanks
for addressing the shortcoming.

Reviewed-by: Cezary Rojewski <cezary.rojewski@intel.com>
