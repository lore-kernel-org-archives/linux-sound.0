Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797338133;
	b=kGASZDpbHwqthOoV83RMuVIAzJLWWAW1Jw8vbbECfQBAgcCbcMvmticRP/zTB2AaWCLM
	 BWcV7qDZzNV1Ir9M1oXPf3qO3lkzeZ8guHLyY/R1TwuV/wkHvLXLgJZl+MnKLIL7dAq7m
	 hAnb3TR07uh0mEU0l3eTo94Gq3keLxph78/Ser0VnxEQZ2hO/sN+uXt8cK2N0XBXnmMSl
	 n8rKeD5XZa8GJaAJ8dkXWzTN7ZcDhvNB4XQ9RfacRsnOqVCKlxnQOelnIA6/yRFH6Ng5d
	 H6+9/KT0MOfxmUCzjiXCvI7F1Ish94SbaQaRt/BcvNSryPNFEUF0VrJNeXXi6g4aR0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338133;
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
	bh=1DQzYQ+eR+eOknF/3OZsfTuAszWmppHn8WwIVyfQRb8=;
	b=FR6+F1ljxXGvc9dsLiMMzuH81C0QaG/vVcqdy3MnMsCOpX/G7zNQzE9vu+97eU9otKCq
	 xilQ6kPHHon+/Tlqb83Vc993KsFTdVLNFvxqsFkQDQQXpk3o2BAQQi+t/u51HlGeG5OxF
	 K5M3KDh9OWDXLOv6WULpeuvSoILzPsniQtEtKdr7NEGA4JQNpvSkTgeSznZkqrh3dlkY+
	 t4f6UfS3aDFAB1Xrl1RdTuFa5wBvKodEuKGU2XbJnb3if02mdpHH+IEEuZLthh1YNHf0D
	 oKtWTftaNODLwOa+PTPq6G22LdAg12s9kz09FmYZRNN5jxSjQy3Io9ZKD2P+HEfu6iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y7tqq1SX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3B4606A31D;
	Tue, 15 Dec 2026 12:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E3B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y7tqq1SX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797338132; x=1828874132;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=1DQzYQ+eR+eOknF/3OZsfTuAszWmppHn8WwIVyfQRb8=;
  b=Y7tqq1SX1DqkLOImelbShOFYcu390ZUj1wloAj+h5ph8CGPqwsh/G2+A
   Z6VY65Ty/yG/1++NSBzTqhkZW+B6hv4scfuYGp3s3/qdG0WnftI2kvJYo
   iqL2vStlTprm882RKiMq3uDM0MU1MCgLs9EfF1or/SIJTVzbmcz/sf+WA
   nGSuL6/1PqnNBd8kgr2ig+KtrsKJcOeb85oWf2rVnKejOgjTMEdRCYa0r
   lFvdlLEi+9/md93W5eSaCuTZaDRWzmPDC5KRyDv8uo/yBsBFrnlZA0qGT
   sxmjnFKoStW8cHyo6m2GRVWWCLLBhWY93NVyjGSt5eWGCQ/HvXkn+vt6T
   Q==;
X-CSE-ConnectionGUID: Ny7Nu5PTRhyVAZa4fJzyAQ==
X-CSE-MsgGUID: oEkKzFu3SkaGjgKf83FIcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6311642"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6311642"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:35:31 -0800
X-CSE-ConnectionGUID: MjNZRdw8R6CME/oMYb/Riw==
X-CSE-MsgGUID: x0a1G94PQvyPMnfc1JTbBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17489094"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:35:32 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 04:35:31 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 04:35:31 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.57) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 04:35:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y84zwqagQjTXbAgwK0Cb3oFxvAQ+oqHVnpeGdjdV/DOYemnx+7gZKY/Ohy9qDZ+Zgls9ieC5RPsOpgl7cGxxD/dr0OaKWEsuVYNpxtid/PscZ+5y2Sbt0y88Mt2LiX0yqPsQApHujiMdyDRCjeZbrsk6MPv0/f27sXpiOCoPOlEB+Iyc1uTBZ2s84+KK6Gh1+Ancb21xvWXECJygVXC48Txt+c/h8d8uiLCol4zGo0SvTHdcUnzILTgJhjlpmN+qnUDBSO7lhdA2OfJN6ro5wl5p/N4ZcD5nhGr//m2VBXD1UKlEClSvju4Tv/D1z96datIKUwU4SN7d59evRDmf3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1DQzYQ+eR+eOknF/3OZsfTuAszWmppHn8WwIVyfQRb8=;
 b=IO2XIIz3C7vFAbHO7ixndnbqkkFJHBSOjzxFW+NXTfyK/Hee+gNkqEbFi18C4ugwr4t25niOBVbWr/C5UIX8W0BhpF1kDIJrHOD0J7DPl+YkTErO2t6vVkzaqmwaDHZghQ6OjLlgISpjpHnMUwM8P4SMA711hFZbPx3Cx5VsT7zRDPumlJAL4zwopCoSv6zzmdjFlEytt0Wph0au1v5HN08Tpa6hAuhcDoZp7IAu+tVpf8dOZL45Q+XaOXyZVRukzl33omKezI91AoVcUaEFzZkGr/sJaukE1bNd7EAxoJqrj2VK/mpyQiapDhRwKQ9OxVoHQnNCKn1O/Vdes+2xNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4952.namprd11.prod.outlook.com (2603:10b6:510:40::15)
 by DM4PR11MB5263.namprd11.prod.outlook.com (2603:10b6:5:38a::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 12:35:27 +0000
Received: from PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086]) by PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 12:35:27 +0000
Message-ID: <cd9f9e4a-143d-447c-a4a3-012f9876b654@intel.com>
Date: Tue, 15 Dec 2026 13:35:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: intel: atom: SST: log the byte-stream message
 header before handing it to the dispatch queue (uaf read of struct ipc_post)
To: Hanxiang Xu <xuhx@hust.edu.cn>, Mark Brown <broonie@kernel.org>
CC: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Liam Girdwood
	<liam.r.girdwood@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>
References: <20261202021839.1-1-xuhx@hust.edu.cn>
Content-Language: en-US
From: Cezary Rojewski <cezary.rojewski@intel.com>
In-Reply-To: <20261202021839.1-1-xuhx@hust.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI5PEPF00000934.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::82e) To PH0PR11MB4952.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB4952:EE_|DM4PR11MB5263:EE_
X-MS-Office365-Filtering-Correlation-Id: dcd28c46-ca0b-46e5-a22c-08df5aa7e5fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: QEX1G/yLRnMytbWP6HVgj+vS0TLwGUlmQT7ZE1Kt2BALlSjSOaZtH9v9YcRogOh4j4/2gx9BH+xbajv+g0kl7L3BwpQD4QzkK6+9ys9dNzkcTnpaP9xiZRXuY2etlxxTsfxqt6u3v+xQe7J59MXsGYjyLxyWb2nPO9JFJvaQbzstMxpwTQIT7pgXc9Ap6lXZ9SqqvP7WeMYuXIdBfBfAXsTug1f2BsIiWaJXPyqX6GB2q0q1vi4XERxh+gEfnIut6NqGL4Yv3BpPN97eWr8+LifpOskikjmgU1kNZcPhm2kkQcAkJ9/hCQiV0CCiNOaFGC789Hp1d52CpMNopO4wrghxS3Hm+qOwlD7o8ZPPLtpQ4Cr/gOWehFhgRcDNdxD+eXdCtaWEICmiT1VgFj55Vr3/OYGvYTXjKQIWPJUGLBf69Og74WnbKOpDosn8bhbXb4wOz0iYV8QwJPLPRssAoLuQe+ap0JTN87SXz7Xvybphp76iqaNlJ9yqdL2xC3V4+5xl1TOl9E+apIPcNcdu45oBWn0N+fa2wVosO1uxEgw3aTRDq7o2hc8YeNrx8nUrA/Ko7wjoaPdYrQkg2K9MC5Zb1dRh4MLhkpBHbI2r+J1NW+bXot2os9Ei77JCpEurQmoVN05yvTjz3SyN68dY7D8gAbgS+o+TfZYizx2a8Nw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB4952.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZzgrZnlnR3JBTTAyZFBIZjFZZXVWZ2pseG9acXNRdG1JdWExTlQ3TU9OT1ow?=
 =?utf-8?B?bzBFYVFKZlE3Z0hNeUdOOGk3SGlxK3hHdjkxTnpRRlZoOHJYSXAzd0FKM3l5?=
 =?utf-8?B?YjhTUFA1NkVHMHl4bU9GM09mM2lTQnlFb2Nqb0FEdG9HT0Nzd2pnMVQ5QjA4?=
 =?utf-8?B?VHVFVExhTWUwem1pN2Y4b0xUY0tVYUhtZTZoZm80SXhBK2xoRHJZUUd6TG5J?=
 =?utf-8?B?VUNnbDh3VHdiQThDREREOEJ2TVRhNnptQjZPK2xDUEhsaGNvcWhDYU1BQ05H?=
 =?utf-8?B?MlF3UHRHUGw2ZzRFQ1JEaTZSampBbWdmcTlmVlpGeXFiYThvK2hhRTg2Ynda?=
 =?utf-8?B?Zkp1dWlFWS85Nkk4QXhvaVNnSDVmWm1VV0ZZRy8wTXFSWkE0QU53VlgyTDdo?=
 =?utf-8?B?cC94QUlNYlB5S2NHNVZYSkw5WU9rcW1YWkdoV0ljT3Y4TElVYlNsRmpNcnZ3?=
 =?utf-8?B?c2xPMUF2VHl2anVtK0xHUkxtemVoNGZYVnJRem9JQ3NrUFZuTXRXVDJZL1hn?=
 =?utf-8?B?bmhIWlFHdXh6Qlhld2JqdWZTV0pUMUF0cXg1cU9xL0JackF0MzhtL0ZzMGUy?=
 =?utf-8?B?Q080RmdMUW1xZUtLNitRN2VUTmx0S2pyVG1qRGhpbVFIYW1vKzdjVThHQm15?=
 =?utf-8?B?am1aclFia2ExQUt4ZkpKTllwS2VsRGovL1dLZ2srMnJ6NDl3enRVZ3JVQk9k?=
 =?utf-8?B?TnFQY1ZacHNYTlQ5OFUraWRoNHMrQUgyZ0VUV2huTUFycGQzYm1BbVVKSDN6?=
 =?utf-8?B?UGhIWFluRmFaZkRFUUFBNkNOUTM0Um9uZjUzeXNZbGxjS0lqUDZPWUhtT1da?=
 =?utf-8?B?VzNDcEcrSTJGQU8zOXB4aHY2VzU4Nm1RS0RkU1dCRDk5SVJSRERtVjAyNitt?=
 =?utf-8?B?WGc0MzAyaE4vTmRES3NWbjMveVVoeFIxK1NoRVNUTU9VZmhad1pRZUlqdzcv?=
 =?utf-8?B?QVJHUFBlbCtVMUJHWStER284Z3lPa3Z3eEY5NUV0c05GdmZ1c0MyRE13Skp3?=
 =?utf-8?B?VFhWcFZxNitKNnEybTY3aHhnYjJaN2RCS0dUVHk1U0M2d0ZaSis5UkJpQUI3?=
 =?utf-8?B?UlFpUlVVVDZZUlRaOFhpelI2cGtib0RyRER4VytKWWppakdmQXp2bjlHNE5s?=
 =?utf-8?B?ZlVUZmhvYldFeUxWbE5EeWJvR2pLWDFpSzNPUWN2YkVONDJiTHY1bEtSK2xn?=
 =?utf-8?B?SkcyNERRUi9JOUt6ZFBzRDU0N1dqeTVlZzVRc0w4YzcrTVlyVjdTMEYrNU1Z?=
 =?utf-8?B?Y0UrM2ZZK3UxVVNxUzl5S3BDUGNMN09EMDlHU24xTXp4MFNpQTNXTHhrS002?=
 =?utf-8?B?RVpuUU5CVm80ZVVFQStWcTNpZnUySEhmajFETDk3YWpUVWRTeWd4TTBEeFpr?=
 =?utf-8?B?V3RHODM1SDBkaitTNHJvbVUvVmRDOHVoTkF3VStRMTRJWnBZYWdxK1lNZ2ly?=
 =?utf-8?B?eWJleEx6Mk5vcnZBdUlLZ2pBRDV1bHdXQldUQWZuZ1o0Sy8yRW5xZzJlZkFi?=
 =?utf-8?B?eUZyRnBFK21sanMvdkdNb0VIcHVYSTgzR1lKWUJ2bXlPL1NQcENMTnR6ZStS?=
 =?utf-8?B?QVFIWDZacGtTbUFHQStPNWlkQzZVMjdVUThDRFBOdDkwZVlDMFlOV2NZN0t4?=
 =?utf-8?B?ZkZ6T1doZjhCajJ0Vi9BRm4wZTBhTFAvUHByOFZSZW9kOGFhL1lDaGN4OTd1?=
 =?utf-8?B?cmpaS3V3TkhGTTZWZVY5WkZKQkpLdUo3QXpBcWVEcmdmaXozSlZqSHJhR25L?=
 =?utf-8?B?YkVIZ2pHQmVvMVFtcTZ2TkIyS3dJemViMVhDQVV5NnBhZ0dyajFTQVV6cUJh?=
 =?utf-8?B?NmFoaG1kZHZ4eUpxR1U4bkdNenptdUR3Z2x2ZGljUmUwazc2RkUxWGFFWi9Q?=
 =?utf-8?B?bG4vN2lBYy8xcjEzbDRZTnV5b0dQQ21hV0VEdnVFNldIUkVJTWJiVEJNdDFY?=
 =?utf-8?B?T0tBRHE3MEk4L1E0RHBKVG53TmpLVmwxaVhLOGFLZEM1eC8yTUNGbFo2clVG?=
 =?utf-8?B?cEdyLzBXRFNyYktQM0JBeVFETmIxQXlGdmdNV1JHMkxZdVZPUEFJL2hzNzNJ?=
 =?utf-8?B?dXlGSGtPQVQyaEFBbVJvazBHNlJ0SjdsSDZNcUppY0JLWnpBWTIrRkh2M2hB?=
 =?utf-8?B?cE5IKzhhaC8vd1hQQzNTMDRXUThIbmlHOFphd1J0d3NXaWNZUlVobGMwbDQx?=
 =?utf-8?B?Yy9FV0ljbWVwTkNmNGlQQ0lzMnhpdUZBRFdkNHdJZ0IvQlV5TnJ5N2ZBMUNp?=
 =?utf-8?B?czcvM2ViV1ZlZ20vNWgzd0g3SmVGeTU5S1U3QmZqbnhhT0V3Zk9RMGU1a29Y?=
 =?utf-8?B?REtLdk0xU25rY0JxbWsvMTZsWEluQ3U3TTdhRXBEd2g1MmUxeURraGVPMUdU?=
 =?utf-8?Q?SLiDzBQomANzN9wA=3D?=
X-Exchange-RoutingPolicyChecked: htFIdOO/7agg6XK5F1SwJEqM8LSCIQQtzm5hzpNs26Ud9mZnOd45b8R09c1VVp000gN/pgQfKDWlZORyYTC2Vd0YNnMR8FY3C8U0UJ8BTek2655PGFl4n8f1qnb07T6AHbK8F8ijACQIpzLe67d9XObuPayInuAxZwALLzC4l+W08y7cUeOdlAMZy2QkJWOGDULsSbSqxEHICi++a6M5v+kP/l+5YXgOj9VqrewgLVkPJFSgcg9WVhLPirqch7jB9/Q6gaxALWxAH270XVRZcnI/g5Xl5Q7pt9j5lt49JghYV1RwCP5mKpHULVsq60L17acnTcyVqEYToO/WZwU1KQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: dcd28c46-ca0b-46e5-a22c-08df5aa7e5fb
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4952.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:35:27.6711
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i4BCxfG1N2BKctuIWE50Ensc+XvKM88QH/ExcLGwtzwh7mW5Zks4hO/y/LGspC0aR8G0hAffv4MHjbGPwdIvu7L7TRxsNTo+0LyWBgpUXG8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5263
X-OriginatorOrg: intel.com

On 12/1/2026 7:18 PM, Hanxiang Xu wrote:
> sst_send_byte_stream_mrfld() hands its struct ipc_post to the
> dispatch queue with sst_add_to_dispatch_list_and_post() and then keeps
> dereferencing the local msg pointer in a dev_dbg().  Ownership was
> transferred at hand-off: sst_post_message_mrfld() kfree()s the message
> it dequeues before returning, so with dynamic debug enabled for this
> callsite every byte-control/mixer parameter write to the SST DSP is a
> use-after-free read of the freed header; with the IPCX register busy
> the free happens from the done-interrupt workqueue instead, racing
> the read.  sst_prepare_and_post_msg() logs the same header before
> posting - this callsite is the odd one out.
> 
> Log the header before the hand-off and never touch msg after
> sst_add_to_dispatch_list_and_post().
> 
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
> ---
> 
>  1 file changed, 1 insertions(+), 1 deletions(-)
> 
> diff --git a/sound/soc/intel/atom/sst/sst_stream.c b/sound/soc/intel/atom/sst/sst_stream.c
> index 288221d..1bc0147 100644
> --- a/sound/soc/intel/atom/sst/sst_stream.c
> +++ b/sound/soc/intel/atom/sst/sst_stream.c
> @@ -200,9 +200,9 @@
>  		}
>  	}
>  
> -	sst_add_to_dispatch_list_and_post(sst_drv_ctx, msg);
>  	dev_dbg(sst_drv_ctx->dev, "msg->mrfld_header.p.header_low_payload:%d",
>  			msg->mrfld_header.p.header_low_payload);
> +	sst_add_to_dispatch_list_and_post(sst_drv_ctx, msg);
>  
>  	if (bytes_block) {
>  		ret = sst_wait_timeout(sst_drv_ctx, block);


I know I'm late and the code change looks OK, however, the title should
have been outright flagged by checkpatch/bot (it seems it's not). It's
not a title right now, it's a sentence. Patches shouldn't start with a
sentence.

Meh.

Kind regards,
Czarek
